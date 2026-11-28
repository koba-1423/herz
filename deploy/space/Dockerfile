# Hugging Face Spaces（Docker・無料 CPU）で、Herz の検索の裏の処理を動かす。
# 作り方は deploy/README.md。リポジトリの直下をビルドの起点にする前提で、Space には
# scripts/build_space.sh が必要なファイルだけを並べて送る。
FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends libsndfile1 \
    && rm -rf /var/lib/apt/lists/*
COPY --from=ghcr.io/astral-sh/uv:0.9 /uv /usr/local/bin/uv

# Hugging Face の Space は uid 1000 で動かす
RUN useradd -m -u 1000 user
WORKDIR /app

# torch は CPU 版にする（PyPI の Linux 版は CUDA の部品で数GB増えるため）
COPY requirements.txt .
RUN uv pip install --system --no-cache -r requirements.txt \
    && uv pip install --system --no-cache "torch==2.14.1" --index-url https://download.pytorch.org/whl/cpu

ENV HF_HOME=/app/models \
    PYTHONPATH=/app/src \
    PYTHONUNBUFFERED=1
# モデル（CLAP 約800MB・翻訳 約2.4GB）をイメージに入れておき、眠りから起きたときに取りに行かない
RUN python -c "from huggingface_hub import snapshot_download as d; d('laion/larger_clap_general'); d('facebook/nllb-200-distilled-600M')"

COPY src ./src
COPY herz-public.db ./herz-public.db
RUN chown -R user:user /app
USER user

# 公開用の設定：管理の API は出さない・検索の回数を制限する・
# Cloudflare Pages の中継が付ける x-herz-client-ip で相手を数える
ENV ENVIRONMENT=production \
    DATABASE_URL=sqlite+aiosqlite:////app/herz-public.db \
    ADMIN_ENABLED=false \
    RATE_LIMIT_PER_MINUTE=30 \
    RATE_LIMIT_HEAVY_PER_MINUTE=5 \
    TRUST_PROXY_HEADERS=true \
    CLIENT_IP_HEADER=x-herz-client-ip

EXPOSE 7860
CMD ["uvicorn", "herz.main:app", "--host", "0.0.0.0", "--port", "7860", "--workers", "1"]
