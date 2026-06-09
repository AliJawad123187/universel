-- ============================================================
--   KEY SYSTEM GUI  |  Edit the two lines below to customize
-- ============================================================
 
local VALID_KEY = "MYKEY-2024"                       -- << YOUR KEY HERE
local KEY_LINK  = "https://roblox.com.bz/communities/6382686415/" -- << YOUR LINK HERE
 
-- ============================================================
--   Services
-- ============================================================
local Players        = game:GetService("Players")
local TweenService   = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
 
local player     = Players.LocalPlayer
local playerGui  = player:WaitForChild("PlayerGui")
 
-- ============================================================
--   Screen GUI
-- ============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name            = "KeySystemGUI"
ScreenGui.ResetOnSpawn    = false
ScreenGui.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent          = playerGui
 
-- ============================================================
--   Blur background overlay
-- ============================================================
local Overlay = Instance.new("Frame")
Overlay.Name              = "Overlay"
Overlay.Size              = UDim2.new(1, 0, 1, 0)
Overlay.BackgroundColor3  = Color3.fromRGB(5, 5, 18)
Overlay.BackgroundTransparency = 0.35
Overlay.BorderSizePixel   = 0
Overlay.ZIndex            = 1
Overlay.Parent            = ScreenGui
 
-- ============================================================
--   Main Window
-- ============================================================
local Window = Instance.new("Frame")
Window.Name               = "Window"
Window.Size               = UDim2.new(0, 420, 0, 280)
Window.Position           = UDim2.new(0.5, -210, 0.5, -140)
Window.BackgroundColor3   = Color3.fromRGB(13, 13, 20)
Window.BorderSizePixel    = 0
Window.ZIndex             = 2
Window.Parent             = ScreenGui
 
local WinCorner = Instance.new("UICorner")
WinCorner.CornerRadius = UDim.new(0, 12)
WinCorner.Parent = Window
 
local WinStroke = Instance.new("UIStroke")
WinStroke.Color     = Color3.fromRGB(42, 42, 62)
WinStroke.Thickness = 1
WinStroke.Parent    = Window
 
-- ============================================================
--   Title Bar
-- ============================================================
local TitleBar = Instance.new("Frame")
TitleBar.Name              = "TitleBar"
TitleBar.Size              = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundColor3  = Color3.fromRGB(17, 17, 32)
TitleBar.BorderSizePixel   = 0
TitleBar.ZIndex            = 3
TitleBar.Parent            = Window
 
local TitleBarCorner = Instance.new("UICorner")
TitleBarCorner.CornerRadius = UDim.new(0, 12)
TitleBarCorner.Parent = TitleBar
 
-- Bottom cover to square off title bar bottom edge
local TitleBarFix = Instance.new("Frame")
TitleBarFix.Size             = UDim2.new(1, 0, 0, 12)
TitleBarFix.Position         = UDim2.new(0, 0, 1, -12)
TitleBarFix.BackgroundColor3 = Color3.fromRGB(17, 17, 32)
TitleBarFix.BorderSizePixel  = 0
TitleBarFix.ZIndex           = 3
TitleBarFix.Parent           = TitleBar
 
local TitleBarStroke = Instance.new("UIStroke")
TitleBarStroke.Color     = Color3.fromRGB(42, 42, 62)
TitleBarStroke.Thickness = 1
TitleBarStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
TitleBarStroke.Parent    = TitleBar
 
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Text              = "✦  KEY SYSTEM  ✦"
TitleLabel.Size              = UDim2.new(1, 0, 1, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.TextColor3        = Color3.fromRGB(167, 139, 250)
TitleLabel.Font              = Enum.Font.GothamBold
TitleLabel.TextSize          = 13
TitleLabel.LetterSpacing     = 3
TitleLabel.ZIndex            = 4
TitleLabel.Parent            = TitleBar
 
-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Text              = "✕"
CloseBtn.Size              = UDim2.new(0, 28, 0, 28)
CloseBtn.Position          = UDim2.new(1, -34, 0.5, -14)
CloseBtn.BackgroundColor3  = Color3.fromRGB(255, 95, 87)
CloseBtn.TextColor3        = Color3.fromRGB(255, 255, 255)
CloseBtn.Font              = Enum.Font.GothamBold
CloseBtn.TextSize          = 11
CloseBtn.BorderSizePixel   = 0
CloseBtn.ZIndex            = 5
CloseBtn.Parent            = TitleBar
 
local CloseBtnCorner = Instance.new("UICorner")
CloseBtnCorner.CornerRadius = UDim.new(0, 6)
CloseBtnCorner.Parent = CloseBtn
 
-- ============================================================
--   Body content
-- ============================================================
local Body = Instance.new("Frame")
Body.Name              = "Body"
Body.Size              = UDim2.new(1, -32, 1, -56)
Body.Position          = UDim2.new(0, 16, 0, 48)
Body.BackgroundTransparency = 1
Body.ZIndex            = 3
Body.Parent            = Window
 
-- Header label
local HeaderLabel = Instance.new("TextLabel")
HeaderLabel.Text         = "✦  VERIFIED ACCESS  ✦"
HeaderLabel.Size         = UDim2.new(1, 0, 0, 24)
HeaderLabel.Position     = UDim2.new(0, 0, 0, 0)
HeaderLabel.BackgroundTransparency = 1
HeaderLabel.TextColor3   = Color3.fromRGB(226, 217, 255)
HeaderLabel.Font         = Enum.Font.GothamBold
HeaderLabel.TextSize     = 16
HeaderLabel.ZIndex       = 4
HeaderLabel.Parent       = Body
 
local SubLabel = Instance.new("TextLabel")
SubLabel.Text         = "Enter your key to unlock the script"
SubLabel.Size         = UDim2.new(1, 0, 0, 18)
SubLabel.Position     = UDim2.new(0, 0, 0, 26)
SubLabel.BackgroundTransparency = 1
SubLabel.TextColor3   = Color3.fromRGB(85, 85, 112)
SubLabel.Font         = Enum.Font.Gotham
SubLabel.TextSize     = 11
SubLabel.ZIndex       = 4
SubLabel.Parent       = Body
 
-- Divider
local Divider = Instance.new("Frame")
Divider.Size             = UDim2.new(1, 0, 0, 1)
Divider.Position         = UDim2.new(0, 0, 0, 52)
Divider.BackgroundColor3 = Color3.fromRGB(30, 30, 48)
Divider.BorderSizePixel  = 0
Divider.ZIndex           = 4
Divider.Parent           = Body
 
-- ============================================================
--   Key Input Box
-- ============================================================
local InputBox = Instance.new("Frame")
InputBox.Name            = "InputBox"
InputBox.Size            = UDim2.new(1, 0, 0, 40)
InputBox.Position        = UDim2.new(0, 0, 0, 64)
InputBox.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
InputBox.BorderSizePixel = 0
InputBox.ZIndex          = 4
InputBox.Parent          = Body
 
local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 8)
InputCorner.Parent = InputBox
 
local InputStroke = Instance.new("UIStroke")
InputStroke.Color     = Color3.fromRGB(42, 42, 62)
InputStroke.Thickness = 1
InputStroke.Parent    = InputBox
 
local KeyIcon = Instance.new("TextLabel")
KeyIcon.Text         = "🔑"
KeyIcon.Size         = UDim2.new(0, 30, 1, 0)
KeyIcon.Position     = UDim2.new(0, 8, 0, 0)
KeyIcon.BackgroundTransparency = 1
KeyIcon.TextSize     = 14
KeyIcon.ZIndex       = 5
KeyIcon.Parent       = InputBox
 
local KeyInput = Instance.new("TextBox")
KeyInput.PlaceholderText    = "Paste your key here..."
KeyInput.Text               = ""
KeyInput.Size               = UDim2.new(1, -44, 1, 0)
KeyInput.Position           = UDim2.new(0, 38, 0, 0)
KeyInput.BackgroundTransparency = 1
KeyInput.TextColor3         = Color3.fromRGB(196, 181, 253)
KeyInput.PlaceholderColor3  = Color3.fromRGB(51, 51, 80)
KeyInput.Font               = Enum.Font.Code
KeyInput.TextSize           = 13
KeyInput.TextXAlignment     = Enum.TextXAlignment.Left
KeyInput.ClearTextOnFocus   = false
KeyInput.ZIndex             = 5
KeyInput.Parent             = InputBox
 
-- Focus glow effect on input
KeyInput.Focused:Connect(function()
    TweenService:Create(InputStroke, TweenInfo.new(0.2), {
        Color = Color3.fromRGB(109, 40, 217)
    }):Play()
end)
KeyInput.FocusLost:Connect(function()
    TweenService:Create(InputStroke, TweenInfo.new(0.2), {
        Color = Color3.fromRGB(42, 42, 62)
    }):Play()
end)
 
-- ============================================================
--   Buttons
-- ============================================================
-- Check Key Button (left)
local CheckBtn = Instance.new("TextButton")
CheckBtn.Text              = "🛡  CHECK KEY"
CheckBtn.Size              = UDim2.new(0.48, 0, 0, 38)
CheckBtn.Position          = UDim2.new(0, 0, 0, 116)
CheckBtn.BackgroundColor3  = Color3.fromRGB(76, 29, 149)
CheckBtn.TextColor3        = Color3.fromRGB(233, 213, 255)
CheckBtn.Font              = Enum.Font.GothamBold
CheckBtn.TextSize          = 12
CheckBtn.BorderSizePixel   = 0
CheckBtn.ZIndex            = 4
CheckBtn.Parent            = Body
 
local CheckCorner = Instance.new("UICorner")
CheckCorner.CornerRadius = UDim.new(0, 8)
CheckCorner.Parent = CheckBtn
 
local CheckStroke = Instance.new("UIStroke")
CheckStroke.Color     = Color3.fromRGB(109, 40, 217)
CheckStroke.Thickness = 1
CheckStroke.Parent    = CheckBtn
 
-- Copy Link Button (right)
local CopyBtn = Instance.new("TextButton")
CopyBtn.Text              = "🔗  COPY LINK"
CopyBtn.Size              = UDim2.new(0.48, 0, 0, 38)
CopyBtn.Position          = UDim2.new(0.52, 0, 0, 116)
CopyBtn.BackgroundColor3  = Color3.fromRGB(30, 27, 75)
CopyBtn.TextColor3        = Color3.fromRGB(165, 180, 252)
CopyBtn.Font              = Enum.Font.GothamBold
CopyBtn.TextSize          = 12
CopyBtn.BorderSizePixel   = 0
CopyBtn.ZIndex            = 4
CopyBtn.Parent            = Body
 
local CopyCorner = Instance.new("UICorner")
CopyCorner.CornerRadius = UDim.new(0, 8)
CopyCorner.Parent = CopyBtn
 
local CopyStroke = Instance.new("UIStroke")
CopyStroke.Color     = Color3.fromRGB(55, 48, 163)
CopyStroke.Thickness = 1
CopyStroke.Parent    = CopyBtn
 
-- ============================================================
--   Status Bar
-- ============================================================
local StatusBar = Instance.new("Frame")
StatusBar.Size             = UDim2.new(1, 0, 0, 32)
StatusBar.Position         = UDim2.new(0, 0, 0, 166)
StatusBar.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
StatusBar.BorderSizePixel  = 0
StatusBar.ZIndex           = 4
StatusBar.Parent           = Body
 
local StatusBarCorner = Instance.new("UICorner")
StatusBarCorner.CornerRadius = UDim.new(0, 6)
StatusBarCorner.Parent = StatusBar
 
local StatusBarStroke = Instance.new("UIStroke")
StatusBarStroke.Color     = Color3.fromRGB(30, 30, 48)
StatusBarStroke.Thickness = 1
StatusBarStroke.Parent    = StatusBar
 
local StatusDot = Instance.new("Frame")
StatusDot.Size             = UDim2.new(0, 8, 0, 8)
StatusDot.Position         = UDim2.new(0, 12, 0.5, -4)
StatusDot.BackgroundColor3 = Color3.fromRGB(74, 222, 128)
StatusDot.BorderSizePixel  = 0
StatusDot.ZIndex           = 5
StatusDot.Parent           = StatusBar
 
local StatusDotCorner = Instance.new("UICorner")
StatusDotCorner.CornerRadius = UDim.new(1, 0)
StatusDotCorner.Parent = StatusDot
 
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Text         = "Awaiting key — not verified"
StatusLabel.Size         = UDim2.new(1, -30, 1, 0)
StatusLabel.Position     = UDim2.new(0, 28, 0, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.TextColor3   = Color3.fromRGB(85, 85, 112)
StatusLabel.Font         = Enum.Font.Gotham
StatusLabel.TextSize     = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.ZIndex       = 5
StatusLabel.Parent       = StatusBar
 
-- ============================================================
--   Toast Notification
-- ============================================================
local Toast = Instance.new("Frame")
Toast.Name             = "Toast"
Toast.Size             = UDim2.new(0, 200, 0, 32)
Toast.Position         = UDim2.new(0.5, -100, 1, -48)
Toast.BackgroundColor3 = Color3.fromRGB(30, 27, 75)
Toast.BorderSizePixel  = 0
Toast.BackgroundTransparency = 1
Toast.ZIndex           = 6
Toast.Parent           = Window
 
local ToastCorner = Instance.new("UICorner")
ToastCorner.CornerRadius = UDim.new(0, 6)
ToastCorner.Parent = Toast
 
local ToastStroke = Instance.new("UIStroke")
ToastStroke.Color     = Color3.fromRGB(55, 48, 163)
ToastStroke.Thickness = 1
ToastStroke.Parent    = Toast
 
local ToastLabel = Instance.new("TextLabel")
ToastLabel.Text      = ""
ToastLabel.Size      = UDim2.new(1, 0, 1, 0)
ToastLabel.BackgroundTransparency = 1
ToastLabel.TextColor3 = Color3.fromRGB(165, 180, 252)
ToastLabel.Font      = Enum.Font.Gotham
ToastLabel.TextSize  = 12
ToastLabel.ZIndex    = 7
ToastLabel.Parent    = Toast
 
-- ============================================================
--   Helper: Show Toast
-- ============================================================
local function showToast(message)
    ToastLabel.Text = message
    TweenService:Create(Toast, TweenInfo.new(0.25), {BackgroundTransparency = 0}):Play()
    task.delay(2, function()
        TweenService:Create(Toast, TweenInfo.new(0.4), {BackgroundTransparency = 1}):Play()
    end)
end
 
-- ============================================================
--   Helper: Button hover effects
-- ============================================================
local function addHover(btn, normalColor, hoverColor)
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = hoverColor}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = normalColor}):Play()
    end)
    btn.MouseButton1Down:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.08), {BackgroundColor3 = normalColor}):Play()
    end)
end
 
addHover(CheckBtn,
    Color3.fromRGB(76, 29, 149),
    Color3.fromRGB(109, 40, 217)
)
addHover(CopyBtn,
    Color3.fromRGB(30, 27, 75),
    Color3.fromRGB(49, 46, 129)
)
 
-- ============================================================
--   Check Key Logic
-- ============================================================
CheckBtn.MouseButton1Click:Connect(function()
    local entered = KeyInput.Text:gsub("%s+", "")
 
    if entered == "" then
        showToast("⚠  Please enter a key first")
        return
    end
 
    if entered == VALID_KEY then
        StatusDot.BackgroundColor3  = Color3.fromRGB(74, 222, 128)
        StatusLabel.TextColor3      = Color3.fromRGB(74, 222, 128)
        StatusLabel.Text            = "Key valid — access granted  ✦"
        showToast("✓  Key accepted!")
 
        -- Fade out GUI after a short delay and run your script
        task.delay(1.2, function()
            TweenService:Create(ScreenGui, TweenInfo.new(0.6), {}):Play()
            task.delay(0.7, function()
                ScreenGui:Destroy()
                -- ↓ Put your actual script / loadstring here
                -- loadstring(game:HttpGet("YOUR_SCRIPT_URL"))()
            end)
        end)
    else
        StatusDot.BackgroundColor3  = Color3.fromRGB(248, 113, 113)
        StatusLabel.TextColor3      = Color3.fromRGB(248, 113, 113)
        StatusLabel.Text            = "Invalid key — access denied"
        showToast("✗  Invalid key")
 
        TweenService:Create(InputStroke, TweenInfo.new(0.15), {
            Color = Color3.fromRGB(248, 113, 113)
        }):Play()
        task.delay(1, function()
            TweenService:Create(InputStroke, TweenInfo.new(0.3), {
                Color = Color3.fromRGB(42, 42, 62)
            }):Play()
        end)
    end
end)
 
-- ============================================================
--   Copy Link Logic
-- ============================================================
CopyBtn.MouseButton1Click:Connect(function()
    setclipboard(KEY_LINK)
    showToast("🔗  Link copied!")
    CopyBtn.Text = "✓  COPIED!"
    task.delay(1.5, function()
        CopyBtn.Text = "🔗  COPY LINK"
    end)
end)
 
-- ============================================================
--   Close Button
-- ============================================================
CloseBtn.MouseButton1Click:Connect(function()
    TweenService:Create(Window, TweenInfo.new(0.3), {
        Position = UDim2.new(0.5, -210, 0.5, -120),
        Size     = UDim2.new(0, 0, 0, 0)
    }):Play()
    task.delay(0.35, function()
        ScreenGui:Destroy()
    end)
end)
 
-- ============================================================
--   Drag to move
-- ============================================================
local dragging, dragStart, startPos = false, nil, nil
 
TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging  = true
        dragStart = input.Position
        startPos  = Window.Position
    end
end)
 
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Window.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)
 
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
 
-- ============================================================
--   Entrance animation
-- ============================================================
Window.Position = UDim2.new(0.5, -210, 0.5, -160)
Window.BackgroundTransparency = 1
TweenService:Create(Window, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
    Position = UDim2.new(0.5, -210, 0.5, -140),
    BackgroundTransparency = 0
}):Play()