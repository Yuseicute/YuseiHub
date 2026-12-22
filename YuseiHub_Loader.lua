-- ============================================================================
-- YuseiHub v7.0 Noel Edition | Blox Fruits All-in-One • by Yusei
-- Noel Velvet Glass • C++ 60fps Snowfall • Twinkling Fairy Lights Garland
-- Santa-Hat Vector Cat + Quick Menu • 6 Live Holiday Themes • Live Noel Reskin
-- Full Noel UI Overhaul for: mainbf, kaitunbf, farmfruit, kaitun_levi, dungeon, fluent, halloween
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
-- 6 CHỦ ĐỀ GIÁNG SINH / NOEL LIVE (ĐỔI MƯỢT TỨC THÌ KHÔNG CẦN LOAD LẠI)
-- ============================================================================
local THEME_ORDER = { "Noel", "Frost", "Pine", "Candy", "Midnight", "Aurora" }

local THEMES = {
    Noel = {
        Label = "Noel Crimson", Short = "Noel",
        Bg = Color3.fromRGB(16, 9, 14),
        Surface = Color3.fromRGB(26, 14, 21),
        Card = Color3.fromRGB(34, 18, 28),
        CardHover = Color3.fromRGB(50, 26, 40),
        Accent = Color3.fromRGB(235, 58, 84),
        AccentLight = Color3.fromRGB(255, 204, 128),
        Cyan = Color3.fromRGB(142, 232, 255),
        Pink = Color3.fromRGB(255, 118, 148),
        Green = Color3.fromRGB(62, 224, 148),
        Amber = Color3.fromRGB(255, 208, 98),
        Red = Color3.fromRGB(255, 92, 114),
        TextMain = Color3.fromRGB(255, 248, 246),
        TextSub = Color3.fromRGB(206, 174, 184),
        Stroke = Color3.fromRGB(102, 46, 62),
    },
    Frost = {
        Label = "Frost Winter", Short = "Frost",
        Bg = Color3.fromRGB(9, 14, 24),
        Surface = Color3.fromRGB(15, 23, 38),
        Card = Color3.fromRGB(21, 32, 52),
        CardHover = Color3.fromRGB(32, 48, 76),
        Accent = Color3.fromRGB(118, 206, 255),
        AccentLight = Color3.fromRGB(224, 246, 255),
        Cyan = Color3.fromRGB(162, 248, 255),
        Pink = Color3.fromRGB(186, 174, 255),
        Green = Color3.fromRGB(84, 236, 196),
        Amber = Color3.fromRGB(255, 212, 122),
        Red = Color3.fromRGB(255, 110, 134),
        TextMain = Color3.fromRGB(246, 252, 255),
        TextSub = Color3.fromRGB(168, 196, 224),
        Stroke = Color3.fromRGB(62, 92, 132),
    },
    Pine = {
        Label = "Pine Gold", Short = "Pine",
        Bg = Color3.fromRGB(8, 17, 14),
        Surface = Color3.fromRGB(14, 28, 23),
        Card = Color3.fromRGB(19, 39, 31),
        CardHover = Color3.fromRGB(29, 56, 45),
        Accent = Color3.fromRGB(52, 218, 142),
        AccentLight = Color3.fromRGB(255, 216, 126),
        Cyan = Color3.fromRGB(255, 194, 86),
        Pink = Color3.fromRGB(242, 86, 108),
        Green = Color3.fromRGB(72, 238, 162),
        Amber = Color3.fromRGB(255, 206, 92),
        Red = Color3.fromRGB(255, 98, 118),
        TextMain = Color3.fromRGB(246, 255, 249),
        TextSub = Color3.fromRGB(164, 198, 182),
        Stroke = Color3.fromRGB(50, 96, 78),
    },
    Candy = {
        Label = "Candy Cane", Short = "Candy",
        Bg = Color3.fromRGB(21, 10, 17),
        Surface = Color3.fromRGB(33, 16, 26),
        Card = Color3.fromRGB(45, 22, 36),
        CardHover = Color3.fromRGB(64, 31, 50),
        Accent = Color3.fromRGB(255, 86, 126),
        AccentLight = Color3.fromRGB(255, 228, 236),
        Cyan = Color3.fromRGB(132, 246, 222),
        Pink = Color3.fromRGB(255, 164, 192),
        Green = Color3.fromRGB(88, 238, 184),
        Amber = Color3.fromRGB(255, 204, 108),
        Red = Color3.fromRGB(255, 90, 118),
        TextMain = Color3.fromRGB(255, 248, 252),
        TextSub = Color3.fromRGB(214, 174, 192),
        Stroke = Color3.fromRGB(118, 52, 78),
    },
    Midnight = {
        Label = "Midnight Noel", Short = "Night",
        Bg = Color3.fromRGB(11, 11, 24),
        Surface = Color3.fromRGB(18, 18, 38),
        Card = Color3.fromRGB(25, 25, 52),
        CardHover = Color3.fromRGB(36, 36, 74),
        Accent = Color3.fromRGB(255, 198, 86),
        AccentLight = Color3.fromRGB(255, 234, 168),
        Cyan = Color3.fromRGB(134, 214, 255),
        Pink = Color3.fromRGB(238, 92, 134),
        Green = Color3.fromRGB(76, 228, 172),
        Amber = Color3.fromRGB(255, 206, 94),
        Red = Color3.fromRGB(255, 98, 126),
        TextMain = Color3.fromRGB(248, 248, 255),
        TextSub = Color3.fromRGB(172, 178, 216),
        Stroke = Color3.fromRGB(74, 72, 124),
    },
    Aurora = {
        Label = "Aurora", Short = "Aurora",
        Bg = Color3.fromRGB(10, 11, 20),
        Surface = Color3.fromRGB(16, 18, 33),
        Card = Color3.fromRGB(21, 24, 43),
        CardHover = Color3.fromRGB(32, 35, 64),
        Accent = Color3.fromRGB(154, 108, 255),
        AccentLight = Color3.fromRGB(206, 178, 255),
        Cyan = Color3.fromRGB(68, 212, 255),
        Pink = Color3.fromRGB(255, 126, 196),
        Green = Color3.fromRGB(62, 232, 166),
        Amber = Color3.fromRGB(255, 184, 72),
        Red = Color3.fromRGB(255, 98, 126),
        TextMain = Color3.fromRGB(246, 248, 255),
        TextSub = Color3.fromRGB(158, 168, 206),
        Stroke = Color3.fromRGB(58, 64, 108),
    },
}

-- ============================================================================
-- CẤU HÌNH TRUNG TÂM (7 CHẾ ĐỘ ĐẦY ĐỦ • NOEL EDITION BY YUSEI)
-- ============================================================================
local CONFIG = {
    HubName = "YuseiHub",
    Author = "by Yusei",
    Version = "v7.0 NOEL",
    Key = "bananahubcrackedbyx2rune",
    LoaderUrl = "https://api.luaw.dev/files/v2/loaders/2fjgshkp97ydh9x546qfax2ytxywuvqx.lua",
    MaxRetries = 3,
    ConfigFolder = "YuseiHub",
    ConfigFile = "YuseiHub/settings_v7_noel.json",
    CatIconId = "",
    AutoHideChangelog = false,
    Theme = THEMES.Noel,
    UpdateLog = {
        Version = "v7.0 Noel Edition ❄ • by Yusei",
        Subtitle = "Có gì mới ❄ YuseiHub Noel by Yusei",
        CloseButton = "Đóng thông báo",
        Sections = {
            ["main bf"] = "• YuseiHub Main Noel ❄",
            ["kaitun levi"] = "• Kaitun Leviathan Noel ❄",
            ["kaitun"] = "• Kaitun Max Noel ❄",
        },
        Lines = {
            { match = "improve ui loading",          text = "Nâng cấp giao diện YuseiHub v7.0 Noel Tuyết Rơi 60fps siêu mượt (by Yusei)" },
            { match = "improve protect boat",        text = "Mèo Mũ Ông Già Noel + Dây Đèn Nháy + 6 Theme Giáng Sinh Live + 0% Lag" },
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
        accent = Color3.fromRGB(235, 58, 84),
        accent2 = Color3.fromRGB(255, 204, 118),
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
        accent = Color3.fromRGB(52, 222, 146),
        accent2 = Color3.fromRGB(255, 210, 104),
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
        accent = Color3.fromRGB(255, 196, 84),
        accent2 = Color3.fromRGB(242, 78, 108),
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
        accent2 = Color3.fromRGB(255, 206, 128),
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
        accent2 = Color3.fromRGB(255, 208, 118),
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
        accent = Color3.fromRGB(122, 208, 255),
        accent2 = Color3.fromRGB(68, 232, 168),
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
        accent = Color3.fromRGB(255, 102, 146),
        accent2 = Color3.fromRGB(152, 234, 255),
        desc = "UI Fluent Noel mượt nhẹ + Portal Teleport, Farm & Raid",
    },
}

-- ============================================================================
-- LƯU & ĐỌC CÀI ĐẶT (THEME NOEL, HOTKEY, VỊ TRÍ MÈO, FPS CAP, BLUR, SOUND)
-- ============================================================================
local Settings = {
    SafeBoot = true,
    ReskinUI = true,
    AntiAFK = true,
    UltraSmooth = true,
    GlassBlur = false,
    SoundFX = true,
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
    if not THEMES[Settings.ThemeName] then
        Settings.ThemeName = "Noel"
    end
    CONFIG.Theme = THEMES[Settings.ThemeName]
end

local function saveSettings()
    if not (writefile and makefolder and isfolder) then return end
    pcall(function()
        if not isfolder(CONFIG.ConfigFolder) then
            makefolder(CONFIG.ConfigFolder)
        end
        writefile(CONFIG.ConfigFile, HttpService:JSONEncode(Settings))
    end)
end

loadSettings()

-- ============================================================================
-- TWEEN MANAGER + RIPPLE + SOUND FX NHẸ (0% XUNG ĐỘT, 0% LAG)
-- ============================================================================
local activeTweens = setmetatable({}, { __mode = "k" })
local uiSoundObj = nil

local function playTween(inst, info, props, slot)
    if not (inst and inst.Parent) then return nil end
    local bucket = activeTweens[inst]
    if not bucket then
        bucket = {}
        activeTweens[inst] = bucket
    end
    local key = slot or "_default"
    local prev = bucket[key]
    if prev then
        pcall(function() prev:Cancel() end)
    end
    local tw = TweenService:Create(inst, info, props)
    bucket[key] = tw
    tw:Play()
    return tw
end

local function playClickSound(pitch)
    if not Settings.SoundFX then return end
    pcall(function()
        if not (uiSoundObj and uiSoundObj.Parent) then
            uiSoundObj = Instance.new("Sound")
            uiSoundObj.Name = "YuseiClickFX"
            uiSoundObj.SoundId = "rbxassetid://6895079853"
            uiSoundObj.Volume = 0.14
            uiSoundObj.Parent = SoundService
        end
        uiSoundObj.PlaybackSpeed = pitch or 1.15
        local okLocal = pcall(function() SoundService:PlayLocalSound(uiSoundObj) end)
        if not okLocal then
            uiSoundObj:Play()
        end
    end)
end

local function spawnRipple(btn, color)
    if not (btn and btn.Parent) then return end
    -- Đảm bảo sóng Ripple luôn bị cắt gọn đúng bo góc của nút kể cả khi nút không bật ClipsDescendants (như nút tròn CatBtn)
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
            local btnCorner = btn:FindFirstChildOfClass("UICorner")
            if btnCorner then
                Instance.new("UICorner", clip).CornerRadius = btnCorner.CornerRadius
            end
        end
        host = clip
    end
    local ripple = Instance.new("Frame")
    ripple.Name = "YuseiRipple"
    ripple.AnchorPoint = Vector2.new(0.5, 0.5)
    ripple.Position = UDim2.fromScale(0.5, 0.5)
    ripple.Size = UDim2.fromOffset(8, 8)
    ripple.BackgroundColor3 = color or CONFIG.Theme.AccentLight
    ripple.BackgroundTransparency = 0.55
    ripple.BorderSizePixel = 0
    ripple.Active = false
    ripple.ZIndex = (host.ZIndex or 3) + 1
    ripple.Parent = host
    Instance.new("UICorner", ripple).CornerRadius = UDim.new(1, 0)

    local targetDia = math.max(btn.AbsoluteSize.X, btn.AbsoluteSize.Y) * 1.45
    local tw = TweenService:Create(
        ripple,
        TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {
            Size = UDim2.fromOffset(targetDia, targetDia),
            BackgroundTransparency = 1,
        }
    )
    tw.Completed:Connect(function()
        if ripple and ripple.Parent then ripple:Destroy() end
    end)
    tw:Play()
end

-- ============================================================================
-- TƯƠNG THÍCH EXECUTOR, FPS CAP, BLUR & TỐI ƯU SIÊU MƯỢT (CÓ KHÔI PHỤC)
-- ============================================================================
local persistentConnections = {}
local guiParent = (gethui and gethui()) or CoreGui
local antiAfkConn = nil
local render3DEnabled = true
local graphicsSnapshot = nil
local glassBlurInst = nil

local function getExecutorName()
    if type(identifyexecutor) == "function" then
        local ok, name = pcall(identifyexecutor)
        if ok and type(name) == "string" and name ~= "" then
            return name
        end
    end
    return "Executor"
end

local function resolveHttpRequest()
    local fn = env.http_request
        or http_request
        or request
        or (syn and syn.request)
        or (http and http.request)
        or (fluxus and fluxus.request)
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
            if not (glassBlurInst and glassBlurInst.Parent) then
                local old = Lighting:FindFirstChild("YuseiHubGlassBlur")
                if old then old:Destroy() end
                glassBlurInst = Instance.new("BlurEffect")
                glassBlurInst.Name = "YuseiHubGlassBlur"
                glassBlurInst.Size = 0
                glassBlurInst.Parent = Lighting
            end
            glassBlurInst.Enabled = true
            playTween(glassBlurInst, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = 9 }, "blur")
        elseif glassBlurInst and glassBlurInst.Parent then
            playTween(glassBlurInst, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Size = 0 }, "blur")
            task.delay(0.19, function()
                if glassBlurInst and glassBlurInst.Parent and (not Settings.GlassBlur or not menuOpen) then
                    glassBlurInst.Enabled = false
                end
            end)
        end
    end)
end

local function setAntiAFK(enabled)
    if enabled then
        if antiAfkConn then return end
        env.__YuseiHub_AntiAFK = true
        antiAfkConn = LocalPlayer.Idled:Connect(function()
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new(0, 0))
            end)
        end)
        table.insert(persistentConnections, antiAfkConn)
    else
        env.__YuseiHub_AntiAFK = false
        if antiAfkConn then
            pcall(function() antiAfkConn:Disconnect() end)
            antiAfkConn = nil
        end
    end
end

local function setUltraSmoothFPS(enabled)
    pcall(function()
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if enabled then
            if not graphicsSnapshot then
                graphicsSnapshot = {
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
                    if v ~= glassBlurInst and (v:IsA("BloomEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect")) then
                        graphicsSnapshot.Effects[v] = v.Enabled
                    elseif v:IsA("Atmosphere") then
                        graphicsSnapshot.Effects[v] = v.Density
                    end
                end
            end
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
            for _, v in ipairs(Lighting:GetChildren()) do
                if v ~= glassBlurInst and (v:IsA("BloomEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect")) then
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
        elseif graphicsSnapshot then
            Lighting.GlobalShadows = graphicsSnapshot.GlobalShadows
            Lighting.FogEnd = graphicsSnapshot.FogEnd
            for inst, val in pairs(graphicsSnapshot.Effects) do
                if inst and inst.Parent then
                    if inst:IsA("Atmosphere") then inst.Density = val else inst.Enabled = val end
                end
            end
            if terrain and graphicsSnapshot.Terrain then
                terrain.WaterWaveSize = graphicsSnapshot.Terrain.WaterWaveSize
                terrain.WaterWaveSpeed = graphicsSnapshot.Terrain.WaterWaveSpeed
                terrain.WaterReflectance = graphicsSnapshot.Terrain.WaterReflectance
                terrain.WaterTransparency = graphicsSnapshot.Terrain.WaterTransparency
            end
        end
    end)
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
                ["Saber"] = true,
                ["Godhuman"] = true,
                ["Skull Guitar"] = true,
                ["Mirror Fractal"] = true,
                ["Cursed Dual Katana"] = true,
                ["Upgrade Race V2-V3"] = true,
                ["Auto Pull Lever"] = true,
            },
            ["Buy Haki"] = {
                ["Enhancement"] = true,
                ["Skyjump"] = true,
                ["Flash Step"] = true,
                ["Observation"] = true,
            },
        }
    elseif routeObj.id == "farmfruit" and type(env.Setting) ~= "table" then
        env.Setting = {
            ["White Screen"] = false,
            ["Delay Hop"] = 5,
            ["Webhook"] = { ["Enabled"] = false, ["Url"] = "" },
            ["Auto Store Fruit"] = true,
            ["Auto Random Fruit"] = true,
            ["Auto Eat Fruit"] = false,
            ["Fruit Hop"] = true,
        }
    elseif routeObj.id == "kaitun_levi" and type(env.Config) ~= "table" then
        env.Config = {
            ["White Screen"] = false,
            ["Select Team"] = "Pirates",
            ["Auto Buy Boat"] = true,
            ["Auto Shoot Heart"] = true,
            ["Auto Light Torch"] = true,
            ["Protect Boat"] = true,
            ["FPS Boost"] = false,
        }
    end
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
                Headers = { ["User-Agent"] = "YuseiHub-v6.0/Yusei" },
            })
            if ok and type(res) == "table" and type(res.Body) == "string" and #res.Body > 20 then
                local code = res.StatusCode or 200
                if code >= 200 and code < 300 then
                    return res.Body, nil
                end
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
-- ICON MÈO CUTE VECTOR PRO (CHỚP MẮT + VẪY TAI + RÂU MÈO + MIỆNG ω • 0% LAG)
-- ============================================================================
local function mountCatVector(parentFrame, sizeScale, enablePlayfulAnim, isVisibleFn)
    local s = sizeScale or 1

    local oldCat = parentFrame:FindFirstChild("YuseiCatRig")
    if oldCat then oldCat:Destroy() end

    local rig = Instance.new("Frame")
    rig.Name = "YuseiCatRig"
    rig.AnchorPoint = Vector2.new(0.5, 0.5)
    rig.Position = UDim2.new(0.5, 0, 0.52, 0)
    rig.Size = UDim2.fromOffset(math.floor(36 * s), math.floor(34 * s))
    rig.BackgroundTransparency = 1
    rig.Active = false
    rig.ZIndex = (parentFrame.ZIndex or 1) + 2
    rig.Parent = parentFrame

    if CONFIG.CatIconId ~= "" then
        local img = Instance.new("ImageLabel")
        img.Name = "CatCustomImg"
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
        local baseZ = rig.ZIndex

        local function makeEar(pos, rot)
            local ear = Instance.new("Frame")
            ear.Size = UDim2.fromOffset(math.floor(13 * s), math.floor(13 * s))
            ear.Position = pos
            ear.Rotation = rot
            ear.BackgroundColor3 = Color3.fromRGB(250, 247, 255)
            ear.BorderSizePixel = 0
            ear.Active = false
            ear.ZIndex = baseZ
            ear.Parent = rig
            Instance.new("UICorner", ear).CornerRadius = UDim.new(0, math.max(2, math.floor(3.5 * s)))

            local earIn = Instance.new("Frame")
            earIn.AnchorPoint = Vector2.new(0.5, 0.5)
            earIn.Position = UDim2.new(0.5, 0, 0.56, 0)
            earIn.Size = UDim2.fromOffset(math.floor(6.5 * s), math.floor(6.5 * s))
            earIn.BackgroundColor3 = Color3.fromRGB(255, 130, 194)
            earIn.BorderSizePixel = 0
            earIn.Active = false
            earIn.ZIndex = baseZ + 1
            earIn.Parent = ear
            Instance.new("UICorner", earIn).CornerRadius = UDim.new(0, math.max(1, math.floor(2 * s)))
            return ear
        end

        makeEar(UDim2.fromOffset(math.floor(2 * s), 0), 19)
        local earR = makeEar(UDim2.new(1, -math.floor(15 * s), 0, 0), -19)

        -- Mũ Ông Già Noel Vector cute đội lệch trên đầu Mèo
        local hatWrap = Instance.new("Frame")
        hatWrap.Name = "SantaHat"
        hatWrap.AnchorPoint = Vector2.new(0.5, 1)
        hatWrap.Position = UDim2.new(0.47, 0, 0, math.floor(10.5 * s))
        hatWrap.Size = UDim2.fromOffset(math.floor(22 * s), math.floor(14 * s))
        hatWrap.Rotation = -14
        hatWrap.BackgroundTransparency = 1
        hatWrap.Active = false
        hatWrap.ZIndex = baseZ + 5
        hatWrap.Parent = rig

        local hatCap = Instance.new("Frame")
        hatCap.AnchorPoint = Vector2.new(0.5, 1)
        hatCap.Position = UDim2.new(0.5, 0, 1, -math.max(2, math.floor(2 * s)))
        hatCap.Size = UDim2.fromOffset(math.floor(15 * s), math.floor(11 * s))
        hatCap.Rotation = -8
        hatCap.BackgroundColor3 = Color3.fromRGB(232, 42, 68)
        hatCap.BorderSizePixel = 0
        hatCap.Active = false
        hatCap.ZIndex = baseZ + 5
        hatCap.Parent = hatWrap
        Instance.new("UICorner", hatCap).CornerRadius = UDim.new(0, math.max(3, math.floor(6 * s)))
        local hatGrad = Instance.new("UIGradient", hatCap)
        hatGrad.Rotation = 135
        hatGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 92, 114)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(196, 22, 48)),
        })

        local hatBrim = Instance.new("Frame")
        hatBrim.AnchorPoint = Vector2.new(0.5, 1)
        hatBrim.Position = UDim2.new(0.5, 0, 1, 0)
        hatBrim.Size = UDim2.fromOffset(math.floor(20 * s), math.max(3, math.floor(4.5 * s)))
        hatBrim.BackgroundColor3 = Color3.fromRGB(255, 252, 255)
        hatBrim.BorderSizePixel = 0
        hatBrim.Active = false
        hatBrim.ZIndex = baseZ + 6
        hatBrim.Parent = hatWrap
        Instance.new("UICorner", hatBrim).CornerRadius = UDim.new(1, 0)

        local hatPom = Instance.new("Frame")
        hatPom.AnchorPoint = Vector2.new(0.5, 0.5)
        hatPom.Position = UDim2.new(0.14, 0, 0.28, 0)
        hatPom.Size = UDim2.fromOffset(math.max(4, math.floor(5.5 * s)), math.max(4, math.floor(5.5 * s)))
        hatPom.BackgroundColor3 = Color3.fromRGB(255, 252, 255)
        hatPom.BorderSizePixel = 0
        hatPom.Active = false
        hatPom.ZIndex = baseZ + 7
        hatPom.Parent = hatWrap
        Instance.new("UICorner", hatPom).CornerRadius = UDim.new(1, 0)

        local head = Instance.new("Frame")
        head.AnchorPoint = Vector2.new(0.5, 1)
        head.Position = UDim2.new(0.5, 0, 1, 0)
        head.Size = UDim2.fromOffset(math.floor(32 * s), math.floor(25 * s))
        head.BackgroundColor3 = Color3.fromRGB(252, 250, 255)
        head.BorderSizePixel = 0
        head.Active = false
        head.ZIndex = baseZ + 2
        head.Parent = rig
        Instance.new("UICorner", head).CornerRadius = UDim.new(1, 0)

        local headGrad = Instance.new("UIGradient", head)
        headGrad.Rotation = 90
        headGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(234, 226, 252)),
        })

        local eyeH = math.max(4, math.floor(6.5 * s))
        local eyeW = math.max(3, math.floor(5.2 * s))

        local function makeEye(xPos)
            local eye = Instance.new("Frame")
            eye.AnchorPoint = Vector2.new(0.5, 0.5)
            eye.Size = UDim2.fromOffset(eyeW, eyeH)
            eye.Position = xPos
            eye.BackgroundColor3 = Color3.fromRGB(82, 54, 226)
            eye.BorderSizePixel = 0
            eye.Active = false
            eye.ZIndex = baseZ + 3
            eye.Parent = head
            Instance.new("UICorner", eye).CornerRadius = UDim.new(1, 0)

            local eGrad = Instance.new("UIGradient", eye)
            eGrad.Rotation = 90
            eGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(58, 36, 178)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(134, 96, 255)),
            })

            local shine1 = Instance.new("Frame")
            shine1.Size = UDim2.fromOffset(math.max(2, math.floor(2.2 * s)), math.max(2, math.floor(2.2 * s)))
            shine1.Position = UDim2.fromOffset(1, 1)
            shine1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            shine1.BorderSizePixel = 0
            shine1.Active = false
            shine1.ZIndex = baseZ + 4
            shine1.Parent = eye
            Instance.new("UICorner", shine1).CornerRadius = UDim.new(1, 0)

            local shine2 = Instance.new("Frame")
            shine2.AnchorPoint = Vector2.new(1, 1)
            shine2.Size = UDim2.fromOffset(math.max(1, math.floor(1.3 * s)), math.max(1, math.floor(1.3 * s)))
            shine2.Position = UDim2.new(1, -1, 1, -1)
            shine2.BackgroundColor3 = Color3.fromRGB(190, 238, 255)
            shine2.BackgroundTransparency = 0.2
            shine2.BorderSizePixel = 0
            shine2.Active = false
            shine2.ZIndex = baseZ + 4
            shine2.Parent = eye
            Instance.new("UICorner", shine2).CornerRadius = UDim.new(1, 0)
            return eye
        end

        local eyeL = makeEye(UDim2.fromOffset(math.floor(9.6 * s), math.floor(11.2 * s)))
        local eyeR = makeEye(UDim2.new(1, -math.floor(9.6 * s), 0, math.floor(11.2 * s)))

        for _, bp in ipairs({ UDim2.fromOffset(math.floor(3 * s), math.floor(14.5 * s)), UDim2.new(1, -math.floor(8.5 * s), 0, math.floor(14.5 * s)) }) do
            local bl = Instance.new("Frame")
            bl.Size = UDim2.fromOffset(math.max(3, math.floor(5.5 * s)), math.max(2, math.floor(3 * s)))
            bl.Position = bp
            bl.BackgroundColor3 = Color3.fromRGB(255, 122, 188)
            bl.BackgroundTransparency = 0.28
            bl.BorderSizePixel = 0
            bl.Active = false
            bl.ZIndex = baseZ + 3
            bl.Parent = head
            Instance.new("UICorner", bl).CornerRadius = UDim.new(1, 0)
        end

        local nose = Instance.new("Frame")
        nose.AnchorPoint = Vector2.new(0.5, 0)
        nose.Position = UDim2.new(0.5, 0, 0, math.floor(13.8 * s))
        nose.Size = UDim2.fromOffset(math.max(2, math.floor(4 * s)), math.max(2, math.floor(2.6 * s)))
        nose.BackgroundColor3 = Color3.fromRGB(255, 102, 166)
        nose.BorderSizePixel = 0
        nose.Active = false
        nose.ZIndex = baseZ + 3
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
            mouth.TextColor3 = Color3.fromRGB(142, 92, 178)
            mouth.Active = false
            mouth.ZIndex = baseZ + 3
            mouth.Parent = head

            for _, side in ipairs({ -1, 1 }) do
                for row = 0, 1 do
                    local whisk = Instance.new("Frame")
                    whisk.AnchorPoint = Vector2.new(side == -1 and 1 or 0, 0.5)
                    whisk.Position = side == -1
                        and UDim2.fromOffset(math.floor(2.2 * s), math.floor((14.5 + row * 3.2) * s))
                        or UDim2.new(1, -math.floor(2.2 * s), 0, math.floor((14.5 + row * 3.2) * s))
                    whisk.Size = UDim2.fromOffset(math.max(3, math.floor(5.5 * s)), 1)
                    whisk.Rotation = side * (row == 0 and -9 or 8)
                    whisk.BackgroundColor3 = Color3.fromRGB(186, 174, 218)
                    whisk.BackgroundTransparency = 0.25
                    whisk.BorderSizePixel = 0
                    whisk.Active = false
                    whisk.ZIndex = baseZ + 3
                    whisk.Parent = head
                end
            end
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
        TweenService:Create(
            rig,
            TweenInfo.new(1.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
            { Position = UDim2.new(0.5, 0, 0.45, 0), Rotation = 5 }
        ):Play()
    end

    return rig
end

-- ============================================================================
-- 7 ICON VECTOR ĐỘC QUYỀN CHO TỪNG CHẾ ĐỘ (NÉT 100%, KHÔNG PHỤ THUỘC ASSET ID)
-- ============================================================================
local function mountRouteIcon(parentBox, route)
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
        dot(18, 4, 0, 7, c1, 2, 0)
        dot(5, 11, -6, 1, c1, 2, -16)
        dot(5, 14, 0, -1, c2, 2, 0)
        dot(5, 11, 6, 1, c1, 2, 16)
        dot(4, 4, 0, -9, Color3.new(1, 1, 1), 4, 0)
    elseif kind == "bolt" then
        dot(6, 13, 2, -4, c1, 2, 24)
        dot(10, 4, 0, 0, c2, 2, 0)
        dot(6, 13, -2, 5, c2, 2, 24)
    elseif kind == "fruit" then
        local orb = dot(17, 17, 0, 2, c1, 12, 0)
        local og = Instance.new("UIGradient", orb)
        og.Rotation = 45
        og.Color = ColorSequence.new(c1, c2)
        dot(5, 5, -3, 0, Color3.fromRGB(255, 245, 225), 6, 0).BackgroundTransparency = 0.35
        dot(3, 6, 0, -9, Color3.fromRGB(98, 232, 148), 2, 16)
        dot(6, 3, 4, -8, Color3.fromRGB(98, 232, 148), 2, -24)
    elseif kind == "wave" then
        local ring = dot(18, 18, 0, 0, c1, 12, 0)
        ring.BackgroundTransparency = 0.72
        local rs = Instance.new("UIStroke", ring)
        rs.Color = c1
        rs.Thickness = 2
        dot(11, 11, 0, 0, c2, 3, 45)
        dot(5, 5, 0, 0, Color3.new(1, 1, 1), 3, 45)
    elseif kind == "pumpkin" then
        dot(9, 14, -5, 2, c1, 6, 0)
        dot(9, 14, 5, 2, c1, 6, 0)
        dot(11, 15, 0, 2, c1, 6, 0)
        dot(3, 5, 0, -8, Color3.fromRGB(102, 224, 128), 2, 10)
        dot(3, 3, -4, 1, Color3.fromRGB(30, 14, 42), 1, 45)
        dot(3, 3, 4, 1, Color3.fromRGB(30, 14, 42), 1, 45)
        dot(8, 2, 0, 6, Color3.fromRGB(255, 236, 146), 1, 0)
    elseif kind == "portal" then
        local outer = dot(20, 20, 0, 0, c1, 14, 0)
        outer.BackgroundTransparency = 0.78
        local os1 = Instance.new("UIStroke", outer)
        os1.Color = c1
        os1.Thickness = 2
        local inner = dot(11, 11, 0, 0, c2, 10, 0)
        inner.BackgroundTransparency = 0.25
        dot(5, 5, 0, 0, Color3.new(1, 1, 1), 6, 0)
    else
        dot(4, 18, 0, 0, c1, 3, 0)
        dot(18, 4, 0, 0, c2, 3, 0)
        dot(9, 9, 0, 0, Color3.new(1, 1, 1), 3, 45)
    end
end

local function attachBananaStyleBounce(clickableObj, targetRig, glowStroke)
    if not clickableObj or clickableObj:GetAttribute("__YuseiBounceAttached") then return end
    clickableObj:SetAttribute("__YuseiBounceAttached", true)

    local uiScale = clickableObj:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", clickableObj)
    local hovered = false

    local c1 = clickableObj.MouseEnter:Connect(function()
        hovered = true
        playTween(uiScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.12 }, "scale")
        if glowStroke then
            playTween(glowStroke, TweenInfo.new(0.18), { Thickness = 3.2, Transparency = 0 }, "stroke")
        end
    end)

    local c2 = clickableObj.MouseLeave:Connect(function()
        hovered = false
        playTween(uiScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
        if glowStroke then
            playTween(glowStroke, TweenInfo.new(0.18), { Thickness = 2.4, Transparency = 0.12 }, "stroke")
        end
    end)

    local c3 = clickableObj.MouseButton1Down:Connect(function()
        playTween(uiScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.88 }, "scale")
    end)

    local c4 = clickableObj.MouseButton1Up:Connect(function()
        if not clickableObj:GetAttribute("__YuseiDragging") then
            spawnRipple(clickableObj, CONFIG.Theme.AccentLight)
        end
        playTween(uiScale, TweenInfo.new(0.28, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Scale = hovered and 1.12 or 1,
        }, "scale")
    end)

    if glowStroke then
        local grad = glowStroke:FindFirstChildOfClass("UIGradient")
        if grad then
            TweenService:Create(
                grad,
                TweenInfo.new(3.4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
                { Rotation = 360 }
            ):Play()
        end
    end

    table.insert(persistentConnections, c1)
    table.insert(persistentConnections, c2)
    table.insert(persistentConnections, c3)
    table.insert(persistentConnections, c4)
end

-- ============================================================================
-- ENGINE HIỆU ỨNG NOEL 60FPS THUẦN C++ (TUYẾT RƠI PARALLAX + DÂY ĐÈN NHÁY)
-- Dùng chung cho Loader VÀ toàn bộ Hub ngoài (mainbf, kaitunbf, farmfruit, kaitun_levi)
-- ============================================================================
local NoelFX = {}

function NoelFX.MountSnowfall(parent, flakeCount, zIdx)
    if not (parent and parent.Parent) then return nil end
    if parent:FindFirstChild("YuseiNoelSnowLayer") then return parent.YuseiNoelSnowLayer end
    local layer = Instance.new("Frame")
    layer.Name = "YuseiNoelSnowLayer"
    layer.Size = UDim2.fromScale(1, 1)
    layer.BackgroundTransparency = 1
    layer.BorderSizePixel = 0
    layer.ClipsDescendants = true
    layer.Active = false
    layer.ZIndex = zIdx or 1
    layer.Parent = parent

    local count = flakeCount or 16
    for i = 1, count do
        local tier = (i % 3) -- 0: xa nhỏ, 1: vừa sáng, 2: gần bokeh
        local sz = (tier == 0 and 3) or (tier == 1 and 5) or 7
        local startX = ((i * 37 + tier * 19) % 96) / 100 + 0.02
        local drift = (tier == 0 and 0.04) or (tier == 1 and 0.07) or -0.05
        local dur = (tier == 0 and (10.5 + (i % 4))) or (tier == 1 and (7.2 + (i % 3) * 0.9)) or (5.6 + (i % 3) * 0.8)
        local flake = Instance.new("Frame")
        flake.Name = "Flake"
        flake.AnchorPoint = Vector2.new(0.5, 0.5)
        flake.Position = UDim2.new(startX, 0, -0.08 - ((i % 5) * 0.05), 0)
        flake.Size = UDim2.fromOffset(sz, sz)
        flake.BackgroundColor3 = (i % 4 == 0) and Color3.fromRGB(204, 240, 255) or Color3.fromRGB(255, 252, 255)
        flake.BackgroundTransparency = (tier == 0 and 0.56) or (tier == 1 and 0.34) or 0.72
        flake.BorderSizePixel = 0
        flake.Active = false
        flake.ZIndex = zIdx or 1
        flake.Parent = layer
        Instance.new("UICorner", flake).CornerRadius = UDim.new(1, 0)

        TweenService:Create(
            flake,
            TweenInfo.new(dur, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false, (i * 0.42) % 4.5),
            { Position = UDim2.new(math.clamp(startX + drift, 0.02, 0.98), 0, 1.12, 0) }
        ):Play()
    end
    return layer
end

function NoelFX.MountGarland(parent, bulbCount, zIdx)
    if not (parent and parent.Parent) then return nil end
    if parent:FindFirstChild("YuseiNoelGarland") then return parent.YuseiNoelGarland end
    local bar = Instance.new("Frame")
    bar.Name = "YuseiNoelGarland"
    bar.Position = UDim2.fromOffset(0, 0)
    bar.Size = UDim2.new(1, 0, 0, 14)
    bar.BackgroundTransparency = 1
    bar.BorderSizePixel = 0
    bar.Active = false
    bar.ZIndex = zIdx or 8
    bar.Parent = parent

    local wire = Instance.new("Frame")
    wire.Position = UDim2.new(0, 14, 0, 2)
    wire.Size = UDim2.new(1, -28, 0, 1)
    wire.BackgroundColor3 = Color3.fromRGB(110, 68, 76)
    wire.BackgroundTransparency = 0.45
    wire.BorderSizePixel = 0
    wire.Active = false
    wire.ZIndex = zIdx or 8
    wire.Parent = bar

    local palette = {
        Color3.fromRGB(255, 76, 98),   -- Đỏ Noel
        Color3.fromRGB(255, 212, 104), -- Vàng sao
        Color3.fromRGB(72, 236, 156),  -- Xanh thông
        Color3.fromRGB(134, 228, 255), -- Xanh băng
    }
    local n = bulbCount or 11
    for i = 1, n do
        local frac = i / (n + 1)
        local sag = math.floor(math.sin(frac * math.pi) * 4 + 0.5)
        local col = palette[((i - 1) % #palette) + 1]

        local glow = Instance.new("Frame")
        glow.AnchorPoint = Vector2.new(0.5, 0.5)
        glow.Position = UDim2.new(frac, 0, 0, 5 + sag)
        glow.Size = UDim2.fromOffset(12, 12)
        glow.BackgroundColor3 = col
        glow.BackgroundTransparency = 0.72
        glow.BorderSizePixel = 0
        glow.Active = false
        glow.ZIndex = (zIdx or 8)
        glow.Parent = bar
        Instance.new("UICorner", glow).CornerRadius = UDim.new(1, 0)

        local bulb = Instance.new("Frame")
        bulb.AnchorPoint = Vector2.new(0.5, 0.5)
        bulb.Position = UDim2.new(frac, 0, 0, 5 + sag)
        bulb.Size = UDim2.fromOffset(5, 6)
        bulb.BackgroundColor3 = col
        bulb.BackgroundTransparency = 0.08
        bulb.BorderSizePixel = 0
        bulb.Active = false
        bulb.ZIndex = (zIdx or 8) + 1
        bulb.Parent = bar
        Instance.new("UICorner", bulb).CornerRadius = UDim.new(1, 0)

        local dur = 1.1 + ((i % 3) * 0.35)
        local delaySec = (i % 4) * 0.28
        TweenService:Create(glow, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, delaySec), {
            BackgroundTransparency = 0.94,
            Size = UDim2.fromOffset(7, 7),
        }):Play()
        TweenService:Create(bulb, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, delaySec), {
            BackgroundTransparency = 0.45,
        }):Play()
    end
    return bar
end

function NoelFX.MountSpecularRim(parent, zIdx)
    if not (parent and parent.Parent) then return nil end
    if parent:FindFirstChild("YuseiSpecularRim") then return parent.YuseiSpecularRim end
    local rim = Instance.new("Frame")
    rim.Name = "YuseiSpecularRim"
    rim.Position = UDim2.new(0, 18, 0, 0)
    rim.Size = UDim2.new(1, -36, 0, 1)
    rim.BackgroundColor3 = Color3.fromRGB(255, 248, 245)
    rim.BackgroundTransparency = 0.52
    rim.BorderSizePixel = 0
    rim.Active = false
    rim.ZIndex = zIdx or 9
    rim.Parent = parent
    local g = Instance.new("UIGradient", rim)
    g.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.25, 0.25),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(0.75, 0.25),
        NumberSequenceKeypoint.new(1, 1),
    })
    return rim
end

-- ============================================================================
-- ENGINE ĐỔI FULL UI NOEL CHO HUB NGOÀI (MAINBF • KAITUN • FARMFRUIT • LEVI)
-- Tự biến nền đen khô khan thành Noel Velvet Glass + Tuyết Rơi + Đèn Nháy + Mèo Noel
-- ============================================================================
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
}

local function trimText(s)
    return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function isBananaYellow(c)
    if typeof(c) ~= "Color3" then return false end
    return (c.R >= 0.72 and c.G >= 0.52 and c.B <= 0.38)
        or (c.R >= 0.85 and c.G >= 0.70 and c.B <= 0.45)
end

local function isPlainDarkPanel(c)
    if typeof(c) ~= "Color3" then return false end
    local maxC = math.max(c.R, c.G, c.B)
    local minC = math.min(c.R, c.G, c.B)
    return maxC <= 0.26 and (maxC - minC) <= 0.08
end

local function decorateExternalNoelWindow(frame)
    if not (frame and frame.Parent) or frame:GetAttribute("__YuseiNoelWin") then return end
    if not frame:IsA("Frame") then return end
    local w, h = frame.AbsoluteSize.X, frame.AbsoluteSize.Y
    if w < 340 or h < 210 then return end
    -- Chỉ trang trí khung chính (không áp dụng cho phần tử trong suốt hoặc khung con nhỏ)
    if frame.BackgroundTransparency >= 0.92 then return end
    -- Kiểm tra cha không phải đã được trang trí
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
    if not frame:FindFirstChildOfClass("UICorner") and w < 900 then
        Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 16)
    end
    local st = frame:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", frame)
    st.Thickness = 2
    st.Color = Color3.new(1, 1, 1)
    st.Transparency = 0.14
    local gr = st:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient", st)
    gr.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, t.Accent),
        ColorSequenceKeypoint.new(0.35, t.AccentLight),
        ColorSequenceKeypoint.new(0.68, t.Cyan),
        ColorSequenceKeypoint.new(1, t.Accent),
    })
    TweenService:Create(gr, TweenInfo.new(6.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 360 }):Play()

    -- Gắn tuyết rơi 60fps C++ + Dây đèn nháy Noel + Ánh kính Specular ngay trên UI mainbf/kaitun/farmfruit/levi
    local baseZ = frame.ZIndex or 1
    NoelFX.MountSnowfall(frame, 14, baseZ)
    NoelFX.MountGarland(frame, math.clamp(math.floor(w / 56), 7, 13), baseZ + 6)
    NoelFX.MountSpecularRim(frame, baseZ + 7)
end

local function findChangelogModal(obj)
    local cur = obj
    for _ = 1, 5 do
        if not cur or not cur.Parent then break end
        if cur:IsA("ScreenGui") then return cur end
        if cur:IsA("Frame") and cur.AbsoluteSize.X >= 320 and cur.AbsoluteSize.Y >= 240 then
            return cur
        end
        cur = cur.Parent
    end
    return obj.Parent
end

local function reskinTextAndAuthor(obj)
    if not obj or not obj.Parent then return end
    if not (obj:IsA("TextLabel") or obj:IsA("TextButton")) then return end

    if isBananaYellow(obj.TextColor3) then
        obj.TextColor3 = CONFIG.Theme.AccentLight
    end

    local txt = obj.Text
    if type(txt) ~= "string" or txt == "" or #txt > 160 then return end

    local trimmed = trimText(txt)
    local lower = trimmed:lower()
    local logCfg = CONFIG.UpdateLog
    local replaced = txt

    if lower:find("banana", 1, true)
        or lower:find("obii", 1, true)
        or lower:find("wzarii", 1, true)
        or lower:find("kismile", 1, true)
        or lower:find("x2rune", 1, true)
        or lower:find("topi", 1, true)
        or lower:find("rjr", 1, true)
        or lower:find("vxeze", 1, true)
        or lower:find("binini", 1, true) then

        replaced = replaced
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s*[Cc][Aa][Tt]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s*[Cc][Aa][Tt]", CONFIG.HubName)
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s+[Ll][Oo][Aa][Dd][Ii][Nn][Gg]", CONFIG.HubName .. " Loading")
            :gsub("[Bb][Ii][Nn][Ii][Nn][Ii]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Tt][Oo][Pp][Ii]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Rr][Jj][Rr]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Vv][Xx][Ee][Zz][Ee]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Bb][Yy]%s+[Oo][Bb][Ii][Ii][%w_]*", CONFIG.Author)
            :gsub("[Bb][Yy]%s+[Ww][Zz][Aa][Rr][Ii][Ii][%w_]*", CONFIG.Author)
            :gsub("[Bb][Yy]%s+[Kk][Ii][Ss][Mm][Ii][Ll][Ee][%w_]*", CONFIG.Author)
            :gsub("[Bb][Yy]%s+[Xx]2[Rr][Uu][Nn][Ee][%w_]*", CONFIG.Author)
            :gsub("[Oo][Bb][Ii][Ii][Yy][Ee][Uu][Ee][Mm]", "Yusei")
            :gsub("[Oo][Bb][Ii][Ii]", "Yusei")
    end

    if replaced == txt then
        if lower == "what's new" or lower == "whats new" then
            if CONFIG.AutoHideChangelog then
                local modal = findChangelogModal(obj)
                if modal then
                    pcall(function()
                        if modal:IsA("ScreenGui") then modal.Enabled = false else modal.Visible = false end
                    end)
                end
            end
            replaced = logCfg.Subtitle
        elseif lower == "close until next update" then
            replaced = logCfg.CloseButton
        elseif trimmed:match("^%d%d%d%d%-%d%d%-%d%d") then
            replaced = logCfg.Version
        else
            local cleanSection = trimText(lower:gsub("^•%s*", ""):gsub("^%*%s*", ""))
            if logCfg.Sections[cleanSection] then
                replaced = logCfg.Sections[cleanSection]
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

    if replaced ~= txt then
        obj.Text = replaced
    end
end

local function tryReplaceBananaIconWithCat(obj, rootScreenGui)
    if not obj or not obj.Parent or obj:GetAttribute("__YuseiCatPatched") then return end
    if not (obj:IsA("ImageLabel") or obj:IsA("ImageButton")) then return end

    local imgStr = tostring(obj.Image or "")
    if imgStr == "" then return end

    local w, h = obj.AbsoluteSize.X, obj.AbsoluteSize.Y
    if w < 24 or h < 24 or w > 96 or h > 96 then return end
    if math.abs(w - h) > 18 then return end

    local nameL = obj.Name:lower()
    local parentL = obj.Parent and obj.Parent.Name:lower() or ""
    local isTopLevelToggle = (obj.Parent == rootScreenGui)
        or (obj.Parent and obj.Parent.Parent == rootScreenGui and obj:IsA("ImageButton"))
        or (obj.Parent and obj.Parent:IsA("TextButton") and obj.Parent.Parent == rootScreenGui)

    local isNamedLogo = nameL:find("logo", 1, true)
        or nameL:find("banana", 1, true)
        or nameL:find("icon", 1, true)
        or nameL:find("toggle", 1, true)
        or nameL:find("open", 1, true)
        or nameL:find("cat", 1, true)
        or parentL:find("logo", 1, true)
        or parentL:find("header", 1, true)
        or parentL:find("top", 1, true)
        or parentL:find("toggle", 1, true)

    local isNearHubTitle = false
    if not (isTopLevelToggle or isNamedLogo) and obj.Parent then
        for _, sib in ipairs(obj.Parent:GetChildren()) do
            if sib:IsA("TextLabel") then
                local st = tostring(sib.Text or ""):lower()
                if st:find("yuseihub", 1, true) or st:find("banana", 1, true) or st:find("what's new", 1, true) or st:find("có gì mới", 1, true) then
                    isNearHubTitle = true
                    break
                end
            end
        end
    end

    if not (isTopLevelToggle or isNamedLogo or isNearHubTitle) then return end

    obj:SetAttribute("__YuseiCatPatched", true)
    obj.ImageTransparency = 1
    obj.BackgroundColor3 = Color3.fromRGB(20, 19, 38)
    obj.BackgroundTransparency = 0

    if not obj:FindFirstChildOfClass("UICorner") then
        Instance.new("UICorner", obj).CornerRadius = UDim.new(1, 0)
    end

    local stroke = obj:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", obj)
    stroke.Thickness = isTopLevelToggle and 2.4 or 1.6
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Transparency = 0.12

    local grad = stroke:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient", stroke)
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
        ColorSequenceKeypoint.new(0.45, CONFIG.Theme.Cyan),
        ColorSequenceKeypoint.new(0.8, CONFIG.Theme.Pink),
        ColorSequenceKeypoint.new(1, CONFIG.Theme.Accent),
    })

    local scaleFit = math.clamp(w / 52, 0.58, 1.15)
    local catRig = mountCatVector(obj, scaleFit, true)

    local clickTarget = obj:IsA("GuiButton") and obj
        or (obj.Parent and obj.Parent:IsA("GuiButton") and obj.Parent)
        or nil
    if clickTarget then
        attachBananaStyleBounce(clickTarget, catRig, stroke)
    end
end

local function reskinSingleElement(item, screenGui)
    if not (item and item.Parent) then return end
    if item:GetAttribute("__YuseiOwned") or item.Name == "YuseiNoelSnowLayer" or item.Name == "YuseiNoelGarland" or item.Name == "YuseiSpecularRim" then return end
    local t = CONFIG.Theme
    if item:IsA("TextLabel") or item:IsA("TextButton") then
        reskinTextAndAuthor(item)
        if item:IsA("TextButton") and item.BackgroundTransparency < 0.85 then
            if isBananaYellow(item.BackgroundColor3) then
                item.BackgroundColor3 = t.Accent
            elseif isPlainDarkPanel(item.BackgroundColor3) and item.AbsoluteSize.X >= 40 and item.AbsoluteSize.Y >= 20 then
                item.BackgroundColor3 = t.Card
            end
        end
    elseif item:IsA("ImageLabel") or item:IsA("ImageButton") then
        tryReplaceBananaIconWithCat(item, screenGui)
        if isBananaYellow(item.ImageColor3) then
            item.ImageColor3 = t.AccentLight
        end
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

local function reskinHubGuiChunked(screenGui)
    if not screenGui or not screenGui.Parent or IGNORED_GUI_NAMES[screenGui.Name] then return end
    if screenGui:GetAttribute("__YuseiReskinWatching") then return end
    screenGui:SetAttribute("__YuseiReskinWatching", true)

    task.spawn(function()
        for _, waitSec in ipairs({ 0.25, 1.0, 2.4 }) do
            task.wait(waitSec)
            if not (screenGui and screenGui.Parent) then return end
            local ok, descList = pcall(function() return screenGui:GetDescendants() end)
            if ok and type(descList) == "table" then
                for i = 1, #descList do
                    reskinSingleElement(descList[i], screenGui)
                    if i % 36 == 0 then task.wait() end
                end
            end
        end
    end)

    local dConn = screenGui.DescendantAdded:Connect(function(inst)
        task.defer(function()
            if inst and inst.Parent then
                reskinSingleElement(inst, screenGui)
            end
        end)
    end)
    table.insert(persistentConnections, dConn)
end

local function enableYuseiReskinWatcher(isHeavy)
    local targets = { CoreGui }
    if gethui then
        pcall(function()
            local h = gethui()
            if h and h ~= CoreGui then table.insert(targets, h) end
        end)
    end

    local delayTime = (isHeavy and Settings.SafeBoot) and 1.6 or 0.3
    task.delay(delayTime, function()
        for _, root in ipairs(targets) do
            for _, child in ipairs(root:GetChildren()) do
                if child:IsA("ScreenGui") and not IGNORED_GUI_NAMES[child.Name] then
                    reskinHubGuiChunked(child)
                end
            end
            local conn = root.ChildAdded:Connect(function(child)
                if child:IsA("ScreenGui") and not IGNORED_GUI_NAMES[child.Name] then
                    reskinHubGuiChunked(child)
                end
            end)
            table.insert(persistentConnections, conn)
        end
    end)
end

-- ============================================================================
-- DYNAMIC ISLAND ULTIMATE (LOADING + THÔNG BÁO TOAST SIÊU MƯỢT)
-- ============================================================================
local function createDynamicIslandLoader(customTitle)
    local old = guiParent:FindFirstChild("YuseiHub_Splash")
    if old then old:Destroy() end

    local splashGui = Instance.new("ScreenGui")
    splashGui.Name = "YuseiHub_Splash"
    splashGui.ResetOnSpawn = false
    splashGui.IgnoreGuiInset = true
    splashGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    splashGui.DisplayOrder = 1005
    splashGui.Parent = guiParent

    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local targetW = math.clamp(vp.X - 32, 260, 368)
    local topY = (vp.X < 760) and 54 or 14

    local pill = Instance.new("Frame")
    pill.AnchorPoint = Vector2.new(0.5, 0)
    pill.Position = UDim2.new(0.5, 0, 0, topY)
    pill.Size = UDim2.fromOffset(124, 34)
    pill.BackgroundColor3 = CONFIG.Theme.Bg
    pill.BackgroundTransparency = 0.04
    pill.BorderSizePixel = 0
    pill.ClipsDescendants = true
    pill.Parent = splashGui
    Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 22)

    local pStroke = Instance.new("UIStroke", pill)
    pStroke.Thickness = 1.6
    pStroke.Color = Color3.fromRGB(255, 255, 255)
    pStroke.Transparency = 0.14

    local pGrad = Instance.new("UIGradient", pStroke)
    pGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
        ColorSequenceKeypoint.new(0.5, CONFIG.Theme.Cyan),
        ColorSequenceKeypoint.new(1, CONFIG.Theme.Pink),
    })
    TweenService:Create(pGrad, TweenInfo.new(2.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
        Rotation = 360,
    }):Play()

    local iconBox = Instance.new("Frame")
    iconBox.Position = UDim2.fromOffset(12, 11)
    iconBox.Size = UDim2.fromOffset(40, 40)
    iconBox.BackgroundColor3 = CONFIG.Theme.Card
    iconBox.BorderSizePixel = 0
    iconBox.Parent = pill
    Instance.new("UICorner", iconBox).CornerRadius = UDim.new(1, 0)
    mountCatVector(iconBox, 0.78, true)

    local title = Instance.new("TextLabel")
    title.Position = UDim2.fromOffset(62, 10)
    title.Size = UDim2.new(1, -126, 0, 18)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 14
    title.TextColor3 = CONFIG.Theme.TextMain
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Text = customTitle or (CONFIG.HubName .. " • " .. CONFIG.Author)
    title.Parent = pill

    local pctLbl = Instance.new("TextLabel")
    pctLbl.AnchorPoint = Vector2.new(1, 0)
    pctLbl.Position = UDim2.new(1, -14, 0, 10)
    pctLbl.Size = UDim2.fromOffset(56, 18)
    pctLbl.BackgroundTransparency = 1
    pctLbl.Font = Enum.Font.GothamBold
    pctLbl.TextSize = 13
    pctLbl.TextColor3 = CONFIG.Theme.Cyan
    pctLbl.TextXAlignment = Enum.TextXAlignment.Right
    pctLbl.Text = "0%"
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
    sub.Parent = pill

    local barBg = Instance.new("Frame")
    barBg.Position = UDim2.fromOffset(62, 47)
    barBg.Size = UDim2.new(1, -76, 0, 5)
    barBg.BackgroundColor3 = CONFIG.Theme.Surface
    barBg.BorderSizePixel = 0
    barBg.Parent = pill
    Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

    local barFill = Instance.new("Frame")
    barFill.Size = UDim2.new(0.04, 0, 1, 0)
    barFill.BackgroundColor3 = Color3.new(1, 1, 1)
    barFill.BorderSizePixel = 0
    barFill.Parent = barBg
    Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

    local barGrad = Instance.new("UIGradient", barFill)
    barGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
        ColorSequenceKeypoint.new(0.5, CONFIG.Theme.AccentLight),
        ColorSequenceKeypoint.new(1, CONFIG.Theme.Cyan),
    })
    NoelFX.MountSnowfall(pill, 6, 1)

    playTween(pill, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(targetW, 62),
    }, "size")

    local api = {}
    function api.Set(msg, progress, color, badgeText)
        if not (splashGui and splashGui.Parent) then return end
        sub.Text = msg
        local p = math.clamp(progress or 0, 0, 1)
        pctLbl.Text = badgeText or (tostring(math.floor(p * 100)) .. "%")
        if color then
            pctLbl.TextColor3 = color
            barFill.BackgroundColor3 = color
        end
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
-- KHỞI CHẠY CHẾ ĐỘ (SIÊU MƯỢT + LƯU MODE GẦN NHẤT + CHỐNG CRASH)
-- ============================================================================
local isLaunching = false
local launchedRouteId = nil

local function findRouteById(rid)
    if type(rid) ~= "string" or rid == "" then return nil end
    local lo = rid:lower()
    for _, r in ipairs(ROUTES) do
        if r.id:lower() == lo then return r end
    end
    return nil
end

local function launchRoute(routeObj, uiStatusCb, beforeExecuteCb)
    if isLaunching then return false end
    isLaunching = true

    local island = createDynamicIslandLoader(CONFIG.HubName .. " • " .. routeObj.name)

    local function report(msg, prog, col)
        island.Set(msg, prog, col)
        if uiStatusCb then pcall(uiStatusCb, msg, prog, col) end
    end

    report("Tối ưu môi trường " .. routeObj.name .. "...", 0.2, routeObj.accent)

    if Settings.SafeBoot then applyPreBootOptimization(routeObj) end
    if Settings.AntiAFK then setAntiAFK(true) end
    if Settings.UltraSmooth then setUltraSmoothFPS(true) end

    env.Key = CONFIG.Key
    env.__BANANA_SCRIPT_ROUTE = routeObj.id
    resolveHttpRequest()

    report("Đang tải " .. routeObj.name .. " (" .. routeObj.id .. ")...", 0.54, CONFIG.Theme.Cyan)

    local targetUrl = routeObj.url or CONFIG.LoaderUrl
    local body, fetchErr = fetchScriptBody(targetUrl, function(attempt, maxTry)
        report(string.format("Mạng chậm, thử lại (%d/%d)...", attempt, maxTry), 0.44, CONFIG.Theme.Amber)
    end)

    if not body then
        isLaunching = false
        report("Lỗi tải: " .. tostring(fetchErr), 1, CONFIG.Theme.Red)
        island.Close(2.6)
        return false
    end

    report("Đang biên dịch siêu mượt...", 0.84, CONFIG.Theme.Green)
    task.wait(0.05)

    local compiled, compileErr = loadstring(body)
    body = nil

    if type(compiled) ~= "function" then
        isLaunching = false
        report("Lỗi biên dịch: " .. tostring(compileErr), 1, CONFIG.Theme.Red)
        island.Close(2.6)
        return false
    end

    launchedRouteId = routeObj.id
    Settings.LastRouteId = routeObj.id
    saveSettings()
    report("Sẵn sàng • Đang mở " .. routeObj.name .. "!", 1, CONFIG.Theme.Green)

    if beforeExecuteCb then pcall(beforeExecuteCb) end
    island.Close(0.85)

    task.delay(routeObj.heavy and 0.28 or 0.12, function()
        if Settings.ReskinUI and routeObj.reskin ~= false then
            enableYuseiReskinWatcher(routeObj.heavy)
        end
        local ok, runErr = pcall(compiled)
        isLaunching = false
        if not ok then
            warn("[" .. CONFIG.HubName .. " " .. CONFIG.Author .. "] Lỗi route '" .. routeObj.id .. "': " .. tostring(runErr))
        end
    end)

    return true
end

-- ============================================================================
-- AUTO-EXECUTE (CHẠY THẲNG KHÔNG CẦN BẤM MENU)
-- ============================================================================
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
-- MÀN HÌNH LOADING KHỞI ĐỘNG NHANH (KHÔNG CHẶN LUỒNG CHÍNH) + DỌN UI CŨ
-- ============================================================================
local bootSplash = createDynamicIslandLoader("❄ YuseiHub Noel • by Yusei")
bootSplash.Set("Đang khởi chạy YuseiHub v7.0 Noel Edition 60fps...", 0.65, CONFIG.Theme.AccentLight)
task.delay(0.18, function()
    bootSplash.Set("❄ Tuyết rơi 60fps • 6 Theme Noel • Mèo Ông Già Noel đã sẵn sàng!", 1, CONFIG.Theme.Green)
    bootSplash.Close(0.55)
end)

for _, oldName in ipairs({ "YuseiHub_Loader_UI", "YuseiHub_CatFloat" }) do
    local found = guiParent:FindFirstChild(oldName)
    if found then found:Destroy() end
end

local uiConnections = {}
local isMenuOpen = true
local isAlive = true
local awaitingHotkey = false
local BASE_W, BASE_H = 648, 504

local gui = Instance.new("ScreenGui")
gui.Name = "YuseiHub_Loader_UI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 1000
gui.Parent = guiParent

-- Khung bọc chính (chứa hào quang đổ bóng mềm phía sau + khung Aurora Glass phía trước)
local mainWrap = Instance.new("Frame")
mainWrap.Name = "MainWrap"
mainWrap.AnchorPoint = Vector2.new(0.5, 0.5)
mainWrap.Position = UDim2.new(0.5, 0, 0.5, 0)
mainWrap.Size = UDim2.fromOffset(BASE_W, BASE_H)
mainWrap.BackgroundTransparency = 1
mainWrap.BorderSizePixel = 0
mainWrap.Parent = gui

local mainScale = Instance.new("UIScale", mainWrap)
mainScale.Scale = 0.86

local mainShadow = Instance.new("Frame")
mainShadow.Name = "OuterGlow"
mainShadow.AnchorPoint = Vector2.new(0.5, 0.5)
mainShadow.Position = UDim2.new(0.5, 0, 0.5, 4)
mainShadow.Size = UDim2.new(1, 22, 1, 22)
mainShadow.BackgroundColor3 = CONFIG.Theme.Accent
mainShadow.BackgroundTransparency = 0.86
mainShadow.BorderSizePixel = 0
mainShadow.Active = false
mainShadow.ZIndex = 1
mainShadow.Parent = mainWrap
Instance.new("UICorner", mainShadow).CornerRadius = UDim.new(0, 28)

-- Hộp chứa chính Aurora Glass
local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.fromScale(0.5, 0.5)
main.Size = UDim2.fromScale(1, 1)
main.BackgroundColor3 = CONFIG.Theme.Bg
main.BackgroundTransparency = 0.04
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.ZIndex = 2
main.Parent = mainWrap
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 22)

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Thickness = 2
mainStroke.Color = Color3.fromRGB(255, 255, 255)
mainStroke.Transparency = 0.14

local mainBorderGrad = Instance.new("UIGradient", mainStroke)
mainBorderGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
    ColorSequenceKeypoint.new(0.35, CONFIG.Theme.AccentLight),
    ColorSequenceKeypoint.new(0.7, CONFIG.Theme.Cyan),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Accent),
})
TweenService:Create(mainBorderGrad, TweenInfo.new(6.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
    Rotation = 360,
}):Play()

-- Tuyết rơi Parallax 3 tầng + Ánh kính Specular đầu khung (C++ TweenService thuần -> 0% lag Lua)
NoelFX.MountSnowfall(main, 16, 1)
NoelFX.MountSpecularRim(main, 9)

-- Hiệu ứng Aurora Glass Orbs trôi mềm (C++ TweenService thuần -> 0% lag Lua)
local orb1, orb2, orb3
do
    local function makeOrb(sizePx, startPos, endPos, col, trans, dur)
        local o = Instance.new("Frame")
        o.AnchorPoint = Vector2.new(0.5, 0.5)
        o.Position = startPos
        o.Size = UDim2.fromOffset(sizePx, sizePx)
        o.BackgroundColor3 = col
        o.BackgroundTransparency = trans
        o.BorderSizePixel = 0
        o.Active = false
        o.ZIndex = 1
        o.Parent = main
        Instance.new("UICorner", o).CornerRadius = UDim.new(1, 0)
        local g = Instance.new("UIGradient", o)
        g.Rotation = 45
        g.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.7, 0.72),
            NumberSequenceKeypoint.new(1, 1),
        })
        TweenService:Create(o, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Position = endPos,
        }):Play()
        return o
    end
    orb1 = makeOrb(260, UDim2.new(0.14, 0, 0.12, 0), UDim2.new(0.28, 0, 0.24, 0), CONFIG.Theme.Accent, 0.88, 7.5)
    orb2 = makeOrb(220, UDim2.new(0.88, 0, 0.22, 0), UDim2.new(0.74, 0, 0.12, 0), CONFIG.Theme.Cyan, 0.90, 9.0)
    orb3 = makeOrb(210, UDim2.new(0.55, 0, 0.96, 0), UDim2.new(0.38, 0, 0.86, 0), CONFIG.Theme.Pink, 0.91, 8.2)
end

local function getTargetScale()
    local cam = workspace.CurrentCamera
    if not cam then return 1 end
    local vp = cam.ViewportSize
    local sx = (vp.X - 28) / BASE_W
    local sy = (vp.Y - 28) / BASE_H
    return math.clamp(math.min(sx, sy, 1), 0.56, 1)
end

do
    local cam = workspace.CurrentCamera
    if cam then
        table.insert(uiConnections, cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            if isAlive and isMenuOpen and mainScale and mainScale.Parent then
                playTween(mainScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = getTargetScale(),
                }, "scale")
            end
        end))
    end
end

-- ============================================================================
-- HEADER + LOGO MÈO + LIVE TELEMETRY (EXECUTOR • FPS • PING • RAM MB)
-- ============================================================================
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 70)
header.BackgroundColor3 = CONFIG.Theme.Surface
header.BackgroundTransparency = 0.16
header.BorderSizePixel = 0
header.ZIndex = 2
header.Parent = main

-- Dây đèn nháy Giáng Sinh lung linh trên viền đầu Header (C++ TweenService)
NoelFX.MountGarland(header, 11, 5)

local headerLine = Instance.new("Frame")
headerLine.Position = UDim2.new(0, 18, 1, -1)
headerLine.Size = UDim2.new(1, -36, 0, 1)
headerLine.BackgroundColor3 = CONFIG.Theme.AccentLight
headerLine.BackgroundTransparency = 0.55
headerLine.BorderSizePixel = 0
headerLine.ZIndex = 2
headerLine.Parent = header

local headerLogo = Instance.new("Frame")
headerLogo.Position = UDim2.fromOffset(18, 16)
headerLogo.Size = UDim2.fromOffset(44, 44)
headerLogo.BackgroundColor3 = CONFIG.Theme.Card
headerLogo.BorderSizePixel = 0
headerLogo.ZIndex = 3
headerLogo.Parent = header
Instance.new("UICorner", headerLogo).CornerRadius = UDim.new(0, 14)

local hlStroke = Instance.new("UIStroke", headerLogo)
hlStroke.Thickness = 1.6
hlStroke.Color = CONFIG.Theme.Accent
mountCatVector(headerLogo, 0.86, true, function() return isMenuOpen end)

local titleLbl = Instance.new("TextLabel")
titleLbl.Position = UDim2.fromOffset(72, 15)
titleLbl.Size = UDim2.fromOffset(128, 24)
titleLbl.BackgroundTransparency = 1
titleLbl.Font = Enum.Font.GothamBlack
titleLbl.TextSize = 21
titleLbl.TextColor3 = Color3.new(1, 1, 1)
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Text = "❄ " .. CONFIG.HubName
titleLbl.ZIndex = 3
titleLbl.Parent = header

local titleGrad = Instance.new("UIGradient", titleLbl)
titleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
    ColorSequenceKeypoint.new(0.55, CONFIG.Theme.AccentLight),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Cyan),
})

local authorPill = Instance.new("TextLabel")
authorPill.Position = UDim2.fromOffset(204, 18)
authorPill.Size = UDim2.fromOffset(82, 19)
authorPill.BackgroundColor3 = CONFIG.Theme.Accent
authorPill.BackgroundTransparency = 0.72
authorPill.Font = Enum.Font.GothamBold
authorPill.TextSize = 9.5
authorPill.TextColor3 = CONFIG.Theme.AccentLight
authorPill.Text = CONFIG.Version
authorPill.ZIndex = 3
authorPill.Parent = header
Instance.new("UICorner", authorPill).CornerRadius = UDim.new(0, 6)

local subLbl = Instance.new("TextLabel")
subLbl.Position = UDim2.fromOffset(72, 41)
subLbl.Size = UDim2.fromOffset(270, 17)
subLbl.BackgroundTransparency = 1
subLbl.Font = Enum.Font.GothamMedium
subLbl.TextSize = 11.5
subLbl.TextColor3 = CONFIG.Theme.TextSub
subLbl.TextXAlignment = Enum.TextXAlignment.Left
subLbl.Text = "Noel Edition ❄ • Giữ/Chuột phải Mèo mở Quick Menu"
subLbl.ZIndex = 3
subLbl.Parent = header

local infoPill = Instance.new("TextLabel")
infoPill.AnchorPoint = Vector2.new(1, 0.5)
infoPill.Position = UDim2.new(1, -94, 0.5, 0)
infoPill.Size = UDim2.fromOffset(188, 27)
infoPill.BackgroundColor3 = CONFIG.Theme.Card
infoPill.Font = Enum.Font.GothamMedium
infoPill.TextSize = 10.5
infoPill.TextColor3 = CONFIG.Theme.Cyan
infoPill.Text = getExecutorName():sub(1, 7) .. " • --fps • --ms • --MB"
infoPill.ZIndex = 3
infoPill.Parent = header
Instance.new("UICorner", infoPill).CornerRadius = UDim.new(0, 9)
local infoPillStroke = Instance.new("UIStroke", infoPill)
infoPillStroke.Color = CONFIG.Theme.Stroke

local minBtn = Instance.new("TextButton")
minBtn.AnchorPoint = Vector2.new(1, 0.5)
minBtn.Position = UDim2.new(1, -55, 0.5, 0)
minBtn.Size = UDim2.fromOffset(30, 30)
minBtn.BackgroundColor3 = CONFIG.Theme.Card
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.TextColor3 = Color3.fromRGB(200, 212, 242)
minBtn.Text = "—"
minBtn.AutoButtonColor = false
minBtn.ZIndex = 3
minBtn.Parent = header
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 9)

local closeBtn = Instance.new("TextButton")
closeBtn.AnchorPoint = Vector2.new(1, 0.5)
closeBtn.Position = UDim2.new(1, -18, 0.5, 0)
closeBtn.Size = UDim2.fromOffset(30, 30)
closeBtn.BackgroundColor3 = Color3.fromRGB(52, 22, 36)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 15
closeBtn.TextColor3 = CONFIG.Theme.Red
closeBtn.Text = "×"
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 3
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 9)

for _, hb in ipairs({
    { btn = minBtn, base = function() return CONFIG.Theme.Card end, hover = function() return CONFIG.Theme.CardHover end },
    { btn = closeBtn, base = function() return Color3.fromRGB(52, 22, 36) end, hover = function() return Color3.fromRGB(82, 28, 48) end },
}) do
    hb.btn.MouseEnter:Connect(function()
        playTween(hb.btn, TweenInfo.new(0.14), { BackgroundColor3 = hb.hover() }, "bg")
    end)
    hb.btn.MouseLeave:Connect(function()
        playTween(hb.btn, TweenInfo.new(0.14), { BackgroundColor3 = hb.base() }, "bg")
    end)
end

-- ============================================================================
-- ICON MÈO NỔI + LƯU VỊ TRÍ + QUICK ACTION MENU CHUỘT PHẢI (0% LAG)
-- ============================================================================
local catGui = Instance.new("ScreenGui")
catGui.Name = "YuseiHub_CatFloat"
catGui.ResetOnSpawn = false
catGui.IgnoreGuiInset = true
catGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
catGui.DisplayOrder = 1001
catGui.Parent = guiParent

local function resolvePixelCenter(udim2)
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    return udim2.X.Scale * vp.X + udim2.X.Offset, udim2.Y.Scale * vp.Y + udim2.Y.Offset
end

local function clampToViewport(xPx, yPx, padX, padY)
    local cam = workspace.CurrentCamera
    if not cam then return xPx, yPx end
    local vp = cam.ViewportSize
    return math.clamp(xPx, padX, math.max(padX, vp.X - padX)),
        math.clamp(yPx, padY, math.max(padY, vp.Y - padY))
end

-- Khung bọc Icon Mèo để hào quang nằm THẬT SỰ phía sau nút (fix ZIndexBehavior.Sibling)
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
catHolder.BorderSizePixel = 0
catHolder.ZIndex = 10
catHolder.Parent = catGui

-- Vầng hào quang mềm phía SAU Icon Mèo
local catHalo = Instance.new("Frame")
catHalo.AnchorPoint = Vector2.new(0.5, 0.5)
catHalo.Position = UDim2.fromScale(0.5, 0.5)
catHalo.Size = UDim2.fromOffset(66, 66)
catHalo.BackgroundColor3 = CONFIG.Theme.Accent
catHalo.BackgroundTransparency = 0.80
catHalo.BorderSizePixel = 0
catHalo.Active = false
catHalo.ZIndex = 1
catHalo.Parent = catHolder
Instance.new("UICorner", catHalo).CornerRadius = UDim.new(1, 0)
TweenService:Create(catHalo, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    Size = UDim2.fromOffset(76, 76),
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
catRingGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
    ColorSequenceKeypoint.new(0.35, CONFIG.Theme.AccentLight),
    ColorSequenceKeypoint.new(0.7, CONFIG.Theme.Cyan),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Accent),
})

local catRig = mountCatVector(catBtn, 1.02, true)
attachBananaStyleBounce(catBtn, catRig, catRing)

local catDot = Instance.new("Frame")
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

-- Nền bắt click ngoài trong suốt (chính xác 100% trên mọi TopBar Inset & Mobile)
local quickBackdrop = Instance.new("TextButton")
quickBackdrop.Name = "QuickBackdrop"
quickBackdrop.Size = UDim2.fromScale(1, 1)
quickBackdrop.BackgroundTransparency = 1
quickBackdrop.Text = ""
quickBackdrop.AutoButtonColor = false
quickBackdrop.Visible = false
quickBackdrop.ZIndex = 29
quickBackdrop.Parent = catGui

-- Quick Action Popover (chuột phải hoặc giữ 0.45s trên Icon Mèo)
local quickPop = Instance.new("Frame")
quickPop.Name = "YuseiQuickMenu"
quickPop.Size = UDim2.fromOffset(188, 0)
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
qpStroke.Thickness = 1.4
qpStroke.Color = CONFIG.Theme.Accent
qpStroke.Transparency = 0.25
local qpPad = Instance.new("UIPadding", quickPop)
qpPad.PaddingTop = UDim.new(0, 8)
qpPad.PaddingBottom = UDim.new(0, 8)
qpPad.PaddingLeft = UDim.new(0, 8)
qpPad.PaddingRight = UDim.new(0, 8)
local qpList = Instance.new("UIListLayout", quickPop)
qpList.Padding = UDim.new(0, 4)
qpList.SortOrder = Enum.SortOrder.LayoutOrder

local quickPopOpen = false
local openQuickPopFn = nil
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

local function setMenuVisible(visible)
    if isMenuOpen == visible then return end
    isMenuOpen = visible
    syncGlassBlur(visible)
    if visible then
        mainWrap.Visible = true
        mainScale.Scale = 0.86
        playTween(mainScale, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = getTargetScale(),
        }, "scale")
    else
        playTween(mainScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Scale = 0.86,
        }, "scale")
        task.delay(0.16, function()
            if not isMenuOpen and mainWrap and mainWrap.Parent then
                mainWrap.Visible = false
            end
        end)
    end
end

local function destroyLoaderUI()
    isAlive = false
    syncGlassBlur(false)
    if glassBlurInst and glassBlurInst.Parent then
        pcall(function() glassBlurInst:Destroy() end)
        glassBlurInst = nil
    end
    for _, c in ipairs(uiConnections) do
        pcall(function() c:Disconnect() end)
    end
    uiConnections = {}
    if gui and gui.Parent then
        playTween(mainScale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.82 }, "scale")
        task.delay(0.16, function()
            if gui and gui.Parent then gui:Destroy() end
        end)
    end
    if catGui and catGui.Parent then catGui:Destroy() end
end

minBtn.MouseButton1Click:Connect(function() playClickSound(0.95); setMenuVisible(false) end)
closeBtn.MouseButton1Click:Connect(function() playClickSound(0.8); destroyLoaderUI() end)

-- Kéo thả Icon Mèo có lưu vị trí + kẹp biên + giữ 0.45s (Mobile & PC) mở Quick Menu
do
    local dragging, moved, longFired, holdToken, dragStart, startX, startY = false, false, false, 0, nil, 0, 0
    local catUIScale = catBtn:FindFirstChildOfClass("UIScale")
    catBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            closeQuickPop()
            dragging, moved, longFired, dragStart = true, false, false, input.Position
            catBtn:SetAttribute("__YuseiDragging", false)
            startX, startY = resolvePixelCenter(catHolder.Position)
            holdToken = holdToken + 1
            local myToken = holdToken
            task.delay(0.45, function()
                if dragging and not moved and holdToken == myToken and isAlive then
                    longFired = true
                    dragging = false
                    catBtn:SetAttribute("__YuseiDragging", true)
                    if catUIScale then
                        playTween(catUIScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
                    end
                    if openQuickPopFn then openQuickPopFn() end
                end
            end)
        end
    end)
    table.insert(uiConnections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            if delta.Magnitude > 6 then
                moved = true
                catBtn:SetAttribute("__YuseiDragging", true)
                local nx, ny = clampToViewport(startX + delta.X, startY + delta.Y, 34, 34)
                catHolder.Position = UDim2.fromOffset(nx, ny)
            end
        end
    end))
    table.insert(uiConnections, UserInputService.InputEnded:Connect(function(input)
        if (dragging or longFired) and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            local wasLong = longFired
            dragging, longFired = false, false
            holdToken = holdToken + 1
            if catUIScale then
                playTween(catUIScale, TweenInfo.new(0.24, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
            end
            task.defer(function()
                if catBtn and catBtn.Parent then catBtn:SetAttribute("__YuseiDragging", false) end
            end)
            if wasLong then return end
            if moved then
                local nx, ny = resolvePixelCenter(catHolder.Position)
                Settings.CatPosX, Settings.CatPosY = math.floor(nx + 0.5), math.floor(ny + 0.5)
                saveSettings()
            else
                playClickSound(1.2)
                setMenuVisible(not isMenuOpen)
            end
        end
    end))
end

-- Tự kẹp lại vị trí nút Mèo và khung chính khi đổi kích thước cửa sổ / xoay màn hình Mobile
do
    local cam = workspace.CurrentCamera
    if cam then
        table.insert(uiConnections, cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            if not isAlive then return end
            if catHolder and catHolder.Parent then
                local cx, cy = resolvePixelCenter(catHolder.Position)
                local nx, ny = clampToViewport(cx, cy, 34, 34)
                catHolder.Position = UDim2.fromOffset(nx, ny)
            end
            if mainWrap and mainWrap.Parent then
                local mx, my = resolvePixelCenter(mainWrap.Position)
                local nx, ny = clampToViewport(mx, my, 80, 60)
                mainWrap.Position = UDim2.fromOffset(nx, ny)
            end
        end))
    end
end

do
    local dragging, dragStart, startX, startY = false, nil, 0, 0
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, dragStart = true, input.Position
            startX, startY = resolvePixelCenter(mainWrap.Position)
        end
    end)
    table.insert(uiConnections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            local nx, ny = clampToViewport(startX + delta.X, startY + delta.Y, 80, 60)
            mainWrap.Position = UDim2.fromOffset(nx, ny)
        end
    end))
    table.insert(uiConnections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))
end

-- Đếm FPS + Ping + RAM MB siêu nhẹ + đổi màu cảnh báo FPS trực quan (chỉ chạy khi menu mở)
do
    local frames, accum = 0, 0
    local execShort = getExecutorName():sub(1, 7)
    table.insert(uiConnections, RunService.Heartbeat:Connect(function(dt)
        if not (isAlive and isMenuOpen) then return end
        frames = frames + 1
        accum = accum + dt
        if accum >= 1.4 then
            local fps = math.floor(frames / accum + 0.5)
            frames, accum = 0, 0
            local pingVal, memVal = "--", "--"
            pcall(function() pingVal = tostring(math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())) end)
            pcall(function() memVal = tostring(math.floor(Stats:GetTotalMemoryUsageMb() + 0.5)) end)
            if infoPill and infoPill.Parent then
                infoPill.Text = execShort .. " • " .. tostring(fps) .. "fps • " .. pingVal .. "ms • " .. memVal .. "MB"
                infoPill.TextColor3 = (fps >= 50 and CONFIG.Theme.Green) or (fps >= 30 and CONFIG.Theme.Amber) or CONFIG.Theme.Red
            end
        end
    end))
end

-- ============================================================================
-- THANH LỌC + Ô TÌM KIẾM NHANH + TIỆN ÍCH NHANH
-- ============================================================================
local toolBar = Instance.new("Frame")
toolBar.Position = UDim2.fromOffset(18, 78)
toolBar.Size = UDim2.new(1, -36, 0, 30)
toolBar.BackgroundTransparency = 1
toolBar.ZIndex = 3
toolBar.Parent = main

local filterHolder = Instance.new("Frame")
filterHolder.Size = UDim2.new(0, 182, 1, 0)
filterHolder.BackgroundTransparency = 1
filterHolder.ZIndex = 3
filterHolder.Parent = toolBar

local filterLayout = Instance.new("UIListLayout", filterHolder)
filterLayout.FillDirection = Enum.FillDirection.Horizontal
filterLayout.Padding = UDim.new(0, 5)
filterLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- Ô tìm kiếm nhanh (căn tọa độ chuẩn không đè nút nhanh)
local searchWrap = Instance.new("Frame")
searchWrap.Position = UDim2.fromOffset(188, 0)
searchWrap.Size = UDim2.fromOffset(128, 28)
searchWrap.BackgroundColor3 = CONFIG.Theme.Surface
searchWrap.BorderSizePixel = 0
searchWrap.ZIndex = 4
searchWrap.Parent = toolBar
Instance.new("UICorner", searchWrap).CornerRadius = UDim.new(0, 9)
local searchStroke = Instance.new("UIStroke", searchWrap)
searchStroke.Color = CONFIG.Theme.Stroke
searchStroke.Thickness = 1

local searchBox = Instance.new("TextBox")
searchBox.Position = UDim2.fromOffset(9, 0)
searchBox.Size = UDim2.new(1, -28, 1, 0)
searchBox.BackgroundTransparency = 1
searchBox.Font = Enum.Font.GothamMedium
searchBox.TextSize = 11
searchBox.TextColor3 = CONFIG.Theme.TextMain
searchBox.PlaceholderColor3 = CONFIG.Theme.TextSub
searchBox.PlaceholderText = "Tìm chế độ..."
searchBox.Text = ""
searchBox.ClearTextOnFocus = false
searchBox.TextXAlignment = Enum.TextXAlignment.Left
searchBox.ZIndex = 5
searchBox.Parent = searchWrap

local searchClear = Instance.new("TextButton")
searchClear.AnchorPoint = Vector2.new(1, 0.5)
searchClear.Position = UDim2.new(1, -4, 0.5, 0)
searchClear.Size = UDim2.fromOffset(18, 18)
searchClear.BackgroundColor3 = CONFIG.Theme.Card
searchClear.BackgroundTransparency = 0.2
searchClear.AutoButtonColor = false
searchClear.Font = Enum.Font.GothamBold
searchClear.TextSize = 11
searchClear.TextColor3 = CONFIG.Theme.TextSub
searchClear.Text = "×"
searchClear.Visible = false
searchClear.ZIndex = 6
searchClear.Parent = searchWrap
Instance.new("UICorner", searchClear).CornerRadius = UDim.new(1, 0)
searchClear.MouseButton1Click:Connect(function()
    playClickSound(1.0)
    searchBox.Text = ""
end)

searchBox.Focused:Connect(function()
    playTween(searchStroke, TweenInfo.new(0.14), { Color = CONFIG.Theme.Accent }, "stroke")
end)
searchBox.FocusLost:Connect(function()
    playTween(searchStroke, TweenInfo.new(0.14), { Color = CONFIG.Theme.Stroke }, "stroke")
end)

local quickHolder = Instance.new("Frame")
quickHolder.AnchorPoint = Vector2.new(1, 0)
quickHolder.Position = UDim2.new(1, 0, 0, 0)
quickHolder.Size = UDim2.new(0, 290, 1, 0)
quickHolder.BackgroundTransparency = 1
quickHolder.ZIndex = 3
quickHolder.Parent = toolBar

local quickLayout = Instance.new("UIListLayout", quickHolder)
quickLayout.FillDirection = Enum.FillDirection.Horizontal
quickLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
quickLayout.Padding = UDim.new(0, 5)
quickLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- ============================================================================
-- FOOTER TRẠNG THÁI + CHỮ KÝ BY YUSEI
-- ============================================================================
local footer = Instance.new("Frame")
footer.AnchorPoint = Vector2.new(0, 1)
footer.Position = UDim2.new(0, 18, 1, -14)
footer.Size = UDim2.new(1, -36, 0, 50)
footer.BackgroundColor3 = CONFIG.Theme.Surface
footer.BorderSizePixel = 0
footer.ZIndex = 2
footer.Parent = main
Instance.new("UICorner", footer).CornerRadius = UDim.new(0, 13)
local footerStroke = Instance.new("UIStroke", footer)
footerStroke.Color = CONFIG.Theme.Stroke

local statusDot = Instance.new("Frame")
statusDot.Position = UDim2.fromOffset(12, 12)
statusDot.Size = UDim2.fromOffset(8, 8)
statusDot.BackgroundColor3 = CONFIG.Theme.Green
statusDot.BorderSizePixel = 0
statusDot.ZIndex = 3
statusDot.Parent = footer
Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)
TweenService:Create(statusDot, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    BackgroundTransparency = 0.55,
}):Play()

local statusLbl = Instance.new("TextLabel")
statusLbl.Position = UDim2.fromOffset(26, 7)
statusLbl.Size = UDim2.new(1, -226, 0, 18)
statusLbl.BackgroundTransparency = 1
statusLbl.Font = Enum.Font.GothamMedium
statusLbl.TextSize = 11.5
statusLbl.TextColor3 = Color3.fromRGB(232, 224, 232)
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextTruncate = Enum.TextTruncate.AtEnd
statusLbl.Text = "❄ Sẵn sàng • Chọn chế độ Noel hoặc giữ/chuột phải Icon Mèo"
statusLbl.ZIndex = 3
statusLbl.Parent = footer

-- 6 chấm chọn Theme Noel trực tiếp trong 1 chạm (Footer Design + 60fps.design)
local swatchRefs = {}
do
    local swHolder = Instance.new("Frame")
    swHolder.AnchorPoint = Vector2.new(1, 0)
    swHolder.Position = UDim2.new(1, -98, 0, 9)
    swHolder.Size = UDim2.fromOffset(102, 14)
    swHolder.BackgroundTransparency = 1
    swHolder.ZIndex = 4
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
        dot.ZIndex = 5
        dot.Parent = swHolder
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
        local dSc = Instance.new("UIScale", dot)
        local dSt = Instance.new("UIStroke", dot)
        dSt.Thickness = 1.6
        dSt.Color = Color3.fromRGB(255, 252, 245)
        dSt.Transparency = (Settings.ThemeName == tName) and 0 or 1
        dot.MouseEnter:Connect(function()
            playTween(dSc, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.28 }, "sc")
        end)
        dot.MouseLeave:Connect(function()
            playTween(dSc, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 }, "sc")
        end)
        swatchRefs[#swatchRefs + 1] = { name = tName, btn = dot, stroke = dSt }
    end
end

local creditLbl = Instance.new("TextLabel")
creditLbl.AnchorPoint = Vector2.new(1, 0)
creditLbl.Position = UDim2.new(1, -12, 0, 7)
creditLbl.Size = UDim2.fromOffset(82, 18)
creditLbl.BackgroundTransparency = 1
creditLbl.Font = Enum.Font.GothamBold
creditLbl.TextSize = 11
creditLbl.TextColor3 = CONFIG.Theme.AccentLight
creditLbl.TextXAlignment = Enum.TextXAlignment.Right
creditLbl.Text = "❄ " .. CONFIG.Author
creditLbl.ZIndex = 3
creditLbl.Parent = footer

local barBg = Instance.new("Frame")
barBg.Position = UDim2.fromOffset(12, 33)
barBg.Size = UDim2.new(1, -24, 0, 6)
barBg.BackgroundColor3 = CONFIG.Theme.Card
barBg.BorderSizePixel = 0
barBg.ZIndex = 3
barBg.Parent = footer
Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.new(1, 1, 1)
barFill.BorderSizePixel = 0
barFill.ZIndex = 4
barFill.Parent = barBg
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)
local barFillGrad = Instance.new("UIGradient", barFill)
barFillGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
    ColorSequenceKeypoint.new(0.55, CONFIG.Theme.AccentLight),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Cyan),
})

local function updateStatus(msg, progress, color)
    if not (isAlive and statusLbl and statusLbl.Parent) then return end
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
-- LƯỚI 2 CỘT CHO 7 CHẾ ĐỘ (ICON VECTOR + SHIMMER + ĐÁNH DẤU MODE GẦN ĐÂY)
-- ============================================================================
local gridHolder = Instance.new("ScrollingFrame")
gridHolder.Position = UDim2.fromOffset(14, 114)
gridHolder.Size = UDim2.new(1, -28, 0, 236)
gridHolder.BackgroundTransparency = 1
gridHolder.BorderSizePixel = 0
gridHolder.ScrollBarThickness = 3
gridHolder.ScrollBarImageColor3 = CONFIG.Theme.Accent
gridHolder.AutomaticCanvasSize = Enum.AutomaticSize.Y
gridHolder.CanvasSize = UDim2.fromOffset(0, 0)
gridHolder.ZIndex = 2
gridHolder.Parent = main

local gridPad = Instance.new("UIPadding", gridHolder)
gridPad.PaddingLeft = UDim.new(0, 4)
gridPad.PaddingRight = UDim.new(0, 6)
gridPad.PaddingTop = UDim.new(0, 4)
gridPad.PaddingBottom = UDim.new(0, 6)

local grid = Instance.new("UIGridLayout", gridHolder)
grid.CellSize = UDim2.new(0.5, -6, 0, 96)
grid.CellPadding = UDim2.fromOffset(12, 11)
grid.SortOrder = Enum.SortOrder.LayoutOrder

local cardRefs = {}

local function runRouteFromUI(route)
    task.spawn(function()
        local okLaunch = launchRoute(route, updateStatus, function()
            setMenuVisible(false)
            catDot.BackgroundColor3 = route.accent
        end)
        if okLaunch then
            for idxRef, ref in ipairs(cardRefs) do
                if ref.route.id == route.id then
                    ref.card.LayoutOrder = 0
                    ref.shortLbl.Text = ref.route.short .. " • Đang chạy"
                    ref.tagPill.Text = "★ ĐANG CHẠY"
                    ref.stroke.Color = ref.route.accent
                    ref.stroke.Thickness = 1.5
                else
                    ref.card.LayoutOrder = idxRef
                    ref.shortLbl.Text = ref.route.short .. " • Sẵn sàng"
                    ref.tagPill.Text = ref.route.tag
                    ref.stroke.Color = CONFIG.Theme.Stroke
                    ref.stroke.Thickness = 1.2
                end
            end
        end
    end)
end

for i, route in ipairs(ROUTES) do
    local isRecent = (Settings.LastRouteId == route.id)
    local card = Instance.new("TextButton")
    card.LayoutOrder = isRecent and 0 or i
    card.BackgroundColor3 = CONFIG.Theme.Card
    card.AutoButtonColor = false
    card.Text = ""
    card.ClipsDescendants = true
    card.ZIndex = 3
    card.Parent = gridHolder
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 15)

    local cardScale = Instance.new("UIScale", card)
    cardScale.Scale = 0.92
    task.delay(0.035 * i, function()
        if card and card.Parent then
            playTween(cardScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
        end
    end)

    local cardStroke = Instance.new("UIStroke", card)
    cardStroke.Color = isRecent and route.accent or CONFIG.Theme.Stroke
    cardStroke.Thickness = isRecent and 1.4 or 1.2

    local shimmer = Instance.new("Frame")
    shimmer.Position = UDim2.new(-0.6, 0, 0, 0)
    shimmer.Size = UDim2.new(0.45, 0, 1, 0)
    shimmer.BackgroundColor3 = Color3.new(1, 1, 1)
    shimmer.BackgroundTransparency = 0.92
    shimmer.BorderSizePixel = 0
    shimmer.Active = false
    shimmer.ZIndex = 3
    shimmer.Parent = card

    local shGrad = Instance.new("UIGradient", shimmer)
    shGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.25),
        NumberSequenceKeypoint.new(1, 1),
    })

    local accentBar = Instance.new("Frame")
    accentBar.Position = UDim2.fromOffset(0, 16)
    accentBar.Size = UDim2.fromOffset(4, 64)
    accentBar.BackgroundColor3 = route.accent
    accentBar.BorderSizePixel = 0
    accentBar.ZIndex = 4
    accentBar.Parent = card
    Instance.new("UICorner", accentBar).CornerRadius = UDim.new(1, 0)

    local iconWrap = Instance.new("Frame")
    iconWrap.Position = UDim2.fromOffset(14, 12)
    iconWrap.Size = UDim2.fromOffset(34, 34)
    iconWrap.BackgroundColor3 = route.accent
    iconWrap.BackgroundTransparency = 0.84
    iconWrap.BorderSizePixel = 0
    iconWrap.Active = false
    iconWrap.ZIndex = 4
    iconWrap.Parent = card
    Instance.new("UICorner", iconWrap).CornerRadius = UDim.new(0, 10)
    local iconStroke = Instance.new("UIStroke", iconWrap)
    iconStroke.Color = route.accent
    iconStroke.Transparency = 0.55
    iconStroke.Thickness = 1
    local iconScale = Instance.new("UIScale", iconWrap)
    mountRouteIcon(iconWrap, route)

    local tagPill = Instance.new("TextLabel")
    tagPill.AnchorPoint = Vector2.new(1, 0)
    tagPill.Position = UDim2.new(1, -12, 0, 13)
    tagPill.Size = UDim2.fromOffset(76, 19)
    tagPill.BackgroundColor3 = route.accent2
    tagPill.BackgroundTransparency = 0.84
    tagPill.Font = Enum.Font.GothamBold
    tagPill.TextSize = 9
    tagPill.TextColor3 = route.accent2
    tagPill.Text = isRecent and "★ GẦN ĐÂY" or route.tag
    tagPill.ZIndex = 4
    tagPill.Parent = card
    Instance.new("UICorner", tagPill).CornerRadius = UDim.new(0, 6)

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Position = UDim2.fromOffset(56, 12)
    nameLbl.Size = UDim2.new(1, -148, 0, 20)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 14.5
    nameLbl.TextColor3 = CONFIG.Theme.TextMain
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
    nameLbl.Text = route.name
    nameLbl.ZIndex = 4
    nameLbl.Parent = card

    local shortLbl = Instance.new("TextLabel")
    shortLbl.Position = UDim2.fromOffset(56, 31)
    shortLbl.Size = UDim2.new(1, -68, 0, 14)
    shortLbl.BackgroundTransparency = 1
    shortLbl.Font = Enum.Font.GothamBold
    shortLbl.TextSize = 9.5
    shortLbl.TextColor3 = route.accent
    shortLbl.TextXAlignment = Enum.TextXAlignment.Left
    shortLbl.Text = route.short .. (isRecent and " • Dùng gần nhất" or " • Sẵn sàng")
    shortLbl.ZIndex = 4
    shortLbl.Parent = card

    local descLbl = Instance.new("TextLabel")
    descLbl.Position = UDim2.fromOffset(14, 53)
    descLbl.Size = UDim2.new(1, -24, 0, 34)
    descLbl.BackgroundTransparency = 1
    descLbl.Font = Enum.Font.Gotham
    descLbl.TextSize = 11
    descLbl.TextColor3 = CONFIG.Theme.TextSub
    descLbl.TextXAlignment = Enum.TextXAlignment.Left
    descLbl.TextYAlignment = Enum.TextYAlignment.Top
    descLbl.TextWrapped = true
    descLbl.Text = route.desc
    descLbl.ZIndex = 4
    descLbl.Parent = card

    table.insert(cardRefs, {
        route = route,
        card = card,
        stroke = cardStroke,
        nameLbl = nameLbl,
        descLbl = descLbl,
        shortLbl = shortLbl,
        tagPill = tagPill,
        searchBlob = (route.name .. " " .. route.short .. " " .. route.tag .. " " .. route.desc .. " " .. route.id):lower(),
    })

    local topSheen = NoelFX.MountSpecularRim(card, 5)
    if topSheen then topSheen.BackgroundTransparency = 0.72 end

    card.MouseEnter:Connect(function()
        if isLaunching then return end
        playTween(card, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundColor3 = CONFIG.Theme.CardHover }, "bg")
        playTween(cardScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.02 }, "scale")
        playTween(cardStroke, TweenInfo.new(0.16), { Color = route.accent, Thickness = 1.8 }, "stroke")
        playTween(accentBar, TweenInfo.new(0.18), { Size = UDim2.fromOffset(5, 76), Position = UDim2.fromOffset(0, 10) }, "bar")
        playTween(iconScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.1 }, "scale")
        if topSheen then playTween(topSheen, TweenInfo.new(0.18), { BackgroundTransparency = 0.22 }, "sheen") end
        shimmer.Position = UDim2.new(-0.55, 0, 0, 0)
        playTween(shimmer, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(1.2, 0, 0, 0),
        }, "shimmer")
    end)

    card.MouseLeave:Connect(function()
        local isHighlighted = (launchedRouteId == route.id) or (launchedRouteId == nil and Settings.LastRouteId == route.id)
        playTween(card, TweenInfo.new(0.16), { BackgroundColor3 = CONFIG.Theme.Card }, "bg")
        playTween(cardScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
        playTween(cardStroke, TweenInfo.new(0.16), {
            Color = isHighlighted and route.accent or CONFIG.Theme.Stroke,
            Thickness = isHighlighted and 1.5 or 1.2,
        }, "stroke")
        playTween(accentBar, TweenInfo.new(0.18), { Size = UDim2.fromOffset(4, 64), Position = UDim2.fromOffset(0, 16) }, "bar")
        playTween(iconScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
        if topSheen then playTween(topSheen, TweenInfo.new(0.18), { BackgroundTransparency = 0.72 }, "sheen") end
    end)

    card.MouseButton1Click:Connect(function()
        if isLaunching then return end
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

-- Bộ lọc danh mục + tìm kiếm trực tiếp
local activeFilter = "all"
local filterButtons = {}

local FILTERS = {
    { id = "all",     label = "Tất cả" },
    { id = "core",    label = "Chính" },
    { id = "special", label = "Sự kiện" },
}

local emptySearchLbl = Instance.new("TextLabel")
emptySearchLbl.AnchorPoint = Vector2.new(0.5, 0.5)
emptySearchLbl.Position = UDim2.new(0.5, 0, 0, 224)
emptySearchLbl.Size = UDim2.new(1, -64, 0, 44)
emptySearchLbl.BackgroundTransparency = 1
emptySearchLbl.Font = Enum.Font.GothamMedium
emptySearchLbl.TextSize = 12.5
emptySearchLbl.TextColor3 = CONFIG.Theme.TextSub
emptySearchLbl.Text = "Không tìm thấy chế độ phù hợp — bấm × trong ô tìm kiếm để xem tất cả"
emptySearchLbl.Visible = false
emptySearchLbl.ZIndex = 4
emptySearchLbl.Parent = main

local function refreshFilters()
    local q = trimText(searchBox.Text or ""):lower()
    searchClear.Visible = (q ~= "")
    for _, fb in ipairs(filterButtons) do
        local on = (fb.id == activeFilter)
        playTween(fb.btn, TweenInfo.new(0.15), {
            BackgroundColor3 = on and CONFIG.Theme.Accent or CONFIG.Theme.Surface,
            BackgroundTransparency = on and 0.76 or 0,
            TextColor3 = on and CONFIG.Theme.AccentLight or CONFIG.Theme.TextSub,
        }, "bg")
        playTween(fb.stroke, TweenInfo.new(0.15), {
            Color = on and CONFIG.Theme.Accent or CONFIG.Theme.Stroke,
        }, "stroke")
    end
    local shown = 0
    for _, ref in ipairs(cardRefs) do
        local catOk = (activeFilter == "all") or (ref.route.category == activeFilter)
        local qOk = (q == "") or (ref.searchBlob:find(q, 1, true) ~= nil)
        local vis = catOk and qOk
        ref.card.Visible = vis
        if vis then shown = shown + 1 end
    end
    emptySearchLbl.Visible = (shown == 0)
    gridHolder.CanvasPosition = Vector2.new(0, 0)
end

searchBox:GetPropertyChangedSignal("Text"):Connect(refreshFilters)

for idx, f in ipairs(FILTERS) do
    local b = Instance.new("TextButton")
    b.LayoutOrder = idx
    b.AutomaticSize = Enum.AutomaticSize.X
    b.Size = UDim2.fromOffset(0, 28)
    b.BackgroundColor3 = CONFIG.Theme.Surface
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.TextColor3 = CONFIG.Theme.TextSub
    b.Text = f.label
    b.ZIndex = 4
    b.Parent = filterHolder
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)
    local pad = Instance.new("UIPadding", b)
    pad.PaddingLeft = UDim.new(0, 10)
    pad.PaddingRight = UDim.new(0, 10)
    local st = Instance.new("UIStroke", b)
    st.Thickness = 1
    st.Color = CONFIG.Theme.Stroke

    table.insert(filterButtons, { id = f.id, btn = b, stroke = st })
    b.MouseButton1Click:Connect(function()
        playClickSound(1.1)
        activeFilter = f.id
        refreshFilters()
    end)
end

-- ============================================================================
-- HÀNG TIỆN ÍCH CỐT LÕI + HÀNG TÙY BIẾN NÂNG CAO (FPS CAP, BLUR, SOUND, HOTKEY)
-- ============================================================================
local optRow = Instance.new("Frame")
optRow.AnchorPoint = Vector2.new(0, 1)
optRow.Position = UDim2.new(0, 18, 1, -108)
optRow.Size = UDim2.new(1, -36, 0, 32)
optRow.BackgroundTransparency = 1
optRow.ZIndex = 2
optRow.Parent = main

local optLayout = Instance.new("UIListLayout", optRow)
optLayout.FillDirection = Enum.FillDirection.Horizontal
optLayout.Padding = UDim.new(0, 8)
optLayout.SortOrder = Enum.SortOrder.LayoutOrder

local extraRow = Instance.new("Frame")
extraRow.AnchorPoint = Vector2.new(0, 1)
extraRow.Position = UDim2.new(0, 18, 1, -70)
extraRow.Size = UDim2.new(1, -36, 0, 30)
extraRow.BackgroundTransparency = 1
extraRow.ZIndex = 2
extraRow.Parent = main

local extraLayout = Instance.new("UIListLayout", extraRow)
extraLayout.FillDirection = Enum.FillDirection.Horizontal
extraLayout.Padding = UDim.new(0, 8)
extraLayout.SortOrder = Enum.SortOrder.LayoutOrder

local TOGGLE_ITEMS = {
    { key = "SafeBoot",    label = "Chống Crash",   colorKey = "Green" },
    { key = "ReskinUI",    label = "UI + Icon Mèo", colorKey = "AccentLight" },
    { key = "AntiAFK",     label = "Anti-AFK",      colorKey = "Cyan" },
    { key = "UltraSmooth", label = "Siêu Mượt FPS", colorKey = "Amber" },
}

local toggleRefreshers = {}

for idx, item in ipairs(TOGGLE_ITEMS) do
    local pill = Instance.new("TextButton")
    pill.LayoutOrder = idx
    pill.Size = UDim2.new(0.25, -6, 1, 0)
    pill.AutoButtonColor = false
    pill.Font = Enum.Font.GothamBold
    pill.TextSize = 11
    pill.ClipsDescendants = true
    pill.ZIndex = 3
    pill.Parent = optRow
    Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 10)
    local pStroke = Instance.new("UIStroke", pill)
    pStroke.Thickness = 1.1

    local function refresh()
        local on = Settings[item.key]
        local activeCol = CONFIG.Theme[item.colorKey]
        pill.Text = (on and "● " or "○ ") .. item.label
        playTween(pill, TweenInfo.new(0.16), {
            BackgroundColor3 = on and CONFIG.Theme.CardHover or CONFIG.Theme.Surface,
            TextColor3 = on and activeCol or CONFIG.Theme.TextSub,
        }, "bg")
        playTween(pStroke, TweenInfo.new(0.16), {
            Color = on and activeCol or CONFIG.Theme.Stroke,
        }, "stroke")
    end

    table.insert(toggleRefreshers, refresh)
    refresh()

    pill.MouseButton1Click:Connect(function()
        playClickSound(1.15)
        Settings[item.key] = not Settings[item.key]
        saveSettings()
        refresh()
        spawnRipple(pill, CONFIG.Theme[item.colorKey])

        if item.key == "AntiAFK" then
            setAntiAFK(Settings.AntiAFK)
            updateStatus("Anti-AFK: " .. (Settings.AntiAFK and "Đang bật" or "Đã tắt"), nil, CONFIG.Theme.Cyan)
        elseif item.key == "UltraSmooth" then
            setUltraSmoothFPS(Settings.UltraSmooth)
            updateStatus("Siêu Mượt FPS: " .. (Settings.UltraSmooth and "Đã tối ưu đồ họa" or "Đã khôi phục đồ họa gốc"), nil, CONFIG.Theme.Amber)
        else
            updateStatus(item.label .. ": " .. (Settings[item.key] and "Bật" or "Tắt"), nil, CONFIG.Theme[item.colorKey])
        end
    end)
end

-- Hàng phụ: Blur Kính, Âm thanh UI, FPS Cap, Đổi phím tắt
local extraBtns = {}
local function makeExtraPill(order, textFn, colorFn, onClick)
    local b = Instance.new("TextButton")
    b.LayoutOrder = order
    b.Size = UDim2.new(0.25, -6, 1, 0)
    b.BackgroundColor3 = CONFIG.Theme.Surface
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10.5
    b.ClipsDescendants = true
    b.ZIndex = 3
    b.Parent = extraRow
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)
    local st = Instance.new("UIStroke", b)
    st.Thickness = 1

    local function refresh()
        b.Text = textFn()
        playTween(b, TweenInfo.new(0.15), { BackgroundColor3 = CONFIG.Theme.Surface, TextColor3 = colorFn() }, "bg")
        playTween(st, TweenInfo.new(0.15), { Color = CONFIG.Theme.Stroke }, "stroke")
    end
    refresh()
    table.insert(extraBtns, refresh)

    b.MouseEnter:Connect(function()
        playTween(b, TweenInfo.new(0.14), { BackgroundColor3 = CONFIG.Theme.CardHover }, "bg")
        playTween(st, TweenInfo.new(0.14), { Color = colorFn() }, "stroke")
    end)
    b.MouseLeave:Connect(refresh)
    b.MouseButton1Click:Connect(function()
        playClickSound(1.18)
        spawnRipple(b, colorFn())
        onClick(refresh)
        refresh()
    end)
    return b, refresh
end

makeExtraPill(
    1,
    function() return (Settings.GlassBlur and "● " or "○ ") .. "Kính Mờ Blur" end,
    function() return Settings.GlassBlur and CONFIG.Theme.Cyan or CONFIG.Theme.TextSub end,
    function()
        Settings.GlassBlur = not Settings.GlassBlur
        saveSettings()
        syncGlassBlur(isMenuOpen)
        updateStatus("Hiệu ứng kính mờ Blur: " .. (Settings.GlassBlur and "Bật" or "Tắt (ưu tiên FPS)"), nil, CONFIG.Theme.Cyan)
    end
)

makeExtraPill(
    2,
    function() return (Settings.SoundFX and "● " or "○ ") .. "Âm Thanh UI" end,
    function() return Settings.SoundFX and CONFIG.Theme.Pink or CONFIG.Theme.TextSub end,
    function()
        Settings.SoundFX = not Settings.SoundFX
        saveSettings()
        updateStatus("Âm thanh bấm UI: " .. (Settings.SoundFX and "Bật" or "Tắt"), nil, CONFIG.Theme.Pink)
    end
)

local FPS_STEPS = { 60, 120, 240, 0 }
makeExtraPill(
    3,
    function() return "FPS Cap: " .. (Settings.FpsCap == 0 and "MAX" or tostring(Settings.FpsCap)) end,
    function() return CONFIG.Theme.Green end,
    function()
        local idx = table.find(FPS_STEPS, Settings.FpsCap) or 2
        Settings.FpsCap = FPS_STEPS[(idx % #FPS_STEPS) + 1]
        saveSettings()
        applyFpsCap(Settings.FpsCap)
        updateStatus("Đã đặt giới hạn FPS: " .. (Settings.FpsCap == 0 and "Không giới hạn (MAX)" or tostring(Settings.FpsCap)), nil, CONFIG.Theme.Green)
    end
)

local hotkeyRefreshFn
_, hotkeyRefreshFn = makeExtraPill(
    4,
    function() return awaitingHotkey and "Nhấn phím bất kỳ..." or ("Phím: " .. tostring(Settings.ToggleKey)) end,
    function() return awaitingHotkey and CONFIG.Theme.Amber or CONFIG.Theme.AccentLight end,
    function()
        awaitingHotkey = true
        updateStatus("Nhấn 1 phím bất kỳ để đặt làm phím Ẩn/Hiện menu (ESC để hủy)", nil, CONFIG.Theme.Amber)
    end
)

-- Lắng nghe phím tắt ẩn/hiện & đổi phím tắt
table.insert(uiConnections, UserInputService.InputBegan:Connect(function(input, gp)
    if not isAlive then return end
    if awaitingHotkey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            awaitingHotkey = false
            if input.KeyCode ~= Enum.KeyCode.Escape then
                Settings.ToggleKey = input.KeyCode.Name
                saveSettings()
                updateStatus("Đã đổi phím tắt Ẩn/Hiện sang: " .. Settings.ToggleKey, nil, CONFIG.Theme.Green)
            else
                updateStatus("Đã hủy đổi phím tắt", nil, CONFIG.Theme.TextSub)
            end
            if hotkeyRefreshFn then hotkeyRefreshFn() end
        end
        return
    end
    if gp or UserInputService:GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.Escape and quickPopOpen then
        closeQuickPop()
        return
    end
    if input.KeyCode.Name == Settings.ToggleKey or input.KeyCode == Enum.KeyCode.Insert then
        setMenuVisible(not isMenuOpen)
    end
end))

-- ============================================================================
-- HÀM ĐỔI THEME LIVE + THANH TIỆN ÍCH NHANH + QUICK POPOVER CHUỘT PHẢI
-- ============================================================================
local quickButtons = {}
local themeBtnRef = nil

local function applyTheme(themeName, animate)
    local t = THEMES[themeName]
    if not t then return end
    Settings.ThemeName = themeName
    CONFIG.Theme = t
    saveSettings()

    local dur = animate and 0.24 or 0.01
    local ti = TweenInfo.new(dur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    playTween(main, ti, { BackgroundColor3 = t.Bg }, "theme")
    playTween(mainShadow, ti, { BackgroundColor3 = t.Accent }, "theme")
    playTween(header, ti, { BackgroundColor3 = t.Surface }, "theme")
    playTween(headerLine, ti, { BackgroundColor3 = t.Accent }, "theme")
    playTween(headerLogo, ti, { BackgroundColor3 = t.Card }, "theme")
    playTween(hlStroke, ti, { Color = t.Accent }, "theme")
    playTween(orb1, ti, { BackgroundColor3 = t.Accent }, "theme")
    playTween(orb2, ti, { BackgroundColor3 = t.Cyan }, "theme")
    playTween(orb3, ti, { BackgroundColor3 = t.Pink }, "theme")
    playTween(catHalo, ti, { BackgroundColor3 = t.Accent }, "theme")
    playTween(catBtn, ti, { BackgroundColor3 = t.Bg }, "theme")
    playTween(authorPill, ti, { BackgroundColor3 = t.Accent, TextColor3 = t.AccentLight }, "theme")
    playTween(subLbl, ti, { TextColor3 = t.TextSub }, "theme")
    playTween(infoPill, ti, { BackgroundColor3 = t.Card, TextColor3 = t.Cyan }, "theme")
    playTween(infoPillStroke, ti, { Color = t.Stroke }, "theme")
    playTween(minBtn, ti, { BackgroundColor3 = t.Card }, "theme")
    playTween(searchWrap, ti, { BackgroundColor3 = t.Surface }, "theme")
    playTween(searchStroke, ti, { Color = t.Stroke }, "stroke")
    playTween(searchBox, ti, { TextColor3 = t.TextMain, PlaceholderColor3 = t.TextSub }, "theme")
    playTween(searchClear, ti, { BackgroundColor3 = t.Card, TextColor3 = t.TextSub }, "theme")
    playTween(emptySearchLbl, ti, { TextColor3 = t.TextSub }, "theme")
    playTween(footer, ti, { BackgroundColor3 = t.Surface }, "theme")
    playTween(footerStroke, ti, { Color = t.Stroke }, "theme")
    playTween(barBg, ti, { BackgroundColor3 = t.Card }, "theme")
    playTween(creditLbl, ti, { TextColor3 = t.AccentLight }, "theme")
    playTween(dotStroke, ti, { Color = t.Bg }, "theme")
    playTween(quickPop, ti, { BackgroundColor3 = t.Bg }, "theme")
    playTween(qpStroke, ti, { Color = t.Accent }, "theme")
    gridHolder.ScrollBarImageColor3 = t.Accent

    mainBorderGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, t.Accent),
        ColorSequenceKeypoint.new(0.35, t.AccentLight),
        ColorSequenceKeypoint.new(0.7, t.Cyan),
        ColorSequenceKeypoint.new(1, t.Accent),
    })
    catRingGrad.Color = mainBorderGrad.Color
    barFillGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, t.Accent),
        ColorSequenceKeypoint.new(0.55, t.AccentLight),
        ColorSequenceKeypoint.new(1, t.Cyan),
    })
    titleGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
        ColorSequenceKeypoint.new(0.55, t.AccentLight),
        ColorSequenceKeypoint.new(1, t.Cyan),
    })

    for _, sw in ipairs(swatchRefs) do
        playTween(sw.stroke, ti, { Transparency = (sw.name == themeName) and 0 or 1 }, "st")
    end

    for _, ref in ipairs(cardRefs) do
        playTween(ref.card, ti, { BackgroundColor3 = t.Card }, "bg")
        playTween(ref.nameLbl, ti, { TextColor3 = t.TextMain }, "theme")
        playTween(ref.descLbl, ti, { TextColor3 = t.TextSub }, "theme")
        if launchedRouteId ~= ref.route.id and Settings.LastRouteId ~= ref.route.id then
            playTween(ref.stroke, ti, { Color = t.Stroke }, "stroke")
        end
    end

    for _, qb in ipairs(quickButtons) do
        playTween(qb.btn, ti, { BackgroundColor3 = t.Surface, TextColor3 = qb.colorFn() }, "bg")
        playTween(qb.stroke, ti, { Color = t.Stroke }, "stroke")
    end

    if themeBtnRef then themeBtnRef.Text = "❄ " .. (t.Short or t.Label) end
    refreshFilters()
    for _, fn in ipairs(toggleRefreshers) do fn() end
    for _, fn in ipairs(extraBtns) do fn() end
end

for _, sw in ipairs(swatchRefs) do
    sw.btn.MouseButton1Click:Connect(function()
        playClickSound(1.22)
        applyTheme(sw.name, true)
        updateStatus("❄ Đã đổi chủ đề: " .. THEMES[sw.name].Label, nil, CONFIG.Theme.AccentLight)
    end)
end

local function cycleTheme()
    local curIdx = table.find(THEME_ORDER, Settings.ThemeName) or 1
    local nextName = THEME_ORDER[(curIdx % #THEME_ORDER) + 1]
    applyTheme(nextName, true)
    updateStatus("❄ Đã đổi giao diện sang: " .. THEMES[nextName].Label, nil, CONFIG.Theme.AccentLight)
end

local hopBusy = false
local function doServerHop()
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
            showIslandToast("YuseiHub • Server Hop", "Đang chuyển server ít người...", CONFIG.Theme.Green, 2.2)
            pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, targetServer, LocalPlayer) end)
        else
            updateStatus("Đang Hop server mặc định...", 0.9, CONFIG.Theme.Amber)
            pcall(function() TeleportService:Teleport(game.PlaceId, LocalPlayer) end)
        end
        task.wait(3)
        hopBusy = false
    end)
end

local function doRejoinNow()
    showIslandToast("YuseiHub • Rejoin", "Đang vào lại server...", CONFIG.Theme.Pink, 2.2)
    pcall(function()
        if game.JobId and game.JobId ~= "" then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        else
            TeleportService:Teleport(game.PlaceId, LocalPlayer)
        end
    end)
end

local function makeQuickBtn(order, text, colorFn, onClick)
    local b = Instance.new("TextButton")
    b.LayoutOrder = order
    b.AutomaticSize = Enum.AutomaticSize.X
    b.Size = UDim2.fromOffset(0, 28)
    b.BackgroundColor3 = CONFIG.Theme.Surface
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10.5
    b.TextColor3 = colorFn()
    b.Text = text
    b.ClipsDescendants = true
    b.ZIndex = 4
    b.Parent = quickHolder
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)
    local pad = Instance.new("UIPadding", b)
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    local st = Instance.new("UIStroke", b)
    st.Thickness = 1
    st.Color = CONFIG.Theme.Stroke

    b.MouseEnter:Connect(function()
        playTween(b, TweenInfo.new(0.14), { BackgroundColor3 = CONFIG.Theme.CardHover }, "bg")
        playTween(st, TweenInfo.new(0.14), { Color = colorFn() }, "stroke")
    end)
    b.MouseLeave:Connect(function()
        playTween(b, TweenInfo.new(0.14), { BackgroundColor3 = CONFIG.Theme.Surface }, "bg")
        playTween(st, TweenInfo.new(0.14), { Color = CONFIG.Theme.Stroke }, "stroke")
    end)
    b.MouseButton1Click:Connect(function()
        playClickSound(1.2)
        spawnRipple(b, colorFn())
        onClick(b)
    end)

    table.insert(quickButtons, { btn = b, stroke = st, colorFn = colorFn })
    return b
end

themeBtnRef = makeQuickBtn(1, "❄ " .. (CONFIG.Theme.Short or CONFIG.Theme.Label), function() return CONFIG.Theme.AccentLight end, cycleTheme)

local renderBtnRef = makeQuickBtn(2, "3D: ON", function() return render3DEnabled and CONFIG.Theme.Green or CONFIG.Theme.Amber end, function(btn)
    render3DEnabled = not render3DEnabled
    pcall(function() RunService:Set3dRenderingEnabled(render3DEnabled) end)
    btn.Text = render3DEnabled and "3D: ON" or "3D: OFF"
    btn.TextColor3 = render3DEnabled and CONFIG.Theme.Green or CONFIG.Theme.Amber
    updateStatus(render3DEnabled and "Đã bật hiển thị 3D bình thường" or "Đã tắt 3D (tiết kiệm tối đa GPU/Pin khi treo máy)", nil, CONFIG.Theme.Amber)
end)

makeQuickBtn(3, "JobId", function() return CONFIG.Theme.Cyan end, function()
    if type(setclipboard) == "function" then
        pcall(setclipboard, tostring(game.JobId or ""))
        showIslandToast("YuseiHub • Clipboard", "Đã sao chép JobId server!", CONFIG.Theme.Cyan, 1.8)
        updateStatus("Đã sao chép JobId: " .. tostring(game.JobId):sub(1, 18) .. "...", nil, CONFIG.Theme.Cyan)
    else
        updateStatus("Executor không hỗ trợ setclipboard", nil, CONFIG.Theme.Red)
    end
end)

makeQuickBtn(4, "Hop", function() return CONFIG.Theme.Amber end, doServerHop)

local rejoinConfirmAt = 0
makeQuickBtn(5, "Rejoin", function() return CONFIG.Theme.Pink end, function(btn)
    local now = os.clock()
    if now > rejoinConfirmAt then
        rejoinConfirmAt = now + 3.5
        btn.Text = "Chắc?"
        updateStatus("Bấm lại 'Chắc?' trong 3.5s để Rejoin server hiện tại", nil, CONFIG.Theme.Pink)
        task.delay(3.6, function()
            if btn and btn.Parent and os.clock() >= rejoinConfirmAt then btn.Text = "Rejoin" end
        end)
        return
    end
    rejoinConfirmAt = 0
    btn.Text = "Rejoin"
    doRejoinNow()
end)

-- Dựng nội dung Quick Action Popover (chuột phải vào Icon Mèo)
local function rebuildQuickPop()
    for _, ch in ipairs(quickPop:GetChildren()) do
        if ch:IsA("TextButton") then ch:Destroy() end
    end
    local items = {
        { label = isMenuOpen and "Ẩn Menu YuseiHub" or "Mở Menu YuseiHub", col = CONFIG.Theme.AccentLight, fn = function() setMenuVisible(not isMenuOpen) end },
    }
    local lastR = findRouteById(Settings.LastRouteId)
    if lastR then
        table.insert(items, { label = "★ Chạy lại: " .. lastR.name, col = lastR.accent, fn = function() runRouteFromUI(lastR) end })
    end
    table.insert(items, {
        label = "Siêu Mượt FPS: " .. (Settings.UltraSmooth and "BẬT" or "TẮT"),
        col = CONFIG.Theme.Amber,
        fn = function()
            Settings.UltraSmooth = not Settings.UltraSmooth
            saveSettings()
            setUltraSmoothFPS(Settings.UltraSmooth)
            for _, fn in ipairs(toggleRefreshers) do fn() end
            showIslandToast("YuseiHub • FPS", Settings.UltraSmooth and "Đã bật Siêu Mượt FPS" or "Đã khôi phục đồ họa gốc", CONFIG.Theme.Amber, 1.5)
        end,
    })
    table.insert(items, {
        label = "3D Render: " .. (render3DEnabled and "BẬT" or "TẮT"),
        col = CONFIG.Theme.Green,
        fn = function()
            render3DEnabled = not render3DEnabled
            pcall(function() RunService:Set3dRenderingEnabled(render3DEnabled) end)
            renderBtnRef.Text = render3DEnabled and "3D: ON" or "3D: OFF"
            renderBtnRef.TextColor3 = render3DEnabled and CONFIG.Theme.Green or CONFIG.Theme.Amber
        end,
    })
    table.insert(items, { label = "❄ Đổi Theme (" .. CONFIG.Theme.Label .. ")", col = CONFIG.Theme.AccentLight, fn = cycleTheme })
    table.insert(items, { label = "Hop Server Ít Người", col = CONFIG.Theme.Amber, fn = doServerHop })
    table.insert(items, { label = "Rejoin Server", col = CONFIG.Theme.Pink, fn = doRejoinNow })

    for idx, it in ipairs(items) do
        local btn = Instance.new("TextButton")
        btn.LayoutOrder = idx
        btn.Size = UDim2.new(1, 0, 0, 26)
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
        btn.MouseEnter:Connect(function()
            playTween(btn, TweenInfo.new(0.12), { BackgroundColor3 = CONFIG.Theme.CardHover }, "bg")
        end)
        btn.MouseLeave:Connect(function()
            playTween(btn, TweenInfo.new(0.12), { BackgroundColor3 = CONFIG.Theme.Surface }, "bg")
        end)
        btn.MouseButton1Click:Connect(function()
            playClickSound(1.2)
            closeQuickPop()
            it.fn()
        end)
    end
end

openQuickPopFn = function()
    playClickSound(1.1)
    if quickPopOpen then
        closeQuickPop()
        return
    end
    rebuildQuickPop()
    local cx, cy = resolvePixelCenter(catHolder.Position)
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local px = (cx + 230 < vp.X) and (cx + 38) or math.max(10, cx - 226)
    local py = math.clamp(cy - 80, 14, math.max(14, vp.Y - 230))
    quickPop.Position = UDim2.fromOffset(px, py)
    quickBackdrop.Visible = true
    quickPop.Visible = true
    quickPopOpen = true
    qpScale.Scale = 0.86
    playTween(qpScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }, "sc")
end

catBtn.MouseButton2Click:Connect(openQuickPopFn)

refreshFilters()
syncGlassBlur(true)

env.__YuseiHub_Cleanup = function()
    destroyLoaderUI()
    setAntiAFK(false)
    if uiSoundObj and uiSoundObj.Parent then
        pcall(function() uiSoundObj:Destroy() end)
        uiSoundObj = nil
    end
    if not render3DEnabled then
        render3DEnabled = true
        pcall(function() RunService:Set3dRenderingEnabled(true) end)
    end
    for _, c in ipairs(persistentConnections) do
        pcall(function() c:Disconnect() end)
    end
    persistentConnections = {}
    env.__YuseiHub_AntiAFK = nil
end

playTween(mainScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Scale = getTargetScale(),
}, "scale")
