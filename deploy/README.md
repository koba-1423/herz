# Herz を無料の住所で公開する（Cloudflare Pages ＋ Hugging Face Spaces）

方針は docs/launch-plan.md の「ドメインを買わずに公開する」。お金のかかる設定（Space の永続ディスク・GPU・眠らせない設定、Workers の有料プラン）は使わない。

```
ブラウザ ─ https://herz-fm.pages.dev/ （Cloudflare Pages・Sh23 のアカウント）
             ├ 画面のファイル（src/herz/web）
             └ /search /catalog/* /library/* /taste /health
                 └ _worker.js が Hugging Face Space へ中継（x-herz-client-ip に相手のIPを入れる）
                      └ FastAPI＋CLAP＋翻訳モデル＋公開用の SQLite（読むだけ）
```

## 1. 公開用のデータを作る

```bash
mkdir -p deploy/space
sqlite3 herz.db ".backup deploy/space/herz-public.db"
sqlite3 deploy/space/herz-public.db "delete from crawl_marks; pragma journal_mode=delete; vacuum;"
```

- 2026-11-28 は herz.db（14万4,650曲・全曲に埋め込みあり・約585MB）から作った。Postgres の方が新しい曲を持っているときは、`python -m herz.transfer --source （Postgres） --target sqlite+aiosqlite:///./deploy/space/herz-public.db` で写してから同じ後始末をする（写し先は `alembic upgrade head` 済みにしておく）。
- データは git に入れない（`*.db`）。

## 2. 手元で確かめる

```bash
ENVIRONMENT=production DATABASE_URL=sqlite+aiosqlite:///$PWD/deploy/space/herz-public.db \
  ADMIN_ENABLED=false RATE_LIMIT_PER_MINUTE=30 RATE_LIMIT_HEAVY_PER_MINUTE=5 \
  TRUST_PROXY_HEADERS=true CLIENT_IP_HEADER=x-herz-client-ip \
  uv run uvicorn herz.main:app --port 7861
sh deploy/build_pages.sh
cd deploy/pages && npx wrangler@4 pages dev dist --port 8788 --binding HERZ_API_ORIGIN=http://127.0.0.1:7861
```

http://localhost:8788/ で検索できればよい（2026-11-28 に確認：日本語の文で約2秒、メモリ約2.7GB、/ingest は閉じている）。

## 2b. つなぎ：検索をこの Mac で動かす（Hugging Face のアカウントができるまで）

2026-11-28 社長の方針（秘書経由）：Hugging Face に決めたが、アカウント作成は社長が Mac に戻ってから。それまでは Mac で動かし、Cloudflare の quick tunnel（`*.trycloudflare.com`・無料・アカウント不要）で外につなぐ。

1. cloudflared を入れる（Homebrew がないので、公式の https://github.com/cloudflare/cloudflared/releases の `cloudflared-darwin-arm64.tgz` を取り、リリースノートの sha256 と照らして `~/.local/bin` に置く）。
2. Mac を電源につなぎ、ターミナルで `DEPLOY=1 sh deploy/run_mac.sh`。検索の裏の処理を起こし、caffeinate でスリープを止め、トンネルの住所（起動のたびに変わる）で Pages を出し直す。
3. 止めると、画面の検索は「いま検索のサーバーが休んでいます。1〜2分おいて、もう一度お試しください。…」と出る（2026-11-28 に手元で確認）。もう一度 2 をすれば戻る。

## 3. Hugging Face Space に出す（社長のアカウントが要る）

1. 社長が Hugging Face のアカウントを作る（Sh23 のメール）。無料のまま。
2. Space を作る：名前 `herz`、SDK は Docker、ハードウェアは **CPU basic（無料）**、公開（Public）。
3. 送るファイルを並べる：`sh deploy/build_space.sh`（`deploy/space/build/` に Dockerfile・README.md・requirements.txt・src・herz-public.db）。
4. 送る：`uvx --from huggingface_hub hf upload （アカウント名）/herz deploy/space/build . --repo-type space`（書き込みの token は社長が作って `hf auth login` で入れる。token はファイルに書かない）。
5. ビルドが終わったら `https://（アカウント名）-herz.hf.space/health` が `{"status":"ok"}` を返すのを確かめる。48時間アクセスがないと眠り、最初の1回は起きるまで数分かかる。

## 4. Cloudflare Pages に出す（Sh23 のアカウント・wrangler でログイン済み）

1. `sh deploy/deploy_pages.sh https://（アカウント名）-herz.hf.space`（中継先を Space に替えて出し直す。プロジェクト `herz-fm` がなければ作る。本番のブランチは main）。
2. Mac のつなぎ（`deploy/run_mac.sh`）は Ctrl+C で止める。
3. `https://herz-fm.pages.dev/`・`/privacy`・`/about` が開き、検索ができるのを確かめる。

## 止めるとき（Apple から言われたときなど）

- Space を Private にするか削除し、Pages のプロジェクトを削除する。データは Space の中と手元にしかない。
