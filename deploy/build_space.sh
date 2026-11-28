#!/bin/sh
# Hugging Face Space に送るファイルを deploy/space/build/ に並べる。
#   sh deploy/build_space.sh
# 公開用のデータ deploy/space/herz-public.db を先に作っておくこと（deploy/README.md）。
set -eu
cd "$(dirname "$0")/.."
out=deploy/space/build
rm -rf "$out" && mkdir -p "$out"
test -f deploy/space/herz-public.db || { echo "deploy/space/herz-public.db がない" >&2; exit 1; }
cp deploy/space/Dockerfile deploy/space/README.md "$out"/
cp deploy/space/herz-public.db "$out"/
# 動かすのに要るものだけ（開発用の道具・CUDA の部品・torch は除く。torch は Dockerfile で CPU 版を入れる）
uv export --frozen --no-dev --extra clap --no-hashes --no-annotate --no-header --no-emit-project \
  | grep -v -E '^(torch|triton|nvidia-|cuda-)' > "$out"/requirements.txt
echo "aiosqlite>=0.22.1" >> "$out"/requirements.txt
rsync -a --exclude __pycache__ src/ "$out"/src/
echo "できた：$out"
du -sh "$out"
