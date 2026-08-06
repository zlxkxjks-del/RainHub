local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")

local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")
local targetGui = game:GetService("CoreGui")

pcall(function()
    if targetGui:FindFirstChild("RainHub_PRO") then
        targetGui.RainHub_PRO:Destroy()
    end
    if playerGui:FindFirstChild("RainHub_PRO") then
        playerGui.RainHub_PRO:Destroy()
    end
end)

-- ГЛАВНЫЙ ЧИТАБЕЛЬНЫЙ ШРИФТ ДЛЯ МОБИЛЫ
local MainFont = Enum.Font.SourceSansBold

-- ПЕРЕМЕННЫЕ ДЛЯ ЧИЛЛ МУЗЫКИ
_G.ChillSound = nil
_G.ChillVolume = 1

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RainHub_PRO"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

local success, err = pcall(function()
    ScreenGui.Parent = targetGui
end)
if not success then
    ScreenGui.Parent = playerGui
end

local themeColor1 = Color3.fromRGB(0, 150, 255)
local themeColor2 = Color3.fromRGB(0, 80, 200)
local isRainbow = false
local currentLang = "EN" -- По умолчанию английский

-- НАСТРОЙКИ АИМБОТА
_G.ZeusMM2Aimbot = false
_G.AimbotThroughWalls = false 
_G.AimbotFOV = 120
_G.ShowFOVCircle = true

----------------------------------------------------------------
-- СЛОВАРЬ ПЕРЕВОДОВ И КАТЕГОРИЙ
----------------------------------------------------------------
local Loc = {
    Title = {RU = "RAIN HUB PRO", EN = "RAIN HUB PRO"},
    TabMM2 = {RU = "MM2", EN = "MM2"},
    TabAdmin = {RU = "Админ Панель", EN = "Admin Panel"},
    TabUni = {RU = "Универсальные", EN = "Universal"},
    TabFun = {RU = "Развлечения", EN = "Fun & Visuals"},
    TabBrook = {RU = "Брукхейвен", EN = "Brookhaven"},
    TabBed = {RU = "БедВарс", EN = "BedWars"},
    TabArs = {RU = "Арсенал", EN = "Arsenal"},
    TabChill = {RU = "Музыка (Чилл)", EN = "Chill Music"},
    TabAuthors = {RU = "Авторы", EN = "Authors"},
    TabThemes = {RU = "Темы и Язык", EN = "Themes & Lang"},
    
    -- Категории
    Cat_Visuals = {RU = "Визуавы и ESP", EN = "Visuals & ESP"},
    Cat_Combat = {RU = "Бой и Аимбот", EN = "Combat & Aimbot"},
    Cat_Movement = {RU = "Движение и Физика", EN = "Movement & Physics"},
    Cat_Teleport = {RU = "Телепорты", EN = "Teleports"},
    Cat_Misc = {RU = "Разное и Утилиты", EN = "Misc & Utilities"},
    Cat_Music = {RU = "Управление музыкой", EN = "Music Controls"},
    Cat_Theme = {RU = "Темы оформления", EN = "Themes"},

    MM2_1 = {RU = "Цвета ролей (ESP)", EN = "Roles ESP (Colors)"},
    MM2_2 = {RU = "Включить прицел", EN = "Toggle Crosshair"},
    MM2_3_Off = {RU = "Аимбот: ВЫКЛ", EN = "Aimbot: OFF"},
    MM2_3_On = {RU = "Аимбот: ВКЛ", EN = "Aimbot: ON"},
    MM2_Wall_Off = {RU = "Режим стен: Только видимые", EN = "Wall Mode: Visible Only"},
    MM2_Wall_On = {RU = "Режим стен: Сквозь стены", EN = "Wall Mode: Through Walls"},
    MM2_4 = {RU = "ТП к упавшему пистолету", EN = "TP to Gun Drop"},
    MM2_5 = {RU = "Авто-сбор монет", EN = "Auto Collect Coins"},
    MM2_6 = {RU = "Полная яркость", EN = "Fullbright MM2"},
    MM2_7 = {RU = "Скорость x1.5", EN = "WalkSpeed x1.5"},
    MM2_8 = {RU = "Сброс скорости", EN = "Reset WalkSpeed"},
    MM2_9 = {RU = "Круг FOV (Вкл/Выкл)", EN = "Toggle FOV Circle"},
    MM2_FOV_Slider = {RU = "Размер круга FOV", EN = "FOV Circle Size"},

    Admin_1 = {RU = "Включить полёт (Fly)", EN = "Toggle Fly"},
    Admin_2 = {RU = "Невидимость", EN = "Invisibility"},
    Admin_3 = {RU = "Выдать Btools (Удаление)", EN = "Give Btools"},
    Admin_4 = {RU = "Бессмертие (Godmode)", EN = "Godmode HP"},
    Admin_5 = {RU = "Кручение (Spinbot)", EN = "Spinbot"},
    Admin_6 = {RU = "Супер Прыжок", EN = "Super Jump"},
    Admin_7 = {RU = "Буст Скорости", EN = "Speed Boost"},
    Admin_8 = {RU = "Рестарт персонажа", EN = "Reset Character"},

    Uni_1 = {RU = "ESP Игроков", EN = "ESP Players"},
    Uni_2 = {RU = "Скорость x2", EN = "WalkSpeed x2"},
    Uni_3 = {RU = "Сброс скорости", EN = "Reset WalkSpeed"},
    Uni_4 = {RU = "Бесконечный прыжок", EN = "Infinite Jump"},
    Uni_5 = {RU = "Хождение сквозь стены (Noclip)", EN = "Noclip Toggle"},
    Uni_6 = {RU = "Полная яркость", EN = "Fullbright"},
    Uni_7 = {RU = "Максимальный зум", EN = "Max Zoom Distance"},
    Uni_8 = {RU = "Инструмент ТП кликом", EN = "Click TP Tool"},

    Fun_1 = {RU = "Радужный скин (Rainbow)", EN = "Rainbow Skin"},
    Fun_2 = {RU = "Авто-распрыг (Bhop)", EN = "Bunny Hop"},
    Fun_3 = {RU = "Увеличение хитбоксов", EN = "Hitbox Expander"},
    Fun_4 = {RU = "Ускоритель FPS (Графика)", EN = "FPS Booster (Potato)"},
    Fun_5 = {RU = "Сброс настроек функций", EN = "Reset Fun Settings"},

    Brook_1 = {RU = "ТП: Секретный бункер", EN = "TP: Secret Bunker"},
    Brook_2 = {RU = "ТП: Крыша банка", EN = "TP: Bank Roof"},
    Brook_3 = {RU = "ТП: Больница", EN = "TP: Hospital Room"},
    Brook_4 = {RU = "ТП: Детская площадка", EN = "TP: Playground"},
    Brook_5 = {RU = "ТП: Бассейн", EN = "TP: Pool Area"},
    Brook_6 = {RU = "Сыграть популярный трек", EN = "Play Popular Track"},
    Brook_7 = {RU = "Сыграть басс-буст", EN = "Play Bass Boost"},
    Brook_8 = {RU = "Остановить всю музыку", EN = "Stop All Music"},
    Brook_9 = {RU = "Супер скорость + Прыжок", EN = "Super Speed + Jump"},

    Bed_1 = {RU = "Авто-спринт", EN = "Auto Sprint"},
    Bed_2 = {RU = "Высокий прыжок", EN = "High Jump Boost"},
    Bed_3 = {RU = "ESP Кроватей и Игроков", EN = "ESP Beds & Players"},
    Bed_4 = {RU = "Быстрое ломание блоков", EN = "Fast Break Blocks"},
    Bed_5 = {RU = "Бесконечный прыжок", EN = "Infinite Jump BW"},
    Bed_6 = {RU = "Широкий обзор (FOV 100)", EN = "Wide FOV 100"},
    Bed_7 = {RU = "Полная яркость", EN = "Fullbright BW"},
    Bed_8 = {RU = "Стандартные настройки", EN = "Standard Settings"},

    Ars_1 = {RU = "Широкий прицел (FOV 120)", EN = "FOV Circle 120"},
    Ars_2 = {RU = "Стандартный обзор", EN = "Standard FOV"},
    Ars_3 = {RU = "ESP Игроков Арсенал", EN = "ESP Players Arsenal"},
    Ars_4 = {RU = "Полная яркость", EN = "Fullbright Arsenal"},
    Ars_5 = {RU = "Вид от 3-го лица", EN = "Third Person View"},
    Ars_6 = {RU = "Вид от 1-го лица", EN = "First Person View"},
    Ars_7 = {RU = "Быстрый бег", EN = "Fast Walk Arsenal"},
    Ars_8 = {RU = "Сброс скорости", EN = "Reset Speed Arsenal"},

    Chill_Info = {RU = "Вставьте ссылку на трек из каталога или ID:", EN = "Paste track link from catalog or ID:"},
    Chill_Play = {RU = "▶ ВКЛЮЧИТЬ МУЗЫКУ (PLAY)", EN = "▶ PLAY MUSIC"},
    Chill_Stop = {RU = "⏹ ОСТАНОВИТЬ МУЗЫКУ (STOP)", EN = "⏹ STOP MUSIC"},
    Chill_Vol = {RU = "Громкость музыки", EN = "Music Volume"},
    Chill_Status = {RU = "Статус: Остановлено", EN = "Status: Stopped"},
    Chill_StatusPlay = {RU = "Статус: Играет музыка 🎶", EN = "Status: Playing 🎶"},

    Author_Title = {RU = "СОЗДАТЕЛИ RAIN HUB", EN = "RAIN HUB CREATORS"},
    Author_Main = {RU = "Главный разработчик: xlx663", EN = "Main Developer: xlx663"},
    Author_Co = {RU = "Соавтор и код: padoaap", EN = "Co-author & Code: padoaap"},

    Th_1 = {RU = "Тема: Радуга", EN = "Theme: Rainbow"},
    Th_2 = {RU = "Тема: Кибер Оранжевый", EN = "Theme: Cyber Orange"},
    Th_3 = {RU = "Тема: Неоновый Синий", EN = "Theme: Neon Blue"},
    Th_4 = {RU = "Тема: Токсичный Зеленый", EN = "Theme: Toxic Green"},
    Th_5 = {RU = "Тема: Кроваво-Красный", EN = "Theme: Blood Red"},
    Th_6 = {RU = "Тема: Королевский Пурпурный", EN = "Theme: Royal Purple"},
    Th_7 = {RU = "Тема: Матричный Зеленый", EN = "Theme: Matrix Green"},
    Th_8 = {RU = "Язык: Русский / English [СМЕНИТЬ]", EN = "Language: Русский / English [SWITCH]"},
}

local function T(key)
    if Loc[key] then
        return Loc[key][currentLang] or Loc[key]["EN"]
    end
    return key
end

----------------------------------------------------------------
-- ПРИЦЕЛ И КРУГ FOV
----------------------------------------------------------------
local CrosshairGui = Instance.new("Frame", ScreenGui)
CrosshairGui.Size = UDim2.new(0, 24, 0, 24)
CrosshairGui.Position = UDim2.new(0.5, -12, 0.5, -12)
CrosshairGui.BackgroundTransparency = 1
CrosshairGui.Visible = false
CrosshairGui.ZIndex = 100

local CH1 = Instance.new("Frame", CrosshairGui)
CH1.Size = UDim2.new(1, 0, 0, 2)
CH1.Position = UDim2.new(0, 0, 0.5, -1)
CH1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
CH1.BorderSizePixel = 0

local CH2 = Instance.new("Frame", CrosshairGui)
CH2.Size = UDim2.new(0, 2, 1, 0)
CH2.Position = UDim2.new(0.5, -1, 0, 0)
CH2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
CH2.BorderSizePixel = 0

local CHCenter = Instance.new("Frame", CrosshairGui)
CHCenter.Size = UDim2.new(0, 4, 0, 4)
CHCenter.Position = UDim2.new(0.5, -2, 0.5, -2)
CHCenter.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CHCenter.BorderSizePixel = 0
Instance.new("UICorner", CHCenter).CornerRadius = UDim.new(1, 0)

local FOVCircleGui = Instance.new("Frame", ScreenGui)
FOVCircleGui.Size = UDim2.new(0, _G.AimbotFOV * 2, 0, _G.AimbotFOV * 2)
FOVCircleGui.Position = UDim2.new(0.5, -_G.AimbotFOV, 0.5, -_G.AimbotFOV)
FOVCircleGui.BackgroundTransparency = 1
FOVCircleGui.Visible = false
FOVCircleGui.ZIndex = 99
Instance.new("UICorner", FOVCircleGui).CornerRadius = UDim.new(1, 0)

local FOVStroke = Instance.new("UIStroke", FOVCircleGui)
FOVStroke.Thickness = 1.5
FOVStroke.Transparency = 0.3

----------------------------------------------------------------
-- ФОНОВЫЙ ПОТОК АИМБОТА
----------------------------------------------------------------
task.spawn(function()
    while true do
        task.wait()
        if _G.ZeusMM2Aimbot then
            pcall(function()
                local cam = Workspace.CurrentCamera
                local localChar = localPlayer.Character
                if not localChar or not localChar:FindFirstChild("HumanoidRootPart") then return end
                
                local localBp = localPlayer:FindFirstChildOfClass("Backpack")
                local localHasKnife = localChar:FindFirstChild("Knife") or (localBp and localBp:FindFirstChild("Knife")) or localPlayer:FindFirstChild("Knife", true)
                local localHasGun = localChar:FindFirstChild("Gun") or localChar:FindFirstChild("Revolver") or (localBp and (localBp:FindFirstChild("Gun") or localBp:FindFirstChild("Revolver"))) or localPlayer:FindFirstChild("Gun", true)

                local nearestTarget = nil
                local shortestDist = math.huge
                
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= localPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        local pChar = p.Character
                        local pBp = p:FindFirstChildOfClass("Backpack")
                        local pHasKnife = pChar:FindFirstChild("Knife") or (pBp and pBp:FindFirstChild("Knife")) or p:FindFirstChild("Knife", true)
                        
                        local isTargetValid = false
                        if localHasKnife then
                            if not pHasKnife then isTargetValid = true end
                        elseif localHasGun then
                            if pHasKnife then isTargetValid = true end
                        else
                            if pHasKnife then isTargetValid = true end
                        end
                        
                        if isTargetValid then
                            local targetPart = pChar.HumanoidRootPart
                            local isVisible = true
                            if not _G.AimbotThroughWalls then
                                local origin = cam.CFrame.Position
                                local direction = targetPart.Position - origin
                                local rayParams = RaycastParams.new()
                                rayParams.FilterType = Enum.RaycastFilterType.Exclude
                                rayParams.FilterDescendantsInstances = {localChar, pChar}
                                rayParams.IgnoreWater = true
                                local result = Workspace:Raycast(origin, direction, rayParams)
                                if result then isVisible = false end
                            end
                            
                            if isVisible then
                                local pos, onScreen = cam:WorldToViewportPoint(targetPart.Position)
                                if onScreen then
                                    local screenCenter = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
                                    local targetScreenPos = Vector2.new(pos.X, pos.Y)
                                    local dist = (targetScreenPos - screenCenter).Magnitude
                                    
                                    if dist <= _G.AimbotFOV and dist < shortestDist then
                                        shortestDist = dist
                                        nearestTarget = targetPart
                                    end
                                end
                            end
                        end
                    end
                end
                
                if nearestTarget then
                    cam.CFrame = CFrame.new(cam.CFrame.Position, nearestTarget.Position)
                end
            end)
        end
    end
end)

----------------------------------------------------------------
-- ГЛАВНОЕ ОКНО
----------------------------------------------------------------
local MainMenu = Instance.new("Frame", ScreenGui)
MainMenu.Size = UDim2.new(0, 520, 0, 330)
MainMenu.Position = UDim2.new(0.5, -260, 0.5, -165)
MainMenu.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
MainMenu.BackgroundTransparency = 0.1
MainMenu.ClipsDescendants = true
Instance.new("UICorner", MainMenu).CornerRadius = UDim.new(0, 12)

local MainStroke = Instance.new("UIStroke", MainMenu)
MainStroke.Thickness = 2

-- ФОНОВЫЕ ЧАСТИЦЫ
local ParticleFolder = Instance.new("Folder", MainMenu)
ParticleFolder.Name = "BackgroundParticles"
local particles = {}

for i = 1, 40 do
    local dot = Instance.new("Frame", ParticleFolder)
    dot.Size = UDim2.new(0, math.random(4, 10), 0, math.random(4, 10))
    dot.Position = UDim2.new(math.random(), 0, -0.1, math.random(0, 330))
    dot.BackgroundTransparency = math.random(4, 8) / 10
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    table.insert(particles, {
        frame = dot,
        speed = math.random(15, 35) / 10000,
        xOffset = math.random(-3, 3) / 1000,
        xPos = math.random(),
        yPos = math.random()
    })
end

-- ВЕРХНЯЯ ПАНЕЛЬ
local TopBar = Instance.new("Frame", MainMenu)
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
TopBar.BackgroundTransparency = 0.1
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1, -150, 1, 0)
Title.Position = UDim2.new(0, 16, 0, 0)
Title.Text = T("Title")
Title.Font = MainFont
Title.TextSize = 16
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left

-- ВИДЖЕТ FPS И ПИНГА
local StatsLabel = Instance.new("TextLabel", TopBar)
StatsLabel.Size = UDim2.new(0, 130, 1, 0)
StatsLabel.Position = UDim2.new(1, -140, 0, 0)
StatsLabel.Font = MainFont
StatsLabel.TextSize = 12
StatsLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
StatsLabel.BackgroundTransparency = 1
StatsLabel.TextXAlignment = Enum.TextXAlignment.Right

task.spawn(function()
    while true do
        pcall(function()
            local fps = math.round(1 / RunService.RenderStepped:Wait())
            local ping = math.round(localPlayer:GetNetworkPing() * 1000)
            StatsLabel.Text = "FPS: " .. fps .. " | Ping: " .. ping .. "ms"
        end)
        task.wait(0.8)
    end
end)

local dragging, dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainMenu.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

TopBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainMenu.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- КРУГЛАЯ КНОПКА СВОРАЧИВАНИЯ
local ToggleCircle = Instance.new("TextButton", ScreenGui)
ToggleCircle.Size = UDim2.new(0, 48, 0, 48)
ToggleCircle.Position = UDim2.new(0.95, -55, 0.5, -24)
ToggleCircle.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
ToggleCircle.Text = "RAIN"
ToggleCircle.Font = MainFont
ToggleCircle.TextSize, ToggleCircle.TextColor3 = 12, Color3.fromRGB(0, 150, 255)
ToggleCircle.ZIndex = 50
Instance.new("UICorner", ToggleCircle).CornerRadius = UDim.new(1, 0)
local ToggleStroke = Instance.new("UIStroke", ToggleCircle)
ToggleStroke.Thickness = 2

local circleDragging, circleDragInput, circleDragStart, circleStartPos
ToggleCircle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        circleDragging = true
        circleDragStart = input.Position
        circleStartPos = ToggleCircle.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then circleDragging = false end
        end)
    end
end)

ToggleCircle.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        circleDragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == circleDragInput and circleDragging then
        local delta = input.Position - circleDragStart
        ToggleCircle.Position = UDim2.new(circleStartPos.X.Scale, circleStartPos.X.Offset + delta.X, circleStartPos.Y.Scale, circleStartPos.Y.Offset + delta.Y)
    end
end)

RunService.RenderStepped:Connect(function()
    local activeColor = themeColor1
    if isRainbow then
        local hue = tick() % 5 / 5
        activeColor = Color3.fromHSV(hue, 1, 1)
    else
        local sine = (math.sin(tick() * 3) + 1) / 2
        activeColor = themeColor1:Lerp(themeColor2, sine)
    end
    
    if MainStroke then MainStroke.Color = activeColor end
    if ToggleStroke then ToggleStroke.Color = activeColor end
    ToggleCircle.TextColor3 = activeColor
    CHCenter.BackgroundColor3 = activeColor
    FOVStroke.Color = activeColor

    FOVCircleGui.Size = UDim2.new(0, _G.AimbotFOV * 2, 0, _G.AimbotFOV * 2)
    FOVCircleGui.Position = UDim2.new(0.5, -_G.AimbotFOV, 0.5, -_G.AimbotFOV)
    FOVCircleGui.Visible = _G.ZeusMM2Aimbot and _G.ShowFOVCircle

    for _, p in ipairs(particles) do
        p.yPos = p.yPos + p.speed
        p.xPos = p.xPos + p.xOffset
        if p.yPos > 1.1 then p.yPos = -0.1 p.xPos = math.random() end
        if p.xPos > 1.0 or p.xPos < 0.0 then p.xOffset = -p.xOffset end
        p.frame.Position = UDim2.new(p.xPos, 0, p.yPos, 0)
        p.frame.BackgroundColor3 = activeColor
    end
end)

local isMinimized = false
ToggleCircle.MouseButton1Click:Connect(function()
    if circleDragging then return end
    isMinimized = not isMinimized
    if isMinimized then
        TweenService:Create(MainMenu, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
    else
        TweenService:Create(MainMenu, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 520, 0, 330)}):Play()
    end
end)

-- КОНТЕЙНЕРЫ
local Sidebar = Instance.new("ScrollingFrame", MainMenu)
Sidebar.Size = UDim2.new(0, 140, 1, -50)
Sidebar.Position = UDim2.new(0, 10, 0, 46)
Sidebar.BackgroundTransparency = 1
Sidebar.ScrollBarThickness = 2
local SidebarLayout = Instance.new("UIListLayout", Sidebar)
SidebarLayout.Padding = UDim.new(0, 6)

local ContentContainer = Instance.new("ScrollingFrame", MainMenu)
ContentContainer.Size = UDim2.new(1, -160, 1, -50)
ContentContainer.Position = UDim2.new(0, 155, 0, 46)
ContentContainer.BackgroundTransparency = 1
ContentContainer.ScrollBarThickness = 4
local ContentLayout = Instance.new("UIListLayout", ContentContainer)
ContentLayout.Padding = UDim.new(0, 8)

local function ClearContent()
    for _, child in pairs(ContentContainer:GetChildren()) do
        if not child:IsA("UIListLayout") then child:Destroy() end
    end
end

local function CreateCategory(textKey)
    local Label = Instance.new("TextLabel", ContentContainer)
    Label.Size = UDim2.new(1, -6, 0, 26)
    Label.BackgroundTransparency = 1
    Label.Text = "── " .. T(textKey) .. " ──"
    Label.Font = MainFont
    Label.TextSize = 13
    Label.TextColor3 = themeColor1
    Label.TextXAlignment = Enum.TextXAlignment.Left
    return Label
end

local function CreateButton(textKey, callback)
    local Btn = Instance.new("TextButton", ContentContainer)
    Btn.Size = UDim2.new(1, -6, 0, 36)
    Btn.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    Btn.Text = T(textKey)
    Btn.Font = MainFont
    Btn.TextSize = 13
    Btn.TextColor3 = Color3.fromRGB(240, 240, 240)
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)
    
    local BStroke = Instance.new("UIStroke", Btn)
    BStroke.Thickness = 1
    BStroke.Color = Color3.fromRGB(50, 50, 50)

    Btn.MouseEnter:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(35, 35, 35)}):Play()
        BStroke.Color = themeColor1
    end)
    Btn.MouseLeave:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 18)}):Play()
        BStroke.Color = Color3.fromRGB(50, 50, 50)
    end)
    Btn.MouseButton1Click:Connect(callback)
    return Btn
end

local function CreateStateButton(textKeyOff, textKeyOn, getState, callback)
    local Btn = Instance.new("TextButton", ContentContainer)
    Btn.Size = UDim2.new(1, -6, 0, 36)
    Btn.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    
    local function updateText()
        local state = getState()
        Btn.Text = state and T(textKeyOn) or T(textKeyOff)
    end
    updateText()
    
    Btn.Font = MainFont
    Btn.TextSize = 13
    Btn.TextColor3 = Color3.fromRGB(240, 240, 240)
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)
    
    local BStroke = Instance.new("UIStroke", Btn)
    BStroke.Thickness = 1
    BStroke.Color = Color3.fromRGB(50, 50, 50)

    Btn.MouseEnter:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(35, 35, 35)}):Play()
        BStroke.Color = themeColor1
    end)
    Btn.MouseLeave:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 18)}):Play()
        BStroke.Color = Color3.fromRGB(50, 50, 50)
    end)
    
    Btn.MouseButton1Click:Connect(function()
        callback()
        updateText()
    end)
    return Btn
end

local function CreateSlider(textKey, minVal, maxVal, getVal, setVal)
    local Container = Instance.new("Frame", ContentContainer)
    Container.Size = UDim2.new(1, -6, 0, 54)
    Container.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    Instance.new("UICorner", Container).CornerRadius = UDim.new(0, 8)
    local CStroke = Instance.new("UIStroke", Container)
    CStroke.Thickness = 1
    CStroke.Color = Color3.fromRGB(50, 50, 50)

    local Label = Instance.new("TextLabel", Container)
    Label.Size = UDim2.new(1, -12, 0, 22)
    Label.Position = UDim2.new(0, 8, 0, 4)
    Label.BackgroundTransparency = 1
    Label.Font = MainFont
    Label.TextSize = 13
    Label.TextColor3 = Color3.fromRGB(240, 240, 240)
    Label.TextXAlignment = Enum.TextXAlignment.Left

    local function updateLabel()
        Label.Text = T(textKey) .. ": " .. string.format("%.1f", getVal())
    end
    updateLabel()

    local Track = Instance.new("Frame", Container)
    Track.Size = UDim2.new(1, -24, 0, 6)
    Track.Position = UDim2.new(0, 12, 0, 34)
    Track.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Instance.new("UICorner", Track).CornerRadius = UDim.new(1, 0)

    local Knob = Instance.new("Frame", Track)
    Knob.Size = UDim2.new(0, 14, 0, 14)
    Knob.Position = UDim2.new(math.clamp((getVal() - minVal) / (maxVal - minVal), 0, 1), -7, 0.5, -7)
    Knob.BackgroundColor3 = themeColor1
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

    local draggingSlider = false
    Knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = true
        end
    end)
    Track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = true
            local pos = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
            local newVal = minVal + pos * (maxVal - minVal)
            setVal(newVal)
            Knob.Position = UDim2.new(pos, -7, 0.5, -7)
            updateLabel()
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local pos = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
            local newVal = minVal + pos * (maxVal - minVal)
            setVal(newVal)
            Knob.Position = UDim2.new(pos, -7, 0.5, -7)
            updateLabel()
        end
    end)
end

local Tabs = {}
local activeTabFunc = nil

----------------------------------------------------------------
-- 1. MM2 (Распределено по категориям)
----------------------------------------------------------------
Tabs["TabMM2"] = function()
    CreateCategory("Cat_Visuals")
    CreateButton("MM2_1", function()
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= localPlayer and v.Character then
                local char = v.Character
                if not char:FindFirstChild("MM2_ESP") then
                    local hl = Instance.new("Highlight", char)
                    hl.Name, hl.FillColor = "MM2_ESP", Color3.fromRGB(0, 255, 0)
                    task.spawn(function()
                        while char and char.Parent do
                            local bp = v:FindFirstChildOfClass("Backpack")
                            local hasKnife = char:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife")) or v:FindFirstChild("Knife", true)
                            local hasGun = char:FindFirstChild("Gun") or char:FindFirstChild("Revolver") or (bp and (bp:FindFirstChild("Gun") or bp:FindFirstChild("Revolver"))) or v:FindFirstChild("Gun", true)
                            if hasKnife then hl.FillColor = Color3.fromRGB(255, 0, 0)
                            elseif hasGun then hl.FillColor = Color3.fromRGB(0, 100, 255)
                            else hl.FillColor = Color3.fromRGB(0, 255, 0) end
                            task.wait(1)
                        end
                    end)
                end
            end
        end
    end)
    CreateButton("MM2_2", function() CrosshairGui.Visible = not CrosshairGui.Visible end)
    CreateButton("MM2_6", function() Lighting.Brightness, Lighting.ClockTime, Lighting.GlobalShadows = 2, 14, false end)
    CreateButton("MM2_9", function() _G.ShowFOVCircle = not _G.ShowFOVCircle end)

    CreateCategory("Cat_Combat")
    CreateStateButton("MM2_3_Off", "MM2_3_On", function() return _G.ZeusMM2Aimbot end, function() _G.ZeusMM2Aimbot = not _G.ZeusMM2Aimbot end)
    CreateStateButton("MM2_Wall_Off", "MM2_Wall_On", function() return _G.AimbotThroughWalls end, function() _G.AimbotThroughWalls = not _G.AimbotThroughWalls end)
    CreateSlider("MM2_FOV_Slider", 20, 400, function() return _G.AimbotFOV end, function(val) _G.AimbotFOV = val end)

    CreateCategory("Cat_Movement")
    CreateButton("MM2_7", function()
        local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 24 end
    end)
    CreateButton("MM2_8", function()
        local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end)

    CreateCategory("Cat_Teleport")
    CreateButton("MM2_4", function()
        local drop = Workspace:FindFirstChild("GunDrop", true)
        if drop and localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
            localPlayer.Character.HumanoidRootPart.CFrame = drop.CFrame + Vector3.new(0, 3, 0)
        end
    end)
    CreateButton("MM2_5", function()
        _G.AutoCoins = not _G.AutoCoins
        task.spawn(function()
            while _G.AutoCoins do
                task.wait(0.2)
                pcall(function()
                    for _, coin in pairs(Workspace:GetDescendants()) do
                        if coin.Name == "Coin_Server" or coin.Name == "Coin" then
                            if coin:FindFirstChild("TouchInterest") and localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
                                localPlayer.Character.HumanoidRootPart.CFrame = coin.CFrame
                            end
                        end
                    end
                end)
            end
        end)
    end)
end

----------------------------------------------------------------
-- 2. ADMIN PANEL
----------------------------------------------------------------
Tabs["TabAdmin"] = function()
    CreateCategory("Cat_Movement")
    CreateButton("Admin_1", function()
        _G.FlyEnabled = not _G.FlyEnabled
        local char = localPlayer.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local hrp = char.HumanoidRootPart
        if _G.FlyEnabled then
            local bp = Instance.new("BodyPosition", hrp)
            bp.Name, bp.MaxForce = "HubFlyBP", Vector3.new(math.huge, math.huge, math.huge)
            bp.Position = hrp.Position
            local bg = Instance.new("BodyGyro", hrp)
            bg.Name, bg.MaxTorque = "HubFlyBG", Vector3.new(math.huge, math.huge, math.huge)
            bg.CFrame = hrp.CFrame
            task.spawn(function()
                while _G.FlyEnabled and char and char.Parent do
                    bp.Position = hrp.Position + (Workspace.CurrentCamera.CFrame.LookVector * 50)
                    bg.CFrame = Workspace.CurrentCamera.CFrame
                    task.wait()
                end
                if bp then bp:Destroy() end
                if bg then bg:Destroy() end
            end)
        else
            if hrp:FindFirstChild("HubFlyBP") then hrp.HubFlyBP:Destroy() end
            if hrp:FindFirstChild("HubFlyBG") then hrp.HubFlyBG:Destroy() end
        end
    end)
    CreateButton("Admin_6", function()
        local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = 120 end
    end)
    CreateButton("Admin_7", function()
        local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 32 end
    end)
    CreateButton("Admin_5", function()
        _G.Spinning = not _G.Spinning
        local hrp = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local att = Instance.new("Attachment", hrp)
            local av = Instance.new("AngularVelocity", att)
            av.AngularVelocity = Vector3.new(0, 60, 0)
            av.MaxTorque = math.huge
            if not _G.Spinning then av:Destroy() att:Destroy() end
        end
    end)

    CreateCategory("Cat_Misc")
    CreateButton("Admin_2", function()
        local char = localPlayer.Character
        if char then
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then v.Transparency = 1
                elseif v:IsA("Decal") then v.Transparency = 1 end
            end
        end
    end)
    CreateButton("Admin_3", function()
        local t1 = Instance.new("Tool", localPlayer.Backpack)
        t1.Name = "Deleter"
        t1.Activated:Connect(function()
            local cam = Workspace.CurrentCamera
            local unit = cam:ScreenPointToRay(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
            local rp = RaycastParams.new()
            rp.FilterType = Enum.RaycastFilterType.Exclude
            rp.FilterDescendantsInstances = {localPlayer.Character}
            local res = Workspace:Raycast(unit.Origin, unit.Direction * 100, rp)
            if res and res.Instance then res.Instance:Destroy() end
        end)
    end)
    CreateButton("Admin_4", function()
        local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.MaxHealth, hum.Health = 999999, 999999
            hum.HealthChanged:Connect(function() if hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end end)
        end
    end)
    CreateButton("Admin_8", function()
        local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = 0 end
    end)
end

----------------------------------------------------------------
-- 3. UNIVERSAL
----------------------------------------------------------------
Tabs["TabUni"] = function()
    CreateCategory("Cat_Visuals")
    CreateButton("Uni_1", function()
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= localPlayer and v.Character and not v.Character:FindFirstChild("PRO_ESP") then
                local hl = Instance.new("Highlight", v.Character)
                hl.Name, hl.FillColor, hl.OutlineColor = "PRO_ESP", themeColor1, Color3.fromRGB(255, 255, 255)
            end
        end
    end)
    CreateButton("Uni_6", function() Lighting.Brightness, Lighting.ClockTime, Lighting.FogEnd, Lighting.GlobalShadows = 2, 14, 100000, false end)
    CreateButton("Uni_7", function() localPlayer.CameraMaxZoomDistance = 10000 end)

    CreateCategory("Cat_Movement")
    CreateButton("Uni_2", function()
        local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 32 end
    end)
    CreateButton("Uni_3", function()
        local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end)
    CreateButton("Uni_4", function()
        _G.InfJump = not _G.InfJump
        UserInputService.JumpRequest:Connect(function()
            if _G.InfJump and localPlayer.Character then
                local hum = localPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
        end)
    end)
    CreateButton("Uni_5", function()
        _G.Noclip = not _G.Noclip
        RunService.Stepped:Connect(function()
            if _G.Noclip and localPlayer.Character then
                for _, v in pairs(localPlayer.Character:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
        end)
    end)

    CreateCategory("Cat_Teleport")
    CreateButton("Uni_8", function()
        local tool = Instance.new("Tool", localPlayer.Backpack)
        tool.Name = "ClickTP"
        tool.Activated:Connect(function()
            local mouse = localPlayer:GetMouse()
            if mouse.Target and localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
                localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
            end
        end)
    end)
end

----------------------------------------------------------------
-- 4. FUN & VISUAL्स
----------------------------------------------------------------
Tabs["TabFun"] = function()
    CreateCategory("Cat_Visuals")
    CreateButton("Fun_1", function()
        _G.RainbowSkin = not _G.RainbowSkin
        task.spawn(function()
            while _G.RainbowSkin do
                task.wait(0.1)
                pcall(function()
                    local char = localPlayer.Character
                    if char then
                        local hue = (tick() % 5) / 5
                        local col = Color3.fromHSV(hue, 1, 1)
                        for _, v in pairs(char:GetChildren()) do
                            if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then v.Color = col end
                        end
                    end
                end)
            end
        end)
    end)
    CreateButton("Fun_3", function()
        pcall(function()
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= localPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local hrp = p.Character.HumanoidRootPart
                    hrp.Size = Vector3.new(5, 5, 5)
                    hrp.Transparency = 0.6
                    hrp.CanCollide = false
                end
            end
        end)
    end)
    CreateButton("Fun_4", function()
        pcall(function()
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
            for _, v in pairs(Workspace:GetDescendants()) do
                if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic v.Reflectance = 0
                elseif v:IsA("Decal") or v:IsA("Texture") then v:Destroy() end
            end
        end)
    end)

    CreateCategory("Cat_Movement")
    CreateButton("Fun_2", function()
        _G.Bhop = not _G.Bhop
        task.spawn(function()
            while true do
                task.wait()
                if _G.Bhop then
                    pcall(function()
                        local char = localPlayer.Character
                        if char then
                            local hum = char:FindFirstChildOfClass("Humanoid")
                            if hum and hum.FloorMaterial ~= Enum.Material.Air then
                                hum:ChangeState(Enum.HumanoidStateType.Jumping)
                            end
                        end
                    end)
                end
            end
        end)
    end)
    CreateButton("Fun_5", function()
        _G.RainbowSkin = false
        _G.Bhop = false
        local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 hum.JumpPower = 50 end
    end)
end

----------------------------------------------------------------
-- 5. BROOKHAVEN
----------------------------------------------------------------
Tabs["TabBrook"] = function()
    local function playCustomBrookhavenMusic(audioId)
        pcall(function()
            for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
                if v:IsA("RemoteEvent") then
                    local nameLower = v.Name:lower()
                    if nameLower:find("music") or nameLower:find("boombox") or nameLower:find("audio") or nameLower:find("sound") then
                        pcall(function() v:FireServer(audioId) end)
                    end
                end
            end

            local char = localPlayer.Character
            if not char then return end
            local boombox = char:FindFirstChildOfClass("Tool") or localPlayer.Backpack:FindFirstChildOfClass("Tool")
            if boombox and boombox:FindFirstChild("Handle") then
                local handle = boombox.Handle
                local existingSound = handle:FindFirstChild("CustomHubMusic")
                if existingSound then existingSound:Stop() existingSound:Destroy() end
                
                local sound = Instance.new("Sound", handle)
                sound.Name = "CustomHubMusic"
                sound.SoundId = "rbxassetid://" .. tostring(audioId)
                sound.Volume = 3
                sound.Looped = true
                sound:Play()
            end
        end)
    end

    CreateCategory("Cat_Teleport")
    CreateButton("Brook_1", function() if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(70, -45, -830) end end)
    CreateButton("Brook_2", function() if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(10, 80, -315) end end)
    CreateButton("Brook_3", function() if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-310, 20, 110) end end)
    CreateButton("Brook_4", function() if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(135, 18, -150) end end)
    CreateButton("Brook_5", function() if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(200, 18, 50) end end)

    CreateCategory("Cat_Music")
    local AudioBox = Instance.new("TextBox", ContentContainer)
    AudioBox.Size = UDim2.new(1, -6, 0, 36)
    AudioBox.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    AudioBox.PlaceholderText = "Audio ID..."
    AudioBox.Text = ""
    AudioBox.Font = MainFont
    AudioBox.TextSize = 13
    AudioBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", AudioBox).CornerRadius = UDim.new(0, 8)
    local BoxStroke = Instance.new("UIStroke", AudioBox)
    BoxStroke.Thickness = 1
    BoxStroke.Color = Color3.fromRGB(50, 50, 50)

    CreateButton("Запустить свой ID музыки", function()
        local id = tonumber(AudioBox.Text)
        if id then playCustomBrookhavenMusic(id) end
    end)
    CreateButton("Brook_6", function() playCustomBrookhavenMusic(1845720002) end)
    CreateButton("Brook_7", function() playCustomBrookhavenMusic(6023426915) end)
    CreateButton("Brook_8", function()
        pcall(function()
            local char = localPlayer.Character
            if char then
                local tool = char:FindFirstChildOfClass("Tool") or localPlayer.Backpack:FindFirstChildOfClass("Tool")
                if tool and tool:FindFirstChild("Handle") then
                    local sound = tool.Handle:FindFirstChild("CustomHubMusic")
                    if sound then sound:Stop() sound:Destroy() end
                end
            end
            for _, v in pairs(Workspace:GetDescendants()) do if v:IsA("Sound") and v.Playing then v:Stop() end end
        end)
    end)
    CreateButton("Brook_9", function()
        local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 40 hum.JumpPower = 100 end
    end)
end

----------------------------------------------------------------
-- 6. BEDWARS
----------------------------------------------------------------
Tabs["TabBed"] = function()
    CreateCategory("Cat_Combat")
    CreateButton("Bed_3", function()
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= localPlayer and v.Character and not v.Character:FindFirstChild("BW_ESP") then
                local hl = Instance.new("Highlight", v.Character)
                hl.Name, hl.FillColor = "BW_ESP", Color3.fromRGB(255, 0, 0)
            end
        end
    end)
    CreateButton("Bed_4", function() _G.FastBreak = true end)

    CreateCategory("Cat_Movement")
    CreateButton("Bed_1", function() local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") if hum then hum.WalkSpeed = 23 end end)
    CreateButton("Bed_2", function() local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") if hum then hum.JumpPower = 80 end end)
    CreateButton("Bed_5", function() _G.InfJump = not _G.InfJump end)

    CreateCategory("Cat_Visuals")
    CreateButton("Bed_6", function() Workspace.CurrentCamera.FieldOfView = 100 end)
    CreateButton("Bed_7", function() Lighting.Brightness = 2 end)
    CreateButton("Bed_8", function() local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") if hum then hum.WalkSpeed = 16 hum.JumpPower = 50 end Workspace.CurrentCamera.FieldOfView = 70 end)
end

----------------------------------------------------------------
-- 7. ARSENAL
----------------------------------------------------------------
Tabs["TabArs"] = function()
    CreateCategory("Cat_Combat")
    CreateButton("Ars_1", function() Workspace.CurrentCamera.FieldOfView = 120 end)
    CreateButton("Ars_2", function() Workspace.CurrentCamera.FieldOfView = 70 end)
    CreateButton("Ars_3", function()
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= localPlayer and v.Character and not v.Character:FindFirstChild("Arsenal_ESP") then
                local hl = Instance.new("Highlight", v.Character)
                hl.Name, hl.FillColor = "Arsenal_ESP", Color3.fromRGB(0, 150, 255)
            end
        end
    end)

    CreateCategory("Cat_Visuals")
    CreateButton("Ars_4", function() Lighting.Brightness = 3 end)
    CreateButton("Ars_5", function() localPlayer.CameraMode = Enum.CameraMode.Classic localPlayer.Character.HumanoidRootPart.Transparency = 0 end)
    CreateButton("Ars_6", function() localPlayer.CameraMode = Enum.CameraMode.LockFirstPerson end)

    CreateCategory("Cat_Movement")
    CreateButton("Ars_7", function() local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") if hum then hum.WalkSpeed = 26 end end)
    CreateButton("Ars_8", function() local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") if hum then hum.WalkSpeed = 16 end end)
end

----------------------------------------------------------------
-- 8. CHILL MUSIC (Яркая кнопка ВКЛ и понятный статус)
----------------------------------------------------------------
Tabs["TabChill"] = function()
    CreateCategory("Cat_Music")
    
    local InfoLabel = Instance.new("TextLabel", ContentContainer)
    InfoLabel.Size = UDim2.new(1, -6, 0, 24)
    InfoLabel.BackgroundTransparency = 1
    InfoLabel.Text = T("Chill_Info")
    InfoLabel.Font = MainFont
    InfoLabel.TextSize = 12
    InfoLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
    InfoLabel.TextXAlignment = Enum.TextXAlignment.Left

    local ChillAudioBox = Instance.new("TextBox", ContentContainer)
    ChillAudioBox.Size = UDim2.new(1, -6, 0, 36)
    ChillAudioBox.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    ChillAudioBox.PlaceholderText = "ID трека или ссылка..."
    ChillAudioBox.Text = ""
    ChillAudioBox.Font = MainFont
    ChillAudioBox.TextSize = 13
    ChillAudioBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", ChillAudioBox).CornerRadius = UDim.new(0, 8)
    local CBoxStroke = Instance.new("UIStroke", ChillAudioBox)
    CBoxStroke.Thickness = 1
    CBoxStroke.Color = Color3.fromRGB(50, 50, 50)

    local StatusLabel = Instance.new("TextLabel", ContentContainer)
    StatusLabel.Size = UDim2.new(1, -6, 0, 24)
    StatusLabel.BackgroundTransparency = 1
    StatusLabel.Text = T("Chill_Status")
    StatusLabel.Font = MainFont
    StatusLabel.TextSize = 12
    StatusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
    StatusLabel.TextXAlignment = Enum.TextXAlignment.Left

    local function playChillTrack(inputString)
        pcall(function()
            local audioId = string.match(tostring(inputString), "asset/(%d+)") or 
                            string.match(tostring(inputString), "library/(%d+)") or 
                            string.match(tostring(inputString), "(%d+)")
            
            audioId = tonumber(audioId)
            if not audioId then return end

            if _G.ChillSound then
                _G.ChillSound:Stop()
                _G.ChillSound:Destroy()
                _G.ChillSound = nil
            end
            
            local sound = Instance.new("Sound", SoundService)
            sound.Name = "RainHub_ChillSound"
            sound.SoundId = "rbxassetid://" .. tostring(audioId)
            sound.Volume = _G.ChillVolume or 1
            sound.Looped = true
            sound:Play()
            _G.ChillSound = sound
            StatusLabel.Text = T("Chill_StatusPlay")
            StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
        end)
    end

    -- СУПЕР КРУПНАЯ И ЗАМЕТНАЯ КНОПКА ВКЛЮЧЕНИЯ
    local PlayBtn = Instance.new("TextButton", ContentContainer)
    PlayBtn.Size = UDim2.new(1, -6, 0, 46)
    PlayBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 60)
    PlayBtn.Text = T("Chill_Play")
    PlayBtn.Font = MainFont
    PlayBtn.TextSize = 14
    PlayBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", PlayBtn).CornerRadius = UDim.new(0, 8)
    local PlayStroke = Instance.new("UIStroke", PlayBtn)
    PlayStroke.Thickness = 2
    PlayStroke.Color = Color3.fromRGB(0, 255, 100)

    PlayBtn.MouseButton1Click:Connect(function()
        if ChillAudioBox.Text ~= "" then
            playChillTrack(ChillAudioBox.Text)
        end
    end)

    CreateButton("Chill_Stop", function()
        pcall(function()
            if _G.ChillSound then
                _G.ChillSound:Stop()
                _G.ChillSound:Destroy()
                _G.ChillSound = nil
            end
            StatusLabel.Text = T("Chill_Status")
            StatusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        end)
    end)

    CreateSlider("Chill_Vol", 0, 3, function()
        return _G.ChillVolume or 1
    end, function(val)
        _G.ChillVolume = val
        if _G.ChillSound then _G.ChillSound.Volume = val end
    end)
end

----------------------------------------------------------------
-- 9. AUTHORS
----------------------------------------------------------------
Tabs["TabAuthors"] = function()
    CreateCategory("Author_Title")
    
    local Author1 = Instance.new("TextButton", ContentContainer)
    Author1.Size = UDim2.new(1, -6, 0, 40)
    Author1.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    Author1.Text = T("Author_Main")
    Author1.Font = MainFont
    Author1.TextSize = 13
    Author1.TextColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", Author1).CornerRadius = UDim.new(0, 8)
    local A1Str = Instance.new("UIStroke", Author1)
    A1Str.Thickness = 1
    A1Str.Color = Color3.fromRGB(50, 50, 50)

    local Author2 = Instance.new("TextButton", ContentContainer)
    Author2.Size = UDim2.new(1, -6, 0, 40)
    Author2.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    Author2.Text = T("Author_Co")
    Author2.Font = MainFont
    Author2.TextSize = 13
    Author2.TextColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", Author2).CornerRadius = UDim.new(0, 8)
    local A2Str = Instance.new("UIStroke", Author2)
    A2Str.Thickness = 1
    A2Str.Color = Color3.fromRGB(50, 50, 50)
end

----------------------------------------------------------------
-- 10. THEMES & LANGUAGE SWITCHER
----------------------------------------------------------------
local function rebuildSidebar()
    for _, child in pairs(Sidebar:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    
    local tabList = {
        {"TabMM2", "TabMM2"},
        {"TabAdmin", "TabAdmin"},
        {"TabUni", "TabUni"},
        {"TabFun", "TabFun"},
        {"TabBrook", "TabBrook"},
        {"TabBed", "TabBed"},
        {"TabArs", "TabArs"},
        {"TabChill", "TabChill"},
        {"TabAuthors", "TabAuthors"},
        {"TabThemes", "TabThemes"},
    }
    
    for _, tData in ipairs(tabList) do
        local tKey = tData[1]
        local tFuncKey = tData[2]
        
        local TabBtn = Instance.new("TextButton", Sidebar)
        TabBtn.Size = UDim2.new(1, 0, 0, 32)
        TabBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
        TabBtn.Text = T(tKey)
        TabBtn.Font = MainFont
        TabBtn.TextSize, TabBtn.TextColor3 = 12, Color3.fromRGB(200, 200, 200)
        Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 6)
        
        local TStroke = Instance.new("UIStroke", TabBtn)
        TStroke.Thickness = 1
        TStroke.Color = Color3.fromRGB(40, 40, 40)

        TabBtn.MouseButton1Click:Connect(function()
            ClearContent()
            activeTabFunc = Tabs[tFuncKey]
            activeTabFunc()
            ContentContainer.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 10)
        end)
    end
    Sidebar.CanvasSize = UDim2.new(0, 0, 0, SidebarLayout.AbsoluteContentSize.Y + 10)
end

Tabs["TabThemes"] = function()
    CreateCategory("Cat_Theme")
    CreateButton("Th_1", function() isRainbow = true end)
    CreateButton("Th_2", function() isRainbow = false themeColor1 = Color3.fromRGB(255, 140, 0) themeColor2 = Color3.fromRGB(255, 60, 0) end)
    CreateButton("Th_3", function() isRainbow = false themeColor1 = Color3.fromRGB(0, 150, 255) themeColor2 = Color3.fromRGB(0, 50, 200) end)
    CreateButton("Th_4", function() isRainbow = false themeColor1 = Color3.fromRGB(0, 255, 80) themeColor2 = Color3.fromRGB(0, 120, 30) end)
    CreateButton("Th_5", function() isRainbow = false themeColor1 = Color3.fromRGB(255, 0, 0) themeColor2 = Color3.fromRGB(150, 0, 0) end)
    CreateButton("Th_6", function() isRainbow = false themeColor1 = Color3.fromRGB(160, 32, 240) themeColor2 = Color3.fromRGB(80, 0, 130) end)
    CreateButton("Th_7", function() isRainbow = false themeColor1 = Color3.fromRGB(50, 255, 50) themeColor2 = Color3.fromRGB(0, 100, 0) end)
    
    CreateCategory("Cat_Misc")
    CreateButton("Th_8", function()
        if currentLang == "EN" then currentLang = "RU" else currentLang = "EN" end
        Title.Text = T("Title")
        rebuildSidebar()
        if activeTabFunc then
            ClearContent()
            activeTabFunc()
            ContentContainer.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 10)
        end
    end)
end

rebuildSidebar()
activeTabFunc = Tabs["TabMM2"]
activeTabFunc()
ContentContainer.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 10)