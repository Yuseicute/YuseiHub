/* ==========================================================================
   YuseiHub Audio Engine:
   1) Tactile UI Click / Toggle / Launch / Cat Happy & Cry SFX
   2) BGM: Track #1 plays the REAL MP3 track (assets/showcase_music.mp3)
      directly via native <audio id="bgmAudio">, plus 3 optional Lo-Fi tracks
   ========================================================================== */
window.YuseiAudio = (function () {
  let ctx = null;
  let master = null;
  let bgmBus = null;

  let sfxOn = true;
  let bgmPlaying = false;
  let bgmTimer = null;
  let bgmStep = 0;
  let trackIdx = 0;

  const TRACKS = [
    { name: "Nhạc Gốc TikTok", isRealMp3: true },
    { name: "Xuân Hoàng Kim Lo-Fi", bpm: 88, scale: [261.63, 293.66, 329.63, 392.0, 440.0, 523.25, 587.33, 659.25], mel: [0, 2, 4, 5, 4, 2, 3, 1, 0, 4, 5, 7, 5, 4, 2, 4], bass: [130.81, 130.81, 146.83, 146.83, 164.81, 164.81, 196.0, 146.83] },
    { name: "Pháo Hoa Giao Thừa", bpm: 102, scale: [293.66, 329.63, 392.0, 440.0, 493.88, 587.33, 659.25, 783.99], mel: [0, 3, 5, 7, 5, 3, 4, 2, 5, 6, 7, 5, 3, 2, 1, 0], bass: [146.83, 196.0, 164.81, 146.83, 220.0, 196.0, 164.81, 146.83] },
    { name: "Hoa Đào Chill", bpm: 78, scale: [220.0, 261.63, 293.66, 329.63, 392.0, 440.0, 523.25, 587.33], mel: [0, 2, 3, 5, 4, 3, 1, 0, 5, 6, 7, 5, 3, 2, 1, 0], bass: [110.0, 110.0, 130.81, 146.83, 164.81, 146.81, 130.81, 110.0] },
  ];

  function getBgmEl() {
    const el = document.getElementById("bgmAudio");
    if (el && window.__YUSEI_AUDIO_URI__ && el.src !== window.__YUSEI_AUDIO_URI__) {
      el.src = window.__YUSEI_AUDIO_URI__;
    }
    return el;
  }

  function ensure() {
    if (!ctx) {
      const AC = window.AudioContext || window.webkitAudioContext;
      if (!AC) return null;
      ctx = new AC();
      master = ctx.createGain();
      master.gain.value = 0.85;
      master.connect(ctx.destination);

      bgmBus = ctx.createGain();
      bgmBus.gain.value = 0.16;
      bgmBus.connect(master);
    }
    if (ctx.state === "suspended") ctx.resume().catch(() => {});
    return ctx;
  }

  function tone(freq, dur, type, peak, delay = 0, bus = null) {
    const c = ensure();
    if (!c) return;
    const now = c.currentTime + delay;
    const osc = c.createOscillator();
    const g = c.createGain();
    osc.type = type || "sine";
    osc.frequency.setValueAtTime(freq, now);
    g.gain.setValueAtTime(0.0001, now);
    g.gain.exponentialRampToValueAtTime(peak, now + 0.01);
    g.gain.exponentialRampToValueAtTime(0.0001, now + dur);
    osc.connect(g);
    g.connect(bus || master);
    osc.start(now);
    osc.stop(now + dur + 0.03);
  }

  function tickBgm() {
    if (!bgmPlaying) return;
    const t = TRACKS[trackIdx];
    if (!t || t.isRealMp3) return;
    const note = t.scale[t.mel[bgmStep % t.mel.length]];
    tone(note, 0.62, "triangle", 0.24, 0, bgmBus);
    if (bgmStep % 2 === 0) {
      const b = t.bass[Math.floor(bgmStep / 2) % t.bass.length];
      tone(b, 1.3, "sine", 0.26, 0, bgmBus);
    }
    bgmStep++;
  }

  function startBgm() {
    if (bgmPlaying) return;
    if (window.YuseiTrailer) window.YuseiTrailer.setPlaying(false);
    bgmPlaying = true;
    const t = TRACKS[trackIdx];
    if (t.isRealMp3) {
      const el = getBgmEl();
      if (el) {
        el.volume = 0.65;
        el.muted = false;
        el.play().catch(() => {});
      }
      return;
    }
    ensure();
    tickBgm();
    bgmTimer = setInterval(tickBgm, (60 / t.bpm / 2) * 1000);
  }

  function stopBgm() {
    bgmPlaying = false;
    if (bgmTimer) { clearInterval(bgmTimer); bgmTimer = null; }
    const el = document.getElementById("bgmAudio");
    if (el) el.pause();
  }

  function toggleBgm() { if (bgmPlaying) stopBgm(); else startBgm(); return bgmPlaying; }
  function nextTrack() {
    const was = bgmPlaying;
    stopBgm();
    trackIdx = (trackIdx + 1) % TRACKS.length;
    if (was) startBgm();
    return TRACKS[trackIdx];
  }

  function playClick(p = 1) { if (!sfxOn) return; tone(680 * p, 0.055, "triangle", 0.12); tone(1220 * p, 0.035, "sine", 0.05, 0.008); }
  function playToggle(on) {
    if (!sfxOn) return;
    tone(on ? 540 : 600, 0.06, "sine", 0.11, 0);
    tone(on ? 820 : 410, 0.08, "triangle", 0.11, 0.04);
  }
  function playLaunch() { if (!sfxOn) return; [523.25, 659.25, 783.99, 1046.5].forEach((f, i) => tone(f, 0.2, "triangle", 0.12, i * 0.055)); }
  function playCatHappy() { if (!sfxOn) return; tone(760, 0.07, "sine", 0.12, 0); tone(1040, 0.1, "sine", 0.12, 0.05); tone(1360, 0.14, "triangle", 0.09, 0.11); }
  function playCatCry() {
    if (!sfxOn) return;
    const c = ensure(); if (!c) return;
    const now = c.currentTime;
    [0, 0.18].forEach((dl, i) => {
      const o = c.createOscillator(), g = c.createGain();
      o.type = "sine"; o.frequency.setValueAtTime(i ? 650 : 770, now + dl);
      o.frequency.exponentialRampToValueAtTime(i ? 400 : 480, now + dl + 0.17);
      g.gain.setValueAtTime(0.0001, now + dl); g.gain.exponentialRampToValueAtTime(0.1, now + dl + 0.02); g.gain.exponentialRampToValueAtTime(0.0001, now + dl + 0.18);
      o.connect(g); g.connect(master); o.start(now + dl); o.stop(now + dl + 0.2);
    });
  }
  function playAlert() { if (!sfxOn) return; [880, 1174, 1318, 1760].forEach((f, i) => tone(f, 0.28, "sine", 0.1, i * 0.07)); }

  return {
    getContext: ensure,
    playClick, playToggle, playLaunch, playCatHappy, playCatCry, playAlert,
    startBgm, stopBgm, toggleBgm, nextTrack,
    isBgmPlaying: () => bgmPlaying,
    isSfxOn: () => sfxOn,
    setSfx: (v) => { sfxOn = Boolean(v); return sfxOn; },
    currentTrack: () => TRACKS[trackIdx],
  };
})();
