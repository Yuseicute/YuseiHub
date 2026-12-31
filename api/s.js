// Vercel Serverless Closed-Source Script Gateway: /api/s?m=<mode>
// Reads YuseiHub v6.1 New Year 2027 scripts directly from private bundle (api/_scripts/)
// Zero GitHub raw dependency • Zero public static access to source files
// Allows ALL Roblox executors (including Mozilla-spoofed Delta, Potassium, Wave, Codex)
// while blocking direct browser address-bar navigation (Sec-Fetch-Dest: document).

const fs = require("fs");
const path = require("path");

const SCRIPTS_DIR = path.join(__dirname, "_scripts");
const SCRIPT_CACHE = new Map();

const MODE_FILES = {
  loader:           "YuseiHub_Loader.lua",
  main:             "YuseiHub_Main.lua",
  mainbf:           "YuseiHub_Main.lua",
  kaitun_main:      "YuseiHub_Main.lua",
  kaitun:           "YuseiHub_Main.lua",
  kaitun_max:       "YuseiHub_KaitunMax.lua",
  kaitunbf:         "YuseiHub_KaitunMax.lua",
  kaigod:           "YuseiHub_KaitunMax.lua",
  kaitun_levi:      "YuseiHub_KaitunLevi.lua",
  kaitunlevi:       "YuseiHub_KaitunLevi.lua",
  levi:             "YuseiHub_KaitunLevi.lua",
  kaitun_farmfruit: "YuseiHub_KaitunFarmFruit.lua",
  farmfruit:        "YuseiHub_KaitunFarmFruit.lua",
  findfruit:        "YuseiHub_KaitunFarmFruit.lua",
  kaitunfruit:      "YuseiHub_KaitunFarmFruit.lua",
  kaitun_boss:      "YuseiHub_KaitunBoss.lua",
  kaitundb:         "YuseiHub_KaitunBoss.lua",
  dbdk:             "YuseiHub_KaitunBoss.lua",
  chest:            "YuseiHub_KaitunBoss.lua",
  boss:             "YuseiHub_KaitunBoss.lua",
  menuhop:          "YuseiHub_MenuHop.lua",
  hop:              "YuseiHub_MenuHop.lua",
  fluent:           "YuseiHub_Fluent.lua",
  lite:             "YuseiHub_Fluent.lua",
};

const MAIN_PREAMBLE = {
  main: `-- YuseiHub v6.1 Tết 2027 • Main Hub
do local _e=(getgenv and getgenv()) or _G; _e.__BF_LOADED=nil; _e.__BF_RESULT=nil; _e.Configs=type(_e.Configs)=="table" and _e.Configs or {}; _e.Configs.Kaitun=false; _e.Configs.AutoLevelPipeline=false end
`,
  mainbf: `-- YuseiHub v6.1 Tết 2027 • Main Hub
do local _e=(getgenv and getgenv()) or _G; _e.__BF_LOADED=nil; _e.__BF_RESULT=nil; _e.Configs=type(_e.Configs)=="table" and _e.Configs or {}; _e.Configs.Kaitun=false; _e.Configs.AutoLevelPipeline=false end
`,
  kaitun_main: `-- YuseiHub v6.1 Tết 2027 • Kaitun Auto
do local _e=(getgenv and getgenv()) or _G; _e.__BF_LOADED=nil; _e.__BF_RESULT=nil; _e.Configs=type(_e.Configs)=="table" and _e.Configs or {}; _e.Configs.Kaitun=true; _e.Configs.AutoLevelPipeline=true end
`,
  kaitun: `-- YuseiHub v6.1 Tết 2027 • Kaitun Auto
do local _e=(getgenv and getgenv()) or _G; _e.__BF_LOADED=nil; _e.__BF_RESULT=nil; _e.Configs=type(_e.Configs)=="table" and _e.Configs or {}; _e.Configs.Kaitun=true; _e.Configs.AutoLevelPipeline=true end
`,
};

function isBrowserNavigation(req) {
  const h = req.headers || {};
  const ua = String(h["user-agent"] || "").toLowerCase();
  // Always allow Roblox / executor clients explicitly
  if (ua.includes("roblox") || h["roblox-id"] || h["x-executor"]) return false;

  const accept = String(h["accept"] || "").toLowerCase();
  const secMode = String(h["sec-fetch-mode"] || "").toLowerCase();
  const secDest = String(h["sec-fetch-dest"] || "").toLowerCase();
  const secUser = String(h["sec-fetch-user"] || "").toLowerCase();

  // Only real web browsers navigating in the address bar attach Fetch Metadata navigation headers
  if (secDest === "document" || secMode === "navigate" || secUser === "?1") return true;
  // Explicit HTML-only request (never sent by game:HttpGet which sends */* or empty Accept)
  if (accept.includes("text/html") && !accept.includes("*/*")) return true;
  return false;
}

function readBundledScript(filename) {
  if (SCRIPT_CACHE.has(filename)) return SCRIPT_CACHE.get(filename);
  const fullPath = path.join(SCRIPTS_DIR, filename);
  if (!fs.existsSync(fullPath)) return null;
  const text = fs.readFileSync(fullPath, "utf8");
  SCRIPT_CACHE.set(filename, text);
  return text;
}

function buildWebHopInGame(host) {
  const endpoint = `https://${host}/api/recent`;
  return `-- YuseiHub • Web Hop In-Game (New Year 2027 Edition)
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local HUB_ENDPOINT = "${endpoint}"
local function fetchServers(eventName)
    local q = eventName and ("?name=" .. HttpService:UrlEncode(eventName) .. "&limit=25") or "?limit=60"
    local ok, raw = pcall(function() return game:HttpGet(HUB_ENDPOINT .. q) end)
    if not ok then return {} end
    local okJ, parsed = pcall(function() return HttpService:JSONDecode(raw) end)
    return (okJ and parsed and parsed.success and parsed.data) or {}
end

local function hopJob(jobid)
    local ok = pcall(function()
        ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", jobid)
    end)
    if not ok then
        TeleportService:TeleportToPlaceInstance(game.PlaceId, jobid, Players.LocalPlayer)
    end
end

local target = (getgenv and getgenv().YuseiHopTarget) or "Mirage"
local list = fetchServers(target)
for _, sv in ipairs(list) do
    if sv and sv.jobid and (tonumber(sv.Players) or 0) < 12 then
        hopJob(sv.jobid)
        break
    end
end
`;
}

module.exports = async function handler(req, res) {
  res.setHeader("Access-Control-Allow-Origin", "*");
  res.setHeader("Access-Control-Allow-Methods", "GET, OPTIONS");
  res.setHeader("Access-Control-Allow-Headers", "*");
  res.setHeader("X-Content-Type-Options", "nosniff");
  res.setHeader("Cache-Control", "no-store");

  if (req.method === "OPTIONS") return res.status(204).end();
  if (req.method !== "GET") return res.status(405).end("-- Method not allowed");

  if (isBrowserNavigation(req)) {
    res.setHeader("Content-Type", "text/html; charset=utf-8");
    return res.status(403).end(`<!DOCTYPE html><html lang="vi"><head><meta charset="utf-8"><title>YuseiHub · Protected</title>
<style>body{margin:0;min-height:100vh;display:grid;place-items:center;background:#070507;color:#faf6f2;font-family:system-ui,sans-serif}
.box{padding:28px 32px;border-radius:18px;background:#120b0f;border:1px solid rgba(245,196,105,.32);text-align:center;max-width:420px}
h1{margin:0 0 8px;font-size:20px;color:#f5c469}p{margin:0;font-size:13.5px;color:#a8999c;line-height:1.6}</style></head>
<body><div class="box"><h1>YuseiHub · Protected Endpoint</h1><p>Endpoint này chỉ phục vụ khởi chạy trực tiếp bên trong Roblox thông qua lệnh loadstring.</p></div></body></html>`);
  }

  const mode = String((req.query && req.query.m) || "loader").toLowerCase().trim();
  const host = String((req.headers && req.headers.host) || "yuseihub.vercel.app");

  if (mode === "webhop") {
    res.setHeader("Content-Type", "text/plain; charset=utf-8");
    return res.status(200).end(buildWebHopInGame(host));
  }

  const filename = MODE_FILES[mode];
  if (!filename) {
    res.setHeader("Content-Type", "text/plain; charset=utf-8");
    return res.status(404).end("-- YuseiHub: invalid mode");
  }

  try {
    let body = readBundledScript(filename);
    if (!body) {
      res.setHeader("Content-Type", "text/plain; charset=utf-8");
      return res.status(500).end("-- YuseiHub: script bundle unavailable");
    }
    const preamble = MAIN_PREAMBLE[mode];
    if (preamble) {
      body = preamble + body;
    }
    res.setHeader("Content-Type", "text/plain; charset=utf-8");
    return res.status(200).end(body);
  } catch (err) {
    console.error("[YuseiHub Gateway]", err);
    res.setHeader("Content-Type", "text/plain; charset=utf-8");
    return res.status(500).end("-- YuseiHub: gateway read error");
  }
};
