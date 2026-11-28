# Herz 宣伝用ショート動画の案と台本

## 第2弾：機能紹介シリーズ（X・Instagram）と TikTok 用（2026-11-16 作成。投稿は秘書）

どれも実際の Herz の画面の録画。ジャケットは映さず、曲名・アーティスト名・曲の URL の後ろは線に置き換え、試聴は鳴らしていない。音は自作の効果音だけ。どの動画にも効果音なしの `-silent.mp4` 版がある。
機能の一覧と次の候補は `promo/feature-list.md`、TikTok の企画5案は `promo/tiktok-plan.md`。

### 機能紹介シリーズ（1本1機能・黒の余白・短いコピー）

| 回 | 横 1920×1080（X） | 縦 1080×1920（Instagram リール・X） | 長さ |
| --- | --- | --- | --- |
| 曲のリンクから探す | `/Users/shungokobayashi/Develop/herz/promo/herz-feature-link-horizontal.mp4` | `/Users/shungokobayashi/Develop/herz/promo/herz-feature-link-vertical.mp4` | 21.8秒 |
| 曲名で探す | `/Users/shungokobayashi/Develop/herz/promo/herz-feature-song-horizontal.mp4` | `/Users/shungokobayashi/Develop/herz/promo/herz-feature-song-vertical.mp4` | 21.5秒 |
| 似た曲をたどる | `/Users/shungokobayashi/Develop/herz/promo/herz-feature-similar-horizontal.mp4` | `/Users/shungokobayashi/Develop/herz/promo/herz-feature-similar-vertical.mp4` | 18.3秒 |

投稿文の案（短く）:

- 曲のリンク：
  ```
  好きな曲のリンクを貼るだけで、雰囲気の近い曲が並ぶ。
  Apple Music・Spotify・YouTube に対応。
  ```
- 曲名で探す：
  ```
  「あの曲みたいな曲」を、曲名から。
  音が似ている順に並ぶので、知らなかった曲に出会えます。
  ```
- 似た曲：
  ```
  気になった曲の「似た曲」を押すと、そこからまた探せる。
  似た曲の、似た曲へ。音でつながっていきます。
  ```

台本（3本とも同じ形）：黒に一言コピー（2秒）→ 実際の画面（検索欄や「似た曲」ボタンに寄る → 押す → 引いて、画面の色が変わり結果が並ぶ）→ 一言コピー → もう一度画面 → 一言コピー → 「Herz／気分の色で、曲を選ぶ。／公開に向けて準備中」。

| 回 | コピー |
| --- | --- |
| 曲のリンク | 「好きな曲のリンクを、貼るだけ。」→「その曲に、雰囲気の近い曲が並ぶ。」→「Apple Music・Spotify・YouTube のリンクに対応。」 |
| 曲名で探す | 「『あの曲みたいな曲』、探せますか。」→「曲名で探すと、音が似ている曲が並ぶ。」→「知らなかった曲に、出会える。」 |
| 似た曲 | 「気になった曲から、もう一歩。」→「『似た曲』を押すと、その曲が基準になる。」→「似た曲の、似た曲へ。音でつながっていく。」 |

### TikTok 用（縦の全画面・大きな字幕・コメントを誘う終わり方）

| 動画 | ファイル | 長さ |
| --- | --- | --- |
| 案1 気分を打つと「その色」になる | `/Users/shungokobayashi/Develop/herz/promo/herz-tiktok-mood-color-silent.mp4`（音なし。アプリで商用利用可の音源を足す）／`/Users/shungokobayashi/Develop/herz/promo/herz-tiktok-mood-color.mp4`（効果音あり） | 16.9秒 |
| 案2 曲名わからないけど「こういう曲」 | `/Users/shungokobayashi/Develop/herz/promo/herz-tiktok-no-title-silent.mp4`（音なし）／`/Users/shungokobayashi/Develop/herz/promo/herz-tiktok-no-title.mp4`（効果音あり） | 16.0秒 |

台本と投稿文は `promo/tiktok-plan.md`。

### 作り方（第2弾）

```
ADMIN_ENABLED=false uv run uvicorn herz.main:app --port 8765     # 別の端末で
uv run --no-project --with playwright python promo/src/record.py http://127.0.0.1:8765 link vertical
#   場面：vibe / link / song / similar（vertical と horizontal）、tiktok-colors / tiktok-vague（vertical）
uv run --no-project --with pillow --with numpy --with imageio-ffmpeg python promo/src/videos.py
```

録画のときだけ、入力欄の曲名・URL を線に置き換える仕組み（ドメインだけ見せる）、見出し・「〜に雰囲気が近い曲」・一覧の名前を線にする CSS、ジャケットの背景を気分の色の面にする CSS を足している（`record.py` の `RECORDING_CSS` と `MASK_JS`）。

---

## X に出すもの（2026-11-16 社長 OK。投稿は秘書）

**実際の Herz の画面を録画した動画**（雰囲気で探す画面。ジャケットなし・曲名とアーティスト名は線に置き換え・試聴は鳴らさない）。

| 使う所 | ファイル（絶対パス） |
| --- | --- |
| X（横・おすすめ） | `/Users/shungokobayashi/Develop/herz/promo/herz-screen-horizontal.mp4`（1920×1080・27.6秒） |
| X・TikTok・リール（縦） | `/Users/shungokobayashi/Develop/herz/promo/herz-screen-vertical.mp4`（1080×1920・27.6秒） |
| 音を差し替えたいとき | 同じ名前の `-silent.mp4`（効果音なし。無音の音声トラック付き） |

投稿文（X・短く）:

```
気分を言葉で書くと、画面がその気分の色になって、雰囲気の近い曲が見つかる。

Herz（ヘルツ）、公開に向けて準備中です。
```

## 録画の動画の台本（herz-screen-vertical / horizontal）

黒の余白・1画面1メッセージ・ゆっくりズーム。Apple や OpenAI の製品紹介動画の雰囲気をねらった。

| 秒 | 画面 | 音（自作の効果音） |
| --- | --- | --- |
| 0.0〜2.1 | 黒に白い文字「気分を、言葉にする。」 | なし |
| 2.1〜8.5 | 実際の画面。検索欄に寄った構図で「夜のドライブに合うシティポップ」と打つ（カーソルが「探す」を押す）→ 引いて、画面全体が青から紫〜ピンクに変わり、結果が出る瞬間を見せる | キーの音・チャイム |
| 8.5〜10.3 | 「言葉が、色になる。」 | なし |
| 10.3〜15.9 | 画面をゆっくり流しながら「疾走感のある激しいロック」→ 赤〜オレンジに変わる | キーの音・チャイム |
| 15.9〜18.0 | 「曲名を知らなくても、曲は見つかる。」 | なし |
| 18.0〜23.4 | 検索欄に寄って「雨の日に聴きたい静かなピアノ」→ 引いて青に戻る | キーの音・チャイム |
| 23.4〜27.6 | 黒に「Herz」と「気分の色で、曲を選ぶ。」「公開に向けて準備中」 | 和音 |

作り方（無料・Mac だけ。録画のときは Herz をローカルで起動する）:

```
ADMIN_ENABLED=false uv run uvicorn herz.main:app --port 8765     # 別の端末で
uv run --no-project --with playwright python promo/src/record.py http://127.0.0.1:8765 vertical
uv run --no-project --with playwright python promo/src/record.py http://127.0.0.1:8765 horizontal
uv run --no-project --with pillow --with numpy --with imageio-ffmpeg python promo/src/edit.py
```

- `record.py`：画面なしの Chrome（Playwright・Mac に入っている Google Chrome を使う）で実際に操作し、高解像度（縦は 2.5 倍、横は 1.5 倍）でコマを撮る。アニメーションを半分の速さにして撮り、編集で元に戻す。
  録画のときだけ CSS で、曲名・アーティスト名の文字を消して長さの線にし、画像はすべて隠し、「Apple Music ↗」のリンク・説明文・管理用の欄を消す。一覧から「〜みたいな曲」やリンクの検索（曲名が入っている）を外し、雰囲気の3つだけにする。
- `edit.py`：黒の余白・文字・ズームを付けて、縦と横の mp4 にする。効果音は `render.py` の自作の音。

---

## 最初に作った案（コードで描いた版。予備）

TikTok・Instagram リール・X 用。縦 1080×1920、30fps、mp4（H.264 + AAC）。

## 守ること（全部の案に共通）

- **ハッシュタグは `#Herz` と `#気分を言葉にする` の2つだけ**（2026-11-27 社長の指示。Instagram・TikTok・X とも。ほかのタグは付けない）。
- **ジャケット写真・試聴の音・曲の音源は使わない**（Apple の規約。`docs/launch-plan.md`「ジャケット写真と試聴は宣伝に使わない」）。
- 画面は「雰囲気で探す」画面の**見た目をコードで再現**したもの。本物の検索結果（曲名・アーティスト名・ジャケット）は映さず、結果の一覧は「点と線」の形だけにした。
- 実在のアーティスト名・曲名は画面に出さない。出てくる言葉は Herz の最初の一覧にある気分の名前（雨の午後・真夜中の街・燃える夜）と、その検索の言葉だけ。
- BGM に既存の曲は使わない。入っている音は、`promo/src/render.py` で**自分で合成した効果音**（キーを打つ音・色が変わるときのチャイム・場面転換の空気の音）だけ。
- 投稿はしない。社長の OK のあと、秘書が投稿する。

## できたファイル

| ファイル | 長さ | 中身 |
| --- | --- | --- |
| `promo/herz-mood-color-search.mp4` | 25秒 | 案1。効果音あり |
| `promo/herz-mood-color-search-silent.mp4` | 25秒 | 案1。効果音なし（無音の音声トラック） |
| `promo/herz-colors-of-mood.mp4` | 17.9秒 | 案2。効果音あり |
| `promo/herz-colors-of-mood-silent.mp4` | 17.9秒 | 案2。効果音なし（無音の音声トラック） |

作り直すとき（無料・Mac だけ。ffmpeg は pip の imageio-ffmpeg に入っているものを使う）:

```
uv run --no-project --with pillow --with numpy --with imageio-ffmpeg python promo/src/render.py
```

文字・色・時間は `promo/src/render.py` の中で直せる。途中のコマだけ見たいときは
`... python promo/src/render.py preview search 4.0 13.0`（`promo/src/.build/` に PNG が出る）。

## 音について（投稿する人へ）

- **効果音ありの版**はそのまま投稿してよい（音はすべて自作）。
- TikTok・Instagram で流行りの音を付けたいときは **`-silent` の版**を使い、アプリの中で **「商用利用可」の音源**（TikTok なら「商用音源ライブラリ（Commercial Music Library）」、ビジネスアカウントで選べるもの）から足す。一般のヒット曲は、事業の宣伝のアカウントでは使えないことがあるので選ばない。
- 合わせやすい音：テンポ 90〜110 の、歌の入っていないローファイ・チル系。案1は色が変わる 4.9 / 10.6 / 16.0 秒あたり、案2は 0 / 3.3 / 6.6 / 9.9 秒に区切りがあるので、拍が合う曲だと気持ちいい。
- X は自動で音が出ないので、どちらの版でもよい（効果音ありを推す）。

---

## 案1：気分を打つと、画面が気分の色に変わる（作った：`herz-mood-color-search.mp4`）

ねらい：Herz が「気分の言葉で探す」ものだと、説明なしで一目でわかる。画面の色が変わる気持ちよさで止めてもらう。

| 秒 | 画面 | 音 |
| --- | --- | --- |
| 0.0〜2.2 | グレーの地に「曲名を知らなくても、気分で曲が見つかる。」（最初のコマから文字あり＝サムネイルになる） | なし |
| 2.2〜4.7 | Herz の「雰囲気で探す」画面（グレー）。検索欄に「雨の日に聴きたい静かなピアノ」と1文字ずつ打たれる | キーの音 |
| 4.7〜8.3 | 「探す」が押され、画面全体が**青**に変わる。「雨の午後」と説明が出て、結果の一覧が点と線で並ぶ | チャイム（ド） |
| 8.3〜10.5 | 「夜のドライブに合うシティポップ」と打つ | キーの音 |
| 10.5〜14.1 | **紫〜ピンク**に変わる。「真夜中の街」 | チャイム（レ） |
| 14.1〜15.9 | 「疾走感のある激しいロック」と打つ | キーの音 |
| 15.9〜19.3 | **赤〜オレンジ**に変わる。「燃える夜」 | チャイム（ミ） |
| 19.3〜25.0 | 紫に溶けて「あなたの今の気分は、何色ですか？」→ Herz のロゴ・「気分の色で、曲を選ぶ。」・「公開に向けて準備中」 | 空気の音 → 和音 |

投稿文の案（TikTok・リール）:

```
気分を書くだけで、その気分の色になる音楽検索を作っています。

雨の午後は青、真夜中の街は紫、燃える夜は赤。
あなたの今の気分は何色ですか？ コメントで教えてください。

Herz（ヘルツ）公開に向けて準備中です。
#Herz #気分を言葉にする
```

## 案2：「雨の午後は青、真夜中の街は紫」——色が切り替わる文字の動画（作った：`herz-colors-of-mood.mp4`）

ねらい：`brand/x-profile.md` の最初の投稿の案3「気分の色」をそのまま動画に。画面の説明はせず、色と言葉だけで「気になる」を作る。最後の問いかけでコメントを誘う。

| 秒 | 画面 | 音 |
| --- | --- | --- |
| 0.0〜3.3 | 青の地に「雨の午後は、」→ 大きく「**青**」→ 小さく「『雨の日に聴きたい静かなピアノ』」 | チャイム |
| 3.3〜6.6 | 紫〜ピンクに変わり「真夜中の街は、**紫**」「『夜のドライブに合うシティポップ』」 | 空気の音 → チャイム |
| 6.6〜9.9 | 赤〜オレンジに変わり「燃える夜は、**赤**」「『疾走感のある激しいロック』」 | 空気の音 → チャイム |
| 9.9〜13.5 | 色が青→紫→ピンク→赤とゆっくり巡り「あなたの今の気分は、**何色？**」 | 和音 |
| 13.5〜17.9 | Herz のロゴ・「気分の色で、曲を選ぶ。」・「気分を言葉で書くと、雰囲気の近い曲が見つかる音楽検索」・「公開に向けて準備中」 | 和音 |

投稿文の案（X）:

```
Herz では、気分ごとに画面の色が変わります。

雨の午後は青、真夜中の街は紫、燃える夜は赤。

あなたの今の気分は何色ですか？
```

## 案3：「なんか夜っぽくて、ちょっと切ない感じ」——なぜ作ったか（今回は台本だけ）

ねらい：`brand/x-profile.md` の案1「なぜ作ったか」。共感から入って、作り手の顔が見える投稿にする。顔出し・声出しはしない。

| 秒 | 画面 | 音 |
| --- | --- | --- |
| 0〜3 | 黒の地に、チャットの吹き出しが1つ：「好きな曲、どんな感じ？」 | 吹き出しの音 |
| 3〜7 | 返事の吹き出し：「なんか夜っぽくて、ちょっと切ない感じ」 | キーの音 |
| 7〜10 | 文字だけ：「その『感じ』のまま、曲を探せたらいいのに。」 | なし |
| 10〜18 | 案1と同じ再現画面で、「夜っぽくて、ちょっと切ない感じ」と打つ → 紫に変わる（結果は点と線だけ） | チャイム |
| 18〜24 | 「22万曲の音をAIに聴かせて、気分の言葉と同じものさしで比べています」 | なし |
| 24〜28 | Herz のロゴ・「公開に向けて準備中」 | 和音 |

作るときの注意：「夜っぽくて、ちょっと切ない感じ」は最初の一覧にない気分なので、色は `app.js` の `colorsFromTracks` と同じ考え方で決める（例：#4b3f9e と #c2477a）。実在の曲名は出さない。`render.py` に `video_why()` を足せば同じ方法で作れる。

## 投稿前に社長に見てほしいこと

1. 2本の動画（効果音ありの版）を見て、出してよいか。
2. 文字の言い回し（「曲名を知らなくても、気分で曲が見つかる。」「公開に向けて準備中」）でよいか。公開日が決まったら、最後の文字を「◯月◯日公開」に直して作り直す。
3. 「22万曲」は案3にだけ入れた（案1・2には数字なし）。
- 2026-11-16 X に機能紹介3本を予約投稿（秘書）：11/17 19:00 曲のリンク／11/18 19:00 曲名で探す／11/19 19:00 似た曲（横の版）。
- Instagram リールは同じ順に 11/17・18・19 の 19:07ごろ秘書がブラウザで投稿する予定（縦の版）。TikTok は 11/17 朝にプロフィールを入れ直し、20:23ごろ案1（気分の色）を音源つきで投稿する予定、案2は翌日。
- 2026-11-17 19:08 Instagram リールに「曲のリンクから探す」（herz-feature-link-vertical.mp4）を投稿（秘書・ブラウザ。Facebook 同時シェアはオフを確認）。
- 2026-11-17 20:25 TikTok に案1（herz-tiktok-mood-color-silent.mp4）を投稿（秘書・TikTok Studio）。音源は TikTok の「無制限」（商用利用可）ライブラリの Quick Slice（Muspace Lofi）。投稿文・ハッシュタグは tiktok-plan.md 案1。著作権チェック・コンテンツチェックとも問題なし。https://www.tiktok.com/@herz_fm_jp
- 2026-11-18 19:08 Instagram リールに「曲名で探す」（herz-feature-song-vertical.mp4）を投稿（秘書・ブラウザ。元の比率9:16。Facebook 同時シェアはオフを確認）。
- 2026-11-18 20:24 TikTok に案2（herz-tiktok-no-title-silent.mp4）を投稿（秘書・TikTok Studio）。音源は「無制限」（商用利用可）ライブラリの Quick Slice（Muspace Lofi）。投稿文・ハッシュタグは tiktok-plan.md 案2。著作権チェック・コンテンツチェックとも問題なし。なお 11/17 の案1は投稿の一覧で視聴数0のまま（11/18 20:3x 時点）。https://www.tiktok.com/@herz_fm_jp
- 2026-11-27 14:53 Instagram の新アカウント herz_fm_（旧 herz_fm_jp はログインできなくなった）に、最初の投稿としてリール「気分を、言葉にする。」（herz-screen-vertical.mp4）を投稿。https://www.instagram.com/herz_fm_/reel/DgO-Wamuf0v/ （同じ動画の重複 DgO-P0zOogj は11/27に社長の承認で秘書が削除）。投稿文：「気分を言葉で書くと、画面がその気分の色になって、雰囲気の近い曲が見つかる。／雨の午後は青、真夜中の街は紫、燃える夜は赤。／あなたの今の気分は何色ですか？ コメントで教えてください。／Herz（ヘルツ）公開に向けて準備中です。」＋ #Herz #気分を言葉にする
- 2026-11-28 19:10 Instagram（herz_fm_）と X（@herz_fm_jp）に「曲のリンクから探す」を投稿（投稿係・Sh23 の Chrome）。Instagram は縦（herz-feature-link-vertical.mp4・元の比率 9:16・カバーは最初のコマ・AI ラベルはオフ・Facebook シェアの項目は出なかった）19:10 https://www.instagram.com/herz_fm_/reel/DgSAfi7uFjE/ ／X は横（herz-feature-link-horizontal.mp4）19:12 https://x.com/herz_fm_jp/status/2126620156537524481 。TikTok（@herz_fm_jp）の自己紹介は新しい文に変わっていた（見ただけ）。
- 2026-11-28 20:22 TikTok（@herz_fm_jp）に「曲のリンクから探す」（herz-feature-link-vertical.mp4）を投稿（投稿係・Sh23 の Chrome）。URL https://www.tiktok.com/@herz_fm_jp/video/7713181163224878343 。公開範囲は「誰でも」・コメントはオン・AI 生成コンテンツの表示はオフ・すぐ投稿。楽曲の著作権チェックは「問題は見つかりませんでした」。コンテンツの簡易チェックが終わる前に投稿したため、直後の一覧では「コンテンツ審査中」（その間の表示は「自分のみ」）だったが、約1分後に審査が終わり「誰でも」で公開されたのを一覧で確かめた。
