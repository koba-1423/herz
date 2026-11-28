#!/bin/sh
# Cloudflare Pages に出すファイルを deploy/pages/dist/ に並べる。
#   sh deploy/build_pages.sh && cd deploy/pages && npx wrangler pages deploy
set -eu
cd "$(dirname "$0")/.."
out=deploy/pages/dist
rm -rf "$out" && mkdir -p "$out"
rsync -a --exclude .DS_Store src/herz/web/ "$out"/
cp deploy/pages/_worker.js "$out"/_worker.js
echo "できた：$out"
