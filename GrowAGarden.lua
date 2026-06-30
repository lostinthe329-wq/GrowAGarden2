local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- ===== CONFIG =====
local KEY_LINK = "https://www.roblox.com.et/communities/527675320049/masterminds"
local VALID_KEYS = {"yourkey123"} -- you can later replace this with an HTTP check to your API

-- ===== GUI BUILD =====
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GAG2KeySystem"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 420, 0, 230)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -115)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(60, 200, 90)
UIStroke.Thickness = 1.5
UIStroke.Parent = MainFrame

-- Title bar
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "Grow A Garden 2 HUB"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 22
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Parent = MainFrame

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, 0, 0, 20)
SubTitle.Position = UDim2.new(0, 0, 0, 40)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Made by Ducky"
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextSize = 14
SubTitle.TextColor3 = Color3.fromRGB(150, 150, 150)
SubTitle.Parent = MainFrame

-- Key input box
local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.85, 0, 0, 40)
KeyBox.Position = UDim2.new(0.075, 0, 0, 75)
KeyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
KeyBox.PlaceholderText = "Enter your key here..."
KeyBox.Text = ""
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 14
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = MainFrame

local KeyBoxCorner = Instance.new("UICorner")
KeyBoxCorner.CornerRadius = UDim.new(0, 8)
KeyBoxCorner.Parent = KeyBox

-- Status label
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0.85, 0, 0, 20)
StatusLabel.Position = UDim2.new(0.075, 0, 0, 120)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Awaiting key..."
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 13
StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
StatusLabel.Parent = MainFrame

-- Check Key button (left)
local CheckButton = Instance.new("TextButton")
CheckButton.Size = UDim2.new(0.4, 0, 0, 40)
CheckButton.Position = UDim2.new(0.075, 0, 0, 155)
CheckButton.BackgroundColor3 = Color3.fromRGB(45, 160, 80)
CheckButton.Text = "Check Key"
CheckButton.Font = Enum.Font.GothamBold
CheckButton.TextSize = 15
CheckButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckButton.AutoButtonColor = true
CheckButton.Parent = MainFrame

local CheckCorner = Instance.new("UICorner")
CheckCorner.CornerRadius = UDim.new(0, 8)
CheckCorner.Parent = CheckButton

-- Copy Link button (right)
local CopyButton = Instance.new("TextButton")
CopyButton.Size = UDim2.new(0.4, 0, 0, 40)
CopyButton.Position = UDim2.new(0.525, 0, 0, 155)
CopyButton.BackgroundColor3 = Color3.fromRGB(40, 110, 200)
CopyButton.Text = "Copy Link"
CopyButton.Font = Enum.Font.GothamBold
CopyButton.TextSize = 15
CopyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyButton.AutoButtonColor = true
CopyButton.Parent = MainFrame

local CopyCorner = Instance.new("UICorner")
CopyCorner.CornerRadius = UDim.new(0, 8)
CopyCorner.Parent = CopyButton

-- ===== FUNCTIONALITY =====
local function isKeyValid(key)
    for _, validKey in ipairs(VALID_KEYS) do
        if key == validKey then
            return true
        end
    end
    return false
end

CheckButton.MouseButton1Click:Connect(function()
    local enteredKey = KeyBox.Text

    if enteredKey == "" then
        StatusLabel.Text = "Please enter a key."
        StatusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        return
    end

    if isKeyValid(enteredKey) then
        StatusLabel.Text = "Key valid! Loading HUB..."
        StatusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)

        task.wait(1)
        ScreenGui:Destroy()

        -- ===== Load your actual hub script here =====
        -- loadstring(game:HttpGet("YOUR_MAIN_SCRIPT_URL"))()
    else
        StatusLabel.Text = "Invalid key. Try again."
        StatusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
    end
end)

CopyButton.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(KEY_LINK)
        StatusLabel.Text = "Link copied to clipboard!"
        StatusLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    else
        StatusLabel.Text = "Clipboard not supported on this executor."
        StatusLabel.TextColor3 = Color3.fromRGB(255, 150, 100)
    end
end)
