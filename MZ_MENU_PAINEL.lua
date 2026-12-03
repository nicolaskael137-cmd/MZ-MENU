-- MZ MENU - Painel visual demonstrativo para Roblox Studio
-- Instale como LocalScript em StarterPlayer > StarterPlayerScripts.
-- Os controles abaixo são apenas demonstrativos: não miram jogadores,
-- não revelam jogadores através de paredes e não alteram jogos de terceiros.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local previous = playerGui:FindFirstChild("MZ_MENU")
if previous then previous:Destroy() end

local RED = Color3.fromRGB(220, 25, 50)
local RED_DARK = Color3.fromRGB(105, 12, 28)
local BG = Color3.fromRGB(12, 12, 16)
local PANEL = Color3.fromRGB(20, 20, 27)
local PANEL2 = Color3.fromRGB(29, 29, 38)
local WHITE = Color3.fromRGB(245, 245, 248)
local MUTED = Color3.fromRGB(155, 155, 168)

local gui = Instance.new("ScreenGui")
gui.Name = "MZ_MENU"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local function addCorner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function addStroke(obj, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.Parent = obj
end

local function makeText(parent, text, size, position, font, color, textSize)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = size
    label.Position = position
    label.Font = font or Enum.Font.Gotham
    label.Text = text
    label.TextColor3 = color or WHITE
    label.TextSize = textSize or 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    return label
end

local root = Instance.new("Frame")
root.Name = "Main"
root.AnchorPoint = Vector2.new(0.5, 0.5)
root.Position = UDim2.fromScale(0.5, 0.5)
root.Size = UDim2.fromOffset(590, 410)
root.BackgroundColor3 = BG
root.BorderSizePixel = 0
root.Parent = gui
addCorner(root, 14)
addStroke(root, RED, 1.5)

local scale = Instance.new("UIScale")
scale.Scale = 1
scale.Parent = root

local function fitScale()
    local camera = workspace.CurrentCamera
    if camera then
        local viewport = camera.ViewportSize
        scale.Scale = math.min(1, (viewport.X - 24) / 590, (viewport.Y - 24) / 410)
    end
end
fitScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitScale)
end

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 62)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = root
addCorner(header, 14)

local headerMask = Instance.new("Frame")
headerMask.Size = UDim2.new(1, 0, 0, 15)
headerMask.Position = UDim2.new(0, 0, 1, -15)
headerMask.BackgroundColor3 = PANEL
headerMask.BorderSizePixel = 0
headerMask.Parent = header

local logo = Instance.new("Frame")
logo.Position = UDim2.fromOffset(17, 13)
logo.Size = UDim2.fromOffset(36, 36)
logo.BackgroundColor3 = RED_DARK
logo.BorderSizePixel = 0
logo.Parent = header
addCorner(logo, 9)
local logoText = makeText(logo, "MZ", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0), Enum.Font.GothamBlack, WHITE, 16)
logoText.TextXAlignment = Enum.TextXAlignment.Center

makeText(header, "MZ MENU", UDim2.fromOffset(180, 27), UDim2.fromOffset(64, 11), Enum.Font.GothamBlack, WHITE, 18)
makeText(header, "PAINEL VISUAL  •  RED EDITION", UDim2.fromOffset(250, 16), UDim2.fromOffset(65, 35), Enum.Font.GothamMedium, MUTED, 9)

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(34, 30)
minimize.Position = UDim2.new(1, -49, 0, 16)
minimize.BackgroundColor3 = PANEL2
minimize.BorderSizePixel = 0
minimize.Text = "—"
minimize.TextColor3 = WHITE
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 16
minimize.Parent = header
addCorner(minimize, 8)

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(14, 76)
sidebar.Size = UDim2.fromOffset(145, 318)
sidebar.BackgroundColor3 = PANEL
sidebar.BorderSizePixel = 0
sidebar.Parent = root
addCorner(sidebar, 10)

makeText(sidebar, "NAVEGAÇÃO", UDim2.new(1, -20, 0, 20), UDim2.fromOffset(12, 12), Enum.Font.GothamBold, MUTED, 10)

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(171, 76)
content.Size = UDim2.new(1, -185, 1, -92)
content.BackgroundColor3 = PANEL
content.BorderSizePixel = 0
content.Parent = root
addCorner(content, 10)

local pages = {}
local tabButtons = {}
local activeTab = nil

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = RED
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Visible = false
    page.Parent = content
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 9)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page
    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 14)
    padding.PaddingLeft = UDim.new(0, 14)
    padding.PaddingRight = UDim.new(0, 14)
    padding.PaddingBottom = UDim.new(0, 14)
    padding.Parent = page
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 28)
    end)
    pages[name] = page
    return page
end

local function selectTab(name)
    activeTab = name
    for tabName, page in pairs(pages) do
        page.Visible = tabName == name
    end
    for tabName, button in pairs(tabButtons) do
        button.BackgroundColor3 = tabName == name and RED_DARK or PANEL2
        button.TextColor3 = tabName == name and WHITE or MUTED
    end
end

local function addTab(name, icon)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -16, 0, 39)
    button.Position = UDim2.fromOffset(8, 40 + (#tabButtons * 47))
    button.BackgroundColor3 = PANEL2
    button.BorderSizePixel = 0
    button.Text = icon .. "   " .. name
    button.TextColor3 = MUTED
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.Parent = sidebar
    addCorner(button, 8)
    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 12)
    pad.Parent = button
    tabButtons[name] = button
    button.MouseButton1Click:Connect(function() selectTab(name) end)
    return createPage(name)
end

local function section(page, title)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -2, 0, 25)
    label.BackgroundTransparency = 1
    label.Text = title
    label.TextColor3 = WHITE
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = page
    return label
end

local function infoCard(page, title, description)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -2, 0, 64)
    card.BackgroundColor3 = PANEL2
    card.BorderSizePixel = 0
    card.Parent = page
    addCorner(card, 8)
    makeText(card, title, UDim2.new(1, -20, 0, 22), UDim2.fromOffset(11, 8), Enum.Font.GothamBold, WHITE, 12)
    local desc = makeText(card, description, UDim2.new(1, -20, 0, 25), UDim2.fromOffset(11, 31), Enum.Font.Gotham, MUTED, 10)
    desc.TextWrapped = true
    return card
end

local function demoToggle(page, title, description)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -2, 0, 54)
    row.BackgroundColor3 = PANEL2
    row.BorderSizePixel = 0
    row.Parent = page
    addCorner(row, 8)
    makeText(row, title, UDim2.new(1, -75, 0, 20), UDim2.fromOffset(11, 6), Enum.Font.GothamBold, WHITE, 11)
    makeText(row, description, UDim2.new(1, -75, 0, 18), UDim2.fromOffset(11, 27), Enum.Font.Gotham, MUTED, 9)
    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.fromOffset(42, 23)
    toggle.Position = UDim2.new(1, -54, 0.5, -11)
    toggle.BackgroundColor3 = RED_DARK
    toggle.BorderSizePixel = 0
    toggle.Text = "OFF"
    toggle.TextColor3 = WHITE
    toggle.Font = Enum.Font.GothamBold
    toggle.TextSize = 9
    toggle.Parent = row
    addCorner(toggle, 7)
    local state = false
    toggle.MouseButton1Click:Connect(function()
        state = not state
        toggle.Text = state and "ON" or "OFF"
        toggle.BackgroundColor3 = state and RED or RED_DARK
    end)
end

local aimPage = addTab("Aimbot", "◎")
section(aimPage, "AIM  /  DEMONSTRAÇÃO")
infoCard(aimPage, "Controles de demonstração", "Estes botões só mudam o estado visual do painel; não controlam a mira.")
demoToggle(aimPage, "Ativar indicador", "Alterna um estado visual local.")
demoToggle(aimPage, "Mostrar círculo ilustrativo", "Não desenha alvo nem acompanha jogadores.")
demoToggle(aimPage, "Exibir status", "Demonstração de chave liga/desliga.")

local visualPage = addTab("Visual", "◈")
section(visualPage, "VISUAL  /  DEMONSTRAÇÃO")
infoCard(visualPage, "Personalização visual", "Opções de interface para testar no seu próprio projeto.")
demoToggle(visualPage, "Efeito de destaque", "Apenas altera o botão do painel.")
demoToggle(visualPage, "Mostrar informações", "Não revela posições de outros jogadores.")
demoToggle(visualPage, "Tema vermelho", "Tema visual MZ.")

local settingsPage = addTab("Settings", "⚙")
section(settingsPage, "CONFIGURAÇÕES")
infoCard(settingsPage, "MZ MENU", "Versão visual 1.0 • Red Edition")
infoCard(settingsPage, "Jogador", player.DisplayName, "Conta atual do Roblox.")
local statusCard = infoCard(settingsPage, "Tecla do menu", "RightShift no teclado • use o botão minimizar no celular.")
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(1, -2, 0, 42)
closeButton.BackgroundColor3 = RED_DARK
closeButton.BorderSizePixel = 0
closeButton.Text = "FECHAR MENU"
closeButton.TextColor3 = WHITE
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 12
closeButton.Parent = settingsPage
addCorner(closeButton, 8)
closeButton.MouseButton1Click:Connect(function() gui:Destroy() end)

selectTab("Aimbot")

local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    sidebar.Visible = not minimized
    content.Visible = not minimized
    root.Size = minimized and UDim2.fromOffset(250, 62) or UDim2.fromOffset(590, 410)
    minimize.Text = minimized and "+" or "—"
    fitScale()
end)

local menuVisible = true
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        menuVisible = not menuVisible
        root.Visible = menuVisible
    end
end)

-- Entrada suave
root.BackgroundTransparency = 1
TweenService:Create(root, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    BackgroundTransparency = 0
}):Play()
