-- ============================================================================
-- YuseiHub v5.5 Aurora Pro | Blox Fruits All-in-One • by Yusei
-- Glass Aurora UI • 5 Live Themes • Vector Icons • Animated Cat Mascot
-- Dynamic Island • Reversible Zero-Lag FPS Engine • Viewport-Clamped Drag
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

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
    task.wait()
    LocalPlayer = Players.LocalPlayer
end

local env = (getgenv and getgenv()) or _G

-- Dọn sạch phiên bản cũ nếu chạy lại script
if type(env.__YuseiHub_Cleanup) == "function" then
    pcall(env.__YuseiHub_Cleanup)
end

-- ============================================================================
-- BẢNG CHỦ ĐỀ (5 THEME LIVE • ĐỔI MƯỢT KHÔNG CẦN LOAD LẠI)
-- ============================================================================
local THEME_ORDER = { "Aurora", "Cyber", "Sakura", "Emerald", "Gold" }

local THEMES = {
    Aurora = {
        Label = "Aurora",
        Bg = Color3.fromRGB(10, 11, 20),
        Surface = Color3.fromRGB(16, 18, 33),
        Card = Color3.fromRGB(21, 24, 43),
        CardHover = Color3.fromRGB(31, 34, 62),
        Accent = Color3.fromRGB(154, 108, 255),
        AccentLight = Color3.fromRGB(204, 174, 255),
        Cyan = Color3.fromRGB(68, 212, 255),
        Pink = Color3.fromRGB(255, 126, 196),
        Green = Color3.fromRGB(62, 232, 166),
        Amber = Color3.fromRGB(255, 182, 72),
        Red = Color3.fromRGB(255, 98, 126),
        TextMain = Color3.fromRGB(246, 248, 255),
        TextSub = Color3.fromRGB(156, 166, 204),
        Stroke = Color3.fromRGB(56, 62, 104),
    },
    Cyber = {
        Label = "Cyber",
        Bg = Color3.fromRGB(8, 13, 23),
        Surface = Color3.fromRGB(13, 21, 37),
        Card = Color3.fromRGB(18, 28, 49),
        CardHover = Color3.fromRGB(26, 40, 68),
        Accent = Color3.fromRGB(48, 214, 255),
        AccentLight = Color3.fromRGB(142, 236, 255),
        Cyan = Color3.fromRGB(98, 152, 255),
        Pink = Color3.fromRGB(78, 242, 204),
        Green = Color3.fromRGB(64, 236, 174),
        Amber = Color3.fromRGB(255, 190, 82),
        Red = Color3.fromRGB(255, 98, 126),
        TextMain = Color3.fromRGB(242, 250, 255),
        TextSub = Color3.fromRGB(146, 176, 210),
        Stroke = Color3.fromRGB(46, 74, 114),
    },
    Sakura = {
        Label = "Sakura",
        Bg = Color3.fromRGB(17, 10, 19),
        Surface = Color3.fromRGB(26, 16, 30),
        Card = Color3.fromRGB(35, 22, 41),
        CardHover = Color3.fromRGB(49, 31, 58),
        Accent = Color3.fromRGB(255, 118, 186),
        AccentLight = Color3.fromRGB(255, 182, 218),
        Cyan = Color3.fromRGB(196, 138, 255),
        Pink = Color3.fromRGB(255, 176, 138),
        Green = Color3.fromRGB(88, 232, 178),
        Amber = Color3.fromRGB(255, 192, 92),
        Red = Color3.fromRGB(255, 96, 124),
        TextMain = Color3.fromRGB(255, 246, 252),
        TextSub = Color3.fromRGB(194, 160, 196),
        Stroke = Color3.fromRGB(88, 52, 96),
    },
    Emerald = {
        Label = "Emerald",
        Bg = Color3.fromRGB(8, 16, 14),
        Surface = Color3.fromRGB(13, 25, 22),
        Card = Color3.fromRGB(18, 34, 30),
        CardHover = Color3.fromRGB(26, 48, 42),
        Accent = Color3.fromRGB(58, 228, 158),
        AccentLight = Color3.fromRGB(148, 248, 204),
        Cyan = Color3.fromRGB(68, 214, 238),
        Pink = Color3.fromRGB(152, 244, 122),
        Green = Color3.fromRGB(68, 238, 166),
        Amber = Color3.fromRGB(255, 192, 84),
        Red = Color3.fromRGB(255, 102, 124),
        TextMain = Color3.fromRGB(242, 255, 250),
        TextSub = Color3.fromRGB(148, 186, 174),
        Stroke = Color3.fromRGB(44, 86, 74),
    },
    Gold = {
        Label = "Gold",
        Bg = Color3.fromRGB(14, 12, 9),
        Surface = Color3.fromRGB(23, 20, 15),
        Card = Color3.fromRGB(32, 27, 20),
        CardHover = Color3.fromRGB(46, 39, 28),
        Accent = Color3.fromRGB(255, 190, 72),
        AccentLight = Color3.fromRGB(255, 224, 146),
        Cyan = Color3.fromRGB(255, 142, 98),
        Pink = Color3.fromRGB(255, 212, 118),
        Green = Color3.fromRGB(76, 226, 162),
        Amber = Color3.fromRGB(255, 184, 68),
        Red = Color3.fromRGB(255, 102, 118),
        TextMain = Color3.fromRGB(255, 250, 240),
        TextSub = Color3.fromRGB(190, 176, 148),
        Stroke = Color3.fromRGB(92, 76, 52),
    },
}

-- ============================================================================
-- CẤU HÌNH TRUNG TÂM (7 CHẾ ĐỘ ĐẦY ĐỦ • BY YUSEI)
-- ============================================================================
local CONFIG = {
    HubName = "YuseiHub",
    Author = "by Yusei",
    Version = "v5.5",
    Key = "bananahubcrackedbyx2rune",
    LoaderUrl = "https://api.luaw.dev/files/v2/loaders/2fjgshkp97ydh9x546qfax2ytxywuvqx.lua",
    MaxRetries = 3,
    ConfigFolder = "YuseiHub",
    ConfigFile = "YuseiHub/settings_v5.json",

    -- Để trống "" để dùng Icon Mèo Cute Vector siêu nét + hiệu ứng nhún/chớp mắt/ripple
    -- Hoặc điền "rbxassetid://ID_ANH_MEO" nếu muốn dùng ảnh mèo PNG riêng
    CatIconId = "",

    -- Đặt true nếu muốn tự động ẩn bảng "Có gì mới" khi vào Hub
    AutoHideChangelog = false,

    -- Phím tắt mặc định mở/ẩn nhanh menu
    ToggleKeys = { Enum.KeyCode.RightControl, Enum.KeyCode.Insert },

    -- Bảng màu hiện tại (đồng bộ động theo Theme đang chọn)
    Theme = THEMES.Aurora,

    -- Nội dung bảng Thông Báo Cập Nhật
    UpdateLog = {
        Version = "v5.5 Aurora Pro • by Yusei",
        Subtitle = "Có gì mới • YuseiHub by Yusei",
        CloseButton = "Đóng thông báo",
        Sections = {
            ["main bf"] = "• YuseiHub Main",
            ["kaitun levi"] = "• Kaitun Leviathan",
            ["kaitun"] = "• Kaitun Max",
        },
        Lines = {
            { match = "improve ui loading",          text = "Nâng cấp giao diện YuseiHub Aurora Pro & Loading siêu mượt (by Yusei)" },
            { match = "improve protect boat",        text = "Icon Mèo Vector động + 5 Theme Live + Chống giật lag 0% CPU" },
            { match = "optimize shoot heart levi",   text = "Tối ưu bắn tim & kéo tim Leviathan ổn định hơn" },
            { match = "fix light torch kaitun levi", text = "Sửa lỗi đốt đuốc Kaitun Leviathan (Draco V4)" },
            { match = "fix get dragon claw",         text = "Sửa lỗi tự động nhận Dragon Claw (Kaitun Max)" },
        },
    },
}

-- 7 CHẾ ĐỘ CHÍNH GỌN GÀNG + PHÂN LOẠI + ICON VECTOR RIÊNG
local ROUTES = {
    {
        id = "mainbf",
        name = "Main Hub",
        short = "MAIN",
        iconKind = "crown",
        category = "core",
        tag = "PHỔ BIẾN",
        heavy = false,
        accent = Color3.fromRGB(154, 108, 255),
        accent2 = Color3.fromRGB(78, 196, 255),
        desc = "Farm Level, Boss, Raid, Sea Event, Quest & PvP toàn diện",
    },
    {
        id = "kaitunbf",
        name = "Kaitun Max",
        short = "KAI",
        iconKind = "bolt",
        category = "core",
        tag = "AUTO CÀY",
        heavy = true,
        accent = Color3.fromRGB(56, 228, 162),
        accent2 = Color3.fromRGB(52, 196, 238),
        desc = "Tự động cày Level, Melee, Godhuman, CDK & Soul Guitar",
    },
    {
        id = "farmfruit",
        name = "Auto Farm Fruit",
        short = "FRUIT",
        iconKind = "fruit",
        category = "core",
        tag = "SĂN TRÁI",
        heavy = true,
        accent = Color3.fromRGB(255, 178, 68),
        accent2 = Color3.fromRGB(255, 114, 134),
        desc = "Tự động tìm, nhặt Trái Ác Quỷ và Hop Server liên tục",
    },
    {
        id = "kaitun_levi",
        name = "Kaitun Leviathan",
        short = "LEVI",
        iconKind = "wave",
        category = "core",
        tag = "BIỂN SÂU",
        heavy = true,
        accent = Color3.fromRGB(68, 204, 255),
        accent2 = Color3.fromRGB(148, 118, 255),
        desc = "Tự động săn Leviathan, bắn tim, kéo tim & Draco V4",
    },
    {
        id = "halloween",
        name = "Main + Halloween",
        short = "HALLO",
        iconKind = "pumpkin",
        category = "special",
        tag = "SỰ KIỆN",
        heavy = false,
        reskin = false,
        url = "https://raw.githubusercontent.com/Yuseicute/YuseiHub/main/YuseiHub_Halloween.lua",
        accent = Color3.fromRGB(255, 140, 58),
        accent2 = Color3.fromRGB(198, 110, 255),
        desc = "Full Blox Fruits + Pumpkin Hunt, Trick or Treat & Gacha",
    },
    {
        id = "dungeon",
        name = "Auto Dungeon",
        short = "DUNG",
        iconKind = "portal",
        category = "special",
        tag = "PICK CARD",
        heavy = false,
        reskin = false,
        url = "https://raw.githubusercontent.com/Yuseicute/YuseiHub/main/YuseiHub_Dungeon.lua",
        accent = Color3.fromRGB(94, 174, 255),
        accent2 = Color3.fromRGB(74, 236, 202),
        desc = "Tự tìm pad, đánh Dungeon PvE, tự chọn Card & Halloween 26",
    },
    {
        id = "fluent",
        name = "Fluent Lite",
        short = "LITE",
        iconKind = "spark",
        category = "special",
        tag = "SIÊU NHẸ",
        heavy = false,
        reskin = false,
        url = "https://raw.githubusercontent.com/Yuseicute/YuseiHub/main/YuseiHub_Fluent.lua",
        accent = Color3.fromRGB(255, 120, 190),
        accent2 = Color3.fromRGB(128, 154, 255),
        desc = "UI Fluent mượt nhẹ + Portal Teleport, Smooth Farm & Raid",
    },
}

-- ============================================================================
-- LƯU & ĐỌC CÀI ĐẶT NHẸ (CÓ LƯU THEME)
-- ============================================================================
local Settings = {
    SafeBoot = true,
    ReskinUI = true,
    AntiAFK = true,
    UltraSmooth = true,
    ThemeName = "Aurora",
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
        Settings.ThemeName = "Aurora"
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
-- TWEEN MANAGER (CHỐNG XUNG ĐỘT TWEEN -> MƯỢT 100%, KHÔNG GIẬT)
-- ============================================================================
local activeTweens = setmetatable({}, { __mode = "k" })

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

-- Hiệu ứng sóng lan nhẹ khi bấm nút (tự dọn sau 0.35s)
local function spawnRipple(btn, color)
    if not (btn and btn.Parent) then return end
    local ripple = Instance.new("Frame")
    ripple.Name = "YuseiRipple"
    ripple.AnchorPoint = Vector2.new(0.5, 0.5)
    ripple.Position = UDim2.fromScale(0.5, 0.5)
    ripple.Size = UDim2.fromOffset(8, 8)
    ripple.BackgroundColor3 = color or CONFIG.Theme.AccentLight
    ripple.BackgroundTransparency = 0.55
    ripple.BorderSizePixel = 0
    ripple.Active = false
    ripple.ZIndex = (btn.ZIndex or 3) + 6
    ripple.Parent = btn
    Instance.new("UICorner", ripple).CornerRadius = UDim.new(1, 0)

    local targetDia = math.max(btn.AbsoluteSize.X, btn.AbsoluteSize.Y) * 1.45
    local tw = TweenService:Create(
        ripple,
        TweenInfo.new(0.36, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {
            Size = UDim2.fromOffset(targetDia, targetDia),
            BackgroundTransparency = 1,
        }
    )
    tw.Completed:Connect(function()
        if ripple and ripple.Parent then
            ripple:Destroy()
        end
    end)
    tw:Play()
end

-- ============================================================================
-- TƯƠNG THÍCH EXECUTOR & TỐI ƯU SIÊU MƯỢT (CÓ KHÔI PHỤC ĐỒ HỌA)
-- ============================================================================
local persistentConnections = {}
local guiParent = (gethui and gethui()) or CoreGui
local antiAfkConn = nil
local render3DEnabled = true
local graphicsSnapshot = nil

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

-- Tối ưu FPS có thể bật/tắt mượt mà (lưu snapshot gốc để khôi phục khi tắt)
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
                    if v:IsA("BloomEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") then
                        graphicsSnapshot.Effects[v] = v.Enabled
                    elseif v:IsA("Atmosphere") then
                        graphicsSnapshot.Effects[v] = v.Density
                    end
                end
            end
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
            for _, v in ipairs(Lighting:GetChildren()) do
                if v:IsA("BloomEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") then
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
            if type(setfpscap) == "function" then
                pcall(setfpscap, 120)
            end
        elseif graphicsSnapshot then
            Lighting.GlobalShadows = graphicsSnapshot.GlobalShadows
            Lighting.FogEnd = graphicsSnapshot.FogEnd
            for inst, val in pairs(graphicsSnapshot.Effects) do
                if inst and inst.Parent then
                    if inst:IsA("Atmosphere") then
                        inst.Density = val
                    else
                        inst.Enabled = val
                    end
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

    pcall(function()
        workspace.StreamingEnabled = false
    end)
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
                Headers = { ["User-Agent"] = "YuseiHub-v5.5/Yusei" },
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

        local okGet, body = pcall(function()
            return game:HttpGet(url)
        end)
        if okGet and type(body) == "string" and #body > 20 then
            return body, nil
        elseif not okGet then
            lastErr = tostring(body)
        end
    end

    return nil, lastErr
end

-- ============================================================================
-- ICON MÈO CUTE VECTOR PRO (CHỚP MẮT + RÂU MÈO + MIỆNG W + NHÚN NẢY • 0% LAG)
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

        -- Tai trái
        local earL = Instance.new("Frame")
        earL.Size = UDim2.fromOffset(math.floor(13 * s), math.floor(13 * s))
        earL.Position = UDim2.fromOffset(math.floor(2 * s), 0)
        earL.Rotation = 19
        earL.BackgroundColor3 = Color3.fromRGB(250, 247, 255)
        earL.BorderSizePixel = 0
        earL.Active = false
        earL.ZIndex = baseZ
        earL.Parent = rig
        Instance.new("UICorner", earL).CornerRadius = UDim.new(0, math.max(2, math.floor(3.5 * s)))

        local earLIn = Instance.new("Frame")
        earLIn.AnchorPoint = Vector2.new(0.5, 0.5)
        earLIn.Position = UDim2.new(0.5, 0, 0.56, 0)
        earLIn.Size = UDim2.fromOffset(math.floor(6.5 * s), math.floor(6.5 * s))
        earLIn.BackgroundColor3 = Color3.fromRGB(255, 130, 194)
        earLIn.BorderSizePixel = 0
        earLIn.Active = false
        earLIn.ZIndex = baseZ + 1
        earLIn.Parent = earL
        Instance.new("UICorner", earLIn).CornerRadius = UDim.new(0, math.max(1, math.floor(2 * s)))

        -- Tai phải
        local earR = Instance.new("Frame")
        earR.Size = UDim2.fromOffset(math.floor(13 * s), math.floor(13 * s))
        earR.Position = UDim2.new(1, -math.floor(15 * s), 0, 0)
        earR.Rotation = -19
        earR.BackgroundColor3 = Color3.fromRGB(250, 247, 255)
        earR.BorderSizePixel = 0
        earR.Active = false
        earR.ZIndex = baseZ
        earR.Parent = rig
        Instance.new("UICorner", earR).CornerRadius = UDim.new(0, math.max(2, math.floor(3.5 * s)))

        local earRIn = Instance.new("Frame")
        earRIn.AnchorPoint = Vector2.new(0.5, 0.5)
        earRIn.Position = UDim2.new(0.5, 0, 0.56, 0)
        earRIn.Size = UDim2.fromOffset(math.floor(6.5 * s), math.floor(6.5 * s))
        earRIn.BackgroundColor3 = Color3.fromRGB(255, 130, 194)
        earRIn.BorderSizePixel = 0
        earRIn.Active = false
        earRIn.ZIndex = baseZ + 1
        earRIn.Parent = earR
        Instance.new("UICorner", earRIn).CornerRadius = UDim.new(0, math.max(1, math.floor(2 * s)))

        -- Khuôn mặt mèo tròn có độ sâu gradient nhẹ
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

        -- Mắt long lanh có 2 đốm sáng anime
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

        -- Má hồng phấn mềm mại
        local blushL = Instance.new("Frame")
        blushL.Size = UDim2.fromOffset(math.max(3, math.floor(5.5 * s)), math.max(2, math.floor(3 * s)))
        blushL.Position = UDim2.fromOffset(math.floor(3 * s), math.floor(14.5 * s))
        blushL.BackgroundColor3 = Color3.fromRGB(255, 122, 188)
        blushL.BackgroundTransparency = 0.28
        blushL.BorderSizePixel = 0
        blushL.Active = false
        blushL.ZIndex = baseZ + 3
        blushL.Parent = head
        Instance.new("UICorner", blushL).CornerRadius = UDim.new(1, 0)

        local blushR = blushL:Clone()
        blushR.Position = UDim2.new(1, -math.floor(8.5 * s), 0, math.floor(14.5 * s))
        blushR.Parent = head

        -- Mũi hồng & miệng mèo nhỏ xinh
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

            -- 2 râu mèo thanh mảnh mỗi bên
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

        -- Chớp mắt tự nhiên + vẫy nhẹ tai (tự nghỉ khi ẩn UI -> 0% CPU)
        if enablePlayfulAnim then
            task.spawn(function()
                local cycle = 0
                while rig and rig.Parent do
                    task.wait(3.2)
                    if not (rig and rig.Parent) then break end
                    if isVisibleFn and not isVisibleFn() then
                        continue
                    end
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
-- ICON VECTOR TÙY CHỈNH CHO TỪNG CHẾ ĐỘ (SẮC NÉT 100%, KHÔNG PHỤ THUỘC ASSET ID)
-- ============================================================================
local function mountRouteIcon(parentBox, route)
    local z = (parentBox.ZIndex or 4) + 1
    local c1 = route.accent
    local c2 = route.accent2
    local kind = route.iconKind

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
        dot(4, 4, 0, -9, Color3.fromRGB(255, 255, 255), 4, 0)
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
        dot(5, 5, 0, 0, Color3.fromRGB(255, 255, 255), 3, 45)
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
        dot(5, 5, 0, 0, Color3.fromRGB(255, 255, 255), 6, 0)
    else -- spark
        dot(4, 18, 0, 0, c1, 3, 0)
        dot(18, 4, 0, 0, c2, 3, 0)
        dot(9, 9, 0, 0, Color3.fromRGB(255, 255, 255), 3, 45)
    end
end

-- Gắn hiệu ứng bật nảy lò xo + phát sáng mượt (không xung đột tween)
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
        spawnRipple(clickableObj, CONFIG.Theme.AccentLight)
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
-- ENGINE ĐỔI UI HUB + THAY ICON THÀNH CON MÈO + BY YUSEI (SIÊU NHẸ + LIVE)
-- ============================================================================
local IGNORED_GUI_NAMES = {
    YuseiHub_Loader_UI = true,
    YuseiHub_CatFloat = true,
    YuseiHub_Splash = true,
    YuseiHubStatusUI = true,
    YuseiHubEmergencyControls = true,
    YuseiHub_Fluent_Toggle = true,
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
    return c.R >= 0.76 and c.G >= 0.60 and c.B <= 0.36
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

    if not (isTopLevelToggle or isNamedLogo or isNearHubTitle) then
        return
    end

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
    if item:IsA("TextLabel") or item:IsA("TextButton") then
        reskinTextAndAuthor(item)
    elseif item:IsA("ImageLabel") or item:IsA("ImageButton") then
        tryReplaceBananaIconWithCat(item, screenGui)
    elseif item:IsA("UIStroke") and isBananaYellow(item.Color) then
        item.Color = CONFIG.Theme.Accent
    elseif item:IsA("Frame") and isBananaYellow(item.BackgroundColor3) then
        local n = item.Name:lower()
        if not (n:find("health", 1, true) or n:find("hp", 1, true) or n:find("fruit", 1, true)) then
            item.BackgroundColor3 = CONFIG.Theme.Accent
        end
    end
end

local function reskinHubGuiChunked(screenGui)
    if not screenGui or not screenGui.Parent or IGNORED_GUI_NAMES[screenGui.Name] then return end
    if screenGui:GetAttribute("__YuseiReskinWatching") then return end
    screenGui:SetAttribute("__YuseiReskinWatching", true)

    task.spawn(function()
        for _, waitSec in ipairs({ 0.3, 1.4 }) do
            task.wait(waitSec)
            if not (screenGui and screenGui.Parent) then return end
            local ok, descList = pcall(function() return screenGui:GetDescendants() end)
            if ok and type(descList) == "table" then
                for i = 1, #descList do
                    reskinSingleElement(descList[i], screenGui)
                    if i % 36 == 0 then
                        task.wait()
                    end
                end
            end
        end
    end)

    -- Theo dõi element mới mở sau (modal/tab) với độ trễ nhẹ 0% giật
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
            if h and h ~= CoreGui then
                table.insert(targets, h)
            end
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
-- DYNAMIC ISLAND PRO (LOADING + THÔNG BÁO TOAST SIÊU MƯỢT)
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

    local pill = Instance.new("Frame")
    pill.AnchorPoint = Vector2.new(0.5, 0)
    pill.Position = UDim2.new(0.5, 0, 0, 16)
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
    pctLbl.Size = UDim2.fromOffset(54, 18)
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
    barFill.BackgroundColor3 = CONFIG.Theme.Accent
    barFill.BorderSizePixel = 0
    barFill.Parent = barBg
    Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

    local barGrad = Instance.new("UIGradient", barFill)
    barGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
        ColorSequenceKeypoint.new(1, CONFIG.Theme.Cyan),
    })

    playTween(pill, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(352, 62),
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
-- KHỞI CHẠY CHẾ ĐỘ (SIÊU MƯỢT + CHỐNG CRASH + DYNAMIC ISLAND)
-- ============================================================================
local isLaunching = false
local launchedRouteId = nil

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
    report("Sẵn sàng • Đang mở " .. routeObj.name .. "!", 1, CONFIG.Theme.Green)

    if beforeExecuteCb then
        pcall(beforeExecuteCb)
    end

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
    local targetId = tostring(env.YuseiHub_Mode):lower()
    for _, route in ipairs(ROUTES) do
        if route.id:lower() == targetId then
            launchRoute(route, nil, nil)
            return
        end
    end
end

-- Áp dụng tức thì các tùy chọn đã lưu khi mở Loader
if Settings.AntiAFK then setAntiAFK(true) end
if Settings.UltraSmooth then setUltraSmoothFPS(true) end

-- ============================================================================
-- MÀN HÌNH LOADING KHỞI ĐỘNG NHANH + DỌN UI CŨ
-- ============================================================================
local bootSplash = createDynamicIslandLoader()
bootSplash.Set("Đang khởi chạy " .. CONFIG.HubName .. " " .. CONFIG.Version .. " " .. CONFIG.Author .. "...", 0.48, CONFIG.Theme.Accent)
task.wait(0.18)
bootSplash.Set("Giao diện Aurora Pro đã sẵn sàng!", 1, CONFIG.Theme.Green)
bootSplash.Close(0.45)

for _, oldName in ipairs({ "YuseiHub_Loader_UI", "YuseiHub_CatFloat" }) do
    local found = guiParent:FindFirstChild(oldName)
    if found then found:Destroy() end
end

local uiConnections = {}
local isMenuOpen = true
local isAlive = true
local BASE_W, BASE_H = 602, 474

local gui = Instance.new("ScreenGui")
gui.Name = "YuseiHub_Loader_UI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 1000
gui.Parent = guiParent

-- Khung chính Aurora Glass
local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.Size = UDim2.fromOffset(BASE_W, BASE_H)
main.BackgroundColor3 = CONFIG.Theme.Bg
main.BackgroundTransparency = 0.04
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 22)

local mainScale = Instance.new("UIScale", main)
mainScale.Scale = 0.86

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Thickness = 2
mainStroke.Color = Color3.fromRGB(255, 255, 255)
mainStroke.Transparency = 0.14

local mainBorderGrad = Instance.new("UIGradient", mainStroke)
mainBorderGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
    ColorSequenceKeypoint.new(0.35, CONFIG.Theme.Cyan),
    ColorSequenceKeypoint.new(0.7, CONFIG.Theme.Pink),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Accent),
})
TweenService:Create(mainBorderGrad, TweenInfo.new(6.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
    Rotation = 360,
}):Play()

-- Dải ánh sáng Aurora mềm trên đỉnh + góc dưới
local aurora = Instance.new("Frame")
aurora.Size = UDim2.new(1, 0, 0, 140)
aurora.BackgroundColor3 = CONFIG.Theme.Accent
aurora.BackgroundTransparency = 0.86
aurora.BorderSizePixel = 0
aurora.Parent = main

local auroraGrad = Instance.new("UIGradient", aurora)
auroraGrad.Rotation = 90
auroraGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.12),
    NumberSequenceKeypoint.new(1, 1),
})

local auroraBottom = Instance.new("Frame")
auroraBottom.AnchorPoint = Vector2.new(0, 1)
auroraBottom.Position = UDim2.new(0, 0, 1, 0)
auroraBottom.Size = UDim2.new(1, 0, 0, 90)
auroraBottom.BackgroundColor3 = CONFIG.Theme.Cyan
auroraBottom.BackgroundTransparency = 0.91
auroraBottom.BorderSizePixel = 0
auroraBottom.Parent = main

local auroraBotGrad = Instance.new("UIGradient", auroraBottom)
auroraBotGrad.Rotation = 270
auroraBotGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.2),
    NumberSequenceKeypoint.new(1, 1),
})

local function getTargetScale()
    local cam = workspace.CurrentCamera
    if not cam then return 1 end
    local vp = cam.ViewportSize
    local sx = (vp.X - 28) / BASE_W
    local sy = (vp.Y - 28) / BASE_H
    return math.clamp(math.min(sx, sy, 1), 0.58, 1)
end

-- Tự điều chỉnh tỉ lệ khi đổi kích thước màn hình / xoay ngang dọc
local function bindViewportResize()
    local cam = workspace.CurrentCamera
    if not cam then return end
    table.insert(uiConnections, cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        if isAlive and isMenuOpen and mainScale and mainScale.Parent then
            playTween(mainScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = getTargetScale(),
            }, "scale")
        end
    end))
end
bindViewportResize()

-- ============================================================================
-- HEADER + LOGO MÈO + TELEMETRY (EXECUTOR • FPS • PING)
-- ============================================================================
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 68)
header.BackgroundColor3 = CONFIG.Theme.Surface
header.BackgroundTransparency = 0.2
header.BorderSizePixel = 0
header.ZIndex = 2
header.Parent = main

local headerLine = Instance.new("Frame")
headerLine.Position = UDim2.new(0, 18, 1, -1)
headerLine.Size = UDim2.new(1, -36, 0, 1)
headerLine.BackgroundColor3 = CONFIG.Theme.Accent
headerLine.BackgroundTransparency = 0.68
headerLine.BorderSizePixel = 0
headerLine.ZIndex = 2
headerLine.Parent = header

local headerLogo = Instance.new("Frame")
headerLogo.Position = UDim2.fromOffset(18, 12)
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
titleLbl.Position = UDim2.fromOffset(72, 10)
titleLbl.Size = UDim2.fromOffset(132, 24)
titleLbl.BackgroundTransparency = 1
titleLbl.Font = Enum.Font.GothamBlack
titleLbl.TextSize = 22
titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Text = CONFIG.HubName
titleLbl.ZIndex = 3
titleLbl.Parent = header

local titleGrad = Instance.new("UIGradient", titleLbl)
titleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.55, CONFIG.Theme.AccentLight),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Cyan),
})

local authorPill = Instance.new("TextLabel")
authorPill.Position = UDim2.fromOffset(186, 13)
authorPill.Size = UDim2.fromOffset(66, 19)
authorPill.BackgroundColor3 = CONFIG.Theme.Accent
authorPill.BackgroundTransparency = 0.78
authorPill.Font = Enum.Font.GothamBold
authorPill.TextSize = 10
authorPill.TextColor3 = CONFIG.Theme.AccentLight
authorPill.Text = CONFIG.Author
authorPill.ZIndex = 3
authorPill.Parent = header
Instance.new("UICorner", authorPill).CornerRadius = UDim.new(0, 6)

local subLbl = Instance.new("TextLabel")
subLbl.Position = UDim2.fromOffset(72, 37)
subLbl.Size = UDim2.fromOffset(250, 17)
subLbl.BackgroundTransparency = 1
subLbl.Font = Enum.Font.GothamMedium
subLbl.TextSize = 11.5
subLbl.TextColor3 = CONFIG.Theme.TextSub
subLbl.TextXAlignment = Enum.TextXAlignment.Left
subLbl.Text = "Blox Fruits " .. CONFIG.Version .. " • 7 Chế Độ • RCtrl Ẩn/Hiện"
subLbl.ZIndex = 3
subLbl.Parent = header

local infoPill = Instance.new("TextLabel")
infoPill.AnchorPoint = Vector2.new(1, 0.5)
infoPill.Position = UDim2.new(1, -94, 0.5, 0)
infoPill.Size = UDim2.fromOffset(154, 27)
infoPill.BackgroundColor3 = CONFIG.Theme.Card
infoPill.Font = Enum.Font.GothamMedium
infoPill.TextSize = 11
infoPill.TextColor3 = CONFIG.Theme.Cyan
infoPill.Text = getExecutorName():sub(1, 8) .. " • --fps • --ms"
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
-- ICON MÈO NỔI (KÉO THẢ CHỐNG LỌT MÀN HÌNH + BẬT NẢY + RIPPLE • 0% LAG)
-- ============================================================================
local catGui = Instance.new("ScreenGui")
catGui.Name = "YuseiHub_CatFloat"
catGui.ResetOnSpawn = false
catGui.IgnoreGuiInset = true
catGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
catGui.DisplayOrder = 1001
catGui.Parent = guiParent

local catBtn = Instance.new("TextButton")
catBtn.Name = "CatButton"
catBtn.AnchorPoint = Vector2.new(0.5, 0.5)
catBtn.Position = UDim2.new(0, 44, 0.5, 0)
catBtn.Size = UDim2.fromOffset(58, 58)
catBtn.BackgroundColor3 = Color3.fromRGB(18, 17, 36)
catBtn.AutoButtonColor = false
catBtn.Text = ""
catBtn.BorderSizePixel = 0
catBtn.ClipsDescendants = false
catBtn.Parent = catGui
Instance.new("UICorner", catBtn).CornerRadius = UDim.new(1, 0)

local catRing = Instance.new("UIStroke", catBtn)
catRing.Thickness = 2.4
catRing.Color = Color3.fromRGB(255, 255, 255)
catRing.Transparency = 0.12

local catRingGrad = Instance.new("UIGradient", catRing)
catRingGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
    ColorSequenceKeypoint.new(0.35, CONFIG.Theme.Cyan),
    ColorSequenceKeypoint.new(0.7, CONFIG.Theme.Pink),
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

local function setMenuVisible(visible)
    if isMenuOpen == visible then return end
    isMenuOpen = visible
    if visible then
        main.Visible = true
        mainScale.Scale = 0.86
        playTween(mainScale, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = getTargetScale(),
        }, "scale")
    else
        playTween(mainScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Scale = 0.86,
        }, "scale")
        task.delay(0.16, function()
            if not isMenuOpen and main and main.Parent then
                main.Visible = false
            end
        end)
    end
end

local function destroyLoaderUI()
    isAlive = false
    for _, c in ipairs(uiConnections) do
        pcall(function() c:Disconnect() end)
    end
    uiConnections = {}
    if gui and gui.Parent then
        playTween(mainScale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Scale = 0.82,
        }, "scale")
        task.delay(0.16, function()
            if gui and gui.Parent then gui:Destroy() end
        end)
    end
    if catGui and catGui.Parent then catGui:Destroy() end
end

minBtn.MouseButton1Click:Connect(function() setMenuVisible(false) end)
closeBtn.MouseButton1Click:Connect(destroyLoaderUI)

-- Phím tắt RightControl / Insert để ẩn hiện nhanh
table.insert(uiConnections, UserInputService.InputBegan:Connect(function(input, gp)
    if gp or not isAlive then return end
    if UserInputService:GetFocusedTextBox() then return end
    for _, kc in ipairs(CONFIG.ToggleKeys) do
        if input.KeyCode == kc then
            setMenuVisible(not isMenuOpen)
            break
        end
    end
end))

-- Kéo thả có kẹp biên màn hình (tính theo ViewportSize -> không lệch TopBar Inset)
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

do
    local dragging, moved, dragStart, startX, startY = false, false, nil, 0, 0
    catBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, moved, dragStart = true, false, input.Position
            startX, startY = resolvePixelCenter(catBtn.Position)
        end
    end)
    table.insert(uiConnections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            if delta.Magnitude > 6 then
                moved = true
                local nx, ny = clampToViewport(startX + delta.X, startY + delta.Y, 34, 34)
                catBtn.Position = UDim2.fromOffset(nx, ny)
            end
        end
    end))
    table.insert(uiConnections, UserInputService.InputEnded:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            if not moved then setMenuVisible(not isMenuOpen) end
        end
    end))
end

do
    local dragging, dragStart, startX, startY = false, nil, 0, 0
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, dragStart = true, input.Position
            startX, startY = resolvePixelCenter(main.Position)
        end
    end)
    table.insert(uiConnections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            local nx, ny = clampToViewport(startX + delta.X, startY + delta.Y, 80, 60)
            main.Position = UDim2.fromOffset(nx, ny)
        end
    end))
    table.insert(uiConnections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))
end

-- Theo dõi FPS & Ping siêu nhẹ (chỉ đếm & cập nhật 1.5s/lần khi menu đang mở)
do
    local frames, accum = 0, 0
    local execShort = getExecutorName():sub(1, 8)
    table.insert(uiConnections, RunService.Heartbeat:Connect(function(dt)
        if not (isAlive and isMenuOpen) then return end
        frames = frames + 1
        accum = accum + dt
        if accum >= 1.5 then
            local fps = math.floor(frames / accum + 0.5)
            frames, accum = 0, 0
            local pingVal = "--"
            pcall(function()
                pingVal = tostring(math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()))
            end)
            if infoPill and infoPill.Parent then
                infoPill.Text = execShort .. " • " .. tostring(fps) .. "fps • " .. pingVal .. "ms"
            end
        end
    end))
end

-- ============================================================================
-- THANH LỌC CHẾ ĐỘ + TIỆN ÍCH NHANH (THEME, REJOIN, HOP, JOBID, 3D RENDER)
-- ============================================================================
local toolBar = Instance.new("Frame")
toolBar.Position = UDim2.fromOffset(18, 78)
toolBar.Size = UDim2.new(1, -36, 0, 30)
toolBar.BackgroundTransparency = 1
toolBar.ZIndex = 3
toolBar.Parent = main

local filterHolder = Instance.new("Frame")
filterHolder.Size = UDim2.new(0.52, -4, 1, 0)
filterHolder.BackgroundTransparency = 1
filterHolder.ZIndex = 3
filterHolder.Parent = toolBar

local filterLayout = Instance.new("UIListLayout", filterHolder)
filterLayout.FillDirection = Enum.FillDirection.Horizontal
filterLayout.Padding = UDim.new(0, 6)
filterLayout.SortOrder = Enum.SortOrder.LayoutOrder

local quickHolder = Instance.new("Frame")
quickHolder.AnchorPoint = Vector2.new(1, 0)
quickHolder.Position = UDim2.new(1, 0, 0, 0)
quickHolder.Size = UDim2.new(0.48, -4, 1, 0)
quickHolder.BackgroundTransparency = 1
quickHolder.ZIndex = 3
quickHolder.Parent = toolBar

local quickLayout = Instance.new("UIListLayout", quickHolder)
quickLayout.FillDirection = Enum.FillDirection.Horizontal
quickLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
quickLayout.Padding = UDim.new(0, 6)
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

local statusLbl = Instance.new("TextLabel")
statusLbl.Position = UDim2.fromOffset(26, 7)
statusLbl.Size = UDim2.new(1, -108, 0, 18)
statusLbl.BackgroundTransparency = 1
statusLbl.Font = Enum.Font.GothamMedium
statusLbl.TextSize = 12
statusLbl.TextColor3 = Color3.fromRGB(210, 218, 244)
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextTruncate = Enum.TextTruncate.AtEnd
statusLbl.Text = "Sẵn sàng • Chọn 1 trong 7 chế độ để khởi chạy siêu mượt"
statusLbl.ZIndex = 3
statusLbl.Parent = footer

local creditLbl = Instance.new("TextLabel")
creditLbl.AnchorPoint = Vector2.new(1, 0)
creditLbl.Position = UDim2.new(1, -12, 0, 7)
creditLbl.Size = UDim2.fromOffset(76, 18)
creditLbl.BackgroundTransparency = 1
creditLbl.Font = Enum.Font.GothamBold
creditLbl.TextSize = 11
creditLbl.TextColor3 = CONFIG.Theme.AccentLight
creditLbl.TextXAlignment = Enum.TextXAlignment.Right
creditLbl.Text = CONFIG.Author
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
barFill.BackgroundColor3 = CONFIG.Theme.Accent
barFill.BorderSizePixel = 0
barFill.ZIndex = 4
barFill.Parent = barBg
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

local function updateStatus(msg, progress, color)
    if not (isAlive and statusLbl and statusLbl.Parent) then return end
    statusLbl.Text = msg
    if color then
        statusDot.BackgroundColor3 = color
        barFill.BackgroundColor3 = color
        statusLbl.TextColor3 = color
    end
    if progress then
        playTween(barFill, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(math.clamp(progress, 0, 1), 0, 1, 0),
        }, "bar")
    end
end

-- ============================================================================
-- LƯỚI 2 CỘT CHO 7 CHẾ ĐỘ (ICON VECTOR + HIỆU ỨNG SHIMMER + HOVER MƯỢT)
-- ============================================================================
local gridHolder = Instance.new("ScrollingFrame")
gridHolder.Position = UDim2.fromOffset(14, 116)
gridHolder.Size = UDim2.new(1, -28, 0, 240)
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

for i, route in ipairs(ROUTES) do
    local card = Instance.new("TextButton")
    card.LayoutOrder = i
    card.BackgroundColor3 = CONFIG.Theme.Card
    card.AutoButtonColor = false
    card.Text = ""
    card.ClipsDescendants = true
    card.ZIndex = 3
    card.Parent = gridHolder
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 15)

    local cardScale = Instance.new("UIScale", card)
    cardScale.Scale = 0.92
    task.delay(0.04 * i, function()
        if card and card.Parent then
            playTween(cardScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
        end
    end)

    local cardStroke = Instance.new("UIStroke", card)
    cardStroke.Color = CONFIG.Theme.Stroke
    cardStroke.Thickness = 1.2

    -- Dải ánh sáng shimmer trượt qua khi hover
    local shimmer = Instance.new("Frame")
    shimmer.Position = UDim2.new(-0.6, 0, 0, 0)
    shimmer.Size = UDim2.new(0.45, 0, 1, 0)
    shimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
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

    -- Hộp Icon Vector riêng cho từng chế độ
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
    mountRouteIcon(iconWrap, route)

    local tagPill = Instance.new("TextLabel")
    tagPill.AnchorPoint = Vector2.new(1, 0)
    tagPill.Position = UDim2.new(1, -12, 0, 13)
    tagPill.Size = UDim2.fromOffset(74, 19)
    tagPill.BackgroundColor3 = route.accent2
    tagPill.BackgroundTransparency = 0.84
    tagPill.Font = Enum.Font.GothamBold
    tagPill.TextSize = 9
    tagPill.TextColor3 = route.accent2
    tagPill.Text = route.tag
    tagPill.ZIndex = 4
    tagPill.Parent = card
    Instance.new("UICorner", tagPill).CornerRadius = UDim.new(0, 6)

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Position = UDim2.fromOffset(56, 12)
    nameLbl.Size = UDim2.new(1, -144, 0, 20)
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
    shortLbl.Text = route.short .. " • Sẵn sàng"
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
    })

    card.MouseEnter:Connect(function()
        if isLaunching then return end
        playTween(card, TweenInfo.new(0.15), { BackgroundColor3 = CONFIG.Theme.CardHover }, "bg")
        playTween(cardStroke, TweenInfo.new(0.15), { Color = route.accent, Thickness = 1.7 }, "stroke")
        playTween(accentBar, TweenInfo.new(0.18), { Size = UDim2.fromOffset(5, 76), Position = UDim2.fromOffset(0, 10) }, "bar")
        shimmer.Position = UDim2.new(-0.55, 0, 0, 0)
        playTween(shimmer, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(1.2, 0, 0, 0),
        }, "shimmer")
    end)

    card.MouseLeave:Connect(function()
        local isActive = (launchedRouteId == route.id)
        playTween(card, TweenInfo.new(0.15), { BackgroundColor3 = CONFIG.Theme.Card }, "bg")
        playTween(cardStroke, TweenInfo.new(0.15), {
            Color = isActive and route.accent or CONFIG.Theme.Stroke,
            Thickness = isActive and 1.5 or 1.2,
        }, "stroke")
        playTween(accentBar, TweenInfo.new(0.18), { Size = UDim2.fromOffset(4, 64), Position = UDim2.fromOffset(0, 16) }, "bar")
    end)

    card.MouseButton1Click:Connect(function()
        if isLaunching then return end
        spawnRipple(card, route.accent)
        playTween(cardScale, TweenInfo.new(0.08), { Scale = 0.96 }, "scale")
        task.delay(0.09, function()
            if card and card.Parent then
                playTween(cardScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }, "scale")
            end
        end)
        task.spawn(function()
            local okLaunch = launchRoute(route, updateStatus, function()
                setMenuVisible(false)
                catDot.BackgroundColor3 = route.accent
            end)
            if okLaunch then
                for _, ref in ipairs(cardRefs) do
                    if ref.route.id == route.id then
                        ref.shortLbl.Text = ref.route.short .. " • Đang chạy"
                        ref.stroke.Color = ref.route.accent
                    else
                        ref.shortLbl.Text = ref.route.short .. " • Sẵn sàng"
                        ref.stroke.Color = CONFIG.Theme.Stroke
                    end
                end
            end
        end)
    end)
end

-- Bộ lọc danh mục (Tất cả / Chính / Sự kiện)
local activeFilter = "all"
local filterButtons = {}

local FILTERS = {
    { id = "all",     label = "Tất cả (7)" },
    { id = "core",    label = "Chính & Kaitun" },
    { id = "special", label = "Sự kiện & Lite" },
}

local function refreshFilters()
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
    for _, ref in ipairs(cardRefs) do
        ref.card.Visible = (activeFilter == "all") or (ref.route.category == activeFilter)
    end
    gridHolder.CanvasPosition = Vector2.new(0, 0)
end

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
        activeFilter = f.id
        refreshFilters()
    end)
end

-- ============================================================================
-- HÀNG 4 NÚT TIỆN ÍCH CỐT LÕI (CHỐNG CRASH, UI+MÈO, ANTI-AFK, SIÊU MƯỢT)
-- ============================================================================
local optRow = Instance.new("Frame")
optRow.AnchorPoint = Vector2.new(0, 1)
optRow.Position = UDim2.new(0, 18, 1, -74)
optRow.Size = UDim2.new(1, -36, 0, 34)
optRow.BackgroundTransparency = 1
optRow.ZIndex = 2
optRow.Parent = main

local optLayout = Instance.new("UIListLayout", optRow)
optLayout.FillDirection = Enum.FillDirection.Horizontal
optLayout.Padding = UDim.new(0, 8)
optLayout.SortOrder = Enum.SortOrder.LayoutOrder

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
        Settings[item.key] = not Settings[item.key]
        saveSettings()
        refresh()
        spawnRipple(pill, CONFIG.Theme[item.colorKey])

        if item.key == "AntiAFK" then
            setAntiAFK(Settings.AntiAFK)
            updateStatus("Anti-AFK: " .. (Settings.AntiAFK and "Đang bật" or "Đã tắt"), nil, CONFIG.Theme.Cyan)
        elseif item.key == "UltraSmooth" then
            setUltraSmoothFPS(Settings.UltraSmooth)
            updateStatus("Siêu Mượt FPS: " .. (Settings.UltraSmooth and "Đã tối ưu đồ họa & 120 FPS" or "Đã khôi phục đồ họa gốc"), nil, CONFIG.Theme.Amber)
        else
            updateStatus(item.label .. ": " .. (Settings[item.key] and "Bật" or "Tắt"), nil, CONFIG.Theme[item.colorKey])
        end
    end)
end

-- ============================================================================
-- HÀM ĐỔI THEME LIVE + CÁC NÚT TIỆN ÍCH NHANH (THEME, 3D, JOBID, HOP, REJOIN)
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
    playTween(header, ti, { BackgroundColor3 = t.Surface }, "theme")
    playTween(headerLine, ti, { BackgroundColor3 = t.Accent }, "theme")
    playTween(headerLogo, ti, { BackgroundColor3 = t.Card }, "theme")
    playTween(hlStroke, ti, { Color = t.Accent }, "theme")
    playTween(aurora, ti, { BackgroundColor3 = t.Accent }, "theme")
    playTween(auroraBottom, ti, { BackgroundColor3 = t.Cyan }, "theme")
    playTween(authorPill, ti, { BackgroundColor3 = t.Accent, TextColor3 = t.AccentLight }, "theme")
    playTween(subLbl, ti, { TextColor3 = t.TextSub }, "theme")
    playTween(infoPill, ti, { BackgroundColor3 = t.Card, TextColor3 = t.Cyan }, "theme")
    playTween(infoPillStroke, ti, { Color = t.Stroke }, "theme")
    playTween(minBtn, ti, { BackgroundColor3 = t.Card }, "theme")
    playTween(footer, ti, { BackgroundColor3 = t.Surface }, "theme")
    playTween(footerStroke, ti, { Color = t.Stroke }, "theme")
    playTween(barBg, ti, { BackgroundColor3 = t.Card }, "theme")
    playTween(creditLbl, ti, { TextColor3 = t.AccentLight }, "theme")
    playTween(dotStroke, ti, { Color = t.Bg }, "theme")
    gridHolder.ScrollBarImageColor3 = t.Accent

    mainBorderGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, t.Accent),
        ColorSequenceKeypoint.new(0.35, t.Cyan),
        ColorSequenceKeypoint.new(0.7, t.Pink),
        ColorSequenceKeypoint.new(1, t.Accent),
    })
    catRingGrad.Color = mainBorderGrad.Color
    titleGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.55, t.AccentLight),
        ColorSequenceKeypoint.new(1, t.Cyan),
    })

    for _, ref in ipairs(cardRefs) do
        playTween(ref.card, ti, { BackgroundColor3 = t.Card }, "bg")
        playTween(ref.nameLbl, ti, { TextColor3 = t.TextMain }, "theme")
        playTween(ref.descLbl, ti, { TextColor3 = t.TextSub }, "theme")
        if launchedRouteId ~= ref.route.id then
            playTween(ref.stroke, ti, { Color = t.Stroke }, "stroke")
        end
    end

    for _, qb in ipairs(quickButtons) do
        playTween(qb.btn, ti, { BackgroundColor3 = t.Surface, TextColor3 = qb.colorFn() }, "bg")
        playTween(qb.stroke, ti, { Color = t.Stroke }, "stroke")
    end

    if themeBtnRef then
        themeBtnRef.Text = "✦ " .. t.Label
    end

    refreshFilters()
    for _, fn in ipairs(toggleRefreshers) do fn() end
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
    pad.PaddingLeft = UDim.new(0, 9)
    pad.PaddingRight = UDim.new(0, 9)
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
        spawnRipple(b, colorFn())
        onClick(b)
    end)

    table.insert(quickButtons, { btn = b, stroke = st, colorFn = colorFn })
    return b
end

themeBtnRef = makeQuickBtn(1, "✦ " .. CONFIG.Theme.Label, function() return CONFIG.Theme.AccentLight end, function()
    local curIdx = table.find(THEME_ORDER, Settings.ThemeName) or 1
    local nextName = THEME_ORDER[(curIdx % #THEME_ORDER) + 1]
    applyTheme(nextName, true)
    updateStatus("Đã đổi giao diện sang Theme: " .. THEMES[nextName].Label, nil, CONFIG.Theme.AccentLight)
end)

makeQuickBtn(2, "3D: ON", function() return render3DEnabled and CONFIG.Theme.Green or CONFIG.Theme.Amber end, function(btn)
    render3DEnabled = not render3DEnabled
    pcall(function() RunService:Set3dRenderingEnabled(render3DEnabled) end)
    btn.Text = render3DEnabled and "3D: ON" or "3D: OFF"
    btn.TextColor3 = render3DEnabled and CONFIG.Theme.Green or CONFIG.Theme.Amber
    updateStatus(render3DEnabled and "Đã bật hiển thị 3D bình thường" or "Đã tắt 3D (tiết kiệm tối đa GPU/Pin khi treo máy)", nil, CONFIG.Theme.Amber)
end)

makeQuickBtn(3, "JobId", function() return CONFIG.Theme.Cyan end, function()
    if type(setclipboard) == "function" then
        pcall(setclipboard, tostring(game.JobId or ""))
        showIslandToast("YuseiHub • Clipboard", "Đã sao chép JobId server hiện tại!", CONFIG.Theme.Cyan, 1.8)
        updateStatus("Đã sao chép JobId: " .. tostring(game.JobId):sub(1, 18) .. "...", nil, CONFIG.Theme.Cyan)
    else
        updateStatus("Executor không hỗ trợ setclipboard", nil, CONFIG.Theme.Red)
    end
end)

local hopBusy = false
makeQuickBtn(4, "Hop", function() return CONFIG.Theme.Amber end, function()
    if hopBusy then return end
    hopBusy = true
    updateStatus("Đang tìm server ít người...", 0.4, CONFIG.Theme.Amber)
    task.spawn(function()
        local targetServer = nil
        pcall(function()
            local url = string.format(
                "https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=50",
                game.PlaceId
            )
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
end)

local rejoinConfirmAt = 0
makeQuickBtn(5, "Rejoin", function() return CONFIG.Theme.Pink end, function(btn)
    local now = os.clock()
    if now > rejoinConfirmAt then
        rejoinConfirmAt = now + 3.5
        btn.Text = "Chắc?"
        updateStatus("Bấm lại 'Chắc?' trong 3.5s để Rejoin server hiện tại", nil, CONFIG.Theme.Pink)
        task.delay(3.6, function()
            if btn and btn.Parent and os.clock() >= rejoinConfirmAt then
                btn.Text = "Rejoin"
            end
        end)
        return
    end
    rejoinConfirmAt = 0
    btn.Text = "Rejoin"
    showIslandToast("YuseiHub • Rejoin", "Đang vào lại server...", CONFIG.Theme.Pink, 2.2)
    pcall(function()
        if game.JobId and game.JobId ~= "" then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        else
            TeleportService:Teleport(game.PlaceId, LocalPlayer)
        end
    end)
end)

refreshFilters()

env.__YuseiHub_Cleanup = function()
    destroyLoaderUI()
    setAntiAFK(false)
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
