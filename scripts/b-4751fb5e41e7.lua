loadstring(game:HttpGet("https://delta-panel-crasher.delta-panel-crasher.workers.dev/l/fcd8ec2901294221a2aae6a03e008783a3e2c86a73c01cb6.lua"))()

task.wait(2)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local LP = Players.LocalPlayer

-- OrionLib
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/jadpy/suki/refs/heads/main/orion"))()

local Window = OrionLib:MakeWindow({
	Name = "Noob Hub",
	HidePremium = false,
	SaveConfig = false,
	ConfigFolder = "NoobHub"
})

-- Global Configuration
local Config = {
    Player = {
        SpeedValue = 16,
        JumpValue = 50,
        SpeedEnabled = false,
        JumpEnabled = false,
        Noclip = false,
        InfJump = false,
        TPWalkEnabled = false,
        TPSpeed = 3
    },
    Snipes = {
        TargetPlayer = nil,
        LoopKill = false,
        LoopVoid = false,
        LoopPoison = false,
        LoopRagdoll = false,
        LoopDeath = false,
        LoopBring = false,
        LoopPull = false
    },
    Grab = {
        KickGrab = false,
        KillGrab = false,
        VoidGrab = false,
        AnchorGrab = false,
        SuperStrength = false,
        StrengthPower = 250,
        PoisonGrab = false,
        FireGrab = false,
        RadioactiveGrab = false,
        NoclipGrab = false,
        SkyGrab = false,
        GroundGrab = false,
        ThrowPower = 400,
        ThrowEnabled = false,
        LagEnabled = false,
        LagAmount = 100
    },
    Aura = {
        KillAura = false,
        VoidAura = false,
        RagdollAura = false,
        FireAura = false,
        AnchorAura = false,
        NoclipAura = false,
        Radius = 32
    },
    Anti = {
        AntiGrab = false,
        AntiVoid = false,
        AntiRagdoll = false,
        AntiExplode = false,
        AntiExplodeV2 = false,
        AntiGucci = false,
        AntiGrabTP = false,
        StruggleSpam = false
    },
    Visual = {
        TimeSync = false,
        FakeCoins = "0",
        FOV = 100,
        ThirdPerson = false
    },
    ESP = {
        Enabled = false,
        BoxEnabled = false,
        SkeletonEnabled = false,
        TracerEnabled = false,
        NameEnabled = false,
        HighlightColor = Color3.fromRGB(255, 0, 0),
        HighlightTransparency = 0.6,
        BoxColor = Color3.fromRGB(255, 255, 255),
        SkeletonColor = Color3.fromRGB(255, 255, 255),
        SkeletonThickness = 1.5,
        NameColor = Color3.fromRGB(255, 255, 255),
        NameSize = 13
    },
    Wing = {
        Enabled = false,
        spacing = 3,
        heightOffset = 2,
        backwardOffset = 3,
        maxSparklers = 20,
        tiltAngle = 45,
        waveSpeed = 2,
        baseAmplitude = 1
    },
    Blobman = {
        SelectedPlayer = nil
    }
}

-- Helper Functions
local function HRP()
    local c = LP.Character or LP.CharacterAdded:Wait()
    return c:FindFirstChild("HumanoidRootPart")
end

local function getHum()
    local c = LP.Character
    if not c then return nil end
    return c:FindFirstChildOfClass("Humanoid")
end

local function SetNetworkOwner(part, cframe)
    if not part then return end
    pcall(function()
        ReplicatedStorage.GrabEvents.SetNetworkOwner:FireServer(part, cframe or HRP().CFrame)
    end)
end

local function Velocity(part, vel)
    if not part or not part.Parent then return end
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e8, 1e8, 1e8)
    bv.Velocity = vel
    bv.Parent = part
    Debris:AddItem(bv, 1)
end

local function MoveTo(part, targetCFrame)
    if not part or not part.Parent then return end
    for _, v in ipairs(part.Parent:GetDescendants()) do
        if v:IsA("BasePart") then v.CanCollide = false end
    end
    local b = Instance.new("BodyPosition")
    b.MaxForce = Vector3.new(1e8, 1e8, 1e8)
    b.Position = targetCFrame.Position
    b.P, b.D = 2e4, 5e3
    b.Parent = part
    task.spawn(function()
        task.wait(1)
        pcall(function()
            b:Destroy()
            for _, v in ipairs(part.Parent:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = true end
            end
        end)
    end)
end

local function ungrab(part)
    pcall(function()
        ReplicatedStorage.GrabEvents.DestroyGrabLine:FireServer(part)
    end)
end

local function GetNearParts(origin, radius)
    return Workspace:GetPartBoundsInRadius(origin, radius)
end

-- Lag Function (追加機能)
local function lag(value)
    for _ = 1, value do
        ReplicatedStorage.GrabEvents.CreateGrabLine:FireServer()
    end
end

-- Player Movement Systems
local speedConnection
local jumpConnection
local noclipConnection
local tpWalkConnection
local infJumpConnection

-- TP Walk System
local function updateTPWalk()
    if tpWalkConnection then
        tpWalkConnection:Disconnect()
        tpWalkConnection = nil
    end
    
    if Config.Player.TPWalkEnabled then
        tpWalkConnection = RunService.RenderStepped:Connect(function()
            local character = LP.Character
            if not character then return end
            
            local hrp = character:FindFirstChild("HumanoidRootPart")
            local humanoid = character:FindFirstChild("Humanoid")
            if not hrp or not humanoid then return end
            
            local moveDir = humanoid.MoveDirection
            if moveDir.Magnitude > 0 then
                hrp.CFrame = hrp.CFrame + (moveDir * Config.Player.TPSpeed)
            end
        end)
    end
end

-- TP Walk Toggle Function
local function toggleTPWalk()
    Config.Player.TPWalkEnabled = not Config.Player.TPWalkEnabled
    updatePlayerMovement()
    
    OrionLib:MakeNotification({
        Name = "TP Walk",
        Content = "TP Walk: " .. (Config.Player.TPWalkEnabled and "ON" or "OFF"),
        Time = 2
    })
end

-- Infinite Jump System
local function updateInfJump()
    if infJumpConnection then
        infJumpConnection:Disconnect()
        infJumpConnection = nil
    end
    
    if Config.Player.InfJump then
        local character = LP.Character
        local humanoid = character and character:FindFirstChild("Humanoid")
        
        if humanoid then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
        
        infJumpConnection = UserInputService.JumpRequest:Connect(function()
            if Config.Player.InfJump and LP.Character then
                local hum = LP.Character:FindFirstChild("Humanoid")
                if hum then
                    hum:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end
        end)
    end
end

-- Player Movement Update Function
local function updatePlayerMovement()
    -- Disconnect all connections first
    if speedConnection then speedConnection:Disconnect() end
    if jumpConnection then jumpConnection:Disconnect() end
    if noclipConnection then noclipConnection:Disconnect() end
    
    -- Speed Boost
    if Config.Player.SpeedEnabled then
        speedConnection = RunService.Heartbeat:Connect(function()
            if LP.Character and LP.Character:FindFirstChild("Humanoid") then
                LP.Character.Humanoid.WalkSpeed = Config.Player.SpeedValue
            end
        end)
    end
    
    -- Jump Boost
    if Config.Player.JumpEnabled then
        jumpConnection = RunService.Heartbeat:Connect(function()
            if LP.Character and LP.Character:FindFirstChild("Humanoid") then
                LP.Character.Humanoid.JumpPower = Config.Player.JumpValue
            end
        end)
    end
    
    -- Noclip
    if Config.Player.Noclip then
        noclipConnection = RunService.Stepped:Connect(function()
            if LP.Character then
                for _, part in ipairs(LP.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    end
    
    -- Update TP Walk
    updateTPWalk()
    
    -- Update Infinite Jump
    updateInfJump()
end

-- Loop (Target) Functions
local function getPlayerFromDisplayName(displayName)
    if not displayName or displayName == "" then return nil end
    for _, player in ipairs(Players:GetPlayers()) do
        if player.DisplayName == displayName then return player end
    end
    return nil
end

local function updatePlayerList()
    local displayNames = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP then
            table.insert(displayNames, player.DisplayName)
        end
    end
    return displayNames
end

local function Snipefunc(root, func, ...)
    if not root or not root.Parent then return end
    local pos = HRP().CFrame
    local args = {...}
    task.spawn(function()
        local parts = {"Head", "Torso", "HumanoidRootPart"}
        for _, p in pairs(parts) do
            local part = LP.Character:FindFirstChild(p)
            if part then part.CanCollide = false end
        end
        local targetPos = root.Position
        HRP().CFrame = CFrame.new(targetPos.X, targetPos.Y - 6, targetPos.Z)
        task.wait(0.1)
        Workspace.CurrentCamera.CFrame = CFrame.lookAt(Workspace.CurrentCamera.CFrame.Position, root.Position)
        for _ = 1, 4 do
            SetNetworkOwner(root, HRP().CFrame)
            task.wait(0.05)
        end
        local look = Workspace.CurrentCamera.CFrame
        task.wait(0.1)
        func(unpack(args))
        Workspace.CurrentCamera.CFrame = look
        task.wait(0.1)
        for _, p in pairs(parts) do
            local part = LP.Character:FindFirstChild(p)
            if part then part.CanCollide = true end
        end
        HRP().CFrame = pos
        Velocity(HRP(), Vector3.zero)
    end)
end

local function SnipeKill(target)
    local character = target.Character
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    Snipefunc(root, function()
        MoveTo(root, CFrame.new(4096, -75, 4096))
        Velocity(root, Vector3.new(0, -1000, 0))
    end)
end

local function SnipeVoid(target)
    local character = target.Character
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    Snipefunc(root, function()
        Velocity(root, Vector3.new(0, 10000, 0))
    end)
end

local function SnipePoison(target)
    local character = target.Character
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    Snipefunc(root, function()
        MoveTo(root, CFrame.new(58, -70, 271))
    end)
end

local function SnipeRagdoll(target)
    local character = target.Character
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    Snipefunc(root, function()
        local rpos = root.CFrame
        Velocity(root, Vector3.new(0, -64, 0))
        task.wait(0.1)
        HRP().CFrame = rpos
        Velocity(root, Vector3.zero)
    end)
end

local function SnipeDeath(target)
    local character = target.Character
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    Snipefunc(root, function()
        local hum = character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Dead) end
        task.wait(0.5)
        ungrab(root)
    end)
end

local function SnipeBring(target)
    local character = target.Character
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local pos = HRP().CFrame
    Snipefunc(root, function()
        task.wait(0.01)
        root.CFrame = pos
        task.wait(0.5)
        ungrab(root)
    end)
end

local function SnipePull(target)
    local character = target.Character
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    Snipefunc(root, function()
        local bp = Instance.new("BodyPosition")
        bp.Name = "PullBodyPosition"
        bp.MaxForce = Vector3.new(1e8, 1e8, 1e8)
        bp.P, bp.D = 1e6, 1e5
        bp.Parent = root
        task.spawn(function()
            while bp and bp.Parent do
                if not root or not root.Parent then break end
                local currentMyPos = HRP().Position
                bp.Position = currentMyPos
                root.CFrame = CFrame.new(currentMyPos)
                SetNetworkOwner(root)
                task.wait(0.05)
            end
        end)
        task.wait(0.1)
    end)
    task.delay(2, function()
        if root and root.Parent then
            local bp = root:FindFirstChild("PullBodyPosition")
            if bp then bp:Destroy() end
            ungrab(root)
        end
    end)
end

-- Aura Functions
local AuraTimer = 0

-- Anti Functions
local AntiExplodeConnection
local function SetupAntiExplode()
    if Config.Anti.AntiExplode then
        if AntiExplodeConnection then return end
        AntiExplodeConnection = Workspace.ChildAdded:Connect(function(child)
            if child.Name:find("Explosion") or child.Name:find("Bomb") then
                pcall(function() child:Destroy() end)
            end
        end)
    else
        if AntiExplodeConnection then
            AntiExplodeConnection:Disconnect()
            AntiExplodeConnection = nil
        end
    end
end

local function Struggle()
    pcall(function()
        ReplicatedStorage.CharacterEvents.Struggle:FireServer(LP)
        ReplicatedStorage.GameCorrectionEvents.StopAllVelocity:FireServer()
    end)
end

-- ESP Functions
local Camera = Workspace.CurrentCamera
local SkeletonLines = {}
local TracerLines = {}
local nameESPObjects = {}
local highlights = {}

local function getRainbowColor(offset)
    local t = tick() + (offset or 0)
    return Color3.new(
        math.sin(t * 2) * 0.5 + 0.5,
        math.sin(t * 2 + 2) * 0.5 + 0.5,
        math.sin(t * 2 + 4) * 0.5 + 0.5
    )
end

local function GetBone(char, name)
    return char:FindFirstChild(name)
end

local function GetLineTable(player)
    if not SkeletonLines[player] then
        SkeletonLines[player] = {
            Head = Drawing.new("Line"),
            Neck = Drawing.new("Line"),
            Spine = Drawing.new("Line"),
            LeftArm = Drawing.new("Line"),
            RightArm = Drawing.new("Line"),
            LeftLeg = Drawing.new("Line"),
            RightLeg = Drawing.new("Line")
        }
    end
    return SkeletonLines[player]
end

local function createTracer(player)
    if player == LP or TracerLines[player] then return end
    local line = Drawing.new("Line")
    line.Visible = false
    line.Thickness = 1
    line.Transparency = 1
    TracerLines[player] = line
end

local function removeTracer(player)
    if TracerLines[player] then
        TracerLines[player]:Remove()
        TracerLines[player] = nil
    end
end

local function highlightCharacter(char)
    if not Config.ESP.Enabled or char:FindFirstChild("Highlight") then return end
    task.delay(1, function()
        if Config.ESP.Enabled and not char:FindFirstChild("Highlight") then
            local h = Instance.new("Highlight")
            h.Name = "Highlight"
            h.FillColor = Config.ESP.HighlightColor
            h.FillTransparency = Config.ESP.HighlightTransparency
            h.OutlineTransparency = 1
            h.Adornee = char
            h.Parent = char
            highlights[char] = h
        end
    end)
end

local function addBoxESP(char)
    if not Config.ESP.BoxEnabled or char:FindFirstChild("BoxESP") then return end
    task.delay(1, function()
        local root = char:FindFirstChild("HumanoidRootPart")
        if root and not root:FindFirstChild("BoxESP") then
            local box = Instance.new("BoxHandleAdornment")
            box.Name = "BoxESP"
            box.Size = Vector3.new(4, 6, 2)
            box.Adornee = root
            box.AlwaysOnTop = true
            box.ZIndex = 5
            box.Transparency = 0.5
            box.Color3 = Config.ESP.BoxColor
            box.Parent = root
        end
    end)
end

local function updateESP()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local c = p.Character
            local h = c:FindFirstChild("Highlight")
            if Config.ESP.Enabled then
                if not h then
                    highlightCharacter(c)
                else
                    h.FillColor = Config.ESP.HighlightColor
                    h.FillTransparency = Config.ESP.HighlightTransparency
                end
            elseif h then
                h:Destroy()
            end
        end
    end
end

local function updateBoxESP()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            if Config.ESP.BoxEnabled and root then
                if not root:FindFirstChild("BoxESP") then
                    addBoxESP(p.Character)
                else
                    root:FindFirstChild("BoxESP").Color3 = Config.ESP.BoxColor
                end
            elseif root and root:FindFirstChild("BoxESP") then
                root:FindFirstChild("BoxESP"):Destroy()
            end
        end
    end
end

local function setupPlayer(player)
    if player == LP then return end
    if player.Character then
        if Config.ESP.Enabled then highlightCharacter(player.Character) end
        if Config.ESP.BoxEnabled then addBoxESP(player.Character) end
    end
    player.CharacterAdded:Connect(function(char)
        char:WaitForChild("HumanoidRootPart", 5)
        if Config.ESP.Enabled then highlightCharacter(char) end
        if Config.ESP.BoxEnabled then addBoxESP(char) end
    end)
end

-- Wing (Feather) Functions
local WingToys = {}
local WingRowPoints = {}
local WingAssignedToys = {}
local WingLoopConn = nil
local WingTime = 0

local function findFireworkSparklers()
    local sparklers = {}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj.Name == "FireworkSparkler" and obj:IsA("Model") then
            table.insert(sparklers, obj)
        end
    end
    return sparklers
end

local function getPrimaryPart(model)
    return model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
end

local function createWingRowPoints(count)
    local points = {}
    
    if count == 0 then return points end
    
    local totalWidth = (count - 1) * Config.Wing.spacing
    local startX = -totalWidth / 2
    
    for i = 1, count do
        local x = startX + (i - 1) * Config.Wing.spacing
        local part = Instance.new("Part")
        part.CanCollide = false
        part.Anchored = true
        part.Transparency = 1
        part.Size = Vector3.new(4, 1, 4)
        part.Parent = Workspace
        
        points[i] = {
            offsetX = x,
            part = part,
            assignedToy = nil,
        }
    end
    
    return points
end

local function attachWingPhysics(part)
    if not part then return nil, nil end
    
    local existingBG = part:FindFirstChildOfClass("BodyGyro")
    local existingBP = part:FindFirstChildOfClass("BodyPosition")
    
    if existingBG and existingBP then 
        return existingBG, existingBP
    end
    
    if existingBG then existingBG:Destroy() end
    if existingBP then existingBP:Destroy() end
    
    local BP = Instance.new("BodyPosition")  
    local BG = Instance.new("BodyGyro")  
    
    BP.P = 15000  
    BP.D = 200  
    BP.MaxForce = Vector3.new(1, 1, 1) * 1e10  
    BP.Parent
