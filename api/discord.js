// Vercel Serverless Function: /api/discord
// Fetches live Discord profile + avatar decoration + Lanyard RPC status for Yusei (898004558922530827)
const USER_ID = "898004558922530827";

const FALLBACK_PROFILE = {
  id: USER_ID,
  username: ".yuseii",
  global_name: "! Yusei",
  avatarURL: "https://cdn.discordapp.com/avatars/898004558922530827/41c6f1aa861c650e22bb3d9baf705b38.png?size=256",
  decorationURL: "https://cdn.discordapp.com/avatar-decoration-presets/a_a87e3efa4de2956331831681231ce63b.png?size=256",
  clanTag: "BFC",
  clanBadgeURL: "https://cdn.discordapp.com/clan-badges/1409154451578552382/5751202247a7308793222261a8af5308.png?size=64",
  badges: ["HOUSE_BRILLIANCE"],
  createdAt: "2021-10-14",
  nameplateLabel: "Butterfly Waltz",
  profileURL: `https://discord.com/users/${USER_ID}`,
};

async function fetchJson(url, timeoutMs) {
  const ctrl = new AbortController();
  const t = setTimeout(() => ctrl.abort(), timeoutMs);
  try {
    const r = await fetch(url, { headers: { "User-Agent": "YuseiHub-NewYear/1.0" }, signal: ctrl.signal });
    if (!r.ok) return null;
    return await r.json();
  } catch (_) {
    return null;
  } finally {
    clearTimeout(t);
  }
}

module.exports = async function handler(req, res) {
  res.setHeader("Access-Control-Allow-Origin", "*");
  res.setHeader("Access-Control-Allow-Methods", "GET, OPTIONS");
  if (req.method === "OPTIONS") return res.status(204).end();

  const [japi, lanyard] = await Promise.all([
    fetchJson(`https://japi.rest/discord/v1/user/${USER_ID}`, 5500),
    fetchJson(`https://api.lanyard.rest/v1/users/${USER_ID}`, 4500),
  ]);

  const profile = { ...FALLBACK_PROFILE };
  if (japi && japi.data) {
    const d = japi.data;
    profile.username = d.username || profile.username;
    profile.global_name = d.global_name || d.username || profile.global_name;
    if (d.avatar) {
      const ext = String(d.avatar).startsWith("a_") ? "gif" : "png";
      profile.avatarURL = `https://cdn.discordapp.com/avatars/${USER_ID}/${d.avatar}.${ext}?size=256`;
    }
    if (d.avatar_decoration_data && d.avatar_decoration_data.asset) {
      profile.decorationURL = `https://cdn.discordapp.com/avatar-decoration-presets/${d.avatar_decoration_data.asset}.png?size=256`;
    }
    const clan = d.clan || d.primary_guild;
    if (clan && clan.tag) {
      profile.clanTag = clan.tag;
      if (clan.identity_guild_id && clan.badge) {
        profile.clanBadgeURL = `https://cdn.discordapp.com/clan-badges/${clan.identity_guild_id}/${clan.badge}.png?size=64`;
      }
    }
    if (Array.isArray(d.public_flags_array) && d.public_flags_array.length) {
      profile.badges = d.public_flags_array;
    }
  }

  let presence = {
    source: "rpc_default",
    discord_status: "online",
    activities: [
      {
        name: "Roblox • Blox Fruits",
        details: "Developing YuseiHub New Year UI",
        state: "Update 31 • Sea Dungeons & 60fps Glass",
        type: 0,
        startedAt: Date.now() - 1842000,
      },
    ],
    spotify: null,
  };

  if (lanyard && lanyard.success && lanyard.data) {
    const ld = lanyard.data;
    presence = {
      source: "lanyard_live",
      discord_status: ld.discord_status || "online",
      activities: Array.isArray(ld.activities) ? ld.activities : [],
      spotify: ld.spotify || null,
    };
  }

  res.setHeader("Cache-Control", "s-maxage=30, stale-while-revalidate=60");
  return res.status(200).json({ success: true, profile, presence, ts: Date.now() });
};
