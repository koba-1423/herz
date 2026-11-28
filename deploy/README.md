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

## 3. Hugging Face Space に出す（社長のアカウントが要る）

1. 社長が Hugging Face のアカウントを作る（Sh23 のメール）。無料のまま。
2. Space を作る：名前 `herz`、SDK は Docker、ハードウェアは **CPU basic（無料）**、公開（Public）。
3. 送るファイルを並べる：`sh deploy/build_space.sh`（`deploy/space/build/` に Dockerfile・README.md・requirements.txt・src・herz-public.db）。
4. 送る：`uvx --from huggingface_hub hf upload （アカウント名）/herz deploy/space/build . --repo-type space`（書き込みの token は社長が作って `hf auth login` で入れる。token はファイルに書かない）。
5. ビルドが終わったら `https://（アカウント名）-herz.hf.space/health` が `{"status":"ok"}` を返すのを確かめる。48時間アクセスがないと眠り、最初の1回は起きるまで数分かかる。

## 4. Cloudflare Pages に出す（Sh23 のアカウント・wrangler でログイン済み）

1. `deploy/pages/wrangler.toml` の `HERZ_API_ORIGIN` に Space の住所を入れる。
2. `sh deploy/build_pages.sh && cd deploy/pages && npx wrangler@4 pages deploy`（初回はプロジェクト `herz-fm` を作るか聞かれる。本番のブランチは main）。
3. `https://herz-fm.pages.dev/`・`/privacy`・`/about` が開き、検索ができるのを確かめる。

## 止めるとき（Apple から言われたときなど）

- Space を Private にするか削除し、Pages のプロジェクトを削除する。データは Space の中と手元にしかない。
