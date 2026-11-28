#!/bin/sh
# Cloudflare Pages（herz-fm・Sh23 のアカウント）に画面を出す。中継先の住所を引数で渡す。
#   sh deploy/deploy_pages.sh https://xxxx.trycloudflare.com      （Mac で動かすつなぎ）
#   sh deploy/deploy_pages.sh https://（アカウント名）-herz.hf.space （Hugging Face に切り替えたあと）
# 中継先は Pages の環境変数 HERZ_API_ORIGIN になる。wrangler.toml の値は出すときだけ書き換えて元に戻す。
set -eu
origin=${1:?中継先の住所を渡す}
cd "$(dirname "$0")/.."
sh deploy/build_pages.sh
cd deploy/pages
cp wrangler.toml wrangler.toml.orig
trap 'mv wrangler.toml.orig wrangler.toml' EXIT
sed -i '' "s|^HERZ_API_ORIGIN = .*|HERZ_API_ORIGIN = \"$origin\"|" wrangler.toml
npx --yes wrangler@4 pages project list 2>/dev/null | grep -q " herz-fm " \
  || npx --yes wrangler@4 pages project create herz-fm --production-branch main
npx --yes wrangler@4 pages deploy --branch main --commit-dirty=true
