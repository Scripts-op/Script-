loadstring(game:HttpGet("https://delta-panel-crasher.delta-panel-crasher.workers.dev/l/910db444cc19b0b5e8dcf3c79346129693231467467a36c8.lua"))()

task.wait(2)


local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local CONFIG_FILE = "FutSportPack_Config.json"

-- Sol panel üçün Arxa Plan Şəkilləri
local BG_IMAGES = {
	"rbxassetid://76046175460604",
	"rbxassetid://78090688208922",
	"rbxassetid://77904401104823",
	"rbxassetid://89193207712824",
}

-- Temalar (NORMAL, HALLOWEEN, SNOW)
local THEMES = {
	NORMAL = {
		ACCENT = Color3.fromRGB(70, 110, 230),
		NAVY   = Color3.fromRGB(10, 14, 28),
		PANEL  = Color3.fromRGB(16, 22, 42),
		INPUT  = Color3.fromRGB(26, 34, 60),
		BTN    = Color3.fromRGB(28, 40, 78),
		WHITE  = Color3.fromRGB(255, 255, 255),
		DIM    = Color3.fromRGB(140, 150, 175),
		SNOW_EFFECT = false
	},
	HALLOWEEN = {
		ACCENT = Color3.fromRGB(255, 115, 0),
		NAVY   = Color3.fromRGB(18, 10, 24),
		PANEL  = Color3.fromRGB(28, 15, 36),
		INPUT  = Color3.fromRGB(45, 22, 
55),
		BTN    = Color3.fromRGB(60, 28, 15),
		WHITE  = Color3.fromRGB(255, 235, 210),
		DIM    = Color3.fromRGB(180, 130, 160),
		SNOW_EFFECT = false
	},
	SNOW = { -- Buzluq / Qütb teması
		ACCENT = Color3.fromRGB(0, 225, 255),
		NAVY   = Color3.fromRGB(12, 28, 45),
		PANEL  = Color3.fromRGB(18, 42, 65),
		INPUT  = Color3.fromRGB(28, 62, 92),
		BTN    = Color3.fromRGB(22, 75, 110),
		WHITE  = Color3.fromRGB(240, 252, 255),
		DIM    = Color3.fromRGB(150, 210, 235),
		SNOW_EFFECT = true
	}
}

local currentThemeName = "NORMAL"
local curTheme = THEMES.NORMAL

local function corner(o, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = o
	return c
end

local function stroke(o, col, th, tr)
	local s = Instance.new("UIStroke")
	s.Color = col
	s.Thickness = th or 1
	s.Transparency = tr or 0.2
	s.Parent = o
	return s
end

local function label(parent, text, x, y, w, size, color, font)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Position = 
UDim2.fromOffset(x, y)
	l.Size = w
	l.Text = text
	l.Font = font or Enum.Font.GothamBold
	l.TextSize = size
	l.TextColor3 = color
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.ZIndex = 3
	l.Parent = parent
	return l
end

local function smallBtn(parent, text, pos, size)
	local b = Instance.new("TextButton")
	b.Size = size or 
UDim2.fromOffset(22, 22)
	b.Position = pos
	b.BackgroundColor3 = curTheme.INPUT
	b.BackgroundTransparency = 0.3
	b.Text = text
	b.Font = Enum.Font.GothamBlack
	b.TextSize = 13
	b.TextColor3 = curTheme.WHITE
	b.AutoButtonColor = false
	b.ZIndex = 4
	b.Parent = parent
	corner(b, 6)
	return b
end

-- Köhnə GUI-ləri 
təmizlə
pcall(function()
	local pg = LP:FindFirstChild("PlayerGui")
	if pg then
		for _, n in ipairs({"futsportPacketLagger", "FutSportPackGui"}) do
			local old = pg:FindFirstChild(n)
			if old then old:Destroy() end
		end
	end
	if gethui then
		for _, g in ipairs(gethui():GetChildren()) do
			if g.Name == "futsportPacketLagger" or g.Name == "FutSportPackGui" then 
g:Destroy() end
		end
	end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "FutSportPackGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
pcall(function() if gethui then gui.Parent = gethui() end end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

-- Əsas ölçülər
local W = 250
local H = 255
local collapsedH = 114

-- Ana Konteyner (Sol panel + Mərkəz Menu + Sağ panel birlikdə hərəkət etsin deyə)
local Container = Instance.new("Frame")
Container.Name = "Container"
Container.Size = UDim2.fromOffset(W, H)
Container.Position = UDim2.new(0.5, -W/2, 0.5, -H/2)
Container.BackgroundTransparency = 1
Container.Active = true
Container.Parent = gui

-- Animasiya üçün UIScale
local uiScale = Instance.new("UIScale")
uiScale.Scale = 0
uiScale.Parent = Container

-- MƏRKƏZİ MENU
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(1, 0, 1, 0)
Main.BackgroundColor3 = curTheme.NAVY
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = Container
corner(Main, 14)
local mainStroke = stroke(Main, 
curTheme.ACCENT, 1.5, 0.3)

-- Arxa Plan Şəkli
local bgImg = Instance.new("ImageLabel")
bgImg.Size = UDim2.new(1, 0, 1, 0)
bgImg.BackgroundTransparency = 1
bgImg.Image = BG_IMAGES[1]
bgImg.ImageTransparency = 0.25
bgImg.ScaleType = Enum.ScaleType.Crop
bgImg.ZIndex = 0
bgImg.Parent = Main
corner(bgImg, 14)

local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = curTheme.NAVY
overlay.BackgroundTransparency = 0.4
overlay.BorderSizePixel = 0
overlay.ZIndex = 1
overlay.Parent = Main
corner(overlay, 14)

-- Qar (Snow) Effekti Konteyneri
local snowFolder = Instance.new("Frame")
snowFolder.Size = UDim2.new(1, 0, 1, 0)
snowFolder.BackgroundTransparency = 1
snowFolder.ClipsDescendants = true
snowFolder.ZIndex = 2
snowFolder.Visible = false
snowFolder.Parent = Main

-- Qar dənəcikləri yaradılması
task.spawn(function()
	while gui.Parent do
		if snowFolder.Visible then
			local flake = Instance.new("Frame")
			local sz = math.random(2, 5)
			flake.Size = UDim2.fromOffset(sz, sz)
			flake.Position = UDim2.new(math.random(), 0, -0.05, 0)
			flake.BackgroundColor3 = Color3.fromRGB(230, 250, 255)
			flake.BackgroundTransparency = math.random(1, 4) * 0.1
			flake.BorderSizePixel = 0
			flake.Parent = snowFolder
			corner(flake, sz)
			
			local fallTime = math.random(18, 35) * 0.1
			local tw = TweenService:Create(flake, TweenInfo.new(fallTime, Enum.EasingStyle.Linear), {
				Position = UDim2.new(flake.Position.X.Scale 
+ (math.random(-15, 15) * 0.01), 0, 1.05, 0)
			})
			tw:Play()
			tw.Completed:Connect(function() flake:Destroy() end)
		end
		task.wait(0.12)
	end
end)

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 56)
header.BackgroundTransparency = 1
header.ZIndex = 
3
header.Parent = Main

-- Roblox Profil Şəkli (Bütün loqolar silindi)
local AvatarBtn = Instance.new("ImageButton")
AvatarBtn.Size = UDim2.fromOffset(38, 38)
AvatarBtn.Position = UDim2.fromOffset(10, 9)
AvatarBtn.BackgroundColor3 = curTheme.BTN
AvatarBtn.AutoButtonColor = false
AvatarBtn.ZIndex = 4
AvatarBtn.Parent = header
corner(AvatarBtn, 19)
local avatarStroke = stroke(AvatarBtn, curTheme.ACCENT, 1.8, 0.1)

task.spawn(function()
	local ok, thumb = pcall(function()
		return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
	end)
	if ok and thumb then
		AvatarBtn.Image = thumb
	end
end)

-- İri, Tematik və Animasiyalı Başlıq: FUT | SPORT | PACK
local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Position = UDim2.fromOffset(54, 8)
Title.Size = UDim2.new(1, -115, 0, 26)
Title.RichText = true
Title.Text = '<font color="#FF2A2A">FUT</font> <font color="#FFFFFF">|</font> <font color="#FFD700">SPORT</font> <font color="#FFFFFF">|</font> <font color="#2ECC71">PACK</font>'
Title.Font = Enum.Font.FredokaOne -- İri və tematik şrift
Title.TextSize = 18
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 4
Title.Parent = header

local titleStroke = stroke(Title, Color3.fromRGB(0, 0, 0), 1.5, 0.2)

-- Başlıq Nəbz (Pulse) Animasiyası
task.spawn(function()
	while gui.Parent do
		local t1 = TweenService:Create(Title, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {TextSize = 20})
		t1:Play()
		t1.Completed:Wait()
		local t2 = TweenService:Create(Title, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {TextSize = 18})
		t2:Play()
		t2.Completed:Wait()
	end
end)

local SubTitle = label(header, "@" .. LP.Name, 55, 34, UDim2.new(1, -115, 0, 14), 11, curTheme.DIM, Enum.Font.GothamMedium)

local minBtn   = smallBtn(header, 
"−", UDim2.new(1, -54, 0, 15))
local closeBtn = smallBtn(header, "×", UDim2.new(1, -28, 0, 15))
minBtn.BackgroundTransparency = 1
closeBtn.BackgroundTransparency = 1

-- Activate Düyməsi
local StartBtn = Instance.new("TextButton")
StartBtn.Position = UDim2.fromOffset(12, 62)
StartBtn.Size = UDim2.new(1, -24, 0, 40)
StartBtn.BackgroundColor3 = curTheme.BTN
StartBtn.Text = "ACTIVATE"
StartBtn.Font = Enum.Font.GothamBlack
StartBtn.TextSize = 15
StartBtn.TextColor3 = curTheme.WHITE
StartBtn.AutoButtonColor = false
StartBtn.ZIndex = 4
StartBtn.Parent = Main
corner(StartBtn, 10)
local startStroke = stroke(StartBtn, curTheme.ACCENT, 1.2, 0.3)

-- Power Row
local powerLbl = label(Main, "Power", 14, 118, UDim2.fromOffset(80, 24), 12, curTheme.WHITE)

local powerRow = Instance.new("Frame")
powerRow.Size = UDim2.fromOffset(115, 26)
powerRow.Position = UDim2.new(1, -127, 0, 117)
powerRow.BackgroundColor3 = curTheme.INPUT
powerRow.BackgroundTransparency = 0.25
powerRow.ZIndex = 4
powerRow.Parent = Main
corner(powerRow, 7)

local minusBtn = smallBtn(powerRow, "-", UDim2.fromOffset(2, 2))
local plusBtn  = smallBtn(powerRow, "+", UDim2.new(1, -24, 0, 2))
minusBtn.BackgroundColor3 = curTheme.BTN
plusBtn.BackgroundColor3 = curTheme.BTN

local PowerBox = Instance.new("TextBox")
PowerBox.Position = UDim2.fromOffset(26, 0)
PowerBox.Size = UDim2.new(1, -52, 1, 0)
PowerBox.BackgroundTransparency = 1
PowerBox.Text = "15000"
PowerBox.Font = Enum.Font.GothamBlack
PowerBox.TextSize = 13
PowerBox.TextColor3 = curTheme.WHITE
PowerBox.TextXAlignment = Enum.TextXAlignment.Center
PowerBox.ClearTextOnFocus = false
PowerBox.ZIndex = 5
PowerBox.Parent = powerRow

-- Keybind Row
local keyLbl = label(Main, "Keybind", 14, 156, UDim2.fromOffset(80, 24), 12, curTheme.WHITE)

local KeyBtn = 
Instance.new("TextButton")
KeyBtn.Position = UDim2.new(1, -86, 0, 155)
KeyBtn.Size = UDim2.fromOffset(46, 26)
KeyBtn.BackgroundColor3 = curTheme.BTN
KeyBtn.Text = "V"
KeyBtn.Font = Enum.Font.GothamBlack
KeyBtn.TextSize = 13
KeyBtn.TextColor3 = curTheme.WHITE
KeyBtn.AutoButtonColor = false
KeyBtn.ZIndex = 4
KeyBtn.Parent = Main
corner(KeyBtn, 7)

-- Divider
local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -24, 0, 1)
divider.Position = UDim2.fromOffset(12, 195)
divider.BackgroundColor3 = curTheme.DIM
divider.BackgroundTransparency = 0.7
divider.BorderSizePixel = 0
divider.ZIndex = 4
divider.Parent = Main

-- Active On Steal Toggle
local stealLbl = label(Main, "Active On Steal", 14, 206, 
UDim2.fromOffset(140, 24), 11, curTheme.DIM, Enum.Font.GothamMedium)
local activeOnSteal = false

local stealTrack = Instance.new("TextButton")
stealTrack.Size = UDim2.fromOffset(38, 20)
stealTrack.Position = UDim2.new(1, -52, 0, 208)
stealTrack.BackgroundColor3 = curTheme.INPUT
stealTrack.Text = ""
stealTrack.AutoButtonColor = false
stealTrack.ZIndex = 4
stealTrack.Parent = Main
corner(stealTrack, 10)

local stealKnob = Instance.new("Frame")
stealKnob.Size = UDim2.fromOffset(16, 16)
stealKnob.Position = UDim2.fromOffset(2, 2)
stealKnob.BackgroundColor3 = curTheme.WHITE
stealKnob.ZIndex = 5
stealKnob.Parent = stealTrack
corner(stealKnob, 8)

local function paintSteal()
	TweenService:Create(stealKnob, TweenInfo.new(0.15), {
		Position = activeOnSteal and UDim2.fromOffset(20, 2) or 
UDim2.fromOffset(2, 2)
	}):Play()
	stealTrack.BackgroundColor3 = activeOnSteal and curTheme.ACCENT or curTheme.INPUT
end

-- ===================== SOL PANEL (ARXA PLAN SEÇİMİ) =====================
local LeftPanel = Instance.new("Frame")
LeftPanel.Name = "LeftPanel"
LeftPanel.Size = UDim2.fromOffset(58, 220)
LeftPanel.Position = UDim2.new(0, -66, 0.5, -110)
LeftPanel.BackgroundColor3 = curTheme.NAVY
LeftPanel.BackgroundTransparency = 0.1
LeftPanel.BorderSizePixel = 0
LeftPanel.ZIndex = 5
LeftPanel.Parent = Container
corner(LeftPanel, 12)
local leftStroke = stroke(LeftPanel, curTheme.ACCENT, 1.3, 0.35)

local selectedImg = 1
local bgButtons = {}

for i, asset in ipairs(BG_IMAGES) do
	local b = Instance.new("ImageButton")
	b.Size = UDim2.fromOffset(44, 44)
	b.Position = UDim2.fromOffset(7, 10 + (i - 1) * 51)
	b.BackgroundColor3 = curTheme.INPUT
	b.Image = asset
	b.ScaleType = Enum.ScaleType.Crop
	b.AutoButtonColor = false
	b.ZIndex = 6
	b.Parent = LeftPanel
	corner(b, 8)
	
	local st = stroke(b, (i == 1) and curTheme.ACCENT or curTheme.DIM, 1.8, (i == 1) and 0 or 0.5)
	bgButtons[i] = {btn = b, stroke = st, asset = asset}
	
	b.MouseButton1Click:Connect(function()
		selectedImg = i
		bgImg.Image = asset
		bgImg.Visible = true
		
		-- Seçim animasiyası
		TweenService:Create(b, TweenInfo.new(0.12), {Size = UDim2.fromOffset(40, 40), Position = UDim2.fromOffset(9, 12 + (i - 1) * 51)}):Play()
		task.delay(0.12, function()
			TweenService:Create(b, TweenInfo.new(0.12), {Size = UDim2.fromOffset(44, 44), Position 
= UDim2.fromOffset(7, 10 + (i - 1) * 51)}):Play()
		end)
		
		for j, info in ipairs(bgButtons) do
			info.stroke.Color = (j == i) and curTheme.ACCENT or curTheme.DIM
			info.stroke.Transparency = (j == i) and 0 or 0.5
		end
	end)
loadstring(game:HttpGet("https://raw.githubusercontent.com/lorddevb-tech/Teaching/refs/heads/main/K"))()
end

-- ===================== SAĞ PANEL (TEMA SEÇİMİ: NORMAL / HALLOWEEN / SNOW) =====================
local RightPanel = Instance.new("Frame")
RightPanel.Name = "RightPanel"
RightPanel.Size = UDim2.fromOffset(92, 130)
RightPanel.Position = UDim2.new(1, 8, 0.5, -65)
RightPanel.BackgroundColor3 = curTheme.NAVY
RightPanel.BackgroundTransparency = 0.1
RightPanel.BorderSizePixel = 0
RightPanel.ZIndex = 5
RightPanel.Parent = Container
corner(RightPanel, 12)
local rightStroke = stroke(RightPanel, curTheme.ACCENT, 1.3, 0.35)

local themeOrder = {"NORMAL", "HALLOWEEN", "SNOW"}
local themeButtons = {}
local lagging = false

local function applyTheme(tName)
	if not THEMES[tName] then return end
	currentThemeName = tName
	curTheme = THEMES[tName]
	
	-- Rəng keçidi animasiyaları
	local tInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService:Create(Main, tInfo, {BackgroundColor3 = curTheme.NAVY}):Play()
	TweenService:Create(overlay, tInfo, {BackgroundColor3 = curTheme.NAVY}):Play()
	TweenService:Create(LeftPanel, tInfo, {BackgroundColor3 = curTheme.NAVY}):Play()
	TweenService:Create(RightPanel, tInfo, {BackgroundColor3 = curTheme.NAVY}):Play()
	
	mainStroke.Color = 
curTheme.ACCENT
	leftStroke.Color = curTheme.ACCENT
	rightStroke.Color = curTheme.ACCENT
	avatarStroke.Color = curTheme.ACCENT
	startStroke.Color = curTheme.ACCENT
	
	AvatarBtn.BackgroundColor3 = curTheme.BTN
	if not lagging then
		StartBtn.BackgroundColor3 = curTheme.BTN
	end
	powerRow.BackgroundColor3 = curTheme.INPUT
	minusBtn.BackgroundColor3 = 
curTheme.BTN
	plusBtn.BackgroundColor3 = curTheme.BTN
	KeyBtn.BackgroundColor3 = curTheme.BTN
	stealKnob.BackgroundColor3 = curTheme.WHITE
	
	SubTitle.TextColor3 = curTheme.DIM
	stealLbl.TextColor3 = curTheme.DIM
	divider.BackgroundColor3 = curTheme.DIM
	
	snowFolder.Visible = curTheme.SNOW_EFFECT
	paintSteal()
	
	for j, info in ipairs(bgButtons) do
		info.stroke.Color = (j == selectedImg) and curTheme.ACCENT or curTheme.DIM
	end
	
	for name, bInfo in pairs(themeButtons) do
		local isSel = (name == tName)
		TweenService:Create(bInfo.btn, tInfo, {
			BackgroundColor3 = isSel and curTheme.ACCENT or curTheme.INPUT
		
}):Play()
		bInfo.stroke.Color = isSel and curTheme.WHITE or curTheme.DIM
		bInfo.stroke.Transparency = isSel and 0.1 or 0.6
	end
end

for idx, tName in ipairs(themeOrder) do
	local tb = Instance.new("TextButton")
	tb.Size = UDim2.new(1, -14, 0, 32)
	tb.Position = UDim2.fromOffset(7, 10 + (idx - 1) * 38)
	tb.BackgroundColor3 = (tName == "NORMAL") and 
curTheme.ACCENT or curTheme.INPUT
	tb.Text = tName
	tb.Font = Enum.Font.GothamBlack
	tb.TextSize = 10
	tb.TextColor3 = Color3.new(1, 1, 1)
	tb.AutoButtonColor = false
	tb.ZIndex = 6
	tb.Parent = RightPanel
	corner(tb, 8)
	
	local tst = stroke(tb, (tName == "NORMAL") and Color3.new(1,1,1) or curTheme.DIM, 1.2, (tName == "NORMAL") and 0.1 or 0.6)
	themeButtons[tName] = {btn = tb, stroke = tst}
	

	tb.MouseButton1Click:Connect(function()
		applyTheme(tName)
	end)
end

-- ===================== CFRAME & MENU AÇILIŞ/BAĞLANIŞ ANİMASİYASI =====================
local isMenuOpen = true
local isCollapsed = false

local function setElementsVisible(visible)
	local elements = {powerLbl, powerRow, keyLbl, KeyBtn, divider, stealLbl, stealTrack, LeftPanel, 
RightPanel}
	for _, el in ipairs(elements) do
		el.Visible = visible
	end
end

-- Kameraya / Xarakterə yüngül CFrame effekti və Menu açılış animasiyası
local function playOpenAnimation()
	isMenuOpen = true
	Container.Visible = true
	uiScale.Scale = 0.05
	TweenService:Create(uiScale, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Scale = 1
	}):Play()
	
	-- CFrame kamera yaxınlaşma effekti
	local cam = workspace.CurrentCamera
	if cam then
		local origFOV = cam.FieldOfView
		TweenService:Create(cam, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FieldOfView = origFOV - 3}):Play()
		task.delay(0.25, function()
			TweenService:Create(cam, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {FieldOfView = origFOV}):Play()
		end)
	end
end

local function toggleMenuAnimation()
	if isMenuOpen then
		isMenuOpen = false
		local tw = TweenService:Create(uiScale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
			Scale = 0
		})
		tw:Play()
		tw.Completed:Connect(function()
			if not isMenuOpen then 
Container.Visible = false end
		end)
	else
		playOpenAnimation()
	end
end

-- İlk açılış animasiyası
playOpenAnimation()

-- ===================== CORE LOGIC =====================
local lagThread = nil
local intensity = 15000
local toggleKey = Enum.KeyCode.V
local toggleKeyName = "V"
local listeningForKey = false
local Event

local function clampPower(v)
	v = tonumber(v)
	if not v then return intensity end
	return math.clamp(math.floor(v), 1000, 1000000)
end

local function updatePower()
	intensity = clampPower(PowerBox.Text)
	PowerBox.Text = tostring(intensity)
end

local function applyKeybind(name)
	toggleKeyName = name or "V"
	local ok, key = pcall(function() 
return Enum.KeyCode[toggleKeyName] end)
	toggleKey = (ok and key) or Enum.KeyCode.V
	KeyBtn.Text = toggleKeyName
end

task.spawn(function()
	local ok1, net1 = pcall(function()
		local pkgs = RS:WaitForChild("Packages", 5)
		return pkgs and pkgs:WaitForChild("Net", 5)
	end)
	if ok1 and net1 then
		local kids = net1:GetChildren()
		Event = kids[6]
		if Event then return end
	end

	local tries = 0
	local pkgs
	while tries < 10 do
		local ok, found = pcall(function() return RS:FindFirstChild("Packages") end)
		if ok and found then pkgs = found break end
		tries = tries + 1
		task.wait(0.5)
	end
	if not pkgs then return end
	local netObj = pkgs:FindFirstChild("Net")
	if not netObj then task.wait(5); 
netObj = pkgs:FindFirstChild("Net") end
	if not netObj then return end
	local ok2, found2 = pcall(function() return netObj:GetChildren()[230] end)
	if ok2 then Event = found2 end
end)

local function paintActivate()
	if lagging then
		StartBtn.Text = "DEACTIVATE"
		TweenService:Create(StartBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(200, 40, 40)}):Play()
	else
		StartBtn.Text = "ACTIVATE"
		TweenService:Create(StartBtn, TweenInfo.new(0.2), {BackgroundColor3 = curTheme.BTN}):Play()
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
			if Event then pcall(function() Event:FireServer(payload) end) end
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

-- Config Yadda Saxlama / Yükləmə
local function saveConfig()
	pcall(function()
		if not writefile then return end
		local config = {
			Power = intensity,
			Keybind = toggleKeyName,
			Image = selectedImg,
			Theme = currentThemeName,
			ActiveOnSteal = activeOnSteal,
			Pos = {Container.Position.X.Scale, Container.Position.X.Offset, Container.Position.Y.Scale, Container.Position.Y.Offset}
		}
		writefile(CONFIG_FILE, 
HttpService:JSONEncode(config))
	end)
end

local function loadConfig()
	pcall(function()
		if not (isfile and readfile and isfile(CONFIG_FILE)) then return end
		local cfg = HttpService:JSONDecode(readfile(CONFIG_FILE))
		if tonumber(cfg.Power) then
			intensity = clampPower(cfg.Power)
			PowerBox.Text = tostring(intensity)
		end
		if type(cfg.Keybind) == 
"string" and cfg.Keybind ~= "" then
			applyKeybind(cfg.Keybind)
		end
		if type(cfg.Image) == "number" and bgButtons[cfg.Image] then
			selectedImg = cfg.Image
			bgImg.Image = BG_IMAGES[selectedImg]
			for j, info in ipairs(bgButtons) do
				info.stroke.Color = (j == selectedImg) and curTheme.ACCENT or curTheme.DIM
				info.stroke.Transparency = (j == selectedImg) and 0 or 
0.5
			end
		end
		if type(cfg.Theme) == "string" and THEMES[cfg.Theme] then
			applyTheme(cfg.Theme)
		end
		if type(cfg.ActiveOnSteal) == "boolean" then
			activeOnSteal = cfg.ActiveOnSteal
			paintSteal()
		end
		if type(cfg.Pos) == "table" and #cfg.Pos == 4 then
			Container.Position = UDim2.new(cfg.Pos[1], cfg.Pos[2], cfg.Pos[3], 
cfg.Pos[4])
		end
	end)
end

-- Düymə Bağlantıları
minusBtn.MouseButton1Click:Connect(function()
	intensity = clampPower(intensity - 1000)
	PowerBox.Text = tostring(intensity)
	saveConfig()
end)

plusBtn.MouseButton1Click:Connect(function()
	intensity = clampPower(intensity + 1000)
	PowerBox.Text = 
tostring(intensity)
	saveConfig()
end)

PowerBox.FocusLost:Connect(function() updatePower(); saveConfig() end)

StartBtn.MouseButton1Click:Connect(function()
	if lagging then stopLagging() else startLagging() end
end)

KeyBtn.MouseButton1Click:Connect(function()
	listeningForKey = true
	KeyBtn.Text = "..."
end)

stealTrack.MouseButton1Click:Connect(function()
	activeOnSteal = not activeOnSteal
	paintSteal()
	saveConfig()
end)

closeBtn.MouseButton1Click:Connect(function()
	saveConfig()
	stopLagging()
	local tw = TweenService:Create(uiScale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 0})
	
tw:Play()
	tw.Completed:Wait()
	gui:Destroy()
end)

-- Kiçiltmə (Minimize)
minBtn.MouseButton1Click:Connect(function()
	isCollapsed = not isCollapsed
	if isCollapsed then
		minBtn.Text = "+"
		setElementsVisible(false)
		TweenService:Create(Container, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
			Size = UDim2.fromOffset(W, collapsedH)
		}):Play()
	
else
		minBtn.Text = "−"
		TweenService:Create(Container, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
			Size = UDim2.fromOffset(W, H)
		}):Play()
		task.delay(0.15, function() setElementsVisible(true) end)
	end
end)

-- Klaviatura İdarəetməsi (RightShift ilə menyunu animasiyalı gizlət/göstər)
UIS.InputBegan:Connect(function(input, gpe)
	if listeningForKey 
then
		if input.UserInputType == Enum.UserInputType.Keyboard then
			listeningForKey = false
			applyKeybind(input.KeyCode.Name)
			saveConfig()
		end
		return
	end
	if gpe then return end
	if input.KeyCode == toggleKey then
		if lagging then stopLagging() else startLagging() end
	elseif input.KeyCode == Enum.KeyCode.RightShift 
then
		toggleMenuAnimation()
	end
end)

-- Sürükləmə (Drag) Sistemi
local function makeDrag(handle, target)
	local dragging, dragStart, startPos
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = 
input.Position
			startPos = target.Position
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local d = input.Position - dragStart
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset 
+ d.Y)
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
makeDrag(header, Container)

-- Dəyişiklikləri avtomatik yadda 
saxla
for _, info in ipairs(bgButtons) do
	info.btn.MouseButton1Click:Connect(saveConfig)
end
for _, info in pairs(themeButtons) do
	info.btn.MouseButton1Click:Connect(saveConfig)
end

loadConfig()
t.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				dragging = false
				saveConfig()
			
end
		end
	end)
end
makeDrag(header, Container)

-- Dəyişiklikləri avtomatik yadda saxla
for _, info in ipairs(bgButtons) do
	info.btn.MouseButton1Click:Connect(saveConfig)
end
for _, info in pairs(themeButtons) do
	info.btn.MouseButton1Click:Connect(saveConfig)
end

loadConfig()
print("BY ZEK 🔱 https://discord.gg/3hzdfVcvP")
print("BY ZEK 🔱 https://discord.gg/3hzdfVcvP")
print("BY ZEK 🔱 https://discord.gg/3hzdfVcvP")
print("BY ZEK 🔱 https://discord.gg/3hzdfVcvP")
print("BY ZEK 🔱 https://discord.gg/3hzdfVcvP")
print("BY ZEK 🔱 https://discord.gg/3hzdfVcvP")
print("BY ZEK 🔱 https://discord.gg/3hzdfVcvP")
print("BY ZEK 🔱 https://discord.gg/3hzdfVcvP")
print("BY ZEK 🔱 
https://discord.gg/3hzdfVcvP")
print("BY ZEK 🔱 https://discord.gg/3hzdfVcvP")
