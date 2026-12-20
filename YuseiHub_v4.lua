-- ============================================================================
-- YuseiHub v4.0 | Blox Fruits All-in-One • by Yusei
-- Glass Aurora UI • Animated Cat Icon • Dynamic Loading • Zero-Lag Engine
-- GitHub: https://github.com/Yuseicute/YuseiHub
-- ============================================================================

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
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
-- CẤU HÌNH TRUNG TÂM (CHỈ 4 MỤC CHÍNH • BY YUSEI)
-- ============================================================================
local CONFIG = {
    HubName = "YuseiHub",
    Author = "by Yusei",
    Version = "v4.0",
    Key = "bananahubcrackedbyx2rune",
    LoaderUrl = "https://api.luaw.dev/files/v2/loaders/2fjgshkp97ydh9x546qfax2ytxywuvqx.lua",
    MaxRetries = 3,
    ConfigFolder = "YuseiHub",
    ConfigFile = "YuseiHub/settings_v4.json",

    -- Để trống "" để tự động dùng Icon Mèo Cute Vector siêu nét + hiệu ứng y chang icon cũ
    -- Hoặc điền "rbxassetid://ID_ANH_MEO" nếu muốn dùng ảnh mèo PNG riêng
    CatIconId = "",

    -- Đặt true nếu muốn tự động ẩn luôn bảng "Có gì mới" khi vào Hub
    AutoHideChangelog = false,

    -- Bảng màu YuseiHub (dùng để đồng bộ & đổi màu vàng cũ của Hub sang Tím Neon sang trọng)
    Theme = {
        Bg = Color3.fromRGB(10, 11, 20),
        Surface = Color3.fromRGB(16, 18, 32),
        Card = Color3.fromRGB(21, 23, 40),
        CardHover = Color3.fromRGB(30, 32, 56),
        Accent = Color3.fromRGB(154, 108, 255),
        AccentLight = Color3.fromRGB(196, 166, 255),
        Cyan = Color3.fromRGB(68, 212, 255),
        Pink = Color3.fromRGB(255, 126, 196),
        Green = Color3.fromRGB(62, 228, 162),
        Amber = Color3.fromRGB(255, 178, 68),
        Red = Color3.fromRGB(255, 98, 124),
        TextMain = Color3.fromRGB(246, 248, 255),
        TextSub = Color3.fromRGB(154, 164, 198),
        Stroke = Color3.fromRGB(54, 58, 96),
    },

    -- Nội dung bảng Thông Báo Cập Nhật (thay thế hoàn toàn bảng cũ)
    UpdateLog = {
        Version = "v4.0 • by Yusei",
        Subtitle = "Có gì mới • YuseiHub by Yusei",
        CloseButton = "Đóng thông báo",
        Sections = {
            ["main bf"] = "• YuseiHub Main",
            ["kaitun levi"] = "• Kaitun Leviathan",
            ["kaitun"] = "• Kaitun Max",
        },
        Lines = {
            { match = "improve ui loading",          text = "Nâng cấp giao diện YuseiHub & Loading siêu mượt (by Yusei)" },
            { match = "improve protect boat",        text = "Thay toàn bộ icon sang Mèo hiệu ứng + Chống Crash 4 chế độ" },
            { match = "optimize shoot heart levi",   text = "Tối ưu bắn tim & kéo tim Leviathan ổn định hơn" },
            { match = "fix light torch kaitun levi", text = "Sửa lỗi đốt đuốc Kaitun Leviathan (Draco V4)" },
            { match = "fix get dragon claw",         text = "Sửa lỗi tự động nhận Dragon Claw (Kaitun Max)" },
        },
    },
}

-- ĐÚNG 4 MỤC CHÍNH GỌN GÀNG
local ROUTES = {
    {
        id = "mainbf",
        name = "Main Hub",
        short = "MAIN",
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
        tag = "AUTO CÀY",
        heavy = true,
        accent = Color3.fromRGB(56, 222, 158),
        accent2 = Color3.fromRGB(52, 194, 235),
        desc = "Tự động cày Level, Melee, Godhuman, CDK, Soul Guitar",
    },
    {
        id = "farmfruit",
        name = "Auto Farm Fruit",
        short = "FRUIT",
        tag = "SĂN TRÁI",
        heavy = true,
        accent = Color3.fromRGB(255, 174, 64),
        accent2 = Color3.fromRGB(255, 112, 128),
        desc = "Tự động tìm, nhặt Trái Ác Quỷ và Hop Server liên tục",
    },
    {
        id = "kaitun_levi",
        name = "Kaitun Leviathan",
        short = "LEVI",
        tag = "BIỂN SÂU",
        heavy = true,
        accent = Color3.fromRGB(68, 198, 255),
        accent2 = Color3.fromRGB(142, 116, 255),
        desc = "Tự động săn Leviathan, bắn tim, kéo tim & Draco V4",
    },
}

-- ============================================================================
-- LƯU & ĐỌC CÀI ĐẶT NHẸ
-- ============================================================================
local Settings = {
    SafeBoot = true,
    ReskinUI = true,
    AntiAFK = true,
    UltraSmooth = true,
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
-- TƯƠNG THÍCH EXECUTOR & TỐI ƯU SIÊU MƯỢT (0% CPU OVERHEAD)
-- ============================================================================
local persistentConnections = {}
local guiParent = (gethui and gethui()) or CoreGui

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

local function applyPreBootOptimization(routeObj)
    -- 1. Nâng quyền luồng (tránh lỗi capability trên các Executor mới)
    pcall(function()
        local f = setthreadidentity or setidentity or set_thread_identity
            or (syn and syn.set_thread_identity) or setthreadcontext
        if f then f(8) end
    end)

    -- 2. Mở rộng Streaming để nhận mob/đảo xa mượt hơn
    pcall(function()
        workspace.StreamingEnabled = false
    end)
    pcall(function()
        workspace.StreamingMinRadius = 1e8
        workspace.StreamingTargetRadius = 1e8
    end)

    -- 3. Chọn phe Pirates nếu đang kẹt ở màn hình ChooseTeam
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

    -- 4. Nạp sẵn config an toàn cho 3 chế độ nặng (tắt White Screen chống tưởng đơ game)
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

local function enableAntiAFK()
    if env.__YuseiHub_AntiAFK then return end
    env.__YuseiHub_AntiAFK = true

    local conn = LocalPlayer.Idled:Connect(function()
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0))
        end)
    end)
    table.insert(persistentConnections, conn)
end

-- Tối ưu FPS siêu mượt nhưng giữ nguyên hiệu ứng skill chiến đấu
local function applyUltraSmoothFPS()
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("BloomEffect") or v:IsA("SunRaysEffect")
                or v:IsA("DepthOfFieldEffect") or v:IsA("Atmosphere") then
                if v:IsA("Atmosphere") then
                    v.Density = 0
                else
                    v.Enabled = false
                end
            end
        end
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            terrain.WaterTransparency = 0
        end
    end)
end

local function fetchScriptBody(url, onRetry)
    local reqFn = resolveHttpRequest()
    local lastErr = "Không nhận được phản hồi từ máy chủ"

    for attempt = 1, CONFIG.MaxRetries do
        if attempt > 1 and onRetry then
            onRetry(attempt, CONFIG.MaxRetries)
            task.wait(0.75 * attempt)
        end

        if reqFn then
            local ok, res = pcall(reqFn, {
                Url = url,
                Method = "GET",
                Headers = { ["User-Agent"] = "YuseiHub-v4/Yusei" },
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
-- ICON MÈO CUTE + HIỆU ỨNG NHÚN NẢY / LẮC / PHÁT SÁNG Y CHANG ICON QUẢ CHUỐI CŨ
-- (CHẠY HOÀN TOÀN BẰNG TWEENSERVICE C++ -> 0% LAG)
-- ============================================================================
local function mountCatVector(parentFrame, sizeScale, enablePlayfulAnim)
    local s = sizeScale or 1

    local oldCat = parentFrame:FindFirstChild("YuseiCatRig")
    if oldCat then oldCat:Destroy() end

    local rig = Instance.new("Frame")
    rig.Name = "YuseiCatRig"
    rig.AnchorPoint = Vector2.new(0.5, 0.5)
    rig.Position = UDim2.new(0.5, 0, 0.52, 0)
    rig.Size = UDim2.fromOffset(math.floor(34 * s), math.floor(32 * s))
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
        earL.Size = UDim2.fromOffset(math.floor(12 * s), math.floor(12 * s))
        earL.Position = UDim2.fromOffset(math.floor(2 * s), 0)
        earL.Rotation = 18
        earL.BackgroundColor3 = Color3.fromRGB(248, 245, 255)
        earL.BorderSizePixel = 0
        earL.Active = false
        earL.ZIndex = baseZ
        earL.Parent = rig
        Instance.new("UICorner", earL).CornerRadius = UDim.new(0, math.max(2, math.floor(3 * s)))

        local earLIn = Instance.new("Frame")
        earLIn.AnchorPoint = Vector2.new(0.5, 0.5)
        earLIn.Position = UDim2.new(0.5, 0, 0.56, 0)
        earLIn.Size = UDim2.fromOffset(math.floor(6 * s), math.floor(6 * s))
        earLIn.BackgroundColor3 = Color3.fromRGB(255, 134, 192)
        earLIn.BorderSizePixel = 0
        earLIn.Active = false
        earLIn.ZIndex = baseZ + 1
        earLIn.Parent = earL
        Instance.new("UICorner", earLIn).CornerRadius = UDim.new(0, math.max(1, math.floor(2 * s)))

        -- Tai phải
        local earR = Instance.new("Frame")
        earR.Size = UDim2.fromOffset(math.floor(12 * s), math.floor(12 * s))
        earR.Position = UDim2.new(1, -math.floor(14 * s), 0, 0)
        earR.Rotation = -18
        earR.BackgroundColor3 = Color3.fromRGB(248, 245, 255)
        earR.BorderSizePixel = 0
        earR.Active = false
        earR.ZIndex = baseZ
        earR.Parent = rig
        Instance.new("UICorner", earR).CornerRadius = UDim.new(0, math.max(2, math.floor(3 * s)))

        local earRIn = Instance.new("Frame")
        earRIn.AnchorPoint = Vector2.new(0.5, 0.5)
        earRIn.Position = UDim2.new(0.5, 0, 0.56, 0)
        earRIn.Size = UDim2.fromOffset(math.floor(6 * s), math.floor(6 * s))
        earRIn.BackgroundColor3 = Color3.fromRGB(255, 134, 192)
        earRIn.BorderSizePixel = 0
        earRIn.Active = false
        earRIn.ZIndex = baseZ + 1
        earRIn.Parent = earR
        Instance.new("UICorner", earRIn).CornerRadius = UDim.new(0, math.max(1, math.floor(2 * s)))

        -- Khuôn mặt mèo tròn mềm mại
        local head = Instance.new("Frame")
        head.AnchorPoint = Vector2.new(0.5, 1)
        head.Position = UDim2.new(0.5, 0, 1, 0)
        head.Size = UDim2.fromOffset(math.floor(31 * s), math.floor(24 * s))
        head.BackgroundColor3 = Color3.fromRGB(250, 248, 255)
        head.BorderSizePixel = 0
        head.Active = false
        head.ZIndex = baseZ + 2
        head.Parent = rig
        Instance.new("UICorner", head).CornerRadius = UDim.new(1, 0)

        -- Mắt trái & mắt phải long lanh + hiệu ứng chớp mắt dễ thương
        local eyeH = math.max(4, math.floor(6 * s))
        local eyeW = math.max(3, math.floor(5 * s))

        local eyeL = Instance.new("Frame")
        eyeL.AnchorPoint = Vector2.new(0.5, 0.5)
        eyeL.Size = UDim2.fromOffset(eyeW, eyeH)
        eyeL.Position = UDim2.fromOffset(math.floor(9.5 * s), math.floor(11 * s))
        eyeL.BackgroundColor3 = Color3.fromRGB(88, 56, 228)
        eyeL.BorderSizePixel = 0
        eyeL.Active = false
        eyeL.ZIndex = baseZ + 3
        eyeL.Parent = head
        Instance.new("UICorner", eyeL).CornerRadius = UDim.new(1, 0)

        local eyeR = Instance.new("Frame")
        eyeR.AnchorPoint = Vector2.new(0.5, 0.5)
        eyeR.Size = UDim2.fromOffset(eyeW, eyeH)
        eyeR.Position = UDim2.new(1, -math.floor(9.5 * s), 0, math.floor(11 * s))
        eyeR.BackgroundColor3 = Color3.fromRGB(88, 56, 228)
        eyeR.BorderSizePixel = 0
        eyeR.Active = false
        eyeR.ZIndex = baseZ + 3
        eyeR.Parent = head
        Instance.new("UICorner", eyeR).CornerRadius = UDim.new(1, 0)

        local shineL = Instance.new("Frame")
        shineL.Size = UDim2.fromOffset(math.max(1, math.floor(2 * s)), math.max(1, math.floor(2 * s)))
        shineL.Position = UDim2.fromOffset(1, 1)
        shineL.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        shineL.BorderSizePixel = 0
        shineL.Active = false
        shineL.ZIndex = baseZ + 4
        shineL.Parent = eyeL
        Instance.new("UICorner", shineL).CornerRadius = UDim.new(1, 0)

        local shineR = shineL:Clone()
        shineR.Parent = eyeR

        -- Má hồng
        local blushL = Instance.new("Frame")
        blushL.Size = UDim2.fromOffset(math.max(3, math.floor(5 * s)), math.max(2, math.floor(3 * s)))
        blushL.Position = UDim2.fromOffset(math.floor(3 * s), math.floor(14 * s))
        blushL.BackgroundColor3 = Color3.fromRGB(255, 128, 188)
        blushL.BackgroundTransparency = 0.3
        blushL.BorderSizePixel = 0
        blushL.Active = false
        blushL.ZIndex = baseZ + 3
        blushL.Parent = head
        Instance.new("UICorner", blushL).CornerRadius = UDim.new(1, 0)

        local blushR = blushL:Clone()
        blushR.Position = UDim2.new(1, -math.floor(8 * s), 0, math.floor(14 * s))
        blushR.Parent = head

        -- Mũi hồng
        local nose = Instance.new("Frame")
        nose.AnchorPoint = Vector2.new(0.5, 0)
        nose.Position = UDim2.new(0.5, 0, 0, math.floor(14 * s))
        nose.Size = UDim2.fromOffset(math.max(2, math.floor(4 * s)), math.max(2, math.floor(3 * s)))
        nose.BackgroundColor3 = Color3.fromRGB(255, 108, 168)
        nose.BorderSizePixel = 0
        nose.Active = false
        nose.ZIndex = baseZ + 3
        nose.Parent = head
        Instance.new("UICorner", nose).CornerRadius = UDim.new(1, 0)

        -- Chớp mắt tự nhiên (3.5s/lần - cực nhẹ)
        if enablePlayfulAnim then
            task.spawn(function()
                while rig and rig.Parent do
                    task.wait(3.4)
                    if not (rig and rig.Parent) then break end
                    TweenService:Create(eyeL, TweenInfo.new(0.08), { Size = UDim2.fromOffset(eyeW, 1) }):Play()
                    TweenService:Create(eyeR, TweenInfo.new(0.08), { Size = UDim2.fromOffset(eyeW, 1) }):Play()
                    task.wait(0.11)
                    if not (rig and rig.Parent) then break end
                    TweenService:Create(eyeL, TweenInfo.new(0.1), { Size = UDim2.fromOffset(eyeW, eyeH) }):Play()
                    TweenService:Create(eyeR, TweenInfo.new(0.1), { Size = UDim2.fromOffset(eyeW, eyeH) }):Play()
                end
            end)
        end
    end

    -- Hiệu ứng nhún nhẹ + lắc đầu tinh nghịch y chang icon quả chuối cũ (TweenService thuần)
    if enablePlayfulAnim then
        rig.Rotation = -6
        TweenService:Create(
            rig,
            TweenInfo.new(1.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
            { Position = UDim2.new(0.5, 0, 0.45, 0), Rotation = 6 }
        ):Play()
    end

    return rig
end

-- Gắn hiệu ứng bật nảy (squish + bounce + glow) giống hệt nút quả chuối cũ
local function attachBananaStyleBounce(clickableObj, glowStroke)
    if not clickableObj or clickableObj:GetAttribute("__YuseiBounceAttached") then return end
    clickableObj:SetAttribute("__YuseiBounceAttached", true)

    local uiScale = clickableObj:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", clickableObj)

    local c1 = clickableObj.MouseEnter:Connect(function()
        TweenService:Create(uiScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1.13,
        }):Play()
        if glowStroke then
            TweenService:Create(glowStroke, TweenInfo.new(0.2), { Thickness = 3.2, Transparency = 0 }):Play()
        end
    end)

    local c2 = clickableObj.MouseLeave:Connect(function()
        TweenService:Create(uiScale, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 1,
        }):Play()
        if glowStroke then
            TweenService:Create(glowStroke, TweenInfo.new(0.2), { Thickness = 2.4, Transparency = 0.12 }):Play()
        end
    end)

    local c3 = clickableObj.MouseButton1Down:Connect(function()
        TweenService:Create(uiScale, TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 0.86,
        }):Play()
    end)

    local c4 = clickableObj.MouseButton1Up:Connect(function()
        TweenService:Create(uiScale, TweenInfo.new(0.28, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Scale = 1.06,
        }):Play()
        task.delay(0.25, function()
            if clickableObj and clickableObj.Parent then
                TweenService:Create(uiScale, TweenInfo.new(0.18), { Scale = 1 }):Play()
            end
        end)
    end)

    if glowStroke then
        local grad = glowStroke:FindFirstChildOfClass("UIGradient")
        if grad then
            TweenService:Create(
                grad,
                TweenInfo.new(3.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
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
-- ENGINE ĐỔI TOÀN BỘ UI HUB + THAY ICON QUẢ CHUỐI THÀNH CON MÈO + BY YUSEI
-- ============================================================================
local IGNORED_GUI_NAMES = {
    YuseiHub_Loader_UI = true,
    YuseiHub_CatFloat = true,
    YuseiHub_Splash = true,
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

-- Nhận diện tông màu vàng quả chuối đặc trưng của Hub cũ để đổi sang tím neon YuseiHub
local function isBananaYellow(c)
    if typeof(c) ~= "Color3" then return false end
    return c.R >= 0.72 and c.G >= 0.58 and c.B <= 0.42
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

    -- Đổi chữ màu vàng cũ sang tím sáng YuseiHub
    if isBananaYellow(obj.TextColor3) then
        obj.TextColor3 = CONFIG.Theme.AccentLight
    end

    local txt = obj.Text
    if type(txt) ~= "string" or txt == "" or #txt > 160 then return end

    local trimmed = trimText(txt)
    local lower = trimmed:lower()
    local logCfg = CONFIG.UpdateLog
    local replaced = txt

    -- 1. Xóa sạch tên Hub cũ & tác giả cũ -> YuseiHub / by Yusei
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

    -- 2. Bảng Update Log ("What's new")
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

-- Nhận diện & thay thế icon quả chuối trong Hub thành ICON CON MÈO CÓ HIỆU ỨNG Y CHANG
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

    -- Ẩn hình quả chuối gốc nhưng giữ nguyên mọi sự kiện click của nút gốc
    obj.ImageTransparency = 1
    obj.BackgroundColor3 = Color3.fromRGB(20, 19, 38)
    obj.BackgroundTransparency = 0

    if not obj:FindFirstChildOfClass("UICorner") then
        Instance.new("UICorner", obj).CornerRadius = UDim.new(1, 0)
    end

    -- Viền neon tím-cyan xoay mượt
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
    mountCatVector(obj, scaleFit, true)

    local clickTarget = obj:IsA("GuiButton") and obj
        or (obj.Parent and obj.Parent:IsA("GuiButton") and obj.Parent)
        or nil
    if clickTarget then
        attachBananaStyleBounce(clickTarget, stroke)
    end
end

local function reskinHubGuiChunked(screenGui)
    if not screenGui or not screenGui.Parent or IGNORED_GUI_NAMES[screenGui.Name] then return end
    task.spawn(function()
        -- 2 lượt quét nhẹ có nhả CPU mỗi 30 phần tử (không gây lag/đứng game)
        for _, waitSec in ipairs({ 0.35, 1.6 }) do
            task.wait(waitSec)
            if not (screenGui and screenGui.Parent) then return end
            local ok, descList = pcall(function() return screenGui:GetDescendants() end)
            if ok and type(descList) == "table" then
                for i = 1, #descList do
                    local item = descList[i]
                    if item and item.Parent then
                        if item:IsA("TextLabel") or item:IsA("TextButton") then
                            reskinTextAndAuthor(item)
                        elseif item:IsA("ImageLabel") or item:IsA("ImageButton") then
                            tryReplaceBananaIconWithCat(item, screenGui)
                        elseif item:IsA("UIStroke") and isBananaYellow(item.Color) then
                            item.Color = CONFIG.Theme.Accent
                        elseif item:IsA("Frame") and isBananaYellow(item.BackgroundColor3) then
                            item.BackgroundColor3 = CONFIG.Theme.Accent
                        end
                    end
                    if i % 30 == 0 then
                        task.wait()
                    end
                end
            end
        end
    end)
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

    local delayTime = (isHeavy and Settings.SafeBoot) and 1.8 or 0.35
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
-- DYNAMIC ISLAND LOADING SIÊU ĐẸP (KHỞI ĐỘNG & TẢI SCRIPT)
-- ============================================================================
local function createDynamicIslandLoader()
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
    pill.Size = UDim2.fromOffset(120, 34)
    pill.BackgroundColor3 = Color3.fromRGB(11, 12, 22)
    pill.BackgroundTransparency = 0.04
    pill.BorderSizePixel = 0
    pill.ClipsDescendants = true
    pill.Parent = splashGui
    Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 22)

    local pStroke = Instance.new("UIStroke", pill)
    pStroke.Thickness = 1.6
    pStroke.Color = Color3.fromRGB(255, 255, 255)
    pStroke.Transparency = 0.15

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
    iconBox.BackgroundColor3 = Color3.fromRGB(22, 21, 42)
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
    title.Text = CONFIG.HubName .. " • " .. CONFIG.Author
    title.Parent = pill

    local pctLbl = Instance.new("TextLabel")
    pctLbl.AnchorPoint = Vector2.new(1, 0)
    pctLbl.Position = UDim2.new(1, -14, 0, 10)
    pctLbl.Size = UDim2.fromOffset(52, 18)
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
    barBg.BackgroundColor3 = Color3.fromRGB(30, 32, 54)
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

    TweenService:Create(pill, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(338, 62),
    }):Play()

    local api = {}
    function api.Set(msg, progress, color)
        if not (splashGui and splashGui.Parent) then return end
        sub.Text = msg
        local p = math.clamp(progress or 0, 0, 1)
        pctLbl.Text = tostring(math.floor(p * 100)) .. "%"
        if color then
            pctLbl.TextColor3 = color
            barFill.BackgroundColor3 = color
        end
        TweenService:Create(barFill, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(math.max(0.03, p), 0, 1, 0),
        }):Play()
    end

    function api.Close(delaySec)
        task.delay(delaySec or 0, function()
            if not (splashGui and splashGui.Parent) then return end
            TweenService:Create(pill, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = UDim2.fromOffset(110, 26),
                Position = UDim2.new(0.5, 0, 0, -40),
                BackgroundTransparency = 1,
            }):Play()
            task.delay(0.3, function()
                if splashGui and splashGui.Parent then splashGui:Destroy() end
            end)
        end)
    end

    return api
end

-- ============================================================================
-- KHỞI CHẠY CHẾ ĐỘ (SIÊU MƯỢT + CHỐNG CRASH + DYNAMIC ISLAND)
-- ============================================================================
local isLaunching = false

local function launchRoute(routeObj, uiStatusCb, beforeExecuteCb)
    if isLaunching then return false end
    isLaunching = true

    local island = createDynamicIslandLoader()

    local function report(msg, prog, col)
        island.Set(msg, prog, col)
        if uiStatusCb then uiStatusCb(msg, prog, col) end
    end

    report("Tối ưu môi trường " .. routeObj.name .. "...", 0.2, routeObj.accent)

    if Settings.SafeBoot then applyPreBootOptimization(routeObj) end
    if Settings.AntiAFK then enableAntiAFK() end
    if Settings.UltraSmooth then applyUltraSmoothFPS() end

    env.Key = CONFIG.Key
    env.__BANANA_SCRIPT_ROUTE = routeObj.id
    resolveHttpRequest()

    report("Đang tải " .. routeObj.name .. " (" .. routeObj.id .. ")...", 0.54, CONFIG.Theme.Cyan)

    local body, fetchErr = fetchScriptBody(CONFIG.LoaderUrl, function(attempt, maxTry)
        report(string.format("Mạng chậm, thử lại (%d/%d)...", attempt, maxTry), 0.44, CONFIG.Theme.Amber)
    end)

    if not body then
        isLaunching = false
        report("Lỗi tải: " .. tostring(fetchErr), 1, CONFIG.Theme.Red)
        island.Close(2.4)
        return false
    end

    report("Đang biên dịch siêu mượt...", 0.84, CONFIG.Theme.Green)
    task.wait(0.06)

    local compiled, compileErr = loadstring(body)
    body = nil

    if type(compiled) ~= "function" then
        isLaunching = false
        report("Lỗi biên dịch: " .. tostring(compileErr), 1, CONFIG.Theme.Red)
        island.Close(2.4)
        return false
    end

    report("Sẵn sàng • Đang mở " .. routeObj.name .. "!", 1, CONFIG.Theme.Green)

    if beforeExecuteCb then
        pcall(beforeExecuteCb)
    end

    island.Close(0.9)

    task.delay(routeObj.heavy and 0.32 or 0.14, function()
        if Settings.ReskinUI then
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

-- ============================================================================
-- MÀN HÌNH LOADING KHỞI ĐỘNG NHANH (0.55s) -> BUNG GIAO DIỆN CHÍNH SIÊU ĐẸP
-- ============================================================================
local bootSplash = createDynamicIslandLoader()
bootSplash.Set("Đang khởi chạy " .. CONFIG.HubName .. " " .. CONFIG.Author .. "...", 0.45, CONFIG.Theme.Accent)
task.wait(0.22)
bootSplash.Set("Giao diện siêu mượt đã sẵn sàng!", 1, CONFIG.Theme.Green)
bootSplash.Close(0.35)

for _, oldName in ipairs({ "YuseiHub_Loader_UI", "YuseiHub_CatFloat" }) do
    local found = guiParent:FindFirstChild(oldName)
    if found then found:Destroy() end
end

local uiConnections = {}
local isMenuOpen = true
local isAlive = true

local gui = Instance.new("ScreenGui")
gui.Name = "YuseiHub_Loader_UI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 1000
gui.Parent = guiParent

local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.Size = UDim2.fromOffset(564, 412)
main.BackgroundColor3 = CONFIG.Theme.Bg
main.BackgroundTransparency = 0.05
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 20)

local mainScale = Instance.new("UIScale", main)
mainScale.Scale = 0.85

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Thickness = 1.9
mainStroke.Color = Color3.fromRGB(255, 255, 255)
mainStroke.Transparency = 0.14

local mainBorderGrad = Instance.new("UIGradient", mainStroke)
mainBorderGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, CONFIG.Theme.Accent),
    ColorSequenceKeypoint.new(0.35, CONFIG.Theme.Cyan),
    ColorSequenceKeypoint.new(0.7, CONFIG.Theme.Pink),
    ColorSequenceKeypoint.new(1, CONFIG.Theme.Accent),
})
TweenService:Create(mainBorderGrad, TweenInfo.new(6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
    Rotation = 360,
}):Play()

local aurora = Instance.new("Frame")
aurora.Size = UDim2.new(1, 0, 0, 120)
aurora.BackgroundColor3 = CONFIG.Theme.Accent
aurora.BackgroundTransparency = 0.87
aurora.BorderSizePixel = 0
aurora.Parent = main

local auroraGrad = Instance.new("UIGradient", aurora)
auroraGrad.Rotation = 90
auroraGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.15),
    NumberSequenceKeypoint.new(1, 1),
})

local function getTargetScale()
    local cam = workspace.CurrentCamera
    if not cam then return 1 end
    local vp = cam.ViewportSize
    local sx = (vp.X - 32) / 564
    local sy = (vp.Y - 32) / 412
    return math.clamp(math.min(sx, sy, 1), 0.62, 1)
end

-- ============================================================================
-- HEADER + LOGO MÈO + THÔNG SỐ PING (CẬP NHẬT 2s/LẦN)
-- ============================================================================
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 68)
header.BackgroundColor3 = CONFIG.Theme.Surface
header.BackgroundTransparency = 0.22
header.BorderSizePixel = 0
header.ZIndex = 2
header.Parent = main

local headerLine = Instance.new("Frame")
headerLine.Position = UDim2.new(0, 18, 1, -1)
headerLine.Size = UDim2.new(1, -36, 0, 1)
headerLine.BackgroundColor3 = CONFIG.Theme.Accent
headerLine.BackgroundTransparency = 0.72
headerLine.BorderSizePixel = 0
headerLine.ZIndex = 2
headerLine.Parent = header

local headerLogo = Instance.new("Frame")
headerLogo.Position = UDim2.fromOffset(18, 12)
headerLogo.Size = UDim2.fromOffset(44, 44)
headerLogo.BackgroundColor3 = Color3.fromRGB(24, 22, 46)
headerLogo.BorderSizePixel = 0
headerLogo.ZIndex = 3
headerLogo.Parent = header
Instance.new("UICorner", headerLogo).CornerRadius = UDim.new(0, 14)

local hlStroke = Instance.new("UIStroke", headerLogo)
hlStroke.Thickness = 1.6
hlStroke.Color = CONFIG.Theme.Accent
mountCatVector(headerLogo, 0.86, true)

local titleLbl = Instance.new("TextLabel")
titleLbl.Position = UDim2.fromOffset(72, 11)
titleLbl.Size = UDim2.fromOffset(130, 24)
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
authorPill.Position = UDim2.fromOffset(186, 14)
authorPill.Size = UDim2.fromOffset(64, 19)
authorPill.BackgroundColor3 = CONFIG.Theme.Accent
authorPill.BackgroundTransparency = 0.8
authorPill.Font = Enum.Font.GothamBold
authorPill.TextSize = 10
authorPill.TextColor3 = CONFIG.Theme.AccentLight
authorPill.Text = CONFIG.Author
authorPill.ZIndex = 3
authorPill.Parent = header
Instance.new("UICorner", authorPill).CornerRadius = UDim.new(0, 6)

local subLbl = Instance.new("TextLabel")
subLbl.Position = UDim2.fromOffset(72, 38)
subLbl.Size = UDim2.fromOffset(250, 17)
subLbl.BackgroundTransparency = 1
subLbl.Font = Enum.Font.GothamMedium
subLbl.TextSize = 11.5
subLbl.TextColor3 = CONFIG.Theme.TextSub
subLbl.TextXAlignment = Enum.TextXAlignment.Left
subLbl.Text = "Blox Fruits " .. CONFIG.Version .. " • Siêu Mượt & Ổn Định"
subLbl.ZIndex = 3
subLbl.Parent = header

local infoPill = Instance.new("TextLabel")
infoPill.AnchorPoint = Vector2.new(1, 0.5)
infoPill.Position = UDim2.new(1, -96, 0.5, 0)
infoPill.Size = UDim2.fromOffset(116, 26)
infoPill.BackgroundColor3 = Color3.fromRGB(22, 24, 42)
infoPill.Font = Enum.Font.GothamMedium
infoPill.TextSize = 11
infoPill.TextColor3 = CONFIG.Theme.Cyan
infoPill.Text = getExecutorName():sub(1, 9) .. " • --ms"
infoPill.ZIndex = 3
infoPill.Parent = header
Instance.new("UICorner", infoPill).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", infoPill).Color = CONFIG.Theme.Stroke

local minBtn = Instance.new("TextButton")
minBtn.AnchorPoint = Vector2.new(1, 0.5)
minBtn.Position = UDim2.new(1, -56, 0.5, 0)
minBtn.Size = UDim2.fromOffset(30, 30)
minBtn.BackgroundColor3 = Color3.fromRGB(26, 28, 48)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.TextColor3 = Color3.fromRGB(192, 204, 236)
minBtn.Text = "—"
minBtn.AutoButtonColor = false
minBtn.ZIndex = 3
minBtn.Parent = header
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 9)

local closeBtn = Instance.new("TextButton")
closeBtn.AnchorPoint = Vector2.new(1, 0.5)
closeBtn.Position = UDim2.new(1, -18, 0.5, 0)
closeBtn.Size = UDim2.fromOffset(30, 30)
closeBtn.BackgroundColor3 = Color3.fromRGB(48, 22, 34)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 15
closeBtn.TextColor3 = CONFIG.Theme.Red
closeBtn.Text = "×"
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 3
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 9)

-- ============================================================================
-- ICON MÈO NỔI (HIỆU ỨNG Y CHANG ICON QUẢ CHUỐI CŨ • 0% LAG)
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
catBtn.Size = UDim2.fromOffset(56, 56)
catBtn.BackgroundColor3 = Color3.fromRGB(18, 17, 34)
catBtn.AutoButtonColor = false
catBtn.Text = ""
catBtn.BorderSizePixel = 0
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

mountCatVector(catBtn, 1.0, true)
attachBananaStyleBounce(catBtn, catRing)

local catDot = Instance.new("Frame")
catDot.AnchorPoint = Vector2.new(1, 1)
catDot.Position = UDim2.new(1, -2, 1, -2)
catDot.Size = UDim2.fromOffset(12, 12)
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
        mainScale.Scale = 0.85
        TweenService:Create(mainScale, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = getTargetScale(),
        }):Play()
    else
        TweenService:Create(mainScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Scale = 0.85,
        }):Play()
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
        TweenService:Create(mainScale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Scale = 0.82,
        }):Play()
        task.delay(0.16, function()
            if gui and gui.Parent then gui:Destroy() end
        end)
    end
    if catGui and catGui.Parent then catGui:Destroy() end
end

minBtn.MouseButton1Click:Connect(function() setMenuVisible(false) end)
closeBtn.MouseButton1Click:Connect(destroyLoaderUI)

-- Kéo thả Icon Mèo mượt
do
    local dragging, moved, dragStart, startPos = false, false, nil, nil
    catBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, moved, dragStart, startPos = true, false, input.Position, catBtn.Position
        end
    end)
    table.insert(uiConnections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            if delta.Magnitude > 6 then
                moved = true
                catBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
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

-- Kéo thả cửa sổ chính qua Header
do
    local dragging, dragStart, startPos = false, nil, nil
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, dragStart, startPos = true, input.Position, main.Position
        end
    end)
    table.insert(uiConnections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end))
    table.insert(uiConnections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))
end

-- Cập nhật Ping chậm (2 giây/lần, chỉ chạy khi menu đang mở -> 0% lag)
task.spawn(function()
    local execShort = getExecutorName():sub(1, 9)
    while isAlive and gui and gui.Parent do
        if isMenuOpen then
            pcall(function()
                local pingVal = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
                infoPill.Text = execShort .. " • " .. tostring(pingVal) .. "ms"
            end)
        end
        task.wait(2)
    end
end)

-- ============================================================================
-- FOOTER TRẠNG THÁI + CHỮ KÝ BY YUSEI
-- ============================================================================
local footer = Instance.new("Frame")
footer.Position = UDim2.fromOffset(18, 344)
footer.Size = UDim2.new(1, -36, 0, 50)
footer.BackgroundColor3 = CONFIG.Theme.Surface
footer.BorderSizePixel = 0
footer.ZIndex = 2
footer.Parent = main
Instance.new("UICorner", footer).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", footer).Color = CONFIG.Theme.Stroke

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
statusLbl.Size = UDim2.new(1, -104, 0, 18)
statusLbl.BackgroundTransparency = 1
statusLbl.Font = Enum.Font.GothamMedium
statusLbl.TextSize = 12
statusLbl.TextColor3 = Color3.fromRGB(205, 214, 240)
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextTruncate = Enum.TextTruncate.AtEnd
statusLbl.Text = "Sẵn sàng • Chọn 1 trong 4 chế độ để khởi chạy siêu mượt"
statusLbl.ZIndex = 3
statusLbl.Parent = footer

local creditLbl = Instance.new("TextLabel")
creditLbl.AnchorPoint = Vector2.new(1, 0)
creditLbl.Position = UDim2.new(1, -12, 0, 7)
creditLbl.Size = UDim2.fromOffset(70, 18)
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
barBg.BackgroundColor3 = Color3.fromRGB(30, 32, 54)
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
    statusLbl.Text = msg
    if color then
        statusDot.BackgroundColor3 = color
        barFill.BackgroundColor3 = color
        statusLbl.TextColor3 = color
    end
    if progress then
        TweenService:Create(barFill, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(math.clamp(progress, 0, 1), 0, 1, 0),
        }):Play()
    end
end

-- ============================================================================
-- LƯỚI 2x2 CHO ĐÚNG 4 MỤC CHÍNH
-- ============================================================================
local gridHolder = Instance.new("Frame")
gridHolder.Position = UDim2.fromOffset(18, 82)
gridHolder.Size = UDim2.new(1, -36, 0, 204)
gridHolder.BackgroundTransparency = 1
gridHolder.ZIndex = 2
gridHolder.Parent = main

local grid = Instance.new("UIGridLayout", gridHolder)
grid.CellSize = UDim2.new(0.5, -6, 0, 96)
grid.CellPadding = UDim2.fromOffset(12, 12)
grid.SortOrder = Enum.SortOrder.LayoutOrder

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
    task.delay(0.05 * i, function()
        if card and card.Parent then
            TweenService:Create(cardScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1,
            }):Play()
        end
    end)

    local cardStroke = Instance.new("UIStroke", card)
    cardStroke.Color = CONFIG.Theme.Stroke
    cardStroke.Thickness = 1.2

    local accentBar = Instance.new("Frame")
    accentBar.Position = UDim2.fromOffset(0, 16)
    accentBar.Size = UDim2.fromOffset(4, 64)
    accentBar.BackgroundColor3 = route.accent
    accentBar.BorderSizePixel = 0
    accentBar.ZIndex = 4
    accentBar.Parent = card
    Instance.new("UICorner", accentBar).CornerRadius = UDim.new(1, 0)

    local shortPill = Instance.new("TextLabel")
    shortPill.Position = UDim2.fromOffset(14, 13)
    shortPill.Size = UDim2.fromOffset(48, 22)
    shortPill.BackgroundColor3 = route.accent
    shortPill.BackgroundTransparency = 0.82
    shortPill.Font = Enum.Font.GothamBlack
    shortPill.TextSize = 10.5
    shortPill.TextColor3 = route.accent
    shortPill.Text = route.short
    shortPill.ZIndex = 4
    shortPill.Parent = card
    Instance.new("UICorner", shortPill).CornerRadius = UDim.new(0, 7)

    local tagPill = Instance.new("TextLabel")
    tagPill.AnchorPoint = Vector2.new(1, 0)
    tagPill.Position = UDim2.new(1, -12, 0, 14)
    tagPill.Size = UDim2.fromOffset(72, 19)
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
    nameLbl.Position = UDim2.fromOffset(14, 41)
    nameLbl.Size = UDim2.new(1, -24, 0, 20)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 15.5
    nameLbl.TextColor3 = CONFIG.Theme.TextMain
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.Text = route.name
    nameLbl.ZIndex = 4
    nameLbl.Parent = card

    local descLbl = Instance.new("TextLabel")
    descLbl.Position = UDim2.fromOffset(14, 62)
    descLbl.Size = UDim2.new(1, -24, 0, 26)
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

    card.MouseEnter:Connect(function()
        if isLaunching then return end
        TweenService:Create(card, TweenInfo.new(0.15), { BackgroundColor3 = CONFIG.Theme.CardHover }):Play()
        TweenService:Create(cardStroke, TweenInfo.new(0.15), { Color = route.accent, Thickness = 1.6 }):Play()
        TweenService:Create(accentBar, TweenInfo.new(0.18), { Size = UDim2.fromOffset(5, 76), Position = UDim2.fromOffset(0, 10) }):Play()
    end)

    card.MouseLeave:Connect(function()
        TweenService:Create(card, TweenInfo.new(0.15), { BackgroundColor3 = CONFIG.Theme.Card }):Play()
        TweenService:Create(cardStroke, TweenInfo.new(0.15), { Color = CONFIG.Theme.Stroke, Thickness = 1.2 }):Play()
        TweenService:Create(accentBar, TweenInfo.new(0.18), { Size = UDim2.fromOffset(4, 64), Position = UDim2.fromOffset(0, 16) }):Play()
    end)

    card.MouseButton1Click:Connect(function()
        if isLaunching then return end
        TweenService:Create(cardScale, TweenInfo.new(0.08), { Scale = 0.96 }):Play()
        task.delay(0.09, function()
            if card and card.Parent then
                TweenService:Create(cardScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
            end
        end)
        task.spawn(function()
            launchRoute(route, updateStatus, function()
                setMenuVisible(false)
                catDot.BackgroundColor3 = route.accent
            end)
        end)
    end)
end

-- ============================================================================
-- HÀNG 4 NÚT TIỆN ÍCH (CHỐNG CRASH, ĐỔI UI & MÈO, ANTI-AFK, SIÊU MƯỢT)
-- ============================================================================
local optRow = Instance.new("Frame")
optRow.Position = UDim2.fromOffset(18, 298)
optRow.Size = UDim2.new(1, -36, 0, 34)
optRow.BackgroundTransparency = 1
optRow.ZIndex = 2
optRow.Parent = main

local optLayout = Instance.new("UIListLayout", optRow)
optLayout.FillDirection = Enum.FillDirection.Horizontal
optLayout.Padding = UDim.new(0, 8)
optLayout.SortOrder = Enum.SortOrder.LayoutOrder

local TOGGLE_ITEMS = {
    { key = "SafeBoot",    label = "Chống Crash",   onColor = CONFIG.Theme.Green },
    { key = "ReskinUI",    label = "UI + Icon Mèo", onColor = CONFIG.Theme.AccentLight },
    { key = "AntiAFK",     label = "Anti-AFK",      onColor = CONFIG.Theme.Cyan },
    { key = "UltraSmooth", label = "Siêu Mượt FPS", onColor = CONFIG.Theme.Amber },
}

for idx, item in ipairs(TOGGLE_ITEMS) do
    local pill = Instance.new("TextButton")
    pill.LayoutOrder = idx
    pill.Size = UDim2.new(0.25, -6, 1, 0)
    pill.AutoButtonColor = false
    pill.Font = Enum.Font.GothamBold
    pill.TextSize = 11
    pill.ZIndex = 3
    pill.Parent = optRow
    Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 10)

    local pStroke = Instance.new("UIStroke", pill)
    pStroke.Thickness = 1

    local function refresh()
        local on = Settings[item.key]
        pill.Text = (on and "● " or "○ ") .. item.label
        TweenService:Create(pill, TweenInfo.new(0.15), {
            BackgroundColor3 = on and Color3.fromRGB(28, 30, 52) or CONFIG.Theme.Surface,
            TextColor3 = on and item.onColor or Color3.fromRGB(130, 138, 166),
        }):Play()
        TweenService:Create(pStroke, TweenInfo.new(0.15), {
            Color = on and item.onColor or Color3.fromRGB(44, 48, 76),
        }):Play()
    end

    refresh()
    pill.MouseButton1Click:Connect(function()
        Settings[item.key] = not Settings[item.key]
        saveSettings()
        refresh()
    end)
end

env.__YuseiHub_Cleanup = function()
    destroyLoaderUI()
    for _, c in ipairs(persistentConnections) do
        pcall(function() c:Disconnect() end)
    end
    persistentConnections = {}
    env.__YuseiHub_AntiAFK = nil
end

TweenService:Create(mainScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Scale = getTargetScale(),
}):Play()
