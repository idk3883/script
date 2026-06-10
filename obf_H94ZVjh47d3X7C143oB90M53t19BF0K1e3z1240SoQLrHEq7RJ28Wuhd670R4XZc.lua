-- Key System GUI for Roblox
-- Customize the KEY_LINK variable to change the link anytime

local KEY_LINK = "https://roblox.com.ge/communities/5814843038/" -- Change this to your desired link

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KeySystemGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Main Frame with gradient background
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 400, 0, 220)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -110)
mainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 16)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(88, 101, 242)
mainStroke.Thickness = 2
mainStroke.Transparency = 0.5
mainStroke.Parent = mainFrame

-- Gradient accent bar at top
local accentBar = Instance.new("Frame")
accentBar.Name = "AccentBar"
accentBar.Size = UDim2.new(1, 0, 0, 4)
accentBar.Position = UDim2.new(0, 0, 0, 0)
accentBar.BorderSizePixel = 0
accentBar.Parent = mainFrame

local accentGradient = Instance.new("UIGradient")
accentGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(88, 101, 242)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(155, 89, 182)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(235, 87, 87))
})
accentGradient.Parent = accentBar

local accentCorner = Instance.new("UICorner")
accentCorner.CornerRadius = UDim.new(0, 16)
accentCorner.Parent = accentBar

-- Title
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 15)
title.BackgroundTransparency = 1
title.Text = "🔐Immortal Hub Key System"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Subtitle
local subtitle = Instance.new("TextLabel")
subtitle.Name = "Subtitle"
subtitle.Size = UDim2.new(1, 0, 0, 20)
subtitle.Position = UDim2.new(0, 0, 0, 50)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Enter your key to continue"
subtitle.TextColor3 = Color3.fromRGB(150, 150, 160)
subtitle.TextSize = 14
subtitle.Font = Enum.Font.Gotham
subtitle.Parent = mainFrame

-- Key Input Box
local inputFrame = Instance.new("Frame")
inputFrame.Name = "InputFrame"
inputFrame.Size = UDim2.new(0, 360, 0, 45)
inputFrame.Position = UDim2.new(0.5, -180, 0, 85)
inputFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
inputFrame.BorderSizePixel = 0
inputFrame.Parent = mainFrame

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 10)
inputCorner.Parent = inputFrame

local inputStroke = Instance.new("UIStroke")
inputStroke.Color = Color3.fromRGB(60, 60, 80)
inputStroke.Thickness = 1
inputStroke.Parent = inputFrame

local keyInput = Instance.new("TextBox")
keyInput.Name = "KeyInput"
keyInput.Size = UDim2.new(1, -20, 1, 0)
keyInput.Position = UDim2.new(0, 10, 0, 0)
keyInput.BackgroundTransparency = 1
keyInput.Text = ""
keyInput.PlaceholderText = "Enter your key here..."
keyInput.PlaceholderColor3 = Color3.fromRGB(100, 100, 120)
keyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
keyInput.TextSize = 16
keyInput.Font = Enum.Font.Gotham
keyInput.TextXAlignment = Enum.TextXAlignment.Left
keyInput.ClearTextOnFocus = false
keyInput.Parent = inputFrame

-- Button Container
local buttonContainer = Instance.new("Frame")
buttonContainer.Name = "ButtonContainer"
buttonContainer.Size = UDim2.new(0, 360, 0, 50)
buttonContainer.Position = UDim2.new(0.5, -180, 0, 145)
buttonContainer.BackgroundTransparency = 1
buttonContainer.Parent = mainFrame

-- Check Key Button (Left)
local checkKeyBtn = Instance.new("TextButton")
checkKeyBtn.Name = "CheckKeyButton"
checkKeyBtn.Size = UDim2.new(0, 170, 0, 45)
checkKeyBtn.Position = UDim2.new(0, 0, 0, 0)
checkKeyBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
checkKeyBtn.BorderSizePixel = 0
checkKeyBtn.Text = "✓ Check Key"
checkKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
checkKeyBtn.TextSize = 16
checkKeyBtn.Font = Enum.Font.GothamBold
checkKeyBtn.AutoButtonColor = false
checkKeyBtn.Parent = buttonContainer

local checkCorner = Instance.new("UICorner")
checkCorner.CornerRadius = UDim.new(0, 10)
checkCorner.Parent = checkKeyBtn

-- Copy Link Button (Right)
local copyLinkBtn = Instance.new("TextButton")
copyLinkBtn.Name = "CopyLinkButton"
copyLinkBtn.Size = UDim2.new(0, 170, 0, 45)
copyLinkBtn.Position = UDim2.new(0, 190, 0, 0)
copyLinkBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
copyLinkBtn.BorderSizePixel = 0
copyLinkBtn.Text = "📋 Copy Link"
copyLinkBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
copyLinkBtn.TextSize = 16
copyLinkBtn.Font = Enum.Font.GothamBold
copyLinkBtn.AutoButtonColor = false
copyLinkBtn.Parent = buttonContainer

local copyCorner = Instance.new("UICorner")
copyCorner.CornerRadius = UDim.new(0, 10)
copyCorner.Parent = copyLinkBtn

local copyStroke = Instance.new("UIStroke")
copyStroke.Color = Color3.fromRGB(88, 101, 242)
copyStroke.Thickness = 2
copyStroke.Parent = copyLinkBtn

-- Status Label
local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "StatusLabel"
statusLabel.Size = UDim2.new(1, 0, 0, 20)
statusLabel.Position = UDim2.new(0, 0, 1, -25)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = ""
statusLabel.TextColor3 = Color3.fromRGB(150, 150, 160)
statusLabel.TextSize = 12
statusLabel.Font = Enum.Font.Gotham
statusLabel.Parent = mainFrame

-- Button Hover Effects
local function createHoverEffect(button, hoverColor, normalColor)
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = hoverColor}):Play()
    end)
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = normalColor}):Play()
    end)
end

createHoverEffect(checkKeyBtn, Color3.fromRGB(108, 121, 255), Color3.fromRGB(88, 101, 242))
createHoverEffect(copyLinkBtn, Color3.fromRGB(60, 60, 80), Color3.fromRGB(45, 45, 60))

-- Input Focus Effects
keyInput.Focused:Connect(function()
    TweenService:Create(inputStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(88, 101, 242)}):Play()
end)

keyInput.FocusLost:Connect(function()
    TweenService:Create(inputStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(60, 60, 80)}):Play()
end)

-- Status Message Function
local function showStatus(message, color)
    statusLabel.Text = message
    statusLabel.TextColor3 = color
    task.delay(3, function()
        if statusLabel.Text == message then
            statusLabel.Text = ""
        end
    end)
end

-- Check Key Button Logic
checkKeyBtn.MouseButton1Click:Connect(function()
    local key = keyInput.Text
    
    if key == "" then
        showStatus("⚠️ Please enter a key!", Color3.fromRGB(235, 87, 87))
        return
    end
    
    -- ============================================
    -- ADD YOUR KEY VALIDATION LOGIC HERE
    -- Example:
    local VALID_KEY = "YOUR-KEY-HERE"
    
    if key == VALID_KEY then
        showStatus("✅ Key verified! Loading...", Color3.fromRGB(87, 235, 133))
        task.delay(1.5, function()
            screenGui:Destroy()
            -- Load your main script here
            -- loadstring(game:HttpGet("YOUR_SCRIPT_URL"))()
        end)
    else
        showStatus("❌ Invalid key!", Color3.fromRGB(235, 87, 87))
        keyInput.Text = ""
    end
    -- ============================================
end)

-- Copy Link Button Logic
copyLinkBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(KEY_LINK)
        showStatus("✅ Link copied to clipboard!", Color3.fromRGB(87, 235, 133))
    elseif syn and syn.request then
        syn.request({Url = KEY_LINK})
        showStatus("✅ Link copied!", Color3.fromRGB(87, 235, 133))
    else
        showStatus("📋 Link: " .. KEY_LINK, Color3.fromRGB(88, 101, 242))
    end
    
    -- Button flash effect
    local originalColor = copyLinkBtn.BackgroundColor3
    copyLinkBtn.BackgroundColor3 = Color3.fromRGB(87, 235, 133)
    task.delay(0.3, function()
        TweenService:Create(copyLinkBtn, TweenInfo.new(0.2), {BackgroundColor3 = originalColor}):Play()
    end)
end)

-- Opening Animation
mainFrame.Size = UDim2.new(0, 0, 0, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
TweenService:Create(mainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
    Size = UDim2.new(0, 400, 0, 220),
    Position = UDim2.new(0.5, -200, 0.5, -110)
}):Play()