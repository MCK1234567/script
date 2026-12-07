--==================================================
-- MCK BSS HUB
--===================================================
-- Services
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlaceId = game.PlaceId
local CurrentJobId = game.JobId
--==================================================
-- BSS HUB
--==================================================
local PlayerGui = Player:WaitForChild("PlayerGui")
for _, oldName in ipairs({ "MCK", "BSS_HUB", "Cx mck tìm sprout", "BSS_SproutHunter" }) do
    local oldGui = PlayerGui:FindFirstChild(oldName)
    if oldGui then
        oldGui:Destroy()
    end
end

local function create(className, props, parent)
    local object = Instance.new(className)
    for key, value in pairs(props) do
        object[key] = value
    end
    object.Parent = parent
    return object
end

local Gui = create("ScreenGui", {
    Name = "BSS_HUB",
    ResetOnSpawn = false,
    DisplayOrder = 50,
    IgnoreGuiInset = false,
}, PlayerGui)

local main = create("Frame", {
    Name = "MainWindow",
    Size = UDim2.fromOffset(590, 420),
    Position = UDim2.new(0.5, -295, 0.5, -210),
    BackgroundColor3 = Color3.fromRGB(17, 24, 39),
    BorderSizePixel = 0,
    Active = true,
}, Gui)
create("UICorner", { CornerRadius = UDim.new(0, 12) }, main)

local top = create("Frame", {
    Name = "TopBar",
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundColor3 = Color3.fromRGB(24, 34, 52),
    BorderSizePixel = 0,
    Active = true,
}, main)
create("UICorner", { CornerRadius = UDim.new(0, 12) }, top)

create("TextLabel", {
    Name = "Title",
    Size = UDim2.new(1, -170, 1, 0),
    Position = UDim2.fromOffset(16, 0),
    BackgroundTransparency = 1,
    Text = "BSS HUB  |  MCK V4.8",
    TextColor3 = Color3.fromRGB(80, 225, 235),
    TextSize = 19,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
}, top)

local Button = create("TextButton", {
    Name = "AutomationStartStop",
    Size = UDim2.fromOffset(88, 34),
    Position = UDim2.new(1, -130, 0, 7),
    Text = "START",
    TextSize = 13,
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(40, 160, 90),
}, top)
create("UICorner", { CornerRadius = UDim.new(0, 8) }, Button)

local close = create("TextButton", {
    Name = "Close",
    Size = UDim2.fromOffset(35, 35),
    Position = UDim2.new(1, -42, 0, 6),
    Text = "X",
    TextSize = 16,
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(180, 55, 65),
}, top)
create("UICorner", { CornerRadius = UDim.new(0, 8) }, close)

local Status = create("TextLabel", {
    Name = "Status",
    Position = UDim2.new(0, 175, 1, -27),
    Size = UDim2.new(1, -185, 0, 20),
    BackgroundTransparency = 1,
    Text = "Status: Idle",
    TextColor3 = Color3.fromRGB(190, 205, 225),
    TextSize = 11,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, main)

local nav = create("Frame", {
    Name = "Navigation",
    Position = UDim2.fromOffset(10, 58),
    Size = UDim2.new(0, 155, 1, -72),
    BackgroundColor3 = Color3.fromRGB(24, 34, 52),
    BorderSizePixel = 0,
}, main)
create("UICorner", { CornerRadius = UDim.new(0, 8) }, nav)
create("UIPadding", {
    PaddingTop = UDim.new(0, 6),
    PaddingBottom = UDim.new(0, 6),
    PaddingLeft = UDim.new(0, 5),
    PaddingRight = UDim.new(0, 5),
}, nav)
create("UIListLayout", {
    Padding = UDim.new(0, 5),
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
}, nav)

local content = create("ScrollingFrame", {
    Name = "PageContent",
    Position = UDim2.fromOffset(175, 58),
    Size = UDim2.new(1, -185, 1, -95),
    BackgroundColor3 = Color3.fromRGB(24, 34, 52),
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, main)
create("UICorner", { CornerRadius = UDim.new(0, 8) }, content)
create("UIPadding", {
    PaddingTop = UDim.new(0, 8),
    PaddingBottom = UDim.new(0, 8),
    PaddingLeft = UDim.new(0, 10),
    PaddingRight = UDim.new(0, 10),
}, content)
create("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, content)

local Actions = Instance.new("BindableEvent")
local HubConfig = {}
local HubToggleControls = {}
local SetAutomationEnabled -- assigned next to the main Start/Stop handler
local SetHubToggle
local StatsDisplayLabel = nil

local function SetStatus(value)
    local newText = "Status: " .. tostring(value)
    if Status.Text ~= newText then
        Status.Text = newText
    end
end

local function clearPage()
    StatsDisplayLabel = nil
    for _, child in ipairs(content:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy()
        end
    end
    content.CanvasPosition = Vector2.zero
end

local function section(name)
    create("TextLabel", {
        Size = UDim2.new(1, -4, 0, 30),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = Color3.fromRGB(80, 225, 235),
        TextSize = 16,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, content)
end

local function infoLabel(name, text, height)
    local label = create("TextLabel", {
        Name = name,
        Size = UDim2.new(1, -4, 0, height or 90),
        BackgroundColor3 = Color3.fromRGB(30, 42, 62),
        Text = text or "",
        TextColor3 = Color3.fromRGB(220, 230, 242),
        TextSize = 12,
        Font = Enum.Font.Code,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
    }, content)
    create("UICorner", { CornerRadius = UDim.new(0, 7) }, label)
    create("UIPadding", {
        PaddingTop = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 9),
        PaddingRight = UDim.new(0, 9),
    }, label)
    return label
end

SetHubToggle = function(name, value, skipCallback)
    local control = HubToggleControls[name]
    if not control then
        HubConfig[name] = value == true
        return false
    end

    control.value = value == true
    HubConfig[name] = control.value
    control.button.Text = name .. " : " .. (control.value and "ON" or "OFF")
    control.button.BackgroundColor3 = control.value
        and Color3.fromRGB(31, 105, 91)
        or Color3.fromRGB(36, 48, 68)

    if not skipCallback and control.callback then
        control.callback(control.value)
    end
    if not skipCallback then
        Actions:Fire(name, control.value)
    end
    return true
end

local function toggle(name, default, callback)
    HubConfig[name] = default == true
    local btn = create("TextButton", {
        Size = UDim2.new(1, -4, 0, 38),
        BackgroundColor3 = default and Color3.fromRGB(31, 105, 91) or Color3.fromRGB(36, 48, 68),
        Text = name .. " : " .. (default and "ON" or "OFF"),
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
    }, content)
    create("UICorner", { CornerRadius = UDim.new(0, 7) }, btn)

    HubToggleControls[name] = { button = btn, value = default == true, callback = callback }
    btn.MouseButton1Click:Connect(function()
        local control = HubToggleControls[name]
        SetHubToggle(name, not control.value, false)
    end)
    return btn
end

local function input(name, default, callback)
    HubConfig[name] = default
    local box = create("TextBox", {
        Size = UDim2.new(1, -4, 0, 38),
        BackgroundColor3 = Color3.fromRGB(36, 48, 68),
        TextColor3 = Color3.new(1, 1, 1),
        PlaceholderColor3 = Color3.fromRGB(150, 160, 175),
        Text = tostring(default or ""),
        PlaceholderText = name,
        TextSize = 12,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, content)
    create("UICorner", { CornerRadius = UDim.new(0, 7) }, box)
    box.FocusLost:Connect(function()
        local value = box.Text
        HubConfig[name] = value
        if callback then
            callback(value)
        end
        -- Never print a Discord webhook URL to the output.
        local safeValue = name == "Discord Webhook"
            and (value == "" and "cleared" or "configured")
            or value
        Actions:Fire(name, safeValue)
    end)
    return box
end

local function action(name, callback)
    local btn = create("TextButton", {
        Size = UDim2.new(1, -4, 0, 38),
        BackgroundColor3 = Color3.fromRGB(25, 125, 145),
        Text = name,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 12,
        Font = Enum.Font.GothamBold,
    }, content)
    create("UICorner", { CornerRadius = UDim.new(0, 7) }, btn)
    btn.MouseButton1Click:Connect(function()
        if callback then
            callback()
        end
        Actions:Fire(name, true)
    end)
    return btn
end

local function FormatStatsForGUI(stats)
    local v = stats.Vicious
    local sp = stats.Sprout
    local b = stats.Bosses
    return string.format(
        "VICIOUS BEE\nBasic: %d | Gifted: %d\n\nSPROUT\nBasic: %d | Rare: %d | Epic: %d\nLegendary: %d | Mythic: %d | Supreme: %d\nMoon: %d | Gummy: %d | Sticker: %d\nFestive: %d | Debug: %d\n\nBOSSES\nWindy: %d | Mondo: %d\nKing Beetle: %d | Tunnel Bear: %d\nCoconut Crab: %d",
        v.Basic, v.Gifted,
        sp.Basic, sp.Rare, sp.Epic,
        sp.Legendary, sp.Mythic, sp.Supreme,
        sp.Moon, sp.Gummy, sp.Sticker,
        sp.Festive, sp.Debug,
        b.WindyBee, b.MondoChick,
        b.KingBeetle, b.TunnelBear, b.CoconutCrab
    )
end

local function UpdateStatsDisplay()
    if not StatsDisplayLabel or not StatsDisplayLabel.Parent then
        return
    end
    local stats = MCKWebhook.GetStats()
    StatsDisplayLabel.Text = "SESSION\n" .. FormatStatsForGUI(stats.Session)
        .. "\n\nLIFETIME\n" .. FormatStatsForGUI(stats.Lifetime)
end

local pages = {}
local pageOrder = {
    "Vicious Bee",
    "Sprout Hop",
    "Windy & Mondo",
    "Boss Hunter",
    "Auto Planters",
    "Anti-Lag",
    "Statistics",
}

pages["Vicious Bee"] = function()
    section("VICIOUS BEE HOPPER")
    toggle("Vicious Hopper", false)
    toggle("Require Gifted", true)
    input("Minimum Bee Level", "15")
    toggle("Alt Account Sync", false)
    input("Account Group", "Main")
    action("Start Vicious Search", function()
        SetStatus("Vicious Bee page controls are UI-only in this build")
    end)
end

pages["Sprout Hop"] = function()
    section("SPROUT HOP")
    toggle("Sprout Hopper", Config.Enabled, function(enabled)
        if SetAutomationEnabled then
            SetAutomationEnabled(enabled)
        end
    end)
    input("Minimum Rarity", "Rare")
    input("Allowed Fields", "Pine Tree, Cactus")
    toggle("Auto Server Hop", Config.AutoServerHop ~= false, function(enabled)
        Config.AutoServerHop = enabled
    end)
    action("Start Sprout Search", function()
        if SetAutomationEnabled then
            SetAutomationEnabled(true)
        end
    end)
    infoLabel("SproutInfo",
        "This page controls the existing MCK Sprout Hunter.\nThe rarity and allowed-field text boxes are currently settings placeholders; the active core uses Config.AllowedSproutTypes and detected FlowerZones.",
        74)
end

pages["Windy & Mondo"] = function()
    section("WINDY BEE")
    toggle("Windy Bee Detector", false)
    toggle("Windy Server Hop", false)
    section("MONDO CHICK")
    toggle("Mondo Detector", false)
    toggle("Mondo Notification", true)
    infoLabel("WindyMondoInfo",
        "Windy Bee and Mondo detection controls are UI placeholders. No verified detector events are connected in this build.",
        56)
end

pages["Boss Hunter"] = function()
    section("BOSS HUNTER")
    toggle("King Beetle", false)
    toggle("Tunnel Bear", false)
    toggle("Coconut Crab", false)
    toggle("Boss Notifications", true)
    infoLabel("BossInfo",
        "Boss toggles are UI placeholders. Webhook counters are available through the tracker API, but need verified game kill events to update automatically.",
        56)
end

pages["Auto Planters"] = function()
    section("AUTO PLANTERS")
    toggle("Auto Place", false)
    toggle("Auto Harvest", false)
    input("Planter Type", "Any")
    input("Target Field", "Pine Tree")
    infoLabel("PlanterInfo",
        "Planter controls are UI placeholders; planter placement and harvesting are not implemented in this MCK build.",
        56)
end

pages["Anti-Lag"] = function()
    section("PERFORMANCE")
    toggle("Anti-Lag", false)
    toggle("Reduce Graphics", false)
    toggle("Reduce Effects", false)
    toggle("Fast Tween", false)
    input("Tween Speed", tostring(Config.Speed or 60))
    infoLabel("PerformanceInfo",
        "The existing MCK core includes scan throttling and cached field/token metadata. These extra switches are UI settings only and do not change rendering in this build.",
        62)
end

pages["Statistics"] = function()
    section("SESSION + LIFETIME STATISTICS")
    StatsDisplayLabel = infoLabel("StatsSummary", "Loading statistics...", 250)
    toggle("Stats Tracking", Config.WebhookStatsEnabled ~= false, function(enabled)
        Config.WebhookStatsEnabled = enabled
    end)
    toggle("Discord Reporting", Config.WebhookAutoStart == true, function(enabled)
        Config.WebhookAutoStart = enabled
    end)
    input("Report Interval (minutes)",
        tostring(math.max(1, math.floor((tonumber(Config.WebhookSendInterval) or 600) / 60))), function(value)
            local minutes = tonumber(value)
            if not minutes or minutes < 1 or minutes > 1440 then
                SetStatus("Report interval must be 1-1440 minutes")
                return
            end
            Config.WebhookSendInterval = math.floor(minutes * 60)
            SetStatus("Webhook interval set to " .. tostring(minutes) .. " minute(s)")
        end)
    input("Discord Webhook", (Config.WebhookURL ~= "YOUR_DISCORD_WEBHOOK_URL" and Config.WebhookURL or ""),
        function(value)
            MCKWebhook.SetWebhookURL(value)
            SetStatus(value == "" and "Webhook URL cleared" or "Webhook URL configured")
        end)
    action("Send Test Report", function()
        local ok = SendWebhookReport()
        SetStatus(ok and "Webhook report sent" or "Webhook report failed - check URL and HTTP API")
    end)
    action("Refresh Statistics", UpdateStatsDisplay)
    UpdateStatsDisplay()
end

local activePage = nil
local function showPage(name)
    local render = pages[name]
    if not render then
        return
    end
    activePage = name
    clearPage()
    render()
    for _, child in ipairs(nav:GetChildren()) do
        if child:IsA("TextButton") then
            child.BackgroundColor3 = child.Name == ("Page_" .. name)
                and Color3.fromRGB(25, 125, 145)
                or Color3.fromRGB(36, 48, 68)
        end
    end
end

for index, name in ipairs(pageOrder) do
    local btn = create("TextButton", {
        Name = "Page_" .. name,
        LayoutOrder = index,
        Size = UDim2.new(1, -4, 0, 38),
        BackgroundColor3 = Color3.fromRGB(36, 48, 68),
        Text = name,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
    }, nav)
    create("UICorner", { CornerRadius = UDim.new(0, 7) }, btn)
    btn.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

-- Drag the hub from its title bar; supports mouse and touch.
local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil
top.InputBegan:Connect(function(inputObject)
    if inputObject.UserInputType == Enum.UserInputType.MouseButton1
        or inputObject.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = inputObject.Position
        startPos = main.Position
        if inputObject.UserInputType == Enum.UserInputType.Touch then
            dragInput = inputObject
        end
    end
end)
top.InputChanged:Connect(function(inputObject)
    if inputObject.UserInputType == Enum.UserInputType.MouseMovement
        or inputObject.UserInputType == Enum.UserInputType.Touch then
        dragInput = inputObject
    end
end)
UserInputService.InputChanged:Connect(function(inputObject)
    if dragging and dragStart and startPos
        and (inputObject.UserInputType == Enum.UserInputType.MouseMovement or inputObject == dragInput) then
        local delta = inputObject.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)
UserInputService.InputEnded:Connect(function(inputObject)
    if inputObject.UserInputType == Enum.UserInputType.MouseButton1
        or inputObject == dragInput then
        dragging = false
        dragInput = nil
        dragStart = nil
        startPos = nil
    end
end)

close.MouseButton1Click:Connect(function()
    if SetAutomationEnabled then
        SetAutomationEnabled(false)
    else
        Config.Enabled = false
    end
    Gui:Destroy()
end)

Actions.Event:Connect(function(name, value)
    if name == "Discord Webhook" then
        print("[BSS HUB] Discord Webhook", value)
    else
        print("[BSS HUB]", name, value)
    end
end)

-- Start with the Statistics page so the webhook controls are immediately visible.
showPage("Statistics")

task.spawn(function()
    while Gui.Parent do
        if activePage == "Statistics" then
            UpdateStatsDisplay()
        end
        task.wait(2)
    end
end)
