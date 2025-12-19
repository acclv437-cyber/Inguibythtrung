local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Sidebar = Instance.new("Frame")
local Content = Instance.new("Frame")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local isDarkMode = false

ScreenGui.Name = "Mint_Ultra_Menu"
ScreenGui.Parent = game.CoreGui
ScreenGui.IgnoreGuiInset = true

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MainFrame.Position = UDim2.new(0.5, -190, 0.5, -150) 
MainFrame.Size = UDim2.new(0, 380, 0, 300) 
MainFrame.ClipsDescendants = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 15)

Sidebar.Name = "Sidebar"
Sidebar.Parent = MainFrame
Sidebar.BackgroundColor3 = Color3.fromRGB(250, 252, 253)
Sidebar.Size = UDim2.new(0, 60, 1, 0)
Sidebar.BorderSizePixel = 0
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 15)

local SideLayout = Instance.new("UIListLayout", Sidebar)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.Padding = UDim.new(0, 10) 
Instance.new("UIPadding", Sidebar).PaddingTop = UDim.new(0, 20)

local function addSideIcon(iconId)
    local btn = Instance.new("ImageButton", Sidebar)
    btn.Size = UDim2.new(0, 36, 0, 36)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.Image = "rbxassetid://" .. tostring(iconId)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)
    local St = Instance.new("UIStroke", btn)
    St.Color = Color3.fromRGB(230, 233, 235)
    St.Thickness = 1.2
end

addSideIcon(122572985148873)
addSideIcon(133955454574786)
addSideIcon(78824020187344)
addSideIcon(80804732207689)
addSideIcon(136705067261924)
addSideIcon(10747383815)

local HeaderArea = Instance.new("Frame", MainFrame)
HeaderArea.Size = UDim2.new(1, -75, 0, 40)
HeaderArea.Position = UDim2.new(0, 70, 0, 15)
HeaderArea.BackgroundTransparency = 1

local SettingBox = Instance.new("Frame", HeaderArea)
SettingBox.Size = UDim2.new(0, 160, 0, 35)
SettingBox.BackgroundColor3 = Color3.fromRGB(248, 250, 252)
Instance.new("UICorner", SettingBox).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel", SettingBox)
Title.Text = "⚙️ SETTINGS"
Title.Size = UDim2.new(1, 0, 1, 0)
Title.TextColor3 = Color3.fromRGB(120, 200, 180)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.BackgroundTransparency = 1

local ThemeToggle = Instance.new("TextButton", HeaderArea)
ThemeToggle.Size = UDim2.new(0, 35, 0, 35)
ThemeToggle.Position = UDim2.new(0, 170, 0, 0)
ThemeToggle.BackgroundColor3 = Color3.fromRGB(248, 250, 252)
ThemeToggle.Text = "☀️"
ThemeToggle.TextSize = 18
Instance.new("UICorner", ThemeToggle).CornerRadius = UDim.new(0, 10)

local CloseBox = Instance.new("TextButton", HeaderArea)
CloseBox.Size = UDim2.new(0, 35, 0, 35)
CloseBox.Position = UDim2.new(0, 215, 0, 0)
CloseBox.BackgroundColor3 = Color3.fromRGB(248, 250, 252)
CloseBox.Text = "x"
CloseBox.TextColor3 = Color3.fromRGB(120, 200, 180)
CloseBox.Font = Enum.Font.GothamBold
CloseBox.TextSize = 16
Instance.new("UICorner", CloseBox).CornerRadius = UDim.new(0, 10)
CloseBox.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

ThemeToggle.MouseButton1Click:Connect(function()
    isDarkMode = not isDarkMode
    if isDarkMode then
        ThemeToggle.Text = "🌙"
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(30, 32, 35)}):Play()
        TweenService:Create(Sidebar, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(20, 22, 25)}):Play()
        TweenService:Create(SettingBox, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(40, 42, 45)}):Play()
        TweenService:Create(ThemeToggle, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(40, 42, 45)}):Play()
        TweenService:Create(CloseBox, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(40, 42, 45)}):Play()
    else
        ThemeToggle.Text = "☀️"
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        TweenService:Create(Sidebar, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(250, 252, 253)}):Play()
        TweenService:Create(SettingBox, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(248, 250, 252)}):Play()
        TweenService:Create(ThemeToggle, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(248, 250, 252)}):Play()
        TweenService:Create(CloseBox, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(248, 250, 252)}):Play()
    end
end)

Content.Name = "Content"
Content.Parent = MainFrame
Content.Position = UDim2.new(0, 75, 0, 65)
Content.Size = UDim2.new(1, -90, 1, -80)
Content.BackgroundTransparency = 1
Instance.new("UIListLayout", Content).Padding = UDim.new(0, 10)

local function createOption(name, val)
    local F = Instance.new("Frame", Content)
    F.Size = UDim2.new(1, 0, 0, 45) F.BackgroundTransparency = 1
    local L = Instance.new("TextLabel", F)
    L.Text = name L.Size = UDim2.new(1, 0, 0, 15) L.Font = Enum.Font.GothamMedium L.TextSize = 11 L.TextColor3 = Color3.fromRGB(150, 150, 150) L.TextXAlignment = Enum.TextXAlignment.Left L.BackgroundTransparency = 1
    local B = Instance.new("Frame", F)
    B.Position = UDim2.new(0, 0, 0, 20) B.Size = UDim2.new(1, 0, 0, 28) B.BackgroundColor3 = Color3.fromRGB(248, 250, 252) Instance.new("UICorner", B).CornerRadius = UDim.new(0, 8)
    local V = Instance.new("TextLabel", B)
    V.Size = UDim2.new(1, -20, 1, 0) V.Position = UDim2.new(0, 10, 0, 0) V.Text = val V.Font = Enum.Font.Gotham V.TextSize = 10 V.TextColor3 = Color3.fromRGB(180, 180, 180) V.TextXAlignment = Enum.TextXAlignment.Left V.BackgroundTransparency = 1
end

createOption("Stream Mode", "Off")
createOption("Performance Mode", "Normal")
createOption("Accent Color", "Mint")

local drag, dStart, sPos
MainFrame.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = true dStart = i.Position sPos = MainFrame.Position end end)
UIS.InputChanged:Connect(function(i) if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then local delta = i.Position - dStart MainFrame.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + delta.X, sPos.Y.Scale, sPos.Y.Offset + delta.Y) end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end end)
