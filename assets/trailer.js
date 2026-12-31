/* ==========================================================================
   YuseiHub — Motion-Graphics UI Showcase (56.16s @ 60fps)
   Beat-synced to assets/showcase_music.mp3 (exact measured cut & beat map)
   100% Real YuseiHub Scripts & UIs (Loader • Main+Event • Fluent • Kaitun • Web Hop)
   ========================================================================== */
window.YuseiTrailer = (function () {
  const DURATION = 56.163;

  // Exact 60 measured bass transients from showcase_music.mp3 (seconds)
  const BEATS = [
    3.13, 4.23, 4.77, 5.3, 6.4, 7.47, 8.57, 9.1, 9.63, 10.43, 10.73, 11.07,
    12.87, 13.4, 13.93, 15.03, 17.2, 17.73, 18.27, 18.63, 19.07, 20.4, 21.5,
    22.03, 22.6, 23.23, 23.67, 24.9, 25.43, 25.83, 26.37, 26.9, 27.43, 27.73,
    28.17, 28.5, 28.87, 29.2, 30.0, 30.4, 30.7, 31.23, 31.77, 32.3, 32.73,
    33.13, 33.93, 34.47, 35.0, 35.53, 35.93, 36.23, 36.63, 37.7, 40.93, 41.77,
    45.27, 45.8, 49.57, 50.4
  ];

  // Exact scene cuts synced to music track
  const SCENES = [
    { t: 0.00,  end: 3.13,  label: "01 · Intro" },
    { t: 3.13,  end: 8.47,  label: "02 · Loader UI" },
    { t: 8.47,  end: 14.80, label: "03 · Combat Drop" },
    { t: 14.80, end: 24.63, label: "04 · Main & ESP" },
    { t: 24.63, end: 37.43, label: "05 · Kaitun & Themes" },
    { t: 37.43, end: 51.53, label: "06 · Web Hop & Presets" },
    { t: 51.53, end: 56.163, label: "07 · YuseiHub" },
  ];

  let canvas, ctx, audioEl, rangeEl, timeEl, playBtn, overlayEl, chapBtns = [];
  let audioCtx = null, mediaSrc = null, recDest = null;
  let playing = false, time = 0, lastTs = 0, recorder = null, chunks = [];

  const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
  const lerp = (a, b, t) => a + (b - a) * t;
  const easeOutExpo = (x) => (x >= 1 ? 1 : 1 - Math.pow(2, -10 * x));
  const easeInOutCubic = (x) => (x < 0.5 ? 4 * x * x * x : 1 - Math.pow(-2 * x + 2, 3) / 2);
  const easeOutBack = (x) => { const c1 = 1.70158, c3 = c1 + 1; return 1 + c3 * Math.pow(x - 1, 3) + c1 * Math.pow(x - 1, 2); };

  // Compute exact beat impact intensity (0..1) from measured timestamps
  function getBeatPunch(t) {
    let best = 0;
    for (let i = 0; i < BEATS.length; i++) {
      const dt = t - BEATS[i];
      if (dt >= 0 && dt < 0.34) {
        const p = Math.pow(1 - dt / 0.34, 3.6);
        if (p > best) best = p;
      }
    }
    return best;
  }

  function rrect(c, x, y, w, h, r) {
    c.beginPath();
    c.moveTo(x + r, y); c.arcTo(x + w, y, x + w, y + h, r);
    c.arcTo(x + w, y + h, x, y + h, r); c.arcTo(x, y + h, x, y, r);
    c.arcTo(x, y, x + w, y, r); c.closePath();
  }

  // Deep blueprint dot-grid canvas + floating technical HUD telemetry
  function drawBackdrop(c, W, H, t, tintA, tintB, punch) {
    c.fillStyle = "#0b0e16";
    c.fillRect(0, 0, W, H);

    // Subtle volumetric corner glows
    const g1 = c.createRadialGradient(W * 0.2, H * 0.24, 10, W * 0.2, H * 0.24, 420 + punch * 80);
    g1.addColorStop(0, tintA); g1.addColorStop(1, "rgba(0,0,0,0)");
    c.fillStyle = g1; c.fillRect(0, 0, W, H);

    const g2 = c.createRadialGradient(W * 0.82, H * 0.78, 10, W * 0.82, H * 0.78, 460 + punch * 70);
    g2.addColorStop(0, tintB); g2.addColorStop(1, "rgba(0,0,0,0)");
    c.fillStyle = g2; c.fillRect(0, 0, W, H);

    // Fine blueprint grid & micro dots
    c.strokeStyle = "rgba(180,198,255,0.032)";
    c.lineWidth = 1;
    for (let x = 64; x < W; x += 128) { c.beginPath(); c.moveTo(x, 0); c.lineTo(x, H); c.stroke(); }
    for (let y = 64; y < H; y += 128) { c.beginPath(); c.moveTo(0, y); c.lineTo(W, y); c.stroke(); }

    // Subtle diagonal carbon micro-texture lines
    c.fillStyle = "rgba(255,255,255,0.025)";
    for (let y = 0; y < H; y += 6) {
      c.fillRect(0, y, W, 1);
    }

    // Minimal floating telemetry markings matching reference (`0011010 00`, `x x x`, `new year`)
    c.save();
    c.font = "600 13px 'JetBrains Mono',monospace";
    c.fillStyle = "rgba(190,202,235,0.22)";
    c.textAlign = "left";
    const bin = Math.floor(t * 6) % 2 === 0 ? "0011010 00" : "0011011 01";
    c.fillText(bin, 48, 224);
    c.fillText("yuseihub · new year", W - 240, 178);
    c.fillStyle = "rgba(245,196,105,0.24)";
    for (let k = 0; k < 4; k++) c.fillText("x", 365, 535 + k * 24);
    c.restore();
  }

  // Crisp dark glass window matching real YuseiHub New Year Glass Command Deck
  function drawGlassWindow(c, x, y, w, h, r, borderCol = "rgba(245,196,105,0.32)") {
    c.save();
    c.shadowColor = "rgba(0,0,0,0.75)";
    c.shadowBlur = 46;
    c.shadowOffsetY = 20;
    rrect(c, x, y, w, h, r);
    c.fillStyle = "rgba(16, 13, 19, 0.94)";
    c.fill();
    c.restore();

    rrect(c, x, y, w, h, r);
    c.strokeStyle = "rgba(255,255,255,0.12)";
    c.lineWidth = 1.4;
    c.stroke();

    // Specular rim accent on top edge
    const sg = c.createLinearGradient(x + 20, y, x + w - 20, y);
    sg.addColorStop(0, "rgba(255,255,255,0)");
    sg.addColorStop(0.5, borderCol);
    sg.addColorStop(1, "rgba(255,255,255,0)");
    c.strokeStyle = sg;
    c.lineWidth = 1.8;
    c.beginPath(); c.moveTo(x + 24, y + 1); c.lineTo(x + w - 24, y + 1); c.stroke();
  }

  // Cute New Year Cat mini vector emblem (YuseiHub's own header badge)
  function drawCatEmblem(c, cx, cy, sz) {
    c.save();
    c.translate(cx, cy);
    const s = sz / 40;
    c.scale(s, s);
    // Ears
    c.fillStyle = "#FFF7EC";
    c.beginPath(); c.moveTo(-12, -2); c.lineTo(-14, -14); c.lineTo(-3, -8); c.closePath(); c.fill();
    c.beginPath(); c.moveTo(12, -2); c.lineTo(14, -14); c.lineTo(3, -8); c.closePath(); c.fill();
    // Face
    c.beginPath(); c.ellipse(0, 3, 14, 11, 0, 0, Math.PI * 2); c.fill();
    // Crimson-gold Tết crown
    rrect(c, -9, -14, 18, 7, 3.5);
    c.fillStyle = "#D62839"; c.fill();
    c.strokeStyle = "#F5C469"; c.lineWidth = 1.3; c.stroke();
    c.fillStyle = "#F5C469"; c.beginPath(); c.arc(0, -10.5, 2.4, 0, Math.PI * 2); c.fill();
    // Eyes & blush
    c.fillStyle = "#321222";
    c.beginPath(); c.arc(-5, 2, 2.2, 0, Math.PI * 2); c.arc(5, 2, 2.2, 0, Math.PI * 2); c.fill();
    c.fillStyle = "#fff";
    c.beginPath(); c.arc(-5.7, 1.3, 0.8, 0, Math.PI * 2); c.arc(4.3, 1.3, 0.8, 0, Math.PI * 2); c.fill();
    c.fillStyle = "rgba(255,143,163,0.65)";
    c.beginPath(); c.ellipse(-8.5, 5.5, 2.5, 1.3, 0, 0, Math.PI * 2); c.ellipse(8.5, 5.5, 2.5, 1.3, 0, 0, Math.PI * 2); c.fill();
    c.restore();
  }

  function drawSwitch(c, x, y, on, accent = "#f5c469") {
    rrect(c, x, y, 42, 22, 11);
    c.fillStyle = on ? accent : "rgba(255,255,255,0.14)";
    c.fill();
    c.beginPath();
    c.arc(on ? x + 31 : x + 11, y + 11, 8, 0, Math.PI * 2);
    c.fillStyle = on ? "#140806" : "#fff";
    c.fill();
  }

  // Crisp pixel/hand pointer cursor
  function drawHandCursor(c, x, y, clickPulse) {
    c.save();
    c.translate(x, y);
    if (clickPulse > 0.02) {
      c.strokeStyle = `rgba(245,196,105,${clickPulse * 0.9})`;
      c.lineWidth = 2.4;
      c.beginPath();
      c.arc(4, 4, (1 - clickPulse) * 32 + 6, 0, Math.PI * 2);
      c.stroke();
    }
    const sc = 1 - clickPulse * 0.14;
    c.scale(sc, sc);
    c.shadowColor = "rgba(0,0,0,0.75)";
    c.shadowBlur = 12;
    c.fillStyle = "#ffffff";
    c.strokeStyle = "#0e1018";
    c.lineWidth = 2;
    c.beginPath();
    c.moveTo(0, 0); c.lineTo(0, 24); c.lineTo(6.5, 18.5); c.lineTo(11.5, 28);
    c.lineTo(15.5, 26); c.lineTo(10.5, 16.5); c.lineTo(18, 16.5); c.closePath();
    c.fill(); c.stroke();
    c.restore();
  }

  // Scanline kinetic matrix typography
  function drawMatrixText(c, text, cx, cy, subText, accent, punch, t) {
    c.save();
    c.textAlign = "center";
    c.font = "700 112px 'Clash Display',sans-serif";
    // Pixelated glowing ghost blocks behind letters
    for (let i = -3; i <= 3; i++) {
      c.fillStyle = i % 2 === 0 ? "rgba(56,189,248,0.16)" : "rgba(245,196,105,0.16)";
      const jitter = Math.sin(t * 28 + i * 3) * (6 + punch * 14);
      c.fillText(text, cx + jitter, cy + i * 4);
    }
    // Chromatic offset outline
    c.lineWidth = 2.6;
    c.strokeStyle = "rgba(230,57,70,0.75)";
    c.strokeText(text, cx - (3 + punch * 8), cy);
    c.strokeStyle = "rgba(56,189,248,0.75)";
    c.strokeText(text, cx + (3 + punch * 8), cy);
    // Crisp white glowing hollow + subtle fill
    c.fillStyle = "rgba(255,255,255,0.12)";
    c.fillText(text, cx, cy);
    c.strokeStyle = "#ffffff";
    c.lineWidth = 2.2;
    c.strokeText(text, cx, cy);

    // Horizontal scanline cutout shimmer
    c.fillStyle = "rgba(11,14,22,0.42)";
    for (let sy = cy - 95; sy < cy + 20; sy += 7) c.fillRect(cx - 460, sy, 920, 2);

    // Crisp sub label pill
    c.font = "700 18px 'JetBrains Mono',monospace";
    c.fillStyle = accent;
    c.fillText(subText, cx, cy + 52);
    c.restore();
  }

  // Target-tracking lock-on bounding box
  function drawTrackBox(c, x, y, w, h, coord, label, sub, col, punch) {
    const ch = 12;
    c.save();
    // Subtle RGB chromatic ghost box on beat
    if (punch > 0.25) {
      c.strokeStyle = "rgba(255,48,88,0.55)";
      c.lineWidth = 1.5;
      c.strokeRect(x - punch * 5, y, w, h);
      c.strokeStyle = "rgba(56,189,248,0.55)";
      c.strokeRect(x + punch * 5, y, w, h);
    }
    c.fillStyle = "rgba(14,18,28,0.48)";
    c.fillRect(x, y, w, h);
    c.strokeStyle = "rgba(255,255,255,0.32)";
    c.lineWidth = 1.2;
    c.strokeRect(x, y, w, h);
    // Corner brackets
    c.strokeStyle = col;
    c.lineWidth = 2.4;
    c.beginPath();
    c.moveTo(x, y + ch); c.lineTo(x, y); c.lineTo(x + ch, y);
    c.moveTo(x + w - ch, y); c.lineTo(x + w, y); c.lineTo(x + w, y + ch);
    c.moveTo(x, y + h - ch); c.lineTo(x, y + h); c.lineTo(x + ch, y + h);
    c.moveTo(x + w - ch, y + h); c.lineTo(x + w, y + h); c.lineTo(x + w, y + h - ch);
    c.stroke();

    c.textAlign = "left";
    c.font = "700 12px 'JetBrains Mono',monospace";
    c.fillStyle = "rgba(255,255,255,0.85)";
    c.fillText(coord, x + 8, y - 8);
    c.font = "800 16px 'Satoshi',sans-serif";
    c.fillStyle = "#ffffff";
    c.fillText(label, x + 12, y + 26);
    c.font = "600 12px 'JetBrains Mono',monospace";
    c.fillStyle = col;
    c.fillText(sub, x + 12, y + 46);
    c.restore();
  }

  // Real YuseiHub Loader Header & Tabs
  function drawRealLoaderChrome(c, x, y, w, activeTabIdx, accent = "#e63946", gold = "#f5c469") {
    // Top Header Banner (68px)
    const hg = c.createLinearGradient(x, y, x + w, y + 68);
    hg.addColorStop(0, "rgba(82,17,29,0.72)");
    hg.addColorStop(1, "rgba(20,12,18,0.92)");
    rrect(c, x + 1, y + 1, w - 2, 68, 18);
    c.fillStyle = hg; c.fill();

    // Cute New Year Cat badge + Title
    rrect(c, x + 18, y + 14, 40, 40, 11);
    c.fillStyle = "rgba(0,0,0,0.42)"; c.fill();
    c.strokeStyle = gold; c.lineWidth = 1.2; c.stroke();
    drawCatEmblem(c, x + 38, y + 34, 30);

    c.textAlign = "left";
    c.fillStyle = "#fff"; c.font = "700 22px 'Clash Display',sans-serif";
    c.fillText("YuseiHub", x + 70, y + 36);
    c.fillStyle = "#b8a6aa"; c.font = "600 11.5px 'Satoshi',sans-serif";
    c.fillText("Chúc Mừng Năm Mới  ·  Glass Command Deck 60fps", x + 70, y + 54);

    // 5 Real Theme Swatches + 5 Real Lang Pills on top-right
    const swatches = ["#e63946", "#38bdf8", "#ff5d8f", "#2ec4b6", "#f3dfb0"];
    swatches.forEach((col, i) => {
      c.beginPath(); c.arc(x + w - 180 + i * 18, y + 26, 5.5, 0, Math.PI * 2);
      c.fillStyle = col; c.fill();
      if (col === accent) { c.strokeStyle = "#fff"; c.lineWidth = 1.6; c.stroke(); }
    });
    const langs = ["VI", "EN", "中文", "ไทย", "ES"];
    langs.forEach((lg, i) => {
      const lx = x + w - 196 + i * 36;
      rrect(c, lx, y + 40, 31, 18, 6);
      c.fillStyle = i === 0 ? "rgba(245,196,105,0.22)" : "rgba(255,255,255,0.06)"; c.fill();
      c.textAlign = "center";
      c.fillStyle = i === 0 ? gold : "#9d9298";
      c.font = "700 9.5px 'Satoshi',sans-serif";
      c.fillText(lg, lx + 15.5, y + 52);
    });
    c.textAlign = "left";

    // Horizontal Tab Bar (exact 4 tabs from Loader)
    c.fillStyle = "rgba(10,8,12,0.78)";
    c.fillRect(x + 1, y + 69, w - 2, 42);
    const tabs = ["Chế Độ", "Cấu Hình Kaitun", "Radar & Server", "Giao Diện Tết"];
    tabs.forEach((tb, i) => {
      const tx = x + 18 + i * 144;
      const active = i === activeTabIdx;
      rrect(c, tx, y + 76, 134, 28, 8);
      c.fillStyle = active ? "rgba(245,196,105,0.16)" : "transparent"; c.fill();
      if (active) { c.strokeStyle = "rgba(245,196,105,0.45)"; c.lineWidth = 1; c.stroke(); }
      c.textAlign = "center";
      c.fillStyle = active ? gold : "#9c93a0";
      c.font = "700 12.5px 'Satoshi',sans-serif";
      c.fillText(tb, tx + 67, y + 94);
    });
    c.textAlign = "left";
  }

  function drawFrame(t) {
    const W = canvas.width, H = canvas.height;
    const punch = getBeatPunch(t);

    // Exact scene index
    let sIdx = SCENES.findIndex((s) => t >= s.t && t < s.end);
    if (sIdx < 0) sIdx = SCENES.length - 1;
    const sc = SCENES[sIdx];
    const lt = t - sc.t;
    const entry = easeOutExpo(clamp(lt / 0.48, 0, 1));

    // Prism cut flashes on key drops
    const flashCuts = [3.13, 8.47, 17.13, 20.40, 24.63, 37.43, 51.53];
    let flashAlpha = 0;
    for (let i = 0; i < flashCuts.length; i++) {
      const dt = t - flashCuts[i];
      if (dt >= 0 && dt < 0.28) flashAlpha = Math.max(flashAlpha, Math.pow(1 - dt / 0.28, 2.2));
    }

    // Scene-specific backdrop glow palette
    const bgTints = [
      ["rgba(230,57,70,0.22)", "rgba(245,196,105,0.16)"],
      ["rgba(230,57,70,0.20)", "rgba(130,140,255,0.16)"],
      ["rgba(56,189,248,0.24)", "rgba(230,57,70,0.22)"],
      ["rgba(148,163,255,0.20)", "rgba(245,196,105,0.16)"],
      ["rgba(255,93,143,0.22)", "rgba(245,196,105,0.18)"],
      ["rgba(56,189,248,0.22)", "rgba(245,196,105,0.18)"],
      ["rgba(230,57,70,0.24)", "rgba(245,196,105,0.20)"],
    ];
    drawBackdrop(ctx, W, H, t, bgTints[sIdx][0], bgTints[sIdx][1], punch);

    // Camera micro-shake + velocity zoom on beat (smooth graph-editor motion)
    const shakeX = Math.sin(t * 74) * 5.5 * punch;
    const shakeY = Math.cos(t * 86) * 4.0 * punch;
    const camScale = 1 + punch * 0.036;

    ctx.save();
    ctx.translate(W / 2 + shakeX, H / 2 + shakeY);
    ctx.scale(camScale, camScale);
    ctx.translate(-W / 2, -H / 2);

    /* ==================== SCENE 0 (0.00 – 3.13s): INTRO WORDMARK ==================== */
    if (sIdx === 0) {
      const reveal = easeOutExpo(clamp((t - 0.35) / 0.85, 0, 1));
      const zoomOut = t > 2.35 ? easeInOutCubic(clamp((t - 2.35) / 0.78, 0, 1)) : 0;
      const scIn = lerp(0.86, 1.0, reveal) + zoomOut * 0.45;
      ctx.save();
      ctx.translate(W / 2, H / 2);
      ctx.scale(scIn, scIn);
      ctx.globalAlpha = 1 - zoomOut * 0.85;

      // Glowing rounded pill mark (mirroring MNTOOLS pill + wordmark at 00:01)
      const pillX = -325;
      rrect(ctx, pillX - 24, -22, 44, 44, 14);
      ctx.fillStyle = "#f5c469";
      ctx.shadowColor = "rgba(245,196,105,0.55)"; ctx.shadowBlur = 24;
      ctx.fill();
      ctx.shadowBlur = 0;
      drawCatEmblem(ctx, pillX - 2, 0, 32);

      // Split-tone wordmark: YUSEI (gold-periwinkle) + HUB (crisp white)
      ctx.font = "700 112px 'Clash Display',sans-serif";
      ctx.textAlign = "left";
      // Pixel glitch cut on t ~ 1.75–2.25
      const gl = (t > 1.75 && t < 2.35) ? Math.sin(t * 48) * 9 : 0;
      ctx.fillStyle = "#f5c469";
      ctx.fillText("YUSEI", -254 + gl, 36);
      ctx.fillStyle = "#ffffff";
      ctx.fillText("HUB", 92 - gl * 0.7, 36);

      if (Math.abs(gl) > 3) {
        ctx.fillStyle = "#0b0e16";
        ctx.fillRect(-260, -8, 610, 12);
      }

      ctx.textAlign = "center";
      ctx.font = "600 16px 'JetBrains Mono',monospace";
      ctx.fillStyle = "rgba(255,255,255,0.56)";
      ctx.fillText("BLOX FRUITS  ·  NEW YEAR EDITION  ·  BY ! YUSEI", 0, 86);
      ctx.restore();
    }

    /* ==================== SCENE 1 (3.13 – 8.47s): REAL YUSEIHUB LOADER + CURSOR ==================== */
    else if (sIdx === 1) {
      const tilt = lerp(-0.075, -0.025, entry);
      const slideY = (1 - entry) * 90;
      ctx.save();
      ctx.translate(W / 2, H / 2 + slideY);
      ctx.transform(1, tilt * 0.45, -tilt * 0.55, 0.96, 0, 0);

      const ww = 820, wh = 510, wx = -ww / 2, wy = -wh / 2;
      drawGlassWindow(ctx, wx, wy, ww, wh, 22, "#f5c469");
      drawRealLoaderChrome(ctx, wx, wy, ww, 0, "#e63946", "#f5c469");

      // Real Modes list (active hubs & kaitun)
      const modes = [
        { name: "Main Hub", tag: "TẾT HOT", desc: "Farm Level, Boss, Raid, Sea Event, Quest & PvP", col: "#e63946", at: 3.9 },
        { name: "Kaitun Max", tag: "AUTO CÀY", desc: "Tự cày Level 3000, Godhuman, CDK & Soul Guitar", col: "#34d399", at: 4.5 },
        { name: "Kaitun V4", tag: "MỚI", desc: "Up Gear V4 theo đội · Auto Join · Auto Change Race", col: "#ff8fa3", at: 5.1 },
        { name: "Kaitun Darkbeard", tag: "MỚI", desc: "Nhặt rương · Fist of Darkness · Đánh Darkbeard", col: "#f5c469", at: 5.8 },
        { name: "Race V3 + Pull Lever", tag: "MỚI", desc: "Nâng Race V3 · Farm Fragment · Gạt cần Mirage", col: "#38bdf8", at: 6.4 },
      ];

      modes.forEach((m, i) => {
        const ry = wy + 126 + i * 62;
        const on = t >= m.at;
        const activeRow = (i === 0 && t < 4.5) || (i === 1 && t >= 4.5 && t < 5.1) || (i === 2 && t >= 5.1 && t < 5.8) || (i === 3 && t >= 5.8 && t < 6.4) || (i === 4 && t >= 6.4);
        rrect(ctx, wx + 22, ry, ww - 44, 52, 12);
        ctx.fillStyle = activeRow ? "rgba(245,196,105,0.12)" : "rgba(255,255,255,0.035)";
        ctx.fill();
        ctx.strokeStyle = activeRow ? "rgba(245,196,105,0.52)" : "rgba(255,255,255,0.07)";
        ctx.lineWidth = 1.2; ctx.stroke();

        // Drag handle dots
        ctx.fillStyle = "rgba(255,255,255,0.28)";
        for (let d = 0; d < 3; d++) {
          ctx.fillRect(wx + 36, ry + 17 + d * 7, 3, 3);
          ctx.fillRect(wx + 42, ry + 17 + d * 7, 3, 3);
        }
        // Mode color badge
        rrect(ctx, wx + 56, ry + 10, 32, 32, 8);
        ctx.fillStyle = m.col; ctx.fill();

        ctx.textAlign = "left";
        ctx.fillStyle = "#fff"; ctx.font = "700 15.5px 'Satoshi',sans-serif";
        ctx.fillText(m.name, wx + 102, ry + 24);
        ctx.fillStyle = "#a89ca6"; ctx.font = "500 11.5px 'Satoshi',sans-serif";
        ctx.fillText(m.desc, wx + 102, ry + 42);

        // Real tag pill
        rrect(ctx, wx + ww - 220, ry + 14, 78, 24, 99);
        ctx.fillStyle = "rgba(255,255,255,0.06)"; ctx.fill();
        ctx.textAlign = "center";
        ctx.fillStyle = m.col; ctx.font = "800 10px 'JetBrains Mono',monospace";
        ctx.fillText(m.tag, wx + ww - 181, ry + 30);

        drawSwitch(ctx, wx + ww - 118, ry + 15, on, m.col);
        ctx.textAlign = "left";
      });

      // Bottom Launch Bar
      const btnY = wy + wh - 66;
      const launchHover = t >= 7.15;
      const launchClick = t >= 7.47 && t < 7.85 ? 1 - (t - 7.47) / 0.38 : 0;
      rrect(ctx, wx + 22, btnY, 240, 44, 12);
      ctx.fillStyle = launchHover ? "rgba(245,196,105,0.95)" : "rgba(230,57,70,0.88)";
      ctx.fill();
      ctx.textAlign = "center";
      ctx.fillStyle = launchHover ? "#140806" : "#fff";
      ctx.font = "800 14.5px 'Satoshi',sans-serif";
      ctx.fillText("✦  Khởi Chạy Ngay", wx + 142, btnY + 27);

      // Secondary action icons (matching ref 00:07 bottom buttons!)
      ["Cấu Hình", "Radar", "OLED AFK"].forEach((lb, j) => {
        const bx = wx + 276 + j * 172;
        rrect(ctx, bx, btnY, 160, 44, 12);
        ctx.fillStyle = "rgba(255,255,255,0.05)"; ctx.fill();
        ctx.strokeStyle = "rgba(255,255,255,0.1)"; ctx.lineWidth = 1; ctx.stroke();
        ctx.fillStyle = "#c9c2cc"; ctx.font = "700 12.5px 'Satoshi',sans-serif";
        ctx.fillText(lb, bx + 80, btnY + 27);
      });

      // Animated Cursor flipping switches -> then snapping to "Khởi Chạy Ngay" at 7.47s!
      let cx = wx + ww - 96, cy = wy + 150, cp = 0;
      if (t < 6.8) {
        const k = clamp((t - 3.6) / 3.0, 0, 1);
        cy = lerp(wy + 152, wy + 152 + 4 * 62, easeInOutCubic(k));
        cp = modes.reduce((a, m) => Math.max(a, t >= m.at && t < m.at + 0.25 ? 1 - (t - m.at) / 0.25 : 0), 0);
      } else {
        const k = easeInOutCubic(clamp((t - 6.8) / 0.62, 0, 1));
        cx = lerp(wx + ww - 96, wx + 142, k);
        cy = lerp(wy + 152 + 4 * 62, btnY + 24, k);
        cp = launchClick;
      }
      drawHandCursor(ctx, cx, cy, cp);
      ctx.restore();
    }

    /* ==================== SCENE 2 (8.47 – 14.80s): BEAT DROP KINETIC MATRIX ==================== */
    else if (sIdx === 2) {
      // Atmospheric dark radial waves & floating YuseiHub telemetry behind giant kinetic matrix text
      ctx.save();
      const rings = 5;
      for (let r = 0; r < rings; r++) {
        const rad = 110 + r * 115 + punch * 38;
        ctx.strokeStyle = r % 2 === 0 ? "rgba(245,196,105,0.14)" : "rgba(56,189,248,0.14)";
        ctx.lineWidth = 1.6;
        ctx.beginPath(); ctx.arc(W / 2, H / 2, rad, 0, Math.PI * 2); ctx.stroke();
      }
      // Subtle dimmed real YuseiHub HUD silhouette behind matrix words
      ctx.globalAlpha = 0.22;
      drawGlassWindow(ctx, W / 2 - 430, H / 2 - 220, 860, 440, 22, "#38bdf8");
      ctx.globalAlpha = 1;

      const words = [
        { at: 8.47,  txt: "AUTO FARM",   sub: "YUSEIHUB MAIN  ·  LEVEL 3,000  ·  AUTO QUEST",     col: "#f5c469" },
        { at: 10.60, txt: "FAST ATTACK", sub: "ATTACK NO ANIMATION  ·  AUTO CLICK  ·  ZERO DELAY", col: "#38bdf8" },
        { at: 12.10, txt: "BRING MOB",   sub: "SMOOTH FARM MODE  ·  BUDDHA FARM  ·  GODHUMAN",    col: "#ff8fa3" },
        { at: 13.40, txt: "ZERO LAG",    sub: "FPS BOOST ULTRA SMOOTH  ·  OLED AFK  ·  60 FPS",   col: "#34d399" },
      ];
      let cur = words[0];
      for (let i = 0; i < words.length; i++) if (t >= words[i].at) cur = words[i];
      drawMatrixText(ctx, cur.txt, W / 2, H / 2 + 24, cur.sub, cur.col, punch, t);
      ctx.restore();
    }

    /* ==================== SCENE 3 (14.80 – 24.63s): REAL MAIN+EVENT UI & LIVE ESP TRACKING ==================== */
    else if (sIdx === 3) {
      // Sub-segment A (14.80–17.13) & C (20.40–21.97): Real YuseiHub Main + Event Window
      if (t < 17.13 || (t >= 20.40 && t < 21.97)) {
        const isSecond = t >= 20.40;
        ctx.save();
        ctx.translate(W / 2, H / 2);
        ctx.transform(1, isSecond ? -0.025 : 0.028, isSecond ? 0.03 : -0.032, 0.97, 0, 0);
        const ww = 840, wh = 500, wx = -ww / 2, wy = -wh / 2;
        drawGlassWindow(ctx, wx, wy, ww, wh, 22, isSecond ? "#38bdf8" : "#f5c469");

        // Top Window Bar matching real Main + Event & Fluent UI
        ctx.textAlign = "left";
        drawCatEmblem(ctx, wx + 36, wy + 34, 28);
        ctx.fillStyle = "#fff"; ctx.font = "700 21px 'Clash Display',sans-serif";
        ctx.fillText("YuseiHub", wx + 60, wy + 40);
        ctx.fillStyle = "#f5c469"; ctx.font = "700 12px 'JetBrains Mono',monospace";
        ctx.fillText(isSecond ? "ESP & FRUIT SNIPER" : "MAIN + EVENT  ·  BLOX FRUITS", wx + 178, wy + 39);

        // Real Left Sidebar Tabs
        const sideTabs = ["Status & Server", "Main Farm", "Sea Event", "Upgrade Race", "Get Items", "Volcano Event", "ESP", "PVP", "Setting"];
        const activeSide = isSecond ? 6 : 3;
        rrect(ctx, wx + 16, wy + 64, 196, wh - 80, 14);
        ctx.fillStyle = "rgba(255,255,255,0.03)"; ctx.fill();
        sideTabs.forEach((st, i) => {
          const sy = wy + 76 + i * 44;
          const act = i === activeSide;
          rrect(ctx, wx + 24, sy, 180, 36, 9);
          ctx.fillStyle = act ? "rgba(245,196,105,0.16)" : "transparent"; ctx.fill();
          ctx.fillStyle = act ? "#f5c469" : "#9c94a4";
          ctx.font = "700 13px 'Satoshi',sans-serif";
          ctx.fillText(st, wx + 38, sy + 23);
        });

        // Real Toggles from Main + Event
        const items = isSecond ? [
          { n: "Teleport To Fruit", s: "Tự bay tới Trái Ác Quỷ vừa spawn trên bản đồ", on: t >= 20.9 },
          { n: "Teleport To Fruit [ Hop Server ]", s: "Tự động đổi server khi đã nhặt hết trái", on: t >= 21.2 },
          { n: "Auto Store Fruit", s: "Tự cất Trái Ác Quỷ hiếm vào kho ngay lập tức", on: true },
          { n: "Boss & Mirage Island ESP", s: "Định vị Rip Indra, Darkbeard, Mirage & Gear", on: t >= 21.45 },
          { n: "Collect Chest [ Chalice / FoD ]", s: "Ưu tiên rương khi server có God's Chalice / FoD", on: true },
        ] : [
          { n: "Teleport Mirage", s: "Tự tìm đảo Mirage Island & canh Full Moon", on: t >= 16.5 },
          { n: "Auto Turn On V4", s: "Tự động kích hoạt thức tỉnh Tộc V4 khi đầy nộ", on: true },
          { n: "Auto Turn On Buso & Observation", s: "Tự bật Haki vũ trang & Haki quan sát", on: true },
          { n: "Hop Find Katakuri", s: "Tự động tìm & đánh Dough King / Cake Prince", on: t >= 15.8 },
          { n: "Use Portal Teleport", s: "Dịch chuyển tức thì qua đảo bằng Portal", on: true },
        ];

        items.forEach((it, i) => {
          const iy = wy + 76 + i * 78;
          rrect(ctx, wx + 228, iy, ww - 248, 66, 13);
          ctx.fillStyle = it.on ? "rgba(245,196,105,0.09)" : "rgba(255,255,255,0.03)";
          ctx.fill();
          ctx.strokeStyle = it.on ? "rgba(245,196,105,0.42)" : "rgba(255,255,255,0.07)";
          ctx.lineWidth = 1.2; ctx.stroke();
          ctx.fillStyle = "#fff"; ctx.font = "700 15.5px 'Satoshi',sans-serif";
          ctx.fillText(it.n, wx + 246, iy + 27);
          ctx.fillStyle = "#a399a6"; ctx.font = "500 12px 'Satoshi',sans-serif";
          ctx.fillText(it.s, wx + 246, iy + 48);
          drawSwitch(ctx, wx + ww - 84, iy + 22, it.on, isSecond ? "#38bdf8" : "#f5c469");
        });

        const cx = wx + ww - 62;
        const cy = isSecond ? lerp(wy + 110, wy + 345, easeInOutCubic(clamp((t - 20.5) / 1.1, 0, 1))) : wy + 108;
        const cp = (!isSecond && t >= 16.5 && t < 16.95) ? 1 - (t - 16.5) / 0.45 : (isSecond && t >= 21.45 ? 0.8 : 0);
        drawHandCursor(ctx, cx, cy, cp);
        ctx.restore();
      } else if (t < 20.40) {
        // Sub-segment B (17.13–20.40): Target-Tracking Lock-On HUD
        // Dashed radar lock-on lines converging to center
        ctx.save();
        ctx.strokeStyle = "rgba(255,255,255,0.16)";
        ctx.setLineDash([8, 8]);
        ctx.lineWidth = 1.5;
        ctx.beginPath();
        ctx.moveTo(140, 120); ctx.lineTo(W / 2, H / 2);
        ctx.moveTo(W - 140, 130); ctx.lineTo(W / 2, H / 2);
        ctx.moveTo(180, H - 110); ctx.lineTo(W / 2, H / 2);
        ctx.moveTo(W - 170, H - 120); ctx.lineTo(W / 2, H / 2);
        ctx.stroke();
        ctx.setLineDash([]);

        // Center radar crosshair pulse
        ctx.strokeStyle = "#f5c469"; ctx.lineWidth = 2;
        ctx.beginPath(); ctx.arc(W / 2, H / 2, 54 + punch * 22, 0, Math.PI * 2); ctx.stroke();
        ctx.beginPath(); ctx.moveTo(W / 2 - 22, H / 2); ctx.lineTo(W / 2 + 22, H / 2);
        ctx.moveTo(W / 2, H / 2 - 22); ctx.lineTo(W / 2, H / 2 + 22); ctx.stroke();

        const drift = Math.sin(t * 2.4) * 14;
        drawTrackBox(ctx, 180 + drift, 135, 310, 74, "x: 1003  y: 493", "MIRAGE ISLAND", "STATUS: SPAWNED · FULL MOON", "#38bdf8", punch);
        drawTrackBox(ctx, 760 - drift, 155, 310, 74, "x: 1327  y: 469", "BLUE GEAR", "HIGHEST PEAK · LOCKED", "#f5c469", punch);
        drawTrackBox(ctx, 220 - drift, 465, 320, 74, "x: 1139  y: 605", "TEMPLE OF TIME", "PULL LEVER READY · V4 TRIAL", "#ff8fa3", punch);
        drawTrackBox(ctx, 735 + drift, 445, 320, 74, "x: 1247  y: 623", "AUTO TURN ON V4", "AWAKENING GAUGE 100%", "#34d399", punch);
        ctx.restore();
      } else {
        // Sub-segment D (21.97–24.63): Live Fruit & Boss ESP Overlay
        // Subtle architectural checkerboard margin matching reference 00:23
        ctx.save();
        ctx.fillStyle = "rgba(255,255,255,0.035)";
        for (let gx = 0; gx < 190; gx += 26) {
          for (let gy = 0; gy < H; gy += 26) {
            if (((gx / 26) + (gy / 26)) % 2 === 0) {
              ctx.fillRect(gx, gy, 26, 26);
              ctx.fillRect(W - 190 + gx, gy, 26, 26);
            }
          }
        }
        const d = Math.cos(t * 3.1) * 12;
        drawTrackBox(ctx, 210 + d, 130, 340, 76, "x: 960  y: 549", "KITSUNE FRUIT", "DISTANCE: 240m · AUTO TWEEN", "#f5c469", punch);
        drawTrackBox(ctx, 730 - d, 160, 340, 76, "x: 1347  y: 489", "RIP INDRA TRUE FORM", "CASTLE ON THE SEA · 410m", "#e63946", punch);
        drawTrackBox(ctx, 250 - d, 430, 340, 76, "x: 1167  y: 613", "DARKBEARD BOSS", "FIST OF DARKNESS · 185m", "#a855f7", punch);
        drawTrackBox(ctx, 700 + d, 455, 340, 76, "x: 1235  y: 561", "AUTO STORE FRUIT", "INVENTORY SYNCED · SAFE", "#34d399", punch);
        ctx.restore();
      }
    }

    /* ==================== SCENE 4 (24.63 – 37.43s): ROLLING COUNTERS + KAITUN MODAL + 3D STACK ==================== */
    else if (sIdx === 4) {
      // 24.63 – 29.00: Giant rolling counter 10+ -> 85+ REAL TOGGLES over real YuseiHub Fluent/Main cards!
      if (t < 29.00) {
        const p = clamp((t - 24.63) / 3.8, 0, 1);
        const count = Math.floor(lerp(12, 85, easeOutExpo(p)));
        ctx.save();
        ctx.translate(W / 2, H / 2);
        ctx.transform(1, 0.03, -0.04, 0.96, 0, 0);
        const ww = 860, wh = 510, wx = -ww / 2, wy = -wh / 2;
        drawGlassWindow(ctx, wx, wy, ww, wh, 22, "#f5c469");
        drawRealLoaderChrome(ctx, wx, wy, ww, 0, "#e63946", "#f5c469");

        // Real 2-column feature cards
        const realCards = [
          ["Start Farm Lv.3000", "Bypass AcceptQuest · Smooth Farm"],
          ["Attack No Animation", "Auto Click · Bring Mob · Buddha"],
          ["God Human · Sanguine", "Auto Fighting Style & Mastery"],
          ["Auto Turn On Buso / V4", "Auto Dodge Skill Mobs · V3/V4"],
          ["Use Portal Teleport", "Travel Worlds · Island · NPC"],
          ["FPS Boost & OLED AFK", "Tắt 3D Render · Anti-AFK 24/7"],
        ];
        realCards.forEach((rc, i) => {
          const cx = wx + 24 + (i % 2) * 412;
          const cy = wy + 226 + Math.floor(i / 2) * 84;
          rrect(ctx, cx, cy, 396, 70, 12);
          ctx.fillStyle = "rgba(255,255,255,0.04)"; ctx.fill();
          ctx.strokeStyle = "rgba(255,255,255,0.08)"; ctx.lineWidth = 1; ctx.stroke();
          ctx.fillStyle = "#fff"; ctx.font = "700 16px 'Satoshi',sans-serif";
          ctx.fillText(rc[0], cx + 18, cy + 30);
          ctx.fillStyle = "#9d94a3"; ctx.font = "500 12px 'Satoshi',sans-serif";
          ctx.fillText(rc[1], cx + 18, cy + 50);
          drawSwitch(ctx, cx + 334, cy + 24, true, "#f5c469");
        });

        // Giant Bold Rolling Counter Slammed Across UI
        ctx.textAlign = "left";
        ctx.font = "800 84px 'Clash Display',sans-serif";
        ctx.fillStyle = "#f5c469";
        ctx.fillText(`${count}+`, wx + 32, wy + 196);
        ctx.font = "800 38px 'Clash Display',sans-serif";
        ctx.fillStyle = "#ffffff";
        ctx.fillText("REAL SCRIPT TOGGLES", wx + 230, wy + 174);
        ctx.font = "700 16px 'JetBrains Mono',monospace";
        ctx.fillStyle = "#b9b0c2";
        ctx.fillText("MAIN HUB  ·  MAIN + EVENT  ·  FLUENT NEW YEAR", wx + 232, wy + 200);
        ctx.restore();
      }
      // 29.00 – 31.80: 5 NEW YEAR THEMES + 5 LANGUAGES LIVE PALETTE MORPH!
      else if (t < 31.80) {
        const themes = [
          { n: "Tết Hoàng Kim",  a: "#e63946", g: "#f5c469" },
          { n: "Pháo Hoa Đêm",   a: "#38bdf8", g: "#f5c469" },
          { n: "Hoa Đào Xuân",   a: "#ff5d8f", g: "#ffd6a5" },
          { n: "Ngọc Bích Xuân", a: "#2ec4b6", g: "#f5c469" },
          { n: "Bạch Kim",       a: "#94a3b8", g: "#f3dfb0" },
        ];
        const idx = Math.floor((t - 29.0) / 0.54) % themes.length;
        const th = themes[idx];
        ctx.save();
        ctx.translate(W / 2, H / 2);
        ctx.transform(1, -0.025, 0.03, 0.97, 0, 0);
        const ww = 860, wh = 500, wx = -ww / 2, wy = -wh / 2;
        drawGlassWindow(ctx, wx, wy, ww, wh, 22, th.a);
        drawRealLoaderChrome(ctx, wx, wy, ww, 3, th.a, th.g);

        ctx.font = "800 82px 'Clash Display',sans-serif";
        ctx.fillStyle = th.a;
        ctx.fillText("5×5", wx + 32, wy + 196);
        ctx.font = "800 36px 'Clash Display',sans-serif";
        ctx.fillStyle = "#fff";
        ctx.fillText("THEMES & LANGUAGES", wx + 220, wy + 174);
        ctx.font = "700 15px 'JetBrains Mono',monospace";
        ctx.fillStyle = th.g;
        ctx.fillText(`ACTIVE: ${th.n.toUpperCase()}  ·  VI / EN / 中文 / ไทย / ES`, wx + 222, wy + 200);

        themes.forEach((tm, i) => {
          const cx = wx + 26 + i * 164;
          const cy = wy + 240;
          const act = i === idx;
          rrect(ctx, cx, cy, 152, 220, 16);
          ctx.fillStyle = act ? "rgba(255,255,255,0.09)" : "rgba(255,255,255,0.03)"; ctx.fill();
          ctx.strokeStyle = act ? tm.a : "rgba(255,255,255,0.08)";
          ctx.lineWidth = act ? 2.4 : 1; ctx.stroke();
          rrect(ctx, cx + 14, cy + 16, 124, 96, 10);
          const lg = ctx.createLinearGradient(cx + 14, cy + 16, cx + 138, cy + 112);
          lg.addColorStop(0, tm.a); lg.addColorStop(1, tm.g);
          ctx.fillStyle = lg; ctx.fill();
          ctx.fillStyle = "#fff"; ctx.font = "700 14px 'Satoshi',sans-serif";
          ctx.fillText(tm.n, cx + 14, cy + 146);
          ctx.fillStyle = act ? tm.g : "#8c8492"; ctx.font = "700 11px 'JetBrains Mono',monospace";
          ctx.fillText(act ? "● ACTIVE" : "PRESS " + (i + 1), cx + 14, cy + 172);
        });
        ctx.restore();
      }
      // 31.80 – 34.47: Pop-Out Floating KAITUN CONFIG MODAL
      else if (t < 34.47) {
        const pop = easeOutBack(clamp((t - 31.80) / 0.45, 0, 1));
        const sliderP = easeInOutCubic(clamp((t - 32.1) / 1.9, 0, 1));
        const tweenSpd = Math.round(lerp(150, 250, sliderP));
        ctx.save();
        ctx.translate(W / 2, H / 2);
        // Dimmed background Loader window
        ctx.save();
        ctx.globalAlpha = 0.35;
        ctx.transform(1, -0.02, 0.025, 0.96, -30, -18);
        drawGlassWindow(ctx, -410, -240, 820, 480, 22, "#f5c469");
        drawRealLoaderChrome(ctx, -410, -240, 820, 1, "#e63946", "#f5c469");
        ctx.restore();

        // Foreground Pop-Out Kaitun Config Card
        ctx.scale(0.85 + 0.15 * pop, 0.85 + 0.15 * pop);
        const mw = 650, mh = 390, mx = -mw / 2, my = -mh / 2 + 12;
        drawGlassWindow(ctx, mx, my, mw, mh, 22, "#ff8fa3");
        ctx.textAlign = "center";
        ctx.fillStyle = "#fff"; ctx.font = "700 34px 'Clash Display',sans-serif";
        ctx.fillText("Kaitun Config Editor", 0, my + 62);
        ctx.fillStyle = "#ff8fa3"; ctx.font = "700 12px 'JetBrains Mono',monospace";
        ctx.fillText("KAITUN V4  ·  DARKBEARD  ·  RACE V3 + PULL LEVER", 0, my + 88);

        // Real FocusRace pills
        ctx.textAlign = "left";
        const races = ["Mink", "Human", "Fishman", "Skypiea", "Cyborg", "Ghoul"];
        races.forEach((rc, i) => {
          const rx = mx + 36 + i * 97;
          rrect(ctx, rx, my + 114, 88, 30, 8);
          ctx.fillStyle = i === 0 ? "#f5c469" : "rgba(255,255,255,0.06)"; ctx.fill();
          ctx.textAlign = "center";
          ctx.fillStyle = i === 0 ? "#140806" : "#b8b0be";
          ctx.font = "700 12px 'Satoshi',sans-serif";
          ctx.fillText(rc, rx + 44, my + 133);
        });
        ctx.textAlign = "left";

        // Animated TweenSpeed slider (150 -> 250)
        ctx.fillStyle = "#d9d2dc"; ctx.font = "700 14px 'Satoshi',sans-serif";
        ctx.fillText("V3TweenSpeed", mx + 38, my + 186);
        ctx.textAlign = "right"; ctx.fillStyle = "#f5c469"; ctx.font = "800 15px 'JetBrains Mono',monospace";
        ctx.fillText(String(tweenSpd), mx + mw - 38, my + 186);
        ctx.textAlign = "left";
        rrect(ctx, mx + 38, my + 200, mw - 76, 8, 4);
        ctx.fillStyle = "rgba(255,255,255,0.12)"; ctx.fill();
        const fillW = (mw - 76) * lerp(0.35, 0.88, sliderP);
        rrect(ctx, mx + 38, my + 200, fillW, 8, 4);
        ctx.fillStyle = "#f5c469"; ctx.fill();
        ctx.beginPath(); ctx.arc(mx + 38 + fillW, my + 204, 9, 0, Math.PI * 2); ctx.fillStyle = "#fff"; ctx.fill();

        // Real Config toggles row
        const cfgRows = [
          ["V4AutoJoin", "true", true],
          ["DbTargetFragments", "5  (MaxChests: 50)", true],
          ["V3FragmentBuffer", "10,500 Fragments", true],
        ];
        cfgRows.forEach((cr, i) => {
          const cy = my + 232 + i * 46;
          rrect(ctx, mx + 38, cy, mw - 76, 38, 10);
          ctx.fillStyle = "rgba(255,255,255,0.04)"; ctx.fill();
          ctx.fillStyle = "#fff"; ctx.font = "700 13.5px 'Satoshi',sans-serif";
          ctx.fillText(cr[0], mx + 52, cy + 24);
          ctx.fillStyle = "#34d399"; ctx.font = "700 12.5px 'JetBrains Mono',monospace";
          ctx.fillText(cr[1], mx + 260, cy + 24);
          drawSwitch(ctx, mx + mw - 92, cy + 8, cr[2], "#34d399");
        });
        ctx.restore();
      }
      // 34.47 – 37.43: 9+ READY MODES + 3D Floating OLED/60FPS Bezier Curve Card
      else {
        const up = easeOutExpo(clamp((t - 34.47) / 0.65, 0, 1));
        ctx.save();
        ctx.translate(W / 2, H / 2);

        // Top header bar
        ctx.textAlign = "center";
        ctx.font = "800 56px 'Clash Display',sans-serif";
        ctx.fillStyle = "#f5c469";
        ctx.fillText("9 READY MODES", 0, -214);
        ctx.font = "700 14px 'JetBrains Mono',monospace";
        ctx.fillStyle = "#b7b0be";
        ctx.fillText("ZERO KEY  ·  0% RENDERSTEPPED  ·  60 FPS TWEEN ENGINE", 0, -184);

        // Left floating card: Bezier 60fps Smooth Curve (matching MN FLOW curve card at 00:35!)
        ctx.save();
        ctx.translate(-235, 38 + (1 - up) * 90);
        drawGlassWindow(ctx, -195, -175, 390, 350, 20, "#38bdf8");
        ctx.textAlign = "left";
        ctx.fillStyle = "#fff"; ctx.font = "700 18px 'Clash Display',sans-serif";
        ctx.fillText("SMOOTH TWEEN ENGINE", -168, -134);
        ctx.fillStyle = "#38bdf8"; ctx.font = "700 11px 'JetBrains Mono',monospace";
        ctx.fillText("0% RENDERSTEPPED · 60 FPS", -168, -114);
        // Curve box
        rrect(ctx, -168, -94, 336, 185, 14);
        ctx.fillStyle = "rgba(0,0,0,0.42)"; ctx.fill();
        ctx.strokeStyle = "rgba(255,255,255,0.1)"; ctx.stroke();
        ctx.strokeStyle = "#ffffff"; ctx.lineWidth = 3.2;
        ctx.beginPath();
        ctx.moveTo(-142, 68);
        ctx.bezierCurveTo(-40, 68, -15, -72, 142, -72);
        ctx.stroke();
        // Control handles
        ctx.strokeStyle = "rgba(245,196,105,0.7)"; ctx.lineWidth = 1.6;
        ctx.beginPath(); ctx.moveTo(-142, 68); ctx.lineTo(-40, 68); ctx.moveTo(142, -72); ctx.lineTo(-15, -72); ctx.stroke();
        ctx.fillStyle = "#f5c469";
        ctx.beginPath(); ctx.arc(-40, 68, 6, 0, Math.PI * 2); ctx.arc(-15, -72, 6, 0, Math.PI * 2); ctx.fill();
        // Apply button
        rrect(ctx, -168, 108, 336, 44, 11);
        ctx.fillStyle = "rgba(255,255,255,0.08)"; ctx.fill();
        ctx.textAlign = "center"; ctx.fillStyle = "#fff"; ctx.font = "700 14px 'Satoshi',sans-serif";
        ctx.fillText("Ultra Smooth Active", 0, 135);
        ctx.restore();

        // Right stacked mini-windows (Kaitun V4 / Darkbeard / OLED AFK)
        const minis = [
          { t: "KAITUN V4 TEAM", s: "Auto Join · Up Gear · Change Race", c: "#ff8fa3", y: -88 },
          { t: "KAITUN DARKBEARD", s: "Auto Chests · FoD · Dark Frags", c: "#f5c469", y: 38 },
          { t: "OLED AFK NIGHT MODE", s: "Disable 3D Render · Low CPU", c: "#34d399", y: 164 },
        ];
        minis.forEach((mn, i) => {
          const slide = easeOutExpo(clamp((t - 34.6 - i * 0.22) / 0.55, 0, 1));
          ctx.save();
          ctx.translate(230, mn.y + (1 - slide) * 85);
          drawGlassWindow(ctx, -205, -52, 410, 104, 16, mn.c);
          ctx.textAlign = "left";
          ctx.fillStyle = mn.c; ctx.font = "800 11px 'JetBrains Mono',monospace";
          ctx.fillText("MODULE READY", -180, -22);
          ctx.fillStyle = "#fff"; ctx.font = "700 20px 'Clash Display',sans-serif";
          ctx.fillText(mn.t, -180, 6);
          ctx.fillStyle = "#a89ea9"; ctx.font = "500 13px 'Satoshi',sans-serif";
          ctx.fillText(mn.s, -180, 30);
          drawSwitch(ctx, 138, -8, true, mn.c);
          ctx.restore();
        });
        ctx.restore();
      }
    }

    /* ==================== SCENE 5 (37.43 – 51.53s): WEB HOP + 2×2 KAITUN GRID + 3D FLIP TO PRESETS ==================== */
    else if (sIdx === 5) {
      // 37.43 – 42.60: WEB HOP LIVE SERVER LIST
      if (t < 42.60) {
        const subIn = easeOutExpo(clamp((t - 37.43) / 0.55, 0, 1));
        ctx.save();
        ctx.translate(W / 2, H / 2 + (1 - subIn) * 60);
        ctx.transform(1, -0.028, 0.032, 0.96, 0, 0);
        const ww = 860, wh = 510, wx = -ww / 2, wy = -wh / 2;
        drawGlassWindow(ctx, wx, wy, ww, wh, 22, "#38bdf8");

        ctx.textAlign = "left";
        ctx.fillStyle = "#fff"; ctx.font = "700 18px 'Clash Display',sans-serif";
        ctx.fillText("YuseiHub  ·  Web Hop Live", wx + 28, wy + 38);
        ctx.fillStyle = "#34d399"; ctx.font = "700 12px 'JetBrains Mono',monospace";
        ctx.fillText("● LIVE RELAY  ·  SEA 1 / 2 / 3  ·  OPEN SLOTS", wx + 290, wy + 38);

        // Real Web Hop servers
        const servers = [
          { ev: "Rip Indra True Form", sea: "Sea 3", pl: "7 / 12", age: "14s", col: "#e63946" },
          { ev: "Mirage Island · Full Moon", sea: "Sea 3", pl: "4 / 12", age: "22s", col: "#38bdf8" },
          { ev: "Dough King · Cake Land", sea: "Sea 3", pl: "8 / 12", age: "31s", col: "#f5c469" },
          { ev: "Darkbeard · Dark Arena", sea: "Sea 2", pl: "5 / 12", age: "19s", col: "#a855f7" },
          { ev: "Legendary Sword Dealer", sea: "Sea 2", pl: "3 / 12", age: "44s", col: "#34d399" },
        ];
        servers.forEach((sv, i) => {
          const sy = wy + 132 + i * 68;
          rrect(ctx, wx + 24, sy, ww - 48, 56, 12);
          ctx.fillStyle = i === 0 ? "rgba(56,189,248,0.10)" : "rgba(255,255,255,0.035)"; ctx.fill();
          ctx.strokeStyle = "rgba(255,255,255,0.08)"; ctx.lineWidth = 1; ctx.stroke();

          ctx.fillStyle = "#fff"; ctx.font = "700 15.5px 'Satoshi',sans-serif";
          ctx.fillText(sv.ev, wx + 42, sy + 26);
          ctx.fillStyle = "#9d94a3"; ctx.font = "600 12px 'JetBrains Mono',monospace";
          ctx.fillText(`${sv.sea}  ·  ${sv.pl}  ·  ${sv.age}`, wx + 42, sy + 45);

          // Live activity signal waveform (mirroring ref 00:40 audio waveforms!)
          for (let b = 0; b < 22; b++) {
            const bh = 5 + Math.abs(Math.sin(t * 6 + i * 1.7 + b * 0.6)) * (16 + punch * 10);
            ctx.fillStyle = b < 14 ? sv.col : "rgba(255,255,255,0.18)";
            ctx.fillRect(wx + 410 + b * 10, sy + 28 - bh / 2, 4, bh);
          }

          rrect(ctx, wx + ww - 146, sy + 12, 108, 32, 9);
          ctx.fillStyle = sv.col; ctx.fill();
          ctx.textAlign = "center"; ctx.fillStyle = "#120708"; ctx.font = "800 12px 'Satoshi',sans-serif";
          ctx.fillText("Vào Roblox", wx + ww - 92, sy + 32);
          ctx.textAlign = "left";
        });

        // Bold overlaid title matching ref 00:40 "USE EXISTING SOUND LIBRARY"
        ctx.textAlign = "center";
        ctx.font = "800 44px 'Clash Display',sans-serif";
        ctx.fillStyle = "#ffffff";
        ctx.fillText("WEB HOP LIVE", 0, wy + 96);
        ctx.font = "700 16px 'JetBrains Mono',monospace";
        ctx.fillStyle = "#38bdf8";
        ctx.fillText("1-CLICK JOIN ROBLOX  ·  COPY JOB ID", 0, wy + 120);
        ctx.restore();
      }
      // 42.60 – 51.53: 2×2 KAITUN GRID -> CRISP 3D Y-AXIS FLIP AT 46.2s -> SAVED PRESETS
      else {
        const flipProg = clamp((t - 45.85) / 0.72, 0, 1);
        const angle = easeInOutCubic(flipProg) * Math.PI;
        const cosA = Math.cos(angle);
        const showingBack = angle > Math.PI / 2;
        const scaleX = Math.max(0.04, Math.abs(cosA));

        ctx.save();
        ctx.translate(W / 2, H / 2);
        // RGB glitch zoom right before outro (50.4 – 51.53)
        const glitchOut = t > 50.4 ? clamp((t - 50.4) / 1.13, 0, 1) : 0;
        ctx.scale(scaleX * (1 + glitchOut * 0.28), 1 + glitchOut * 0.28);

        const ww = 840, wh = 500, wx = -ww / 2, wy = -wh / 2;
        drawGlassWindow(ctx, wx, wy, ww, wh, 22, showingBack ? "#f5c469" : "#ff8fa3");

        if (!showingBack) {
          // FRONT FACE (42.60 – 46.20): 2×2 KAITUN AUTOMATION GRID (matching Footage Library at 00:44!)
          ctx.textAlign = "center";
          ctx.font = "800 42px 'Clash Display',sans-serif";
          ctx.fillStyle = "#ffffff";
          ctx.fillText("KAITUN AUTOMATION", 0, wy + 64);
          ctx.font = "700 13px 'JetBrains Mono',monospace";
          ctx.fillStyle = "#ff8fa3";
          ctx.fillText("REAL MODULES  ·  AUTO PROGRESSION  ·  ZERO KEY", 0, wy + 90);

          const grid = [
            { t: "Kaitun V4", s: "Team Up Gear · Auto Trial · Change Race", b: "V4", c1: "#ff5d8f", c2: "#f5c469" },
            { t: "Kaitun Darkbeard", s: "Collect Chests · FoD · Dark Fragments", b: "DB", c1: "#f5c469", c2: "#e63946" },
            { t: "Race V3 + Pull Lever", s: "Mirage Full Moon · Blue Gear · Frags", b: "V3", c1: "#38bdf8", c2: "#818cf8" },
            { t: "Kaitun Leviathan", s: "Heart Shoot · Pull Heart · Draco V4", b: "LEVI", c1: "#34d399", c2: "#38bdf8" },
          ];
          grid.forEach((g, i) => {
            const gx = wx + 28 + (i % 2) * 398;
            const gy = wy + 114 + Math.floor(i / 2) * 184;
            rrect(ctx, gx, gy, 382, 166, 16);
            const gr = ctx.createLinearGradient(gx, gy, gx + 382, gy + 166);
            gr.addColorStop(0, "rgba(255,255,255,0.06)"); gr.addColorStop(1, "rgba(255,255,255,0.02)");
            ctx.fillStyle = gr; ctx.fill();
            ctx.strokeStyle = "rgba(255,255,255,0.1)"; ctx.lineWidth = 1.2; ctx.stroke();

            // Accent mini banner strip
            rrect(ctx, gx + 16, gy + 16, 350, 74, 11);
            const bg = ctx.createLinearGradient(gx + 16, gy + 16, gx + 366, gy + 90);
            bg.addColorStop(0, g.c1); bg.addColorStop(1, g.c2);
            ctx.fillStyle = bg; ctx.globalAlpha = 0.22; ctx.fill(); ctx.globalAlpha = 1;
            rrect(ctx, gx + 28, gy + 32, 58, 38, 9);
            ctx.fillStyle = g.c1; ctx.fill();
            ctx.textAlign = "center"; ctx.fillStyle = "#140806"; ctx.font = "800 16px 'JetBrains Mono',monospace";
            ctx.fillText(g.b, gx + 57, gy + 57);

            ctx.textAlign = "left";
            ctx.fillStyle = "#fff"; ctx.font = "700 22px 'Clash Display',sans-serif";
            ctx.fillText(g.t, gx + 102, gy + 59);
            ctx.fillStyle = "#b7aebc"; ctx.font = "500 13.5px 'Satoshi',sans-serif";
            ctx.fillText(g.s, gx + 20, gy + 124);
            ctx.fillStyle = g.c1; ctx.font = "700 11.5px 'JetBrains Mono',monospace";
            ctx.fillText("● READY IN LOADER", gx + 20, gy + 148);
          });
        } else {
          // BACK FACE (46.20 – 51.53): SAVED CONFIG PROFILES (matching Preset Library at 00:48!)
          ctx.textAlign = "center";
          ctx.font = "800 42px 'Clash Display',sans-serif";
          ctx.fillStyle = "#ffffff";
          ctx.fillText("SAVED PROFILES", 0, wy + 64);
          ctx.font = "700 13px 'JetBrains Mono',monospace";
          ctx.fillStyle = "#f5c469";
          ctx.fillText("AUTO SAVE SETTINGS_NEWYEAR.JSON  ·  INSTANT SWITCH", 0, wy + 90);

          const presets = [
            ["Profile #1 · Main Farm Lv.3000", "Godhuman · Fast Attack · Bring Mob"],
            ["Profile #2 · Kaitun V4 Team", "V4AutoJoin · FocusRace: Mink"],
            ["Profile #3 · Kaitun Darkbeard", "Target 5 Frags · Max 50 Chests"],
            ["Profile #4 · Race V3 + Pull Lever", "TweenSpeed 200 · 10,500 Frag Buffer"],
            ["Profile #5 · Auto Farm Fruit", "Hop Server · Auto Store Rare Fruits"],
            ["Profile #6 · OLED AFK Night", "3D Render OFF · Anti-AFK 24/7"],
          ];
          presets.forEach((pr, i) => {
            const py = wy + 112 + i * 60;
            rrect(ctx, wx + 28, py, ww - 56, 48, 11);
            ctx.fillStyle = i === 0 ? "rgba(245,196,105,0.12)" : "rgba(255,255,255,0.035)"; ctx.fill();
            ctx.strokeStyle = "rgba(255,255,255,0.07)"; ctx.lineWidth = 1; ctx.stroke();
            ctx.textAlign = "left";
            ctx.fillStyle = "#fff"; ctx.font = "700 15px 'Satoshi',sans-serif";
            ctx.fillText(pr[0], wx + 46, py + 29);
            ctx.fillStyle = "#9c93a2"; ctx.font = "600 12px 'JetBrains Mono',monospace";
            ctx.fillText(pr[1], wx + 370, py + 29);
            ctx.fillStyle = "#f5c469"; ctx.font = "700 16px sans-serif";
            ctx.fillText("▶", wx + ww - 58, py + 30);
          });
        }
        ctx.restore();

        // Chromatic RGB split right at 50.4 – 51.53
        if (t > 50.4) {
          const gInt = (t - 50.4) / 1.13;
          ctx.save();
          ctx.globalCompositeOperation = "screen";
          ctx.fillStyle = `rgba(255,40,90,${gInt * 0.25})`;
          ctx.fillRect(0, 0, W, H);
          ctx.restore();
        }
      }
    }

    /* ==================== SCENE 6 (51.53 – 56.163s): GIANT SLIDING WORDMARK OUTRO ==================== */
    else {
      const ot = t - 51.53;
      const slide = ot * 260;
      ctx.save();
      ctx.font = "700 210px 'Clash Display',sans-serif";
      ctx.textAlign = "left";
      // Top giant sliding YUSEIHUB
      ctx.fillStyle = "rgba(255,255,255,0.12)";
      ctx.fillText("YUSEIHUB  YUSEIHUB", -180 - slide, 190);
      // Bottom giant sliding opposite direction
      ctx.fillStyle = "rgba(245,196,105,0.18)";
      ctx.fillText("YUSEIHUB  YUSEIHUB", -540 + slide, H - 56);

      // Center Crisp Glowing CTA
      const scOut = easeOutExpo(clamp(ot / 0.65, 0, 1));
      ctx.translate(W / 2, H / 2);
      ctx.scale(0.9 + 0.1 * scOut, 0.9 + 0.1 * scOut);
      ctx.textAlign = "center";
      ctx.shadowColor = "rgba(255,255,255,0.45)";
      ctx.shadowBlur = 24;
      ctx.fillStyle = "#ffffff";
      ctx.font = "700 52px 'Clash Display',sans-serif";
      ctx.fillText("YUSEIHUB · NEW YEAR", 0, -4);
      ctx.shadowBlur = 0;
      ctx.fillStyle = "#f5c469";
      ctx.font = "700 24px 'JetBrains Mono',monospace";
      ctx.fillText("BLOX FRUITS  ·  BY ! YUSEI (@.YUSEII)", 0, 42);
      ctx.restore();
    }

    ctx.restore();

    // Prism Cut Flash Overlay
    if (flashAlpha > 0.02) {
      const fg = ctx.createRadialGradient(W / 2, H / 2, 20, W / 2, H / 2, W * 0.72);
      fg.addColorStop(0, `rgba(255,252,240,${flashAlpha * 0.88})`);
      fg.addColorStop(0.5, `rgba(140,190,255,${flashAlpha * 0.45})`);
      fg.addColorStop(1, `rgba(245,196,105,${flashAlpha * 0.18})`);
      ctx.fillStyle = fg;
      ctx.fillRect(0, 0, W, H);
    }

    // Minimal 3px bottom progress hairline
    const pct = clamp(t / DURATION, 0, 1);
    ctx.fillStyle = "rgba(255,255,255,0.1)";
    ctx.fillRect(0, H - 3, W, 3);
    ctx.fillStyle = "#f5c469";
    ctx.fillRect(0, H - 3, W * pct, 3);

    chapBtns.forEach((b, i) => b.classList.toggle("active", i === sIdx));
    if (rangeEl) rangeEl.value = t.toFixed(2);
    if (timeEl) {
      const s = Math.floor(t);
      timeEl.textContent = `0:${String(s).padStart(2, "0")} / 0:56`;
    }
  }

  function getExportAudioTracks() {
    if (!audioEl) return [];
    // Prefer non-invasive captureStream() so normal playback is NEVER silenced by CORS AudioContext tainting
    try {
      const s = audioEl.captureStream ? audioEl.captureStream() : (audioEl.mozCaptureStream ? audioEl.mozCaptureStream() : null);
      if (s && s.getAudioTracks().length) return s.getAudioTracks();
    } catch (_) {}
    // Fallback to MediaElementAudioSourceNode ONLY on http/https or data: URI (never file://)
    if (location.protocol !== "file:" || (audioEl.src && audioEl.src.startsWith("data:"))) {
      try {
        if (!mediaSrc) {
          const AC = window.AudioContext || window.webkitAudioContext;
          if (AC) {
            audioCtx = (window.YuseiAudio && window.YuseiAudio.getContext) ? window.YuseiAudio.getContext() : new AC();
            mediaSrc = audioCtx.createMediaElementSource(audioEl);
            mediaSrc.connect(audioCtx.destination);
            recDest = audioCtx.createMediaStreamDestination();
            mediaSrc.connect(recDest);
          }
        }
        return recDest ? recDest.stream.getAudioTracks() : [];
      } catch (_) {}
    }
    return [];
  }

  function loop(ts) {
    if (!lastTs) lastTs = ts;
    const dt = Math.min(0.05, (ts - lastTs) / 1000);
    lastTs = ts;
    if (playing) {
      if (audioEl && !audioEl.paused && !isNaN(audioEl.currentTime)) {
        time = audioEl.currentTime;
      } else {
        time += dt;
      }
      if (time >= DURATION) {
        time = 0;
        if (audioEl) { audioEl.currentTime = 0; }
      }
    }
    drawFrame(time);
    requestAnimationFrame(loop);
  }

  function setPlaying(p) {
    playing = Boolean(p);
    if (overlayEl) overlayEl.classList.toggle("hidden", playing);
    if (playBtn) playBtn.textContent = playing ? "Tạm Dừng" : "Phát Showcase";

    if (playing) {
      if (window.YuseiAudio) window.YuseiAudio.stopBgm();
      const bgmBtn = document.getElementById("btnBgm");
      const bgmLbl = document.getElementById("bgmLbl");
      if (bgmBtn) bgmBtn.classList.remove("playing", "active");
      if (bgmLbl) bgmLbl.textContent = "Nhạc nền";
      if (audioEl) {
        if (window.__YUSEI_AUDIO_URI__ && audioEl.src !== window.__YUSEI_AUDIO_URI__) {
          audioEl.src = window.__YUSEI_AUDIO_URI__;
        }
        if (Math.abs((audioEl.currentTime || 0) - time) > 0.15) {
          try { audioEl.currentTime = time; } catch (_) {}
        }
        const pr = audioEl.play();
        if (pr && typeof pr.catch === "function") {
          pr.catch(() => {
            window.showSiteToast && window.showSiteToast("Bấm nút Phát Showcase để trình duyệt cho phép phát nhạc.");
          });
        }
      }
    } else {
      if (audioEl) audioEl.pause();
    }
  }

  function exportWebm(btn) {
    if (!canvas || typeof MediaRecorder === "undefined") {
      window.showSiteToast && window.showSiteToast("Trình duyệt không hỗ trợ xuất video.");
      return;
    }
    if (recorder && recorder.state === "recording") { recorder.stop(); return; }
    time = 0;
    if (audioEl) { try { audioEl.currentTime = 0; } catch (_) {} }
    setPlaying(true);
    chunks = [];
    const vStream = canvas.captureStream(60);
    const aTracks = getExportAudioTracks();
    const mime = MediaRecorder.isTypeSupported("video/webm;codecs=vp9,opus") ? "video/webm;codecs=vp9,opus" : "video/webm";
    recorder = new MediaRecorder(new MediaStream([...vStream.getVideoTracks(), ...aTracks]), { mimeType: mime, videoBitsPerSecond: 10000000 });
    recorder.ondataavailable = (e) => { if (e.data && e.data.size) chunks.push(e.data); };
    recorder.onstop = () => {
      setPlaying(false);
      const url = URL.createObjectURL(new Blob(chunks, { type: "video/webm" }));
      const a = document.createElement("a");
      a.href = url; a.download = "YuseiHub_Showcase.webm"; a.click();
      setTimeout(() => URL.revokeObjectURL(url), 4000);
      if (btn) btn.textContent = "Tải Video (.webm)";
      window.showSiteToast && window.showSiteToast("Đã xuất xong YuseiHub_Showcase.webm");
    };
    recorder.start();
    if (btn) btn.textContent = "Đang xuất 56s...";
    setTimeout(() => { if (recorder && recorder.state === "recording") recorder.stop(); }, DURATION * 1000 + 250);
  }

  function init() {
    canvas = document.getElementById("trailerCanvas");
    if (!canvas) return;
    ctx = canvas.getContext("2d");
    audioEl = document.getElementById("showcaseAudio");
    if (audioEl && window.__YUSEI_AUDIO_URI__) {
      audioEl.src = window.__YUSEI_AUDIO_URI__;
    }
    rangeEl = document.getElementById("trailerRange");
    timeEl = document.getElementById("trailerTime");
    playBtn = document.getElementById("btnTrailerPlay");
    overlayEl = document.getElementById("trailerOverlay");
    const chapWrap = document.getElementById("trailerChapters");
    const muteBtn = document.getElementById("btnTrailerMute");
    const volRng = document.getElementById("trailerVol");

    if (audioEl) {
      audioEl.volume = 1;
      audioEl.muted = false;
      audioEl.addEventListener("ended", () => {
        if (recorder && recorder.state === "recording") recorder.stop();
        else { time = 0; audioEl.currentTime = 0; audioEl.play().catch(() => {}); }
      });
    }
    const syncVolUi = () => {
      if (!audioEl || !muteBtn) return;
      const pct = audioEl.muted ? 0 : Math.round(audioEl.volume * 100);
      muteBtn.textContent = pct === 0 ? "Tắt tiếng" : `Âm: ${pct}%`;
      muteBtn.classList.toggle("active", pct > 0);
      if (volRng) volRng.value = audioEl.muted ? "0" : String(audioEl.volume);
    };
    if (muteBtn && audioEl) {
      muteBtn.onclick = () => {
        audioEl.muted = !audioEl.muted;
        if (!audioEl.muted && audioEl.volume === 0) audioEl.volume = 1;
        syncVolUi();
      };
    }
    if (volRng && audioEl) {
      volRng.oninput = () => {
        audioEl.volume = parseFloat(volRng.value);
        audioEl.muted = audioEl.volume === 0;
        syncVolUi();
      };
    }

    if (chapWrap) {
      chapWrap.innerHTML = "";
      chapBtns = SCENES.map((s) => {
        const b = document.createElement("button");
        b.className = "pill-btn";
        b.textContent = s.label;
        b.onclick = () => {
          time = s.t + 0.02;
          if (audioEl) { try { audioEl.currentTime = time; } catch (_) {} }
          setPlaying(true);
          drawFrame(time);
        };
        chapWrap.appendChild(b);
        return b;
      });
    }
    if (overlayEl) overlayEl.onclick = () => setPlaying(true);
    if (playBtn) playBtn.onclick = () => setPlaying(!playing);
    if (rangeEl) {
      rangeEl.max = DURATION.toFixed(2);
      rangeEl.oninput = (e) => {
        time = parseFloat(e.target.value) || 0;
        if (audioEl) { try { audioEl.currentTime = time; } catch (_) {} }
        drawFrame(time);
      };
    }
    const expBtn = document.getElementById("btnTrailerExport");
    if (expBtn) expBtn.onclick = () => exportWebm(expBtn);
    const fsBtn = document.getElementById("btnTrailerFs");
    if (fsBtn) fsBtn.onclick = () => { const box = document.getElementById("phonkStageBox"); box && box.requestFullscreen && box.requestFullscreen().catch(() => {}); };

    drawFrame(0);
    requestAnimationFrame(loop);
  }

  return {
    DURATION,
    init,
    setPlaying,
    renderAt: (t) => { playing = false; time = t; drawFrame(t); },
  };
})();
