/* ==========================================================================
   YuseiHub v6.1 Tết 2027 — Categorized Loadstring Scripts & Config Builder
   Unified getgenv().YuseiHub_Mode = "<id>" + Vercel Gateway (?m=loader)
   Zero GitHub URLs exposed • Real-time config generator • 1-click Copy
   ========================================================================== */
window.YuseiScripts = (function () {
  "use strict";

  const CATS = [
    { id: "all", label: "Tất Cả" },
    { id: "hub", label: "Loader & Main Hub" },
    { id: "kaitun", label: "Kaitun Tự Động" },
    { id: "tools", label: "Menu Hop & Lite" },
  ];

  const cfg = {
    bossTarget: "Darkbeard",
    bossWeapon: "Melee",
    bossChests: 30,
    bossTeam: "Pirates",
    fruitTeam: "Marines",
    hopTarget: "Mirage",
  };

  function getBaseUrl() {
    if (location.protocol.startsWith("http")) return `${location.origin}/api/s`;
    return "https://yuseihub.vercel.app/api/s";
  }

  function makeLoaderCall(mode = "loader") {
    return `loadstring(game:HttpGet("${getBaseUrl()}?m=${mode}"))()`;
  }

  const SCRIPTS = [
    {
      id: "loader",
      cat: "hub",
      previewId: "main",
      name: "YuseiHub Loader v6.1 (Menu 8 Chế Độ Tết 2027)",
      tag: "TỔNG HỢP",
      accent: "#f5c469",
      desc: "Bảng chọn 8 chế độ Tết 2027 trực tiếp trong game: 5 theme đổi mượt, Dynamic Island, Icon Mèo Thần Tài, FPS siêu mượt & hỗ trợ đầy đủ PC/Mobile.",
      features: [
        "Mở nhanh đủ 8 chế độ: Main Hub, Kaitun Auto, Kaitun Max, Leviathan, Farm Fruit, Boss, Menu Hop & Fluent",
        "Đổi tức thì 5 chủ đề Tết 2027, nút 3D ON/OFF tiết kiệm pin, JobId, Hop & Rejoin",
        "Tự nhận diện & tương thích PC (Potassium, Wave, AWP, Solara, Xeno) & Mobile (Delta, Codex, ArceusX)",
        "Không Key, không Discord, tự dọn UI cũ và chống tụt FPS khi treo dài giờ",
      ],
      buildCode: () => `-- YuseiHub v6.1 Tết 2027 • Loader Tổng Hợp (Menu 8 Chế Độ)
getgenv().YuseiHub_Mode = nil
${makeLoaderCall("loader")}`,
    },
    {
      id: "main",
      cat: "hub",
      previewId: "main",
      name: "Main Hub (main • Full Việt Hóa)",
      tag: "PHỔ BIẾN",
      accent: "#f2385a",
      desc: "Full Blox Fruits Việt hóa hoàn chỉnh: Auto Farm Level, Boss, Raid, Sea Event, PvP, Fruit & Teleport kèm giao diện Tết 2027.",
      features: [
        "Giao diện Tết 2027 full Việt hóa kèm Icon Mèo Thần Tài ẩn/hiện mượt",
        "Đầy đủ Farm Level, Boss, Mastery, Sea Event, Raid, PvP & Auto Stats",
        "Khởi chạy qua Loader v6.1 kèm Dynamic Island, SafeBoot & UltraSmooth FPS",
        "Tối ưu Heartbeat ổn định, tương thích cả PC lẫn Mobile",
      ],
      buildCode: () => `-- YuseiHub v6.1 Tết 2027 • Main Hub
getgenv().YuseiHub_Mode = "main"
${makeLoaderCall("loader")}`,
    },
    {
      id: "kaitun_main",
      cat: "kaitun",
      previewId: "kaitun_main",
      name: "Kaitun Auto (kaitun_main)",
      tag: "TỰ CÀY",
      accent: "#ffc03a",
      desc: "Chế độ Kaitun toàn năng chạy trên nền Main Hub v6.0 kèm Auto Level Pipeline và tự động Hop Boss xuyên suốt Sea 1 → Sea 3.",
      features: [
        "Tự động bật Configs.Kaitun & AutoLevelPipeline ngay khi vào game",
        "Tự nhận nhiệm vụ, cày cấp, chuyển Sea và săn Boss tự động",
        "Tích hợp Hop Boss thông minh & giữ kết nối Anti-AFK",
        "Khởi chạy đồng bộ qua cổng Loader v6.1 kèm reskin Tết 2027",
      ],
      buildCode: () => `-- YuseiHub v6.1 Tết 2027 • Kaitun Auto
getgenv().YuseiHub_Mode = "kaitun_main"
${makeLoaderCall("loader")}`,
    },
    {
      id: "kaitun_max",
      cat: "kaitun",
      previewId: "kaitun_max",
      name: "Kaitun Max (kaitun_max • Godhuman & CDK)",
      tag: "GODHUMAN",
      accent: "#3ee8a6",
      desc: "Dynamic Island HUD Tết 2027: Tự động cày Max Level, full Melee, mở khóa Godhuman, Cursed Dual Katana & Soul Guitar.",
      features: [
        "Dynamic Island HUD Tết 2027 hiển thị tiến độ cày theo thời gian thực",
        "Tự cày Max Level, mua Haki (Skyjump, Buso, Soru, Observation)",
        "Hỗ trợ hoàn thành chuỗi nhiệm vụ Godhuman, CDK & Soul Guitar",
        "Tích hợp FPS Boost, giảm SFX & hỗ trợ treo nhiều acc mượt mà",
      ],
      buildCode: () => `-- YuseiHub v6.1 Tết 2027 • Kaitun Max
getgenv().YuseiHub_Mode = "kaitun_max"
${makeLoaderCall("loader")}`,
    },
    {
      id: "kaitun_levi",
      cat: "kaitun",
      previewId: "kaitun_levi",
      name: "Kaitun Leviathan (kaitun_levi)",
      tag: "BIỂN SÂU",
      accent: "#4cceff",
      desc: "Tự động ra vùng biển Danger 6 tìm Frozen Dimension, săn Leviathan, bắn tim băng, kéo tim về đảo Tiki, Craft Scroll & Enchant Viewer.",
      features: [
        "Tự điều khiển thuyền vượt chướng ngại vật tìm Frozen Dimension",
        "Hỗ trợ săn Leviathan, bắn tim & kéo Leviathan Heart về Tiki Outpost",
        "Tích hợp Craft Scroll & Enchant Viewer theo dõi tiến trình",
        "Tối ưu đường lái biển sâu & tự động né quái cản đường",
      ],
      buildCode: () => `-- YuseiHub v6.1 Tết 2027 • Kaitun Leviathan
getgenv().YuseiHub_Mode = "kaitun_levi"
${makeLoaderCall("loader")}`,
    },
    {
      id: "kaitun_farmfruit",
      cat: "kaitun",
      previewId: "kaitun_farmfruit",
      name: "Kaitun Farm Fruit (kaitun_farmfruit)",
      tag: "SĂN TRÁI",
      accent: "#ff7298",
      desc: "Quét toàn bản đồ phát hiện Trái Ác Quỷ vừa spawn, tự bay nhặt, cất vào kho và Hop API săn trái liên tục (Không Key, Không Discord).",
      features: [
        "Tự bay tìm Trái Ác Quỷ trên map và cất thẳng vào kho (Store Fruit)",
        "Tự động Hop API săn trái liên tục, hỗ trợ BlacklistFruits & Webhook",
        "Bypass Teleport nhanh gọn, chọn sẵn phe Marines hoặc Pirates",
        "Siêu nhẹ, không Key, tối ưu treo máy săn trái cả ngày",
      ],
      hasConfig: "fruit",
      buildCode: () => `-- YuseiHub v6.1 Tết 2027 • Kaitun Farm Fruit
getgenv().YuseiHub_Mode = "kaitun_farmfruit"
getgenv().KaitunFruit = {
    Team = "${cfg.fruitTeam}",
    BlacklistFruits = {},
    UsingHopApi = true,
    Webhook = { Enabled = false, Url = "" },
}
${makeLoaderCall("loader")}`,
    },
    {
      id: "kaitun_boss",
      cat: "kaitun",
      previewId: "kaitun_boss",
      name: "Kaitun Chest & Boss (kaitun_boss)",
      tag: "DB / DK",
      accent: "#ffb644",
      desc: "Auto Farm Chest săn Fist of Darkness / Sweet Chalice, tự triệu hồi và đánh Darkbeard (Sea 2) hoặc Dough King (Sea 3) kèm bảng thống kê.",
      features: [
        "Hỗ trợ chọn mục tiêu Darkbeard (Sea 2) hoặc Dough King (Sea 3)",
        "Tự động farm rương theo ChestLimit, Bypass Teleport & AutoResume",
        "Tùy chọn vũ khí đánh Boss (Melee / Sword / Blox Fruit) & phe",
        "Hiển thị bảng thống kê tiến độ nhặt rương và hạ Boss trực tiếp",
      ],
      hasConfig: "boss",
      buildCode: () => `-- YuseiHub v6.1 Tết 2027 • Kaitun Chest & Boss
getgenv().YuseiHub_Mode = "kaitun_boss"
getgenv().Boss = "${cfg.bossTarget}"
getgenv().Weapon = "${cfg.bossWeapon}"
getgenv().Team = "${cfg.bossTeam}"
getgenv().ChestLimit = ${cfg.bossChests}
getgenv().AutoResume = true
getgenv().BypassTeleport = true
${makeLoaderCall("loader")}`,
    },
    {
      id: "menuhop",
      cat: "tools",
      previewId: "menuhop",
      name: "Menu Hop Pro (menuhop • 15 Sự Kiện)",
      tag: "15 SỰ KIỆN",
      accent: "#ff9248",
      desc: "Menu Hop giao diện Tết 2027 kèm Icon Mèo Thần Tài: tìm và nhảy thẳng server Rip Indra, Dough King, Mirage, Full Moon, Haki, Sword & tự đổi Sea.",
      features: [
        "Đủ 15 nhóm sự kiện: Server 4h, Pirate Raid, Haki Colors, Rip Indra, Dough King, Mirage, Full Moon, Legendary Swords...",
        "Tự động nhận diện Sea 1 / Sea 2 / Sea 3 và tự đổi Sea khi cần",
        "Hỗ trợ Auto Hop server mới (< 90s) còn chỗ (< 12 người)",
        "Hoạt động mượt trên mọi executor PC & Mobile",
      ],
      buildCode: () => `-- YuseiHub v6.1 Tết 2027 • Menu Hop Pro (15 Sự Kiện)
getgenv().YuseiHub_Mode = "menuhop"
${makeLoaderCall("loader")}`,
    },
    {
      id: "fluent",
      cat: "tools",
      previewId: "fluent",
      name: "Fluent Lite (fluent • Siêu Nhẹ)",
      tag: "SIÊU NHẸ",
      accent: "#ff78be",
      desc: "Giao diện Fluent tinh gọn tối ưu riêng cho điện thoại & máy cấu hình thấp: Portal Teleport, Smooth Farm & Auto Raid nhẹ RAM.",
      features: [
        "UI Fluent mượt nhẹ, tiết kiệm RAM, giữ ổn định 60fps khi farm lâu",
        "Đầy đủ Smooth Farm, Portal Teleport, Auto Sea 2/3, Auto Stats & Raid",
        "Tích hợp Anti-AFK và chế độ giảm đồ họa cho máy yếu",
        "Khởi chạy đồng bộ qua cổng bảo vệ Loader v6.1",
      ],
      buildCode: () => `-- YuseiHub v6.1 Tết 2027 • Fluent Lite
getgenv().YuseiHub_Mode = "fluent"
${makeLoaderCall("loader")}`,
    },
    {
      id: "webhop",
      cat: "tools",
      previewId: null,
      name: "Web Hop In-Game (Nhảy Nhanh 1 Lệnh)",
      tag: "WEB HOP",
      accent: "#a88bff",
      desc: "Gọi thẳng API /api/recent của chính website này từ trong Roblox để tự teleport ngay vào server sự kiện còn chỗ mới nhất.",
      features: [
        "Kết nối trực tiếp /api/recent của domain yuseihub.vercel.app",
        "Đổi sự kiện mục tiêu linh hoạt: Mirage, Rip Indra, Dough King, FullMoon, Darkbeard...",
        "Tự lọc server còn slot (< 12 người) & teleport bằng __ServerBrowser",
        "Chạy tức thì không cần mở menu phụ",
      ],
      hasConfig: "hop",
      buildCode: () => `-- YuseiHub • Web Hop In-Game
getgenv().YuseiHopTarget = "${cfg.hopTarget}"
${makeLoaderCall("webhop")}`,
    },
  ];

  let activeCat = "all";

  function copyCode(txt, title) {
    const ok = () => {
      if (window.YuseiAudio) window.YuseiAudio.playClick(1.25);
      if (window.showSiteToast) window.showSiteToast(`Đã sao chép: ${title}`);
    };
    if (navigator.clipboard && navigator.clipboard.writeText) {
      navigator.clipboard.writeText(txt).then(ok).catch(() => fallback(txt, ok));
    } else {
      fallback(txt, ok);
    }
  }

  function fallback(txt, cb) {
    try {
      const ta = document.createElement("textarea");
      ta.value = txt; ta.style.cssText = "position:fixed;opacity:0;";
      document.body.appendChild(ta); ta.select(); document.execCommand("copy");
      document.body.removeChild(ta); cb && cb();
    } catch (_) {}
  }

  function renderConfigStrip(sc) {
    if (!sc.hasConfig) return "";
    if (sc.hasConfig === "boss") {
      return `<div class="sc-cfg-row">
        <label><span>Boss</span><select data-cfg="bossTarget" class="hub-select">${["Darkbeard","Dough King"].map((b)=>`<option ${cfg.bossTarget===b?"selected":""}>${b}</option>`).join("")}</select></label>
        <label><span>Weapon</span><select data-cfg="bossWeapon" class="hub-select">${["Melee","Sword","Blox Fruit"].map((w)=>`<option ${cfg.bossWeapon===w?"selected":""}>${w}</option>`).join("")}</select></label>
        <label><span>Team</span><select data-cfg="bossTeam" class="hub-select">${["Pirates","Marines"].map((t)=>`<option ${cfg.bossTeam===t?"selected":""}>${t}</option>`).join("")}</select></label>
        <label><span>ChestLimit</span><input data-cfg="bossChests" type="number" min="10" max="150" value="${cfg.bossChests}" class="hub-select" style="width:70px"/></label>
      </div>`;
    }
    if (sc.hasConfig === "fruit") {
      return `<div class="sc-cfg-row">
        <label><span>Team</span><select data-cfg="fruitTeam" class="hub-select">${["Marines","Pirates"].map((t)=>`<option ${cfg.fruitTeam===t?"selected":""}>${t}</option>`).join("")}</select></label>
      </div>`;
    }
    if (sc.hasConfig === "hop") {
      return `<div class="sc-cfg-row">
        <label><span>Sự Kiện Mục Tiêu</span><select data-cfg="hopTarget" class="hub-select">${["Mirage","Rip Indra","Dough King","FullMoon","Darkbeard","Cake Prince","Cake Queen","Near4Hours","Raid Castle","Tyrant of the Skies","Soul Reaper"].map((ev)=>`<option ${cfg.hopTarget===ev?"selected":""}>${ev}</option>`).join("")}</select></label>
      </div>`;
    }
    return "";
  }

  function render() {
    const tabWrap = document.getElementById("scriptsTabs");
    const grid = document.getElementById("scriptsGrid");
    if (!tabWrap || !grid) return;

    tabWrap.innerHTML = "";
    CATS.forEach((c) => {
      const cnt = c.id === "all" ? SCRIPTS.length : SCRIPTS.filter((s) => s.cat === c.id).length;
      const b = document.createElement("button");
      b.className = "pill-btn" + (activeCat === c.id ? " active" : "");
      b.textContent = `${c.label} (${cnt})`;
      b.onclick = () => {
        if (window.YuseiAudio) window.YuseiAudio.playClick(1.14);
        activeCat = c.id;
        render();
      };
      tabWrap.appendChild(b);
    });

    const list = activeCat === "all" ? SCRIPTS : SCRIPTS.filter((s) => s.cat === activeCat);
    grid.innerHTML = "";

    list.forEach((sc) => {
      const card = document.createElement("article");
      card.className = "bento-card sc-card";
      card.innerHTML = `
        <div class="sc-head">
          <div>
            <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap">
              <h3 class="display" style="font-size:18px;font-weight:700">${sc.name}</h3>
              <span class="brand-tag" style="color:${sc.accent};border-color:${sc.accent}55;background:${sc.accent}18">${sc.tag}</span>
            </div>
            <p class="sc-desc">${sc.desc}</p>
          </div>
        </div>

        <ul class="sc-feats">
          ${sc.features.map((f) => `<li><span></span>${f}</li>`).join("")}
        </ul>

        ${renderConfigStrip(sc)}

        <pre class="sc-code mono" data-code="${sc.id}"></pre>

        <div class="sc-actions">
          <button class="cta-main" data-copy="${sc.id}" style="height:36px;padding:0 16px;font-size:12.5px;flex:1;justify-content:center">
            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"/></svg>
            Sao Chép Loadstring
          </button>
          ${sc.previewId ? `<button class="pill-btn" data-try="${sc.previewId}" style="height:36px">Xem UI</button>` : `<a class="pill-btn" href="#webhop" style="height:36px;text-decoration:none">Mở Web Hop</a>`}
        </div>
      `;

      const pre = card.querySelector(`[data-code="${sc.id}"]`);
      pre.textContent = sc.buildCode();

      card.querySelectorAll("[data-cfg]").forEach((inp) => {
        const update = () => {
          const k = inp.dataset.cfg;
          if (inp.type === "number") cfg[k] = Number(inp.value) || cfg[k];
          else cfg[k] = inp.value;
          pre.textContent = sc.buildCode();
        };
        inp.addEventListener("input", update);
        inp.addEventListener("change", update);
      });

      card.querySelector(`[data-copy="${sc.id}"]`).onclick = () => copyCode(sc.buildCode(), sc.name);

      const tryBtn = card.querySelector("[data-try]");
      if (tryBtn) {
        tryBtn.onclick = () => {
          if (window.YuseiPreviewSelect) window.YuseiPreviewSelect(sc.previewId);
          const sec = document.getElementById("preview");
          if (sec) sec.scrollIntoView({ behavior: "smooth" });
        };
      }

      card.addEventListener("mousemove", (e) => {
        const r = card.getBoundingClientRect();
        card.style.setProperty("--mx", `${e.clientX - r.left}px`);
        card.style.setProperty("--my", `${e.clientY - r.top}px`);
      });

      grid.appendChild(card);
    });
  }

  function init() {
    render();
    const copyAllBtn = document.getElementById("btnCopyMainLoader");
    if (copyAllBtn) {
      copyAllBtn.onclick = () => copyCode(SCRIPTS[0].buildCode(), "YuseiHub Loader v6.1");
    }
  }

  return { init, render, getScripts: () => SCRIPTS };
})();
