/* ==========================================================================
   YuseiHub Web Hop Pro — New Year Edition
   100% Faithful Port of Original Web Hop Source:
   • 17 Exact Categories & Upstream Name Mappings (/api/recent)
   • Real Players (capital P), createdAt ISO live age, SEA_OF mapping, latency
   • Full Server Browser (Search /, Sea 1-3, Open <12, Fresh <90s, Sort, Ring)
   • Full Auto Hop Radar (Target, Age/Players/Interval sliders, Action, Sound,
     Discord Webhook + Test, Tried History, Animated Radar Sweep, Live Log)
   • 1-Click Join Roblox (roblox://), Copy JobId, Copy Lua Teleport, Menu Hop Modal
   ========================================================================== */
window.YuseiWebHop = (function () {
  "use strict";

  const RELAY_ENDPOINT = "/api/recent";
  const MAX_PLAYERS = 12;

  const SEA_OF = {
    2753915549: 1, 85211729168715: 1,
    4442272183: 2, 79091703265657: 2,
    7449423635: 3, 100117331123089: 3,
  };

  const SVG_ICONS = {
    all: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><circle cx="12" cy="12" r="9"/><ellipse cx="12" cy="12" rx="4.2" ry="9" opacity="0.72"/><line x1="3" y1="12" x2="21" y2="12" opacity="0.72"/></svg>`,
    autohop: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><circle cx="12" cy="12" r="9" opacity="0.4"/><circle cx="12" cy="12" r="5" opacity="0.68"/><line x1="12" y1="12" x2="12" y2="3" stroke-width="2"/><circle cx="12" cy="12" r="1.6" fill="currentColor"/></svg>`,
    "Server 4 Hours": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M6 3h12M6 21h12"/><path d="M7 3v3l5 6-5 6v3h10v-3l-5-6 5-6V3"/><path d="M10 17h4" stroke-width="2" opacity="0.8"/></svg>`,
    "Pirate Raid": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M5 3v18"/><path d="M5 4h13l-2.8 4.5L18 13H5" fill="currentColor" fill-opacity="0.18"/><circle cx="10.2" cy="8.5" r="1.2" fill="currentColor"/></svg>`,
    "Haki Colors": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><polygon points="12 2 20 8.5 16.5 20.5 7.5 20.5 4 8.5" fill="currentColor" fill-opacity="0.16"/><path d="M12 2v18.5M4 8.5h16M7.5 20.5L12 12l4.5 8.5" opacity="0.65"/></svg>`,
    "Rip Indra": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><polygon points="13 2 3.5 13.5 11.5 13.5 10.5 22 20.5 10.5 12.5 10.5 13 2" fill="currentColor" fill-opacity="0.22"/></svg>`,
    "Dough King": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M3 17l2.5-9 6.5 5 6.5-5L21 17z" fill="currentColor" fill-opacity="0.2"/><path d="M4 20h16" stroke-width="2"/><circle cx="12" cy="5.5" r="1.4" fill="currentColor"/></svg>`,
    "Cake Queen": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="13" width="16" height="7" rx="2" fill="currentColor" fill-opacity="0.18"/><path d="M4 15.5c2 1.8 4-1.8 6 0s4-1.8 6 0 4-1.8 4 0"/><path d="M12 13V8"/><path d="M12 4.2c1.2 1.4 1.4 2.7 0 3.6-1.4-.9-1.2-2.2 0-3.6z" fill="currentColor" stroke="none"/></svg>`,
    "Cake Prince": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M4 16l2-7 6 4 6-4 2 7H4z" fill="currentColor" fill-opacity="0.18"/><path d="M6 19h12"/><circle cx="6" cy="7.5" r="1" fill="currentColor"/><circle cx="12" cy="6" r="1.2" fill="currentColor"/><circle cx="18" cy="7.5" r="1" fill="currentColor"/></svg>`,
    "Darkbeard": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><circle cx="12" cy="12" r="5" fill="currentColor" fill-opacity="0.3"/><ellipse cx="12" cy="12" rx="10" ry="4" transform="rotate(-24 12 12)"/></svg>`,
    "Cursed Captain": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="11" r="6" fill="currentColor" fill-opacity="0.14"/><circle cx="9.8" cy="10.5" r="1" fill="currentColor"/><circle cx="14.2" cy="10.5" r="1" fill="currentColor"/><path d="M9.5 16.5v2.5h5v-2.5"/><path d="M3 12h2M19 12h2" opacity="0.6"/></svg>`,
    "Tyrant of Skies": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M12 6c-3-2-7-2-10 0 2 3.5 5 5 8 5.5L12 18l2-6.5c3-.5 6-2 8-5.5-3-2-7-2-10 0z" fill="currentColor" fill-opacity="0.18"/></svg>`,
    "Soul Reaper": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2.5c2 3.8 6 6.2 6 11a6 6 0 1 1-12 0c0-3 1.7-5 3.3-6.5.2 2.2 1.2 3.2 2 3.4-.6-2.8 0-5.7.7-7.9z" fill="currentColor" fill-opacity="0.22"/></svg>`,
    "Mirage Island": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M4 18c2-1.8 4-1.8 6 0s4 1.8 6 0 4-1.8 4 0"/><path d="M12 16c-.5-4.5.5-7 2-9"/><path d="M14 7c-2.5-1.5-5.5-.5-7 1.5M14 7c2.5-1.5 5.2-.5 6.5 1.5M14 7c-1.8-2.8-3.8-3.5-5.5-3"/></svg>`,
    "Full Moon": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><circle cx="12" cy="12" r="6.8" fill="currentColor" fill-opacity="0.24"/><circle cx="10" cy="10" r="1" fill="currentColor" opacity="0.5"/><circle cx="14.5" cy="13.5" r="1.3" fill="currentColor" opacity="0.4"/><circle cx="12" cy="12" r="10" stroke-dasharray="2 4" opacity="0.55"/></svg>`,
    "Legendary Swords": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M4 20l13-13 3-3-3 1-13 13"/><path d="M20 20L7 7 4 4l1 3 13 13"/><path d="M5.5 14.5l4 4M18.5 14.5l-4 4"/></svg>`,
    "Khác": `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"><path d="M12 3l1.9 5.3L19 10l-5.1 1.7L12 17l-1.9-5.3L5 10l5.1-1.7z" fill="currentColor" fill-opacity="0.2"/><path d="M18.5 15l.7 2 2 .7-2 .7-.7 2-.7-2-2-.7 2-.7z" fill="currentColor" stroke="none"/></svg>`,
    joinArrow: `<svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg>`,
    copy: `<svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"/></svg>`,
    play: `<svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor"><polygon points="6 4 20 12 6 20 6 4"/></svg>`,
    stop: `<svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor"><rect x="6" y="6" width="12" height="12" rx="2"/></svg>`,
  };

  // EXACT 17 categories & exact upstream event names from original Web Hop source
  const GROUPS = [
    { id: "all", title: "Tất cả", names: null, color: "#f5c469" },
    { id: "autohop", title: "Auto Hop", names: null, color: "#34d399", special: true },
    { id: "Server 4 Hours", title: "Server 4 Hours", names: ["Near4Hours"], color: "#ffd166" },
    { id: "Pirate Raid", title: "Pirate Raid", names: ["Raid Castle"], color: "#ff5d78" },
    { id: "Haki Colors", title: "Haki Colors", names: ["Snow White", "Pure Red", "Winter Sky"], color: "#ff9ad0" },
    { id: "Rip Indra", title: "Rip Indra", names: ["Rip Indra"], color: "#a88bff" },
    { id: "Dough King", title: "Dough King", names: ["Dough King"], color: "#ff9852" },
    { id: "Cake Queen", title: "Cake Queen", names: ["Cake Queen"], color: "#ff7ea2" },
    { id: "Cake Prince", title: "Cake Prince", names: ["Cake Prince"], color: "#e298ff" },
    { id: "Darkbeard", title: "Darkbeard", names: ["Darkbeard"], color: "#7e8cff" },
    { id: "Cursed Captain", title: "Cursed Captain", names: ["Cursed Captain"], color: "#4fd8c4" },
    { id: "Tyrant of Skies", title: "Tyrant of Skies", names: ["Tyrant of the Skies"], color: "#38bdf8" },
    { id: "Soul Reaper", title: "Soul Reaper", names: ["Soul Reaper"], color: "#ff647c" },
    { id: "Mirage Island", title: "Mirage Island", names: ["Mirage"], color: "#34d399" },
    { id: "Full Moon", title: "Full Moon", names: ["FullMoon"], color: "#ffe58f" },
    { id: "Legendary Swords", title: "Legendary Swords", names: ["Oroshi", "Saishi", "Shizu"], color: "#58e8a2" },
    { id: "Khác", title: "Khác", names: [], color: "#a8bdd4" },
  ];

  const KNOWN_NAMES = new Set();
  GROUPS.forEach((g) => { if (Array.isArray(g.names)) g.names.forEach((n) => KNOWN_NAMES.add(n)); });

  const $ = (id) => document.getElementById(id);

  function loadStoredTried() {
    try {
      const arr = JSON.parse(localStorage.getItem("ysh_tried") || "[]");
      return new Set(Array.isArray(arr) ? arr : []);
    } catch (_) { return new Set(); }
  }

  const state = {
    activeGroup: "all",
    seaFilter: "all",
    onlyOpen: false,
    onlyFresh: false,
    sortBy: "newest",
    search: "",
    records: [],
    counts: {},
    loading: false,
    isDemo: false,
    latency: 0,
    tried: loadStoredTried(),
    refreshSec: 15,
    refreshLeft: 15,
    autoRunning: false,
    autoTimer: null,
    autoEvent: "Rip Indra",
    autoMaxAge: 90,
    autoMaxPlayers: 11,
    autoInterval: 5,
    autoSea: "all",
    autoAction: "roblox",
    autoSound: (function () { try { return localStorage.getItem("ysh_sound") !== "0"; } catch (_) { return true; } })(),
    webhookUrl: (function () { try { return localStorage.getItem("ysh_webhook") || ""; } catch (_) { return ""; } })(),
  };

  function esc(s) {
    return String(s ?? "")
      .replace(/&/g, "&amp;").replace(/</g, "&lt;")
      .replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
  }

  function toast(msg) {
    if (window.showSiteToast) window.showSiteToast(msg);
  }

  function copyText(text, label) {
    const done = () => {
      if (window.YuseiAudio) window.YuseiAudio.playClick(1.22);
      toast(label || "Đã sao chép!");
    };
    if (navigator.clipboard && navigator.clipboard.writeText) {
      navigator.clipboard.writeText(text).then(done).catch(() => fallbackCopy(text, done));
    } else {
      fallbackCopy(text, done);
    }
  }

  function fallbackCopy(text, onDone) {
    try {
      const ta = document.createElement("textarea");
      ta.value = text;
      ta.style.cssText = "position:fixed;opacity:0;";
      document.body.appendChild(ta);
      ta.select();
      document.execCommand("copy");
      document.body.removeChild(ta);
      onDone && onDone();
    } catch (_) {}
  }

  function playAlertChime() {
    if (!state.autoSound) return;
    if (window.YuseiAudio && window.YuseiAudio.playAlert) {
      window.YuseiAudio.playAlert();
      return;
    }
  }

  async function fetchWithTimeout(url, ms = 10000) {
    const controller = new AbortController();
    const timer = setTimeout(() => controller.abort(), ms);
    try {
      const res = await fetch(url, { signal: controller.signal, cache: "no-store" });
      if (!res.ok) throw new Error(`HTTP ${res.status}`);
      return await res.json();
    } finally {
      clearTimeout(timer);
    }
  }

  async function fetchServerData(query) {
    if (!location.protocol.startsWith("http")) {
      throw new Error("Offline preview");
    }
    const t0 = performance.now();
    const json = await fetchWithTimeout(`${RELAY_ENDPOINT}?${query}`, 10000);
    if (json && json.success === true && Array.isArray(json.data)) {
      state.latency = Math.round(performance.now() - t0);
      return json.data;
    }
    throw new Error("Invalid response");
  }

  function generateDemoRecords() {
    const now = Date.now();
    const sampleEvents = [
      { name: "Rip Indra", placeid: 7449423635 },
      { name: "Dough King", placeid: 7449423635 },
      { name: "Mirage", placeid: 7449423635 },
      { name: "FullMoon", placeid: 7449423635 },
      { name: "Cake Prince", placeid: 7449423635 },
      { name: "Cake Queen", placeid: 7449423635 },
      { name: "Tyrant of the Skies", placeid: 7449423635 },
      { name: "Soul Reaper", placeid: 7449423635 },
      { name: "Raid Castle", placeid: 7449423635 },
      { name: "Near4Hours", placeid: 7449423635 },
      { name: "Darkbeard", placeid: 4442272183 },
      { name: "Cursed Captain", placeid: 4442272183 },
      { name: "Oroshi", placeid: 4442272183 },
      { name: "Saishi", placeid: 4442272183 },
      { name: "Shizu", placeid: 4442272183 },
      { name: "Winter Sky", placeid: 7449423635 },
      { name: "Pure Red", placeid: 4442272183 },
      { name: "Snow White", placeid: 7449423635 },
      { name: "Kitsune Island", placeid: 7449423635 },
    ];
    const uuid = () => "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx".replace(/[xy]/g, (c) => {
      const r = Math.floor(Math.random() * 16);
      return (c === "x" ? r : (r & 0x3) | 0x8).toString(16);
    });
    const list = [];
    sampleEvents.forEach((ev, idx) => {
      const count = idx < 6 ? 2 : 1;
      for (let i = 0; i < count; i++) {
        const age = Math.floor(Math.random() * 200) + 6;
        list.push({
          jobid: uuid(),
          name: ev.name,
          placeid: ev.placeid,
          Players: Math.floor(Math.random() * 11) + 1,
          createdAt: new Date(now - age * 1000).toISOString(),
        });
      }
    });
    return list;
  }

  // Exact upstream schema normalization (Players with capital P, createdAt ISO, jobid deduplication)
  function normalizeRecords(rawList) {
    const seen = new Set();
    const out = [];
    for (const r of rawList) {
      if (!r || typeof r.jobid !== "string" || !r.jobid || seen.has(r.jobid)) continue;
      const ts = typeof r.createdAt === "string" ? Date.parse(r.createdAt) : Number(r.createdAt || Date.now());
      if (Number.isNaN(ts)) continue;
      seen.add(r.jobid);
      const placeid = Number(r.placeid) || 7449423635;
      const players = Number(r.Players ?? r.players ?? 0) || 0;
      out.push({
        jobid: r.jobid,
        name: String(r.name || "Unknown"),
        placeid,
        sea: SEA_OF[placeid] || 3,
        players,
        createdMs: ts,
      });
    }
    return out;
  }

  function getAgeSec(ms) { return Math.max(0, Math.floor((Date.now() - ms) / 1000)); }
  function formatAge(sec) {
    if (sec < 60) return `${sec} giây trước`;
    if (sec < 3600) return `${Math.floor(sec / 60)} phút trước`;
    return `${Math.floor(sec / 3600)} giờ trước`;
  }

  function getCategoryMeta(eventName) {
    for (const g of GROUPS) {
      if (Array.isArray(g.names) && g.names.includes(eventName)) return g;
    }
    return GROUPS[GROUPS.length - 1];
  }

  function recomputeCounts() {
    const counts = { all: state.records.length };
    GROUPS.forEach((g) => {
      if (g.id === "all" || g.id === "autohop") return;
      if (g.id === "Khác") {
        counts[g.id] = state.records.filter((r) => !KNOWN_NAMES.has(r.name)).length;
      } else {
        counts[g.id] = state.records.filter((r) => g.names.includes(r.name)).length;
      }
    });
    state.counts = counts;
  }

  function updateNetStatusUI(isLive) {
    const badge = $("whBadge");
    const banner = $("whDemoBanner");
    if (badge) {
      badge.textContent = isLive ? `LIVE • ${state.latency}ms` : "Xem trước";
      badge.style.color = isLive ? "var(--jade)" : "var(--gold)";
      badge.style.borderColor = isLive ? "rgba(52,211,153,0.42)" : "rgba(245,196,105,0.42)";
    }
    if (banner) banner.classList.toggle("hidden", isLive);
  }

  function updateTelemetry() {
    const elT = $("whTotal"), elF = $("whFresh"), elO = $("whOpen"), elL = $("whLatency"), elTr = $("whTriedCount");
    if (elT) elT.textContent = String(state.records.length);
    if (elF) elF.textContent = String(state.records.filter((r) => getAgeSec(r.createdMs) <= 90).length);
    if (elO) elO.textContent = String(state.records.filter((r) => r.players < MAX_PLAYERS).length);
    if (elL) elL.textContent = state.isDemo ? "Preview" : `${state.latency}ms`;
    if (elTr) elTr.textContent = String(state.tried.size);
  }

  function renderSkeletons() {
    const grid = $("whGrid");
    if (!grid) return;
    grid.innerHTML = Array.from({ length: 6 }).map(() => `
      <div class="sv-card">
        <div class="wh-skel" style="height:18px;width:62%"></div>
        <div class="wh-skel" style="height:12px;width:45%"></div>
        <div class="wh-skel" style="height:7px;width:100%"></div>
        <div class="wh-skel" style="height:26px;width:100%"></div>
        <div style="display:flex;gap:6px"><div class="wh-skel" style="height:32px;flex:1"></div><div class="wh-skel" style="height:32px;width:54px"></div></div>
      </div>`).join("");
  }

  async function loadCurrentCategory(forceAll = false) {
    if (state.loading) return;
    state.loading = true;
    if (state.records.length === 0) renderSkeletons();

    const group = GROUPS.find((g) => g.id === state.activeGroup) || GROUPS[0];
    try {
      let raw = [];
      if (forceAll || group.id === "all" || group.id === "autohop" || group.id === "Khác") {
        raw = await fetchServerData("limit=300");
      } else {
        const results = await Promise.all(
          group.names.map((n) => fetchServerData(`name=${encodeURIComponent(n)}&limit=100`))
        );
        raw = results.flat();
      }
      state.records = normalizeRecords(raw);
      state.isDemo = false;
      updateNetStatusUI(true);
    } catch (_) {
      state.records = normalizeRecords(generateDemoRecords());
      state.isDemo = true;
      state.latency = 0;
      updateNetStatusUI(false);
    } finally {
      state.loading = false;
      recomputeCounts();
      renderCategories();
      renderServers();
      updateTelemetry();
    }
  }

  function getFilteredServers() {
    const group = GROUPS.find((g) => g.id === state.activeGroup) || GROUPS[0];
    const q = state.search.trim().toLowerCase();
    const list = state.records.filter((r) => {
      if (group.id === "Khác") {
        if (KNOWN_NAMES.has(r.name)) return false;
      } else if (Array.isArray(group.names) && group.names.length > 0) {
        if (!group.names.includes(r.name)) return false;
      }
      if (state.seaFilter !== "all" && String(r.sea) !== String(state.seaFilter)) return false;
      if (state.onlyOpen && r.players >= MAX_PLAYERS) return false;
      if (state.onlyFresh && getAgeSec(r.createdMs) > 90) return false;
      if (q && !r.name.toLowerCase().includes(q) && !r.jobid.toLowerCase().includes(q)) return false;
      return true;
    });
    list.sort((a, b) => {
      if (state.sortBy === "least") return a.players - b.players || b.createdMs - a.createdMs;
      if (state.sortBy === "most") return b.players - a.players || b.createdMs - a.createdMs;
      return b.createdMs - a.createdMs;
    });
    return list;
  }

  function renderCategories() {
    const wrap = $("whCats");
    if (!wrap) return;
    wrap.innerHTML = "";
    GROUPS.forEach((g) => {
      const isActive = state.activeGroup === g.id;
      const count = g.id === "autohop" ? (state.autoRunning ? "ON" : "") : (state.counts[g.id] ?? "");
      const ico = SVG_ICONS[g.id] || SVG_ICONS["Khác"];
      const btn = document.createElement("button");
      btn.className = "wh-cat" + (isActive ? " active" : "");
      btn.innerHTML = `
        <span class="wh-cat-l">
          <span style="width:20px;height:20px;border-radius:6px;padding:2px;display:inline-flex;align-items:center;justify-content:center;color:${g.color};background:${g.color}1a;border:1px solid ${g.color}40;flex-shrink:0">${ico}</span>
          <span>${esc(g.title)}</span>
        </span>
        ${count !== "" ? `<span class="mono" style="font-size:10.5px;padding:1px 6px;border-radius:6px;background:${g.id === "autohop" && state.autoRunning ? "rgba(52,211,153,0.2)" : "rgba(255,255,255,0.06)"};color:${g.id === "autohop" && state.autoRunning ? "var(--jade)" : "var(--gold)"}">${esc(count)}</span>` : ""}
      `;
      btn.onclick = () => {
        if (window.YuseiAudio) window.YuseiAudio.playClick(1.12);
        selectGroup(g.id);
      };
      wrap.appendChild(btn);
    });
  }

  function markTried(jobid) {
    state.tried.add(jobid);
    try { localStorage.setItem("ysh_tried", JSON.stringify(Array.from(state.tried).slice(-150))); } catch (_) {}
    const elTr = $("whTriedCount");
    if (elTr) elTr.textContent = String(state.tried.size);
  }

  function joinRobloxServer(r) {
    markTried(r.jobid);
    const uri = `roblox://experiences/start?placeId=${encodeURIComponent(r.placeid)}&gameInstanceId=${encodeURIComponent(r.jobid)}`;
    try { window.location.href = uri; } catch (_) {}
    if (window.YuseiAudio) window.YuseiAudio.playLaunch();
    toast(`Đang mở Roblox: ${r.name} (Sea ${r.sea})`);
    renderServers();
  }

  function renderServers() {
    const grid = $("whGrid");
    if (!grid) return;
    const list = getFilteredServers();
    const resTxt = $("whResultCount");
    if (resTxt) resTxt.textContent = `Hiển thị ${list.length} server`;

    if (list.length === 0) {
      grid.innerHTML = `<div style="grid-column:1/-1;text-align:center;padding:42px 16px;color:var(--sub)">
        <strong style="display:block;color:var(--text);font-size:15px;margin-bottom:4px">Không tìm thấy server phù hợp</strong>
        Thử bỏ bớt bộ lọc Sea / Mới hoặc nhấn phím R để quét lại.
      </div>`;
      return;
    }

    const frag = document.createDocumentFragment();
    list.forEach((r) => {
      const meta = getCategoryMeta(r.name);
      const ico = SVG_ICONS[meta.id] || SVG_ICONS["Khác"];
      const age = getAgeSec(r.createdMs);
      const freshColor = age <= 90 ? "var(--jade)" : age <= 300 ? "var(--gold)" : "var(--dim)";
      const pct = Math.min(100, Math.round((r.players / MAX_PLAYERS) * 100));
      const isTried = state.tried.has(r.jobid);

      const card = document.createElement("div");
      card.className = "sv-card";
      card.innerHTML = `
        <div style="display:flex;align-items:flex-start;justify-content:space-between;gap:8px">
          <div style="display:flex;align-items:center;gap:9px;min-width:0">
            <span style="width:34px;height:34px;border-radius:10px;padding:6px;display:inline-flex;align-items:center;justify-content:center;color:${meta.color};background:${meta.color}1e;border:1px solid ${meta.color}48;flex-shrink:0">${ico}</span>
            <div style="min-width:0">
              <strong style="display:block;font-size:13.5px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis">${esc(r.name)}</strong>
              <div style="display:flex;align-items:center;gap:6px;font-size:11px;color:var(--sub);margin-top:2px">
                <span style="width:6px;height:6px;border-radius:50%;background:${freshColor};box-shadow:0 0 6px ${freshColor};flex-shrink:0"></span>
                <span class="wh-live-age" data-ts="${r.createdMs}">${formatAge(age)}</span>
              </div>
            </div>
          </div>
          <div style="display:flex;align-items:center;gap:5px;flex-shrink:0">
            ${isTried ? `<span style="font-size:10px;font-weight:700;padding:2px 7px;border-radius:99px;background:rgba(255,255,255,0.08);color:var(--sub)">Đã thử</span>` : ""}
            <span class="brand-tag">Sea ${r.sea}</span>
          </div>
        </div>

        <div>
          <div style="display:flex;justify-content:space-between;font-size:11px;margin-bottom:5px">
            <span style="color:var(--sub)">Người chơi</span>
            <span class="mono" style="font-weight:800;color:${r.players >= MAX_PLAYERS ? "#fb7185" : "var(--text)"}">${r.players} / ${MAX_PLAYERS}</span>
          </div>
          <div class="wh-prog"><div style="width:${pct}%"></div></div>
        </div>

        <div title="${esc(r.jobid)}" class="mono" style="padding:6px 9px;border-radius:9px;background:rgba(0,0,0,0.36);border:1px solid rgba(255,255,255,0.07);font-size:10.5px;color:var(--sub);overflow:hidden;text-overflow:ellipsis;white-space:nowrap">
          ID: ${esc(r.jobid)}
        </div>

        <div style="display:flex;gap:6px">
          <button class="sv-btn primary" data-join style="gap:5px"><span>Vào Game</span>${SVG_ICONS.joinArrow}</button>
          <button class="sv-btn" data-cp-id style="flex:0 0 auto;padding:7px 10px;gap:4px" title="Sao chép JobId">${SVG_ICONS.copy}<span>ID</span></button>
          <button class="sv-btn" data-cp-lua style="flex:0 0 auto;padding:7px 10px" title="Sao chép lệnh Lua Teleport">Lua</button>
        </div>`;

      card.querySelector("[data-join]").onclick = () => joinRobloxServer(r);
      card.querySelector("[data-cp-id]").onclick = () => copyText(r.jobid, `Đã copy JobId (${r.name})`);
      card.querySelector("[data-cp-lua]").onclick = () => {
        const lua = `game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", "${r.jobid}")`;
        copyText(lua, `Đã copy lệnh Lua (${r.name})`);
      };
      frag.appendChild(card);
    });
    grid.innerHTML = "";
    grid.appendChild(frag);
  }

  function selectGroup(id) {
    state.activeGroup = id;
    const isAuto = id === "autohop";
    const bv = $("whBrowserView"), av = $("whAutoHopView");
    if (bv) bv.classList.toggle("hidden", isAuto);
    if (av) av.classList.toggle("hidden", !isAuto);
    renderCategories();
    if (!isAuto) loadCurrentCategory();
  }

  /* ---------------- AUTO HOP RADAR + DISCORD WEBHOOK ---------------- */
  function addRadarLog(msg, color = "var(--sub)") {
    const list = $("whRadarLog");
    if (!list) return;
    if (list.children.length === 1 && list.textContent.includes("Chưa có hoạt động")) list.innerHTML = "";
    const time = new Date().toLocaleTimeString("vi-VN", { hour12: false });
    const row = document.createElement("div");
    row.className = "wh-log-row";
    row.style.color = color;
    row.innerHTML = `<span class="mono" style="opacity:0.55;margin-right:7px">[${time}]</span>${msg}`;
    list.prepend(row);
    while (list.children.length > 40) list.lastChild.remove();
  }

  async function sendDiscordWebhook(r) {
    if (!state.webhookUrl || !state.webhookUrl.startsWith("https://discord.com/api/webhooks/")) return;
    try {
      await fetch(state.webhookUrl, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          username: "YuseiHub Web Hop",
          embeds: [{
            title: `Tìm thấy Server: ${r.name}`,
            color: 0xf5c469,
            fields: [
              { name: "Sea", value: `Sea ${r.sea}`, inline: true },
              { name: "Người chơi", value: `${r.players}/${MAX_PLAYERS}`, inline: true },
              { name: "Tuổi", value: formatAge(getAgeSec(r.createdMs)), inline: true },
              { name: "JobId", value: `\`\`\`${r.jobid}\`\`\`` },
            ],
            footer: { text: "YuseiHub Web Hop • New Year Edition" },
            timestamp: new Date().toISOString(),
          }],
        }),
      });
    } catch (_) {}
  }

  function matchAutoHop(list, group) {
    const candidates = list.filter((r) => {
      if (group.id === "Khác" && KNOWN_NAMES.has(r.name)) return false;
      if (Array.isArray(group.names) && group.names.length > 0 && !group.names.includes(r.name)) return false;
      if (state.autoSea !== "all" && String(r.sea) !== String(state.autoSea)) return false;
      if (r.players > state.autoMaxPlayers) return false;
      if (getAgeSec(r.createdMs) > state.autoMaxAge) return false;
      if (state.tried.has(r.jobid)) return false;
      return true;
    }).sort((a, b) => b.createdMs - a.createdMs);

    if (candidates.length > 0) {
      const target = candidates[0];
      markTried(target.jobid);
      playAlertChime();
      sendDiscordWebhook(target);
      addRadarLog(`KHỚP: <strong>${esc(target.name)}</strong> | Sea ${target.sea} | ${target.players}/12 | ${formatAge(getAgeSec(target.createdMs))}`, "var(--jade)");

      if (state.autoAction === "roblox") {
        joinRobloxServer(target);
      } else if (state.autoAction === "copy") {
        copyText(target.jobid, `Auto Hop đã copy JobId: ${target.name}`);
      } else {
        toast(`Tìm thấy ${target.name} (Sea ${target.sea} • ${target.players}/12)`);
      }
    } else {
      addRadarLog(`Đang quét "${esc(group.title)}" — chưa có server mới thỏa điều kiện.`);
    }
  }

  async function runAutoHopTick() {
    if (!state.autoRunning) return;
    const group = GROUPS.find((g) => g.id === state.autoEvent) || GROUPS[0];
    try {
      let raw = [];
      if (group.id === "all" || group.id === "Khác") {
        raw = await fetchServerData("limit=300");
      } else {
        const results = await Promise.all(
          group.names.map((n) => fetchServerData(`name=${encodeURIComponent(n)}&limit=100`))
        );
        raw = results.flat();
      }
      state.isDemo = false;
      updateNetStatusUI(true);
      matchAutoHop(normalizeRecords(raw), group);
    } catch (_) {
      state.isDemo = true;
      updateNetStatusUI(false);
      matchAutoHop(normalizeRecords(generateDemoRecords()), group);
    }
  }

  function toggleAutoHop() {
    state.autoRunning = !state.autoRunning;
    const btn = $("whToggleAutoBtn");
    const badge = $("whRadarBadge");
    const orb = $("whRadarOrb");
    const head = $("whRadarHeadline");
    const sub = $("whRadarSub");

    if (state.autoRunning) {
      if (btn) btn.innerHTML = `${SVG_ICONS.stop}<span>Dừng Auto Hop Radar</span>`;
      if (badge) { badge.textContent = "ĐANG QUÉT LIVE"; badge.style.color = "var(--jade)"; badge.style.background = "rgba(52,211,153,0.18)"; }
      if (head) head.textContent = `Đang săn: ${state.autoEvent}`;
      if (sub) sub.textContent = `Quét mỗi ${state.autoInterval}s • Tuổi tối đa ${state.autoMaxAge}s • Tối đa ${state.autoMaxPlayers}/12 người`;
      if (orb) orb.classList.add("scanning");
      addRadarLog(`Bắt đầu Auto Hop Radar cho "${esc(state.autoEvent)}"`, "var(--gold)");
      runAutoHopTick();
      state.autoTimer = setInterval(runAutoHopTick, state.autoInterval * 1000);
    } else {
      clearInterval(state.autoTimer);
      state.autoTimer = null;
      if (btn) btn.innerHTML = `${SVG_ICONS.play}<span>Bắt đầu Auto Hop Radar</span>`;
      if (badge) { badge.textContent = "ĐANG TẮT"; badge.style.color = "var(--sub)"; badge.style.background = "rgba(255,255,255,0.08)"; }
      if (head) head.textContent = "Đã dừng Radar";
      if (sub) sub.textContent = "Bấm nút bên dưới hoặc nhấn Space để tiếp tục quét.";
      if (orb) orb.classList.remove("scanning");
      addRadarLog("Đã dừng Auto Hop Radar.", "var(--gold)");
    }
    renderCategories();
  }

  function buildLuaMenuSnippet() {
    const endpoint = location.protocol.startsWith("http")
      ? `${location.origin}/api/recent`
      : "https://yuseihub.vercel.app/api/recent";
    return `-- YuseiHub • Menu Hop In-Game (New Year Edition)
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local HUB_ENDPOINT = "${endpoint}"
local function fetchServers(eventName)
    local q = eventName and ("?name=" .. HttpService:UrlEncode(eventName) .. "&limit=20") or "?limit=50"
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

-- Vi du: tu dong vao server Mirage moi nhat
local list = fetchServers("Mirage")
if list[1] and list[1].jobid then
    hopJob(list[1].jobid)
end`;
  }

  function init() {
    if (!$("whCats")) return;

    // Populate Auto Hop event selector
    const autoSel = $("whAutoEvent");
    if (autoSel) {
      autoSel.innerHTML = "";
      GROUPS.filter((g) => g.id !== "autohop").forEach((g) => {
        const opt = document.createElement("option");
        opt.value = g.id;
        opt.textContent = g.title;
        if (g.id === state.autoEvent) opt.selected = true;
        autoSel.appendChild(opt);
      });
      autoSel.onchange = (e) => { state.autoEvent = e.target.value; };
    }

    // Filters & sorting
    document.querySelectorAll("[data-sea]").forEach((b) => {
      b.onclick = () => {
        state.seaFilter = b.dataset.sea;
        document.querySelectorAll("[data-sea]").forEach((x) => x.classList.toggle("active", x === b));
        if (window.YuseiAudio) window.YuseiAudio.playClick(1.1);
        renderServers();
      };
    });

    const openBtn = $("whOpenBtn");
    if (openBtn) openBtn.onclick = () => {
      state.onlyOpen = !state.onlyOpen;
      openBtn.classList.toggle("active", state.onlyOpen);
      if (window.YuseiAudio) window.YuseiAudio.playToggle(state.onlyOpen);
      renderServers();
    };

    const freshBtn = $("whFreshBtn");
    if (freshBtn) freshBtn.onclick = () => {
      state.onlyFresh = !state.onlyFresh;
      freshBtn.classList.toggle("active", state.onlyFresh);
      if (window.YuseiAudio) window.YuseiAudio.playToggle(state.onlyFresh);
      renderServers();
    };

    const sortSel = $("whSort");
    if (sortSel) sortSel.onchange = (e) => { state.sortBy = e.target.value; renderServers(); };

    const searchEl = $("whSearch");
    if (searchEl) searchEl.addEventListener("input", (e) => { state.search = e.target.value; renderServers(); });

    const refreshSel = $("whAutoRefreshSel");
    if (refreshSel) refreshSel.onchange = (e) => {
      state.refreshSec = Number(e.target.value);
      state.refreshLeft = state.refreshSec;
    };

    const doRefresh = () => {
      if (window.YuseiAudio) window.YuseiAudio.playClick(1.18);
      state.refreshLeft = state.refreshSec;
      loadCurrentCategory();
    };
    if ($("whRefresh")) $("whRefresh").onclick = doRefresh;
    if ($("whBadge")) $("whBadge").onclick = doRefresh;
    if ($("whRetryLive")) $("whRetryLive").onclick = doRefresh;

    // Auto Hop controls
    const bindRange = (id, valId, key, fmt) => {
      const el = $(id);
      if (!el) return;
      el.oninput = (e) => {
        state[key] = Number(e.target.value);
        const v = $(valId);
        if (v) v.textContent = fmt(state[key]);
      };
    };
    bindRange("whAutoAge", "whAutoAgeVal", "autoMaxAge", (v) => `${v}s`);
    bindRange("whAutoPlayers", "whAutoPlayersVal", "autoMaxPlayers", (v) => `${v} / 12`);
    bindRange("whAutoInterval", "whAutoIntervalVal", "autoInterval", (v) => `${v}s`);
    if ($("whAutoSea")) $("whAutoSea").onchange = (e) => { state.autoSea = e.target.value; };
    if ($("whAutoAction")) $("whAutoAction").onchange = (e) => { state.autoAction = e.target.value; };

    const sndSw = $("whAutoSound");
    if (sndSw) {
      sndSw.classList.toggle("on", state.autoSound);
      sndSw.onclick = () => {
        state.autoSound = !state.autoSound;
        try { localStorage.setItem("ysh_sound", state.autoSound ? "1" : "0"); } catch (_) {}
        sndSw.classList.toggle("on", state.autoSound);
        if (state.autoSound) playAlertChime();
      };
    }

    const whInput = $("whWebhookInput");
    if (whInput) {
      whInput.value = state.webhookUrl;
      whInput.onchange = (e) => {
        state.webhookUrl = e.target.value.trim();
        try { localStorage.setItem("ysh_webhook", state.webhookUrl); } catch (_) {}
      };
    }
    if ($("whTestWebhook")) $("whTestWebhook").onclick = () => {
      if (!state.webhookUrl) { toast("Vui lòng nhập Discord Webhook URL trước"); return; }
      sendDiscordWebhook({ name: "Test YuseiHub Web Hop", sea: 3, players: 5, jobid: "00000000-0000-4000-8000-000000000000", createdMs: Date.now() });
      toast("Đã gửi thông báo thử tới Discord Webhook!");
    };
    if ($("whToggleAutoBtn")) $("whToggleAutoBtn").onclick = toggleAutoHop;
    if ($("whClearTried")) $("whClearTried").onclick = () => {
      state.tried.clear();
      try { localStorage.removeItem("ysh_tried"); } catch (_) {}
      updateTelemetry();
      renderServers();
      toast("Đã xóa lịch sử server đã thử");
    };
    if ($("whClearLog")) $("whClearLog").onclick = () => {
      if ($("whRadarLog")) $("whRadarLog").innerHTML = `<div class="wh-log-row" style="opacity:0.65">Đã xóa nhật ký.</div>`;
    };

    // Menu Hop In-Game Lua Modal
    const modal = $("whLuaModal");
    if ($("whOpenLuaBtn") && modal) {
      $("whOpenLuaBtn").onclick = () => {
        if (window.YuseiAudio) window.YuseiAudio.playClick(1.14);
        if ($("whLuaCode")) $("whLuaCode").textContent = buildLuaMenuSnippet();
        modal.classList.add("show");
      };
    }
    if ($("whCloseLuaModal") && modal) $("whCloseLuaModal").onclick = () => modal.classList.remove("show");
    if (modal) modal.addEventListener("click", (e) => { if (e.target === modal) modal.classList.remove("show"); });
    if ($("whCopyLuaModal")) $("whCopyLuaModal").onclick = () => copyText(buildLuaMenuSnippet(), "Đã sao chép Script Menu Hop!");

    // Keyboard shortcuts (/, R, Space in Auto Hop, Escape)
    window.addEventListener("keydown", (e) => {
      const tag = document.activeElement && document.activeElement.tagName;
      if (tag === "INPUT" || tag === "TEXTAREA" || tag === "SELECT") {
        if (e.key === "Escape") document.activeElement.blur();
        return;
      }
      if (e.key === "/") {
        e.preventDefault();
        if (searchEl) { searchEl.focus(); searchEl.scrollIntoView({ behavior: "smooth", block: "center" }); }
      } else if (e.key.toLowerCase() === "r") {
        doRefresh();
      } else if (e.code === "Space" && state.activeGroup === "autohop") {
        e.preventDefault();
        toggleAutoHop();
      } else if (e.key === "Escape" && modal) {
        modal.classList.remove("show");
      }
    });

    // Live 1s age updater + circular SVG countdown auto-refresh ring
    setInterval(() => {
      document.querySelectorAll(".wh-live-age").forEach((el) => {
        const ts = Number(el.dataset.ts);
        if (ts) el.textContent = formatAge(getAgeSec(ts));
      });
      if (state.refreshSec > 0 && state.activeGroup !== "autohop") {
        state.refreshLeft -= 1;
        const ring = $("whRefreshRing");
        if (ring) {
          const circ = 56.55;
          ring.style.strokeDashoffset = String(circ * (1 - Math.max(0, state.refreshLeft) / state.refreshSec));
        }
        const cd = $("whCd");
        if (cd) cd.textContent = `${Math.max(0, state.refreshLeft)}s`;
        if (state.refreshLeft <= 0) {
          state.refreshLeft = state.refreshSec;
          loadCurrentCategory();
        }
      }
    }, 1000);

    renderCategories();
    loadCurrentCategory(true);
  }

  return { init, loadCurrentCategory, selectGroup, getState: () => state };
})();
