// Cloudflare Pages（herz-fm.pages.dev）で、画面のファイルはそのまま返し、
// 検索の API だけを Hugging Face Space の裏の処理へ中継する。
// 中継先は Pages の環境変数 HERZ_API_ORIGIN（例：https://xxxx-herz.hf.space）。
const API_PATH = /^\/(search|taste|health)(\/|$)|^\/(catalog|library)\//;

// 裏の処理が止まっている（Mac で動かしているときは Mac が止まった・Space は眠っている）ときの文言
const STOPPED =
  "いま検索のサーバーが休んでいます。1〜2分おいて、もう一度お試しください。続くときは、しばらくしてから開き直してください。";

function jsonError(status, detail) {
  return new Response(JSON.stringify({ detail }), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store" },
  });
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (!API_PATH.test(url.pathname)) {
      return env.ASSETS.fetch(request);
    }
    if (!env.HERZ_API_ORIGIN) {
      return jsonError(503, "検索の準備中です。");
    }
    const target = new URL(url.pathname + url.search, env.HERZ_API_ORIGIN);
    const headers = new Headers(request.headers);
    headers.delete("cookie");
    headers.set("x-herz-client-ip", request.headers.get("cf-connecting-ip") || "");
    let response;
    try {
      response = await fetch(target, {
        method: request.method,
        headers,
        body: ["GET", "HEAD"].includes(request.method) ? undefined : request.body,
        redirect: "manual",
      });
    } catch {
      return jsonError(502, STOPPED);
    }
    // Space が眠っている・トンネルが切れていると、JSON ではなく HTML の案内や 5xx が返る
    const type = response.headers.get("content-type") || "";
    if (!type.includes("application/json") && response.status !== 204) {
      return jsonError(503, STOPPED);
    }
    return response;
  },
};
