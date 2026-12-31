/* ==========================================================================
   YuseiHub — Clean Interactive UI Preview, Web Hop & Discord RPC Controller
   Zero fake 2D mob fighting • Real working Loader -> Launched Script Hub UI
   ========================================================================== */
(function () {
  "use strict";

  function catSvg(uid) {
    return `<svg class="ny-cat-svg" viewBox="0 0 100 100" fill="none" xmlns="http://www.w3.org/2000/svg">
      <defs>
        <linearGradient id="f_${uid}" x1="50" y1="22" x2="50" y2="86" gradientUnits="userSpaceOnUse">
          <stop offset="0%" stop-color="#FFFDF9"/><stop offset="100%" stop-color="#FFEFE2"/>
        </linearGradient>
      </defs>
      <g class="cat-body-group">
        <path d="M21 48 L17 20 L40 33 Z" fill="url(#f_${uid})" stroke="#FFD9B8" stroke-width="1.5" stroke-linejoin="round"/>
        <path d="M24 43 L22 27 L35 35 Z" fill="#FF8FA3"/>
        <path d="M79 48 L83 20 L60 33 Z" fill="url(#f_${uid})" stroke="#FFD9B8" stroke-width="1.5" stroke-linejoin="round"/>
        <path d="M76 43 L78 27 L65 35 Z" fill="#FF8FA3"/>
        <ellipse cx="50" cy="59" rx="34" ry="27" fill="url(#f_${uid})" stroke="#FFE0C2" stroke-width="1.6"/>
        <rect x="30" y="18" width="40" height="16" rx="8" fill="#D62839" stroke="#F5C469" stroke-width="2.2"/>
        <circle cx="50" cy="26" r="5.5" fill="#F5C469"/>
        <rect x="48.2" y="24.2" width="3.6" height="3.6" rx="0.8" fill="#991B1B"/>
        <g transform="translate(68 20)">
          <circle cx="0" cy="-3.4" r="3" fill="#FF8FA3"/><circle cx="3.2" cy="1" r="3" fill="#FFB3C1"/>
          <circle cx="-3.2" cy="1" r="3" fill="#FF8FA3"/><circle cx="0" cy="0" r="1.8" fill="#F5C469"/>
        </g>
        <ellipse cx="29" cy="65" rx="6" ry="3.4" fill="#FF8FA3" opacity="0.5"/>
        <ellipse cx="71" cy="65" rx="6" ry="3.4" fill="#FF8FA3" opacity="0.5"/>
        <g class="happy-layer">
          <g class="eye-lid"><ellipse cx="37" cy="56" rx="5.4" ry="6.8" fill="#351427"/><circle cx="35" cy="53.3" r="2.2" fill="#FFF"/><circle cx="38.7" cy="58" r="1.1" fill="#F5C469"/></g>
          <g class="eye-lid"><ellipse cx="63" cy="56" rx="5.4" ry="6.8" fill="#351427"/><circle cx="61" cy="53.3" r="2.2" fill="#FFF"/><circle cx="64.7" cy="58" r="1.1" fill="#F5C469"/></g>
          <path d="M47.8 62.5 L52.2 62.5 L50 65.2 Z" fill="#FF6B8B"/>
          <path d="M43.5 67.5 Q46.8 71.5 50 67.2 Q53.2 71.5 56.5 67.5" stroke="#9D4258" stroke-width="2.1" stroke-linecap="round" fill="none"/>
        </g>
        <g class="cry-layer">
          <ellipse cx="37" cy="56.5" rx="5.8" ry="5" fill="#351427"/><ellipse cx="37" cy="59.2" rx="5" ry="2.5" fill="#72E4FF"/><circle cx="35" cy="54.2" r="2.1" fill="#FFF"/>
          <ellipse cx="63" cy="56.5" rx="5.8" ry="5" fill="#351427"/><ellipse cx="63" cy="59.2" rx="5" ry="2.5" fill="#72E4FF"/><circle cx="61" cy="54.2" r="2.1" fill="#FFF"/>
          <rect x="34.2" y="60" width="5.2" height="16" rx="2.6" fill="#72E4FF" opacity="0.82"/>
          <rect x="60.4" y="60" width="5.2" height="16" rx="2.6" fill="#72E4FF" opacity="0.82"/>
          <circle class="tear-drop" cx="37" cy="65" r="3.3" fill="#B8F3FF"/>
          <circle class="tear-drop delay" cx="63" cy="65" r="3.3" fill="#B8F3FF"/>
          <path d="M48 63 L52 63 L50 65.4 Z" fill="#FF6B8B"/>
          <path d="M45 71.5 Q50 66.5 55 71.5" stroke="#9D4258" stroke-width="2.2" stroke-linecap="round" fill="none"/>
        </g>
      </g>
    </svg>`;
  }

  const ICONS = {
    seaDungeon: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linejoin="round"><path d="M12 3l8 4.5v9L12 21l-8-4.5v-9z" fill="currentColor" fill-opacity="0.2"/><path d="M12 12l8-4.5M12 12v9M12 12L4 7.5"/></svg>`,
    crown: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linejoin="round"><path d="M3 17l2.5-9 6.5 5 6.5-5L21 17z" fill="currentColor" fill-opacity="0.2"/><path d="M4 20h16"/></svg>`,
    bolt: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linejoin="round"><polygon points="13 2 3.5 13.5 11.5 13.5 10.5 22 20.5 10.5 12.5 10.5 13 2" fill="currentColor" fill-opacity="0.24"/></svg>`,
    v4: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="8"/><circle cx="12" cy="12" r="3.5" fill="currentColor" fill-opacity="0.3"/></svg>`,
    dark: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="5" fill="currentColor" fill-opacity="0.3"/><ellipse cx="12" cy="12" rx="10" ry="4" transform="rotate(-24 12 12)"/></svg>`,
    lever: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M12 3a7 7 0 1 0 7 7"/><path d="M12 12l6-6"/><circle cx="18" cy="6" r="2" fill="currentColor"/></svg>`,
    fruit: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="14" r="7" fill="currentColor" fill-opacity="0.2"/><path d="M12 7V3c2.5 0 4.5 1 5.5 3"/></svg>`,
    levi: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M2 15c2.5-2.5 5.5-2.5 8 0s5.5 2.5 8 0 4-2 4-2"/><path d="M2 10c2.5-2.5 5.5-2.5 8 0s5.5 2.5 8 0 4-2 4-2" opacity="0.65"/></svg>`,
    event: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linejoin="round"><path d="M12 2l2.4 6.6L21 11l-6.6 2.4L12 20l-2.4-6.6L3 11l6.6-2.4z" fill="currentColor" fill-opacity="0.2"/></svg>`,
    feather: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 4c-5 0-10 3-13 8l-3 8 8-3c5-3 8-8 8-13z" fill="currentColor" fill-opacity="0.2"/></svg>`,
    globe: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9"><circle cx="12" cy="12" r="9"/><ellipse cx="12" cy="12" rx="4" ry="9"/><path d="M3 12h18"/></svg>`,
    eye: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/></svg>`,
    sliders: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><line x1="4" y1="6" x2="20" y2="6"/><line x1="4" y1="12" x2="20" y2="12"/><line x1="4" y1="18" x2="20" y2="18"/><circle cx="9" cy="6" r="2" fill="currentColor"/><circle cx="15" cy="12" r="2" fill="currentColor"/><circle cx="11" cy="18" r="2" fill="currentColor"/></svg>`,
    moon: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9"><circle cx="12" cy="12" r="6.8" fill="currentColor" fill-opacity="0.22"/></svg>`,
    sword: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round"><path d="M4 20l13-13 3-3-3 1-13 13"/><path d="M20 20L7 7 4 4l1 3 13 13"/></svg>`,
  };

  const THEMES = {
    HoangKim: { name: "Tết Hoàng Kim", vars: { "--bg": "#070507", "--accent": "#e63946", "--gold": "#f5c469", "--blossom": "#ff8fa3", "--aurora-1": "rgba(230,57,70,0.18)", "--aurora-2": "rgba(245,196,105,0.11)", "--aurora-3": "rgba(255,143,163,0.1)", "--glow": "rgba(230,57,70,0.24)" } },
    PhaoHoa:  { name: "Pháo Hoa Đêm",  vars: { "--bg": "#050710", "--accent": "#ff5964", "--gold": "#f5c469", "--blossom": "#38bdf8", "--aurora-1": "rgba(56,189,248,0.16)", "--aurora-2": "rgba(245,196,105,0.11)", "--aurora-3": "rgba(255,89,100,0.12)", "--glow": "rgba(56,189,248,0.24)" } },
    HoaDao:   { name: "Hoa Đào Xuân",  vars: { "--bg": "#0a0409", "--accent": "#ff5d8f", "--gold": "#ffd6a5", "--blossom": "#ff99c8", "--aurora-1": "rgba(255,93,143,0.18)", "--aurora-2": "rgba(255,214,165,0.12)", "--aurora-3": "rgba(255,153,200,0.11)", "--glow": "rgba(255,93,143,0.26)" } },
    NgocBich: { name: "Ngọc Bích Xuân",vars: { "--bg": "#040b09", "--accent": "#2ec4b6", "--gold": "#f5c469", "--blossom": "#ff6b6b", "--aurora-1": "rgba(46,196,182,0.16)", "--aurora-2": "rgba(245,196,105,0.11)", "--aurora-3": "rgba(255,107,107,0.09)", "--glow": "rgba(46,196,182,0.24)" } },
    BachKim:  { name: "Bạch Kim",      vars: { "--bg": "#07080c", "--accent": "#94a3b8", "--gold": "#f3dfb0", "--blossom": "#e2e8f0", "--aurora-1": "rgba(148,163,184,0.14)", "--aurora-2": "rgba(243,223,176,0.1)", "--aurora-3": "rgba(226,232,240,0.08)", "--glow": "rgba(243,223,176,0.18)" } },
  };
  const THEME_KEYS = Object.keys(THEMES);
  let curTheme = "HoangKim";

  const MODES = [
    { id: "main", name: "Main Hub", tag: "PHỔ BIẾN", icon: "crown", grad: "linear-gradient(135deg,#f2385a,#ffd25c)", desc: "Full Blox Fruits Việt hóa: Farm, Boss, Raid, Sea Event, PvP & Fruit", defaultTab: "farming", defaults: ["autoFarm", "fastAttack", "bringMob"] },
    { id: "kaitun_main", name: "Kaitun Auto", tag: "TỰ CÀY", icon: "bolt", grad: "linear-gradient(135deg,#ffc03a,#ff7656)", desc: "Kaitun toàn năng kèm Auto Level Pipeline & Hop Boss tự động", defaultTab: "farming", defaults: ["autoFarm", "fastAttack", "bringMob", "autoHaki"] },
    { id: "kaitun_max", name: "Kaitun Max", tag: "GODHUMAN", isNew: true, icon: "v4", grad: "linear-gradient(135deg,#3ee8a6,#ffd45c)", desc: "Dynamic Island HUD Tết: Cày Max Level, Melee, Godhuman, CDK & SG", defaultTab: "farming", defaults: ["autoFarm", "fastAttack", "autoHaki"] },
    { id: "kaitun_levi", name: "Kaitun Leviathan", tag: "BIỂN SÂU", isNew: true, icon: "levi", grad: "linear-gradient(135deg,#4cceff,#a280ff)", desc: "Auto Săn Leviathan, Kéo Tim, Craft Scroll & Enchant Viewer", defaultTab: "boss", defaults: ["autoBoss", "fastAttack"] },
    { id: "kaitun_farmfruit", name: "Kaitun Farm Fruit", tag: "SĂN TRÁI", isNew: true, icon: "fruit", grad: "linear-gradient(135deg,#ff7298,#ffd65c)", desc: "Tự tìm trái trên map, tự cất kho, tự Hop API săn trái liên tục", defaultTab: "esp", defaults: ["fruitEsp", "autoFruit"] },
    { id: "kaitun_boss", name: "Kaitun Chest & Boss", tag: "DB / DK", icon: "dark", grad: "linear-gradient(135deg,#ffb644,#f24468)", desc: "Auto Farm Chest + Săn Darkbeard / Dough King kèm bảng thống kê", defaultTab: "boss", defaults: ["autoBoss", "fastAttack"] },
    { id: "menuhop", name: "Menu Hop Pro", tag: "15 SỰ KIỆN", icon: "globe", grad: "linear-gradient(135deg,#ff9248,#ffd45c)", desc: "Hop Rip Indra, Dough King, Mirage, Full Moon, Haki & Auto Đổi Sea", defaultTab: "boss", defaults: ["autoBoss"] },
    { id: "fluent", name: "Fluent Lite", tag: "SIÊU NHẸ", icon: "feather", grad: "linear-gradient(135deg,#ff78be,#809aff)", desc: "UI Fluent mượt nhẹ + Portal Teleport, Smooth Farm & Raid", defaultTab: "farming", defaults: ["autoFarm"] },
  ];

  let toastTimer = null;
  window.showSiteToast = function (msg) {
    const el = document.getElementById("siteToast");
    if (!el) return;
    document.getElementById("siteToastText").textContent = msg;
    el.classList.add("show");
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => el.classList.remove("show"), 2400);
  };

  function applyTheme(key, announce) {
    const t = THEMES[key];
    if (!t) return;
    curTheme = key;
    Object.entries(t.vars).forEach(([k, v]) => document.documentElement.style.setProperty(k, v));
    document.querySelectorAll(".swatch-dot").forEach((d) => d.classList.toggle("active", d.dataset.theme === key));
    if (announce) {
      window.YuseiAudio.playClick(1.2);
      window.showSiteToast("Chủ đề: " + t.name);
    }
  }

  /* ---------------- INTERACTIVE YUSEIHUB UI PREVIEW (LOADER <-> REAL HUB) ---------------- */
  const state = {
    selected: MODES[0],
    launched: null,
    open: true,
    tab: "farming",
    toggles: {
      autoFarm: false, fastAttack: true, bringMob: true, autoHaki: true,
      autoSeaDungeon: false, autoKrampus: false, autoBoss: false,
      autoPullLever: false, autoTrial: false, fruitEsp: false, bossEsp: false,
      autoFruit: false, fpsBoost: true, antiAfk: true,
    },
    weapon: "Melee (Godhuman)",
    skillTree: "Venom Crawler",
    boss: "Rip Indra",
    focusRace: "Mink",
    walkSpeed: 180,
  };

  function syncHud() {
    const active = [];
    if (state.toggles.autoFarm) active.push("Auto Farm");
    if (state.toggles.autoSeaDungeon) active.push("Sea Dungeons");
    if (state.toggles.autoBoss) active.push(state.boss);
    if (state.toggles.autoPullLever) active.push("Pull Lever");
    if (state.toggles.autoFruit) active.push("Farm Fruit");
    const lbl = document.getElementById("hudActiveMode");
    const stop = document.getElementById("hudStopBtn");
    lbl.textContent = active.length ? active.join(" · ") : (state.launched ? state.launched.name : "Sẵn sàng");
    stop.classList.toggle("show", active.length > 0);
  }

  function setWinOpen(open) {
    state.open = open;
    const ldr = document.getElementById("simLoaderWin");
    const hub = document.getElementById("simHubWin");
    const dock = document.getElementById("simCatDock");
    if (state.launched) {
      ldr.classList.add("hidden");
      hub.classList.toggle("hidden", !open);
    } else {
      hub.classList.add("hidden");
      ldr.classList.toggle("hidden", !open);
    }
    dock.classList.toggle("is-crying", !open);
    dock.style.transform = open ? "scale(1.14)" : "scale(0.88)";
    setTimeout(() => { dock.style.transform = ""; }, 240);
    if (open) window.YuseiAudio.playCatHappy();
    else window.YuseiAudio.playCatCry();
  }

  function renderModes(q = "") {
    const grid = document.getElementById("simModesGrid");
    const ql = q.trim().toLowerCase();
    grid.innerHTML = "";
    MODES.filter((m) => !ql || m.name.toLowerCase().includes(ql) || m.desc.toLowerCase().includes(ql)).forEach((m) => {
      const b = document.createElement("button");
      b.className = "ig-mode-card" + (state.selected.id === m.id ? " selected" : "");
      b.innerHTML = `
        <div class="ig-icon-box" style="background:${m.grad}">${ICONS[m.icon] || ICONS.event}</div>
        <div style="flex:1;min-width:0">
          <div style="display:flex;align-items:center;justify-content:space-between;gap:6px">
            <span style="font-size:13px;font-weight:800;color:var(--text);white-space:nowrap;overflow:hidden;text-overflow:ellipsis">${m.name}</span>
            <span style="font-size:9px;font-weight:800;padding:2px 7px;border-radius:99px;background:${m.isNew ? "rgba(230,57,70,0.24)" : "rgba(245,196,105,0.14)"};color:${m.isNew ? "#ffd4dc" : "var(--gold)"};flex-shrink:0">${m.tag}</span>
          </div>
          <div style="font-size:11px;color:var(--sub);margin-top:2px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis">${m.desc}</div>
        </div>`;
      b.onclick = () => {
        window.YuseiAudio.playClick(1.16);
        state.selected = m;
        renderModes(document.getElementById("simSearch").value);
        document.getElementById("simLoaderFooterTxt").textContent = `${m.name} · ${m.desc}`;
      };
      grid.appendChild(b);
    });
  }

  const HUB_TABS = [
    { id: "farming", label: "Farming", icon: "bolt" },
    { id: "seadungeon", label: "Sea Dungeons", icon: "seaDungeon" },
    { id: "boss", label: "Boss & Kaitun", icon: "crown" },
    { id: "esp", label: "Fruit & ESP", icon: "eye" },
    { id: "misc", label: "Cài Đặt", icon: "sliders" },
  ];

  function rowSw(k, title, sub) {
    return `<div class="hub-row"><div class="hub-row-info"><strong>${title}</strong><span>${sub}</span></div><button class="sw ${state.toggles[k] ? "on" : ""}" data-sw="${k}"></button></div>`;
  }

  function renderHub() {
    if (!state.launched) return;
    document.getElementById("hubModeTitle").textContent = `YuseiHub · ${state.launched.name}`;
    document.getElementById("hubModeTag").textContent = state.launched.tag;
    const side = document.getElementById("hubSidebar");
    side.innerHTML = "";
    HUB_TABS.forEach((tb) => {
      const b = document.createElement("button");
      b.className = "hub-side-btn" + (state.tab === tb.id ? " active" : "");
      b.innerHTML = `${ICONS[tb.icon]}<span>${tb.label}</span>`;
      b.onclick = () => { window.YuseiAudio.playClick(1.12); state.tab = tb.id; renderHub(); };
      side.appendChild(b);
    });

    const main = document.getElementById("hubMainPanel");
    if (state.tab === "farming") {
      main.innerHTML = `
        <div class="hub-group-title">Level 3,000 &amp; Mastery</div>
        ${rowSw("autoFarm", "Auto Farm Level", "Tự nhận nhiệm vụ & farm đến cấp tối đa 3,000")}
        ${rowSw("fastAttack", "Fast Attack", "Tăng tốc đánh Melee / Sword không trễ")}
        ${rowSw("bringMob", "Bring Mob", "Gom quái xung quanh lại một điểm")}
        ${rowSw("autoHaki", "Auto Haki", "Tự động bật Haki Buso & Observation")}
        <div class="hub-row">
          <div class="hub-row-info"><strong>Vũ Khí</strong><span>Tự trang bị khi farm</span></div>
          <select class="hub-select" id="selWeapon">${["Melee (Godhuman)", "Sword (CDK)", "Venom Crawler", "North Dragon"].map((x) => `<option ${state.weapon === x ? "selected" : ""}>${x}</option>`).join("")}</select>
        </div>`;
    } else if (state.tab === "seadungeon") {
      main.innerHTML = `
        <div class="hub-group-title">Update 31 · Sea Dungeons &amp; Fruit Shards</div>
        ${rowSw("autoSeaDungeon", "Auto Sea Dungeons (Danger 6)", "Tự ra biển Danger 6 dọn Ocean Lairs & Boss")}
        ${rowSw("autoKrampus", "Auto Krampus Raid", "Tự mở hộp quà & tham gia đánh Krampus")}
        ${rowSw("fastAttack", "Fast Attack Sea Events", "Tối ưu tốc độ đánh quái biển & Leviathan")}
        <div class="hub-row">
          <div class="hub-row-info"><strong>Ưu Tiên Fruit Shards</strong><span>Skill Tree tại Mysterious Scientist</span></div>
          <select class="hub-select" id="selSkill">${["Venom Crawler", "North Dragon", "Control"].map((x) => `<option ${state.skillTree === x ? "selected" : ""}>${x}</option>`).join("")}</select>
        </div>`;
    } else if (state.tab === "boss") {
      main.innerHTML = `
        <div class="hub-group-title">Boss · Kaitun V4 · Darkbeard · Pull Lever</div>
        ${rowSw("autoBoss", "Auto Boss", "Tự tìm, triệu hồi và tiêu diệt Boss mục tiêu")}
        ${rowSw("autoPullLever", "Auto Race V3 & Pull Lever", "Tự canh Full Moon, tìm Blue Gear & gạt cần Mirage")}
        ${rowSw("autoTrial", "Kaitun V4 Auto Trial", "Tự động tham gia & hoàn thành Trial Up Gear")}
        <div class="hub-row">
          <div class="hub-row-info"><strong>Boss Mục Tiêu</strong><span>Ưu tiên săn khi xuất hiện</span></div>
          <select class="hub-select" id="selBoss">${["Rip Indra", "Darkbeard", "Dough King", "Krampus"].map((x) => `<option ${state.boss === x ? "selected" : ""}>${x}</option>`).join("")}</select>
        </div>
        <div class="hub-row">
          <div class="hub-row-info"><strong>Focus Race</strong><span>Tộc ưu tiên nâng V3 / V4</span></div>
          <select class="hub-select" id="selRace">${["Mink", "Human", "Fishman", "Skypiea", "Cyborg", "Ghoul"].map((x) => `<option ${state.focusRace === x ? "selected" : ""}>${x}</option>`).join("")}</select>
        </div>`;
    } else if (state.tab === "esp") {
      main.innerHTML = `
        <div class="hub-group-title">ESP &amp; Trái Ác Quỷ</div>
        ${rowSw("fruitEsp", "Fruit ESP", "Hiển thị vị trí & khoảng cách Trái Ác Quỷ")}
        ${rowSw("bossEsp", "Boss & Chest ESP", "Định vị Boss, rương hiếm & đảo Mirage")}
        ${rowSw("autoFruit", "Auto Collect & Store Fruit", "Tự bay nhặt & cất Trái Ác Quỷ vào kho")}
        <div class="hub-row">
          <div class="hub-row-info"><strong>Tốc Độ Tween (<span id="wsLbl">${state.walkSpeed}</span>)</strong><span>Khuyên dùng 150–250</span></div>
          <input class="hub-range" id="rngWs" type="range" min="100" max="300" value="${state.walkSpeed}" />
        </div>`;
    } else {
      main.innerHTML = `
        <div class="hub-group-title">Tối Ưu &amp; Tiện Ích</div>
        ${rowSw("fpsBoost", "FPS Boost", "Giảm hiệu ứng đồ họa nặng, giữ ổn định 60fps")}
        ${rowSw("antiAfk", "Anti-AFK", "Tự giữ kết nối khi treo máy lâu")}
        <div class="hub-row">
          <div class="hub-row-info"><strong>OLED AFK Mode</strong><span>Tắt 3D Render giúp mát máy</span></div>
          <button class="pill-btn active" id="btnHubOled">Bật OLED</button>
        </div>
        <div class="hub-row">
          <div class="hub-row-info"><strong>Chuyển Chế Độ Khác</strong><span>Quay về màn hình chọn 8 chế độ</span></div>
          <button class="pill-btn" id="btnHubBack">Mở Loader</button>
        </div>`;
    }

    main.querySelectorAll("[data-sw]").forEach((b) => {
      b.onclick = () => {
        const k = b.dataset.sw;
        state.toggles[k] = !state.toggles[k];
        b.classList.toggle("on", state.toggles[k]);
        window.YuseiAudio.playToggle(state.toggles[k]);
        syncHud();
        window.showSiteToast(`${b.closest(".hub-row").querySelector("strong").textContent}: ${state.toggles[k] ? "BẬT" : "TẮT"}`);
      };
    });
    const bindSel = (id, key) => { const e = document.getElementById(id); if (e) e.onchange = () => { state[key] = e.value; window.YuseiAudio.playClick(1.1); syncHud(); }; };
    bindSel("selWeapon", "weapon"); bindSel("selSkill", "skillTree"); bindSel("selBoss", "boss"); bindSel("selRace", "focusRace");
    const rng = document.getElementById("rngWs");
    if (rng) rng.oninput = () => { state.walkSpeed = Number(rng.value); document.getElementById("wsLbl").textContent = state.walkSpeed; };
    const bo = document.getElementById("btnHubOled");
    if (bo) bo.onclick = () => { document.getElementById("oledOverlay").classList.add("show"); window.YuseiAudio.playToggle(true); };
    const bb = document.getElementById("btnHubBack");
    if (bb) bb.onclick = backToLoader;
  }

  function launchSelected() {
    const m = state.selected;
    window.YuseiAudio.playLaunch();
    const island = document.getElementById("simIsland");
    document.getElementById("simLoaderWin").classList.add("hidden");
    document.getElementById("simIslandTitle").textContent = `YuseiHub · ${m.name}`;
    document.getElementById("simIslandSub").textContent = "Đang khởi chạy...";
    document.getElementById("simIslandFill").style.width = "38%";
    island.classList.add("show");
    setTimeout(() => { document.getElementById("simIslandFill").style.width = "82%"; }, 280);
    setTimeout(() => {
      document.getElementById("simIslandFill").style.width = "100%";
      document.getElementById("simIslandSub").textContent = "Sẵn sàng!";
      state.launched = m;
      state.tab = m.defaultTab || "farming";
      ["autoFarm", "autoSeaDungeon", "autoBoss", "autoPullLever", "autoTrial", "autoFruit"].forEach((k) => { state.toggles[k] = false; });
      (m.defaults || []).forEach((k) => { state.toggles[k] = true; });
      renderHub();
      setWinOpen(true);
      syncHud();
      setTimeout(() => island.classList.remove("show"), 750);
    }, 620);
  }

  function backToLoader() {
    window.YuseiAudio.playClick(0.95);
    state.launched = null;
    setWinOpen(true);
    syncHud();
  }

  /* ---------------- CLEAN ATMOSPHERIC NIGHT SEA BACKDROP (ZERO MOB SIM!) ---------------- */
  function startStageBackdrop() {
    const cv = document.getElementById("gameWorldCanvas");
    if (!cv) return;
    const g = cv.getContext("2d");
    const resize = () => { cv.width = cv.clientWidth || 1000; cv.height = cv.clientHeight || 640; };
    resize(); window.addEventListener("resize", resize);
    const stars = Array.from({ length: 46 }, () => ({ x: Math.random(), y: Math.random() * 0.62, r: 0.8 + Math.random() * 1.4, p: Math.random() * 6 }));
    function frame(ts) {
      if (!document.hidden) {
        const t = ts * 0.001, W = cv.width, H = cv.height;
        const sky = g.createLinearGradient(0, 0, 0, H);
        sky.addColorStop(0, "#090611"); sky.addColorStop(0.55, "#1b0d18"); sky.addColorStop(1, "#07101d");
        g.fillStyle = sky; g.fillRect(0, 0, W, H);
        // Subtle stars & soft moon glow
        stars.forEach((s) => {
          g.fillStyle = `rgba(255,244,220,${0.25 + Math.abs(Math.sin(t + s.p)) * 0.5})`;
          g.beginPath(); g.arc(s.x * W, s.y * H, s.r, 0, Math.PI * 2); g.fill();
        });
        const mg = g.createRadialGradient(W * 0.84, H * 0.22, 6, W * 0.84, H * 0.22, 110);
        mg.addColorStop(0, "rgba(255,244,210,0.85)"); mg.addColorStop(0.35, "rgba(245,196,105,0.18)"); mg.addColorStop(1, "rgba(0,0,0,0)");
        g.fillStyle = mg; g.beginPath(); g.arc(W * 0.84, H * 0.22, 110, 0, Math.PI * 2); g.fill();
        g.fillStyle = "#fff8df"; g.beginPath(); g.arc(W * 0.84, H * 0.22, 24, 0, Math.PI * 2); g.fill();
        // Distant minimal horizon waves
        for (let l = 0; l < 3; l++) {
          g.beginPath();
          const by = H * (0.74 + l * 0.085);
          g.moveTo(0, H);
          for (let x = 0; x <= W; x += 32) g.lineTo(x, by + Math.sin(x * 0.009 + t * (0.8 + l * 0.3) + l * 2) * (5 + l * 2));
          g.lineTo(W, H); g.closePath();
          g.fillStyle = l === 0 ? "rgba(14,24,44,0.55)" : l === 1 ? "rgba(10,18,34,0.72)" : "rgba(6,12,24,0.9)";
          g.fill();
        }
      }
      requestAnimationFrame(frame);
    }
    requestAnimationFrame(frame);
  }

  function initPreview() {
    renderModes();
    syncHud();
    startStageBackdrop();
    document.getElementById("simSearch").addEventListener("input", (e) => renderModes(e.target.value));
    document.getElementById("simLaunchBtn").onclick = launchSelected;
    document.getElementById("simLoaderHide").onclick = () => setWinOpen(false);
    document.getElementById("simHubHide").onclick = () => setWinOpen(false);
    document.getElementById("simHubSwitch").onclick = backToLoader;
    document.getElementById("oledExitBtn").onclick = () => { document.getElementById("oledOverlay").classList.remove("show"); window.YuseiAudio.playClick(1.1); };
    document.getElementById("hudStopBtn").onclick = () => {
      ["autoFarm", "autoSeaDungeon", "autoBoss", "autoPullLever", "autoTrial", "autoFruit"].forEach((k) => { state.toggles[k] = false; });
      window.YuseiAudio.playToggle(false);
      renderHub(); syncHud();
    };

    window.YuseiPreviewSelect = function (modeId) {
      const found = MODES.find((m) => m.id === modeId);
      if (!found) return;
      state.selected = found;
      state.launched = null;
      renderModes(document.getElementById("simSearch").value);
      document.getElementById("simLoaderFooterTxt").textContent = `${found.name} · ${found.desc}`;
      setWinOpen(true);
    };

    // Draggable Floating Cute New Year Cat + Right-click Quick Menu
    const dock = document.getElementById("simCatDock");
    const stage = document.getElementById("simStage");
    const qpop = document.getElementById("simQuickPop");
    let drag = false, moved = false, sx = 0, sy = 0, ox = 0, oy = 0;
    const onDown = (cx, cy) => { drag = true; moved = false; sx = cx; sy = cy; ox = dock.offsetLeft; oy = dock.offsetTop; qpop.classList.remove("show"); };
    const onMove = (cx, cy) => {
      if (!drag) return;
      const dx = cx - sx, dy = cy - sy;
      if (Math.hypot(dx, dy) > 5) moved = true;
      dock.style.left = Math.max(8, Math.min(stage.clientWidth - dock.offsetWidth - 8, ox + dx)) + "px";
      dock.style.top = Math.max(46, Math.min(stage.clientHeight - dock.offsetHeight - 8, oy + dy)) + "px";
    };
    const onUp = () => { if (!drag) return; drag = false; if (!moved) setWinOpen(!state.open); };
    dock.addEventListener("mousedown", (e) => { if (e.button === 0) onDown(e.clientX, e.clientY); });
    window.addEventListener("mousemove", (e) => onMove(e.clientX, e.clientY));
    window.addEventListener("mouseup", onUp);
    dock.addEventListener("touchstart", (e) => onDown(e.touches[0].clientX, e.touches[0].clientY), { passive: true });
    window.addEventListener("touchmove", (e) => { if (drag) onMove(e.touches[0].clientX, e.touches[0].clientY); }, { passive: true });
    window.addEventListener("touchend", onUp);
    dock.addEventListener("contextmenu", (e) => {
      e.preventDefault();
      window.YuseiAudio.playClick(1.1);
      qpop.style.left = Math.min(stage.clientWidth - 214, dock.offsetLeft + 66) + "px";
      qpop.style.top = Math.max(48, Math.min(stage.clientHeight - 190, dock.offsetTop - 16)) + "px";
      qpop.classList.toggle("show");
    });
    stage.addEventListener("click", (e) => { if (!qpop.contains(e.target) && !dock.contains(e.target)) qpop.classList.remove("show"); });
    document.getElementById("qpToggle").onclick = () => { qpop.classList.remove("show"); setWinOpen(!state.open); };
    document.getElementById("qpLoader").onclick = () => { qpop.classList.remove("show"); backToLoader(); };
    document.getElementById("qpTheme").onclick = () => { qpop.classList.remove("show"); applyTheme(THEME_KEYS[(THEME_KEYS.indexOf(curTheme) + 1) % THEME_KEYS.length], true); };
    document.getElementById("qpOled").onclick = () => { qpop.classList.remove("show"); document.getElementById("oledOverlay").classList.toggle("show"); };
  }

  /* Web Hop Pro controller lives in assets/webhop.js (100% original feature parity) */

  /* ---------------- DISCORD PROFILE & LIVE RPC (! Yusei) ---------------- */
  const RPC_LIST = [
    { st: "online", head: "Playing a game", app: "Roblox · Blox Fruits", d: "YuseiHub New Year", s: "Sea 3 · Update 31" },
    { st: "dnd", head: "Working", app: "Visual Studio Code", d: "YuseiHub Workspace", s: "Developing UI" },
    { st: "idle", head: "Listening", app: "Spotify", d: "Phonk Drift Mix", s: "by ! Yusei" },
  ];
  let rpcStart = Date.now() - 2145000;

  async function initDiscord() {
    document.getElementById("rpcCatSlot").innerHTML = catSvg("rpc");
    const setRpc = (idx) => {
      const r = RPC_LIST[idx];
      document.getElementById("dcDot").className = "dc-dot " + r.st;
      document.getElementById("rpcHead").textContent = r.head;
      document.getElementById("rpcApp").textContent = r.app;
      document.getElementById("rpcDet").textContent = r.d;
      document.getElementById("rpcState").textContent = r.s;
      document.querySelectorAll("[data-rpc]").forEach((b, i) => b.classList.toggle("active", i === idx));
    };
    setRpc(0);
    document.querySelectorAll("[data-rpc]").forEach((b, i) => { b.onclick = () => { window.YuseiAudio.playClick(1.18); setRpc(i); }; });
    document.getElementById("btnCopyDcId").onclick = () => {
      navigator.clipboard && navigator.clipboard.writeText("898004558922530827").catch(() => {});
      window.YuseiAudio.playClick(1.24);
      window.showSiteToast("Đã copy ID: 898004558922530827");
    };
    setInterval(() => {
      const sec = Math.max(0, Math.floor((Date.now() - rpcStart) / 1000));
      const h = String(Math.floor(sec / 3600)).padStart(2, "0");
      const m = String(Math.floor((sec % 3600) / 60)).padStart(2, "0");
      const s = String(sec % 60).padStart(2, "0");
      document.getElementById("rpcTime").textContent = `${h}:${m}:${s} elapsed`;
    }, 1000);

    if (location.protocol === "file:") return;
    try {
      const r = await fetch("/api/discord");
      if (!r.ok) return;
      const j = await r.json();
      if (j && j.success && j.profile) {
        if (j.profile.avatarURL) document.getElementById("dcAv").src = j.profile.avatarURL;
        if (j.profile.decorationURL) document.getElementById("dcDeco").src = j.profile.decorationURL;
        if (j.profile.global_name) document.getElementById("dcName").textContent = j.profile.global_name;
        if (j.profile.username) document.getElementById("dcUser").textContent = "@" + j.profile.username;
      }
      if (j && j.presence && j.presence.source === "lanyard_live") {
        document.getElementById("dcDot").className = "dc-dot " + (j.presence.discord_status || "online");
        const act = j.presence.activities && j.presence.activities[0];
        if (act) {
          document.getElementById("rpcApp").textContent = act.name || "Discord";
          document.getElementById("rpcDet").textContent = act.details || "";
          document.getElementById("rpcState").textContent = act.state || "";
          if (act.timestamps && act.timestamps.start) rpcStart = act.timestamps.start;
        }
        document.getElementById("rpcLiveTag").textContent = "LIVE";
      }
    } catch (_) {}
  }

  function initAmbient() {
    document.querySelectorAll(".bento-card").forEach((c) => {
      c.addEventListener("mousemove", (e) => {
        const r = c.getBoundingClientRect();
        c.style.setProperty("--mx", `${e.clientX - r.left}px`);
        c.style.setProperty("--my", `${e.clientY - r.top}px`);
      });
    });
    const cv = document.getElementById("nyCanvas"), ctx = cv.getContext("2d");
    let W = 0, H = 0;
    const resize = () => { W = cv.width = window.innerWidth; H = cv.height = window.innerHeight; };
    window.addEventListener("resize", resize); resize();
    const petals = Array.from({ length: 24 }, (_, i) => ({
      x: Math.random() * W, y: Math.random() * H, r: 2.6 + (i % 3) * 1.6,
      vy: 0.34 + (i % 3) * 0.24, vx: -0.22 + Math.random() * 0.44, a: Math.random() * 6, va: (Math.random() - 0.5) * 0.02, gold: i % 2 === 0,
    }));
    function loop(now) {
      if (!document.hidden) {
        ctx.clearRect(0, 0, W, H);
        for (const p of petals) {
          p.x += p.vx + Math.sin(now * 0.001 + p.a) * 0.16; p.y += p.vy; p.a += p.va;
          if (p.y > H + 10) { p.y = -10; p.x = Math.random() * W; }
          ctx.save(); ctx.translate(p.x, p.y); ctx.rotate(p.a);
          ctx.fillStyle = p.gold ? "rgba(245,196,105,0.48)" : "rgba(255,143,163,0.44)";
          ctx.beginPath(); ctx.ellipse(0, 0, p.r, p.r * 0.52, 0, 0, Math.PI * 2); ctx.fill();
          ctx.restore();
        }
      }
      requestAnimationFrame(loop);
    }
    requestAnimationFrame(loop);
  }

  document.addEventListener("DOMContentLoaded", () => {
    document.getElementById("navCatSlot").innerHTML = catSvg("nav");
    document.getElementById("simCatSlot").innerHTML = catSvg("dock");
    document.getElementById("loaderCatSlot").innerHTML = catSvg("ldr");
    document.getElementById("hubCatSlot").innerHTML = catSvg("hub");

    const bgmBtn = document.getElementById("btnBgm");
    bgmBtn.onclick = () => {
      const on = window.YuseiAudio.toggleBgm();
      bgmBtn.classList.toggle("playing", on);
      bgmBtn.classList.toggle("active", on);
      document.getElementById("bgmLbl").textContent = on ? window.YuseiAudio.currentTrack().name : "Nhạc nền";
    };
    document.getElementById("btnBgmNext").onclick = () => {
      const tr = window.YuseiAudio.nextTrack();
      window.YuseiAudio.playClick(1.2);
      if (window.YuseiAudio.isBgmPlaying()) document.getElementById("bgmLbl").textContent = tr.name;
    };
    const sfxBtn = document.getElementById("btnSfx");
    sfxBtn.onclick = () => {
      const on = window.YuseiAudio.setSfx(!window.YuseiAudio.isSfxOn());
      sfxBtn.classList.toggle("active", on);
      if (on) window.YuseiAudio.playClick(1.2);
    };
    document.querySelectorAll(".swatch-dot").forEach((d) => { d.onclick = () => applyTheme(d.dataset.theme, true); });
    window.addEventListener("keydown", (e) => {
      if (document.activeElement && ["INPUT", "SELECT", "TEXTAREA"].includes(document.activeElement.tagName)) return;
      if (e.key >= "1" && e.key <= "5" && THEME_KEYS[Number(e.key) - 1]) applyTheme(THEME_KEYS[Number(e.key) - 1], true);
    });

    // Scroll-spy for floating pill navigation
    const navItems = Array.from(document.querySelectorAll(".nav-item"));
    const secIds = navItems.map((a) => a.getAttribute("href").replace("#", ""));
    const setActiveNav = (id) => navItems.forEach((a) => a.classList.toggle("active", a.getAttribute("href") === "#" + id));
    navItems.forEach((a) => a.addEventListener("click", () => { window.YuseiAudio.playClick(1.08); setActiveNav(a.getAttribute("href").replace("#", "")); }));
    if ("IntersectionObserver" in window) {
      const obs = new IntersectionObserver((entries) => {
        entries.forEach((en) => { if (en.isIntersecting) setActiveNav(en.target.id); });
      }, { rootMargin: "-25% 0px -60% 0px" });
      secIds.forEach((id) => { const el = document.getElementById(id); if (el) obs.observe(el); });
    }

    initAmbient();
    initPreview();
    window.YuseiScripts && window.YuseiScripts.init();
    window.YuseiWebHop && window.YuseiWebHop.init();
    initDiscord();
    window.YuseiTrailer && window.YuseiTrailer.init();
    applyTheme("HoangKim", false);
  });
})();
