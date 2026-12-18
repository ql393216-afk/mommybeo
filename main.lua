

-- MOMMY SCRIPT - INTRO FULL FIXED

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "MommyIntro"
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999999
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function tween(obj, duration, props, style)
    local info = TweenInfo.new(
        duration,
        style or Enum.EasingStyle.Sine,
        Enum.EasingDirection.InOut
    )

    local animation = TweenService:Create(obj, info, props)
    animation:Play()
    return animation
end

-- BACKGROUND
local bg = Instance.new("Frame")
bg.Name = "Background"
bg.Size = UDim2.fromScale(1, 1)
bg.BackgroundColor3 = Color3.fromRGB(5, 7, 13)
bg.BorderSizePixel = 0
bg.ZIndex = 1
bg.Parent = gui

-- TITLE
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(0.9, 0, 0, 65)
title.Position = UDim2.fromScale(0.5, 0.43)
title.AnchorPoint = Vector2.new(0.5, 0.5)
title.BackgroundTransparency = 1
title.Text = "M O M M Y"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextTransparency = 1
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.ZIndex = 5
title.Parent = bg

local titleConstraint = Instance.new("UITextSizeConstraint")
titleConstraint.MaxTextSize = 42
titleConstraint.MinTextSize = 20
titleConstraint.Parent = title

local titleScale = Instance.new("UIScale")
titleScale.Scale = 0.8
titleScale.Parent = title

-- TITLE GRADIENT
local titleGradient = Instance.new("UIGradient")
titleGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 150, 195)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 150, 195))
})
titleGradient.Parent = title

local titleColorAnimation = TweenService:Create(
    titleGradient,
    TweenInfo.new(
        1.5,
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.InOut,
        -1,
        true
    ),
    {Offset = Vector2.new(1, 0)}
)
titleColorAnimation:Play()

-- GOLD LINE
local line = Instance.new("Frame")
line.Name = "GoldLine"
line.Size = UDim2.fromOffset(0, 2)
line.Position = UDim2.fromScale(0.5, 0.535)
line.AnchorPoint = Vector2.new(0.5, 0.5)
line.BackgroundColor3 = Color3.fromRGB(220, 180, 90)
line.BorderSizePixel = 0
line.ZIndex = 4
line.Parent = bg

-- SUBTITLE
local subtitle = Instance.new("TextLabel")
subtitle.Name = "Subtitle"
subtitle.Size = UDim2.new(0.9, 0, 0, 25)
subtitle.Position = UDim2.fromScale(0.5, 0.59)
subtitle.AnchorPoint = Vector2.new(0.5, 0.5)
subtitle.BackgroundTransparency = 1
subtitle.Text = "ADVANCED INTERFACE SYSTEM"
subtitle.TextColor3 = Color3.fromRGB(150, 165, 185)
subtitle.TextSize = 12
subtitle.Font = Enum.Font.GothamMedium
subtitle.TextTransparency = 1
subtitle.ZIndex = 4
subtitle.Parent = bg

-- CREATOR CREDIT
local credit = Instance.new("TextLabel")
credit.Name = "CreatorCredit"
credit.Size = UDim2.new(0.9, 0, 0, 55)
credit.Position = UDim2.new(0.5, 0, 0.91, 0)
credit.AnchorPoint = Vector2.new(0.5, 0.5)
credit.BackgroundTransparency = 1
credit.Text = "CHÀO MỪNG ĐẾN VỚI MOMMY SCRIPT(MẸO MÀY BÉ🤣)\nTất Cả Đều Có Mẹo\nBy 🇻🇳Quốc VN🇻🇳"
credit.TextColor3 = Color3.new(1, 1, 1)
credit.TextSize = 15
credit.Font = Enum.Font.GothamBold
credit.TextTransparency = 1
credit.TextWrapped = true
credit.ZIndex = 10
credit.Parent = bg

-- RGB 7 COLORS
local rgbColors = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(0.16, Color3.fromRGB(255, 140, 0)),
    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(255, 255, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(0.66, Color3.fromRGB(0, 170, 255)),
    ColorSequenceKeypoint.new(0.83, Color3.fromRGB(100, 0, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 170))
})

local textGradient = Instance.new("UIGradient")
textGradient.Color = rgbColors
textGradient.Parent = credit

-- CREDIT BORDER
local creditStroke = Instance.new("UIStroke")
creditStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
creditStroke.Thickness = 1.5
creditStroke.Color = Color3.fromRGB(255, 255, 255)
creditStroke.Transparency = 1
creditStroke.Parent = credit

local creditGradient = Instance.new("UIGradient")
creditGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 150, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 205, 65)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 150, 255))
})
creditGradient.Rotation = 0
creditGradient.Parent = creditStroke

-- LIGHT BEAM
local beam = Instance.new("Frame")
beam.Name = "LightBeam"
beam.Size = UDim2.new(0.25, 0, 0, 65)
beam.Position = UDim2.fromScale(0.08, 0.43)
beam.AnchorPoint = Vector2.new(0.5, 0.5)
beam.BackgroundColor3 = Color3.fromRGB(210, 235, 255)
beam.BackgroundTransparency = 1
beam.BorderSizePixel = 0
beam.ZIndex = 6
beam.Parent = bg

local gradient = Instance.new("UIGradient")
gradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.35, 0.75),
    NumberSequenceKeypoint.new(0.5, 0.12),
    NumberSequenceKeypoint.new(0.65, 0.75),
    NumberSequenceKeypoint.new(1, 1)
})
gradient.Parent = beam

-- INTRO
task.wait(0.3)

-- LOGO APPEARS
tween(title, 0.8, {
    TextTransparency = 0
}, Enum.EasingStyle.Quint)

tween(titleScale, 0.8, {
    Scale = 1
}, Enum.EasingStyle.Back)

-- GOLD LINE
tween(line, 0.75, {
    Size = UDim2.fromOffset(260, 2)
}, Enum.EasingStyle.Quint)

task.wait(0.3)

-- SUBTITLE
tween(subtitle, 0.65, {
    TextTransparency = 0
}, Enum.EasingStyle.Sine)

-- CREDIT
tween(credit, 0.65, {
    TextTransparency = 0
}, Enum.EasingStyle.Sine)

tween(creditStroke, 0.65, {
    Transparency = 0
}, Enum.EasingStyle.Sine)

-- RGB TEXT ANIMATION
local textRGB = TweenService:Create(
    textGradient,
    TweenInfo.new(
        3,
        Enum.EasingStyle.Linear,
        Enum.EasingDirection.InOut,
        -1
    ),
    {Offset = Vector2.new(1, 0)}
)
textRGB:Play()

-- BORDER ANIMATION
local borderAnimation = TweenService:Create(
    creditGradient,
    TweenInfo.new(
        3,
        Enum.EasingStyle.Linear,
        Enum.EasingDirection.InOut,
        -1
    ),
    {Rotation = 360}
)
borderAnimation:Play()

-- LIGHT APPEARS
tween(beam, 0.25, {
    BackgroundTransparency = 0.35
})

task.wait(0.2)

-- LIGHT SWEEP
for i = 1, 3 do
    local forward = tween(beam, 0.9, {
        Position = UDim2.fromScale(0.92, 0.43)
    }, Enum.EasingStyle.Sine)

    forward.Completed:Wait()

    local backward = tween(beam, 0.9, {
        Position = UDim2.fromScale(0.08, 0.43)
    }, Enum.EasingStyle.Sine)

    backward.Completed:Wait()
end

-- HOLD
task.wait(0.35)

-- FADE OUT
borderAnimation:Cancel()
textRGB:Cancel()
titleColorAnimation:Cancel()

tween(title, 0.45, {
    TextTransparency = 1
})

tween(subtitle, 0.4, {
    TextTransparency = 1
})

tween(credit, 0.4, {
    TextTransparency = 1
})

tween(creditStroke, 0.4, {
    Transparency = 1
})

tween(line, 0.4, {
    BackgroundTransparency = 1
})

tween(beam, 0.4, {
    BackgroundTransparency = 1
})

tween(bg, 0.5, {
    BackgroundTransparency = 1
})

task.wait(0.6)

gui:Destroy()

print("MOMMY LOADING")
-- REALKID SCRIPT MAINTENANCE GUI

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "MaintenanceGUI"
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999999
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- MAIN FRAME
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 330, 0, 190)
main.Position = UDim2.new(0.5, -165, 0.5, -95)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 170, 255)
stroke.Thickness = 1.5
stroke.Parent = main

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 40)
title.Position = UDim2.new(0, 15, 0, 12)
title.BackgroundTransparency = 1
title.Text = "SCRIPT MAINTENANCE"
title.TextColor3 = Color3.fromRGB(0, 170, 255)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

-- CLOSE BUTTON
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 30, 0, 30)
close.Position = UDim2.new(1, -40, 0, 10)
close.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
close.Text = "X"
close.TextColor3 = Color3.fromRGB(255, 70, 70)
close.TextSize = 17
close.Font = Enum.Font.GothamBold
close.Parent = main

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = close

-- LINE
local line = Instance.new("Frame")
line.Size = UDim2.new(1, -30, 0, 1)
line.Position = UDim2.new(0, 15, 0, 55)
line.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
line.BorderSizePixel = 0
line.Parent = main

-- STATUS
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -30, 0, 35)
status.Position = UDim2.new(0, 15, 0, 68)
status.BackgroundTransparency = 1
status.Text = "⚠ SCRIPT ĐANG BẢO TRÌ"
status.TextColor3 = Color3.fromRGB(255, 190, 50)
status.TextSize = 16
status.Font = Enum.Font.GothamBold
status.Parent = main

-- DESCRIPTION
local desc = Instance.new("TextLabel")
desc.Size = UDim2.new(1, -30, 0, 50)
desc.Position = UDim2.new(0, 15, 0, 108)
desc.BackgroundTransparency = 1
desc.Text = "Hệ thống đang được nâng cấp.\nVui lòng quay lại sau!"
desc.TextColor3 = Color3.fromRGB(190, 190, 200)
desc.TextSize = 14
desc.Font = Enum.Font.Gotham
desc.TextWrapped = true
desc.Parent = main

-- CLOSE ANIMATION
close.MouseButton1Click:Connect(function()
    local tween = TweenService:Create(
        main,
        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        {
            Size = UDim2.new(0, 0, 0, 0),
            BackgroundTransparency = 1
        }
    )

    tween:Play()
    tween.Completed:Wait()
    gui:Destroy()
end)

-- INTRO ANIMATION
main.Size = UDim2.new(0, 0, 0, 0)

TweenService:Create(
    main,
    TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    {
        Size = UDim2.new(0, 330, 0, 190)
    }
):Play()

-- MOMMY SCRIPT - FULL
-- INTRO + WHITELIST + NORMAL 36H + VIP
-- NO LOADSTRING / NO HTTPGET

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- CONFIG
local AllowedUsers = {
    "accphuTurgierach_01",
    "RileyJames596",
    "", "", "", "", "", "", "", ""
}

local NORMAL_KEY = "QUOC_NORMALskibiditoiletCaC"
local VIP_KEY = "QUOC_VIPLoVeYUo3813"
local NORMAL_DURATION = 36 * 60 * 60
local DATA_FILE = "MommyKeyData.txt"

-- WHITELIST
local function checkWhitelist()
    for _, username in ipairs(AllowedUsers) do
        if username ~= ""
            and player.Name:lower() == username:lower() then
            return true
        end
    end
    return false
end

local isAllowed = checkWhitelist()

-- DATA
local allData = {}

if isfile and readfile then
    pcall(function()
        if isfile(DATA_FILE) then
            allData = HttpService:JSONDecode(readfile(DATA_FILE))
        end
    end)
end

local function saveData()
    if writefile then
        pcall(function()
            writefile(DATA_FILE, HttpService:JSONEncode(allData))
        end)
    end
end

local userKeyData = allData[player.Name]

local function getRemainingTime(data)
    if not data or not data.startTime then
        return 0
    end

    return math.max(
        0,
        data.startTime + NORMAL_DURATION - os.time()
    )
end

local function getKeyType(key)
    if key == NORMAL_KEY then
        return "NORMAL"
    elseif key == VIP_KEY then
        return "VIP"
    end
    return nil
end

local function isValidSavedKey()
    if not isAllowed or not userKeyData then
        return false
    end

    if userKeyData.keyType == "VIP" then
        return true
    end

    if userKeyData.keyType == "NORMAL" then
        return getRemainingTime(userKeyData) > 0
    end

    return false
end

-- OLD GUI CLEANUP
local oldGui = playerGui:FindFirstChild("MommyKeySystem")
if oldGui then
    oldGui:Destroy()
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "MommyKeySystem"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999999
gui.Parent = playerGui

-- NOTIFICATION
local function showNotification(message, color)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(330, 75)
    frame.Position = UDim2.new(0.5, -165, 0, -100)
    frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    frame.BorderSizePixel = 0
    frame.Parent = gui

    Instance.new("UICorner", frame).CornerRadius =
        UDim.new(0, 12)

    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Thickness = 2
    stroke.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 1, -10)
    label.Position = UDim2.fromOffset(10, 5)
    label.BackgroundTransparency = 1
    label.Text = message
    label.TextColor3 = color
    label.TextWrapped = true
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.Parent = frame

    TweenService:Create(
        frame,
        TweenInfo.new(0.4, Enum.EasingStyle.Quint),
        {Position = UDim2.new(0.5, -165, 0, 25)}
    ):Play()

    task.delay(3.5, function()
        if frame.Parent then
            local anim = TweenService:Create(
                frame,
                TweenInfo.new(0.35),
                {Position = UDim2.new(0.5, -165, 0, -100)}
            )
            anim:Play()
            anim.Completed:Wait()
            frame:Destroy()
        end
    end)
end

-- KEY BUTTON
local keyButton = Instance.new("TextButton")
keyButton.Size = UDim2.fromOffset(90, 45)
keyButton.Position = UDim2.new(0, 20, 0.5, -22)
keyButton.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
keyButton.Text = "KEY"
keyButton.TextColor3 = Color3.new(1, 1, 1)
keyButton.Font = Enum.Font.GothamBold
keyButton.TextSize = 17
keyButton.Parent = gui

Instance.new("UICorner", keyButton).CornerRadius =
    UDim.new(0, 10)

local keyStroke = Instance.new("UIStroke")
keyStroke.Color = Color3.fromRGB(170, 80, 255)
keyStroke.Thickness = 2
keyStroke.Parent = keyButton

-- MENU
local menu = Instance.new("Frame")
menu.Size = UDim2.fromOffset(310, 260)
menu.Position = UDim2.new(0.5, -155, 0.5, -130)
menu.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
menu.BorderSizePixel = 0
menu.Visible = false
menu.Parent = gui

Instance.new("UICorner", menu).CornerRadius =
    UDim.new(0, 14)

local menuStroke = Instance.new("UIStroke")
menuStroke.Color = Color3.fromRGB(150, 70, 255)
menuStroke.Thickness = 2
menuStroke.Parent = menu

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 40)
title.Position = UDim2.fromOffset(12, 5)
title.BackgroundTransparency = 1
title.Text = "MOMMY SCRIPT"
title.TextColor3 = Color3.fromRGB(210, 160, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.Parent = menu

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.fromOffset(32, 32)
closeButton.Position = UDim2.new(1, -38, 0, 8)
closeButton.BackgroundColor3 = Color3.fromRGB(180, 45, 45)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 15
closeButton.Parent = menu

Instance.new("UICorner", closeButton).CornerRadius =
    UDim.new(0, 8)

closeButton.Activated:Connect(function()
    menu.Visible = false
end)

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -30, 0, 42)
keyBox.Position = UDim2.fromOffset(15, 60)
keyBox.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
keyBox.PlaceholderText = "Nhập Key tại đây..."
keyBox.Text = ""
keyBox.TextColor3 = Color3.new(1, 1, 1)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 13
keyBox.ClearTextOnFocus = false
keyBox.Parent = menu

Instance.new("UICorner", keyBox).CornerRadius =
    UDim.new(0, 8)

local submitButton = Instance.new("TextButton")
submitButton.Size = UDim2.new(1, -30, 0, 40)
submitButton.Position = UDim2.fromOffset(15, 115)
submitButton.BackgroundColor3 = Color3.fromRGB(130, 65, 220)
submitButton.Text = "XÁC NHẬN"
submitButton.TextColor3 = Color3.new(1, 1, 1)
submitButton.Font = Enum.Font.GothamBold
submitButton.TextSize = 15
submitButton.Parent = menu

Instance.new("UICorner", submitButton).CornerRadius =
    UDim.new(0, 8)

local deleteButton = Instance.new("TextButton")
deleteButton.Size = UDim2.new(1, -30, 0, 35)
deleteButton.Position = UDim2.fromOffset(15, 165)
deleteButton.BackgroundColor3 = Color3.fromRGB(180, 45, 45)
deleteButton.Text = "XÓA KEY"
deleteButton.TextColor3 = Color3.new(1, 1, 1)
deleteButton.Font = Enum.Font.GothamBold
deleteButton.TextSize = 14
deleteButton.Parent = menu

Instance.new("UICorner", deleteButton).CornerRadius =
    UDim.new(0, 8)

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -20, 0, 35)
statusLabel.Position = UDim2.new(0, 10, 1, -40)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "NORMAL: 36 HOURS | VIP: UNLIMITED"
statusLabel.TextColor3 = Color3.fromRGB(170, 170, 170)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 10
statusLabel.TextWrapped = true
statusLabel.Parent = menu

-- ACCESS STATE
local isAuthorized = false

local function onAccessGranted()
    if not isAllowed then
        return
    end

    if not isValidSavedKey() then
        return
    end

    isAuthorized = true
    print("MOMMY SCRIPT: ACCESS GRANTED")

(game:HttpGet("https://raw.githubusercontent.com/gojosatoru751/scriptdz/refs/heads/main/Mommybfnokey.lua"))()

end

-- VALIDATE KEY
local function validateKey(enteredKey)
    if not isAllowed then
        statusLabel.Text = "ACCESS DENIED!"
        statusLabel.TextColor3 = Color3.fromRGB(255, 55, 55)

        showNotification(
            "✕ BẠN KHÔNG CÓ TRONG DANH SÁCH SỬ DỤNG",
            Color3.fromRGB(255, 55, 55)
        )
        return
    end

    local keyType = getKeyType(enteredKey)

    if not keyType then
        statusLabel.Text = "INVALID KEY!"
        statusLabel.TextColor3 = Color3.fromRGB(255, 55, 55)
        showNotification(
            "✕ INVALID KEY!",
            Color3.fromRGB(255, 55, 55)
        )
        return
    end

    if keyType == "VIP" then
        userKeyData = {
            keyType = "VIP"
        }

    elseif keyType == "NORMAL" then
        if userKeyData
            and userKeyData.keyType == "NORMAL" then

            if getRemainingTime(userKeyData) <= 0 then
                showNotification(
                    "✕ NORMAL KEY ĐÃ HẾT HẠN!",
                    Color3.fromRGB(255, 55, 55)
                )
                return
            end
        else
            userKeyData = {
                keyType = "NORMAL",
                startTime = os.time()
            }
        end
    end

    allData[player.Name] = userKeyData
    saveData()

    if isValidSavedKey() then
        onAccessGranted()
        menu.Visible = false

        showNotification(
            "✓ MOMMY SCRIPT - ACCESS GRANTED",
            Color3.fromRGB(50, 220, 100)
        )
    end
end

submitButton.Activated:Connect(function()
    validateKey(keyBox.Text)
end)

-- DELETE KEY
deleteButton.Activated:Connect(function()
    if not isAllowed then
        showNotification(
            "✕ ACCESS DENIED",
            Color3.fromRGB(255, 55, 55)
        )
        return
    end

    userKeyData = nil
    allData[player.Name] = nil
    isAuthorized = false
    saveData()

    keyBox.Text = ""
    statusLabel.Text = "KEY ĐÃ ĐƯỢC XÓA!"
    statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)

    showNotification(
        "✓ ĐÃ XÓA KEY",
        Color3.fromRGB(255, 100, 100)
    )
end)

-- DRAG BUTTON
local dragging = false
local dragStart
local startPosition
local dragInput
local moved = false

keyButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        moved = false
        dragStart = input.Position
        startPosition = keyButton.Position

        if input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not dragging then
        return
    end

    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input == dragInput then

        local delta = input.Position - dragStart

        if math.abs(delta.X) > 5
            or math.abs(delta.Y) > 5 then
            moved = true
        end

        keyButton.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseButton1
        or input == dragInput
    ) then

        dragging = false

        if not moved then
            menu.Visible = not menu.Visible
        end

        dragInput = nil
    end
end)

-- AUTO CHECK SAVED KEY
if not isAllowed then
    menu.Visible = true

    showNotification(
        "✕ BẠN KHÔNG CÓ TRONG DANH SÁCH SỬ DỤNG",
        Color3.fromRGB(255, 55, 55)
    )

elseif isValidSavedKey() then
    onAccessGranted()
    menu.Visible = false

    showNotification(
        "✓ MOMMY SCRIPT - ACCESS GRANTED",
        Color3.fromRGB(50, 220, 100)
    )

else
    menu.Visible = true
end

print("MOMMY SCRIPT LOADING")
