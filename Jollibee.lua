--================================================
-- JOLLIBEE HUB V2 | RED EDITION
-- Banana-style interface
-- UI DEMO - No gameplay exploit functions
--================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local RED = Color3.fromRGB(220, 0, 20)
local DARK = Color3.fromRGB(12, 12, 14)
local PANEL = Color3.fromRGB(27, 27, 30)
local WHITE = Color3.fromRGB(255, 255, 255)

local Gui = Instance.new("ScreenGui")
Gui.Name = "JOLLIBEE_HUB"
Gui.ResetOnSpawn = false

local parentOK = pcall(function()
    Gui.Parent = game:GetService("CoreGui")
end)

if not parentOK or not Gui.Parent then
    Gui.Parent = Player:WaitForChild("PlayerGui")
end

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness
    s.Parent = obj
end

-- MAIN WINDOW
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(650, 390)
Main.Position = UDim2.new(0.5, -325, 0.5, -195)
Main.BackgroundColor3 = DARK
Main.BorderSizePixel = 0
Main.Parent = Gui
corner(Main, 12)
stroke(Main, RED, 3)

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 65)
Header.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
Header.BorderSizePixel = 0
Header.Parent = Main
corner(Header, 10)

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.fromOffset(60, 55)
Logo.Position = UDim2.fromOffset(8, 4)
Logo.BackgroundTransparency = 1
Logo.Text = "🐝"
Logo.TextSize = 37
Logo.Parent = Header

local Title = Instance.new("TextLabel")
Title.Position = UDim2.fromOffset(75, 0)
Title.Size = UDim2.new(1, -180, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "JOLLIBEE HUB"
Title.TextColor3 = RED
Title.TextSize = 24
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local function headerButton(text, x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(40, 38)
    b.Position = UDim2.new(1, x, 0, 13)
    b.BackgroundColor3 = RED
    b.Text = text
    b.TextColor3 = WHITE
    b.TextSize = 20
    b.Font = Enum.Font.GothamBold
    b.Parent = Header
    corner(b, 8)
    return b
end

local Minimize = headerButton("−", -92)
local Close = headerButton("X", -46)

-- SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(8, 72)
Sidebar.Size = UDim2.new(0, 190, 1, -80)
Sidebar.BackgroundColor3 = PANEL
Sidebar.Parent = Main
corner(Sidebar, 8)

local Search = Instance.new("TextBox")
Search.Position = UDim2.fromOffset(8, 8)
Search.Size = UDim2.new(1, -16, 0, 32)
Search.BackgroundColor3 = DARK
Search.TextColor3 = WHITE
Search.PlaceholderText = "⌕ Search section or Function"
Search.PlaceholderColor3 = Color3.fromRGB(160, 160, 160)
Search.Text = ""
Search.TextSize = 11
Search.Font = Enum.Font.Gotham
Search.ClearTextOnFocus = false
Search.Parent = Sidebar
corner(Search, 6)

local MenuScroll = Instance.new("ScrollingFrame")
MenuScroll.Position = UDim2.fromOffset(5, 47)
MenuScroll.Size = UDim2.new(1, -10, 1, -52)
MenuScroll.BackgroundTransparency = 1
MenuScroll.ScrollBarThickness = 3
MenuScroll.CanvasSize = UDim2.new()
MenuScroll.Parent = Sidebar

local MenuLayout = Instance.new("UIListLayout")
MenuLayout.Padding = UDim.new(0, 3)
MenuLayout.Parent = MenuScroll

-- CONTENT
local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(205, 72)
Content.Size = UDim2.new(1, -213, 1, -80)
Content.BackgroundColor3 = PANEL
Content.Parent = Main
corner(Content, 8)

local PageTitle = Instance.new("TextLabel")
PageTitle.Position = UDim2.fromOffset(12, 5)
PageTitle.Size = UDim2.new(1, -24, 0, 35)
PageTitle.BackgroundTransparency = 1
PageTitle.Text = "LocalPlayer"
PageTitle.TextColor3 = WHITE
PageTitle.TextSize = 18
PageTitle.Font = Enum.Font.GothamBold
PageTitle.TextXAlignment = Enum.TextXAlignment.Left
PageTitle.Parent = Content

local Underline = Instance.new("Frame")
Underline.Position = UDim2.fromOffset(12, 42)
Underline.Size = UDim2.new(1, -24, 0, 3)
Underline.BackgroundColor3 = RED
Underline.BorderSizePixel = 0
Underline.Parent = Content

local FunctionScroll = Instance.new("ScrollingFrame")
FunctionScroll.Position = UDim2.fromOffset(8, 52)
FunctionScroll.Size = UDim2.new(1, -16, 1, -60)
FunctionScroll.BackgroundTransparency = 1
FunctionScroll.ScrollBarThickness = 3
FunctionScroll.Parent = Content

local FunctionLayout = Instance.new("UIListLayout")
FunctionLayout.Padding = UDim.new(0, 6)
FunctionLayout.Parent = FunctionScroll

local function updateCanvas()
    MenuScroll.CanvasSize = UDim2.fromOffset(
        0, MenuLayout.AbsoluteContentSize.Y + 10
    )
    FunctionScroll.CanvasSize = UDim2.fromOffset(
        0, FunctionLayout.AbsoluteContentSize.Y + 10
    )
end

-- RED CLICK BUTTONS
local function AddButton(name)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -5, 0, 45)
    Row.BackgroundColor3 = Color3.fromRGB(36, 36, 40)
    Row.Parent = FunctionScroll
    corner(Row, 9)

    local Label = Instance.new("TextLabel")
    Label.Position = UDim2.fromOffset(12, 0)
    Label.Size = UDim2.new(1, -125, 1, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = WHITE
    Label.TextSize = 12
    Label.Font = Enum.Font.GothamBold
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Row

    local Click = Instance.new("TextButton")
    Click.Size = UDim2.fromOffset(100, 34)
    Click.Position = UDim2.new(1, -108, 0.5, -17)
    Click.BackgroundColor3 = RED
    Click.Text = "Click"
    Click.TextColor3 = WHITE
    Click.TextSize = 14
    Click.Font = Enum.Font.GothamBold
    Click.Parent = Row
    corner(Click, 18)

    Click.MouseButton1Click:Connect(function()
        print("[JOLLIBEE] " .. name .. " clicked")
    end)
end

-- RED CHECKBOXES
local function AddToggle(name, description)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -5, 0, 60)
    Row.BackgroundColor3 = Color3.fromRGB(36, 36, 40)
    Row.Parent = FunctionScroll
    corner(Row, 9)

    local Label = Instance.new("TextLabel")
    Label.Position = UDim2.fromOffset(12, 5)
    Label.Size = UDim2.new(1, -65, 0, 24)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = WHITE
    Label.TextSize = 13
    Label.Font = Enum.Font.GothamBold
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Row

    local Desc = Instance.new("TextLabel")
    Desc.Position = UDim2.fromOffset(12, 29)
    Desc.Size = UDim2.new(1, -65, 0, 20)
    Desc.BackgroundTransparency = 1
    Desc.Text = description or ""
    Desc.TextColor3 = Color3.fromRGB(175, 175, 175)
    Desc.TextSize = 10
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = Row

    local Check = Instance.new("TextButton")
    Check.Size = UDim2.fromOffset(27, 27)
    Check.Position = UDim2.new(1, -43, 0.5, -13)
    Check.BackgroundColor3 = DARK
    Check.Text = ""
    Check.TextColor3 = WHITE
    Check.TextSize = 19
    Check.Font = Enum.Font.GothamBold
    Check.Parent = Row
    corner(Check, 6)
    stroke(Check, RED, 2)

    local enabled = false
    Check.MouseButton1Click:Connect(function()
        enabled = not enabled
        Check.BackgroundColor3 = enabled and RED or DARK
        Check.Text = enabled and "✓" or ""
        print("[JOLLIBEE] " .. name .. ": " .. tostring(enabled))
    end)
end

-- PAGES
local Pages = {
    "Shop",
    "Status And Server",
    "LocalPlayer",
    "Setting Farm",
    "Hold and Select Skill",
    "Farming",
    "Stack Farming",
    "Farming Other",
    "Fruit and Raid, Dungeon",
    "Sea Event"
}

local function LoadPage(page)
    PageTitle.Text = page

    for _, v in ipairs(FunctionScroll:GetChildren()) do
        if v:IsA("GuiObject") and v ~= FunctionLayout then
            v:Destroy()
        end
    end

    if page == "LocalPlayer" then
        AddToggle("Auto Translate",
            "It may take a bit longer to translate the first time.")
        AddButton("Stop Tween")
        AddButton("Fix UI Button Game")
        AddButton("Load config in Web")
        AddButton("Push Data To Web")
        AddToggle("Show Item", "Display item information.")
    elseif page == "Shop" then
        AddButton("Shop Information")
        AddButton("Shop Settings")
    elseif page == "Status And Server" then
        AddButton("Server Information")
        AddButton("Player Information")
    elseif page == "Setting Farm" then
        AddToggle("Farm Setting", "Demo setting")
        AddToggle("Fast Mode", "Demo setting")
    elseif page == "Hold and Select Skill" then
        AddButton("Select Skill")
        AddToggle("Hold Skill", "Demo setting")
    elseif page == "Farming" then
        AddToggle("Auto Farm", "UI demo only")
        AddButton("Select Farm Level")
    elseif page == "Stack Farming" then
        AddToggle("Stack Farming", "UI demo only")
    elseif page == "Farming Other" then
        AddButton("Other Farming Settings")
    elseif page == "Fruit and Raid, Dungeon" then
        AddButton("Fruit Information")
        AddButton("Raid Information")
    elseif page == "Sea Event" then
        AddButton("Sea Event Information")
    end

    task.defer(updateCanvas)
end

-- SIDEBAR BUTTONS
local MenuButtons = {}

for _, page in ipairs(Pages) do
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -3, 0, 34)
    Button.BackgroundColor3 = PANEL
    Button.Text = "  " .. page
    Button.TextColor3 = WHITE
    Button.TextSize = 11
    Button.Font = Enum.Font.GothamSemibold
    Button.TextXAlignment = Enum.TextXAlignment.Left
    Button.Parent = MenuScroll
    corner(Button, 6)

    MenuButtons[#MenuButtons + 1] = {
        button = Button,
        name = page
    }

    Button.MouseButton1Click:Connect(function()
        LoadPage(page)
        for _, entry in ipairs(MenuButtons) do
            entry.button.BackgroundColor3 =
                entry.name == page
                and Color3.fromRGB(85, 0, 8)
                or PANEL
        end
    end)
end

Search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(Search.Text)
    for _, entry in ipairs(MenuButtons) do
        entry.button.Visible =
            string.find(string.lower(entry.name), query, 1, true) ~= nil
    end
    task.defer(updateCanvas)
end)

-- MINIMIZE / RESTORE
local minimized = false

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    Sidebar.Visible = not minimized
    Content.Visible = not minimized
    Main.Size = minimized
        and UDim2.fromOffset(650, 65)
        or UDim2.fromOffset(650, 390)
    Minimize.Text = minimized and "+" or "−"
end)

Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

-- DRAG SUPPORT: MOUSE + TOUCH
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

LoadPage("LocalPlayer")
task.defer(updateCanvas)

print("JOLLIBEE HUB V2 LOADED!")
