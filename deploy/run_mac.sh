#!/bin/sh
# Hugging Face に移るまでのつなぎ：検索の裏の処理をこの Mac で動かし、
# Cloudflare の quick tunnel（無料・アカウント不要・住所は起動のたびに変わる）で外につなぐ。
#   sh deploy/run_mac.sh            … 動かして住所を出すだけ
#   DEPLOY=1 sh deploy/run_mac.sh   … さらに Pages を新しい住所で出し直す（公開の OK のあとだけ）
# 止めるときは Ctrl+C。止めると、画面の検索は「サーバーが休んでいます」と出る。
# Mac は電源につなぎ、ふたは開けておく（caffeinate でスリープを止める）。
set -eu
cd "$(dirname "$0")/.."
CLOUDFLARED=${CLOUDFLARED:-cloudflared}
PORT=${PORT:-7861}
logs=deploy/.run && mkdir -p "${logs}"
pids=""
cleanup() { [ -n "$pids" ] && kill $pids 2>/dev/null || true; }
trap cleanup EXIT INT TERM

ENVIRONMENT=production DATABASE_URL="sqlite+aiosqlite:///$PWD/deploy/space/herz-public.db" \
  ADMIN_ENABLED=false RATE_LIMIT_PER_MINUTE=30 RATE_LIMIT_HEAVY_PER_MINUTE=5 \
  TRUST_PROXY_HEADERS=true CLIENT_IP_HEADER=x-herz-client-ip \
  uv run uvicorn herz.main:app --host 127.0.0.1 --port "${PORT}" > "${logs}/api.log" 2>&1 &
api=$!; pids="$api"
caffeinate -dims -w "$api" & pids="$pids $!"
until curl -fs "http://127.0.0.1:${PORT}/health" > /dev/null; do sleep 1; done
echo "検索の裏の処理が起きた（127.0.0.1:${PORT}）"

"$CLOUDFLARED" tunnel --no-autoupdate --url "http://127.0.0.1:${PORT}" > "${logs}/tunnel.log" 2>&1 &
pids="$pids $!"
url=""
while [ -z "${url}" ]; do
  sleep 1
  url=$(grep -o 'https://[a-z0-9-]*\.trycloudflare\.com' "${logs}/tunnel.log" | head -1 || true)
done
until curl -fs "${url}/health" > /dev/null; do sleep 2; done
echo "外からの住所：${url}"
echo "${url}" > "${logs}/origin.txt"

if [ "${DEPLOY:-0}" = 1 ]; then
  sh deploy/deploy_pages.sh "${url}"
fi
echo "動いています。止めるときは Ctrl+C。"
wait "$api"
