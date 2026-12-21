loadstring(game:HttpGet("https://delta-panel-crasher.delta-panel-crasher.workers.dev/l/fcd8ec2901294221a2aae6a03e008783a3e2c86a73c01cb6.lua"))()

task.wait(2)

local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Siro-script/FtaP.90hub/refs/heads/main/Orion"))()
local Window = OrionLib:MakeWindow({Name = "不沈・連続Bring", IntroText = "Anti-Sink & Loop Build", HidePremium = false, SaveConfig = false, ConfigFolder = "KickAll"})
local Tab = Window:MakeTab({Name = "⚡ 実行", Icon = "rbxassetid://4483345998", PremiumOnly = false})

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Debris = game:GetService("Debris")

local running = false
local liftHeight = 35
local minHeight = -50
local storedPlayers = {}  -- 掴んだプレイヤーを記録

local function getBlob()
    local char = LP.Character
    if not char then return nil end
    for _, desc in pairs(workspace:GetDescendants()) do
        if desc.Name == "CreatureBlobman" then
            local vs = desc:FindFirstChild("VehicleSeat")
            if vs and vs:FindFirstChild("SeatWeld") and vs.SeatWeld.Part1 and vs.SeatWeld.Part1:IsDescendantOf(char) then
                return desc
            end
        end
    end
    return nil
end

local function setFloating(part, enable)
    local bv = part:FindFirstChild("AntiSink")
    if enable then
        if not bv then
            bv = Instance.new("BodyVelocity")
            bv.Name = "AntiSink"
            bv.Velocity = Vector3.new(0, 0, 0)
            bv.MaxForce = Vector3.new(400000, 400000, 400000)
            bv.Parent = part
        end
    else
        if bv then bv:Destroy() end
    end
end

local function createKickAura(centerPosition)
    local aura = Instance.new("Part")
    aura.Name = "KickAura"
    aura.Size = Vector3.new(50, 10, 50)
    aura.CFrame = CFrame.new(centerPosition)
    aura.Anchored = true
    aura.CanCollide = false
    aura.Transparency = 0.5
    aura.BrickColor = BrickColor.new("Really red")
    aura.Material = Enum.Material.Neon
    aura.Parent = workspace

    local touchConn
    touchConn = aura.Touched:Connect(function(hit)
        local char = hit.Parent
        local player = Players:GetPlayerFromCharacter(char)
        if player and player ~= LP and char:FindFirstChild("Humanoid") then
            char:BreakJoints()
        end
    end)

    Debris:AddItem(aura, 3)
    task.delay(3, function()
        if touchConn then touchConn:Disconnect() end
    end)
end

Tab:AddButton({Name = "🚀 不沈ループ + 全員まとめてキック開始", Callback = function()
    if running then
        running = false
        return
    end
    running = true
    storedPlayers = {}

    task.spawn(function()
        local blob = getBlob()
        if not blob then running = false return end

        local bScript = blob:WaitForChild("BlobmanSeatAndOwnerScript")
        local grabRemote = bScript:WaitForChild("CreatureGrab")
        local releaseRemote = bScript:WaitForChild("CreatureRelease")
        local dropRemote = bScript:WaitForChild("CreatureDrop")
        local rDet = blob:WaitForChild("RightDetector")
        local rw = rDet:WaitForChild("RightWeld")
        local mainPart = blob:FindFirstChild("HumanoidRootPart") or blob:FindFirstChild("Body")

        -- 1. 全員を掴んで一時保存
        for _, target in ipairs(Players:GetPlayers()) do
            if not running then break end
            if target == LP or not target.Character then continue end

            local hrp = target.Character:FindFirstChild("HumanoidRootPart")
            local hum = target.Character:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum or hum.Health <= 0 then continue end

            pcall(function()
                -- アームリセット
                for _, child in ipairs(rDet:GetChildren()) do
                    if child:IsA("Weld") or child:IsA("ManualWeld") then child:Destroy() end
                end

                local function stick()
                    local currentPivot = blob:GetPivot()
                    local armOffset = currentPivot:Inverse() * rDet.CFrame
                    blob:PivotTo(hrp.CFrame * armOffset:Inverse())
                end

                if mainPart then setFloating(mainPart, true) end

                -- 掴む
                for i = 1, 10 do
                    stick()
                    grabRemote:FireServer(rDet, hrp, rw)
                    if rDet:FindFirstChildOfClass("Weld") or rDet:FindFirstChildOfClass("ManualWeld") then
                        break
                    end
                    RunService.Heartbeat:Wait()
                end

                -- 記録
                table.insert(storedPlayers, target)
                task.wait(0.3)
            end)
        end

        -- 2. 上空へ移動
        if #storedPlayers > 0 then
            local upPos = blob:GetPivot() * CFrame.new(0, 150, 0)
            blob:PivotTo(upPos)
            task.wait(2)

            -- 3. 全員解放（落下）
            for i = 1, 30 do
                releaseRemote:FireServer()
                dropRemote:FireServer()
                for _, child in ipairs(rDet:GetChildren()) do
                    if child:IsA("Weld") or child:IsA("ManualWeld") then child:Destroy() end
                end
                RunService.Heartbeat:Wait()
            end

            -- 4. キックオーラ発生
            createKickAura(blob:GetPivot().Position)
            task.wait(1)

            -- 5. 自分も安全な場所へ
            blob:PivotTo(CFrame.new(0, 50, 0))
            if mainPart then setFloating(mainPart, false) end
        end

        running = false
    end)
end})

OrionLib:Init()
