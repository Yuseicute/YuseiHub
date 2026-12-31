// Vercel Serverless Function: /api/recent
// Server-side relay for live Blox Fruits event servers with short edge caching.
const UPSTREAM = "https://raw.banana-hub.xyz/api/data/recent";
const TIMEOUT_MS = 10000;

module.exports = async function handler(req, res) {
  res.setHeader("Access-Control-Allow-Origin", "*");
  res.setHeader("Access-Control-Allow-Methods", "GET, OPTIONS");
  res.setHeader("Access-Control-Allow-Headers", "Content-Type");
  res.setHeader("X-Content-Type-Options", "nosniff");

  if (req.method === "OPTIONS") return res.status(204).end();
  if (req.method !== "GET") return res.status(405).json({ success: false, error: "Method not allowed" });

  const query = req.query || {};
  const params = new URLSearchParams();
  if (typeof query.name === "string" && query.name.trim() !== "") {
    params.set("name", query.name.trim().slice(0, 80));
  }
  const rawLimit = parseInt(query.limit, 10);
  const limit = Number.isFinite(rawLimit) ? Math.min(300, Math.max(1, rawLimit)) : 100;
  params.set("limit", String(limit));

  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), TIMEOUT_MS);

  try {
    const upstreamRes = await fetch(`${UPSTREAM}?${params.toString()}`, {
      method: "GET",
      headers: { "User-Agent": "YuseiHub-NewYear/1.0", Accept: "application/json" },
      signal: controller.signal,
    });
    if (!upstreamRes.ok) {
      res.setHeader("Cache-Control", "no-store");
      return res.status(502).json({ success: false, error: `Upstream HTTP ${upstreamRes.status}` });
    }
    const payload = await upstreamRes.json();
    const list = Array.isArray(payload && payload.data) ? payload.data : [];
    res.setHeader("Cache-Control", "s-maxage=4, stale-while-revalidate=8");
    return res.status(200).json({
      success: Boolean(payload && payload.success === true),
      data: list,
      ts: Date.now(),
    });
  } catch (err) {
    const isAbort = err && err.name === "AbortError";
    res.setHeader("Cache-Control", "no-store");
    return res.status(isAbort ? 504 : 502).json({
      success: false,
      error: isAbort ? "Request timeout" : "Service temporarily unavailable",
    });
  } finally {
    clearTimeout(timer);
  }
};
