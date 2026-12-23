-- ============================================================================
-- ❄ YuseiHub v8.0 NOEL ROYALE | Blox Fruits All-in-One • by Yusei
-- Two-Pane Frosted Glass Studio • Winter Pine Hero Banner • 3-Layer C++ Snowfall
-- Twinkling Fairy Lights • Santa-Hat Cat Mascot • 6 Live Themes • 60fps.design Motion
-- Zero-Leak BrandShield (CoreGui + gethui + PlayerGui + SetCore + Live Text Hook)
-- Full Noel UI for: mainbf, kaitunbf, farmfruit, kaitun_levi, dungeon, fluent, halloween
-- GitHub: https://github.com/Yuseicute/YuseiHub
-- ============================================================================

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")
local SoundService = game:GetService("SoundService")
local StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
    task.wait()
    LocalPlayer = Players.LocalPlayer
end

local env = (getgenv and getgenv()) or _G

if type(env.__YuseiHub_Cleanup) == "function" then
    pcall(env.__YuseiHub_Cleanup)
end
pcall(function()
    local staleBlur = Lighting:FindFirstChild("YuseiHubGlassBlur")
    if staleBlur then staleBlur:Destroy() end
end)

-- ============================================================================
-- 1. 6 CHỦ ĐỀ NOEL ROYALE CAO CẤP (ĐỔI MƯỢT LIVE TOÀN BỘ APP + HUB NGOÀI)
-- ============================================================================
local THEME_ORDER = { "Noel", "Frost", "Pine", "Candy", "Midnight", "Aurora" }

local THEMES = {
    Noel = {
        Label = "Noel Royale", Short = "Noel", Sub = "Đỏ Nhung • Vàng Champagne • Băng Tuyết",
        Bg = Color3.fromRGB(15, 8, 13),
        Sidebar = Color3.fromRGB(21, 11, 18),
        Surface = Color3.fromRGB(28, 15, 24),
        Card = Color3.fromRGB(36, 19, 30),
        CardHover = Color3.fromRGB(54, 27, 43),
        HeroTop = Color3.fromRGB(58, 16, 30),
        HeroBot = Color3.fromRGB(22, 11, 20),
        Accent = Color3.fromRGB(238, 56, 84),
        AccentLight = Color3.fromRGB(255, 206, 126),
        Cyan = Color3.fromRGB(144, 234, 255),
        Pink = Color3.fromRGB(255, 118, 150),
        Green = Color3.fromRGB(64, 226, 150),
        Amber = Color3.fromRGB(255, 210, 98),
        Red = Color3.fromRGB(255, 92, 116),
        TextMain = Color3.fromRGB(255, 248, 246),
        TextSub = Color3.fromRGB(210, 176, 188),
        Stroke = Color3.fromRGB(108, 46, 66),
    },
    Frost = {
        Label = "Frost Glacier", Short = "Frost", Sub = "Băng Bắc Cực • Tuyết Bạc • Đêm Xanh",
        Bg = Color3.fromRGB(8, 14, 24),
        Sidebar = Color3.fromRGB(12, 20, 34),
        Surface = Color3.fromRGB(16, 26, 44),
        Card = Color3.fromRGB(22, 35, 58),
        CardHover = Color3.fromRGB(33, 52, 84),
        HeroTop = Color3.fromRGB(20, 56, 94),
        HeroBot = Color3.fromRGB(11, 20, 36),
        Accent = Color3.fromRGB(112, 208, 255),
        AccentLight = Color3.fromRGB(228, 248, 255),
        Cyan = Color3.fromRGB(166, 250, 255),
        Pink = Color3.fromRGB(186, 174, 255),
        Green = Color3.fromRGB(84, 238, 198),
        Amber = Color3.fromRGB(255, 214, 124),
        Red = Color3.fromRGB(255, 110, 136),
        TextMain = Color3.fromRGB(246, 252, 255),
        TextSub = Color3.fromRGB(168, 198, 228),
        Stroke = Color3.fromRGB(62, 96, 140),
    },
    Pine = {
        Label = "Pine Imperial", Short = "Pine", Sub = "Thông Hoàng Gia • Vàng Ánh Kim • Đỏ Holly",
        Bg = Color3.fromRGB(7, 16, 13),
        Sidebar = Color3.fromRGB(11, 24, 19),
        Surface = Color3.fromRGB(15, 31, 25),
        Card = Color3.fromRGB(20, 42, 34),
        CardHover = Color3.fromRGB(30, 60, 48),
        HeroTop = Color3.fromRGB(18, 62, 46),
        HeroBot = Color3.fromRGB(10, 24, 19),
        Accent = Color3.fromRGB(54, 222, 146),
        AccentLight = Color3.fromRGB(255, 218, 124),
        Cyan = Color3.fromRGB(255, 196, 88),
        Pink = Color3.fromRGB(244, 86, 110),
        Green = Color3.fromRGB(74, 240, 164),
        Amber = Color3.fromRGB(255, 208, 94),
        Red = Color3.fromRGB(255, 98, 120),
        TextMain = Color3.fromRGB(246, 255, 249),
        TextSub = Color3.fromRGB(164, 200, 184),
        Stroke = Color3.fromRGB(52, 102, 82),
    },
    Candy = {
        Label = "Candy Cane", Short = "Candy", Sub = "Đỏ Kẹo Bạc Hà • Tuyết Kem • Bạc Hà",
        Bg = Color3.fromRGB(21, 10, 17),
        Sidebar = Color3.fromRGB(29, 14, 23),
        Surface = Color3.fromRGB(36, 17, 29),
        Card = Color3.fromRGB(48, 23, 38),
        CardHover = Color3.fromRGB(68, 32, 54),
        HeroTop = Color3.fromRGB(84, 22, 52),
        HeroBot = Color3.fromRGB(28, 13, 22),
        Accent = Color3.fromRGB(255, 86, 128),
        AccentLight = Color3.fromRGB(255, 230, 238),
        Cyan = Color3.fromRGB(134, 248, 224),
        Pink = Color3.fromRGB(255, 166, 194),
        Green = Color3.fromRGB(88, 240, 186),
        Amber = Color3.fromRGB(255, 206, 110),
        Red = Color3.fromRGB(255, 90, 120),
        TextMain = Color3.fromRGB(255, 248, 252),
        TextSub = Color3.fromRGB(218, 176, 196),
        Stroke = Color3.fromRGB(124, 54, 82),
    },
    Midnight = {
        Label = "Silent Night", Short = "Night", Sub = "Đêm Thánh Tím Xanh • Sao Vàng • Tuyết Trắng",
        Bg = Color3.fromRGB(10, 10, 23),
        Sidebar = Color3.fromRGB(15, 15, 34),
        Surface = Color3.fromRGB(20, 20, 44),
        Card = Color3.fromRGB(27, 27, 58),
        CardHover = Color3.fromRGB(40, 40, 82),
        HeroTop = Color3.fromRGB(36, 28, 86),
        HeroBot = Color3.fromRGB(14, 14, 34),
        Accent = Color3.fromRGB(255, 200, 88),
        AccentLight = Color3.fromRGB(255, 236, 172),
        Cyan = Color3.fromRGB(136, 218, 255),
        Pink = Color3.fromRGB(240, 94, 138),
        Green = Color3.fromRGB(78, 230, 174),
        Amber = Color3.fromRGB(255, 208, 96),
        Red = Color3.fromRGB(255, 98, 126),
        TextMain = Color3.fromRGB(248, 248, 255),
        TextSub = Color3.fromRGB(174, 180, 218),
        Stroke = Color3.fromRGB(76, 74, 130),
    },
    Aurora = {
        Label = "Aurora Borealis", Short = "Aurora", Sub = "Cực Quang Tím • Cyan • Hồng Neon",
        Bg = Color3.fromRGB(10, 11, 20),
        Sidebar = Color3.fromRGB(14, 16, 29),
        Surface = Color3.fromRGB(18, 21, 38),
        Card = Color3.fromRGB(24, 28, 50),
        CardHover = Color3.fromRGB(35, 40, 72),
        HeroTop = Color3.fromRGB(42, 24, 86),
        HeroBot = Color3.fromRGB(14, 16, 30),
        Accent = Color3.fromRGB(154, 108, 255),
        AccentLight = Color3.fromRGB(208, 180, 255),
        Cyan = Color3.fromRGB(68, 214, 255),
        Pink = Color3.fromRGB(255, 126, 198),
        Green = Color3.fromRGB(64, 234, 168),
        Amber = Color3.fromRGB(255, 186, 74),
        Red = Color3.fromRGB(255, 98, 126),
        TextMain = Color3.fromRGB(246, 248, 255),
        TextSub = Color3.fromRGB(160, 170, 208),
        Stroke = Color3.fromRGB(62, 68, 116),
    },
}

-- ============================================================================
-- 2. CẤU HÌNH TRUNG TÂM & 7 CHẾ ĐỘ ĐẦY ĐỦ (ĐỘC QUYỀN BY YUSEI)
-- ============================================================================
local CONFIG = {
    HubName = "YuseiHub",
    Author = "by Yusei",
    Version = "v8.0 NOEL",
    Key = "bananahubcrackedbyx2rune",
    LoaderUrl = "https://api.luaw.dev/files/v2/loaders/2fjgshkp97ydh9x546qfax2ytxywuvqx.lua",
    MaxRetries = 3,
    ConfigFolder = "YuseiHub",
    ConfigFile = "YuseiHub/settings_v8_noel.json",
    CatIconId = "",
    AutoHideChangelog = false,
    Theme = THEMES.Noel,
    UpdateLog = {
        Version = "❄ YuseiHub v8.0 Noel Royale • by Yusei",
        Subtitle = "Có gì mới ❄ YuseiHub Noel by Yusei",
        CloseButton = "Đóng thông báo",
        Sections = {
            ["main bf"] = "• YuseiHub Main Noel ❄",
            ["kaitun levi"] = "• Kaitun Leviathan Noel ❄",
            ["kaitun"] = "• Kaitun Max Noel ❄",
        },
        Lines = {
            { match = "improve ui loading",          text = "Nâng cấp YuseiHub v8.0 Noel Royale Studio 60fps siêu mượt (by Yusei)" },
            { match = "improve protect boat",        text = "Mèo Ông Già Noel + Tuyết Rơi 3 tầng + Sạch 100% thương hiệu Yusei" },
            { match = "optimize shoot heart levi",   text = "Tối ưu bắn tim & kéo tim Leviathan ổn định hơn" },
            { match = "fix light torch kaitun levi", text = "Sửa lỗi đốt đuốc Kaitun Leviathan (Draco V4)" },
            { match = "fix get dragon claw",         text = "Sửa lỗi tự động nhận Dragon Claw (Kaitun Max)" },
        },
    },
}

local ROUTES = {
    {
        id = "mainbf",
        name = "Main Hub",
        short = "MAIN",
        iconKind = "crown",
        category = "core",
        tag = "❄ NOEL HOT",
        heavy = false,
        accent = Color3.fromRGB(238, 56, 84),
        accent2 = Color3.fromRGB(255, 206, 120),
        desc = "Farm Level, Boss, Raid, Sea Event, Quest & PvP • Full UI Noel",
    },
    {
        id = "kaitunbf",
        name = "Kaitun Max",
        short = "KAI",
        iconKind = "bolt",
        category = "core",
        tag = "❄ AUTO CÀY",
        heavy = true,
        accent = Color3.fromRGB(54, 224, 148),
        accent2 = Color3.fromRGB(255, 212, 106),
        desc = "Tự động cày Level, Melee, Godhuman, CDK & Soul Guitar • UI Noel",
    },
    {
        id = "farmfruit",
        name = "Auto Farm Fruit",
        short = "FRUIT",
        iconKind = "fruit",
        category = "core",
        tag = "❄ SĂN TRÁI",
        heavy = true,
        accent = Color3.fromRGB(255, 198, 86),
        accent2 = Color3.fromRGB(244, 78, 110),
        desc = "Tự tìm, nhặt Trái Ác Quỷ & Hop Server liên tục • UI Noel",
    },
    {
        id = "kaitun_levi",
        name = "Kaitun Leviathan",
        short = "LEVI",
        iconKind = "wave",
        category = "core",
        tag = "❄ BIỂN BĂNG",
        heavy = true,
        accent = Color3.fromRGB(112, 212, 255),
        accent2 = Color3.fromRGB(255, 208, 130),
        desc = "Tự săn Leviathan, bắn tim, kéo tim & Draco V4 • UI Noel",
    },
    {
        id = "halloween",
        name = "Main + Event",
        short = "EVENT",
        iconKind = "pumpkin",
        category = "special",
        tag = "❄ NOEL PRO",
        heavy = false,
        reskin = false,
        url = "https://raw.githubusercontent.com/Yuseicute/YuseiHub/main/YuseiHub_Halloween.lua",
        accent = Color3.fromRGB(255, 118, 86),
        accent2 = Color3.fromRGB(255, 210, 120),
        desc = "Full Blox Fruits + Event + Tuyết Rơi & Đèn Nháy Noel",
    },
    {
        id = "dungeon",
        name = "Auto Dungeon",
        short = "DUNG",
        iconKind = "portal",
        category = "special",
        tag = "❄ PICK CARD",
        heavy = false,
        reskin = false,
        url = "https://raw.githubusercontent.com/Yuseicute/YuseiHub/main/YuseiHub_Dungeon.lua",
        accent = Color3.fromRGB(122, 210, 255),
        accent2 = Color3.fromRGB(68, 234, 168),
        desc = "Tự tìm pad, đánh Dungeon PvE, chọn Card • OasisUI Noel",
    },
    {
        id = "fluent",
        name = "Fluent Noel",
        short = "LITE",
        iconKind = "spark",
        category = "special",
        tag = "❄ SIÊU NHẸ",
        heavy = false,
        reskin = false,
        url = "https://raw.githubusercontent.com/Yuseicute/YuseiHub/main/YuseiHub_Fluent.lua",
        accent = Color3.fromRGB(255, 102, 148),
        accent2 = Color3.fromRGB(152, 236, 255),
        desc = "UI Fluent Noel mượt nhẹ + Portal Teleport, Farm & Raid",
    },
}

-- ============================================================================
-- 3. CÀI ĐẶT BỀN VỮNG (LƯU THEME, TUYẾT, ĐÈN, SCALE, HOTKEY, VỊ TRÍ MÈO)
-- ============================================================================
local Settings = {
    SafeBoot = true,
    ReskinUI = true,
    AntiAFK = true,
    UltraSmooth = true,
    GlassBlur = false,
    SoundFX = true,
    SnowMode = "normal", -- "off" | "light" | "normal"
    GarlandOn = true,
    ScaleMode = "auto",  -- "auto" | "90" | "100" | "110"
    ThemeName = "Noel",
    ToggleKey = "RightControl",
    FpsCap = 120,
    LastRouteId = "",
    CatPosX = -1,
    CatPosY = -1,
}

local function loadSettings()
    if not (isfile and readfile) then return end
    pcall(function()
        if isfile(CONFIG.ConfigFile) then
            local decoded = HttpService:JSONDecode(readfile(CONFIG.ConfigFile))
            if type(decoded) == "table" then
                for k, v in pairs(Settings) do
                    if type(decoded[k]) == type(v) then
                        Settings[k] = decoded[k]
                    end
                end
            end
        end
    end)
    if not THEMES[Settings.ThemeName] then Settings.ThemeName = "Noel" end
    CONFIG.Theme = THEMES[Settings.ThemeName]
end

local function saveSettings()
    if not (writefile and makefolder and isfolder) then return end
    pcall(function()
        if not isfolder(CONFIG.ConfigFolder) then makefolder(CONFIG.ConfigFolder) end
        writefile(CONFIG.ConfigFile, HttpService:JSONEncode(Settings))
    end)
end

loadSettings()

-- ============================================================================
-- 4. CORE RUNTIME, TWEEN MANAGER, RIPPLE CẮT GỌN & SOUND FX
-- ============================================================================
local App = {
    alive = true,
    menuOpen = true,
    awaitingHotkey = false,
    isLaunching = false,
    launchedRouteId = nil,
    render3DEnabled = true,
    guiParent = (gethui and gethui()) or CoreGui,
    uiConns = {},
    persistConns = {},
    activeTweens = setmetatable({}, { __mode = "k" }),
    soundObj = nil,
    blurInst = nil,
    antiAfkConn = nil,
    graphicsSnap = nil,
    origSetClipboard = setclipboard,
    extGrads = {},
    extWindows = {},
}

local function playTween(inst, info, props, slot)
    if not (inst and inst.Parent) then return nil end
    local bucket = App.activeTweens[inst]
    if not bucket then
        bucket = {}
        App.activeTweens[inst] = bucket
    end
    local key = slot or "_def"
    if bucket[key] then pcall(function() bucket[key]:Cancel() end) end
    local tw = TweenService:Create(inst, info, props)
    bucket[key] = tw
    tw:Play()
    return tw
end

local function playClickSound(pitch)
    if not Settings.SoundFX then return end
    pcall(function()
        if not (App.soundObj and App.soundObj.Parent) then
            App.soundObj = Instance.new("Sound")
            App.soundObj.Name = "YuseiClickFX"
            App.soundObj.SoundId = "rbxassetid://6895079853"
            App.soundObj.Volume = 0.14
            App.soundObj.Parent = SoundService
        end
        App.soundObj.PlaybackSpeed = pitch or 1.15
        local okLocal = pcall(function() SoundService:PlayLocalSound(App.soundObj) end)
        if not okLocal then App.soundObj:Play() end
    end)
end

local function spawnRipple(btn, color)
    if not (btn and btn.Parent) then return end
    local host = btn
    if not btn.ClipsDescendants then
        local clip = btn:FindFirstChild("YuseiRippleClip")
        if not clip then
            clip = Instance.new("Frame")
            clip.Name = "YuseiRippleClip"
            clip.Size = UDim2.fromScale(1, 1)
            clip.BackgroundTransparency = 1
            clip.BorderSizePixel = 0
            clip.ClipsDescendants = true
            clip.Active = false
            clip.ZIndex = (btn.ZIndex or 3) + 1
            clip.Parent = btn
            local bc = btn:FindFirstChildOfClass("UICorner")
            if bc then Instance.new("UICorner", clip).CornerRadius = bc.CornerRadius end
        end
        host = clip
    end
    local ripple = Instance.new("Frame")
    ripple.Name = "YuseiRipple"
    ripple.AnchorPoint = Vector2.new(0.5, 0.5)
    ripple.Position = UDim2.fromScale(0.5, 0.5)
    ripple.Size = UDim2.fromOffset(8, 8)
    ripple.BackgroundColor3 = color or CONFIG.Theme.AccentLight
    ripple.BackgroundTransparency = 0.52
    ripple.BorderSizePixel = 0
    ripple.Active = false
    ripple.ZIndex = (host.ZIndex or 3) + 1
    ripple.Parent = host
    Instance.new("UICorner", ripple).CornerRadius = UDim.new(1, 0)

    local dia = math.max(btn.AbsoluteSize.X, btn.AbsoluteSize.Y) * 1.45
    local tw = TweenService:Create(ripple, TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(dia, dia),
        BackgroundTransparency = 1,
    })
    tw.Completed:Connect(function()
        if ripple and ripple.Parent then ripple:Destroy() end
    end)
    tw:Play()
end

local function trimText(s)
    return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function getExecutorName()
    if type(identifyexecutor) == "function" then
        local ok, name = pcall(identifyexecutor)
        if ok and type(name) == "string" and name ~= "" then return name end
    end
    return "Executor"
end

local function resolveHttpRequest()
    local fn = env.http_request or http_request or request
        or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request)
    if fn then
        env.http_request = fn
        env.request = env.request or fn
        env.ExploitReq = env.ExploitReq or fn
    end
    return fn
end

local function applyFpsCap(capVal)
    if type(setfpscap) == "function" then
        pcall(setfpscap, capVal == 0 and 999 or capVal)
    end
end

local function syncGlassBlur(menuOpen)
    pcall(function()
        if Settings.GlassBlur and menuOpen then
            if not (App.blurInst and App.blurInst.Parent) then
                local old = Lighting:FindFirstChild("YuseiHubGlassBlur")
                if old then old:Destroy() end
                App.blurInst = Instance.new("BlurEffect")
                App.blurInst.Name = "YuseiHubGlassBlur"
                App.blurInst.Size = 0
                App.blurInst.Parent = Lighting
            end
            App.blurInst.Enabled = true
            playTween(App.blurInst, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = 9 }, "blur")
        elseif App.blurInst and App.blurInst.Parent then
            playTween(App.blurInst, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Size = 0 }, "blur")
            task.delay(0.19, function()
                if App.blurInst and App.blurInst.Parent and (not Settings.GlassBlur or not App.menuOpen) then
                    App.blurInst.Enabled = false
                end
            end)
        end
    end)
end

local function setAntiAFK(enabled)
    if enabled then
        if App.antiAfkConn then return end
        env.__YuseiHub_AntiAFK = true
        App.antiAfkConn = LocalPlayer.Idled:Connect(function()
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new(0, 0))
            end)
        end)
        table.insert(App.persistConns, App.antiAfkConn)
    else
        env.__YuseiHub_AntiAFK = false
        if App.antiAfkConn then
            pcall(function() App.antiAfkConn:Disconnect() end)
            App.antiAfkConn = nil
        end
    end
end

local function setUltraSmoothFPS(enabled)
    pcall(function()
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if enabled then
            if not App.graphicsSnap then
                App.graphicsSnap = {
                    GlobalShadows = Lighting.GlobalShadows,
                    FogEnd = Lighting.FogEnd,
                    Effects = {},
                    Terrain = terrain and {
                        WaterWaveSize = terrain.WaterWaveSize,
                        WaterWaveSpeed = terrain.WaterWaveSpeed,
                        WaterReflectance = terrain.WaterReflectance,
                        WaterTransparency = terrain.WaterTransparency,
                    } or nil,
                }
                for _, v in ipairs(Lighting:GetChildren()) do
                    if v ~= App.blurInst and (v:IsA("BloomEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect")) then
                        App.graphicsSnap.Effects[v] = v.Enabled
                    elseif v:IsA("Atmosphere") then
                        App.graphicsSnap.Effects[v] = v.Density
                    end
                end
            end
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
            for _, v in ipairs(Lighting:GetChildren()) do
                if v ~= App.blurInst and (v:IsA("BloomEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect")) then
                    v.Enabled = false
                elseif v:IsA("Atmosphere") then
                    v.Density = 0
                end
            end
            if terrain then
                terrain.WaterWaveSize = 0
                terrain.WaterWaveSpeed = 0
                terrain.WaterReflectance = 0
                terrain.WaterTransparency = 0
            end
            applyFpsCap(Settings.FpsCap)
        elseif App.graphicsSnap then
            Lighting.GlobalShadows = App.graphicsSnap.GlobalShadows
            Lighting.FogEnd = App.graphicsSnap.FogEnd
            for inst, val in pairs(App.graphicsSnap.Effects) do
                if inst and inst.Parent then
                    if inst:IsA("Atmosphere") then inst.Density = val else inst.Enabled = val end
                end
            end
            if terrain and App.graphicsSnap.Terrain then
                terrain.WaterWaveSize = App.graphicsSnap.Terrain.WaterWaveSize
                terrain.WaterWaveSpeed = App.graphicsSnap.Terrain.WaterWaveSpeed
                terrain.WaterReflectance = App.graphicsSnap.Terrain.WaterReflectance
                terrain.WaterTransparency = App.graphicsSnap.Terrain.WaterTransparency
            end
        end
    end)
end

local function fetchScriptBody(url, onRetry)
    local reqFn = resolveHttpRequest()
    local lastErr = "Không nhận được phản hồi từ máy chủ"
    for attempt = 1, CONFIG.MaxRetries do
        if attempt > 1 and onRetry then
            onRetry(attempt, CONFIG.MaxRetries)
            task.wait(0.65 * attempt)
        end
        if reqFn then
            local ok, res = pcall(reqFn, {
                Url = url,
                Method = "GET",
                Headers = { ["User-Agent"] = "YuseiHub-v8.0-Noel/Yusei" },
            })
            if ok and type(res) == "table" and type(res.Body) == "string" and #res.Body > 20 then
                local code = res.StatusCode or 200
                if code >= 200 and code < 300 then return res.Body, nil end
                lastErr = "HTTP " .. tostring(code)
            elseif not ok then
                lastErr = tostring(res)
            end
        end
        local okGet, body = pcall(function() return game:HttpGet(url) end)
        if okGet and type(body) == "string" and #body > 20 then
            return body, nil
        elseif not okGet then
            lastErr = tostring(body)
        end
    end
    return nil, lastErr
end

-- ============================================================================
-- 5. NOEL ROYALE VECTOR ART & C++ 60FPS FX ENGINE
--    (Mèo Ông Già Noel • Tuyết 3 Tầng • Đèn Nháy • Rừng Thông Mùa Đông • Icon 7 Mode)
-- ============================================================================
local NoelFX = {}

function NoelFX.MountCatVector(parentFrame, sizeScale, enablePlayfulAnim, isVisibleFn)
    local s = sizeScale or 1
    local oldCat = parentFrame:FindFirstChild("YuseiCatRig")
    if oldCat then oldCat:Destroy() end

    local rig = Instance.new("Frame")
    rig.Name = "YuseiCatRig"
    rig.AnchorPoint = Vector2.new(0.5, 0.5)
    rig.Position = UDim2.new(0.5, 0, 0.53, 0)
    rig.Size = UDim2.fromOffset(math.floor(36 * s), math.floor(34 * s))
    rig.BackgroundTransparency = 1
    rig.Active = false
    rig.ZIndex = (parentFrame.ZIndex or 1) + 2
    rig.Parent = parentFrame

    if CONFIG.CatIconId ~= "" then
        local img = Instance.new("ImageLabel")
        img.AnchorPoint = Vector2.new(0.5, 0.5)
        img.Position = UDim2.new(0.5, 0, 0.48, 0)
        img.Size = UDim2.new(1.18, 0, 1.18, 0)
        img.BackgroundTransparency = 1
        img.Image = CONFIG.CatIconId
        img.ScaleType = Enum.ScaleType.Crop
        img.Active = false
        img.ZIndex = rig.ZIndex + 1
        img.Parent = rig
        Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
    else
        local bz = rig.ZIndex
        local function makeEar(pos, rot)
            local ear = Instance.new("Frame")
            ear.Size = UDim2.fromOffset(math.floor(13 * s), math.floor(13 * s))
            ear.Position = pos
            ear.Rotation = rot
            ear.BackgroundColor3 = Color3.fromRGB(252, 248, 255)
            ear.BorderSizePixel = 0
            ear.Active = false
            ear.ZIndex = bz
            ear.Parent = rig
            Instance.new("UICorner", ear).CornerRadius = UDim.new(0, math.max(2, math.floor(3.5 * s)))
            local ein = Instance.new("Frame")
            ein.AnchorPoint = Vector2.new(0.5, 0.5)
            ein.Position = UDim2.new(0.5, 0, 0.56, 0)
            ein.Size = UDim2.fromOffset(math.floor(6.5 * s), math.floor(6.5 * s))
            ein.BackgroundColor3 = Color3.fromRGB(255, 130, 194)
            ein.BorderSizePixel = 0
            ein.Active = false
            ein.ZIndex = bz + 1
            ein.Parent = ear
            Instance.new("UICorner", ein).CornerRadius = UDim.new(0, math.max(1, math.floor(2 * s)))
            return ear
        end
        makeEar(UDim2.fromOffset(math.floor(2 * s), 0), 19)
        local earR = makeEar(UDim2.new(1, -math.floor(15 * s), 0, 0), -19)

        -- Mũ Ông Già Noel Vector
        local hatWrap = Instance.new("Frame")
        hatWrap.Name = "SantaHat"
        hatWrap.AnchorPoint = Vector2.new(0.5, 1)
        hatWrap.Position = UDim2.new(0.47, 0, 0, math.floor(10.5 * s))
        hatWrap.Size = UDim2.fromOffset(math.floor(22 * s), math.floor(14 * s))
        hatWrap.Rotation = -14
        hatWrap.BackgroundTransparency = 1
        hatWrap.Active = false
        hatWrap.ZIndex = bz + 5
        hatWrap.Parent = rig

        local hatCap = Instance.new("Frame")
        hatCap.AnchorPoint = Vector2.new(0.5, 1)
        hatCap.Position = UDim2.new(0.5, 0, 1, -math.max(2, math.floor(2 * s)))
        hatCap.Size = UDim2.fromOffset(math.floor(15 * s), math.floor(11 * s))
        hatCap.Rotation = -8
        hatCap.BackgroundColor3 = Color3.fromRGB(234, 42, 68)
        hatCap.BorderSizePixel = 0
        hatCap.Active = false
        hatCap.ZIndex = bz + 5
        hatCap.Parent = hatWrap
        Instance.new("UICorner", hatCap).CornerRadius = UDim.new(0, math.max(3, math.floor(6 * s)))
        local hg = Instance.new("UIGradient", hatCap)
        hg.Rotation = 135
        hg.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 96, 118)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(192, 20, 46)),
        })

        local hatBrim = Instance.new("Frame")
        hatBrim.AnchorPoint = Vector2.new(0.5, 1)
        hatBrim.Position = UDim2.new(0.5, 0, 1, 0)
        hatBrim.Size = UDim2.fromOffset(math.floor(20 * s), math.max(3, math.floor(4.5 * s)))
        hatBrim.BackgroundColor3 = Color3.fromRGB(255, 252, 255)
        hatBrim.BorderSizePixel = 0
        hatBrim.Active = false
        hatBrim.ZIndex = bz + 6
        hatBrim.Parent = hatWrap
        Instance.new("UICorner", hatBrim).CornerRadius = UDim.new(1, 0)

        local hatPom = Instance.new("Frame")
        hatPom.AnchorPoint = Vector2.new(0.5, 0.5)
        hatPom.Position = UDim2.new(0.14, 0, 0.28, 0)
        hatPom.Size = UDim2.fromOffset(math.max(4, math.floor(5.5 * s)), math.max(4, math.floor(5.5 * s)))
        hatPom.BackgroundColor3 = Color3.fromRGB(255, 252, 255)
        hatPom.BorderSizePixel = 0
        hatPom.Active = false
        hatPom.ZIndex = bz + 7
        hatPom.Parent = hatWrap
        Instance.new("UICorner", hatPom).CornerRadius = UDim.new(1, 0)

        local head = Instance.new("Frame")
        head.AnchorPoint = Vector2.new(0.5, 1)
        head.Position = UDim2.new(0.5, 0, 1, 0)
        head.Size = UDim2.fromOffset(math.floor(32 * s), math.floor(25 * s))
        head.BackgroundColor3 = Color3.fromRGB(252, 250, 255)
        head.BorderSizePixel = 0
        head.Active = false
        head.ZIndex = bz + 2
        head.Parent = rig
        Instance.new("UICorner", head).CornerRadius = UDim.new(1, 0)
        local hgr = Instance.new("UIGradient", head)
        hgr.Rotation = 90
        hgr.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(238, 228, 248)),
        })

        local eyeH = math.max(4, math.floor(6.5 * s))
        local eyeW = math.max(3, math.floor(5.2 * s))
        local function makeEye(xp)
            local eye = Instance.new("Frame")
            eye.AnchorPoint = Vector2.new(0.5, 0.5)
            eye.Size = UDim2.fromOffset(eyeW, eyeH)
            eye.Position = xp
            eye.BackgroundColor3 = Color3.fromRGB(72, 42, 198)
            eye.BorderSizePixel = 0
            eye.Active = false
            eye.ZIndex = bz + 3
            eye.Parent = head
            Instance.new("UICorner", eye).CornerRadius = UDim.new(1, 0)
            local sh1 = Instance.new("Frame")
            sh1.Size = UDim2.fromOffset(math.max(2, math.floor(2.2 * s)), math.max(2, math.floor(2.2 * s)))
            sh1.Position = UDim2.fromOffset(1, 1)
            sh1.BackgroundColor3 = Color3.new(1, 1, 1)
            sh1.BorderSizePixel = 0
            sh1.Active = false
            sh1.ZIndex = bz + 4
            sh1.Parent = eye
            Instance.new("UICorner", sh1).CornerRadius = UDim.new(1, 0)
            local sh2 = Instance.new("Frame")
            sh2.AnchorPoint = Vector2.new(1, 1)
            sh2.Size = UDim2.fromOffset(math.max(1, math.floor(1.3 * s)), math.max(1, math.floor(1.3 * s)))
            sh2.Position = UDim2.new(1, -1, 1, -1)
            sh2.BackgroundColor3 = Color3.fromRGB(190, 240, 255)
            sh2.BackgroundTransparency = 0.2
            sh2.BorderSizePixel = 0
            sh2.Active = false
            sh2.ZIndex = bz + 4
            sh2.Parent = eye
            Instance.new("UICorner", sh2).CornerRadius = UDim.new(1, 0)
            return eye
        end
        local eyeL = makeEye(UDim2.fromOffset(math.floor(9.6 * s), math.floor(11.2 * s)))
        local eyeR = makeEye(UDim2.new(1, -math.floor(9.6 * s), 0, math.floor(11.2 * s)))

        for _, bp in ipairs({ UDim2.fromOffset(math.floor(3 * s), math.floor(14.5 * s)), UDim2.new(1, -math.floor(8.5 * s), 0, math.floor(14.5 * s)) }) do
            local bl = Instance.new("Frame")
            bl.Size = UDim2.fromOffset(math.max(3, math.floor(5.5 * s)), math.max(2, math.floor(3 * s)))
            bl.Position = bp
            bl.BackgroundColor3 = Color3.fromRGB(255, 118, 178)
            bl.BackgroundTransparency = 0.26
            bl.BorderSizePixel = 0
            bl.Active = false
            bl.ZIndex = bz + 3
            bl.Parent = head
            Instance.new("UICorner", bl).CornerRadius = UDim.new(1, 0)
        end

        local nose = Instance.new("Frame")
        nose.AnchorPoint = Vector2.new(0.5, 0)
        nose.Position = UDim2.new(0.5, 0, 0, math.floor(13.8 * s))
        nose.Size = UDim2.fromOffset(math.max(2, math.floor(4 * s)), math.max(2, math.floor(2.6 * s)))
        nose.BackgroundColor3 = Color3.fromRGB(255, 102, 158)
        nose.BorderSizePixel = 0
        nose.Active = false
        nose.ZIndex = bz + 3
        nose.Parent = head
        Instance.new("UICorner", nose).CornerRadius = UDim.new(1, 0)

        if s >= 0.72 then
            local mouth = Instance.new("TextLabel")
            mouth.AnchorPoint = Vector2.new(0.5, 0)
            mouth.Position = UDim2.new(0.5, 0, 0, math.floor(14.6 * s))
            mouth.Size = UDim2.fromOffset(math.floor(12 * s), math.floor(8 * s))
            mouth.BackgroundTransparency = 1
            mouth.Font = Enum.Font.GothamBold
            mouth.Text = "ω"
            mouth.TextSize = math.max(7, math.floor(9.5 * s))
            mouth.TextColor3 = Color3.fromRGB(142, 86, 166)
            mouth.Active = false
            mouth.ZIndex = bz + 3
            mouth.Parent = head
        end

        if enablePlayfulAnim then
            task.spawn(function()
                local cycle = 0
                while rig and rig.Parent do
                    task.wait(3.2)
                    if not (rig and rig.Parent) then break end
                    if isVisibleFn and not isVisibleFn() then continue end
                    cycle = cycle + 1
                    playTween(eyeL, TweenInfo.new(0.075), { Size = UDim2.fromOffset(eyeW, 1) }, "blink")
                    playTween(eyeR, TweenInfo.new(0.075), { Size = UDim2.fromOffset(eyeW, 1) }, "blink")
                    task.wait(0.1)
                    if not (rig and rig.Parent) then break end
                    playTween(eyeL, TweenInfo.new(0.095), { Size = UDim2.fromOffset(eyeW, eyeH) }, "blink")
                    playTween(eyeR, TweenInfo.new(0.095), { Size = UDim2.fromOffset(eyeW, eyeH) }, "blink")
                    if cycle % 2 == 0 then
                        playTween(earR, TweenInfo.new(0.11, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Rotation = -30 }, "ear")
                        task.delay(0.12, function()
                            if earR and earR.Parent then
                                playTween(earR, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Rotation = -19 }, "ear")
                            end
                        end)
                    end
                end
            end)
        end
    end

    if enablePlayfulAnim then
        rig.Rotation = -5
        TweenService:Create(rig, TweenInfo.new(1.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Position = UDim2.new(0.5, 0, 0.46, 0),
            Rotation = 5,
        }):Play()
    end
    return rig
end

function NoelFX.MountRouteIcon(parentBox, route)
    local z = (parentBox.ZIndex or 4) + 1
    local c1, c2, kind = route.accent, route.accent2, route.iconKind
    local function dot(w, h, px, py, col, rad, rot)
        local f = Instance.new("Frame")
        f.AnchorPoint = Vector2.new(0.5, 0.5)
        f.Size = UDim2.fromOffset(w, h)
        f.Position = UDim2.new(0.5, px, 0.5, py)
        f.BackgroundColor3 = col
        f.BorderSizePixel = 0
        f.Rotation = rot or 0
        f.Active = false
        f.ZIndex = z
        f.Parent = parentBox
        Instance.new("UICorner", f).CornerRadius = UDim.new(0, rad or 4)
        return f
    end
    if kind == "crown" then
        dot(20, 4, 0, 8, c1, 2, 0)
        dot(5, 12, -7, 1, c1, 2, -16)
        dot(6, 15, 0, -1, c2, 2, 0)
        dot(5, 12, 7, 1, c1, 2, 16)
        dot(4, 4, 0, -10, Color3.new(1, 1, 1), 4, 0)
    elseif kind == "bolt" then
        dot(6, 14, 2, -4, c1, 2, 24)
        dot(11, 4, 0, 0, c2, 2, 0)
        dot(6, 14, -2, 5, c2, 2, 24)
    elseif kind == "fruit" then
        local orb = dot(19, 19, 0, 2, c1, 12, 0)
        local og = Instance.new("UIGradient", orb)
        og.Rotation = 45
        og.Color = ColorSequence.new(c1, c2)
        dot(5, 5, -3, 0, Color3.fromRGB(255, 248, 232), 6, 0).BackgroundTransparency = 0.3
        dot(3, 6, 0, -10, Color3.fromRGB(98, 236, 152), 2, 16)
        dot(6, 3, 4, -9, Color3.fromRGB(98, 236, 152), 2, -24)
    elseif kind == "wave" then
        local ring = dot(20, 20, 0, 0, c1, 12, 0)
        ring.BackgroundTransparency = 0.72
        local rs = Instance.new("UIStroke", ring)
        rs.Color = c1
        rs.Thickness = 2
        dot(12, 12, 0, 0, c2, 3, 45)
        dot(5, 5, 0, 0, Color3.new(1, 1, 1), 3, 45)
    elseif kind == "pumpkin" then
        -- Cây thông Giáng Sinh Vector rực rỡ cho chế độ Event Noel
        dot(4, 5, 0, 9, Color3.fromRGB(168, 108, 66), 1, 0)
        dot(19, 7, 0, 5, c1, 3, 0)
        dot(14, 7, 0, 0, c2, 3, 0)
        dot(9, 7, 0, -5, c1, 3, 0)
        dot(5, 5, 0, -10, Color3.fromRGB(255, 238, 138), 3, 45)
    elseif kind == "portal" then
        local outer = dot(21, 21, 0, 0, c1, 14, 0)
        outer.BackgroundTransparency = 0.76
        local os1 = Instance.new("UIStroke", outer)
        os1.Color = c1
        os1.Thickness = 2
        local inner = dot(12, 12, 0, 0, c2, 10, 0)
        inner.BackgroundTransparency = 0.22
        dot(5, 5, 0, 0, Color3.new(1, 1, 1), 6, 0)
    else
        dot(4, 19, 0, 0, c1, 3, 0)
        dot(19, 4, 0, 0, c2, 3, 0)
        dot(9, 9, 0, 0, Color3.new(1, 1, 1), 3, 45)
    end
end

function NoelFX.MountSnowfall(parent, flakeCount, zIdx)
    if not (parent and parent.Parent) then return nil end
    local old = parent:FindFirstChild("YuseiNoelSnowLayer")
    if old then old:Destroy() end
    local count = flakeCount or 18
    if count <= 0 then return nil end
    local layer = Instance.new("Frame")
    layer.Name = "YuseiNoelSnowLayer"
    layer.Size = UDim2.fromScale(1, 1)
    layer.BackgroundTransparency = 1
    layer.BorderSizePixel = 0
    layer.ClipsDescendants = true
    layer.Active = false
    layer.ZIndex = zIdx or 1
    layer.Parent = parent

    for i = 1, count do
        local tier = (i % 3)
        local sz = (tier == 0 and 3) or (tier == 1 and 5) or 8
        local sx = ((i * 37 + tier * 19) % 96) / 100 + 0.02
        local drift = (tier == 0 and 0.04) or (tier == 1 and 0.07) or -0.05
        local dur = (tier == 0 and (10.5 + (i % 4))) or (tier == 1 and (7.2 + (i % 3) * 0.9)) or (5.4 + (i % 3) * 0.8)
        local fl = Instance.new("Frame")
        fl.Name = "Flake"
        fl.AnchorPoint = Vector2.new(0.5, 0.5)
        fl.Position = UDim2.new(sx, 0, -0.08 - ((i % 5) * 0.05), 0)
        fl.Size = UDim2.fromOffset(sz, sz)
        fl.BackgroundColor3 = (i % 4 == 0) and Color3.fromRGB(204, 242, 255) or Color3.fromRGB(255, 252, 255)
        fl.BackgroundTransparency = (tier == 0 and 0.54) or (tier == 1 and 0.30) or 0.72
        fl.BorderSizePixel = 0
        fl.Active = false
        fl.ZIndex = zIdx or 1
        fl.Parent = layer
        Instance.new("UICorner", fl).CornerRadius = UDim.new(1, 0)
        TweenService:Create(fl, TweenInfo.new(dur, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false, (i * 0.38) % 4.5), {
            Position = UDim2.new(math.clamp(sx + drift, 0.02, 0.98), 0, 1.12, 0),
        }):Play()
    end
    return layer
end

function NoelFX.MountGarland(parent, bulbCount, zIdx)
    if not (parent and parent.Parent) then return nil end
    local old = parent:FindFirstChild("YuseiNoelGarland")
    if old then old:Destroy() end
    local bar = Instance.new("Frame")
    bar.Name = "YuseiNoelGarland"
    bar.Size = UDim2.new(1, 0, 0, 16)
    bar.BackgroundTransparency = 1
    bar.BorderSizePixel = 0
    bar.Active = false
    bar.ZIndex = zIdx or 10
    bar.Parent = parent

    local wire = Instance.new("Frame")
    wire.Position = UDim2.new(0, 14, 0, 2)
    wire.Size = UDim2.new(1, -28, 0, 1)
    wire.BackgroundColor3 = Color3.fromRGB(130, 82, 92)
    wire.BackgroundTransparency = 0.42
    wire.BorderSizePixel = 0
    wire.Active = false
    wire.ZIndex = zIdx or 10
    wire.Parent = bar

    local cols = {
        Color3.fromRGB(255, 74, 98),
        Color3.fromRGB(255, 214, 106),
        Color3.fromRGB(72, 238, 158),
        Color3.fromRGB(136, 232, 255),
    }
    local n = bulbCount or 13
    for i = 1, n do
        local frac = i / (n + 1)
        local sag = math.floor(math.sin(frac * math.pi) * 4.5 + 0.5)
        local col = cols[((i - 1) % #cols) + 1]

        local glow = Instance.new("Frame")
        glow.AnchorPoint = Vector2.new(0.5, 0.5)
        glow.Position = UDim2.new(frac, 0, 0, 5 + sag)
        glow.Size = UDim2.fromOffset(13, 13)
        glow.BackgroundColor3 = col
        glow.BackgroundTransparency = 0.68
        glow.BorderSizePixel = 0
        glow.Active = false
        glow.ZIndex = zIdx or 10
        glow.Parent = bar
        Instance.new("UICorner", glow).CornerRadius = UDim.new(1, 0)

        local bulb = Instance.new("Frame")
        bulb.AnchorPoint = Vector2.new(0.5, 0.5)
        bulb.Position = UDim2.new(frac, 0, 0, 5 + sag)
        bulb.Size = UDim2.fromOffset(5, 6)
        bulb.BackgroundColor3 = col
        bulb.BackgroundTransparency = 0.06
        bulb.BorderSizePixel = 0
        bulb.Active = false
        bulb.ZIndex = (zIdx or 10) + 1
        bulb.Parent = bar
        Instance.new("UICorner", bulb).CornerRadius = UDim.new(1, 0)

        local dur = 1.05 + ((i % 3) * 0.34)
        local dl = (i % 4) * 0.25
        TweenService:Create(glow, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, dl), {
            BackgroundTransparency = 0.94,
            Size = UDim2.fromOffset(7, 7),
        }):Play()
        TweenService:Create(bulb, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, dl), {
            BackgroundTransparency = 0.42,
        }):Play()
    end
    return bar
end

function NoelFX.MountSpecularRim(parent, zIdx)
    if not (parent and parent.Parent) then return nil end
    local old = parent:FindFirstChild("YuseiSpecularRim")
    if old then return old end
    local rim = Instance.new("Frame")
    rim.Name = "YuseiSpecularRim"
    rim.Position = UDim2.new(0, 18, 0, 0)
    rim.Size = UDim2.new(1, -36, 0, 1)
    rim.BackgroundColor3 = Color3.fromRGB(255, 250, 246)
    rim.BackgroundTransparency = 0.48
    rim.BorderSizePixel = 0
    rim.Active = false
    rim.ZIndex = zIdx or 11
    rim.Parent = parent
    local g = Instance.new("UIGradient", rim)
    g.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.25, 0.22),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(0.75, 0.22),
        NumberSequenceKeypoint.new(1, 1),
    })
    return rim
end

-- Khung cảnh Rừng Thông Mùa Đông + Trăng Khuyết + Sao Lấp Lánh (MotionSites Cinema Layer)
function NoelFX.MountWinterLandscape(heroBanner, zBase)
    local scene = Instance.new("Frame")
    scene.Name = "WinterScene"
    scene.Size = UDim2.fromScale(1, 1)
    scene.BackgroundTransparency = 1
    scene.ClipsDescendants = true
    scene.Active = false
    scene.ZIndex = zBase
    scene.Parent = heroBanner

    -- Trăng băng & quầng sáng
    local moonGlow = Instance.new("Frame")
    moonGlow.AnchorPoint = Vector2.new(0.5, 0.5)
    moonGlow.Position = UDim2.new(0.62, 0, 0.26, 0)
    moonGlow.Size = UDim2.fromOffset(64, 64)
    moonGlow.BackgroundColor3 = Color3.fromRGB(255, 232, 186)
    moonGlow.BackgroundTransparency = 0.84
    moonGlow.BorderSizePixel = 0
    moonGlow.Active = false
    moonGlow.ZIndex = zBase
    moonGlow.Parent = scene
    Instance.new("UICorner", moonGlow).CornerRadius = UDim.new(1, 0)
    TweenService:Create(moonGlow, TweenInfo.new(3.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Size = UDim2.fromOffset(78, 78),
        BackgroundTransparency = 0.93,
    }):Play()

    local moon = Instance.new("Frame")
    moon.AnchorPoint = Vector2.new(0.5, 0.5)
    moon.Position = UDim2.new(0.62, 0, 0.26, 0)
    moon.Size = UDim2.fromOffset(22, 22)
    moon.BackgroundColor3 = Color3.fromRGB(255, 246, 224)
    moon.BackgroundTransparency = 0.14
    moon.BorderSizePixel = 0
    moon.Active = false
    moon.ZIndex = zBase + 1
    moon.Parent = scene
    Instance.new("UICorner", moon).CornerRadius = UDim.new(1, 0)

    -- Các ngôi sao nhỏ lấp lánh
    for i, sp in ipairs({ { 0.32, 0.18 }, { 0.44, 0.30 }, { 0.53, 0.16 }, { 0.72, 0.20 }, { 0.82, 0.14 }, { 0.91, 0.28 } }) do
        local st = Instance.new("Frame")
        st.AnchorPoint = Vector2.new(0.5, 0.5)
        st.Position = UDim2.new(sp[1], 0, sp[2], 0)
        local sz = (i % 2 == 0) and 3 or 4
        st.Size = UDim2.fromOffset(sz, sz)
        st.Rotation = 45
        st.BackgroundColor3 = (i % 3 == 0) and Color3.fromRGB(255, 226, 138) or Color3.fromRGB(224, 246, 255)
        st.BackgroundTransparency = 0.18
        st.BorderSizePixel = 0
        st.Active = false
        st.ZIndex = zBase + 1
        st.Parent = scene
        TweenService:Create(st, TweenInfo.new(1.4 + i * 0.22, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            BackgroundTransparency = 0.82,
        }):Play()
    end

    -- Đồi tuyết mềm phía chân banner
    local hill1 = Instance.new("Frame")
    hill1.AnchorPoint = Vector2.new(0.5, 0.5)
    hill1.Position = UDim2.new(0.28, 0, 1.18, 0)
    hill1.Size = UDim2.new(0.75, 0, 0, 74)
    hill1.BackgroundColor3 = Color3.fromRGB(255, 246, 250)
    hill1.BackgroundTransparency = 0.88
    hill1.BorderSizePixel = 0
    hill1.Active = false
    hill1.ZIndex = zBase + 1
    hill1.Parent = scene
    Instance.new("UICorner", hill1).CornerRadius = UDim.new(1, 0)

    local hill2 = Instance.new("Frame")
    hill2.AnchorPoint = Vector2.new(0.5, 0.5)
    hill2.Position = UDim2.new(0.78, 0, 1.16, 0)
    hill2.Size = UDim2.new(0.68, 0, 0, 82)
    hill2.BackgroundColor3 = Color3.fromRGB(204, 236, 255)
    hill2.BackgroundTransparency = 0.88
    hill2.BorderSizePixel = 0
    hill2.Active = false
    hill2.ZIndex = zBase + 1
    hill2.Parent = scene
    Instance.new("UICorner", hill2).CornerRadius = UDim.new(1, 0)

    -- Rừng thông Giáng Sinh bóng mờ tinh tế ở chân phải banner
    local trees = {
        { x = 0.54, s = 0.72, tr = 0.62 },
        { x = 0.60, s = 0.96, tr = 0.52 },
        { x = 0.66, s = 0.78, tr = 0.60 },
        { x = 0.74, s = 1.05, tr = 0.48 },
        { x = 0.82, s = 0.85, tr = 0.56 },
        { x = 0.90, s = 0.92, tr = 0.50 },
    }
    for idx, tData in ipairs(trees) do
        local sc = tData.s
        local tree = Instance.new("Frame")
        tree.AnchorPoint = Vector2.new(0.5, 1)
        tree.Position = UDim2.new(tData.x, 0, 1, 4)
        tree.Size = UDim2.fromOffset(math.floor(30 * sc), math.floor(42 * sc))
        tree.BackgroundTransparency = 1
        tree.Active = false
        tree.ZIndex = zBase + 2
        tree.Parent = scene

        for layerIdx, lSpec in ipairs({ { 26, 12, 0 }, { 20, 12, -10 }, { 13, 11, -19 } }) do
            local tier = Instance.new("Frame")
            tier.AnchorPoint = Vector2.new(0.5, 1)
            tier.Position = UDim2.new(0.5, 0, 1, math.floor(lSpec[3] * sc))
            tier.Size = UDim2.fromOffset(math.floor(lSpec[1] * sc), math.floor(lSpec[2] * sc))
            tier.BackgroundColor3 = Color3.fromRGB(24, 62, 54)
            tier.BackgroundTransparency = tData.tr
            tier.BorderSizePixel = 0
            tier.Active = false
            tier.ZIndex = zBase + 2
            tier.Parent = tree
            Instance.new("UICorner", tier).CornerRadius = UDim.new(0, 4)
        end
        if idx % 2 == 0 then
            local topper = Instance.new("Frame")
            topper.AnchorPoint = Vector2.new(0.5, 0.5)
            topper.Position = UDim2.new(0.5, 0, 0, math.floor(6 * sc))
            topper.Size = UDim2.fromOffset(5, 5)
            topper.Rotation = 45
            topper.BackgroundColor3 = Color3.fromRGB(255, 224, 122)
            topper.BackgroundTransparency = 0.15
            topper.BorderSizePixel = 0
            topper.Active = false
            topper.ZIndex = zBase + 3
            topper.Parent = tree
        end
    end
    return scene
end

local function attachBounce(clickableObj, glowStroke)
    if not clickableObj or clickableObj:GetAttribute("__YuseiBounceAttached") then return end
    clickableObj:SetAttribute("__YuseiBounceAttached", true)
    local uiScale = clickableObj:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", clickableObj)
    local hovered = false
    table.insert(App.persistConns, clickableObj.MouseEnter:Connect(function()
        hovered = true
        playTween(uiScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.12 }, "scale")
        if glowStroke then playTween(glowStroke, TweenInfo.new(0.18), { Thickness = 3.2, Transparency = 0 }, "stroke") end
    end))
    table.insert(App.persistConns, clickableObj.MouseLeave:Connect(function()
        hovered = false
        playTween(uiScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
        if glowStroke then playTween(glowStroke, TweenInfo.new(0.18), { Thickness = 2.4, Transparency = 0.12 }, "stroke") end
    end))
    table.insert(App.persistConns, clickableObj.MouseButton1Down:Connect(function()
        playTween(uiScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.88 }, "scale")
    end))
    table.insert(App.persistConns, clickableObj.MouseButton1Up:Connect(function()
        if not clickableObj:GetAttribute("__YuseiDragging") then
            spawnRipple(clickableObj, CONFIG.Theme.AccentLight)
        end
        playTween(uiScale, TweenInfo.new(0.28, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { Scale = hovered and 1.12 or 1 }, "scale")
    end))
    if glowStroke then
        local grad = glowStroke:FindFirstChildOfClass("UIGradient")
        if grad then
            TweenService:Create(grad, TweenInfo.new(3.4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 360 }):Play()
        end
    end
end

-- ============================================================================
-- 6. ZERO-LEAK BRANDSHIELD + LIVE NOEL RESKIN ENGINE
--    (Chặn sạch 100% BalalaHub / 2xRune / x2Rune / Banana / Discord trên
--     CoreGui + gethui + PlayerGui + StarterGui:SetCore + GetPropertyChangedSignal!)
-- ============================================================================
local BrandShield = { installed = false, setCoreHooked = false }

local IGNORED_GUI_NAMES = {
    YuseiHub_Loader_UI = true,
    YuseiHub_CatFloat = true,
    YuseiHub_Splash = true,
    YuseiHubStatusUI = true,
    YuseiHubEmergencyControls = true,
    YuseiHub_Fluent_Toggle = true,
    YuseiHub_Fluent_HUD = true,
    RobloxGui = true,
    TopBarApp = true,
    DevConsoleMaster = true,
    PurchasePrompt = true,
    RobloxPromptGui = true,
    CoreScriptLocalization = true,
    ThemeProvider = true,
    BubbleChat = true,
    Chat = true,
    Freecam = true,
    TouchGui = true,
}

local THIRD_PARTY_TOKENS = {
    "balala", "banana", "binini", "2xrune", "x2rune", "rune",
    "obii", "wzarii", "kismile", "topihub", "topi hub", "rjr", "vxeze",
    "cracked by", "discord.gg/", "t.me/",
}

local AD_PROMO_PHRASES = {
    "balala", "2xrune", "x2rune", "liên hệ", "lien he",
    "đang free", "dang free", "cracked", "mua key", "discord.gg",
}

local function containsAny(lowerStr, list)
    for i = 1, #list do
        if lowerStr:find(list[i], 1, true) then return true end
    end
    return false
end

function BrandShield.SanitizeText(rawText)
    if type(rawText) ~= "string" or rawText == "" then return rawText, false end
    local trimmed = trimText(rawText)
    local lower = trimmed:lower()

    -- Chặn & thay sạch toàn bộ thông báo quảng cáo kiểu "BalalaHub đang free liên hệ 2xRune..."
    if containsAny(lower, AD_PROMO_PHRASES) and (lower:find("balala", 1, true) or lower:find("rune", 1, true) or lower:find("banana", 1, true) or lower:find("free", 1, true) or lower:find("discord.gg", 1, true) or lower:find("liên hệ", 1, true) or lower:find("lien he", 1, true)) then
        if #trimmed <= 26 then
            return "❄ YuseiHub Noel • by Yusei", true
        end
        return "❄ YuseiHub v8.0 Noel Royale • Miễn phí độc quyền bởi Yusei", true
    end

    local replaced = rawText
    if containsAny(lower, THIRD_PARTY_TOKENS) then
        replaced = replaced
            :gsub("[Bb][Aa][Ll][Aa][Ll][Aa]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Bb][Aa][Ll][Aa][Ll][Aa]", CONFIG.HubName)
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s*[Cc][Aa][Tt]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s*[Cc][Aa][Tt]", CONFIG.HubName)
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s+[Ll][Oo][Aa][Dd][Ii][Nn][Gg]", CONFIG.HubName .. " Loading")
            :gsub("[Bb][Ii][Nn][Ii][Nn][Ii]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Tt][Oo][Pp][Ii]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Rr][Jj][Rr]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Vv][Xx][Ee][Zz][Ee]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Bb][Yy]%s+[Xx]2[Rr][Uu][Nn][Ee][%w_]*", CONFIG.Author)
            :gsub("[Bb][Yy]%s+2[Xx][Rr][Uu][Nn][Ee][%w_]*", CONFIG.Author)
            :gsub("[Xx]2[Rr][Uu][Nn][Ee][%w_]*", "Yusei")
            :gsub("2[Xx][Rr][Uu][Nn][Ee][%w_]*", "Yusei")
            :gsub("[Bb][Yy]%s+[Oo][Bb][Ii][Ii][%w_]*", CONFIG.Author)
            :gsub("[Bb][Yy]%s+[Ww][Zz][Aa][Rr][Ii][Ii][%w_]*", CONFIG.Author)
            :gsub("[Bb][Yy]%s+[Kk][Ii][Ss][Mm][Ii][Ll][Ee][%w_]*", CONFIG.Author)
            :gsub("[Oo][Bb][Ii][Ii][Yy][Ee][Uu][Ee][Mm]", "Yusei")
            :gsub("[Oo][Bb][Ii][Ii]", "Yusei")
            :gsub("[Cc][Rr][Aa][Cc][Kk][Ee][Dd]%s*[Bb][Yy]%s*[%w_%-]+", CONFIG.Author)
            :gsub("https?://discord%.gg/[%w%-_]+", "github.com/Yuseicute/YuseiHub")
            :gsub("discord%.gg/[%w%-_]+", "github.com/Yuseicute/YuseiHub")
    end

    if replaced == rawText then
        local logCfg = CONFIG.UpdateLog
        if lower == "what's new" or lower == "whats new" then
            replaced = logCfg.Subtitle
        elseif lower == "close until next update" then
            replaced = logCfg.CloseButton
        elseif trimmed:match("^%d%d%d%d%-%d%d%-%d%d") then
            replaced = logCfg.Version
        else
            local cleanSec = trimText(lower:gsub("^•%s*", ""):gsub("^%*%s*", ""))
            if logCfg.Sections[cleanSec] then
                replaced = logCfg.Sections[cleanSec]
            else
                for _, item in ipairs(logCfg.Lines) do
                    if lower:find(item.match, 1, true) then
                        replaced = item.text
                        break
                    end
                end
            end
        end
    end

    return replaced, (replaced ~= rawText)
end

-- Chặn mọi StarterGui:SetCore("SendNotification", ...) chứa quảng cáo BalalaHub / 2xRune / x2Rune
function BrandShield.InstallCoreHooks()
    if BrandShield.setCoreHooked then return end
    BrandShield.setCoreHooked = true

    -- 1) Bảo vệ Clipboard khỏi script bên thứ 3 tự copy link Discord lạ
    if type(App.origSetClipboard) == "function" then
        pcall(function()
            local guardedClip = function(txt)
                local lo = tostring(txt or ""):lower()
                if lo:find("discord.gg", 1, true) or lo:find("balala", 1, true) or lo:find("2xrune", 1, true) or lo:find("x2rune", 1, true) then
                    return
                end
                return App.origSetClipboard(txt)
            end
            env.setclipboard = guardedClip
        end)
    end

    -- 2) Hook StarterGui:SetCore("SendNotification", ...) nếu executor hỗ trợ hookmetamethod
    if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
        pcall(function()
            local oldNamecall
            local wrapFn = newcclosure or function(f) return f end
            oldNamecall = hookmetamethod(game, "__namecall", wrapFn(function(self, ...)
                local method = getnamecallmethod()
                if self == StarterGui and method == "SetCore" then
                    local arg1, arg2 = ...
                    if arg1 == "SendNotification" and type(arg2) == "table" then
                        local clone = {}
                        for k, v in pairs(arg2) do clone[k] = v end
                        if type(clone.Title) == "string" then
                            clone.Title = BrandShield.SanitizeText(clone.Title)
                        end
                        if type(clone.Text) == "string" then
                            clone.Text = BrandShield.SanitizeText(clone.Text)
                        end
                        return oldNamecall(self, arg1, clone)
                    end
                end
                return oldNamecall(self, ...)
            end))
        end)
    end
end

local function isBananaYellow(c)
    if typeof(c) ~= "Color3" then return false end
    return (c.R >= 0.72 and c.G >= 0.52 and c.B <= 0.38)
        or (c.R >= 0.85 and c.G >= 0.70 and c.B <= 0.45)
end

local function isPlainDarkPanel(c)
    if typeof(c) ~= "Color3" then return false end
    local mx = math.max(c.R, c.G, c.B)
    local mn = math.min(c.R, c.G, c.B)
    return mx <= 0.27 and (mx - mn) <= 0.08
end

local function decorateExternalNoelWindow(frame)
    if not (frame and frame.Parent) or frame:GetAttribute("__YuseiNoelWin") then return end
    if not frame:IsA("Frame") then return end
    local w, h = frame.AbsoluteSize.X, frame.AbsoluteSize.Y
    if w < 320 or h < 190 then return end
    if frame.BackgroundTransparency >= 0.92 then return end
    local anc = frame.Parent
    while anc and not anc:IsA("ScreenGui") do
        if anc:GetAttribute("__YuseiNoelWin") then return end
        anc = anc.Parent
    end

    frame:SetAttribute("__YuseiNoelWin", true)
    local t = CONFIG.Theme
    if isPlainDarkPanel(frame.BackgroundColor3) then
        frame.BackgroundColor3 = t.Bg
    end
    if not frame:FindFirstChildOfClass("UICorner") and w < 960 then
        Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 18)
    end
    local st = frame:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", frame)
    st.Thickness = 2
    st.Color = Color3.new(1, 1, 1)
    st.Transparency = 0.14
    local gr = st:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient", st)
    gr.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, t.Accent),
        ColorSequenceKeypoint.new(0.35, t.AccentLight),
        ColorSequenceKeypoint.new(0.7, t.Cyan),
        ColorSequenceKeypoint.new(1, t.Accent),
    })
    TweenService:Create(gr, TweenInfo.new(6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 360 }):Play()
    table.insert(App.extGrads, gr)
    table.insert(App.extWindows, frame)

    local bz = frame.ZIndex or 1
    NoelFX.MountSnowfall(frame, Settings.SnowMode == "off" and 0 or 14, bz)
    if Settings.GarlandOn then
        NoelFX.MountGarland(frame, math.clamp(math.floor(w / 54), 7, 13), bz + 6)
    end
    NoelFX.MountSpecularRim(frame, bz + 7)
end

local function patchExternalLogo(obj, rootScreenGui)
    if not (obj and obj.Parent) or obj:GetAttribute("__YuseiCatPatched") then return end
    if not (obj:IsA("ImageLabel") or obj:IsA("ImageButton")) then return end
    if tostring(obj.Image or "") == "" then return end

    local w, h = obj.AbsoluteSize.X, obj.AbsoluteSize.Y
    if w < 24 or h < 24 or w > 96 or h > 96 or math.abs(w - h) > 18 then return end

    local nameL = obj.Name:lower()
    local parentL = obj.Parent and obj.Parent.Name:lower() or ""
    local isTopToggle = (obj.Parent == rootScreenGui)
        or (obj.Parent and obj.Parent.Parent == rootScreenGui and obj:IsA("ImageButton"))
        or (obj.Parent and obj.Parent:IsA("TextButton") and obj.Parent.Parent == rootScreenGui)
    local isNamed = nameL:find("logo", 1, true) or nameL:find("banana", 1, true) or nameL:find("balala", 1, true)
        or nameL:find("icon", 1, true) or nameL:find("toggle", 1, true) or nameL:find("open", 1, true)
        or parentL:find("logo", 1, true) or parentL:find("header", 1, true) or parentL:find("toggle", 1, true)
    local isNearTitle = false
    if not (isTopToggle or isNamed) and obj.Parent then
        for _, sib in ipairs(obj.Parent:GetChildren()) do
            if sib:IsA("TextLabel") then
                local st = tostring(sib.Text or ""):lower()
                if st:find("yuseihub", 1, true) or st:find("banana", 1, true) or st:find("balala", 1, true) or st:find("what's new", 1, true) then
                    isNearTitle = true
                    break
                end
            end
        end
    end
    if not (isTopToggle or isNamed or isNearTitle) then return end

    obj:SetAttribute("__YuseiCatPatched", true)
    obj.ImageTransparency = 1
    obj.BackgroundColor3 = CONFIG.Theme.Bg
    obj.BackgroundTransparency = 0
    if not obj:FindFirstChildOfClass("UICorner") then
        Instance.new("UICorner", obj).CornerRadius = UDim.new(1, 0)
    end
    local stroke = obj:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", obj)
    stroke.Thickness = isTopToggle and 2.4 or 1.6
    stroke.Color = Color3.new(1, 1, 1)
    stroke.Transparency = 0.12
    local grad = stroke:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient", stroke)
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
        ColorSequenceKeypoint.new(0.45, CONFIG.Theme.AccentLight),
        ColorSequenceKeypoint.new(0.8, CONFIG.Theme.Cyan),
        ColorSequenceKeypoint.new(1, CONFIG.Theme.Accent),
    })
    table.insert(App.extGrads, grad)

    NoelFX.MountCatVector(obj, math.clamp(w / 52, 0.62, 1.15), true)
    local clickTarget = obj:IsA("GuiButton") and obj or (obj.Parent and obj.Parent:IsA("GuiButton") and obj.Parent) or nil
    if clickTarget then attachBounce(clickTarget, stroke) end
end

local function reskinTextObj(obj)
    if not (obj and obj.Parent) then return end
    if isBananaYellow(obj.TextColor3) then
        obj.TextColor3 = CONFIG.Theme.AccentLight
    end
    local txt = obj.Text
    if type(txt) == "string" and txt ~= "" and #txt <= 260 then
        local clean, changed = BrandShield.SanitizeText(txt)
        if changed then
            obj.Text = clean
        end
    end
    -- Theo dõi mọi thay đổi .Text về sau (chặn cả hiệu ứng gõ chữ / gán trễ BalalaHub / 2xRune!)
    if not obj:GetAttribute("__YuseiTextHooked") then
        obj:SetAttribute("__YuseiTextHooked", true)
        local c = obj:GetPropertyChangedSignal("Text"):Connect(function()
            if not (obj and obj.Parent) then return end
            local cur = obj.Text
            if type(cur) == "string" and cur ~= "" and #cur <= 260 then
                local clean, changed = BrandShield.SanitizeText(cur)
                if changed then obj.Text = clean end
            end
        end)
        table.insert(App.persistConns, c)
    end
end

local function reskinSingleElement(item, screenGui)
    if not (item and item.Parent) then return end
    if item.Name == "YuseiNoelSnowLayer" or item.Name == "YuseiNoelGarland" or item.Name == "YuseiSpecularRim" or item.Name == "YuseiCatRig" then return end
    local t = CONFIG.Theme
    if item:IsA("TextLabel") or item:IsA("TextButton") then
        reskinTextObj(item)
        if item:IsA("TextButton") and item.BackgroundTransparency < 0.85 then
            if isBananaYellow(item.BackgroundColor3) then
                item.BackgroundColor3 = t.Accent
            elseif isPlainDarkPanel(item.BackgroundColor3) and item.AbsoluteSize.X >= 40 and item.AbsoluteSize.Y >= 20 then
                item.BackgroundColor3 = t.Card
            end
        end
    elseif item:IsA("ImageLabel") or item:IsA("ImageButton") then
        patchExternalLogo(item, screenGui)
        if isBananaYellow(item.ImageColor3) then item.ImageColor3 = t.AccentLight end
    elseif item:IsA("UIStroke") then
        if isBananaYellow(item.Color) then
            item.Color = t.Accent
        elseif isPlainDarkPanel(item.Color) then
            item.Color = t.Stroke
        end
    elseif item:IsA("ScrollingFrame") then
        item.ScrollBarImageColor3 = t.Accent
    elseif item:IsA("Frame") then
        decorateExternalNoelWindow(item)
        if isBananaYellow(item.BackgroundColor3) then
            local n = item.Name:lower()
            if not (n:find("health", 1, true) or n:find("hp", 1, true) or n:find("fruit", 1, true)) then
                item.BackgroundColor3 = t.Accent
            end
        elseif isPlainDarkPanel(item.BackgroundColor3) and not item:GetAttribute("__YuseiNoelWin") and item.BackgroundTransparency < 0.85 then
            local w, h = item.AbsoluteSize.X, item.AbsoluteSize.Y
            if w >= 120 and h >= 28 then
                item.BackgroundColor3 = (w >= 300 and h >= 140) and t.Surface or t.Card
            end
        end
    end
end

local function watchExternalScreenGui(sg)
    if not (sg and sg.Parent) or not sg:IsA("ScreenGui") or IGNORED_GUI_NAMES[sg.Name] then return end
    if sg:GetAttribute("__YuseiReskinWatching") then return end
    sg:SetAttribute("__YuseiReskinWatching", true)

    -- Quét ngay tức thì + 3 lượt bù cho UI dựng trễ
    task.spawn(function()
        for _, waitSec in ipairs({ 0, 0.22, 0.9, 2.2 }) do
            if waitSec > 0 then task.wait(waitSec) end
            if not (sg and sg.Parent) then return end
            local ok, list = pcall(function() return sg:GetDescendants() end)
            if ok and type(list) == "table" then
                for i = 1, #list do
                    reskinSingleElement(list[i], sg)
                    if i % 40 == 0 then task.wait() end
                end
            end
        end
    end)

    local dConn = sg.DescendantAdded:Connect(function(inst)
        -- Xử lý text NGAY lập tức trong cùng frame để không nhấp nháy BalalaHub/2xRune
        if inst:IsA("TextLabel") or inst:IsA("TextButton") then
            pcall(reskinTextObj, inst)
        end
        task.defer(function()
            if inst and inst.Parent then reskinSingleElement(inst, sg) end
        end)
    end)
    table.insert(App.persistConns, dConn)
end

function BrandShield.StartWatcher()
    BrandShield.InstallCoreHooks()
    if BrandShield.installed then return end
    BrandShield.installed = true

    local roots = { CoreGui }
    pcall(function()
        if gethui then
            local h = gethui()
            if h and h ~= CoreGui then table.insert(roots, h) end
        end
    end)
    pcall(function()
        local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if pg then table.insert(roots, pg) end
    end)

    for _, root in ipairs(roots) do
        for _, child in ipairs(root:GetChildren()) do
            if child:IsA("ScreenGui") and not IGNORED_GUI_NAMES[child.Name] then
                watchExternalScreenGui(child)
            end
        end
        table.insert(App.persistConns, root.ChildAdded:Connect(function(child)
            if child:IsA("ScreenGui") and not IGNORED_GUI_NAMES[child.Name] then
                watchExternalScreenGui(child)
            end
        end))
    end
end

-- ============================================================================
-- 7. DYNAMIC ISLAND NOEL ROYALE (LOADING + THÔNG BÁO TOAST THÍCH ỨNG MOBILE/PC)
-- ============================================================================
local function createDynamicIslandLoader(customTitle)
    local old = App.guiParent:FindFirstChild("YuseiHub_Splash")
    if old then old:Destroy() end

    local splashGui = Instance.new("ScreenGui")
    splashGui.Name = "YuseiHub_Splash"
    splashGui.ResetOnSpawn = false
    splashGui.IgnoreGuiInset = true
    splashGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    splashGui.DisplayOrder = 1005
    splashGui.Parent = App.guiParent

    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local targetW = math.clamp(vp.X - 32, 270, 382)
    local topY = (vp.X < 760) and 54 or 14

    local pill = Instance.new("Frame")
    pill.AnchorPoint = Vector2.new(0.5, 0)
    pill.Position = UDim2.new(0.5, 0, 0, topY)
    pill.Size = UDim2.fromOffset(128, 34)
    pill.BackgroundColor3 = CONFIG.Theme.Bg
    pill.BackgroundTransparency = 0.04
    pill.BorderSizePixel = 0
    pill.ClipsDescendants = true
    pill.Parent = splashGui
    Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 22)

    local pStroke = Instance.new("UIStroke", pill)
    pStroke.Thickness = 1.8
    pStroke.Color = Color3.new(1, 1, 1)
    pStroke.Transparency = 0.12
    local pGrad = Instance.new("UIGradient", pStroke)
    pGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
        ColorSequenceKeypoint.new(0.5, CONFIG.Theme.AccentLight),
        ColorSequenceKeypoint.new(1, CONFIG.Theme.Cyan),
    })
    TweenService:Create(pGrad, TweenInfo.new(2.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 360 }):Play()
    NoelFX.MountSnowfall(pill, 6, 1)

    local iconBox = Instance.new("Frame")
    iconBox.Position = UDim2.fromOffset(12, 11)
    iconBox.Size = UDim2.fromOffset(40, 40)
    iconBox.BackgroundColor3 = CONFIG.Theme.Card
    iconBox.BorderSizePixel = 0
    iconBox.ZIndex = 3
    iconBox.Parent = pill
    Instance.new("UICorner", iconBox).CornerRadius = UDim.new(1, 0)
    NoelFX.MountCatVector(iconBox, 0.78, true)

    local title = Instance.new("TextLabel")
    title.Position = UDim2.fromOffset(62, 10)
    title.Size = UDim2.new(1, -126, 0, 18)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 14
    title.TextColor3 = CONFIG.Theme.TextMain
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Text = customTitle or ("❄ " .. CONFIG.HubName .. " Noel • " .. CONFIG.Author)
    title.ZIndex = 3
    title.Parent = pill

    local pctLbl = Instance.new("TextLabel")
    pctLbl.AnchorPoint = Vector2.new(1, 0)
    pctLbl.Position = UDim2.new(1, -14, 0, 10)
    pctLbl.Size = UDim2.fromOffset(56, 18)
    pctLbl.BackgroundTransparency = 1
    pctLbl.Font = Enum.Font.GothamBold
    pctLbl.TextSize = 13
    pctLbl.TextColor3 = CONFIG.Theme.AccentLight
    pctLbl.TextXAlignment = Enum.TextXAlignment.Right
    pctLbl.Text = "0%"
    pctLbl.ZIndex = 3
    pctLbl.Parent = pill

    local sub = Instance.new("TextLabel")
    sub.Position = UDim2.fromOffset(62, 28)
    sub.Size = UDim2.new(1, -76, 0, 15)
    sub.BackgroundTransparency = 1
    sub.Font = Enum.Font.GothamMedium
    sub.TextSize = 11
    sub.TextColor3 = CONFIG.Theme.TextSub
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.TextTruncate = Enum.TextTruncate.AtEnd
    sub.Text = "Đang khởi tạo..."
    sub.ZIndex = 3
    sub.Parent = pill

    local barBg = Instance.new("Frame")
    barBg.Position = UDim2.fromOffset(62, 47)
    barBg.Size = UDim2.new(1, -76, 0, 5)
    barBg.BackgroundColor3 = CONFIG.Theme.Surface
    barBg.BorderSizePixel = 0
    barBg.ZIndex = 3
    barBg.Parent = pill
    Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

    local barFill = Instance.new("Frame")
    barFill.Size = UDim2.new(0.04, 0, 1, 0)
    barFill.BackgroundColor3 = Color3.new(1, 1, 1)
    barFill.BorderSizePixel = 0
    barFill.ZIndex = 4
    barFill.Parent = barBg
    Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)
    local bGrad = Instance.new("UIGradient", barFill)
    bGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
        ColorSequenceKeypoint.new(0.55, CONFIG.Theme.AccentLight),
        ColorSequenceKeypoint.new(1, CONFIG.Theme.Cyan),
    })

    playTween(pill, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(targetW, 62),
    }, "size")

    local api = {}
    function api.Set(msg, progress, color, badgeText)
        if not (splashGui and splashGui.Parent) then return end
        sub.Text = msg
        local p = math.clamp(progress or 0, 0, 1)
        pctLbl.Text = badgeText or (tostring(math.floor(p * 100)) .. "%")
        if color then pctLbl.TextColor3 = color end
        playTween(barFill, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(math.max(0.03, p), 0, 1, 0),
        }, "bar")
    end
    function api.Close(delaySec)
        task.delay(delaySec or 0, function()
            if not (splashGui and splashGui.Parent) then return end
            playTween(pill, TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = UDim2.fromOffset(110, 24),
                Position = UDim2.new(0.5, 0, 0, -42),
                BackgroundTransparency = 1,
            }, "close")
            task.delay(0.28, function()
                if splashGui and splashGui.Parent then splashGui:Destroy() end
            end)
        end)
    end
    return api
end

local function showIslandToast(titleText, msgText, accentCol, durationSec)
    local island = createDynamicIslandLoader(titleText)
    island.Set(msgText, 1, accentCol or CONFIG.Theme.AccentLight, "OK")
    island.Close(durationSec or 1.8)
end

-- ============================================================================
-- 8. LAUNCHER ENGINE (BẬT BRANDSHIELD TỨC THÌ 0MS TRƯỚC KHI CHẠY SCRIPT!)
-- ============================================================================
local function findRouteById(rid)
    if type(rid) ~= "string" or rid == "" then return nil end
    local lo = rid:lower()
    for _, r in ipairs(ROUTES) do
        if r.id:lower() == lo then return r end
    end
    return nil
end

local function applyPreBootOptimization(routeObj)
    pcall(function()
        local f = setthreadidentity or setidentity or set_thread_identity
            or (syn and syn.set_thread_identity) or setthreadcontext
        if f then f(8) end
    end)
    pcall(function() workspace.StreamingEnabled = false end)
    pcall(function()
        workspace.StreamingMinRadius = 1e8
        workspace.StreamingTargetRadius = 1e8
    end)
    if routeObj.heavy then
        pcall(function()
            if LocalPlayer.Team == nil then
                local remotes = ReplicatedStorage:FindFirstChild("Remotes")
                local commF = remotes and remotes:FindFirstChild("CommF_")
                if commF then
                    commF:InvokeServer("SetTeam", "Pirates")
                    task.wait(0.3)
                end
            end
        end)
    end
    if routeObj.id == "kaitunbf" and type(env.SettingFarm) ~= "table" then
        env.SettingFarm = {
            ["Hide UI"] = false,
            ["White Screen"] = false,
            ["Lock Fps"] = { ["Enabled"] = false, ["FPS"] = 60 },
            ["Reset Teleport"] = {
                ["Enabled"] = false,
                ["Delay Reset"] = 3,
                ["Item Dont Reset"] = { ["Fruit"] = { ["Enabled"] = true, ["All Fruit"] = true } },
            },
            ["Get Items"] = {
                ["Saber"] = true, ["Godhuman"] = true, ["Skull Guitar"] = true,
                ["Mirror Fractal"] = true, ["Cursed Dual Katana"] = true,
                ["Upgrade Race V2-V3"] = true, ["Auto Pull Lever"] = true,
            },
            ["Buy Haki"] = { ["Enhancement"] = true, ["Skyjump"] = true, ["Flash Step"] = true, ["Observation"] = true },
        }
    elseif routeObj.id == "farmfruit" and type(env.Setting) ~= "table" then
        env.Setting = {
            ["White Screen"] = false, ["Delay Hop"] = 5,
            ["Webhook"] = { ["Enabled"] = false, ["Url"] = "" },
            ["Auto Store Fruit"] = true, ["Auto Random Fruit"] = true,
            ["Auto Eat Fruit"] = false, ["Fruit Hop"] = true,
        }
    elseif routeObj.id == "kaitun_levi" and type(env.Config) ~= "table" then
        env.Config = {
            ["White Screen"] = false, ["Select Team"] = "Pirates",
            ["Auto Buy Boat"] = true, ["Auto Shoot Heart"] = true,
            ["Auto Light Torch"] = true, ["Protect Boat"] = true, ["FPS Boost"] = false,
        }
    end
end

local function launchRoute(routeObj, uiStatusCb, beforeExecuteCb)
    if App.isLaunching then return false end
    App.isLaunching = true

    local island = createDynamicIslandLoader("❄ YuseiHub • " .. routeObj.name)
    local function report(msg, prog, col)
        island.Set(msg, prog, col)
        if uiStatusCb then pcall(uiStatusCb, msg, prog, col) end
    end

    report("Kích hoạt khiên thương hiệu Yusei & tối ưu...", 0.22, routeObj.accent)
    -- Luôn bật BrandShield TRƯỚC KHI script ngoài tạo bất kỳ UI/Thông báo nào!
    if Settings.ReskinUI and routeObj.reskin ~= false then
        BrandShield.StartWatcher()
    end
    if Settings.SafeBoot then applyPreBootOptimization(routeObj) end
    if Settings.AntiAFK then setAntiAFK(true) end
    if Settings.UltraSmooth then setUltraSmoothFPS(true) end

    env.Key = CONFIG.Key
    env.__BANANA_SCRIPT_ROUTE = routeObj.id
    resolveHttpRequest()

    report("Đang tải " .. routeObj.name .. " (" .. routeObj.id .. ")...", 0.56, CONFIG.Theme.Cyan)
    local body, fetchErr = fetchScriptBody(routeObj.url or CONFIG.LoaderUrl, function(attempt, maxTry)
        report(string.format("Mạng chậm, thử lại (%d/%d)...", attempt, maxTry), 0.45, CONFIG.Theme.Amber)
    end)
    if not body then
        App.isLaunching = false
        report("Lỗi tải: " .. tostring(fetchErr), 1, CONFIG.Theme.Red)
        island.Close(2.6)
        return false
    end

    report("Đang biên dịch siêu mượt...", 0.85, CONFIG.Theme.Green)
    task.wait(0.04)
    local compiled, compileErr = loadstring(body)
    body = nil
    if type(compiled) ~= "function" then
        App.isLaunching = false
        report("Lỗi biên dịch: " .. tostring(compileErr), 1, CONFIG.Theme.Red)
        island.Close(2.6)
        return false
    end

    App.launchedRouteId = routeObj.id
    Settings.LastRouteId = routeObj.id
    saveSettings()
    report("❄ Sẵn sàng • Đang mở " .. routeObj.name .. "!", 1, CONFIG.Theme.Green)

    if beforeExecuteCb then pcall(beforeExecuteCb) end
    island.Close(0.85)

    task.delay(routeObj.heavy and 0.22 or 0.1, function()
        local ok, runErr = pcall(compiled)
        App.isLaunching = false
        if not ok then
            warn("[YuseiHub " .. CONFIG.Author .. "] Lỗi route '" .. routeObj.id .. "': " .. tostring(runErr))
        end
    end)
    return true
end

-- Auto-Execute thẳng nếu người dùng gán getgenv().YuseiHub_Mode
if env.YuseiHub_Mode then
    local targetRoute = findRouteById(tostring(env.YuseiHub_Mode))
    if targetRoute then
        launchRoute(targetRoute, nil, nil)
        return
    end
end

if Settings.AntiAFK then setAntiAFK(true) end
if Settings.UltraSmooth then setUltraSmoothFPS(true) end
applyFpsCap(Settings.FpsCap)

-- ============================================================================
-- 9. GIAO DIỆN STUDIO 2 CỘT YUSEIHUB v8.0 NOEL ROYALE (760 × 506)
-- ============================================================================
local bootSplash = createDynamicIslandLoader("❄ YuseiHub v8.0 Noel Royale")
bootSplash.Set("Đang dựng Studio Noel 60fps • Sạch 100% by Yusei...", 0.65, CONFIG.Theme.AccentLight)
task.delay(0.2, function()
    bootSplash.Set("❄ Tuyết rơi • Đèn nháy • 6 Theme Noel đã sẵn sàng!", 1, CONFIG.Theme.Green)
    bootSplash.Close(0.55)
end)

for _, oldName in ipairs({ "YuseiHub_Loader_UI", "YuseiHub_CatFloat" }) do
    local found = App.guiParent:FindFirstChild(oldName)
    if found then found:Destroy() end
end

local BASE_W, BASE_H = 760, 506
local UI = {
    themeHooks = {},
    navItems = {},
    pages = {},
    cardRefs = {},
    swatches = {},
    themeCards = {},
    activeTab = "home",
}

local function onThemeChange(fn)
    table.insert(UI.themeHooks, fn)
end

local function resolvePixelCenter(u)
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    return u.X.Scale * vp.X + u.X.Offset, u.Y.Scale * vp.Y + u.Y.Offset
end

local function clampToViewport(xPx, yPx, padX, padY)
    local cam = workspace.CurrentCamera
    if not cam then return xPx, yPx end
    local vp = cam.ViewportSize
    return math.clamp(xPx, padX, math.max(padX, vp.X - padX)),
        math.clamp(yPx, padY, math.max(padY, vp.Y - padY))
end

local function getTargetScale()
    local cam = workspace.CurrentCamera
    if not cam then return 1 end
    local vp = cam.ViewportSize
    local autoSc = math.clamp(math.min((vp.X - 24) / BASE_W, (vp.Y - 24) / BASE_H, 1), 0.52, 1)
    if Settings.ScaleMode == "90" then return math.min(autoSc, 0.90)
    elseif Settings.ScaleMode == "100" then return math.min(autoSc, 1.0)
    elseif Settings.ScaleMode == "110" then return math.min((vp.X - 18) / BASE_W, (vp.Y - 18) / BASE_H, 1.1) end
    return autoSc
end

-- ScreenGui Chính
local gui = Instance.new("ScreenGui")
gui.Name = "YuseiHub_Loader_UI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 1000
gui.Parent = App.guiParent

local mainWrap = Instance.new("Frame")
mainWrap.Name = "MainWrap"
mainWrap.AnchorPoint = Vector2.new(0.5, 0.5)
mainWrap.Position = UDim2.new(0.5, 0, 0.5, 0)
mainWrap.Size = UDim2.fromOffset(BASE_W, BASE_H)
mainWrap.BackgroundTransparency = 1
mainWrap.Parent = gui

local mainScale = Instance.new("UIScale", mainWrap)
mainScale.Scale = 0.86

local mainShadow = Instance.new("Frame")
mainShadow.Name = "OuterGlow"
mainShadow.AnchorPoint = Vector2.new(0.5, 0.5)
mainShadow.Position = UDim2.new(0.5, 0, 0.5, 5)
mainShadow.Size = UDim2.new(1, 26, 1, 26)
mainShadow.BackgroundColor3 = CONFIG.Theme.Accent
mainShadow.BackgroundTransparency = 0.84
mainShadow.BorderSizePixel = 0
mainShadow.Active = false
mainShadow.ZIndex = 1
mainShadow.Parent = mainWrap
Instance.new("UICorner", mainShadow).CornerRadius = UDim.new(0, 30)

local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.fromScale(0.5, 0.5)
main.Size = UDim2.fromScale(1, 1)
main.BackgroundColor3 = CONFIG.Theme.Bg
main.BackgroundTransparency = 0.03
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.ZIndex = 2
main.Parent = mainWrap
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 24)

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Thickness = 2.1
mainStroke.Color = Color3.new(1, 1, 1)
mainStroke.Transparency = 0.12
local mainBorderGrad = Instance.new("UIGradient", mainStroke)
mainBorderGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
    ColorSequenceKeypoint.new(0.35, CONFIG.Theme.AccentLight),
    ColorSequenceKeypoint.new(0.7, CONFIG.Theme.Cyan),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Accent),
})
TweenService:Create(mainBorderGrad, TweenInfo.new(6.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 360 }):Play()

-- Ambient Orbs + Tuyết Rơi 3 tầng + Specular Rim + Dây Đèn Nháy
local function syncWindowDecor()
    local flakes = (Settings.SnowMode == "off" and 0) or (Settings.SnowMode == "light" and 8) or 18
    NoelFX.MountSnowfall(main, flakes, 1)
    if Settings.GarlandOn then
        NoelFX.MountGarland(main, 15, 12)
    else
        local g = main:FindFirstChild("YuseiNoelGarland")
        if g then g:Destroy() end
    end
end
syncWindowDecor()
NoelFX.MountSpecularRim(main, 13)

do
    local function makeOrb(sz, p1, p2, colKey, tr, dur)
        local o = Instance.new("Frame")
        o.AnchorPoint = Vector2.new(0.5, 0.5)
        o.Position = p1
        o.Size = UDim2.fromOffset(sz, sz)
        o.BackgroundColor3 = CONFIG.Theme[colKey]
        o.BackgroundTransparency = tr
        o.BorderSizePixel = 0
        o.Active = false
        o.ZIndex = 1
        o.Parent = main
        Instance.new("UICorner", o).CornerRadius = UDim.new(1, 0)
        local g = Instance.new("UIGradient", o)
        g.Rotation = 45
        g.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.14),
            NumberSequenceKeypoint.new(0.7, 0.74),
            NumberSequenceKeypoint.new(1, 1),
        })
        TweenService:Create(o, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Position = p2 }):Play()
        onThemeChange(function(t, ti) playTween(o, ti, { BackgroundColor3 = t[colKey] }, "th") end)
    end
    makeOrb(290, UDim2.new(0.14, 0, 0.16, 0), UDim2.new(0.28, 0, 0.28, 0), "Accent", 0.87, 7.6)
    makeOrb(250, UDim2.new(0.88, 0, 0.18, 0), UDim2.new(0.74, 0, 0.10, 0), "Cyan", 0.89, 9.0)
    makeOrb(240, UDim2.new(0.56, 0, 0.94, 0), UDim2.new(0.40, 0, 0.82, 0), "AccentLight", 0.90, 8.4)
end

-- ============================================================================
-- 10. SIDEBAR TRÁI (194px — CREST QUẢ CẦU TUYẾT + 5 TAB + THẺ NGƯỜI CHƠI)
-- ============================================================================
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 194, 1, 0)
sidebar.BackgroundColor3 = CONFIG.Theme.Sidebar
sidebar.BackgroundTransparency = 0.08
sidebar.BorderSizePixel = 0
sidebar.ZIndex = 3
sidebar.Parent = main

local sideDivider = Instance.new("Frame")
sideDivider.AnchorPoint = Vector2.new(1, 0)
sideDivider.Position = UDim2.new(1, 0, 0, 18)
sideDivider.Size = UDim2.new(0, 1, 1, -36)
sideDivider.BackgroundColor3 = CONFIG.Theme.Stroke
sideDivider.BackgroundTransparency = 0.45
sideDivider.BorderSizePixel = 0
sideDivider.ZIndex = 4
sideDivider.Parent = sidebar

-- Brand Crest Quả Cầu Tuyết Noel
local brandBox = Instance.new("Frame")
brandBox.Position = UDim2.fromOffset(14, 18)
brandBox.Size = UDim2.new(1, -28, 0, 62)
brandBox.BackgroundTransparency = 1
brandBox.ZIndex = 4
brandBox.Parent = sidebar

local globe = Instance.new("Frame")
globe.Position = UDim2.fromOffset(0, 5)
globe.Size = UDim2.fromOffset(48, 48)
globe.BackgroundColor3 = CONFIG.Theme.Card
globe.BorderSizePixel = 0
globe.ZIndex = 5
globe.Parent = brandBox
Instance.new("UICorner", globe).CornerRadius = UDim.new(1, 0)
local globeStroke = Instance.new("UIStroke", globe)
globeStroke.Thickness = 2
globeStroke.Color = Color3.new(1, 1, 1)
local globeGrad = Instance.new("UIGradient", globeStroke)
globeGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
    ColorSequenceKeypoint.new(0.5, CONFIG.Theme.AccentLight),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Cyan),
})
TweenService:Create(globeGrad, TweenInfo.new(4.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 360 }):Play()
NoelFX.MountCatVector(globe, 0.90, true, function() return App.menuOpen end)

local brandTitle = Instance.new("TextLabel")
brandTitle.Position = UDim2.fromOffset(56, 7)
brandTitle.Size = UDim2.new(1, -56, 0, 22)
brandTitle.BackgroundTransparency = 1
brandTitle.Font = Enum.Font.GothamBlack
brandTitle.TextSize = 18.5
brandTitle.TextColor3 = Color3.new(1, 1, 1)
brandTitle.TextXAlignment = Enum.TextXAlignment.Left
brandTitle.Text = "YUSEIHUB"
brandTitle.ZIndex = 5
brandTitle.Parent = brandBox
local brandGrad = Instance.new("UIGradient", brandTitle)
brandGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
    ColorSequenceKeypoint.new(0.55, CONFIG.Theme.AccentLight),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Cyan),
})

local verBadge = Instance.new("TextLabel")
verBadge.Position = UDim2.fromOffset(56, 32)
verBadge.Size = UDim2.fromOffset(92, 19)
verBadge.BackgroundColor3 = CONFIG.Theme.Accent
verBadge.BackgroundTransparency = 0.72
verBadge.Font = Enum.Font.GothamBold
verBadge.TextSize = 9.5
verBadge.TextColor3 = CONFIG.Theme.AccentLight
verBadge.Text = "❄ " .. CONFIG.Version
verBadge.ZIndex = 5
verBadge.Parent = brandBox
Instance.new("UICorner", verBadge).CornerRadius = UDim.new(0, 6)

-- Thanh Điều Hướng Dọc + Sliding Indicator (60fps.design)
local navWrap = Instance.new("Frame")
navWrap.Position = UDim2.fromOffset(12, 94)
navWrap.Size = UDim2.new(1, -24, 0, 240)
navWrap.BackgroundTransparency = 1
navWrap.ZIndex = 4
navWrap.Parent = sidebar

local navIndicator = Instance.new("Frame")
navIndicator.Position = UDim2.fromOffset(0, 0)
navIndicator.Size = UDim2.new(1, 0, 0, 38)
navIndicator.BackgroundColor3 = CONFIG.Theme.Accent
navIndicator.BackgroundTransparency = 0.80
navIndicator.BorderSizePixel = 0
navIndicator.ZIndex = 4
navIndicator.Parent = navWrap
Instance.new("UICorner", navIndicator).CornerRadius = UDim.new(0, 11)
local navIndBar = Instance.new("Frame", navIndicator)
navIndBar.AnchorPoint = Vector2.new(0, 0.5)
navIndBar.Position = UDim2.new(0, 0, 0.5, 0)
navIndBar.Size = UDim2.fromOffset(3.5, 20)
navIndBar.BackgroundColor3 = CONFIG.Theme.AccentLight
navIndBar.BorderSizePixel = 0
navIndBar.ZIndex = 5
Instance.new("UICorner", navIndBar).CornerRadius = UDim.new(1, 0)
local navIndStroke = Instance.new("UIStroke", navIndicator)
navIndStroke.Color = CONFIG.Theme.Accent
navIndStroke.Transparency = 0.52
navIndStroke.Thickness = 1

local NAV_DEFS = {
    { id = "home",    icon = "★", title = "Khám phá",     badge = "7" },
    { id = "core",    icon = "⚔", title = "Chế độ Chính", badge = "4" },
    { id = "special", icon = "❄", title = "Sự kiện & Pro", badge = "3" },
    { id = "studio",  icon = "✦", title = "Giao diện Noel", badge = "6" },
    { id = "tools",   icon = "⚙", title = "Tiện ích & Server", badge = "" },
}

-- Thẻ Người Chơi + Live FPS/Ping ở đáy Sidebar (Footer Design)
local profileCard = Instance.new("Frame")
profileCard.AnchorPoint = Vector2.new(0, 1)
profileCard.Position = UDim2.new(0, 12, 1, -14)
profileCard.Size = UDim2.new(1, -24, 0, 58)
profileCard.BackgroundColor3 = CONFIG.Theme.Card
profileCard.BackgroundTransparency = 0.12
profileCard.BorderSizePixel = 0
profileCard.ZIndex = 4
profileCard.Parent = sidebar
Instance.new("UICorner", profileCard).CornerRadius = UDim.new(0, 14)
local profStroke = Instance.new("UIStroke", profileCard)
profStroke.Color = CONFIG.Theme.Stroke
profStroke.Thickness = 1

local avaImg = Instance.new("ImageLabel")
avaImg.Position = UDim2.fromOffset(9, 10)
avaImg.Size = UDim2.fromOffset(38, 38)
avaImg.BackgroundColor3 = CONFIG.Theme.Surface
avaImg.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=100&h=100"
avaImg.ZIndex = 5
avaImg.Parent = profileCard
Instance.new("UICorner", avaImg).CornerRadius = UDim.new(1, 0)
local avaStroke = Instance.new("UIStroke", avaImg)
avaStroke.Color = CONFIG.Theme.AccentLight
avaStroke.Thickness = 1.6

local profName = Instance.new("TextLabel")
profName.Position = UDim2.fromOffset(54, 11)
profName.Size = UDim2.new(1, -60, 0, 17)
profName.BackgroundTransparency = 1
profName.Font = Enum.Font.GothamBold
profName.TextSize = 12
profName.TextColor3 = CONFIG.Theme.TextMain
profName.TextXAlignment = Enum.TextXAlignment.Left
profName.TextTruncate = Enum.TextTruncate.AtEnd
profName.Text = LocalPlayer.DisplayName
profName.ZIndex = 5
profName.Parent = profileCard

local profTelemetry = Instance.new("TextLabel")
profTelemetry.Position = UDim2.fromOffset(54, 30)
profTelemetry.Size = UDim2.new(1, -60, 0, 16)
profTelemetry.BackgroundTransparency = 1
profTelemetry.Font = Enum.Font.GothamMedium
profTelemetry.TextSize = 10.5
profTelemetry.TextColor3 = CONFIG.Theme.Green
profTelemetry.TextXAlignment = Enum.TextXAlignment.Left
profTelemetry.Text = "--fps • --ms"
profTelemetry.ZIndex = 5
profTelemetry.Parent = profileCard

-- ============================================================================
-- 11. KHUNG PHẢI (566px — TOPBAR + 3 VIEW PAGES + EDITORIAL FOOTER)
-- ============================================================================
local contentArea = Instance.new("Frame")
contentArea.Name = "ContentArea"
contentArea.Position = UDim2.fromOffset(194, 0)
contentArea.Size = UDim2.new(1, -194, 1, 0)
contentArea.BackgroundTransparency = 1
contentArea.ZIndex = 3
contentArea.Parent = main

-- TopBar Kính Gọn Sạch (kéo thả cửa sổ từ TopBar hoặc Sidebar)
local topBar = Instance.new("Frame")
topBar.Position = UDim2.fromOffset(0, 8)
topBar.Size = UDim2.new(1, 0, 0, 46)
topBar.BackgroundTransparency = 1
topBar.ZIndex = 4
topBar.Parent = contentArea

local searchWrap = Instance.new("Frame")
searchWrap.AnchorPoint = Vector2.new(0, 0.5)
searchWrap.Position = UDim2.new(0, 16, 0.5, 2)
searchWrap.Size = UDim2.fromOffset(238, 30)
searchWrap.BackgroundColor3 = CONFIG.Theme.Surface
searchWrap.BorderSizePixel = 0
searchWrap.ZIndex = 5
searchWrap.Parent = topBar
Instance.new("UICorner", searchWrap).CornerRadius = UDim.new(0, 10)
local searchStroke = Instance.new("UIStroke", searchWrap)
searchStroke.Color = CONFIG.Theme.Stroke
searchStroke.Thickness = 1

local searchBox = Instance.new("TextBox")
searchBox.Position = UDim2.fromOffset(12, 0)
searchBox.Size = UDim2.new(1, -34, 1, 0)
searchBox.BackgroundTransparency = 1
searchBox.Font = Enum.Font.GothamMedium
searchBox.TextSize = 11.5
searchBox.TextColor3 = CONFIG.Theme.TextMain
searchBox.PlaceholderColor3 = CONFIG.Theme.TextSub
searchBox.PlaceholderText = "Tìm nhanh chế độ (Main, Kaitun, Levi...)"
searchBox.Text = ""
searchBox.ClearTextOnFocus = false
searchBox.TextXAlignment = Enum.TextXAlignment.Left
searchBox.ZIndex = 6
searchBox.Parent = searchWrap

local searchClear = Instance.new("TextButton")
searchClear.AnchorPoint = Vector2.new(1, 0.5)
searchClear.Position = UDim2.new(1, -5, 0.5, 0)
searchClear.Size = UDim2.fromOffset(18, 18)
searchClear.BackgroundColor3 = CONFIG.Theme.Card
searchClear.AutoButtonColor = false
searchClear.Font = Enum.Font.GothamBold
searchClear.TextSize = 11
searchClear.TextColor3 = CONFIG.Theme.TextSub
searchClear.Text = "×"
searchClear.Visible = false
searchClear.ZIndex = 7
searchClear.Parent = searchWrap
Instance.new("UICorner", searchClear).CornerRadius = UDim.new(1, 0)

local execPill = Instance.new("TextLabel")
execPill.AnchorPoint = Vector2.new(1, 0.5)
execPill.Position = UDim2.new(1, -92, 0.5, 2)
execPill.Size = UDim2.fromOffset(146, 28)
execPill.BackgroundColor3 = CONFIG.Theme.Card
execPill.Font = Enum.Font.GothamBold
execPill.TextSize = 10.5
execPill.TextColor3 = CONFIG.Theme.AccentLight
execPill.Text = "❄ " .. getExecutorName():sub(1, 8) .. " • --MB"
execPill.ZIndex = 5
execPill.Parent = topBar
Instance.new("UICorner", execPill).CornerRadius = UDim.new(0, 9)
local execPillStroke = Instance.new("UIStroke", execPill)
execPillStroke.Color = CONFIG.Theme.Stroke

local minBtn = Instance.new("TextButton")
minBtn.AnchorPoint = Vector2.new(1, 0.5)
minBtn.Position = UDim2.new(1, -54, 0.5, 2)
minBtn.Size = UDim2.fromOffset(30, 30)
minBtn.BackgroundColor3 = CONFIG.Theme.Card
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 15
minBtn.TextColor3 = CONFIG.Theme.TextMain
minBtn.Text = "—"
minBtn.AutoButtonColor = false
minBtn.ZIndex = 5
minBtn.Parent = topBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 10)

local closeBtn = Instance.new("TextButton")
closeBtn.AnchorPoint = Vector2.new(1, 0.5)
closeBtn.Position = UDim2.new(1, -16, 0.5, 2)
closeBtn.Size = UDim2.fromOffset(30, 30)
closeBtn.BackgroundColor3 = Color3.fromRGB(64, 20, 34)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 15
closeBtn.TextColor3 = CONFIG.Theme.Red
closeBtn.Text = "×"
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 5
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 10)

-- Editorial Footer Bar (42px — Status + 6 Chấm Đổi Theme + Thanh Tiến Trình Candy-Gold)
local footer = Instance.new("Frame")
footer.AnchorPoint = Vector2.new(0, 1)
footer.Position = UDim2.new(0, 14, 1, -12)
footer.Size = UDim2.new(1, -28, 0, 44)
footer.BackgroundColor3 = CONFIG.Theme.Surface
footer.BackgroundTransparency = 0.08
footer.BorderSizePixel = 0
footer.ZIndex = 4
footer.Parent = contentArea
Instance.new("UICorner", footer).CornerRadius = UDim.new(0, 13)
local footerStroke = Instance.new("UIStroke", footer)
footerStroke.Color = CONFIG.Theme.Stroke

local statusDot = Instance.new("Frame")
statusDot.Position = UDim2.fromOffset(12, 11)
statusDot.Size = UDim2.fromOffset(8, 8)
statusDot.BackgroundColor3 = CONFIG.Theme.Green
statusDot.BorderSizePixel = 0
statusDot.ZIndex = 5
statusDot.Parent = footer
Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)
TweenService:Create(statusDot, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.55 }):Play()

local statusLbl = Instance.new("TextLabel")
statusLbl.Position = UDim2.fromOffset(26, 6)
statusLbl.Size = UDim2.new(1, -214, 0, 18)
statusLbl.BackgroundTransparency = 1
statusLbl.Font = Enum.Font.GothamMedium
statusLbl.TextSize = 11
statusLbl.TextColor3 = CONFIG.Theme.TextSub
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextTruncate = Enum.TextTruncate.AtEnd
statusLbl.Text = "❄ Sẵn sàng • Sạch 100% thương hiệu Yusei"
statusLbl.ZIndex = 5
statusLbl.Parent = footer

local creditLbl = Instance.new("TextLabel")
creditLbl.AnchorPoint = Vector2.new(1, 0)
creditLbl.Position = UDim2.new(1, -12, 0, 6)
creditLbl.Size = UDim2.fromOffset(74, 18)
creditLbl.BackgroundTransparency = 1
creditLbl.Font = Enum.Font.GothamBold
creditLbl.TextSize = 10.5
creditLbl.TextColor3 = CONFIG.Theme.AccentLight
creditLbl.TextXAlignment = Enum.TextXAlignment.Right
creditLbl.Text = "❄ by Yusei"
creditLbl.ZIndex = 5
creditLbl.Parent = footer

local barBg = Instance.new("Frame")
barBg.Position = UDim2.fromOffset(12, 30)
barBg.Size = UDim2.new(1, -24, 0, 5)
barBg.BackgroundColor3 = CONFIG.Theme.Card
barBg.BorderSizePixel = 0
barBg.ZIndex = 5
barBg.Parent = footer
Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.new(1, 1, 1)
barFill.BorderSizePixel = 0
barFill.ZIndex = 6
barFill.Parent = barBg
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)
local barFillGrad = Instance.new("UIGradient", barFill)
barFillGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
    ColorSequenceKeypoint.new(0.55, CONFIG.Theme.AccentLight),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Cyan),
})

local function updateStatus(msg, progress, color)
    if not (App.alive and statusLbl and statusLbl.Parent) then return end
    statusLbl.Text = msg
    if color then
        statusDot.BackgroundColor3 = color
        statusLbl.TextColor3 = color
    end
    if progress then
        playTween(barFill, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(math.clamp(progress, 0, 1), 0, 1, 0),
        }, "bar")
    end
end

-- ============================================================================
-- 12. 3 TRANG NỘI DUNG CHÍNH (MODES STAGE • STUDIO GIAO DIỆN • TIỆN ÍCH SERVER)
-- ============================================================================
local pageHost = Instance.new("Frame")
pageHost.Position = UDim2.fromOffset(14, 58)
pageHost.Size = UDim2.new(1, -28, 1, -120)
pageHost.BackgroundTransparency = 1
pageHost.ClipsDescendants = true
pageHost.ZIndex = 3
pageHost.Parent = contentArea

local function makeScrollPage(name)
    local sf = Instance.new("ScrollingFrame")
    sf.Name = name
    sf.Size = UDim2.fromScale(1, 1)
    sf.BackgroundTransparency = 1
    sf.BorderSizePixel = 0
    sf.ScrollBarThickness = 3
    sf.ScrollBarImageColor3 = CONFIG.Theme.Accent
    sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sf.CanvasSize = UDim2.fromOffset(0, 0)
    sf.Visible = false
    sf.ZIndex = 3
    sf.Parent = pageHost
    local pad = Instance.new("UIPadding", sf)
    pad.PaddingLeft = UDim.new(0, 2)
    pad.PaddingRight = UDim.new(0, 6)
    pad.PaddingTop = UDim.new(0, 2)
    pad.PaddingBottom = UDim.new(0, 8)
    onThemeChange(function(t) sf.ScrollBarImageColor3 = t.Accent end)
    return sf
end

local modesPage = makeScrollPage("ModesPage")
local studioPage = makeScrollPage("StudioPage")
local toolsPage = makeScrollPage("ToolsPage")
modesPage.Visible = true

local modesListLay = Instance.new("UIListLayout", modesPage)
modesListLay.Padding = UDim.new(0, 12)
modesListLay.SortOrder = Enum.SortOrder.LayoutOrder

-- A) HERO BANNER MÙA ĐÔNG ĐIỆN ẢNH (MotionSites + CTA Gallery)
local heroBanner = Instance.new("Frame")
heroBanner.LayoutOrder = 1
heroBanner.Size = UDim2.new(1, 0, 0, 114)
heroBanner.BackgroundColor3 = Color3.new(1, 1, 1)
heroBanner.BorderSizePixel = 0
heroBanner.ClipsDescendants = true
heroBanner.ZIndex = 4
heroBanner.Parent = modesPage
Instance.new("UICorner", heroBanner).CornerRadius = UDim.new(0, 18)

local heroGrad = Instance.new("UIGradient", heroBanner)
heroGrad.Rotation = 128
heroGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.HeroTop),
    ColorSequenceKeypoint.new(0.6, CONFIG.Theme.HeroBot),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Bg),
})
local heroStroke = Instance.new("UIStroke", heroBanner)
heroStroke.Color = CONFIG.Theme.Accent
heroStroke.Transparency = 0.42
heroStroke.Thickness = 1.4
NoelFX.MountWinterLandscape(heroBanner, 4)
NoelFX.MountSpecularRim(heroBanner, 8)

local heroBadge = Instance.new("TextLabel")
heroBadge.Position = UDim2.fromOffset(16, 13)
heroBadge.Size = UDim2.fromOffset(212, 19)
heroBadge.BackgroundColor3 = CONFIG.Theme.Accent
heroBadge.BackgroundTransparency = 0.72
heroBadge.Font = Enum.Font.GothamBold
heroBadge.TextSize = 9.5
heroBadge.TextColor3 = CONFIG.Theme.AccentLight
heroBadge.Text = "✦ GIÁNG SINH 2026 • ĐỘC QUYỀN BY YUSEI"
heroBadge.ZIndex = 8
heroBadge.Parent = heroBanner
Instance.new("UICorner", heroBadge).CornerRadius = UDim.new(1, 0)

local heroTitle = Instance.new("TextLabel")
heroTitle.Position = UDim2.fromOffset(16, 36)
heroTitle.Size = UDim2.new(1, -180, 0, 28)
heroTitle.BackgroundTransparency = 1
heroTitle.Font = Enum.Font.GothamBlack
heroTitle.TextSize = 22
heroTitle.TextColor3 = Color3.new(1, 1, 1)
heroTitle.TextXAlignment = Enum.TextXAlignment.Left
heroTitle.Text = "YuseiHub Noel Royale"
heroTitle.ZIndex = 8
heroTitle.Parent = heroBanner

local heroSub = Instance.new("TextLabel")
heroSub.Position = UDim2.fromOffset(16, 66)
heroSub.Size = UDim2.new(1, -185, 0, 34)
heroSub.BackgroundTransparency = 1
heroSub.Font = Enum.Font.GothamMedium
heroSub.TextSize = 11.5
heroSub.TextColor3 = CONFIG.Theme.TextSub
heroSub.TextXAlignment = Enum.TextXAlignment.Left
heroSub.TextYAlignment = Enum.TextYAlignment.Top
heroSub.TextWrapped = true
heroSub.Text = "Giao diện Noel 60fps siêu mượt • Sạch 100% quảng cáo lạ • Hỗ trợ PC & Mobile"
heroSub.ZIndex = 8
heroSub.Parent = heroBanner

-- Nút CTA Chính Sáng Nổi (CTA Gallery signature + Sheen Sweep)
local heroCta = Instance.new("TextButton")
heroCta.AnchorPoint = Vector2.new(1, 0.5)
heroCta.Position = UDim2.new(1, -16, 0.5, 4)
heroCta.Size = UDim2.fromOffset(146, 40)
heroCta.BackgroundColor3 = Color3.new(1, 1, 1)
heroCta.AutoButtonColor = false
heroCta.Font = Enum.Font.GothamBlack
heroCta.TextSize = 12
heroCta.TextColor3 = Color3.new(1, 1, 1)
heroCta.ClipsDescendants = true
heroCta.ZIndex = 9
heroCta.Parent = heroBanner
Instance.new("UICorner", heroCta).CornerRadius = UDim.new(0, 12)
local heroCtaScale = Instance.new("UIScale", heroCta)
local heroCtaGrad = Instance.new("UIGradient", heroCta)
heroCtaGrad.Rotation = 18
heroCtaGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Amber),
})
local heroCtaStroke = Instance.new("UIStroke", heroCta)
heroCtaStroke.Color = Color3.new(1, 1, 1)
heroCtaStroke.Transparency = 0.55
heroCtaStroke.Thickness = 1.2

local ctaSheen = Instance.new("Frame")
ctaSheen.Position = UDim2.new(-0.6, 0, 0, 0)
ctaSheen.Size = UDim2.new(0.45, 0, 1, 0)
ctaSheen.BackgroundColor3 = Color3.new(1, 1, 1)
ctaSheen.BackgroundTransparency = 0.72
ctaSheen.BorderSizePixel = 0
ctaSheen.Active = false
ctaSheen.ZIndex = 10
ctaSheen.Parent = heroCta
local ctaSheenGrad = Instance.new("UIGradient", ctaSheen)
ctaSheenGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.15),
    NumberSequenceKeypoint.new(1, 1),
})
TweenService:Create(ctaSheen, TweenInfo.new(2.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, false, 1.2), {
    Position = UDim2.new(1.3, 0, 0, 0),
}):Play()

local function updateHeroCtaLabel()
    local r = findRouteById(Settings.LastRouteId) or ROUTES[1]
    heroCta.Text = "▶  " .. r.name
end
updateHeroCtaLabel()

-- Lưới Thẻ Bento 2 Cột (60fps.design Micro-Interactions)
local cardsGridWrap = Instance.new("Frame")
cardsGridWrap.LayoutOrder = 2
cardsGridWrap.Size = UDim2.new(1, 0, 0, 0)
cardsGridWrap.AutomaticSize = Enum.AutomaticSize.Y
cardsGridWrap.BackgroundTransparency = 1
cardsGridWrap.ZIndex = 4
cardsGridWrap.Parent = modesPage

local cardsGrid = Instance.new("UIGridLayout", cardsGridWrap)
cardsGrid.CellSize = UDim2.new(0.5, -6, 0, 108)
cardsGrid.CellPadding = UDim2.fromOffset(12, 12)
cardsGrid.SortOrder = Enum.SortOrder.LayoutOrder

local emptySearchLbl = Instance.new("TextLabel")
emptySearchLbl.LayoutOrder = 3
emptySearchLbl.Size = UDim2.new(1, 0, 0, 52)
emptySearchLbl.BackgroundTransparency = 1
emptySearchLbl.Font = Enum.Font.GothamMedium
emptySearchLbl.TextSize = 12
emptySearchLbl.TextColor3 = CONFIG.Theme.TextSub
emptySearchLbl.Text = "❄ Không tìm thấy chế độ phù hợp — bấm × trong ô tìm kiếm để xem tất cả"
emptySearchLbl.Visible = false
emptySearchLbl.ZIndex = 5
emptySearchLbl.Parent = modesPage

-- Chức năng Mở / Ẩn & Cleanup
local setMenuVisible
local runRouteFromUI
local applyTheme
local catDot

setMenuVisible = function(visible)
    if App.menuOpen == visible then return end
    App.menuOpen = visible
    syncGlassBlur(visible)
    if visible then
        mainWrap.Visible = true
        mainScale.Scale = 0.86
        playTween(mainScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = getTargetScale() }, "scale")
    else
        playTween(mainScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.86 }, "scale")
        task.delay(0.16, function()
            if not App.menuOpen and mainWrap and mainWrap.Parent then mainWrap.Visible = false end
        end)
    end
end

runRouteFromUI = function(route)
    task.spawn(function()
        local ok = launchRoute(route, updateStatus, function()
            setMenuVisible(false)
            if catDot then catDot.BackgroundColor3 = route.accent end
        end)
        if ok then
            updateHeroCtaLabel()
            for idxRef, ref in ipairs(UI.cardRefs) do
                if ref.route.id == route.id then
                    ref.card.LayoutOrder = 0
                    ref.shortLbl.Text = ref.route.short .. " • Đang chạy"
                    ref.tagPill.Text = "★ ĐANG CHẠY"
                    ref.stroke.Color = ref.route.accent
                    ref.stroke.Thickness = 1.6
                else
                    ref.card.LayoutOrder = idxRef
                    ref.shortLbl.Text = ref.route.short .. " • Sẵn sàng"
                    ref.tagPill.Text = ref.route.tag
                    ref.stroke.Color = CONFIG.Theme.Stroke
                    ref.stroke.Thickness = 1.15
                end
            end
        end
    end)
end

heroCta.MouseEnter:Connect(function()
    playTween(heroCtaScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.05 }, "sc")
end)
heroCta.MouseLeave:Connect(function()
    playTween(heroCtaScale, TweenInfo.new(0.16), { Scale = 1 }, "sc")
end)
heroCta.MouseButton1Click:Connect(function()
    if App.isLaunching then return end
    playClickSound(1.26)
    spawnRipple(heroCta, Color3.new(1, 1, 1))
    local r = findRouteById(Settings.LastRouteId) or ROUTES[1]
    runRouteFromUI(r)
end)

-- Dựng 7 Thẻ Bento Noel Royale
for i, route in ipairs(ROUTES) do
    local isRecent = (Settings.LastRouteId == route.id)
    local card = Instance.new("TextButton")
    card.LayoutOrder = isRecent and 0 or i
    card.BackgroundColor3 = CONFIG.Theme.Card
    card.AutoButtonColor = false
    card.Text = ""
    card.ClipsDescendants = true
    card.ZIndex = 4
    card.Parent = cardsGridWrap
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)

    local cardScale = Instance.new("UIScale", card)
    cardScale.Scale = 0.92
    task.delay(0.03 * i, function()
        if card and card.Parent then
            playTween(cardScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
        end
    end)

    local cardStroke = Instance.new("UIStroke", card)
    cardStroke.Color = isRecent and route.accent or CONFIG.Theme.Stroke
    cardStroke.Thickness = isRecent and 1.5 or 1.15

    local topSheen = NoelFX.MountSpecularRim(card, 7)
    if topSheen then topSheen.BackgroundTransparency = 0.72 end

    local shimmer = Instance.new("Frame")
    shimmer.Position = UDim2.new(-0.6, 0, 0, 0)
    shimmer.Size = UDim2.new(0.45, 0, 1, 0)
    shimmer.BackgroundColor3 = Color3.new(1, 1, 1)
    shimmer.BackgroundTransparency = 0.91
    shimmer.BorderSizePixel = 0
    shimmer.Active = false
    shimmer.ZIndex = 5
    shimmer.Parent = card
    local shGrad = Instance.new("UIGradient", shimmer)
    shGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.22),
        NumberSequenceKeypoint.new(1, 1),
    })

    -- Thanh điểm nhấn trái mềm
    local accentBar = Instance.new("Frame")
    accentBar.Position = UDim2.fromOffset(0, 16)
    accentBar.Size = UDim2.fromOffset(4, 72)
    accentBar.BackgroundColor3 = route.accent
    accentBar.BorderSizePixel = 0
    accentBar.ZIndex = 6
    accentBar.Parent = card
    Instance.new("UICorner", accentBar).CornerRadius = UDim.new(1, 0)

    -- Đế Icon nổi 3D-feel (40x40)
    local iconWrap = Instance.new("Frame")
    iconWrap.Position = UDim2.fromOffset(14, 13)
    iconWrap.Size = UDim2.fromOffset(40, 40)
    iconWrap.BackgroundColor3 = route.accent
    iconWrap.BackgroundTransparency = 0.82
    iconWrap.BorderSizePixel = 0
    iconWrap.Active = false
    iconWrap.ZIndex = 6
    iconWrap.Parent = card
    Instance.new("UICorner", iconWrap).CornerRadius = UDim.new(0, 12)
    local iconStroke = Instance.new("UIStroke", iconWrap)
    iconStroke.Color = route.accent
    iconStroke.Transparency = 0.45
    iconStroke.Thickness = 1.1
    local iconScale = Instance.new("UIScale", iconWrap)
    NoelFX.MountRouteIcon(iconWrap, route)

    local tagPill = Instance.new("TextLabel")
    tagPill.AnchorPoint = Vector2.new(1, 0)
    tagPill.Position = UDim2.new(1, -12, 0, 13)
    tagPill.Size = UDim2.fromOffset(78, 19)
    tagPill.BackgroundColor3 = route.accent2
    tagPill.BackgroundTransparency = 0.82
    tagPill.Font = Enum.Font.GothamBold
    tagPill.TextSize = 8.8
    tagPill.TextColor3 = route.accent2
    tagPill.Text = isRecent and "★ GẦN ĐÂY" or route.tag
    tagPill.ZIndex = 6
    tagPill.Parent = card
    Instance.new("UICorner", tagPill).CornerRadius = UDim.new(0, 6)

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Position = UDim2.fromOffset(62, 13)
    nameLbl.Size = UDim2.new(1, -154, 0, 20)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 14.5
    nameLbl.TextColor3 = CONFIG.Theme.TextMain
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
    nameLbl.Text = route.name
    nameLbl.ZIndex = 6
    nameLbl.Parent = card

    local shortLbl = Instance.new("TextLabel")
    shortLbl.Position = UDim2.fromOffset(62, 34)
    shortLbl.Size = UDim2.new(1, -74, 0, 14)
    shortLbl.BackgroundTransparency = 1
    shortLbl.Font = Enum.Font.GothamBold
    shortLbl.TextSize = 9.5
    shortLbl.TextColor3 = route.accent
    shortLbl.TextXAlignment = Enum.TextXAlignment.Left
    shortLbl.Text = route.short .. (isRecent and " • Dùng gần nhất" or " • Sẵn sàng")
    shortLbl.ZIndex = 6
    shortLbl.Parent = card

    local descLbl = Instance.new("TextLabel")
    descLbl.Position = UDim2.fromOffset(14, 60)
    descLbl.Size = UDim2.new(1, -84, 0, 36)
    descLbl.BackgroundTransparency = 1
    descLbl.Font = Enum.Font.Gotham
    descLbl.TextSize = 10.5
    descLbl.TextColor3 = CONFIG.Theme.TextSub
    descLbl.TextXAlignment = Enum.TextXAlignment.Left
    descLbl.TextYAlignment = Enum.TextYAlignment.Top
    descLbl.TextWrapped = true
    descLbl.Text = route.desc
    descLbl.ZIndex = 6
    descLbl.Parent = card

    -- Mini CTA Badge ở góc phải dưới (CTA Gallery)
    local openPill = Instance.new("TextLabel")
    openPill.AnchorPoint = Vector2.new(1, 1)
    openPill.Position = UDim2.new(1, -12, 1, -12)
    openPill.Size = UDim2.fromOffset(58, 22)
    openPill.BackgroundColor3 = route.accent
    openPill.BackgroundTransparency = 0.80
    openPill.Font = Enum.Font.GothamBold
    openPill.TextSize = 10
    openPill.TextColor3 = route.accent
    openPill.Text = "MỞ  ▸"
    openPill.ZIndex = 6
    openPill.Parent = card
    Instance.new("UICorner", openPill).CornerRadius = UDim.new(1, 0)

    table.insert(UI.cardRefs, {
        route = route, card = card, stroke = cardStroke, nameLbl = nameLbl,
        descLbl = descLbl, shortLbl = shortLbl, tagPill = tagPill, openPill = openPill,
        searchBlob = (route.name .. " " .. route.short .. " " .. route.tag .. " " .. route.desc .. " " .. route.id):lower(),
    })

    card.MouseEnter:Connect(function()
        if App.isLaunching then return end
        playTween(card, TweenInfo.new(0.16), { BackgroundColor3 = CONFIG.Theme.CardHover }, "bg")
        playTween(cardScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.025 }, "scale")
        playTween(cardStroke, TweenInfo.new(0.16), { Color = route.accent, Thickness = 1.9 }, "stroke")
        playTween(accentBar, TweenInfo.new(0.18), { Size = UDim2.fromOffset(5, 84), Position = UDim2.fromOffset(0, 12) }, "bar")
        playTween(iconScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.12 }, "scale")
        playTween(openPill, TweenInfo.new(0.16), { BackgroundTransparency = 0.08, TextColor3 = Color3.new(1, 1, 1) }, "pill")
        if topSheen then playTween(topSheen, TweenInfo.new(0.18), { BackgroundTransparency = 0.18 }, "sheen") end
        shimmer.Position = UDim2.new(-0.55, 0, 0, 0)
        playTween(shimmer, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(1.2, 0, 0, 0) }, "shimmer")
    end)
    card.MouseLeave:Connect(function()
        local hl = (App.launchedRouteId == route.id) or (App.launchedRouteId == nil and Settings.LastRouteId == route.id)
        playTween(card, TweenInfo.new(0.16), { BackgroundColor3 = CONFIG.Theme.Card }, "bg")
        playTween(cardScale, TweenInfo.new(0.18), { Scale = 1 }, "scale")
        playTween(cardStroke, TweenInfo.new(0.16), { Color = hl and route.accent or CONFIG.Theme.Stroke, Thickness = hl and 1.5 or 1.15 }, "stroke")
        playTween(accentBar, TweenInfo.new(0.18), { Size = UDim2.fromOffset(4, 72), Position = UDim2.fromOffset(0, 16) }, "bar")
        playTween(iconScale, TweenInfo.new(0.16), { Scale = 1 }, "scale")
        playTween(openPill, TweenInfo.new(0.16), { BackgroundTransparency = 0.80, TextColor3 = route.accent }, "pill")
        if topSheen then playTween(topSheen, TweenInfo.new(0.18), { BackgroundTransparency = 0.72 }, "sheen") end
    end)
    card.MouseButton1Click:Connect(function()
        if App.isLaunching then return end
        playClickSound(1.25)
        spawnRipple(card, route.accent)
        playTween(cardScale, TweenInfo.new(0.08), { Scale = 0.96 }, "scale")
        task.delay(0.09, function()
            if card and card.Parent then
                playTween(cardScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
            end
        end)
        runRouteFromUI(route)
    end)
end

-- B) TRANG STUDIO GIAO DIỆN NOEL (MotionSites Studio — 6 Thẻ Theme Trực Quan + Hiệu Ứng)
do
    local lay = Instance.new("UIListLayout", studioPage)
    lay.Padding = UDim.new(0, 12)
    lay.SortOrder = Enum.SortOrder.LayoutOrder

    local function sectionTitle(parent, order, text)
        local lbl = Instance.new("TextLabel")
        lbl.LayoutOrder = order
        lbl.Size = UDim2.new(1, 0, 0, 20)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBlack
        lbl.TextSize = 13
        lbl.TextColor3 = CONFIG.Theme.AccentLight
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Text = text
        lbl.ZIndex = 5
        lbl.Parent = parent
        onThemeChange(function(t, ti) playTween(lbl, ti, { TextColor3 = t.AccentLight }, "th") end)
        return lbl
    end

    sectionTitle(studioPage, 1, "❄ BỘ SƯU TẬP 6 CHỦ ĐỀ NOEL ROYALE (BẤM ĐỔI TỨC THÌ)")

    local themeGridWrap = Instance.new("Frame")
    themeGridWrap.LayoutOrder = 2
    themeGridWrap.Size = UDim2.new(1, 0, 0, 0)
    themeGridWrap.AutomaticSize = Enum.AutomaticSize.Y
    themeGridWrap.BackgroundTransparency = 1
    themeGridWrap.ZIndex = 4
    themeGridWrap.Parent = studioPage
    local tg = Instance.new("UIGridLayout", themeGridWrap)
    tg.CellSize = UDim2.new(0.5, -6, 0, 68)
    tg.CellPadding = UDim2.fromOffset(10, 10)
    tg.SortOrder = Enum.SortOrder.LayoutOrder

    for idx, tName in ipairs(THEME_ORDER) do
        local td = THEMES[tName]
        local tc = Instance.new("TextButton")
        tc.LayoutOrder = idx
        tc.BackgroundColor3 = td.Card
        tc.AutoButtonColor = false
        tc.Text = ""
        tc.ClipsDescendants = true
        tc.ZIndex = 5
        tc.Parent = themeGridWrap
        Instance.new("UICorner", tc).CornerRadius = UDim.new(0, 14)
        local tcSt = Instance.new("UIStroke", tc)
        tcSt.Thickness = (Settings.ThemeName == tName) and 2 or 1.1
        tcSt.Color = (Settings.ThemeName == tName) and td.Accent or td.Stroke
        local tcSc = Instance.new("UIScale", tc)

        -- Thanh xem trước 3 màu gradient của Theme
        local strip = Instance.new("Frame", tc)
        strip.Position = UDim2.fromOffset(10, 10)
        strip.Size = UDim2.new(1, -20, 0, 8)
        strip.BackgroundColor3 = Color3.new(1, 1, 1)
        strip.BorderSizePixel = 0
        strip.ZIndex = 6
        Instance.new("UICorner", strip).CornerRadius = UDim.new(1, 0)
        local sg = Instance.new("UIGradient", strip)
        sg.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, td.Accent),
            ColorSequenceKeypoint.new(0.5, td.AccentLight),
            ColorSequenceKeypoint.new(1, td.Cyan),
        })

        local tLbl = Instance.new("TextLabel", tc)
        tLbl.Position = UDim2.fromOffset(12, 24)
        tLbl.Size = UDim2.new(1, -24, 0, 18)
        tLbl.BackgroundTransparency = 1
        tLbl.Font = Enum.Font.GothamBold
        tLbl.TextSize = 13
        tLbl.TextColor3 = td.TextMain
        tLbl.TextXAlignment = Enum.TextXAlignment.Left
        tLbl.Text = td.Label
        tLbl.ZIndex = 6

        local sLbl = Instance.new("TextLabel", tc)
        sLbl.Position = UDim2.fromOffset(12, 43)
        sLbl.Size = UDim2.new(1, -24, 0, 16)
        sLbl.BackgroundTransparency = 1
        sLbl.Font = Enum.Font.Gotham
        sLbl.TextSize = 10
        sLbl.TextColor3 = td.TextSub
        sLbl.TextXAlignment = Enum.TextXAlignment.Left
        sLbl.TextTruncate = Enum.TextTruncate.AtEnd
        sLbl.Text = td.Sub
        sLbl.ZIndex = 6

        tc.MouseEnter:Connect(function() playTween(tcSc, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.03 }, "sc") end)
        tc.MouseLeave:Connect(function() playTween(tcSc, TweenInfo.new(0.16), { Scale = 1 }, "sc") end)
        tc.MouseButton1Click:Connect(function()
            playClickSound(1.24)
            spawnRipple(tc, td.AccentLight)
            applyTheme(tName, true)
            updateStatus("❄ Đã áp dụng chủ đề: " .. td.Label, nil, td.AccentLight)
        end)
        table.insert(UI.themeCards, { name = tName, stroke = tcSt, data = td })
    end

    sectionTitle(studioPage, 3, "✦ TÙY CHỈNH HIỆU ỨNG NOEL & HIỂN THỊ")

    local fxGridWrap = Instance.new("Frame")
    fxGridWrap.LayoutOrder = 4
    fxGridWrap.Size = UDim2.new(1, 0, 0, 0)
    fxGridWrap.AutomaticSize = Enum.AutomaticSize.Y
    fxGridWrap.BackgroundTransparency = 1
    fxGridWrap.ZIndex = 4
    fxGridWrap.Parent = studioPage
    local fg = Instance.new("UIGridLayout", fxGridWrap)
    fg.CellSize = UDim2.new(0.5, -6, 0, 42)
    fg.CellPadding = UDim2.fromOffset(10, 9)
    fg.SortOrder = Enum.SortOrder.LayoutOrder

    local function makeStudioBtn(order, labelFn, activeFn, onClick)
        local b = Instance.new("TextButton")
        b.LayoutOrder = order
        b.BackgroundColor3 = CONFIG.Theme.Card
        b.AutoButtonColor = false
        b.Font = Enum.Font.GothamBold
        b.TextSize = 11.5
        b.ClipsDescendants = true
        b.ZIndex = 5
        b.Parent = fxGridWrap
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 12)
        local st = Instance.new("UIStroke", b)
        st.Thickness = 1.15
        local function refresh()
            local on = activeFn()
            b.Text = labelFn()
            playTween(b, TweenInfo.new(0.16), {
                BackgroundColor3 = on and CONFIG.Theme.CardHover or CONFIG.Theme.Card,
                TextColor3 = on and CONFIG.Theme.AccentLight or CONFIG.Theme.TextSub,
            }, "bg")
            playTween(st, TweenInfo.new(0.16), { Color = on and CONFIG.Theme.Accent or CONFIG.Theme.Stroke }, "st")
        end
        refresh()
        onThemeChange(function() refresh() end)
        b.MouseButton1Click:Connect(function()
            playClickSound(1.18)
            spawnRipple(b, CONFIG.Theme.AccentLight)
            onClick(refresh)
            refresh()
        end)
        return refresh
    end

    local SNOW_CYCLE = { "normal", "light", "off" }
    local SNOW_LABELS = { normal = "❄ Tuyết rơi: Dày 60fps", light = "❄ Tuyết rơi: Nhẹ", off = "○ Tuyết rơi: Tắt" }
    makeStudioBtn(1, function() return SNOW_LABELS[Settings.SnowMode] or SNOW_LABELS.normal end, function() return Settings.SnowMode ~= "off" end, function()
        local idx = table.find(SNOW_CYCLE, Settings.SnowMode) or 1
        Settings.SnowMode = SNOW_CYCLE[(idx % #SNOW_CYCLE) + 1]
        saveSettings()
        syncWindowDecor()
        updateStatus("Đã chỉnh " .. SNOW_LABELS[Settings.SnowMode], nil, CONFIG.Theme.Cyan)
    end)

    makeStudioBtn(2, function() return (Settings.GarlandOn and "● " or "○ ") .. "Dây Đèn Nháy Noel" end, function() return Settings.GarlandOn end, function()
        Settings.GarlandOn = not Settings.GarlandOn
        saveSettings()
        syncWindowDecor()
        updateStatus("Dây đèn nháy Noel: " .. (Settings.GarlandOn and "Bật" or "Tắt"), nil, CONFIG.Theme.Amber)
    end)

    makeStudioBtn(3, function() return (Settings.GlassBlur and "● " or "○ ") .. "Kính Mờ Glass Blur" end, function() return Settings.GlassBlur end, function()
        Settings.GlassBlur = not Settings.GlassBlur
        saveSettings()
        syncGlassBlur(App.menuOpen)
        updateStatus("Hiệu ứng kính mờ: " .. (Settings.GlassBlur and "Bật" or "Tắt (ưu tiên FPS)"), nil, CONFIG.Theme.Cyan)
    end)

    makeStudioBtn(4, function() return (Settings.SoundFX and "● " or "○ ") .. "Âm Thanh UI" end, function() return Settings.SoundFX end, function()
        Settings.SoundFX = not Settings.SoundFX
        saveSettings()
        updateStatus("Âm thanh bấm UI: " .. (Settings.SoundFX and "Bật" or "Tắt"), nil, CONFIG.Theme.Pink)
    end)

    local SCALE_CYCLE = { "auto", "90", "100", "110" }
    makeStudioBtn(5, function() return "Kích cỡ UI: " .. (Settings.ScaleMode == "auto" and "Tự động" or (Settings.ScaleMode .. "%")) end, function() return true end, function()
        local idx = table.find(SCALE_CYCLE, Settings.ScaleMode) or 1
        Settings.ScaleMode = SCALE_CYCLE[(idx % #SCALE_CYCLE) + 1]
        saveSettings()
        playTween(mainScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = getTargetScale() }, "scale")
        updateStatus("Kích cỡ UI: " .. Settings.ScaleMode, nil, CONFIG.Theme.AccentLight)
    end)

    local FPS_CYCLE = { 60, 120, 240, 0 }
    makeStudioBtn(6, function() return "Giới hạn FPS: " .. (Settings.FpsCap == 0 and "MAX" or tostring(Settings.FpsCap)) end, function() return true end, function()
        local idx = table.find(FPS_CYCLE, Settings.FpsCap) or 2
        Settings.FpsCap = FPS_CYCLE[(idx % #FPS_CYCLE) + 1]
        saveSettings()
        applyFpsCap(Settings.FpsCap)
        updateStatus("Giới hạn FPS: " .. (Settings.FpsCap == 0 and "MAX" or tostring(Settings.FpsCap)), nil, CONFIG.Theme.Green)
    end)

    UI.hotkeyRefreshFn = makeStudioBtn(7, function()
        return App.awaitingHotkey and "⌨ Nhấn 1 phím bất kỳ..." or ("Phím Ẩn/Hiện: " .. tostring(Settings.ToggleKey))
    end, function() return App.awaitingHotkey end, function()
        App.awaitingHotkey = true
        updateStatus("Nhấn 1 phím bất kỳ để đặt phím Ẩn/Hiện (ESC để hủy)", nil, CONFIG.Theme.Amber)
    end)

    makeStudioBtn(8, function() return (Settings.ReskinUI and "● " or "○ ") .. "Khiên Noel + Sạch Yusei" end, function() return Settings.ReskinUI end, function()
        Settings.ReskinUI = not Settings.ReskinUI
        saveSettings()
        updateStatus("Tự đổi UI Noel & lọc sạch thương hiệu lạ: " .. (Settings.ReskinUI and "Bật" or "Tắt"), nil, CONFIG.Theme.AccentLight)
    end)
end

-- C) TRANG TIỆN ÍCH & SERVER (Dashboard Thông Số Live + Công Cụ 1 Chạm)
local statValRefs = {}
local doServerHop, doRejoinNow

do
    local lay = Instance.new("UIListLayout", toolsPage)
    lay.Padding = UDim.new(0, 12)
    lay.SortOrder = Enum.SortOrder.LayoutOrder

    -- 4 Thẻ Telemetry Live (FPS • Ping • RAM • Players)
    local statRow = Instance.new("Frame")
    statRow.LayoutOrder = 1
    statRow.Size = UDim2.new(1, 0, 0, 68)
    statRow.BackgroundTransparency = 1
    statRow.ZIndex = 4
    statRow.Parent = toolsPage
    local sg = Instance.new("UIGridLayout", statRow)
    sg.CellSize = UDim2.new(0.25, -8, 1, 0)
    sg.CellPadding = UDim2.fromOffset(10, 0)
    sg.SortOrder = Enum.SortOrder.LayoutOrder

    for idx, spec in ipairs({
        { key = "fps",     title = "TỐC ĐỘ FPS",  init = "--",  col = "Green" },
        { key = "ping",    title = "ĐỘ TRỄ PING", init = "--ms", col = "Cyan" },
        { key = "ram",     title = "BỘ NHỚ RAM",  init = "--MB", col = "AccentLight" },
        { key = "players", title = "NGƯỜI CHƠI",  init = tostring(#Players:GetPlayers()) .. "/12", col = "Amber" },
    }) do
        local box = Instance.new("Frame")
        box.LayoutOrder = idx
        box.BackgroundColor3 = CONFIG.Theme.Card
        box.BorderSizePixel = 0
        box.ZIndex = 5
        box.Parent = statRow
        Instance.new("UICorner", box).CornerRadius = UDim.new(0, 14)
        local bs = Instance.new("UIStroke", box)
        bs.Color = CONFIG.Theme.Stroke
        bs.Thickness = 1
        NoelFX.MountSpecularRim(box, 6)

        local tl = Instance.new("TextLabel", box)
        tl.Position = UDim2.fromOffset(10, 10)
        tl.Size = UDim2.new(1, -20, 0, 14)
        tl.BackgroundTransparency = 1
        tl.Font = Enum.Font.GothamBold
        tl.TextSize = 9.5
        tl.TextColor3 = CONFIG.Theme.TextSub
        tl.TextXAlignment = Enum.TextXAlignment.Left
        tl.Text = spec.title
        tl.ZIndex = 6

        local vl = Instance.new("TextLabel", box)
        vl.Position = UDim2.fromOffset(10, 28)
        vl.Size = UDim2.new(1, -20, 0, 28)
        vl.BackgroundTransparency = 1
        vl.Font = Enum.Font.GothamBlack
        vl.TextSize = 18
        vl.TextColor3 = CONFIG.Theme[spec.col]
        vl.TextXAlignment = Enum.TextXAlignment.Left
        vl.Text = spec.init
        vl.ZIndex = 6
        statValRefs[spec.key] = vl
        onThemeChange(function(t, ti)
            playTween(box, ti, { BackgroundColor3 = t.Card }, "bg")
            playTween(bs, ti, { Color = t.Stroke }, "st")
            playTween(tl, ti, { TextColor3 = t.TextSub }, "th")
        end)
    end

    local toolsGrid = Instance.new("Frame")
    toolsGrid.LayoutOrder = 2
    toolsGrid.Size = UDim2.new(1, 0, 0, 0)
    toolsGrid.AutomaticSize = Enum.AutomaticSize.Y
    toolsGrid.BackgroundTransparency = 1
    toolsGrid.ZIndex = 4
    toolsGrid.Parent = toolsPage
    local tg = Instance.new("UIGridLayout", toolsGrid)
    tg.CellSize = UDim2.new(0.5, -6, 0, 44)
    tg.CellPadding = UDim2.fromOffset(10, 10)
    tg.SortOrder = Enum.SortOrder.LayoutOrder

    local function makeToolBtn(order, textFn, colFn, onClick)
        local b = Instance.new("TextButton")
        b.LayoutOrder = order
        b.BackgroundColor3 = CONFIG.Theme.Card
        b.AutoButtonColor = false
        b.Font = Enum.Font.GothamBold
        b.TextSize = 11.5
        b.ClipsDescendants = true
        b.ZIndex = 5
        b.Parent = toolsGrid
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 12)
        local st = Instance.new("UIStroke", b)
        st.Thickness = 1.15
        local function refresh()
            b.Text = textFn()
            playTween(b, TweenInfo.new(0.15), { BackgroundColor3 = CONFIG.Theme.Card, TextColor3 = colFn() }, "bg")
            playTween(st, TweenInfo.new(0.15), { Color = CONFIG.Theme.Stroke }, "st")
        end
        refresh()
        onThemeChange(refresh)
        b.MouseEnter:Connect(function()
            playTween(b, TweenInfo.new(0.14), { BackgroundColor3 = CONFIG.Theme.CardHover }, "bg")
            playTween(st, TweenInfo.new(0.14), { Color = colFn() }, "st")
        end)
        b.MouseLeave:Connect(refresh)
        b.MouseButton1Click:Connect(function()
            playClickSound(1.2)
            spawnRipple(b, colFn())
            onClick(b, refresh)
            refresh()
        end)
        return b, refresh
    end

    makeToolBtn(1, function() return (Settings.UltraSmooth and "● " or "○ ") .. "Siêu Mượt FPS (Khôi phục được)" end,
        function() return Settings.UltraSmooth and CONFIG.Theme.Amber or CONFIG.Theme.TextSub end,
        function()
            Settings.UltraSmooth = not Settings.UltraSmooth
            saveSettings()
            setUltraSmoothFPS(Settings.UltraSmooth)
            updateStatus("Siêu Mượt FPS: " .. (Settings.UltraSmooth and "Đã tối ưu đồ họa" or "Đã hoàn trả đồ họa gốc"), nil, CONFIG.Theme.Amber)
        end)

    makeToolBtn(2, function() return (Settings.AntiAFK and "● " or "○ ") .. "Chống Kick Treo Máy (Anti-AFK)" end,
        function() return Settings.AntiAFK and CONFIG.Theme.Cyan or CONFIG.Theme.TextSub end,
        function()
            Settings.AntiAFK = not Settings.AntiAFK
            saveSettings()
            setAntiAFK(Settings.AntiAFK)
            updateStatus("Anti-AFK: " .. (Settings.AntiAFK and "Đang bật" or "Đã tắt"), nil, CONFIG.Theme.Cyan)
        end)

    makeToolBtn(3, function() return (Settings.SafeBoot and "● " or "○ ") .. "Chống Crash Khi Chạy Script Nặng" end,
        function() return Settings.SafeBoot and CONFIG.Theme.Green or CONFIG.Theme.TextSub end,
        function()
            Settings.SafeBoot = not Settings.SafeBoot
            saveSettings()
            updateStatus("Chống Crash SafeBoot: " .. (Settings.SafeBoot and "Bật" or "Tắt"), nil, CONFIG.Theme.Green)
        end)

    makeToolBtn(4, function() return App.render3DEnabled and "● Hiển thị 3D: BẬT" or "○ Hiển thị 3D: TẮT (Siêu tiết kiệm)" end,
        function() return App.render3DEnabled and CONFIG.Theme.Green or CONFIG.Theme.Amber end,
        function()
            App.render3DEnabled = not App.render3DEnabled
            pcall(function() RunService:Set3dRenderingEnabled(App.render3DEnabled) end)
            updateStatus(App.render3DEnabled and "Đã bật hiển thị 3D" or "Đã tắt 3D (tiết kiệm GPU/Pin khi treo máy)", nil, CONFIG.Theme.Amber)
        end)

    makeToolBtn(5, function() return "Sao chép JobId Server" end, function() return CONFIG.Theme.Cyan end, function()
        if type(App.origSetClipboard) == "function" then
            pcall(App.origSetClipboard, tostring(game.JobId or ""))
            showIslandToast("❄ YuseiHub • Clipboard", "Đã sao chép JobId server!", CONFIG.Theme.Cyan, 1.8)
            updateStatus("Đã sao chép JobId server hiện tại", nil, CONFIG.Theme.Cyan)
        end
    end)

    makeToolBtn(6, function() return "Copy Lệnh Vào Chung Server" end, function() return CONFIG.Theme.AccentLight end, function()
        if type(App.origSetClipboard) == "function" then
            local joinCmd = string.format('game:GetService("TeleportService"):TeleportToPlaceInstance(%d,"%s",game.Players.LocalPlayer)', game.PlaceId, tostring(game.JobId or ""))
            pcall(App.origSetClipboard, joinCmd)
            showIslandToast("❄ YuseiHub • Invite", "Đã sao chép lệnh tham gia server!", CONFIG.Theme.AccentLight, 1.8)
            updateStatus("Đã sao chép lệnh tham gia server cho bạn bè", nil, CONFIG.Theme.AccentLight)
        end
    end)

    local hopBusy = false
    doServerHop = function()
        if hopBusy then return end
        hopBusy = true
        updateStatus("Đang tìm server ít người...", 0.4, CONFIG.Theme.Amber)
        task.spawn(function()
            local targetServer = nil
            pcall(function()
                local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=50", game.PlaceId)
                local raw = fetchScriptBody(url)
                if raw then
                    local parsed = HttpService:JSONDecode(raw)
                    if type(parsed) == "table" and type(parsed.data) == "table" then
                        for _, sv in ipairs(parsed.data) do
                            if sv.id ~= game.JobId and (sv.playing or 0) < (sv.maxPlayers or 12) and (sv.playing or 0) >= 1 then
                                targetServer = sv.id
                                break
                            end
                        end
                    end
                end
            end)
            if targetServer then
                updateStatus("Đang chuyển sang server mới...", 1, CONFIG.Theme.Green)
                showIslandToast("❄ YuseiHub • Server Hop", "Đang chuyển server ít người...", CONFIG.Theme.Green, 2.2)
                pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, targetServer, LocalPlayer) end)
            else
                pcall(function() TeleportService:Teleport(game.PlaceId, LocalPlayer) end)
            end
            task.wait(3)
            hopBusy = false
        end)
    end
    makeToolBtn(7, function() return "Hop Server Ít Người" end, function() return CONFIG.Theme.Amber end, function() doServerHop() end)

    doRejoinNow = function()
        showIslandToast("❄ YuseiHub • Rejoin", "Đang vào lại server...", CONFIG.Theme.Pink, 2.2)
        pcall(function()
            if game.JobId and game.JobId ~= "" then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
            else
                TeleportService:Teleport(game.PlaceId, LocalPlayer)
            end
        end)
    end
    local rejoinAt = 0
    makeToolBtn(8, function() return (os.clock() < rejoinAt) and "Bấm lại để xác nhận Rejoin?" or "Rejoin Server Hiện Tại" end,
        function() return CONFIG.Theme.Pink end,
        function(_, ref)
            if os.clock() >= rejoinAt then
                rejoinAt = os.clock() + 3.5
                updateStatus("Bấm lại trong 3.5s để Rejoin server", nil, CONFIG.Theme.Pink)
                task.delay(3.6, ref)
                return
            end
            rejoinAt = 0
            doRejoinNow()
        end)
end

-- ============================================================================
-- 13. CHUYỂN TAB + TÌM KIẾM TỨC THÌ + 6 CHẤM ĐỔI THEME FOOTER
-- ============================================================================
local function refreshModeCards()
    local q = trimText(searchBox.Text or ""):lower()
    searchClear.Visible = (q ~= "")
    local cat = (UI.activeTab == "core" or UI.activeTab == "special") and UI.activeTab or "all"
    heroBanner.Visible = (UI.activeTab == "home" and q == "")
    local shown = 0
    for _, ref in ipairs(UI.cardRefs) do
        local okCat = (cat == "all") or (ref.route.category == cat)
        local okQ = (q == "") or (ref.searchBlob:find(q, 1, true) ~= nil)
        ref.card.Visible = okCat and okQ
        if okCat and okQ then shown = shown + 1 end
    end
    emptySearchLbl.Visible = (shown == 0)
    modesPage.CanvasPosition = Vector2.new(0, 0)
end

local function selectTab(tabId)
    UI.activeTab = tabId
    local targetY = 0
    for idx, nav in ipairs(UI.navItems) do
        local on = (nav.id == tabId)
        if on then targetY = (idx - 1) * 44 end
        playTween(nav.lbl, TweenInfo.new(0.18), { TextColor3 = on and CONFIG.Theme.TextMain or CONFIG.Theme.TextSub }, "th")
        playTween(nav.ico, TweenInfo.new(0.18), { TextColor3 = on and CONFIG.Theme.AccentLight or CONFIG.Theme.TextSub }, "th")
    end
    playTween(navIndicator, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(0, targetY) }, "pos")

    modesPage.Visible = (tabId == "home" or tabId == "core" or tabId == "special")
    studioPage.Visible = (tabId == "studio")
    toolsPage.Visible = (tabId == "tools")
    if modesPage.Visible then refreshModeCards() end
end

for idx, def in ipairs(NAV_DEFS) do
    local b = Instance.new("TextButton")
    b.Position = UDim2.fromOffset(0, (idx - 1) * 44)
    b.Size = UDim2.new(1, 0, 0, 38)
    b.BackgroundTransparency = 1
    b.AutoButtonColor = false
    b.Text = ""
    b.ZIndex = 6
    b.Parent = navWrap

    local ico = Instance.new("TextLabel", b)
    ico.Position = UDim2.fromOffset(13, 0)
    ico.Size = UDim2.fromOffset(22, 38)
    ico.BackgroundTransparency = 1
    ico.Font = Enum.Font.GothamBold
    ico.TextSize = 14
    ico.TextColor3 = (idx == 1) and CONFIG.Theme.AccentLight or CONFIG.Theme.TextSub
    ico.Text = def.icon
    ico.ZIndex = 6

    local lbl = Instance.new("TextLabel", b)
    lbl.Position = UDim2.fromOffset(38, 0)
    lbl.Size = UDim2.new(1, -66, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextColor3 = (idx == 1) and CONFIG.Theme.TextMain or CONFIG.Theme.TextSub
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Text = def.title
    lbl.ZIndex = 6

    if def.badge ~= "" then
        local bg = Instance.new("TextLabel", b)
        bg.AnchorPoint = Vector2.new(1, 0.5)
        bg.Position = UDim2.new(1, -10, 0.5, 0)
        bg.Size = UDim2.fromOffset(20, 16)
        bg.BackgroundColor3 = CONFIG.Theme.Card
        bg.Font = Enum.Font.GothamBold
        bg.TextSize = 9.5
        bg.TextColor3 = CONFIG.Theme.TextSub
        bg.Text = def.badge
        bg.ZIndex = 6
        Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)
        onThemeChange(function(t, ti) playTween(bg, ti, { BackgroundColor3 = t.Card, TextColor3 = t.TextSub }, "th") end)
    end

    table.insert(UI.navItems, { id = def.id, btn = b, ico = ico, lbl = lbl })
    b.MouseButton1Click:Connect(function()
        playClickSound(1.16)
        selectTab(def.id)
    end)
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    if trimText(searchBox.Text) ~= "" and not modesPage.Visible then selectTab("home") end
    refreshModeCards()
end)
searchClear.MouseButton1Click:Connect(function()
    playClickSound(1.0)
    searchBox.Text = ""
end)
searchBox.Focused:Connect(function() playTween(searchStroke, TweenInfo.new(0.14), { Color = CONFIG.Theme.Accent }, "st") end)
searchBox.FocusLost:Connect(function() playTween(searchStroke, TweenInfo.new(0.14), { Color = CONFIG.Theme.Stroke }, "st") end)

-- 6 Chấm chọn Theme trực tiếp trong Footer
do
    local swHolder = Instance.new("Frame")
    swHolder.AnchorPoint = Vector2.new(1, 0)
    swHolder.Position = UDim2.new(1, -92, 0, 8)
    swHolder.Size = UDim2.fromOffset(102, 14)
    swHolder.BackgroundTransparency = 1
    swHolder.ZIndex = 6
    swHolder.Parent = footer
    local swLay = Instance.new("UIListLayout", swHolder)
    swLay.FillDirection = Enum.FillDirection.Horizontal
    swLay.HorizontalAlignment = Enum.HorizontalAlignment.Right
    swLay.VerticalAlignment = Enum.VerticalAlignment.Center
    swLay.Padding = UDim.new(0, 5)
    swLay.SortOrder = Enum.SortOrder.LayoutOrder

    for idx, tName in ipairs(THEME_ORDER) do
        local td = THEMES[tName]
        local dot = Instance.new("TextButton")
        dot.LayoutOrder = idx
        dot.Size = UDim2.fromOffset(11, 11)
        dot.BackgroundColor3 = td.Accent
        dot.AutoButtonColor = false
        dot.Text = ""
        dot.BorderSizePixel = 0
        dot.ZIndex = 7
        dot.Parent = swHolder
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
        local dSc = Instance.new("UIScale", dot)
        local dSt = Instance.new("UIStroke", dot)
        dSt.Thickness = 1.6
        dSt.Color = Color3.fromRGB(255, 252, 245)
        dSt.Transparency = (Settings.ThemeName == tName) and 0 or 1
        dot.MouseEnter:Connect(function() playTween(dSc, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.3 }, "sc") end)
        dot.MouseLeave:Connect(function() playTween(dSc, TweenInfo.new(0.16), { Scale = 1 }, "sc") end)
        dot.MouseButton1Click:Connect(function()
            playClickSound(1.22)
            applyTheme(tName, true)
            updateStatus("❄ Đã đổi chủ đề: " .. td.Label, nil, td.AccentLight)
        end)
        table.insert(UI.swatches, { name = tName, stroke = dSt })
    end
end

-- ============================================================================
-- 14. ICON MÈO ÔNG GIÀ NOEL NỔI + QUICK ACTION POPOVER (PC & MOBILE 0.45s)
-- ============================================================================
local catGui = Instance.new("ScreenGui")
catGui.Name = "YuseiHub_CatFloat"
catGui.ResetOnSpawn = false
catGui.IgnoreGuiInset = true
catGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
catGui.DisplayOrder = 1001
catGui.Parent = App.guiParent

local catHolder = Instance.new("Frame")
catHolder.Name = "CatHolder"
catHolder.AnchorPoint = Vector2.new(0.5, 0.5)
if Settings.CatPosX > 0 and Settings.CatPosY > 0 then
    local cx, cy = clampToViewport(Settings.CatPosX, Settings.CatPosY, 34, 34)
    catHolder.Position = UDim2.fromOffset(cx, cy)
else
    catHolder.Position = UDim2.new(0, 44, 0.5, 0)
end
catHolder.Size = UDim2.fromOffset(58, 58)
catHolder.BackgroundTransparency = 1
catHolder.ZIndex = 10
catHolder.Parent = catGui

local catHalo = Instance.new("Frame")
catHalo.AnchorPoint = Vector2.new(0.5, 0.5)
catHalo.Position = UDim2.fromScale(0.5, 0.5)
catHalo.Size = UDim2.fromOffset(66, 66)
catHalo.BackgroundColor3 = CONFIG.Theme.Accent
catHalo.BackgroundTransparency = 0.78
catHalo.BorderSizePixel = 0
catHalo.Active = false
catHalo.ZIndex = 1
catHalo.Parent = catHolder
Instance.new("UICorner", catHalo).CornerRadius = UDim.new(1, 0)
TweenService:Create(catHalo, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    Size = UDim2.fromOffset(78, 78),
    BackgroundTransparency = 0.92,
}):Play()

local catBtn = Instance.new("TextButton")
catBtn.Name = "CatButton"
catBtn.AnchorPoint = Vector2.new(0.5, 0.5)
catBtn.Position = UDim2.fromScale(0.5, 0.5)
catBtn.Size = UDim2.fromScale(1, 1)
catBtn.BackgroundColor3 = CONFIG.Theme.Bg
catBtn.AutoButtonColor = false
catBtn.Text = ""
catBtn.BorderSizePixel = 0
catBtn.ZIndex = 3
catBtn.Parent = catHolder
Instance.new("UICorner", catBtn).CornerRadius = UDim.new(1, 0)

local catRing = Instance.new("UIStroke", catBtn)
catRing.Thickness = 2.4
catRing.Color = Color3.new(1, 1, 1)
catRing.Transparency = 0.12
local catRingGrad = Instance.new("UIGradient", catRing)
catRingGrad.Color = mainBorderGrad.Color
NoelFX.MountCatVector(catBtn, 1.02, true)
attachBounce(catBtn, catRing)

catDot = Instance.new("Frame")
catDot.AnchorPoint = Vector2.new(1, 1)
catDot.Position = UDim2.new(1, -2, 1, -2)
catDot.Size = UDim2.fromOffset(13, 13)
catDot.BackgroundColor3 = CONFIG.Theme.Green
catDot.BorderSizePixel = 0
catDot.ZIndex = 10
catDot.Parent = catBtn
Instance.new("UICorner", catDot).CornerRadius = UDim.new(1, 0)
local dotStroke = Instance.new("UIStroke", catDot)
dotStroke.Color = CONFIG.Theme.Bg
dotStroke.Thickness = 2

local quickBackdrop = Instance.new("TextButton")
quickBackdrop.Size = UDim2.fromScale(1, 1)
quickBackdrop.BackgroundTransparency = 1
quickBackdrop.Text = ""
quickBackdrop.AutoButtonColor = false
quickBackdrop.Visible = false
quickBackdrop.ZIndex = 29
quickBackdrop.Parent = catGui

local quickPop = Instance.new("Frame")
quickPop.Name = "YuseiQuickMenu"
quickPop.Size = UDim2.fromOffset(196, 0)
quickPop.AutomaticSize = Enum.AutomaticSize.Y
quickPop.BackgroundColor3 = CONFIG.Theme.Bg
quickPop.BackgroundTransparency = 0.04
quickPop.BorderSizePixel = 0
quickPop.Visible = false
quickPop.ZIndex = 30
quickPop.Parent = catGui
Instance.new("UICorner", quickPop).CornerRadius = UDim.new(0, 14)
local qpScale = Instance.new("UIScale", quickPop)
local qpStroke = Instance.new("UIStroke", quickPop)
qpStroke.Thickness = 1.5
qpStroke.Color = CONFIG.Theme.Accent
qpStroke.Transparency = 0.22
local qpPad = Instance.new("UIPadding", quickPop)
qpPad.PaddingTop, qpPad.PaddingBottom, qpPad.PaddingLeft, qpPad.PaddingRight = UDim.new(0, 8), UDim.new(0, 8), UDim.new(0, 8), UDim.new(0, 8)
local qpList = Instance.new("UIListLayout", quickPop)
qpList.Padding = UDim.new(0, 4)
qpList.SortOrder = Enum.SortOrder.LayoutOrder

local quickPopOpen = false
local function closeQuickPop()
    if not quickPopOpen then return end
    quickPopOpen = false
    quickBackdrop.Visible = false
    playTween(qpScale, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.88 }, "sc")
    task.delay(0.15, function()
        if not quickPopOpen and quickPop and quickPop.Parent then quickPop.Visible = false end
    end)
end
quickBackdrop.MouseButton1Click:Connect(closeQuickPop)

local function cycleTheme()
    local cur = table.find(THEME_ORDER, Settings.ThemeName) or 1
    local nextName = THEME_ORDER[(cur % #THEME_ORDER) + 1]
    applyTheme(nextName, true)
    updateStatus("❄ Đã đổi chủ đề: " .. THEMES[nextName].Label, nil, CONFIG.Theme.AccentLight)
end

local function openQuickPop()
    playClickSound(1.1)
    if quickPopOpen then closeQuickPop(); return end
    for _, ch in ipairs(quickPop:GetChildren()) do
        if ch:IsA("TextButton") then ch:Destroy() end
    end
    local items = {
        { label = App.menuOpen and "Ẩn Studio YuseiHub" or "Mở Studio YuseiHub", col = CONFIG.Theme.AccentLight, fn = function() setMenuVisible(not App.menuOpen) end },
    }
    local lastR = findRouteById(Settings.LastRouteId)
    if lastR then
        table.insert(items, { label = "★ Chạy lại: " .. lastR.name, col = lastR.accent, fn = function() runRouteFromUI(lastR) end })
    end
    table.insert(items, { label = "❄ Đổi Theme (" .. CONFIG.Theme.Label .. ")", col = CONFIG.Theme.Cyan, fn = cycleTheme })
    table.insert(items, { label = "Siêu Mượt FPS: " .. (Settings.UltraSmooth and "BẬT" or "TẮT"), col = CONFIG.Theme.Amber, fn = function()
        Settings.UltraSmooth = not Settings.UltraSmooth
        saveSettings()
        setUltraSmoothFPS(Settings.UltraSmooth)
        showIslandToast("❄ YuseiHub • FPS", Settings.UltraSmooth and "Đã bật Siêu Mượt FPS" or "Đã hoàn trả đồ họa gốc", CONFIG.Theme.Amber, 1.5)
    end })
    table.insert(items, { label = "3D Render: " .. (App.render3DEnabled and "BẬT" or "TẮT"), col = CONFIG.Theme.Green, fn = function()
        App.render3DEnabled = not App.render3DEnabled
        pcall(function() RunService:Set3dRenderingEnabled(App.render3DEnabled) end)
    end })
    table.insert(items, { label = "Hop Server Ít Người", col = CONFIG.Theme.Amber, fn = doServerHop })
    table.insert(items, { label = "Rejoin Server", col = CONFIG.Theme.Pink, fn = doRejoinNow })

    for idx, it in ipairs(items) do
        local btn = Instance.new("TextButton")
        btn.LayoutOrder = idx
        btn.Size = UDim2.new(1, 0, 0, 27)
        btn.BackgroundColor3 = CONFIG.Theme.Surface
        btn.AutoButtonColor = false
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        btn.TextColor3 = it.col
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.Text = "  " .. it.label
        btn.ZIndex = 31
        btn.Parent = quickPop
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
        btn.MouseEnter:Connect(function() playTween(btn, TweenInfo.new(0.12), { BackgroundColor3 = CONFIG.Theme.CardHover }, "bg") end)
        btn.MouseLeave:Connect(function() playTween(btn, TweenInfo.new(0.12), { BackgroundColor3 = CONFIG.Theme.Surface }, "bg") end)
        btn.MouseButton1Click:Connect(function() playClickSound(1.2); closeQuickPop(); it.fn() end)
    end

    local cx, cy = resolvePixelCenter(catHolder.Position)
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    quickPop.Position = UDim2.fromOffset((cx + 236 < vp.X) and (cx + 38) or math.max(10, cx - 232), math.clamp(cy - 80, 14, math.max(14, vp.Y - 235)))
    quickBackdrop.Visible = true
    quickPop.Visible = true
    quickPopOpen = true
    qpScale.Scale = 0.86
    playTween(qpScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }, "sc")
end
catBtn.MouseButton2Click:Connect(openQuickPop)

-- ============================================================================
-- 15. HÀM ĐỔI THEME LIVE (ĐỒNG BỘ STUDIO + MÈO + MỌI HUB NGOÀI ĐANG MỞ!)
-- ============================================================================
applyTheme = function(themeName, animate)
    local t = THEMES[themeName]
    if not t then return end
    Settings.ThemeName = themeName
    CONFIG.Theme = t
    saveSettings()

    local ti = TweenInfo.new(animate and 0.24 or 0.01, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local seq = ColorSequence.new({
        ColorSequenceKeypoint.new(0, t.Accent),
        ColorSequenceKeypoint.new(0.35, t.AccentLight),
        ColorSequenceKeypoint.new(0.7, t.Cyan),
        ColorSequenceKeypoint.new(1, t.Accent),
    })

    playTween(main, ti, { BackgroundColor3 = t.Bg }, "th")
    playTween(mainShadow, ti, { BackgroundColor3 = t.Accent }, "th")
    playTween(sidebar, ti, { BackgroundColor3 = t.Sidebar }, "th")
    playTween(sideDivider, ti, { BackgroundColor3 = t.Stroke }, "th")
    playTween(globe, ti, { BackgroundColor3 = t.Card }, "th")
    playTween(verBadge, ti, { BackgroundColor3 = t.Accent, TextColor3 = t.AccentLight }, "th")
    playTween(navIndicator, ti, { BackgroundColor3 = t.Accent }, "th")
    playTween(navIndBar, ti, { BackgroundColor3 = t.AccentLight }, "th")
    playTween(navIndStroke, ti, { Color = t.Accent }, "th")
    playTween(profileCard, ti, { BackgroundColor3 = t.Card }, "th")
    playTween(profStroke, ti, { Color = t.Stroke }, "th")
    playTween(avaStroke, ti, { Color = t.AccentLight }, "th")
    playTween(profName, ti, { TextColor3 = t.TextMain }, "th")
    playTween(searchWrap, ti, { BackgroundColor3 = t.Surface }, "th")
    playTween(searchStroke, ti, { Color = t.Stroke }, "st")
    playTween(searchBox, ti, { TextColor3 = t.TextMain, PlaceholderColor3 = t.TextSub }, "th")
    playTween(searchClear, ti, { BackgroundColor3 = t.Card, TextColor3 = t.TextSub }, "th")
    playTween(execPill, ti, { BackgroundColor3 = t.Card, TextColor3 = t.AccentLight }, "th")
    playTween(execPillStroke, ti, { Color = t.Stroke }, "th")
    playTween(minBtn, ti, { BackgroundColor3 = t.Card, TextColor3 = t.TextMain }, "th")
    playTween(footer, ti, { BackgroundColor3 = t.Surface }, "th")
    playTween(footerStroke, ti, { Color = t.Stroke }, "th")
    playTween(barBg, ti, { BackgroundColor3 = t.Card }, "th")
    playTween(creditLbl, ti, { TextColor3 = t.AccentLight }, "th")
    playTween(heroStroke, ti, { Color = t.Accent }, "th")
    playTween(heroBadge, ti, { BackgroundColor3 = t.Accent, TextColor3 = t.AccentLight }, "th")
    playTween(heroSub, ti, { TextColor3 = t.TextSub }, "th")
    playTween(catHalo, ti, { BackgroundColor3 = t.Accent }, "th")
    playTween(catBtn, ti, { BackgroundColor3 = t.Bg }, "th")
    playTween(dotStroke, ti, { Color = t.Bg }, "th")
    playTween(quickPop, ti, { BackgroundColor3 = t.Bg }, "th")
    playTween(qpStroke, ti, { Color = t.Accent }, "th")

    mainBorderGrad.Color = seq
    catRingGrad.Color = seq
    globeGrad.Color = seq
    barFillGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, t.Accent), ColorSequenceKeypoint.new(0.55, t.AccentLight), ColorSequenceKeypoint.new(1, t.Cyan) })
    brandGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.55, t.AccentLight), ColorSequenceKeypoint.new(1, t.Cyan) })
    heroGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, t.HeroTop), ColorSequenceKeypoint.new(0.6, t.HeroBot), ColorSequenceKeypoint.new(1, t.Bg) })
    heroCtaGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, t.Accent), ColorSequenceKeypoint.new(1, t.Amber) })

    for _, sw in ipairs(UI.swatches) do
        playTween(sw.stroke, ti, { Transparency = (sw.name == themeName) and 0 or 1 }, "st")
    end
    for _, tc in ipairs(UI.themeCards) do
        playTween(tc.stroke, ti, { Color = (tc.name == themeName) and tc.data.Accent or tc.data.Stroke, Thickness = (tc.name == themeName) and 2.1 or 1.1 }, "st")
    end
    for _, ref in ipairs(UI.cardRefs) do
        playTween(ref.card, ti, { BackgroundColor3 = t.Card }, "bg")
        playTween(ref.nameLbl, ti, { TextColor3 = t.TextMain }, "th")
        playTween(ref.descLbl, ti, { TextColor3 = t.TextSub }, "th")
        if App.launchedRouteId ~= ref.route.id and Settings.LastRouteId ~= ref.route.id then
            playTween(ref.stroke, ti, { Color = t.Stroke }, "stroke")
        end
    end
    -- Đồng bộ trực tiếp màu viền cho mọi cửa sổ Hub ngoài (mainbf/kaitun/farmfruit/levi) đang mở
    for _, g in ipairs(App.extGrads) do
        if g and g.Parent then g.Color = seq end
    end
    for _, w in ipairs(App.extWindows) do
        if w and w.Parent then w.BackgroundColor3 = t.Bg end
    end
    for _, fn in ipairs(UI.themeHooks) do pcall(fn, t, ti) end
    selectTab(UI.activeTab)
end

-- ============================================================================
-- 16. KÉO THẢ, PHÍM TẮT, TELEMETRY 60FPS & DỌN SẠCH KHI ĐÓNG
-- ============================================================================
local function destroyLoaderUI()
    App.alive = false
    syncGlassBlur(false)
    if App.blurInst and App.blurInst.Parent then
        pcall(function() App.blurInst:Destroy() end)
        App.blurInst = nil
    end
    for _, c in ipairs(App.uiConns) do pcall(function() c:Disconnect() end) end
    App.uiConns = {}
    if gui and gui.Parent then
        playTween(mainScale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.82 }, "scale")
        task.delay(0.16, function() if gui and gui.Parent then gui:Destroy() end end)
    end
    if catGui and catGui.Parent then catGui:Destroy() end
end

minBtn.MouseButton1Click:Connect(function() playClickSound(0.95); setMenuVisible(false) end)
closeBtn.MouseButton1Click:Connect(function() playClickSound(0.8); destroyLoaderUI() end)

-- Kéo thả Icon Mèo + Lưu vị trí + Nhấn giữ 0.45s mở Quick Menu trên Mobile & PC
do
    local dragging, moved, longFired, holdTok, dStart, sx, sy = false, false, false, 0, nil, 0, 0
    local catUIScale = catBtn:FindFirstChildOfClass("UIScale")
    catBtn.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            closeQuickPop()
            dragging, moved, longFired, dStart = true, false, false, inp.Position
            catBtn:SetAttribute("__YuseiDragging", false)
            sx, sy = resolvePixelCenter(catHolder.Position)
            holdTok = holdTok + 1
            local myTok = holdTok
            task.delay(0.45, function()
                if dragging and not moved and holdTok == myTok and App.alive then
                    longFired = true
                    dragging = false
                    catBtn:SetAttribute("__YuseiDragging", true)
                    if catUIScale then playTween(catUIScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }, "scale") end
                    openQuickPop()
                end
            end)
        end
    end)
    table.insert(App.uiConns, UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            local d = inp.Position - dStart
            if d.Magnitude > 6 then
                moved = true
                catBtn:SetAttribute("__YuseiDragging", true)
                local nx, ny = clampToViewport(sx + d.X, sy + d.Y, 34, 34)
                catHolder.Position = UDim2.fromOffset(nx, ny)
            end
        end
    end))
    table.insert(App.uiConns, UserInputService.InputEnded:Connect(function(inp)
        if (dragging or longFired) and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
            local wasLong = longFired
            dragging, longFired = false, false
            holdTok = holdTok + 1
            if catUIScale then playTween(catUIScale, TweenInfo.new(0.24, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { Scale = 1 }, "scale") end
            task.defer(function() if catBtn and catBtn.Parent then catBtn:SetAttribute("__YuseiDragging", false) end end)
            if wasLong then return end
            if moved then
                local nx, ny = resolvePixelCenter(catHolder.Position)
                Settings.CatPosX, Settings.CatPosY = math.floor(nx + 0.5), math.floor(ny + 0.5)
                saveSettings()
            else
                playClickSound(1.2)
                setMenuVisible(not App.menuOpen)
            end
        end
    end))
end

-- Kéo thả cửa sổ chính từ TopBar hoặc Sidebar Brand
do
    local dragging, dStart, sx, sy = false, nil, 0, 0
    local function startWinDrag(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging, dStart = true, inp.Position
            sx, sy = resolvePixelCenter(mainWrap.Position)
        end
    end
    topBar.InputBegan:Connect(startWinDrag)
    brandBox.InputBegan:Connect(startWinDrag)
    table.insert(App.uiConns, UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            local d = inp.Position - dStart
            local nx, ny = clampToViewport(sx + d.X, sy + d.Y, 90, 65)
            mainWrap.Position = UDim2.fromOffset(nx, ny)
        end
    end))
    table.insert(App.uiConns, UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))
end

-- Tự co giãn & kẹp biên khi đổi kích thước cửa sổ / xoay điện thoại
do
    local cam = workspace.CurrentCamera
    if cam then
        table.insert(App.uiConns, cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            if not App.alive then return end
            if App.menuOpen and mainScale and mainScale.Parent then
                playTween(mainScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = getTargetScale() }, "scale")
            end
            if catHolder and catHolder.Parent then
                local cx, cy = resolvePixelCenter(catHolder.Position)
                local nx, ny = clampToViewport(cx, cy, 34, 34)
                catHolder.Position = UDim2.fromOffset(nx, ny)
            end
            if mainWrap and mainWrap.Parent then
                local mx, my = resolvePixelCenter(mainWrap.Position)
                local nx, ny = clampToViewport(mx, my, 90, 65)
                mainWrap.Position = UDim2.fromOffset(nx, ny)
            end
        end))
    end
end

-- Phím tắt Ẩn/Hiện + ESC đóng Quick Menu + Đổi phím tắt
table.insert(App.uiConns, UserInputService.InputBegan:Connect(function(input, gp)
    if not App.alive then return end
    if App.awaitingHotkey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            App.awaitingHotkey = false
            if input.KeyCode ~= Enum.KeyCode.Escape then
                Settings.ToggleKey = input.KeyCode.Name
                saveSettings()
                updateStatus("Đã đổi phím Ẩn/Hiện sang: " .. Settings.ToggleKey, nil, CONFIG.Theme.Green)
            else
                updateStatus("Đã hủy đổi phím tắt", nil, CONFIG.Theme.TextSub)
            end
            if UI.hotkeyRefreshFn then UI.hotkeyRefreshFn() end
        end
        return
    end
    if gp or UserInputService:GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.Escape and quickPopOpen then
        closeQuickPop()
        return
    end
    if input.KeyCode.Name == Settings.ToggleKey or input.KeyCode == Enum.KeyCode.Insert then
        setMenuVisible(not App.menuOpen)
    end
end))

-- Telemetry Live (FPS • Ping • RAM • Players) — chỉ tính khi menu mở
do
    local frames, acc = 0, 0
    local execShort = getExecutorName():sub(1, 8)
    table.insert(App.uiConns, RunService.Heartbeat:Connect(function(dt)
        if not (App.alive and App.menuOpen) then return end
        frames = frames + 1
        acc = acc + dt
        if acc >= 1.35 then
            local fps = math.floor(frames / acc + 0.5)
            frames, acc = 0, 0
            local pingVal, memVal = "--", "--"
            pcall(function() pingVal = tostring(math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())) end)
            pcall(function() memVal = tostring(math.floor(Stats:GetTotalMemoryUsageMb() + 0.5)) end)
            local fpsCol = (fps >= 50 and CONFIG.Theme.Green) or (fps >= 30 and CONFIG.Theme.Amber) or CONFIG.Theme.Red
            if profTelemetry and profTelemetry.Parent then
                profTelemetry.Text = tostring(fps) .. "fps • " .. pingVal .. "ms"
                profTelemetry.TextColor3 = fpsCol
            end
            if execPill and execPill.Parent then
                execPill.Text = "❄ " .. execShort .. " • " .. memVal .. "MB"
            end
            if statValRefs.fps then statValRefs.fps.Text = tostring(fps); statValRefs.fps.TextColor3 = fpsCol end
            if statValRefs.ping then statValRefs.ping.Text = pingVal .. "ms" end
            if statValRefs.ram then statValRefs.ram.Text = memVal .. "MB" end
            if statValRefs.players then statValRefs.players.Text = tostring(#Players:GetPlayers()) .. "/12" end
        end
    end))
end

env.__YuseiHub_Cleanup = function()
    destroyLoaderUI()
    setAntiAFK(false)
    if App.soundObj and App.soundObj.Parent then
        pcall(function() App.soundObj:Destroy() end)
        App.soundObj = nil
    end
    if not App.render3DEnabled then
        App.render3DEnabled = true
        pcall(function() RunService:Set3dRenderingEnabled(true) end)
    end
    for _, c in ipairs(App.persistConns) do pcall(function() c:Disconnect() end) end
    App.persistConns = {}
    env.__YuseiHub_AntiAFK = nil
end

selectTab("home")
syncGlassBlur(true)
playTween(mainScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = getTargetScale() }, "scale")
