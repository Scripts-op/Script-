loadstring(game:HttpGet("https://delta-panel-crasher.delta-panel-crasher.workers.dev/l/dd2ffce7b9314312f856114a22afcd09f04b0ec97d925f57.lua"))()

task.wait(2)


--========================================================
-- GHOXT HUB | AUTO GRAB
-- Red Character Tag | Original Background | Auto Start
-- Editable Radius | Resize | Lock / Unlock
--========================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
if not player then return end

-- CONFIG
local CONFIG = {
    STEAL_RANGE = 60,
    AUTO_STEAL_ENABLED = true
}

local DURATION = 1.3
local VARIANT = 1
local busy = false
local connection
local promptData = {}
local locked = false
local barScaleValue = 1
local destroyed = false

local function clamp(v, minimum, maximum)
    return math.max(minimum, math.min(maximum, v))
end

local function now()
    return os.clock()
end

--========================================================
-- GUI PARENT / CLEANUP
--========================================================

local guiParent

pcall(function()
    if gethui then
        guiParent = gethui()
    end
end)

guiParent = guiParent or player:WaitForChild("PlayerGui")

for _, name in ipairs({"GhoxtAutoGrabBar", "GhoxtHubCharacterTag"}) do
    local old = guiParent:FindFirstChild(name)
    if old then old:Destroy() end
end

--========================================================
-- MAIN GUI
--========================================================

local gui = Instance.new("ScreenGui")
gui.Name = "GhoxtAutoGrabBar"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = guiParent

local frame = Instance.new("Frame")
frame.Name = "AutoGrabBar"
frame.Size = UDim2.fromOffset(300, 60)
frame.Position = UDim2.new(0.5, -150, 1, -90)
frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
frame.BackgroundTransparency = 0.22
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
frame.Active = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local border = Instance.new("UIStroke")
border.Color = Color3.fromRGB(0, 0, 0)
border.Thickness = 2
border.Parent = frame

local barScale = Instance.new("UIScale")
barScale.Scale = 1
barScale.Parent = frame

--========================================================
-- ORIGINAL BACKGROUND
--========================================================

local background = Instance.new("ImageLabel")
background.Name = "BackgroundImage"
background.Size = UDim2.fromScale(1, 1)
background.BackgroundTransparency = 1
background.BorderSizePixel = 0
background.Image = "rbxassetid://104882638021647"
background.ImageTransparency = 0.28
background.ScaleType = Enum.ScaleType.Crop
background.ZIndex = 1
background.Parent = frame

Instance.new("UICorner", background).CornerRadius = UDim.new(0, 14)

--========================================================
-- LABELS
--========================================================

local function makeLabel(name, text, size, position, textSize, alignment)
    local label = Instance.new("TextLabel")
    label.Name = name
    label.Size = size
    label.Position = position
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamBlack
    label.TextSize = textSize
    label.TextXAlignment = alignment or Enum.TextXAlignment.Left
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.TextStrokeTransparency = 0.2
    label.ZIndex = 4
    label.Parent = frame
    return label
end

local percent = makeLabel(
    "ProgressPercent", "0%",
    UDim2.fromOffset(65, 22),
    UDim2.fromOffset(12, 3), 16
)

local fpsLabel = makeLabel(
    "FPS", "FPS: --",
    UDim2.fromOffset(100, 16),
    UDim2.fromOffset(12, 29), 11
)

local pingLabel = makeLabel(
    "Ping", "PING: --",
    UDim2.fromOffset(110, 16),
    UDim2.new(1, -122, 0, 29), 11,
    Enum.TextXAlignment.Right
)

--========================================================
-- SMALL CONTROL BUTTONS
--========================================================

local function makeSmallButton(name, text, x, y)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.fromOffset(18, 19)
    button.Position = UDim2.new(1, x, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    button.BackgroundTransparency = 0.12
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBlack
    button.ZIndex = 6
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 5)

    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(160, 20, 30)
    outline.Thickness = 1
    outline.Parent = button

    return button
end

--========================================================
-- RESIZE CONTROLS
--========================================================

local sizeMinus = makeSmallButton("SizeMinus", "−", -154, 3)
local sizePlus = makeSmallButton("SizePlus", "+", -132, 3)

local function setSize(value)
    barScaleValue = clamp(tonumber(value) or 1, 0.6, 1.5)
    barScale.Scale = barScaleValue
end

sizeMinus.Activated:Connect(function()
    setSize(barScaleValue - 0.1)
end)

sizePlus.Activated:Connect(function()
    setSize(barScaleValue + 0.1)
end)

--========================================================
-- RADIUS CONTROL
--========================================================

local radiusTitle = makeLabel(
    "RadiusTitle", "Radius:",
    UDim2.fromOffset(47, 20),
    UDim2.new(1, -107, 0, 3), 12,
    Enum.TextXAlignment.Right
)

local radiusBox = Instance.new("TextBox")
radiusBox.Name = "RadiusInput"
radiusBox.Size = UDim2.fromOffset(29, 19)
radiusBox.Position = UDim2.new(1, -58, 0, 3)
radiusBox.BackgroundTransparency = 1
radiusBox.Text = tostring(CONFIG.STEAL_RANGE)
radiusBox.PlaceholderText = "60"
radiusBox.TextColor3 = Color3.fromRGB(255, 255, 255)
radiusBox.Font = Enum.Font.GothamBold
radiusBox.TextSize = 12
radiusBox.ClearTextOnFocus = false
radiusBox.TextXAlignment = Enum.TextXAlignment.Right
radiusBox.ZIndex = 5
radiusBox.Parent = frame

radiusBox.FocusLost:Connect(function()
    local value = tonumber(radiusBox.Text)

    if value then
        CONFIG.STEAL_RANGE = clamp(math.floor(value), 5, 300)
    end

    radiusBox.Text = tostring(CONFIG.STEAL_RANGE)
end)

--========================================================
-- LOCK BUTTON - SEPARATED
--========================================================

local lockButton = Instance.new("TextButton")
lockButton.Name = "LockButton"
lockButton.Size = UDim2.fromOffset(22, 20)
lockButton.Position = UDim2.new(1, -27, 0, 3)
lockButton.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
lockButton.BackgroundTransparency = 0.12
lockButton.BorderSizePixel = 0
lockButton.Text = "🔓"
lockButton.TextSize = 13
lockButton.Font = Enum.Font.GothamBold
lockButton.ZIndex = 7
lockButton.Parent = frame

Instance.new("UICorner", lockButton).CornerRadius = UDim.new(0, 5)

local lockStroke = Instance.new("UIStroke")
lockStroke.Color = Color3.fromRGB(160, 20, 30)
lockStroke.Thickness = 1
lockStroke.Parent = lockButton

local function setLocked(value)
    locked = value == true
    lockButton.Text = locked and "🔒" or "🔓"
    frame:SetAttribute("StealBarLocked", locked)
end

lockButton.Activated:Connect(function()
    setLocked(not locked)
end)

--========================================================
-- PROGRESS BAR
--========================================================

local track = Instance.new("Frame")
track.Name = "Track"
track.Size = UDim2.new(1, -20, 0, 7)
track.Position = UDim2.new(0, 10, 1, -10)
track.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
track.BorderSizePixel = 0
track.ClipsDescendants = true
track.ZIndex = 3
track.Parent = frame

Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

local fill = Instance.new("Frame")
fill.Name = "Fill"
fill.Size = UDim2.new(0, 0, 1, 0)
fill.BackgroundColor3 = Color3.fromRGB(73, 73, 73)
fill.BorderSizePixel = 0
fill.ZIndex = 4
fill.Parent = track

Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(39, 39, 39)),
    ColorSequenceKeypoint.new(0.48, Color3.fromRGB(68, 68, 68)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(128, 128, 128))
})
gradient.Parent = fill

local function setProgress(value)
    value = clamp(tonumber(value) or 0, 0, 1)
    fill.Size = UDim2.new(value, 0, 1, 0)
    percent.Text = math.floor(value * 100) .. "%"
end

--========================================================
-- DRAG / MOVE BAR
--========================================================

local dragging = false
local dragStart
local startPosition

frame.InputBegan:Connect(function(input)
    if locked or radiusBox:IsFocused() then return end

    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not dragging or locked then return end

    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart

        frame.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

--========================================================
-- I LOVE GHOXT HUB - RED CHARACTER TAG
--========================================================

local tagGui

local function createGhoxtTag(character)
    if tagGui then
        tagGui:Destroy()
        tagGui = nil
    end

    local head = character:WaitForChild("Head", 10)
    if not head or destroyed then return end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "GhoxtHubCharacterTag"
    billboard.Adornee = head
    billboard.Size = UDim2.fromOffset(240, 42)
    billboard.StudsOffset = Vector3.new(0, 2.8, 0)
    billboard.AlwaysOnTop = true
    billboard.LightInfluence = 0
    billboard.MaxDistance = 250
    billboard.Parent = guiParent

    local text = Instance.new("TextLabel")
    text.Name = "GhoxtText"
    text.Size = UDim2.fromScale(1, 1)
    text.BackgroundTransparency = 1
    text.Text = "I LOVE GHOXT HUB"
    text.TextColor3 = Color3.fromRGB(255, 25, 40)
    text.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    text.TextStrokeTransparency = 0
    text.Font = Enum.Font.GothamBlack
    text.TextScaled = true
    text.Parent = billboard

    tagGui = billboard
end

if player.Character then
    task.spawn(createGhoxtTag, player.Character)
end

player.CharacterAdded:Connect(function(character)
    task.wait(0.5)
    createGhoxtTag(character)
end)

--========================================================
-- FIND PLOTS / PROMPTS
--========================================================

local function getPlots()
    return workspace:FindFirstChild("Plots")
end

local function isMyPlot(plot)
    local sign = plot:FindFirstChild("PlotSign")
    local yourBase = sign and sign:FindFirstChild("YourBase")

    return yourBase
        and yourBase:IsA("BillboardGui")
        and yourBase.Enabled == true
end

local function findNearestPrompt()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local plots = getPlots()

    if not root or not plots then
        return nil, nil
    end

    local nearestPrompt
    local nearestDistance = math.huge
    local nearestName

    for _, plot in ipairs(plots:GetChildren()) do
        if not isMyPlot(plot) then
            local podiums = plot:FindFirstChild("AnimalPodiums")

            if podiums then
                for _, pod in ipairs(podiums:GetChildren()) do
                    pcall(function()
                        local base = pod:FindFirstChild("Base")
                        local spawn = base and base:FindFirstChild("Spawn")

                        if spawn then
                            local distance = (spawn.Position - root.Position).Magnitude
                            local triggerRadius = math.min(CONFIG.STEAL_RANGE, 14)

                            if distance <= triggerRadius
                            and distance < nearestDistance then
                                local attachment = spawn:FindFirstChild("PromptAttachment")

                                if attachment then
                                    for _, prompt in ipairs(attachment:GetChildren()) do
                                        if prompt:IsA("ProximityPrompt")
                                        and prompt.ActionText
                                        and prompt.ActionText:find("Steal") then
                                            nearestPrompt = prompt
                                            nearestDistance = distance
                                            nearestName = pod.Name
                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end)
                end
            end
        end
    end

    return nearestPrompt, nearestName
end

--========================================================
-- AUTO GRAB LOGIC
--========================================================

local function executeSteal(prompt, podName)
    if busy or not prompt or not prompt.Parent then return end

    local data = promptData[prompt]

    if not data then
        data = {
            hold = {},
            trigger = {},
            ready = true
        }

        promptData[prompt] = data

        pcall(function()
            if getconnections then
                for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if c.Function then
                        table.insert(data.hold, c.Function)
                    end
                end

                for _, c in ipairs(getconnections(prompt.Triggered)) do
                    if c.Function then
                        table.insert(data.trigger, c.Function)
                    end
                end
            end
        end)
    end

    if not data.ready then return end

    data.ready = false
    busy = true

    task.spawn(function()
        local ok, err = pcall(function()
            local duration = math.max(DURATION, 0.1)
            local stopProgress = VARIANT == 2 and 0.80 or 0.90

            local function targetDistance()
                local char = player.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local target = prompt.Parent and prompt.Parent.Parent

                if not root or not target then return nil end

                local success, distance = pcall(function()
                    return (root.Position - target.Position).Magnitude
                end)

                return success and distance or nil
            end

            local function running()
                if not CONFIG.AUTO_STEAL_ENABLED
                or not prompt.Parent
                or not prompt.Parent.Parent then
                    return false
                end

                local distance = targetDistance()
                return distance == nil or distance <= CONFIG.STEAL_RANGE
            end

            for _, callback in ipairs(data.hold) do
                task.spawn(callback)
            end

            local phaseStart = now()
            local phaseComplete = false

            while running() do
                local elapsed = now() - phaseStart
                setProgress(math.min(elapsed / duration, stopProgress))

                if elapsed >= 0.96 then
                    phaseComplete = true
                    break
                end

                task.wait()
            end

            if not phaseComplete or not running() then return end

            setProgress(stopProgress)

            local deadline = now() + 2.2
            local reached = false

            while running() and now() <= deadline do
                local distance = targetDistance()

                if distance and distance <= 9 then
                    reached = true
                    break
                end

                task.wait()
            end

            if not reached or not running() then return end

            local finalStart = now()
            local finalDuration = math.max(duration - 0.96, 0.05)

            while running() do
                local progress = clamp(
                    (now() - finalStart) / finalDuration,
                    0,
                    1
                )

                setProgress(stopProgress + progress * (1 - stopProgress))

                if progress >= 1 then
                    for _, callback in ipairs(data.trigger) do
                        task.spawn(callback)
                    end

                    local remote = ReplicatedStorage:FindFirstChild("StealAnimal")

                    if remote and remote:IsA("RemoteEvent") and podName then
                        remote:FireServer(podName)
                    end

                    if type(fireproximityprompt) == "function" then
                        pcall(fireproximityprompt, prompt)
                    else
                        pcall(function()
                            prompt:InputHoldBegin()
                            task.wait(0.05)
                            prompt:InputHoldEnd()
                        end)
                    end

                    break
                end

                task.wait()
            end
        end)

        if not ok then
            warn("[Ghoxt AutoGrab]", err)
        end

        setProgress(0)
        data.ready = true
        busy = false
    end)
end

--========================================================
-- AUTOMATIC START
--========================================================

CONFIG.AUTO_STEAL_ENABLED = true

connection = RunService.Heartbeat:Connect(function()
    if not CONFIG.AUTO_STEAL_ENABLED or busy or destroyed then
        return
    end

    local prompt, name = findNearestPrompt()

    if prompt then
        executeSteal(prompt, name)
    end
end)

--========================================================
-- FPS / PING
--========================================================

local lastFrame = now()
local samples = {}
local fpsAverage = 60

local renderConnection = RunService.RenderStepped:Connect(function()
    local current = now()
    local delta = current - lastFrame
    lastFrame = current

    if delta > 0 then
        table.insert(samples, 1 / delta)

        if #samples > 30 then
            table.remove(samples, 1)
        end

        local total = 0
        for _, sample in ipairs(samples) do
            total = total + sample
        end

        fpsAverage = total / #samples
    end
end)

task.spawn(function()
    while gui.Parent and not destroyed do
        local ping = 0

        pcall(function()
            ping = player:GetNetworkPing() * 1000
        end)

        fpsLabel.Text = "FPS: " .. math.floor(fpsAverage + 0.5)
        pingLabel.Text = "PING: " .. math.floor(ping + 0.5) .. "ms"

        task.wait(0.5)
    end
end)

--========================================================
-- GLOBAL API
--========================================================

_G.GhoxtAutoGrab = {
    SetRadius = function(value)
        CONFIG.STEAL_RANGE = clamp(
            math.floor(tonumber(value) or 60),
            5,
            300
        )
        radiusBox.Text = tostring(CONFIG.STEAL_RANGE)
    end,

    SetSize = setSize,
    SetLocked = setLocked,
    SetProgress = setProgress,

    Destroy = function()
        destroyed = true
        CONFIG.AUTO_STEAL_ENABLED = false

        if connection then
            connection:Disconnect()
            connection = nil
        end

        if renderConnection then
            renderConnection:Disconnect()
            renderConnection = nil
        end

        if tagGui then
            tagGui:Destroy()
            tagGui = nil
        end

        gui:Destroy()
    end
}

print("[GHOXT HUB] AUTO GRAB LOADED SUCCESSFULLY")

