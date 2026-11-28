-- ==========================================
-- Vanish-style Menu (Рабочая версия + Aimbot)
-- ==========================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

-- Удаляем старое
local old = LocalPlayer.PlayerGui:FindFirstChild("VanishMenu")
if old then old:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "VanishMenu"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 999 -- Поверх всего
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
-- Для полной уверенности можно попробовать поместить в CoreGui (если экзекутор разрешает)
pcall(function() screenGui.Parent = game:GetService("CoreGui") end)

-- ========== ГЛАВНОЕ ОКНО ==========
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

-- ========== ВЕРХНЯЯ ПАНЕЛЬ (ВКЛАДКИ) ==========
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

local tabNames = {"Players", "Aimbot", "Roles", "NPC", "Vehicles"}
local tabButtons = {}
local currentPage = "Players"

local function createTab(text, order)
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(0, 75, 0, 28)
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

for i, name in ipairs(tabNames) do
    tabButtons[name] = createTab(name, i)
end

-- ========== ЛЕВАЯ ПАНЕЛЬ (НАСТРОЙКИ) ==========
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

-- ========== ПРАВАЯ ПАНЕЛЬ (PREVIEW) ==========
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

-- Силуэт
local function drawSilhouette()
    local silhouette = Instance.new("Frame")
    silhouette.Size = UDim2.new(0, 80, 0, 160)
    silhouette.Position = UDim2.new(0.5, -40, 0.5, -70)
    silhouette.BackgroundTransparency = 1
    silhouette.Parent = rightPanel

    local head = Instance.new("Frame")
    head.Size = UDim2.new(0, 20, 0, 20)
    head.Position = UDim2.new(0.5, -10, 0, 0)
    head.BackgroundColor3 = Color3.fromRGB(100, 100, 110)
    head.BorderSizePixel = 0
    head.Parent = silhouette
    local hc = Instance.new("UICorner")
    hc.CornerRadius = UDim.new(1, 0)
    hc.Parent = head

    local torso = Instance.new("Frame")
    torso.Size = UDim2.new(0, 30, 0, 60)
    torso.Position = UDim2.new(0.5, -15, 0, 25)
    torso.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    torso.BorderSizePixel = 0
    torso.Parent = silhouette

    local lArm = Instance.new("Frame")
    lArm.Size = UDim2.new(0, 10, 0, 60)
    lArm.Position = UDim2.new(0.5, -30, 0, 25)
    lArm.BackgroundColor3 = Color3.fromRGB(70, 70, 80)
    lArm.BorderSizePixel = 0
    lArm.Parent = silhouette

    local rArm = Instance.new("Frame")
    rArm.Size = UDim2.new(0, 10, 0, 60)
    rArm.Position = UDim2.new(0.5, 20, 0, 25)
    rArm.BackgroundColor3 = Color3.fromRGB(70, 70, 80)
    rArm.BorderSizePixel = 0
    rArm.Parent = silhouette

    local lLeg = Instance.new("Frame")
    lLeg.Size = UDim2.new(0, 12, 0, 70)
    lLeg.Position = UDim2.new(0.5, -16, 0, 85)
    lLeg.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    lLeg.BorderSizePixel = 0
    lLeg.Parent = silhouette

    local rLeg = Instance.new("Frame")
    rLeg.Size = UDim2.new(0, 12, 0, 70)
    rLeg.Position = UDim2.new(0.5, 4, 0, 85)
    rLeg.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    rLeg.BorderSizePixel = 0
    rLeg.Parent = silhouette
end
drawSilhouette()

-- ========== КОНТЕЙНЕРЫ ДЛЯ ПЕРЕКЛЮЧАТЕЛЕЙ (ПО ВКЛАДКАМ) ==========
local playersContainer = leftScroll
local aimbotContainer = Instance.new("ScrollingFrame")
aimbotContainer.Size = UDim2.new(1, -10, 1, -10)
aimbotContainer.Position = UDim2.new(0, 5, 0, 5)
aimbotContainer.BackgroundTransparency = 1
aimbotContainer.BorderSizePixel = 0
aimbotContainer.ScrollBarThickness = 3
aimbotContainer.ScrollBarImageColor3 = Color3.fromRGB(74, 108, 247)
aimbotContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
aimbotContainer.Visible = false
aimbotContainer.Parent = leftPanel

local aimLayout = Instance.new("UIListLayout")
aimLayout.Padding = UDim.new(0, 6)
aimLayout.SortOrder = Enum.SortOrder.LayoutOrder
aimLayout.Parent = aimbotContainer

aimLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    aimbotContainer.CanvasSize = UDim2.new(0, 0, 0, aimLayout.AbsoluteContentSize.Y + 10)
end)

-- ========== ЛОГИКА ESP ==========
local espData = { Box = false, Nickname = false, Distance = false, Weapon = false, Skeleton = false }
local espObjects = {}
local boxHighlights = {}

local function setupESPForPlayer(player)
    if player == LocalPlayer then return end
    local char = player.Character
    if not char or not char:FindFirstChild("Head") or not char:FindFirstChild("HumanoidRootPart") then return end
    
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then
        local head = char:FindFirstChild("Head")
        if head and head:FindFirstChild("ESPTag") then head.ESPTag:Destroy() end
        if boxHighlights[player] then boxHighlights[player]:Destroy() boxHighlights[player] = nil end
        return
    end

    local head = char:FindFirstChild("Head")
    if not head:FindFirstChild("ESPTag") then
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "ESPTag"
        billboard.Size = UDim2.new(0, 200, 0, 50)
        billboard.StudsOffset = Vector3.new(0, 2, 0)
        billboard.AlwaysOnTop = true
        billboard.Enabled = false
        billboard.Parent = head

        local textFrame = Instance.new("Frame")
        textFrame.Size = UDim2.new(1, 0, 1, 0)
        textFrame.BackgroundTransparency = 1
        textFrame.Parent = billboard

        local layout = Instance.new("UIListLayout")
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Parent = textFrame

        local nameLbl = Instance.new("TextLabel")
        nameLbl.Size = UDim2.new(1, 0, 0, 14)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Text = player.Name
        nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameLbl.TextStrokeTransparency = 0
        nameLbl.Font = Enum.Font.GothamBold
        nameLbl.TextSize = 12
        nameLbl.LayoutOrder = 1
        nameLbl.Parent = textFrame

        local distLbl = Instance.new("TextLabel")
        distLbl.Size = UDim2.new(1, 0, 0, 14)
        distLbl.BackgroundTransparency = 1
        distLbl.Text = ""
        distLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
        distLbl.TextStrokeTransparency = 0
        distLbl.Font = Enum.Font.GothamMedium
        distLbl.TextSize = 11
        distLbl.LayoutOrder = 2
        distLbl.Parent = textFrame

        local weapLbl = Instance.new("TextLabel")
        weapLbl.Size = UDim2.new(1, 0, 0, 14)
        weapLbl.BackgroundTransparency = 1
        weapLbl.Text = ""
        weapLbl.TextColor3 = Color3.fromRGB(255, 100, 100)
        weapLbl.TextStrokeTransparency = 0
        weapLbl.Font = Enum.Font.GothamMedium
        weapLbl.TextSize = 11
        weapLbl.LayoutOrder = 3
        weapLbl.Parent = textFrame

        espObjects[player] = { billboard = billboard, name = nameLbl, dist = distLbl, weapon = weapLbl }
    end

    if espData.Box then
        if not boxHighlights[player] then
            local highlight = Instance.new("Highlight")
            highlight.Name = "BoxESP"
            highlight.Adornee = char
            highlight.FillColor = Color3.fromRGB(255, 255, 255)
            highlight.FillTransparency = 0.8
            highlight.OutlineColor = Color3.fromRGB(74, 108, 247)
            highlight.OutlineTransparency = 0
            highlight.Parent = char
            boxHighlights[player] = highlight
        end
    else
        if boxHighlights[player] then
            boxHighlights[player]:Destroy()
            boxHighlights[player] = nil
        end
    end
end

task.spawn(function()
    while task.wait(3) do
        for _, player in ipairs(Players:GetPlayers()) do
            setupESPForPlayer(player)
        end
        for p, data in pairs(espObjects) do
            if not p.Parent or not p.Character then
                if data.billboard then data.billboard:Destroy() end
                espObjects[p] = nil
            end
        end
        for p, hl in pairs(boxHighlights) do
            if not p.Parent or not p.Character then
                hl:Destroy()
                boxHighlights[p] = nil
            end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    for player, data in pairs(espObjects) do
        if player.Character and player.Character:FindFirstChild("Head") and player.Character:FindFirstChild("HumanoidRootPart") then
            local char = player.Character
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if not humanoid or humanoid.Health <= 0 then
                if data.billboard then data.billboard.Enabled = false end
            else
                if espData.Distance then
                    local dist = math.floor((LocalPlayer.Character.HumanoidRootPart.Position - char.HumanoidRootPart.Position).Magnitude)
                    data.dist.Text = dist .. "m"
                else data.dist.Text = "" end

                local tool = char:FindFirstChildOfClass("Tool")
                if espData.Weapon then data.weapon.Text = tool and tool.Name or "[None]" else data.weapon.Text = "" end
                
                data.billboard.Enabled = espData.Nickname or espData.Distance or espData.Weapon
                data.name.Visible = espData.Nickname
            end
        end
    end
end)

-- ========== ЛОГИКА AIMBOT ==========
local aimData = {
    Enabled = false,
    WallCheck = false,
    TargetPart = "Head", -- "Head", "Torso", "Nearest"
    FOV = 150
}

-- Функция проверки видимости (WallCheck)
local function isVisible(character)
    if not aimData.WallCheck then return true end
    if not character or not character:FindFirstChild("Head") then return false end
    local origin = Camera.CFrame.Position
    local targetPos = character.Head.Position
    local rayParams = RaycastParams.new()
    rayParams.FilterDescendantsInstances = {LocalPlayer.Character, character}
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    local result = workspace:Raycast(origin, targetPos - origin, rayParams)
    return result == nil
end

-- Поиск цели
local function getTarget()
    local closestPart = nil
    local shortestDist = aimData.FOV
    
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local char = p.Character
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and char:FindFirstChild("Head") then
                local targetPart = char.Head
                
                -- Определяем, куда целиться
                if aimData.TargetPart == "Torso" then
                    targetPart = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char.Head
                elseif aimData.TargetPart == "Nearest" then
                    -- Выбираем ближайшую часть к курсору
                    local parts = {char.Head, char:FindFirstChild("UpperTorso"), char:FindFirstChild("LowerTorso")}
                    local bestPart = char.Head
                    local bestDist = math.huge
                    for _, part in ipairs(parts) do
                        if part then
                            local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                            if onScreen then
                                local distToMouse = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(UserInputService:GetMouseLocation().X, UserInputService:GetMouseLocation().Y)).Magnitude
                                if distToMouse < bestDist then
                                    bestDist = distToMouse
                                    bestPart = part
                                end
                            end
                        end
                    end
                    targetPart = bestPart
                end
                
                if targetPart then
                    local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
                    if onScreen then
                        local distToMouse = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(UserInputService:GetMouseLocation().X, UserInputService:GetMouseLocation().Y)).Magnitude
                        if distToMouse < shortestDist then
                            shortestDist = distToMouse
                            closestPart = targetPart
                        end
                    end
                end
            end
        end
    end
    return closestPart
end

-- Цикл аимбота
RunService.RenderStepped:Connect(function()
    if aimData.Enabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = getTarget()
        if target then
            if isVisible(target.Parent) then
                local targetCFrame = CFrame.new(Camera.CFrame.Position, target.Position)
                Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, 0.25) -- 0.25 - плавность (чем больше, тем быстрее)
            end
        end
    end
end)

-- ========== СОЗДАНИЕ ЭЛЕМЕНТОВ УПРАВЛЕНИЯ ==========

-- Функция создания тумблера (универсальная)
local function createToggle(parent, text, order, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -10, 0, 32)
    row.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    row.Parent = parent
    
    local rc = Instance.new("UICorner") rc.CornerRadius = UDim.new(0, 6) rc.Parent = row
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
    local tbgCorner = Instance.new("UICorner") tbgCorner.CornerRadius = UDim.new(0, 9) tbgCorner.Parent = toggleBg
    
    local toggleKnob = Instance.new("Frame")
    toggleKnob.Size = UDim2.new(0, 14, 0, 14)
    toggleKnob.Position = UDim2.new(0, 2, 0.5, -7)
    toggleKnob.BackgroundColor3 = Color3.fromRGB(200, 200, 210)
    toggleKnob.BorderSizePixel = 0
    toggleKnob.Parent = toggleBg
    local knobCorner = Instance.new("UICorner") knobCorner.CornerRadius = UDim.new(0, 7) knobCorner.Parent = toggleKnob
    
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
            TweenService:Create(toggleKnob, TweenInfo.new(0.15), {Position = UDim2.new(1, -16, 0.5, -7)}):Play()
        else
            toggleBg.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
            TweenService:Create(toggleKnob, TweenInfo.new(0.15), {Position = UDim2.new(0, 2, 0.5, -7)}):Play()
        end
        if callback then callback(state) end
    end)
end

-- Функция создания текстовой кнопки (для выбора цели)
local function createButton(parent, text, order, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(220, 220, 230)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.BorderSizePixel = 0
    btn.LayoutOrder = order
    btn.Parent = parent
    local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 6) c.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)
    return btn
end

-- Заполняем вкладку "Players"
createToggle(playersContainer, "Box", 1, function(state) espData.Box = state end)
createToggle(playersContainer, "Nickname", 2, function(state) espData.Nickname = state end)
createToggle(playersContainer, "Distance", 3, function(state) espData.Distance = state end)
createToggle(playersContainer, "Weapon", 4, function(state) espData.Weapon = state end)
createToggle(playersContainer, "Skeleton", 5, function(state) espData.Skeleton = state end)

-- Заполняем вкладку "Aimbot"
createToggle(aimbotContainer, "Enable Aimbot", 1, function(state) aimData.Enabled = state end)
createToggle(aimbotContainer, "Wall Check", 2, function(state) aimData.WallCheck = state end)

-- Выбор цели
local targetBtnHead = createButton(aimbotContainer, "Target: Head", 3, function() end)
local targetBtnTorso = createButton(aimbotContainer, "Target: Torso", 4, function() end)
local targetBtnNearest = createButton(aimbotContainer, "Target: Nearest", 5, function() end)

local function updateTargetButtons(selected)
    targetBtnHead.BackgroundColor3 = selected == "Head" and Color3.fromRGB(74, 108, 247) or Color3.fromRGB(26, 26, 34)
    targetBtnTorso.BackgroundColor3 = selected == "Torso" and Color3.fromRGB(74, 108, 247) or Color3.fromRGB(26, 26, 34)
    targetBtnNearest.BackgroundColor3 = selected == "Nearest" and Color3.fromRGB(74, 108, 247) or Color3.fromRGB(26, 26, 34)
end

targetBtnHead.MouseButton1Click:Connect(function() aimData.TargetPart = "Head" updateTargetButtons("Head") end)
targetBtnTorso.MouseButton1Click:Connect(function() aimData.TargetPart = "Torso" updateTargetButtons("Torso") end)
targetBtnNearest.MouseButton1Click:Connect(function() aimData.TargetPart = "Nearest" updateTargetButtons("Nearest") end)
updateTargetButtons("Head") -- по умолчанию

-- Переключение вкладок
local function switchTab(tabName)
    currentPage = tabName
    for name, btn in pairs(tabButtons) do
        if name == tabName then
            btn.BackgroundColor3 = Color3.fromRGB(74, 108, 247)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            btn.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
            btn.TextColor3 = Color3.fromRGB(180, 180, 190)
        end
    end
    
    if tabName == "Players" then
        playersContainer.Visible = true
        aimbotContainer.Visible = false
    elseif tabName == "Aimbot" then
        playersContainer.Visible = false
        aimbotContainer.Visible = true
    else
        playersContainer.Visible = false
        aimbotContainer.Visible = false
    end
end

for name, btn in pairs(tabButtons) do
    btn.MouseButton1Click:Connect(function() switchTab(name) end)
end
switchTab("Players") -- стартовая вкладка

-- ========== РАЗБЛОКИРОВКА МЫШКИ ==========
-- Мы будем проверять, находится ли курсор над меню, и если да — разблокировать.
-- Простой способ: добавить кнопку "Toggle Mouse", либо автоматически при клике.

local mouseUnlocked = false
local function setMouseState(unlock)
    mouseUnlocked = unlock
    if unlock then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true
    else
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        UserInputService.MouseIconEnabled = false
    end
end

-- При клике на любое место меню (кроме кнопок) разблокируем мышь
main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        setMouseState(true)
    end
end)

-- Если кликнуть вне меню (в игре) — блокируем обратно
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        -- Проверяем, находится ли курсор над меню
        local mousePos = UserInputService:GetMouseLocation()
        local mainAbsPos = main.AbsolutePosition
        local mainAbsSize = main.AbsoluteSize
        if mousePos.X < mainAbsPos.X or mousePos.X > mainAbsPos.X + mainAbsSize.X or
           mousePos.Y < mainAbsPos.Y or mousePos.Y > mainAbsPos.Y + mainAbsSize.Y then
            setMouseState(false)
        end
    end
end)

-- При открытии меню (например, по клавише) можно тоже разблокировать.
-- Если меню всегда открыто, мышь будет разблокирована, когда курсор над ним.

-- ========== ПЕРЕТАСКИВАНИЕ ==========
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

print("Меню загружено! Aimbot, WallCheck, выбор цели и разблокировка мыши готовы.")
