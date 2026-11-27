-- ==========================================
-- VANISH-STYLE HUB (Noclip + ESP + Loader)
-- Сделано для Xeno
-- ==========================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

-- Удаляем старые версии, если скрипт запускают повторно
local oldGui = LocalPlayer.PlayerGui:FindFirstChild("VanishHub")
if oldGui then oldGui:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "VanishHub"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- ==========================================
-- 1. ЭКРАН ЗАГРУЗКИ (LOADER)
-- ==========================================
local loader = Instance.new("Frame")
loader.Size = UDim2.new(1, 0, 1, 0)
loader.BackgroundColor3 = Color3.fromRGB(15, 15, 19)
loader.BorderSizePixel = 0
loader.Parent = screenGui

local loaderTitle = Instance.new("TextLabel")
loaderTitle.Size = UDim2.new(1, 0, 0, 50)
loaderTitle.Position = UDim2.new(0, 0, 0.4, 0)
loaderTitle.BackgroundTransparency = 1
loaderTitle.Text = "Vanish UI"
loaderTitle.TextColor3 = Color3.fromRGB(74, 108, 247)
loaderTitle.Font = Enum.Font.GothamBold
loaderTitle.TextSize = 36
loaderTitle.Parent = loader

local loaderStatus = Instance.new("TextLabel")
loaderStatus.Size = UDim2.new(1, 0, 0, 20)
loaderStatus.Position = UDim2.new(0, 0, 0.45, 10)
loaderStatus.BackgroundTransparency = 1
loaderStatus.Text = "Загрузка модулей..."
loaderStatus.TextColor3 = Color3.fromRGB(150, 150, 160)
loaderStatus.Font = Enum.Font.GothamMedium
loaderStatus.TextSize = 14
loaderStatus.Parent = loader

-- Анимация загрузки
task.spawn(function()
    task.wait(1)
    loaderStatus.Text = "Подключение к серверу..."
    task.wait(1)
    loaderStatus.Text = "Успешно!"
    task.wait(0.5)
    
    -- Плавно скрываем экран загрузки
    TweenService:Create(loader, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(loaderTitle, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    TweenService:Create(loaderStatus, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    task.wait(0.5)
    loader:Destroy()
end)

-- ==========================================
-- 2. ГЛАВНОЕ ОКНО МЕНЮ
-- ==========================================
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 600, 0, 380)
main.Position = UDim2.new(0.5, -300, 0.5, -190)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 19)
main.BorderSizePixel = 0
main.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(40, 40, 50)
mainStroke.Thickness = 1
mainStroke.Parent = main

-- ==========================================
-- ВЕРХНЯЯ ПАНЕЛЬ (ВКЛАДКИ)
-- ==========================================
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 45)
topBar.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
topBar.BorderSizePixel = 0
topBar.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 12)
topCorner.Parent = topBar

local topFix = Instance.new("Frame")
topFix.Size = UDim2.new(1, 0, 0.5, 0)
topFix.Position = UDim2.new(0, 0, 0.5, 0)
topFix.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
topFix.BorderSizePixel = 0
topFix.Parent = topBar

local tabsFrame = Instance.new("Frame")
tabsFrame.Size = UDim2.new(1, -20, 1, 0)
tabsFrame.Position = UDim2.new(0, 10, 0, 0)
tabsFrame.BackgroundTransparency = 1
tabsFrame.Parent = topBar

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Padding = UDim.new(0, 8)
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
tabLayout.Parent = tabsFrame

local function createTab(text, order)
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(0, 80, 0, 28)
    tab.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
    tab.Text = text
    tab.TextColor3 = Color3.fromRGB(180, 180, 190)
    tab.Font = Enum.Font.GothamMedium
    tab.TextSize = 12
    tab.BorderSizePixel = 0
    tab.LayoutOrder = order
    tab.Parent = tabsFrame
    
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = tab
    return tab
end

local tabs = {
    createTab("Players", 1),
    createTab("Roles", 2),
    createTab("NPC", 3),
    createTab("Friends", 4),
    createTab("Vehicles", 5)
}

tabs[1].BackgroundColor3 = Color3.fromRGB(74, 108, 247)
tabs[1].TextColor3 = Color3.fromRGB(255, 255, 255)

-- ==========================================
-- ЛЕВАЯ ПАНЕЛЬ (НАСТРОЙКИ)
-- ==========================================
local leftPanel = Instance.new("Frame")
leftPanel.Size = UDim2.new(0.45, -10, 1, -55)
leftPanel.Position = UDim2.new(0, 10, 0, 50)
leftPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
leftPanel.BorderSizePixel = 0
leftPanel.Parent = main

local lpCorner = Instance.new("UICorner")
lpCorner.CornerRadius = UDim.new(0, 8)
lpCorner.Parent = leftPanel

local leftScroll = Instance.new("ScrollingFrame")
leftScroll.Size = UDim2.new(1, -10, 1, -10)
leftScroll.Position = UDim2.new(0, 5, 0, 5)
leftScroll.BackgroundTransparency = 1
leftScroll.BorderSizePixel = 0
leftScroll.ScrollBarThickness = 3
leftScroll.ScrollBarImageColor3 = Color3.fromRGB(74, 108, 247)
leftScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
leftScroll.Parent = leftPanel

local leftLayout = Instance.new("UIListLayout")
leftLayout.Padding = UDim.new(0, 6)
leftLayout.SortOrder = Enum.SortOrder.LayoutOrder
leftLayout.Parent = leftScroll

leftLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    leftScroll.CanvasSize = UDim2.new(0, 0, 0, leftLayout.AbsoluteContentSize.Y + 10)
end)

-- Функция создания переключателя с логикой
local function createToggle(text, order, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -10, 0, 32)
    row.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    row.Parent = leftScroll
    
    local rc = Instance.new("UICorner")
    rc.CornerRadius = UDim.new(0, 6)
    rc.Parent = row
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 230)
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row
    
    local toggleBg = Instance.new("Frame")
    toggleBg.Size = UDim2.new(0, 36, 0, 18)
    toggleBg.Position = UDim2.new(1, -46, 0.5, -9)
    toggleBg.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    toggleBg.BorderSizePixel = 0
    toggleBg.Parent = row
    
    local tbgCorner = Instance.new("UICorner")
    tbgCorner.CornerRadius = UDim.new(0, 9)
    tbgCorner.Parent = toggleBg
    
    local toggleKnob = Instance.new("Frame")
    toggleKnob.Size = UDim2.new(0, 14, 0, 14)
    toggleKnob.Position = UDim2.new(0, 2, 0.5, -7)
    toggleKnob.BackgroundColor3 = Color3.fromRGB(200, 200, 210)
    toggleKnob.BorderSizePixel = 0
    toggleKnob.Parent = toggleBg
    
    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(0, 7)
    knobCorner.Parent = toggleKnob
    
    local clickArea = Instance.new("TextButton")
    clickArea.Size = UDim2.new(1, 0, 1, 0)
    clickArea.BackgroundTransparency = 1
    clickArea.Text = ""
    clickArea.Parent = toggleBg
    
    local state = false
    clickArea.MouseButton1Click:Connect(function()
        state = not state
        if state then
            toggleBg.BackgroundColor3 = Color3.fromRGB(74, 108, 247)
            TweenService:Create(toggleKnob, TweenInfo.new(0.15), {
                Position = UDim2.new(1, -16, 0.5, -7)
            }):Play()
        else
            toggleBg.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
            TweenService:Create(toggleKnob, TweenInfo.new(0.15), {
                Position = UDim2.new(0, 2, 0.5, -7)
            }):Play()
        end
        
        if callback then callback(state) end
    end)
end

-- ==========================================
-- ЛОГИКА ФУНКЦИЙ (NOCLIP И ESP)
-- ==========================================

-- 1. Noclip
local noclipActive = false
local function toggleNoclip(state)
    noclipActive = state
    local char = LocalPlayer.Character
    if char then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = not state end
        end
    end
end

-- 2. ESP (Подсветка)
local espActive = false
local espCache = {}

local function applyESP(plr)
    if not espActive or plr == LocalPlayer then return end
    if plr.Character and not plr.Character:FindFirstChild("VanishESP") then
        local hl = Instance.new("Highlight")
        hl.Name = "VanishESP"
        hl.Adornee = plr.Character
        hl.FillColor = Color3.fromRGB(74, 108, 247)
        hl.FillTransparency = 0.5
        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
        hl.Parent = plr.Character
        espCache[plr] = hl
    end
end

local function removeESP(plr)
    if espCache[plr] then
        espCache[plr]:Destroy()
        espCache[plr] = nil
    end
end

local function toggleESP(state)
    espActive = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do applyESP(p) end
        Players.PlayerAdded:Connect(applyESP)
        Players.PlayerRemoving:Connect(removeESP)
    else
        for _, p in ipairs(Players:GetPlayers()) do removeESP(p) end
    end
end

-- Следим за респавном для Noclip
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if noclipActive then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

-- ==========================================
-- ДОБАВЛЯЕМ КНОПКИ В МЕНЮ
-- ==========================================
createToggle("Enable ESP", 1, toggleESP)
createToggle("Noclip Mode", 2, toggleNoclip)
createToggle("Show Distance", 3, function(state) print("Distance: ", state) end)
createToggle("Show Nickname", 4, function(state) print("Nickname: ", state) end)
createToggle("Show Weapon", 5, function(state) print("Weapon: ", state) end)

-- ==========================================
-- ПРАВАЯ ПАНЕЛЬ (ПРЕВЬЮ)
-- ==========================================
local rightPanel = Instance.new("Frame")
rightPanel.Size = UDim2.new(0.55, -20, 1, -55)
rightPanel.Position = UDim2.new(0.45, 10, 0, 50)
rightPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
rightPanel.BorderSizePixel = 0
rightPanel.Parent = main

local rpCorner = Instance.new("UICorner")
rpCorner.CornerRadius = UDim.new(0, 8)
rpCorner.Parent = rightPanel

local previewTitle = Instance.new("TextLabel")
previewTitle.Size = UDim2.new(1, -20, 0, 20)
previewTitle.Position = UDim2.new(0, 10, 0, 10)
previewTitle.BackgroundTransparency = 1
previewTitle.Text = "Preview Profile"
previewTitle.TextColor3 = Color3.fromRGB(180, 180, 190)
previewTitle.Font = Enum.Font.GothamBold
previewTitle.TextSize = 12
previewTitle.TextXAlignment = Enum.TextXAlignment.Left
previewTitle.Parent = rightPanel

local silhouette = Instance.new("TextLabel")
silhouette.Size = UDim2.new(0.8, 0, 0.7, 0)
silhouette.Position = UDim2.new(0.1, 0, 0.15, 0)
silhouette.BackgroundTransparency = 1
silhouette.Text = "[ Здесь будет силуэт игрока ]\n(как на скрине)"
silhouette.TextColor3 = Color3.fromRGB(80, 80, 100)
silhouette.Font = Enum.Font.Gotham
silhouette.TextSize = 14
silhouette.Parent = rightPanel

-- ==========================================
-- ПЕРЕТАСКИВАНИЕ ОКНА
-- ==========================================
local dragging = false
local dragStart, startPos

topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Закрытие по кнопке (опционально)
-- Чтобы скрыть меню, можно нажать на правый Shift, например.
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        main.Visible = not main.Visible
    end
end)
