loadstring(game:HttpGet("https://delta-panel-crasher.delta-panel-crasher.workers.dev/l/109c513540356b98767aa4521d6441dd53877a36210c6122.lua"))()

task.wait(2)

--[[
	BREEZE PACKET - Glass UI V5
	- Temas atualizam a UI inteira na hora
	- UI Scale Min/Max atualizam na hora
	- Botão GUI ao lado do cadeado
	- Unpatched: kids[807] do Net
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local plr = LP
local CONFIG_FILE = "BreezePacket_Config_V5.json"

-- ========== TEMAS ==========
local THEMES = {
	{
		name = "CYAN",
		accent = Color3.fromRGB(90, 205, 255),
		accent2 = Color3.fromRGB(150, 125, 255),
		stroke = Color3.fromRGB(130, 215, 255),
		btn = Color3.fromRGB(46, 82, 145),
		btnTop = Color3.fromRGB(92, 142, 222),
		btnBot = Color3.fromRGB(28, 46, 92),
		mainBg = Color3.fromRGB(24, 38, 78),
		top = Color3.fromRGB(74, 132, 225),
		mid = Color3.fromRGB(78, 88, 200),
		bot = Color3.fromRGB(14, 18, 44),
		text = Color3.fromRGB(242, 249, 255),
		dim = Color3.fromRGB(168, 210, 255),
	},
	{
		name = "VERMELHO",
		accent = Color3.fromRGB(255, 88, 98),
		accent2 = Color3.fromRGB(255, 150, 90),
		stroke = Color3.fromRGB(255, 130, 135),
		btn = Color3.fromRGB(118, 40, 50),
		btnTop = Color3.fromRGB(205, 82, 92),
		btnBot = Color3.fromRGB(68, 18, 24),
		mainBg = Color3.fromRGB(52, 18, 24),
		top = Color3.fromRGB(188, 66, 76),
		mid = Color3.fromRGB(130, 38, 48),
		bot = Color3.fromRGB(32, 8, 12),
		text = Color3.fromRGB(255, 242, 242),
		dim = Color3.fromRGB(255, 176, 176),
	},
	{
		name = "ROXO",
		accent = Color3.fromRGB(175, 115, 255),
		accent2 = Color3.fromRGB(235, 120, 255),
		stroke = Color3.fromRGB(200, 160, 255),
		btn = Color3.fromRGB(78, 52, 138),
		btnTop = Color3.fromRGB(132, 92, 220),
		btnBot = Color3.fromRGB(44, 26, 86),
		mainBg = Color3.fromRGB(32, 22, 64),
		top = Color3.fromRGB(120, 82, 208),
		mid = Color3.fromRGB(82, 52, 154),
		bot = Color3.fromRGB(18, 10, 38),
		text = Color3.fromRGB(248, 242, 255),
		dim = Color3.fromRGB(210, 178, 255),
	},
	{
		name = "ROSA",
		accent = Color3.fromRGB(255, 115, 195),
		accent2 = Color3.fromRGB(255, 170, 230),
		stroke = Color3.fromRGB(255, 160, 215),
		btn = Color3.fromRGB(122, 46, 100),
		btnTop = Color3.fromRGB(215, 92, 170),
		btnBot = Color3.fromRGB(72, 22, 56),
		mainBg = Color3.fromRGB(54, 18, 44),
		top = Color3.fromRGB(205, 88, 162),
		mid = Color3.fromRGB(136, 52, 108),
		bot = Color3.fromRGB(32, 8, 24),
		text = Color3.fromRGB(255, 242, 250),
		dim = Color3.fromRGB(255, 182, 224),
	},
	{
		name = "CINZA",
		accent = Color3.fromRGB(215, 222, 234),
		accent2 = Color3.fromRGB(150, 162, 182),
		stroke = Color3.fromRGB(205, 215, 230),
		btn = Color3.fromRGB(68, 74, 88),
		btnTop = Color3.fromRGB(128, 138, 158),
		btnBot = Color3.fromRGB(40, 44, 54),
		mainBg = Color3.fromRGB(28, 32, 40),
		top = Color3.fromRGB(112, 120, 138),
		mid = Color3.fromRGB(72, 78, 92),
		bot = Color3.fromRGB(16, 18, 24),
		text = Color3.fromRGB(245, 247, 252),
		dim = Color3.fromRGB(190, 198, 214),
	},
	{
		name = "VERDE",
		accent = Color3.fromRGB(80, 238, 162),
		accent2 = Color3.fromRGB(155, 255, 120),
		stroke = Color3.fromRGB(120, 246, 180),
		btn = Color3.fromRGB(34, 110, 78),
		btnTop = Color3.fromRGB(66, 188, 132),
		btnBot = Color3.fromRGB(18, 62, 42),
		mainBg = Color3.fromRGB(16, 46, 34),
		top = Color3.fromRGB(58, 170, 118),
		mid = Color3.fromRGB(32, 104, 72),
		bot = Color3.fromRGB(8, 24, 16),
		text = Color3.fromRGB(240, 255, 247),
		dim = Color3.fromRGB(160, 238, 198),
	},
	{
		name = "LARANJA",
		accent = Color3.fromRGB(255, 162, 48),
		accent2 = Color3.fromRGB(255, 215, 85),
		stroke = Color3.fromRGB(255, 192, 105),
		btn = Color3.fromRGB(124, 74, 24),
		btnTop = Color3.fromRGB(210, 128, 38),
		btnBot = Color3.fromRGB(74, 38, 10),
		mainBg = Color3.fromRGB(54, 30, 10),
		top = Color3.fromRGB(198, 122, 38),
		mid = Color3.fromRGB(128, 74, 22),
		bot = Color3.fromRGB(30, 14, 4),
		text = Color3.fromRGB(255, 248, 238),
		dim = Color3.fromRGB(255, 210, 150),
	},
}

local themeIdx = 1
local T = THEMES[themeIdx]

local WHITE = Color3.fromRGB(255, 255, 255)
local GLASS_DARK = Color3.fromRGB(18, 22, 40)

-- Registro de elementos para atualizar o tema instantaneamente
local themeRegistry = {
	frames = {},        -- {obj=Frame, key="mainBg"}
	strokes = {},       -- {obj=UIStroke, key="stroke"}
	gradients = {},     -- {obj=UIGradient, type="main"/"btn"/"title"}
	labels = {},        -- {obj=TextLabel/TextBox, key="text"/"dim"}
	buttons = {},       -- {obj=TextButton, kind="normal"/"chip"}
	glows = {},         -- {obj=Frame, key="accent"/"accent2"}
	switches = {},      -- {track=TextButton, knob=Frame}
}

local function corner(o, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = o
	return c
end

local function stroke(o, col, th, tr, mode)
	local s = Instance.new("UIStroke")
	s.Color = col or T.stroke
	s.Thickness = th or 1
	s.Transparency = tr or 0.3
	s.ApplyStrokeMode = mode or Enum.ApplyStrokeMode.Border
	s.Parent = o
	return s
end

local function vGrad(o, topCol, botCol)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, topCol),
		ColorSequenceKeypoint.new(1, botCol),
	})
	g.Rotation = 90
	g.Parent = o
	return g
end

local function addGlass(o, radius, strength)
	local hl = Instance.new("Frame")
	hl.Name = "GlassHighlight"
	hl.Size = UDim2.new(1, 0, 0.45, 0)
	hl.Position = UDim2.new(0, 0, 0, 0)
	hl.BackgroundColor3 = WHITE
	hl.BackgroundTransparency = 1 - (0.08 * (strength or 1))
	hl.BorderSizePixel = 0
	hl.ZIndex = 2
	hl.Parent = o
	corner(hl, radius or 12)

	local hg = Instance.new("UIGradient")
	hg.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(1, 1),
	})
	hg.Rotation = 90
	hg.Parent = hl

	local innerRim = Instance.new("Frame")
	innerRim.Name = "InnerRim"
	innerRim.Size = UDim2.new(1, -2, 1, -2)
	innerRim.Position = UDim2.fromOffset(1, 1)
	innerRim.BackgroundTransparency = 1
	innerRim.BorderSizePixel = 0
	innerRim.ZIndex = 3
	innerRim.Parent = o
	corner(innerRim, radius or 12)
	local rimStroke = Instance.new("UIStroke")
	rimStroke.Color = WHITE
	rimStroke.Thickness = 1
	rimStroke.Transparency = 0.82
	rimStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	rimStroke.Parent = innerRim

	return hl
end

local function label(parent, text, x, y, w, size, colorKey, font)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Position = UDim2.fromOffset(x, y)
	l.Size = w
	l.Text = text
	l.Font = font or Enum.Font.GothamBold
	l.TextSize = size
	l.TextColor3 = (colorKey == "dim") and T.dim or T.text
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.ZIndex = 3
	l.Parent = parent
	table.insert(themeRegistry.labels, { obj = l, key = colorKey or "text" })
	return l
end

local function glassButton(parent, text, x, y, w, h, size, radius)
	local b = Instance.new("TextButton")
	b.Position = UDim2.fromOffset(x, y)
	b.Size = UDim2.fromOffset(w, h)
	b.BackgroundColor3 = T.btn
	b.BackgroundTransparency = 0.15
	b.BorderSizePixel = 0
	b.Text = text
	b.Font = Enum.Font.GothamBold
	b.TextSize = size or 11
	b.TextColor3 = T.text
	b.AutoButtonColor = false
	b.ZIndex = 5
	b.Parent = parent
	corner(b, radius or 9)
	local st = stroke(b, T.stroke, 1, 0.45)
	local g = vGrad(b, T.btnTop, T.btnBot)
	addGlass(b, radius or 9, 1.15)

	table.insert(themeRegistry.buttons, { obj = b, kind = "normal" })
	table.insert(themeRegistry.strokes, { obj = st, key = "stroke" })
	table.insert(themeRegistry.gradients, { obj = g, type = "btn" })
	table.insert(themeRegistry.labels, { obj = b, key = "text" })

	local baseSize = UDim2.fromOffset(w, h)
	b.MouseEnter:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.12), { BackgroundTransparency = 0.03 }):Play()
	end)
	b.MouseLeave:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.12), { BackgroundTransparency = 0.15 }):Play()
		TweenService:Create(b, TweenInfo.new(0.12), { Size = baseSize }):Play()
	end)
	b.MouseButton1Down:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.07), { Size = UDim2.fromOffset(w - 2, h - 2) }):Play()
	end)
	b.MouseButton1Up:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.1), { Size = baseSize }):Play()
	end)
	return b
end

local function inputBox(parent, text, x, y, w, h)
	local t = Instance.new("TextBox")
	t.Position = UDim2.fromOffset(x, y)
	t.Size = UDim2.fromOffset(w, h)
	t.BackgroundColor3 = T.btn
	t.BackgroundTransparency = 0.15
	t.BorderSizePixel = 0
	t.Text = text
	t.Font = Enum.Font.GothamBold
	t.TextSize = 12
	t.TextColor3 = T.text
	t.TextXAlignment = Enum.TextXAlignment.Center
	t.ClearTextOnFocus = false
	t.ZIndex = 5
	t.Parent = parent
	corner(t, 9)
	local st = stroke(t, T.stroke, 1, 0.45)
	local g = vGrad(t, T.btnTop, T.btnBot)
	addGlass(t, 9, 1.05)

	table.insert(themeRegistry.strokes, { obj = st, key = "stroke" })
	table.insert(themeRegistry.gradients, { obj = g, type = "btn" })
	table.insert(themeRegistry.labels, { obj = t, key = "text" })
	table.insert(themeRegistry.frames, { obj = t, key = "btn" })
	return t
end

local function glassSwitch(parent, x, y)
	local track = Instance.new("TextButton")
	track.Position = UDim2.fromOffset(x, y)
	track.Size = UDim2.fromOffset(46, 24)
	track.BackgroundColor3 = T.btn
	track.BackgroundTransparency = 0.15
	track.BorderSizePixel = 0
	track.Text = ""
	track.AutoButtonColor = false
	track.ZIndex = 5
	track.Parent = parent
	corner(track, 12)
	local st = stroke(track, T.stroke, 1, 0.4)
	addGlass(track, 12, 0.8)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.fromOffset(18, 18)
	knob.Position = UDim2.fromOffset(3, 3)
	knob.BackgroundColor3 = WHITE
	knob.BorderSizePixel = 0
	knob.ZIndex = 6
	knob.Parent = track
	corner(knob, 9)
	stroke(knob, WHITE, 1, 0.2)

	local shine = Instance.new("Frame")
	shine.Size = UDim2.new(1, -6, 0.45, 0)
	shine.Position = UDim2.fromOffset(3, 2)
	shine.BackgroundColor3 = WHITE
	shine.BackgroundTransparency = 0.55
	shine.BorderSizePixel = 0
	shine.ZIndex = 7
	shine.Parent = knob
	corner(shine, 6)

	table.insert(themeRegistry.switches, { track = track, knob = knob })
	table.insert(themeRegistry.strokes, { obj = st, key = "stroke" })
	table.insert(themeRegistry.frames, { obj = track, key = "btn" })
	return track, knob
end

-- Cleanup
pcall(function()
	local pg = LP:FindFirstChild("PlayerGui")
	if pg then
		for _, n in ipairs({"VynxPacketLagger", "ViolettePacketLagger", "BlindPacketLagger", "PacketLagDark", "BreezePacket"}) do
			local old = pg:FindFirstChild(n)
			if old then old:Destroy() end
		end
	end
	if gethui then
		for _, g in ipairs(gethui():GetChildren()) do
			if g.Name == "VynxPacketLagger" or g.Name == "ViolettePacketLagger" or g.Name == "PacketLagDark" or g.Name == "BreezePacket" then
				g:Destroy()
			end
		end
	end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "BreezePacket"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
pcall(function() if gethui then gui.Parent = gethui() end end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

local W = 278
local H = 360
local MIN_SCALE = 0.85
local MAX_SCALE = 1.0
local uiLocked = false

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(W, H)
Main.Position = UDim2.new(0, 16, 0.5, -H * MAX_SCALE / 2)
Main.BackgroundColor3 = T.mainBg
Main.BackgroundTransparency = 0.12
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.Parent = gui

local mainScale = Instance.new("UIScale")
mainScale.Scale = MAX_SCALE
mainScale.Parent = Main
corner(Main, 22)
local mainStroke = stroke(Main, T.stroke, 1.4, 0.15)

local mainRim = Instance.new("Frame")
mainRim.Size = UDim2.new(1, -4, 1, -4)
mainRim.Position = UDim2.fromOffset(2, 2)
mainRim.BackgroundTransparency = 1
mainRim.BorderSizePixel = 0
mainRim.ZIndex = 2
mainRim.Parent = Main
corner(mainRim, 20)
local mainRimStroke = Instance.new("UIStroke")
mainRimStroke.Color = WHITE
mainRimStroke.Thickness = 1
mainRimStroke.Transparency = 0.82
mainRimStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
mainRimStroke.Parent = mainRim

local mainGrad = Instance.new("UIGradient")
mainGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, T.top),
	ColorSequenceKeypoint.new(0.45, T.mid),
	ColorSequenceKeypoint.new(1, T.bot),
})
mainGrad.Rotation = 62
mainGrad.Parent = Main

local glow1 = Instance.new("Frame")
glow1.Size = UDim2.fromOffset(180, 180)
glow1.Position = UDim2.fromOffset(-70, -80)
glow1.BackgroundColor3 = T.accent
glow1.BackgroundTransparency = 0.82
glow1.BorderSizePixel = 0
glow1.ZIndex = 1
glow1.Parent = Main
corner(glow1, 999)
local glow1g = Instance.new("UIGradient")
glow1g.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
glow1g.Parent = glow1

local glow2 = Instance.new("Frame")
glow2.Size = UDim2.fromOffset(190, 190)
glow2.Position = UDim2.new(1, -120, 1, -130)
glow2.BackgroundColor3 = T.accent2
glow2.BackgroundTransparency = 0.84
glow2.BorderSizePixel = 0
glow2.ZIndex = 1
glow2.Parent = Main
corner(glow2, 999)
local glow2g = Instance.new("UIGradient")
glow2g.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
glow2g.Parent = glow2

local gloss = Instance.new("Frame")
gloss.Size = UDim2.new(1, 0, 0, 100)
gloss.BackgroundColor3 = WHITE
gloss.BackgroundTransparency = 0.9
gloss.BorderSizePixel = 0
gloss.ZIndex = 1
gloss.Parent = Main
corner(gloss, 22)
local glossGrad = Instance.new("UIGradient")
glossGrad.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
glossGrad.Rotation = 90
glossGrad.Parent = gloss

local sheen = Instance.new("Frame")
sheen.Size = UDim2.fromOffset(70, H * 1.6)
sheen.Position = UDim2.fromOffset(-110, -H * 0.3)
sheen.BackgroundColor3 = WHITE
sheen.BackgroundTransparency = 0.93
sheen.BorderSizePixel = 0
sheen.Rotation = 24
sheen.ZIndex = 1
sheen.Parent = Main

local topLine = Instance.new("Frame")
topLine.Size = UDim2.new(0.7, 0, 0, 1)
topLine.Position = UDim2.new(0.15, 0, 0, 1)
topLine.BackgroundColor3 = WHITE
topLine.BackgroundTransparency = 0.55
topLine.BorderSizePixel = 0
topLine.ZIndex = 2
topLine.Parent = Main

table.insert(themeRegistry.frames, { obj = Main, key = "mainBg" })
table.insert(themeRegistry.strokes, { obj = mainStroke, key = "stroke" })
table.insert(themeRegistry.gradients, { obj = mainGrad, type = "main" })
table.insert(themeRegistry.glows, { obj = glow1, key = "accent" })
table.insert(themeRegistry.glows, { obj = glow2, key = "accent2" })

-- ========== HEADER ==========
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 40)
header.BackgroundTransparency = 1
header.ZIndex = 4
header.Parent = Main

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.BackgroundTransparency = 1
titleLabel.Position = UDim2.fromOffset(14, 6)
titleLabel.Size = UDim2.fromOffset(130, 28)
titleLabel.Text = "BREEZE PACKET"
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextSize = 15
titleLabel.TextColor3 = WHITE
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.ZIndex = 5
titleLabel.Parent = header

local titleGrad = Instance.new("UIGradient")
titleGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, WHITE),
	ColorSequenceKeypoint.new(0.5, T.accent),
	ColorSequenceKeypoint.new(1, T.accent2),
})
titleGrad.Rotation = 0
titleGrad.Parent = titleLabel

local titleStroke = Instance.new("UIStroke")
titleStroke.Color = Color3.fromRGB(15, 20, 45)
titleStroke.Thickness = 0.6
titleStroke.Transparency = 0.35
titleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
titleStroke.Parent = titleLabel

table.insert(themeRegistry.gradients, { obj = titleGrad, type = "title" })

-- ========== TOPO: [ GUI ] [ 🔒 ] [ −/+ ] ==========
-- Botão GUI colado do lado esquerdo do cadeado
local guiBtn = glassButton(header, "GUI", 176, 8, 36, 24, 11, 8)
guiBtn.Name = "GuiBtn"

-- Cadeado
local lockBtn = Instance.new("TextButton")
lockBtn.Name = "LockBtn"
lockBtn.Size = UDim2.fromOffset(30, 24)
lockBtn.Position = UDim2.new(1, -68, 0, 8)
lockBtn.BackgroundColor3 = T.btn
lockBtn.BackgroundTransparency = 0.15
lockBtn.Text = ""
lockBtn.AutoButtonColor = false
lockBtn.ZIndex = 5
lockBtn.Parent = header
corner(lockBtn, 8)
local lockStroke = stroke(lockBtn, T.stroke, 1, 0.4)
local lockGrad = vGrad(lockBtn, T.btnTop, T.btnBot)
addGlass(lockBtn, 8, 1.05)

local lockBody = Instance.new("Frame")
lockBody.Size = UDim2.fromOffset(12, 9)
lockBody.Position = UDim2.fromOffset(9, 11)
lockBody.BackgroundColor3 = T.text
lockBody.BorderSizePixel = 0
lockBody.ZIndex = 6
lockBody.Parent = lockBtn
corner(lockBody, 3)

local lockShackle = Instance.new("Frame")
lockShackle.Size = UDim2.fromOffset(8, 7)
lockShackle.Position = UDim2.fromOffset(11, 5.5)
lockShackle.BackgroundTransparency = 1
lockShackle.ZIndex = 6
lockShackle.Parent = lockBtn
corner(lockShackle, 5)
local shackleStroke = Instance.new("UIStroke")
shackleStroke.Color = T.text
shackleStroke.Thickness = 2
shackleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
shackleStroke.Parent = lockShackle

local keyhole = Instance.new("Frame")
keyhole.Size = UDim2.fromOffset(3, 4)
keyhole.Position = UDim2.fromOffset(4.5, 2.5)
keyhole.BackgroundColor3 = GLASS_DARK
keyhole.BorderSizePixel = 0
keyhole.ZIndex = 7
keyhole.Parent = lockBody
corner(keyhole, 2)

table.insert(themeRegistry.frames, { obj = lockBtn, key = "btn" })
table.insert(themeRegistry.frames, { obj = lockBody, key = "text" })
table.insert(themeRegistry.strokes, { obj = lockStroke, key = "stroke" })
table.insert(themeRegistry.strokes, { obj = shackleStroke, key = "text" })
table.insert(themeRegistry.gradients, { obj = lockGrad, type = "btn" })

-- Botão minimizar/maximizar ao lado do cadeado
local minBtn = glassButton(header, "−", 240, 8, 26, 24, 16, 8)
minBtn.Font = Enum.Font.GothamBlack
minBtn.Name = "MinimizeBtn"

-- ========== PAINEL GUI SETTINGS ==========
local settingsPanel = Instance.new("Frame")
settingsPanel.Name = "SettingsPanel"
settingsPanel.Size = UDim2.fromOffset(W - 24, 222)
settingsPanel.Position = UDim2.fromOffset(12, 98)
settingsPanel.BackgroundColor3 = T.mainBg
settingsPanel.BackgroundTransparency = 0.06
settingsPanel.BorderSizePixel = 0
settingsPanel.Visible = false
settingsPanel.ZIndex = 20
settingsPanel.Parent = Main
corner(settingsPanel, 16)
local spStroke = stroke(settingsPanel, T.stroke, 1.2, 0.25)
addGlass(settingsPanel, 16, 1.2)

table.insert(themeRegistry.frames, { obj = settingsPanel, key = "mainBg" })
table.insert(themeRegistry.strokes, { obj = spStroke, key = "stroke" })

label(settingsPanel, "GUI SETTINGS", 12, 8, UDim2.fromOffset(140, 16), 12, "text", Enum.Font.GothamBlack)

label(settingsPanel, "UI Scale Minimized", 12, 36, UDim2.fromOffset(130, 14), 10, "dim")
local minScaleMinus = glassButton(settingsPanel, "−", 144, 31, 26, 22, 14, 7)
local minScaleBox = inputBox(settingsPanel, tostring(MIN_SCALE), 172, 31, 52, 22)
local minScalePlus = glassButton(settingsPanel, "+", 226, 31, 26, 22, 14, 7)

label(settingsPanel, "UI Scale Maximized", 12, 68, UDim2.fromOffset(130, 14), 10, "dim")
local maxScaleMinus = glassButton(settingsPanel, "−", 144, 63, 26, 22, 14, 7)
local maxScaleBox = inputBox(settingsPanel, tostring(MAX_SCALE), 172, 63, 52, 22)
local maxScalePlus = glassButton(settingsPanel, "+", 226, 63, 26, 22, 14, 7)

label(settingsPanel, "UI COLOR", 12, 98, UDim2.fromOffset(100, 12), 9, "dim")

local colorNamesRow1 = { "CYAN", "VERMELHO", "ROXO", "ROSA" }
local colorNamesRow2 = { "CINZA", "VERDE", "LARANJA" }
local colorBtns = {}

local function makeColorBtn(name, x, y)
	local b = glassButton(settingsPanel, name, x, y, 56, 22, 8, 7)
	colorBtns[name] = b
	return b
end
for i, name in ipairs(colorNamesRow1) do
	makeColorBtn(name, 12 + (i - 1) * 59, 116)
end
for i, name in ipairs(colorNamesRow2) do
	makeColorBtn(name, 12 + (i - 1) * 59, 142)
end

local closeBtn = glassButton(settingsPanel, "X", 224, 6, 24, 20, 11, 6)

-- ========== BIG ACTIVATE ==========
local StartBtn = Instance.new("TextButton")
StartBtn.Name = "StartBtn"
StartBtn.Position = UDim2.fromOffset(12, 46)
StartBtn.Size = UDim2.new(1, -24, 0, 44)
StartBtn.BackgroundColor3 = T.btn
StartBtn.BackgroundTransparency = 0.1
StartBtn.BorderSizePixel = 0
StartBtn.Text = "ACTIVATE"
StartBtn.Font = Enum.Font.GothamBlack
StartBtn.TextSize = 16
StartBtn.TextColor3 = T.text
StartBtn.AutoButtonColor = false
StartBtn.ZIndex = 4
StartBtn.Parent = Main
corner(StartBtn, 14)
local startStroke = stroke(StartBtn, T.stroke, 1.4, 0.25)
local startGrad = vGrad(StartBtn, T.btnTop, T.btnBot)
addGlass(StartBtn, 14, 1.35)

table.insert(themeRegistry.frames, { obj = StartBtn, key = "btn" })
table.insert(themeRegistry.strokes, { obj = startStroke, key = "stroke" })
table.insert(themeRegistry.gradients, { obj = startGrad, type = "btn" })
table.insert(themeRegistry.labels, { obj = StartBtn, key = "text" })

StartBtn.MouseEnter:Connect(function()
	TweenService:Create(StartBtn, TweenInfo.new(0.12), { BackgroundTransparency = 0.0 }):Play()
end)
StartBtn.MouseLeave:Connect(function()
	TweenService:Create(StartBtn, TweenInfo.new(0.12), { BackgroundTransparency = 0.1 }):Play()
end)

-- ========== BODY ==========
local Bw = W - 24
local body = Instance.new("Frame")
body.Name = "Body"
body.BackgroundTransparency = 1
body.Position = UDim2.fromOffset(12, 100)
body.Size = UDim2.new(1, -24, 0, H - 100 - 12)
body.ZIndex = 3
body.Parent = Main

label(body, "POWER", 0, 2, UDim2.fromOffset(80, 14), 10, "dim")

local PowerBox = Instance.new("TextBox")
PowerBox.Position = UDim2.fromOffset(Bw - 80, 0)
PowerBox.Size = UDim2.fromOffset(80, 18)
PowerBox.BackgroundTransparency = 1
PowerBox.Text = "40K"
PowerBox.Font = Enum.Font.GothamBlack
PowerBox.TextSize = 12
PowerBox.TextColor3 = T.text
PowerBox.TextXAlignment = Enum.TextXAlignment.Right
PowerBox.ClearTextOnFocus = false
PowerBox.ZIndex = 5
PowerBox.Parent = body
table.insert(themeRegistry.labels, { obj = PowerBox, key = "text" })

local powerChips = {}
for i, v in ipairs({80000, 100000, 140000}) do
	local b = glassButton(body, string.format("%dK", v / 1000), (i - 1) * 59, 22, 53, 27, 11, 9)
	powerChips[i] = { btn = b, value = v }
	table.insert(themeRegistry.buttons, { obj = b, kind = "chip" })
end

local minusBtn = glassButton(body, "−", Bw - 60, 22, 28, 27, 16, 9)
minusBtn.Font = Enum.Font.GothamBlack
local plusBtn = glassButton(body, "+", Bw - 28, 22, 28, 27, 16, 9)
plusBtn.Font = Enum.Font.GothamBlack

label(body, "CFrame", 0, 62, UDim2.fromOffset(100, 22), 13, "text")
local cfTrack, cfKnob = glassSwitch(body, Bw - 46, 62)

label(body, "Delay", 0, 96, UDim2.fromOffset(100, 24), 13, "text")
local timeMinus = glassButton(body, "−", Bw - 120, 95, 28, 27, 16, 9)
timeMinus.Font = Enum.Font.GothamBlack
local TimeBox = inputBox(body, "0.15", Bw - 88, 95, 56, 27)
local timePlus = glassButton(body, "+", Bw - 28, 95, 28, 27, 16, 9)
timePlus.Font = Enum.Font.GothamBlack

label(body, "Studs", 0, 130, UDim2.fromOffset(100, 24), 13, "text")
local studMinus = glassButton(body, "−", Bw - 120, 129, 28, 27, 16, 9)
studMinus.Font = Enum.Font.GothamBlack
local StudBox = inputBox(body, "8", Bw - 88, 129, 56, 27)
local studPlus = glassButton(body, "+", Bw - 28, 129, 28, 27, 16, 9)
studPlus.Font = Enum.Font.GothamBlack

label(body, "Active On Steal", 0, 166, UDim2.fromOffset(150, 22), 12, "dim", Enum.Font.GothamMedium)
local stealTrack, stealKnob = glassSwitch(body, Bw - 46, 166)

local divider = Instance.new("Frame")
divider.Position = UDim2.fromOffset(0, 200)
divider.Size = UDim2.new(1, 0, 0, 1)
divider.BackgroundColor3 = WHITE
divider.BackgroundTransparency = 0.82
divider.BorderSizePixel = 0
divider.ZIndex = 3
divider.Parent = body

label(body, "KEYBINDS", 0, 208, UDim2.fromOffset(100, 12), 9, "dim")
label(body, "Toggle Lag", 0, 226, UDim2.fromOffset(120, 24), 12, "text")
local KeyBtn = glassButton(body, "V", Bw - 58, 226, 58, 24, 12, 9)
KeyBtn.Font = Enum.Font.GothamBlack

-- ========== FUNÇÃO DE APLICAR TEMA ==========
local function refreshTheme()
	T = THEMES[themeIdx]

	for _, item in ipairs(themeRegistry.frames) do
		item.obj.BackgroundColor3 = T[item.key] or T.mainBg
	end
	for _, item in ipairs(themeRegistry.strokes) do
		item.obj.Color = T[item.key] or T.stroke
	end
	for _, item in ipairs(themeRegistry.labels) do
		item.obj.TextColor3 = (item.key == "dim") and T.dim or T.text
	end
	for _, item in ipairs(themeRegistry.glows) do
		item.obj.BackgroundColor3 = (item.key == "accent2") and T.accent2 or T.accent
	end
	for _, item in ipairs(themeRegistry.gradients) do
		if item.type == "main" then
			item.obj.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, T.top),
				ColorSequenceKeypoint.new(0.45, T.mid),
				ColorSequenceKeypoint.new(1, T.bot),
			})
		elseif item.type == "btn" then
			item.obj.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, T.btnTop),
				ColorSequenceKeypoint.new(1, T.btnBot),
			})
		elseif item.type == "title" then
			item.obj.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, WHITE),
				ColorSequenceKeypoint.new(0.5, T.accent),
				ColorSequenceKeypoint.new(1, T.accent2),
			})
		end
	end
	for _, item in ipairs(themeRegistry.switches) do
		item.track.BackgroundColor3 = T.btn
	end

	-- Atualiza estados visuais ativos
	refreshChips()
	paintActivate()
	paintCFrame()
	paintSteal()
	paintLockVisual()
end

-- ========== MINIMIZE / MAXIMIZE + SCALE ==========
local MIN_H = 100
local uiMinimized = false

local function setMinimized(state)
	uiMinimized = state
	TweenService:Create(
		Main,
		TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ Size = UDim2.fromOffset(W, state and MIN_H or H) }
	):Play()
	body.Visible = not state
	settingsPanel.Visible = false
	minBtn.Text = state and "+" or "−"
	mainScale.Scale = state and MIN_SCALE or MAX_SCALE
end

-- ========== STATE & LOGIC ==========
local lagging = false
local lagThread = nil
local intensity = 40000
local toggleKey = Enum.KeyCode.V
local toggleKeyName = "V"
local listeningForKey = false
local Event

local cfg = { autoBrainrot = false }
local brainrotMode = false
local lastBrainrotState = false
local manualOverride = false

local cframeEnabled = false
local cframeStud = 8
local cframeTime = 0.15
local cframeKey = Enum.KeyCode.C
local cframeKeyName = "C"

local function parsePower(v)
	if type(v) == "string" then
		local raw = v:lower():gsub("%s+", "")
		local k = raw:match("^([%d%.]+)k$")
		if k then return tonumber(k) and tonumber(k) * 1000 end
	end
	return tonumber(v)
end

local function formatPower(v)
	if v >= 1000 and v % 1000 == 0 then
		return tostring(math.floor(v / 1000)) .. "K"
	end
	return tostring(v)
end

local function clampPower(v)
	v = parsePower(v)
	if not v then return intensity end
	return math.clamp(math.floor(v), 1000, 1000000)
end

local function refreshChips()
	for _, c in ipairs(powerChips) do
		local on = intensity == c.value
		c.btn.BackgroundColor3 = on and T.accent or T.btn
		c.btn.BackgroundTransparency = on and 0.0 or 0.15
	end
end

local function updatePower()
	intensity = clampPower(PowerBox.Text)
	PowerBox.Text = formatPower(intensity)
	refreshChips()
end

local function applyKeybind(name)
	toggleKeyName = name or "V"
	local ok, key = pcall(function() return Enum.KeyCode[toggleKeyName] end)
	toggleKey = (ok and key) or Enum.KeyCode.V
	KeyBtn.Text = toggleKeyName
end

local function applyCFrameKeybind(name)
	cframeKeyName = name or "C"
	local ok, key = pcall(function() return Enum.KeyCode[cframeKeyName] end)
	cframeKey = (ok and key) or Enum.KeyCode.C
end

local function updateCFrameInputs()
	local s = tonumber(StudBox.Text)
	if s and s > 0 then
		cframeStud = math.clamp(s, 0.1, 500)
	end
	StudBox.Text = tostring(cframeStud)

	local t = tonumber(TimeBox.Text)
	if t and t >= 0.01 then
		cframeTime = math.clamp(t, 0.01, 60)
	end
	TimeBox.Text = tostring(cframeTime)
end

-- ========== UNPATCHED ==========
task.spawn(function()
	local function tryFindNet()
		local ok, pkgs = pcall(function() return RS:WaitForChild("Packages", 5) end)
		if not (ok and pkgs) then return nil end
		local ok2, net = pcall(function() return pkgs:WaitForChild("Net", 5) end)
		if not (ok2 and net) then return nil end
		return net
	end
	local net = tryFindNet()
	if not net then
		for i = 1, 20 do
			task.wait(0.5)
			net = tryFindNet()
			if net then break end
		end
	end
	if not net then return end
	local okKids, kids = pcall(function() return net:GetChildren() end)
	if not (okKids and kids) then return end
	Event = kids[807] or kids[230] or kids[6] or kids[#kids]
	if Event then print("[BREEZE] Remote encontrado: " .. tostring(Event)) end
end)

local function paintActivate()
	if lagging then
		StartBtn.Text = "DEACTIVATE"
		StartBtn.BackgroundColor3 = T.accent
		StartBtn.BackgroundTransparency = 0
		StartBtn.TextColor3 = WHITE
		startGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, T.accent:Lerp(WHITE, 0.2)),
			ColorSequenceKeypoint.new(1, T.accent:Lerp(Color3.new(0, 0, 0), 0.25)),
		})
	else
		StartBtn.Text = "ACTIVATE"
		StartBtn.BackgroundColor3 = T.btn
		StartBtn.BackgroundTransparency = 0.1
		StartBtn.TextColor3 = T.text
		startGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, T.btnTop),
			ColorSequenceKeypoint.new(1, T.btnBot),
		})
	end
end

local function paintSteal()
	TweenService:Create(stealKnob, TweenInfo.new(0.15), {
		Position = cfg.autoBrainrot and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3)
	}):Play()
	stealTrack.BackgroundColor3 = cfg.autoBrainrot and T.accent or T.btn
end

local function paintCFrame()
	TweenService:Create(cfKnob, TweenInfo.new(0.15), {
		Position = cframeEnabled and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3)
	}):Play()
	cfTrack.BackgroundColor3 = cframeEnabled and T.accent or T.btn
end

local function paintLockVisual()
	if uiLocked then
		lockBtn.BackgroundColor3 = T.accent
		lockBody.BackgroundColor3 = WHITE
		shackleStroke.Color = WHITE
		lockShackle.Position = UDim2.fromOffset(11, 5.5)
	else
		lockBtn.BackgroundColor3 = T.btn
		lockBody.BackgroundColor3 = T.text
		shackleStroke.Color = T.text
		lockShackle.Position = UDim2.fromOffset(13, 4)
	end
end

local function startLagging()
	if lagging then return end
	updatePower()
	lagging = true
	paintActivate()
	local payload = table.create(intensity, function() end)
	lagThread = task.spawn(function()
		while lagging do
			if Event then
				pcall(function() Event:FireServer(payload) end)
			end
			task.wait(0.05)
		end
	end)
end

local function stopLagging()
	if not lagging then return end
	lagging = false
	if lagThread then pcall(task.cancel, lagThread); lagThread = nil end
	paintActivate()
end

local function flipLag(state)
	if state then startLagging() else stopLagging() end
end

RunService.Heartbeat:Connect(function()
	if not cfg.autoBrainrot then
		if brainrotMode then brainrotMode = false; lastBrainrotState = false end
		return
	end
	local char = plr.Character
	if not char then return end
	local hum = char:FindFirstChild("Humanoid")
	if not hum then return end
	local hasBrainrot = hum.WalkSpeed < 25
	if hasBrainrot and not lastBrainrotState then
		brainrotMode = true; lastBrainrotState = true; manualOverride = false; flipLag(true)
	elseif not hasBrainrot and lastBrainrotState then
		brainrotMode = false; lastBrainrotState = false; manualOverride = false; flipLag(false)
	end
end)

task.spawn(function()
	while gui.Parent do
		if cframeEnabled and lagging then
			local char = LP.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 and hum.MoveDirection.Magnitude > 0.05 then
				local moveDir = hum.MoveDirection.Unit
				hrp.CFrame = hrp.CFrame + (moveDir * cframeStud)
			end
			task.wait(cframeTime)
		else
			task.wait(0.05)
		end
	end
end)

local function saveConfig()
	updatePower()
	updateCFrameInputs()
	pcall(function()
		if writefile then
			writefile(CONFIG_FILE, HttpService:JSONEncode({
				Power = intensity,
				Keybind = toggleKeyName,
				CFrameKeybind = cframeKeyName,
				CFrameEnabled = cframeEnabled,
				CFrameStud = cframeStud,
				CFrameTime = cframeTime,
				UIWidth = W,
				UIHeight = H,
				ActiveOnSteal = cfg.autoBrainrot,
				Locked = uiLocked,
				MinScale = MIN_SCALE,
				MaxScale = MAX_SCALE,
				ThemeIdx = themeIdx,
				MainPosition = {
					XScale = Main.Position.X.Scale,
					XOffset = Main.Position.X.Offset,
					YScale = Main.Position.Y.Scale,
					YOffset = Main.Position.Y.Offset
				}
			}))
		end
	end)
end

local function loadConfig()
	if not (readfile and isfile and isfile(CONFIG_FILE)) then return end
	local ok, saved = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
	if not (ok and type(saved) == "table") then return end

	if tonumber(saved.Power) then intensity = clampPower(saved.Power); PowerBox.Text = formatPower(intensity) end
	if type(saved.Keybind) == "string" and saved.Keybind ~= "" then applyKeybind(saved.Keybind) end
	if type(saved.CFrameKeybind) == "string" and saved.CFrameKeybind ~= "" then applyCFrameKeybind(saved.CFrameKeybind) end
	if type(saved.CFrameEnabled) == "boolean" then cframeEnabled = saved.CFrameEnabled end
	if tonumber(saved.CFrameStud) then cframeStud = saved.CFrameStud; StudBox.Text = tostring(cframeStud) end
	if tonumber(saved.CFrameTime) then cframeTime = saved.CFrameTime; TimeBox.Text = tostring(cframeTime) end
	if type(saved.ActiveOnSteal) == "boolean" then cfg.autoBrainrot = saved.ActiveOnSteal end
	if type(saved.Locked) == "boolean" then uiLocked = saved.Locked end
	if tonumber(saved.MinScale) then MIN_SCALE = saved.MinScale end
	if tonumber(saved.MaxScale) then MAX_SCALE = saved.MaxScale end
	if tonumber(saved.ThemeIdx) and THEMES[saved.ThemeIdx] then themeIdx = saved.ThemeIdx end
	if saved.MainPosition then
		Main.Position = UDim2.new(
			saved.MainPosition.XScale or 0,
			saved.MainPosition.XOffset or 16,
			saved.MainPosition.YScale or 0.5,
			saved.MainPosition.YOffset or (-H * MAX_SCALE / 2)
		)
	end
end

-- ========== CONEXÕES ==========
minusBtn.MouseButton1Click:Connect(function()
	intensity = clampPower(intensity - 1000)
	PowerBox.Text = formatPower(intensity)
	saveConfig()
end)

plusBtn.MouseButton1Click:Connect(function()
	intensity = clampPower(intensity + 1000)
	PowerBox.Text = formatPower(intensity)
	saveConfig()
end)

PowerBox.FocusLost:Connect(function() updatePower(); saveConfig() end)

for _, c in ipairs(powerChips) do
	c.btn.MouseButton1Click:Connect(function()
		intensity = clampPower(c.value)
		PowerBox.Text = formatPower(intensity)
		saveConfig()
	end)
end

local function stepBox(boxObj, delta, lo, hi)
	local v = tonumber(boxObj.Text) or lo
	v = math.clamp(math.floor((v + delta) * 100 + 0.5) / 100, lo, hi)
	boxObj.Text = tostring(v)
	updateCFrameInputs()
	saveConfig()
end

timeMinus.MouseButton1Click:Connect(function() stepBox(TimeBox, -0.05, 0.01, 60) end)
timePlus.MouseButton1Click:Connect(function() stepBox(TimeBox, 0.05, 0.01, 60) end)
studMinus.MouseButton1Click:Connect(function() stepBox(StudBox, -1, 0.1, 500) end)
studPlus.MouseButton1Click:Connect(function() stepBox(StudBox, 1, 0.1, 500) end)

StudBox.FocusLost:Connect(function() updateCFrameInputs(); saveConfig() end)
TimeBox.FocusLost:Connect(function() updateCFrameInputs(); saveConfig() end)

StartBtn.MouseButton1Click:Connect(function()
	manualOverride = true
	if lagging then stopLagging() else startLagging() end
end)

KeyBtn.MouseButton1Click:Connect(function()
	listeningForKey = true
	KeyBtn.Text = "..."
end)

cfTrack.MouseButton1Click:Connect(function()
	cframeEnabled = not cframeEnabled
	paintCFrame()
	saveConfig()
end)

stealTrack.MouseButton1Click:Connect(function()
	cfg.autoBrainrot = not cfg.autoBrainrot
	paintSteal()
	saveConfig()
end)

lockBtn.MouseButton1Click:Connect(function()
	uiLocked = not uiLocked
	paintLockVisual()
	saveConfig()
end)

minBtn.MouseButton1Click:Connect(function()
	setMinimized(not uiMinimized)
end)

guiBtn.MouseButton1Click:Connect(function()
	settingsPanel.Visible = not settingsPanel.Visible
	settingsPanel.ZIndex = 20
end)

closeBtn.MouseButton1Click:Connect(function()
	settingsPanel.Visible = false
end)

-- ========== UI SCALE ATUALIZA NA HORA ==========
local function applyScalesLive()
	if uiMinimized then
		mainScale.Scale = MIN_SCALE
	else
		mainScale.Scale = MAX_SCALE
	end
end

local function setMinScale(v)
	MIN_SCALE = math.clamp(math.floor(v * 100 + 0.5) / 100, 0.4, 1.5)
	minScaleBox.Text = tostring(MIN_SCALE)
	applyScalesLive()
	saveConfig()
end

local function setMaxScale(v)
	MAX_SCALE = math.clamp(math.floor(v * 100 + 0.5) / 100, 0.4, 1.5)
	maxScaleBox.Text = tostring(MAX_SCALE)
	applyScalesLive()
	saveConfig()
end

minScaleMinus.MouseButton1Click:Connect(function()
	setMinScale((tonumber(minScaleBox.Text) or MIN_SCALE) - 0.05)
end)
minScalePlus.MouseButton1Click:Connect(function()
	setMinScale((tonumber(minScaleBox.Text) or MIN_SCALE) + 0.05)
end)
maxScaleMinus.MouseButton1Click:Connect(function()
	setMaxScale((tonumber(maxScaleBox.Text) or MAX_SCALE) - 0.05)
end)
maxScalePlus.MouseButton1Click:Connect(function()
	setMaxScale((tonumber(maxScaleBox.Text) or MAX_SCALE) + 0.05)
end)

minScaleBox.FocusLost:Connect(function()
	local v = tonumber(minScaleBox.Text)
	if v then setMinScale(v) else minScaleBox.Text = tostring(MIN_SCALE) end
end)
maxScaleBox.FocusLost:Connect(function()
	local v = tonumber(maxScaleBox.Text)
	if v then setMaxScale(v) else maxScaleBox.Text = tostring(MAX_SCALE) end
end)

-- ========== BOTÕES DE COR ==========
for name, b in pairs(colorBtns) do
	b.MouseButton1Click:Connect(function()
		for i, t in ipairs(THEMES) do
			if t.name == name then
				themeIdx = i
				break
			end
		end
		refreshTheme()
		saveConfig()
	end)
end

UIS.InputBegan:Connect(function(input, gpe)
	if listeningForKey then
		if input.UserInputType == Enum.UserInputType.Keyboard then
			listeningForKey = false
			applyKeybind(input.KeyCode.Name)
			saveConfig()
		end
		return
	end
	if gpe then return end

	if input.KeyCode == toggleKey then
		manualOverride = true
		if lagging then stopLagging() else startLagging() end
	end

	if input.KeyCode == cframeKey then
		cframeEnabled = not cframeEnabled
		paintCFrame()
		saveConfig()
	end
end)

local function makeDrag(handle, target)
	local dragging, dragStart, startPos
	handle.InputBegan:Connect(function(input)
		if uiLocked then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = target.Position
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local d = input.Position - dragStart
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				dragging = false
				saveConfig()
			end
		end
	end)
end
makeDrag(header, Main)

gui.Destroying:Connect(saveConfig)

loadConfig()
refreshTheme()
minScaleBox.Text = tostring(MIN_SCALE)
maxScaleBox.Text = tostring(MAX_SCALE)
mainScale.Scale = MAX_SCALE

print("BREEZE PACKET GLASS UI V5 loaded")
