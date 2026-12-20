-- ============================================================================
-- YuseiHub Loader | Blox Fruits All-in-One (Smooth & Multi-Executor Ready)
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
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
    task.wait()
    LocalPlayer = Players.LocalPlayer
end

local env = (getgenv and getgenv()) or _G

-- Dọn dẹp instance cũ nếu chạy lại script
if type(env.__YuseiHub_Cleanup) == "function" then
    pcall(env.__YuseiHub_Cleanup)
end

-- ============================================================================
-- CẤU HÌNH TRUNG TÂM
-- ============================================================================
local CONFIG = {
    HubName = "YuseiHub",
    SubTitle = "Blox Fruits Suite • Bypass v6 • Mượt & Ổn Định",
    Key = "bananahubcrackedbyx2rune",
    LoaderUrl = "https://api.luaw.dev/files/v2/loaders/2fjgshkp97ydh9x546qfax2ytxywuvqx.lua",
    MaxRetries = 3,
    ConfigFolder = "YuseiHub",
    ConfigFile = "YuseiHub/loader_settings.json",
}

local ROUTES = {
    {
        id = "mainbf",
        name = "Main Hub",
        tag = "PHỔ BIẾN",
        tagColor = Color3.fromRGB(130, 85, 255),
        desc = "Farm Level, Boss, Raid, Sea Event, Quest & PvP toàn diện",
    },
    {
        id = "kaitunbf",
        name = "Kaitun Max",
        tag = "AUTO CÀY",
        tagColor = Color3.fromRGB(45, 185, 130),
        desc = "Tự động cày Level, Melee, Godhuman, CDK, Soul Guitar",
    },
    {
        id = "farmfruit",
        name = "Auto Farm Fruit",
        tag = "SĂN TRÁI",
        tagColor = Color3.fromRGB(235, 150, 45),
        desc = "Tự động tìm, nhặt Trái Ác Quỷ và nhảy server liên tục",
    },
    {
        id = "kaitun_levi",
        name = "Kaitun Leviathan",
        tag = "BIỂN SÂU",
        tagColor = Color3.fromRGB(50, 165, 240),
        desc = "Tự động săn Leviathan, kéo tim và hoàn thành sự kiện biển",
    },
}

-- ============================================================================
-- LƯU & ĐỌC CÀI ĐẶT NHẸ
-- ============================================================================
local Settings = {
    Rebrand = true,
    AntiAFK = true,
    FPSBoost = false,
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
-- TƯƠNG THÍCH HTTP ĐA EXECUTOR
-- ============================================================================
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
    end
    return fn
end

local function fetchScriptBody(url, onRetry)
    local reqFn = resolveHttpRequest()
    local lastErr = "Không nhận được dữ liệu từ máy chủ"

    for attempt = 1, CONFIG.MaxRetries do
        if attempt > 1 and onRetry then
            onRetry(attempt, CONFIG.MaxRetries)
            task.wait(0.8 * attempt)
        end

        if reqFn then
            local ok, res = pcall(reqFn, {
                Url = url,
                Method = "GET",
                Headers = {
                    ["User-Agent"] = "YuseiHub-Loader/2.0",
                },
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
-- TIỆN ÍCH: ANTI-AFK, TỐI ƯU FPS, REBRAND YUSEIHUB
-- ============================================================================
local persistentConnections = {}

local function enableAntiAFK()
    if env.__YuseiHub_AntiAFK then return end
    env.__YuseiHub_AntiAFK = true

    if getconnections then
        pcall(function()
            for _, conn in ipairs(getconnections(LocalPlayer.Idled)) do
                if conn.Disable then
                    conn:Disable()
                end
            end
        end)
    end

    local conn = LocalPlayer.Idled:Connect(function()
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0))
        end)
    end)
    table.insert(persistentConnections, conn)
end

local function applyFPSBoost()
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.Brightness = 1
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("PostEffect") or v:IsA("BloomEffect") or v:IsA("BlurEffect")
                or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") then
                v.Enabled = false
            end
        end
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            terrain.WaterTransparency = 0
        end
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    end)
end

local function patchTextIfMatched(obj)
    if not (obj:IsA("TextLabel") or obj:IsA("TextButton")) then return end
    local txt = obj.Text
    if type(txt) ~= "string" or txt == "" then return end

    local lower = txt:lower()
    if lower:find("banana", 1, true) then
        local replaced = txt
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s*[Cc][Aa][Tt]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s*[Hh][Uu][Bb]", CONFIG.HubName)
            :gsub("[Bb][Aa][Nn][Aa][Nn][Aa]%s*[Cc][Aa][Tt]", CONFIG.HubName)
        if replaced ~= txt then
            obj.Text = replaced
        end
    end
end

local function enableRebrandWatcher()
    local targets = {}
    if gethui then
        pcall(function() table.insert(targets, gethui()) end)
    end
    table.insert(targets, CoreGui)

    for _, root in ipairs(targets) do
        local conn = root.DescendantAdded:Connect(function(desc)
            if desc:IsA("TextLabel") or desc:IsA("TextButton") then
                task.defer(function()
                    if desc and desc.Parent then
                        patchTextIfMatched(desc)
                    end
                end)
            end
        end)
        table.insert(persistentConnections, conn)
    end
end

-- ============================================================================
-- KHỞI CHẠY ROUTE CHÍNH
-- ============================================================================
local isLaunching = false

local function launchRoute(routeObj, updateStatus)
    if isLaunching then return end
    isLaunching = true

    if updateStatus then
        updateStatus("Đang áp dụng cấu hình tối ưu...", 0.2, Color3.fromRGB(165, 130, 255))
    end

    if Settings.AntiAFK then enableAntiAFK() end
    if Settings.FPSBoost then applyFPSBoost() end
    if Settings.Rebrand then enableRebrandWatcher() end

    env.Key = CONFIG.Key
    env.__BANANA_SCRIPT_ROUTE = routeObj.id
    resolveHttpRequest()

    if updateStatus then
        updateStatus("Đang tải " .. routeObj.name .. " (" .. routeObj.id .. ")...", 0.55, Color3.fromRGB(115, 185, 255))
    end

    local body, fetchErr = fetchScriptBody(CONFIG.LoaderUrl, function(attempt, maxTry)
        if updateStatus then
            updateStatus(
                string.format("Mạng chậm, đang thử lại (%d/%d)...", attempt, maxTry),
                0.45,
                Color3.fromRGB(245, 185, 75)
            )
        end
    end)

    if not body then
        isLaunching = false
        if updateStatus then
            updateStatus("Lỗi kết nối: " .. tostring(fetchErr), 1, Color3.fromRGB(255, 95, 115))
        end
        return false
    end

    if updateStatus then
        updateStatus("Đang biên dịch & khởi chạy " .. CONFIG.HubName .. "...", 0.85, Color3.fromRGB(95, 230, 155))
    end

    local compiled, compileErr = loadstring(body)
    if type(compiled) ~= "function" then
        isLaunching = false
        if updateStatus then
            updateStatus("Lỗi biên dịch script: " .. tostring(compileErr), 1, Color3.fromRGB(255, 95, 115))
        end
        return false
    end

    if updateStatus then
        updateStatus("Khởi chạy thành công! Đang mở " .. routeObj.name .. "...", 1, Color3.fromRGB(80, 235, 145))
    end

    task.spawn(function()
        local ok, runErr = pcall(compiled)
        if not ok then
            warn("[" .. CONFIG.HubName .. "] Lỗi khi chạy route '" .. routeObj.id .. "': " .. tostring(runErr))
        end
    end)

    return true
end

-- ============================================================================
-- CHẾ ĐỘ CHẠY THẲNG (AUTO-EXEC KHÔNG CẦN MENU)
-- ============================================================================
if env.YuseiHub_Mode then
    local targetId = tostring(env.YuseiHub_Mode):lower()
    for _, route in ipairs(ROUTES) do
        if route.id:lower() == targetId then
            launchRoute(route, nil)
            return
        end
    end
end

-- ============================================================================
-- GIAO DIỆN YUSEIHUB LOADER
-- ============================================================================
local guiParent = (gethui and gethui()) or CoreGui
local oldGui = guiParent:FindFirstChild("YuseiHub_Loader_UI")
if oldGui then oldGui:Destroy() end

local uiConnections = {}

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
main.Size = UDim2.fromOffset(480, 456)
main.BackgroundColor3 = Color3.fromRGB(15, 14, 24)
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 16)

local mainScale = Instance.new("UIScale", main)
mainScale.Scale = 0.9

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Thickness = 1.8
mainStroke.Color = Color3.fromRGB(145, 95, 255)

local strokeGrad = Instance.new("UIGradient", mainStroke)
strokeGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(165, 95, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(70, 185, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 95, 255)),
})

local function getTargetScale()
    local cam = workspace.CurrentCamera
    if not cam then return 1 end
    local vp = cam.ViewportSize
    local sx = (vp.X - 32) / 480
    local sy = (vp.Y - 32) / 456
    return math.clamp(math.min(sx, sy, 1), 0.65, 1)
end

-- Header (Kéo thả cửa sổ)
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 68)
header.BackgroundColor3 = Color3.fromRGB(22, 20, 35)
header.BorderSizePixel = 0
header.Parent = main

local headerLine = Instance.new("Frame")
headerLine.Size = UDim2.new(1, 0, 0, 1)
headerLine.Position = UDim2.new(0, 0, 1, -1)
headerLine.BackgroundColor3 = Color3.fromRGB(58, 48, 92)
headerLine.BorderSizePixel = 0
headerLine.Parent = header

local titleLbl = Instance.new("TextLabel")
titleLbl.Position = UDim2.fromOffset(20, 11)
titleLbl.Size = UDim2.new(1, -76, 0, 26)
titleLbl.BackgroundTransparency = 1
titleLbl.Font = Enum.Font.GothamBlack
titleLbl.TextSize = 22
titleLbl.TextColor3 = Color3.fromRGB(245, 245, 255)
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Text = CONFIG.HubName
titleLbl.Parent = header

local subLbl = Instance.new("TextLabel")
subLbl.Position = UDim2.fromOffset(20, 39)
subLbl.Size = UDim2.new(1, -76, 0, 18)
subLbl.BackgroundTransparency = 1
subLbl.Font = Enum.Font.GothamMedium
subLbl.TextSize = 12
subLbl.TextColor3 = Color3.fromRGB(165, 170, 200)
subLbl.TextXAlignment = Enum.TextXAlignment.Left
subLbl.Text = CONFIG.SubTitle
subLbl.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(32, 32)
closeBtn.Position = UDim2.new(1, -48, 0.5, -16)
closeBtn.BackgroundColor3 = Color3.fromRGB(42, 24, 38)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.TextColor3 = Color3.fromRGB(255, 110, 130)
closeBtn.Text = "X"
closeBtn.AutoButtonColor = false
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 9)

local function destroyUI()
    for _, c in ipairs(uiConnections) do
        pcall(function() c:Disconnect() end)
    end
    uiConnections = {}
    if gui and gui.Parent then
        TweenService:Create(mainScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.85 }):Play()
        task.delay(0.18, function()
            if gui and gui.Parent then gui:Destroy() end
        end)
    end
end

closeBtn.MouseButton1Click:Connect(destroyUI)

do
    local dragging, dragStart, startPos = false, nil, nil
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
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

-- Thanh trạng thái & Progress bar
local footer = Instance.new("Frame")
footer.Position = UDim2.fromOffset(18, 394)
footer.Size = UDim2.new(1, -36, 0, 46)
footer.BackgroundColor3 = Color3.fromRGB(22, 20, 35)
footer.BorderSizePixel = 0
footer.Parent = main
Instance.new("UICorner", footer).CornerRadius = UDim.new(0, 10)

local statusLbl = Instance.new("TextLabel")
statusLbl.Position = UDim2.fromOffset(12, 6)
statusLbl.Size = UDim2.new(1, -24, 0, 18)
statusLbl.BackgroundTransparency = 1
statusLbl.Font = Enum.Font.GothamMedium
statusLbl.TextSize = 12
statusLbl.TextColor3 = Color3.fromRGB(185, 190, 215)
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.Text = "Sẵn sàng • Chọn chế độ bên trên để khởi chạy"
statusLbl.Parent = footer

local barBg = Instance.new("Frame")
barBg.Position = UDim2.fromOffset(12, 30)
barBg.Size = UDim2.new(1, -24, 0, 6)
barBg.BackgroundColor3 = Color3.fromRGB(38, 34, 58)
barBg.BorderSizePixel = 0
barBg.Parent = footer
Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(145, 95, 255)
barFill.BorderSizePixel = 0
barFill.Parent = barBg
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

local function updateStatus(msg, progress, color)
    statusLbl.Text = msg
    if color then
        statusLbl.TextColor3 = color
        barFill.BackgroundColor3 = color
    end
    if progress then
        TweenService:Create(barFill, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(math.clamp(progress, 0, 1), 0, 1, 0),
        }):Play()
    end
end

-- Danh sách 4 Route Cards
local cardsHolder = Instance.new("Frame")
cardsHolder.Position = UDim2.fromOffset(18, 78)
cardsHolder.Size = UDim2.new(1, -36, 0, 264)
cardsHolder.BackgroundTransparency = 1
cardsHolder.Parent = main

local cardsLayout = Instance.new("UIListLayout", cardsHolder)
cardsLayout.Padding = UDim.new(0, 8)
cardsLayout.SortOrder = Enum.SortOrder.LayoutOrder

for i, route in ipairs(ROUTES) do
    local card = Instance.new("TextButton")
    card.LayoutOrder = i
    card.Size = UDim2.new(1, 0, 0, 60)
    card.BackgroundColor3 = Color3.fromRGB(26, 23, 42)
    card.AutoButtonColor = false
    card.Text = ""
    card.Parent = cardsHolder
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)

    local cStroke = Instance.new("UIStroke", card)
    cStroke.Color = Color3.fromRGB(64, 52, 108)
    cStroke.Thickness = 1.2

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Position = UDim2.fromOffset(14, 9)
    nameLbl.Size = UDim2.new(1, -110, 0, 22)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 16
    nameLbl.TextColor3 = Color3.fromRGB(245, 245, 255)
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.Text = route.name
    nameLbl.Parent = card

    local descLbl = Instance.new("TextLabel")
    descLbl.Position = UDim2.fromOffset(14, 33)
    descLbl.Size = UDim2.new(1, -28, 0, 18)
    descLbl.BackgroundTransparency = 1
    descLbl.Font = Enum.Font.Gotham
    descLbl.TextSize = 12
    descLbl.TextColor3 = Color3.fromRGB(168, 174, 204)
    descLbl.TextXAlignment = Enum.TextXAlignment.Left
    descLbl.TextTruncate = Enum.TextTruncate.AtEnd
    descLbl.Text = route.desc
    descLbl.Parent = card

    local badge = Instance.new("TextLabel")
    badge.AnchorPoint = Vector2.new(1, 0)
    badge.Position = UDim2.new(1, -12, 0, 10)
    badge.Size = UDim2.fromOffset(82, 20)
    badge.BackgroundColor3 = route.tagColor
    badge.BackgroundTransparency = 0.8
    badge.Font = Enum.Font.GothamBold
    badge.TextSize = 10
    badge.TextColor3 = route.tagColor
    badge.Text = route.tag
    badge.Parent = card
    Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 6)

    card.MouseEnter:Connect(function()
        if isLaunching then return end
        TweenService:Create(card, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(39, 32, 65) }):Play()
        TweenService:Create(cStroke, TweenInfo.new(0.15), { Color = route.tagColor }):Play()
    end)

    card.MouseLeave:Connect(function()
        TweenService:Create(card, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(26, 23, 42) }):Play()
        TweenService:Create(cStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(64, 52, 108) }):Play()
    end)

    card.MouseButton1Click:Connect(function()
        if isLaunching then return end
        task.spawn(function()
            local ok = launchRoute(route, updateStatus)
            if ok then
                task.wait(0.75)
                destroyUI()
            end
        end)
    end)
end

-- Hàng 3 nút bật/tắt tiện ích
local optRow = Instance.new("Frame")
optRow.Position = UDim2.fromOffset(18, 351)
optRow.Size = UDim2.new(1, -36, 0, 34)
optRow.BackgroundTransparency = 1
optRow.Parent = main

local optLayout = Instance.new("UIListLayout", optRow)
optLayout.FillDirection = Enum.FillDirection.Horizontal
optLayout.Padding = UDim.new(0, 8)
optLayout.SortOrder = Enum.SortOrder.LayoutOrder

local TOGGLE_ITEMS = {
    { key = "Rebrand",  label = "Tên YuseiHub" },
    { key = "AntiAFK",  label = "Anti-AFK" },
    { key = "FPSBoost", label = "Tối ưu FPS" },
}

for idx, item in ipairs(TOGGLE_ITEMS) do
    local pill = Instance.new("TextButton")
    pill.LayoutOrder = idx
    pill.Size = UDim2.new(1 / 3, -5.34, 1, 0)
    pill.AutoButtonColor = false
    pill.Font = Enum.Font.GothamBold
    pill.TextSize = 12
    pill.Parent = optRow
    Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 9)

    local pStroke = Instance.new("UIStroke", pill)
    pStroke.Thickness = 1

    local function refresh()
        local on = Settings[item.key]
        pill.Text = (on and "● " or "○ ") .. item.label
        TweenService:Create(pill, TweenInfo.new(0.15), {
            BackgroundColor3 = on and Color3.fromRGB(45, 32, 78) or Color3.fromRGB(24, 22, 36),
            TextColor3 = on and Color3.fromRGB(215, 185, 255) or Color3.fromRGB(145, 150, 175),
        }):Play()
        TweenService:Create(pStroke, TweenInfo.new(0.15), {
            Color = on and Color3.fromRGB(145, 95, 255) or Color3.fromRGB(52, 46, 76),
        }):Play()
    end

    refresh()
    pill.MouseButton1Click:Connect(function()
        Settings[item.key] = not Settings[item.key]
        saveSettings()
        refresh()
    end)
end

-- Đăng ký hàm dọn dẹp khi chạy lại lần sau
env.__YuseiHub_Cleanup = function()
    destroyUI()
    for _, c in ipairs(persistentConnections) do
        pcall(function() c:Disconnect() end)
    end
    persistentConnections = {}
    env.__YuseiHub_AntiAFK = nil
end

-- Hiệu ứng mở cửa sổ mượt
TweenService:Create(mainScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Scale = getTargetScale(),
}):Play()
