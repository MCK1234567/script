--==================================================
-- MCK BSS HUB
--===================================================
--Khai báo roblox
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Player = Players.LocalPlayer
if not Player then
    warn("[MCK] LocalPlayer is unavailable.")
    return
end

local PlayerGui = Player:WaitForChild("PlayerGui")
local oldGui = PlayerGui:FindFirstChild("BSS_HUB")
if oldGui then oldGui:Destroy() end

local function create(className, props, parent)
    local object = Instance.new(className)
    for key, value in pairs(props or {}) do
        object[key] = value
    end
    object.Parent = parent
    return object
end
--base gui
local COLORS = {
    Main = Color3.fromRGB(17, 24, 39),
    Panel = Color3.fromRGB(24, 34, 52),
    Item = Color3.fromRGB(36, 48, 68),
    Accent = Color3.fromRGB(80, 225, 235),
    Selected = Color3.fromRGB(25, 125, 145),
    Text = Color3.fromRGB(235, 242, 250),
    Muted = Color3.fromRGB(190, 205, 225),
    Green = Color3.fromRGB(40, 160, 90),
    Red = Color3.fromRGB(180, 55, 65),
}

local Gui = create("ScreenGui", {
    Name = "BSS_HUB",
    ResetOnSpawn = false,
    DisplayOrder = 50,
    IgnoreGuiInset = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, PlayerGui)

local main = create("Frame", {
    Name = "MainWindow",
    Size = UDim2.fromOffset(590, 420),
    Position = UDim2.new(0.5, -295, 0.5, -210),
    BackgroundColor3 = COLORS.Main,
    BorderSizePixel = 0,
    Active = true,
}, Gui)
create("UICorner", {CornerRadius = UDim.new(0, 12)}, main)

local top = create("Frame", {
    Name = "TopBar",
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundColor3 = COLORS.Panel,
    BorderSizePixel = 0,
    Active = true,
}, main)
create("UICorner", {CornerRadius = UDim.new(0, 12)}, top)

create("TextLabel", {
    Name = "Title",
    Size = UDim2.new(1, -220, 1, 0),
    Position = UDim2.fromOffset(16, 0),
    BackgroundTransparency = 1,
    Text = "MCK HUB",
    TextColor3 = COLORS.Accent,
    TextSize = 19,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
}, top)

local startButton = create("TextButton", {
    Name = "AutomationStartStop",
    Size = UDim2.fromOffset(78, 34),
    Position = UDim2.new(1, -166, 0, 7),
    Text = "START",
    TextSize = 12,
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = COLORS.Green,
}, top)
create("UICorner", {CornerRadius = UDim.new(0, 8)}, startButton)

local minimizeButton = create("TextButton", {
    Name = "Minimize",
    Size = UDim2.fromOffset(34, 34),
    Position = UDim2.new(1, -80, 0, 7),
    Text = "—",
    TextSize = 18,
