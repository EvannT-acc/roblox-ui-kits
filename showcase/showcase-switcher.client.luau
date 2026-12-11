-- Showcase switcher: shows one UI kit at a time.
-- Players start in the hub, press E at a glass booth to open a kit, and press the HUB button (top left)
-- to come back to the spot they left from. Every kit area sits far from the others, so each one is seen on its own.
-- In Studio only, L shows or hides the player list (it is hidden for clean screenshots).
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local IS_STUDIO = RunService:IsStudio()
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local hub = workspace:WaitForChild("ShowcaseHub")
local stage = hub:WaitForChild("Stage")

local function at(position, lookAt)
	return CFrame.lookAt(position, lookAt)
end

-- every mode: the ScreenGuis it shows, where it takes the player, and the hint shown on arrival
-- place = nil keeps the player where they are, "stage" uses the stage for screen-only kits
local MODES = {
	hub = { title = "HUB", guis = {}, place = "hub", hint = "Press E at a glass booth to try a kit" },
	-- the title screen has its own camera, so the player stays where they are;
	-- PLAY closes it, E at the booth opens it again, HUB goes back
	mainmenu = { title = "MAIN MENU", guis = {}, hint = "Try PLAY, SETTINGS and CREDITS, then press HUB to go back" },
	hud = { title = "HUD KIT", guis = { "MainHUD" }, place = "stage", hint = "Click the buttons on the left and right" },
	buttons = { title = "SHOP AND INDEX BUTTONS", guis = { "Ui Buttons" }, place = "stage", hint = "Hover and click the buttons" },
	roll = { title = "ROLL AND REWARD REVEAL", guis = { "Roll" }, place = "stage", hint = "Press ROLL at the bottom of the screen" },
	skill = { title = "SKILL TREE", guis = { "SkillTree" }, place = "stage", hint = "Press K or the tree button to open it" },
	admin = { title = "ADMIN PANEL", guis = { "AdminPanel" }, place = "stage", hint = "Press F2 or click the crown on the right" },
	nametag = { title = "NAMETAGS", guis = { "RolesPanel" }, place = "stage", tags = true, hint = "Look at the tag above your head" },
	shine = { title = "SQUARE SHINE BUTTONS", guis = { "Shop Rebirth UI" }, place = "stage", hint = "Hover the buttons" },
	-- the board is 3D, so this mode walks you up to it
	donators = {
		title = "TOP DONATORS",
		guis = {},
		place = at(Vector3.new(-4000, 3, -5), Vector3.new(-4000, 3, -45)),
		hint = "Walk up to the board and press E",
	},
	-- the full UI Pack: its HUD and screens, next to its pads and stalls
	uipack = {
		title = "UI PACK",
		guis = { "UIPack", "Roll" },
		place = at(Vector3.new(0, 3, 12), Vector3.new(0, 3, 34)),
		hint = "Walk onto a pad to open a screen",
	},
	limited = { title = "LIMITED STORE", guis = { "LimitedStore" }, place = "stage", hint = "Click the cart button on the left" },
	-- the Steal Egg kit: its HUD and menus, next to its stalls and pads
	stealegg = {
		title = "STEAL EGG KIT",
		guis = { "HUD", "RobuxShop", "TrailShop", "GrowingEggs", "ActivePets", "PetFuse", "Index Menu New", "Sell Pets", "FreeGift" },
		place = at(Vector3.new(-4028, 3, 4000), Vector3.new(-3995, 3, 4000)),
		hint = "Walk onto a pad or use the buttons",
	},
	-- the Christmas kit: its HUD (built at runtime as FrostbiteKit), shelf shop, backpack and advent calendar
	christmas = {
		title = "CHRISTMAS UI KIT",
		guis = { "FrostbiteKit", "ShelfShop", "Backpack", "Advent" },
		effects = { "FrostbiteBlur", "FrostbiteTint" },
		place = at(Vector3.new(4000, 3, 3925), Vector3.new(4000, 3, 4000)),
		hint = "Press Search to find the hidden presents",
	},
	-- Sakura Clash: turning HomeScreen on shows its lobby scene (it takes the camera until you leave the mode)
	sakura = {
		title = "SAKURA CLASH",
		guis = { "HomeScreen", "SeasonPass", "SettingsUI", "InventoryUI", "LoadoutUI", "EmoteUI", "FriendsUI", "MailUI", "ShopUI", "QuestsUI", "SummonUI", "UnitsUI" },
		effects = { "MenuBlur" },
		place = "stage",
		hint = "Open the menus from the lobby",
	},
	-- Street Sumo: its HUD and menus, next to its donation boards
	sumo = {
		title = "STREET SUMO",
		guis = { "StreetSumoHUD", "StreetSumoMenus" },
		place = at(Vector3.new(4118, 3, -18), Vector3.new(4150, 3, -18)),
		hint = "Try the menus and look at the boards",
	},
}

-- a little faster than Roblox's default 16, so walking between booths takes less time.
-- Only the plain default is raised: speeds a kit sets itself (trails, mounts, slow mode) are kept.
local DEFAULT_WALK_SPEED = 16
local HUB_WALK_SPEED = 22

-- kits whose own scripts switch their ScreenGuis on at start: keep them in line with the current mode
local STICKY_GUIS = {}
for _, n in MODES.stealegg.guis do
	STICKY_GUIS[n] = true
end

-- kits that run entirely inside their ScreenGui: leaving them puts back a fresh copy,
-- so a panel left open (and its blur) never carries over
local FRESH_ON_LEAVE = {
	MainHUD = true,
	["Ui Buttons"] = true,
	["Shop Rebirth UI"] = true,
	Roll = true,
	AdminPanel = true,
	RolesPanel = true,
	LimitedStore = true,
}

local KIT_GUIS = {}
-- Lighting effects that belong to one kit (background blur, frost tint): only on in that kit's mode
local EFFECT_MODE = {}
for _, mode in MODES do
	for _, n in mode.guis do
		KIT_GUIS[n] = true
	end
	for _, n in mode.effects or {} do
		EFFECT_MODE[n] = mode
	end
end

-- the kits bring their own hotbars; the player list is only hidden in Studio, for clean screenshots
pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.Backpack, false)
if IS_STUDIO then
	pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.PlayerList, false)
end
local playerListShown = false

local current = MODES.hub

-- glowing particles show through the haze from far away: a kit area only runs its own while you are there
local AREAS = { sumo = "DonationBoards", stealegg = "StealEggWorld", donators = "TopDonatorsBoard" }
local areaEmitters = {}
for id, name in AREAS do
	local area = workspace:FindFirstChild(name)
	local list = {}
	for _, d in area and area:GetDescendants() or {} do
		if d:IsA("ParticleEmitter") and d.Enabled then
			table.insert(list, d)
		end
	end
	areaEmitters[MODES[id]] = list
end
local function updateAreas()
	for mode, list in areaEmitters do
		local on = current == mode
		for _, emitter in list do
			if emitter.Enabled ~= on then
				emitter.Enabled = on
				if not on then
					emitter:Clear()
				end
			end
		end
	end
end

-- overhead tags are a kit too: they only show in the Nametags mode
local tagFolder
local function updateTags()
	if tagFolder then
		tagFolder.Parent = current.tags and playerGui or nil
	end
end

local function apply()
	local visible = {}
	for _, n in current.guis do
		visible[n] = true
	end
	for _, gui in playerGui:GetChildren() do
		if gui:IsA("ScreenGui") and KIT_GUIS[gui.Name] then
			gui.Enabled = visible[gui.Name] == true
		end
	end
	-- a kit's blur and tint only count in its own mode, so a menu left open never shows over another kit
	for name, mode in EFFECT_MODE do
		local effect = Lighting:FindFirstChild(name)
		local wanted = current == mode
		if effect and effect.Enabled ~= wanted then
			effect.Enabled = wanted
		end
	end
	updateTags()
	updateAreas()
end
-- other scripts (a graphics setting, for example) may switch these effects back on: keep them in line
-- the hub never shows a blur, even one a kit was still fading in when the player left
local function watchEffect(effect)
	if EFFECT_MODE[effect.Name] then
		effect:GetPropertyChangedSignal("Enabled"):Connect(function()
			task.defer(apply)
		end)
		task.defer(apply)
	end
	if effect:IsA("BlurEffect") then
		effect:GetPropertyChangedSignal("Size"):Connect(function()
			if current == MODES.hub and effect.Size > 0 then
				effect.Size = 0
			end
		end)
	end
end
Lighting.ChildAdded:Connect(watchEffect)
for _, child in Lighting:GetChildren() do
	watchEffect(child)
end
local camera = workspace.CurrentCamera
camera.ChildAdded:Connect(watchEffect)
for _, child in camera:GetChildren() do
	watchEffect(child)
end

-- navigation: a HUB button in the top bar and a short hint that fades out
local navGui = Instance.new("ScreenGui")
navGui.Name = "ShowcaseNav"
navGui.ResetOnSpawn = false
navGui.DisplayOrder = 10000
navGui.ScreenInsets = Enum.ScreenInsets.TopbarSafeInsets
navGui.Parent = playerGui

local hubButton = Instance.new("TextButton")
hubButton.Name = "HubButton"
hubButton.AnchorPoint = Vector2.new(0, 0.5)
hubButton.Position = UDim2.new(0, 8, 0.5, 0)
hubButton.Size = UDim2.new(0, 96, 1, -10)
hubButton.BackgroundColor3 = Color3.fromRGB(32, 32, 36)
hubButton.BackgroundTransparency = 0.1
hubButton.Text = "HUB"
hubButton.TextColor3 = Color3.new(1, 1, 1)
hubButton.TextSize = 18
hubButton.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold)
hubButton.Visible = false
hubButton.Parent = navGui
Instance.new("UICorner", hubButton).CornerRadius = UDim.new(0, 6)

local hintGui = Instance.new("ScreenGui")
hintGui.Name = "ShowcaseHint"
hintGui.ResetOnSpawn = false
hintGui.DisplayOrder = 10000
hintGui.Parent = playerGui

local hint = Instance.new("TextLabel")
hint.AnchorPoint = Vector2.new(0.5, 1)
hint.Position = UDim2.new(0.5, 0, 1, -12)
hint.Size = UDim2.fromOffset(640, 30)
hint.BackgroundColor3 = Color3.fromRGB(32, 32, 36)
hint.BackgroundTransparency = 1
hint.TextColor3 = Color3.new(1, 1, 1)
hint.TextTransparency = 1
hint.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold)
hint.TextSize = 18
hint.Parent = hintGui
Instance.new("UICorner", hint).CornerRadius = UDim.new(0, 6)

local hintToken = 0
local function showHint(text, seconds)
	hintToken += 1
	local token = hintToken
	hint.Text = text
	hint.TextTransparency = 0
	hint.BackgroundTransparency = 0.35
	task.delay(seconds or 2.5, function()
		if token ~= hintToken then
			return
		end
		TweenService:Create(hint, TweenInfo.new(0.4), { TextTransparency = 1, BackgroundTransparency = 1 }):Play()
	end)
end

-- the stage backdrop names the kit being shown
local backdrop = stage:WaitForChild("Backdrop"):FindFirstChildOfClass("SurfaceGui")
local function updateBackdrop(mode)
	local frame = backdrop and backdrop:FindFirstChild("Frame")
	if frame then
		frame.KitName.Text = mode.title
		frame.KitHint.Text = mode.hint
	end
end

local function moveTo(cf)
	local character = player.Character
	if not character then
		return
	end
	character:PivotTo(cf)
	-- turn the camera too, otherwise it keeps facing wherever it was
	local back = -cf.LookVector * 12
	camera.CFrame = CFrame.lookAt(cf.Position + back + Vector3.new(0, 5, 0), cf.Position + cf.LookVector * 20)
end

local function placeFor(mode)
	if mode.place == "hub" then
		return hub.HubPoint.CFrame
	elseif mode.place == "stage" then
		return stage.StagePoint.CFrame
	end
	return mode.place
end

-- the title screen locks the camera and the controls; give both back to the player
local function releasePlayer()
	camera.CameraType = Enum.CameraType.Custom
	camera.FieldOfView = 70
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		camera.CameraSubject = humanoid
	end
	local module = player:FindFirstChild("PlayerScripts") and player.PlayerScripts:FindFirstChild("PlayerModule")
	if module then
		pcall(function()
			-- bind the movement keys again from this script: if a kit's script turned the controls back on
			-- and is then destroyed (the title screen's PLAY), its key bindings die with it and WASD stops working
			local controls = require(module):GetControls()
			controls:Disable()
			controls:Enable()
		end)
	end
end

local setMode
local menuClosed -- watches the open title screen for PLAY

local function closeMainMenu()
	if menuClosed then
		menuClosed:Disconnect()
		menuClosed = nil
	end
	local menu = playerGui:FindFirstChild("MainMenu")
	if not menu then
		return
	end
	local scene = menu:FindFirstChild("MenuScene")
	local reset = scene and scene:FindFirstChild("Event")
	if reset then
		reset:Fire(player)
	end
	-- switching it off first lets the menu clear its avatar and props from the world
	menu.Enabled = false
	menu:Destroy()
end

local function openMainMenu()
	closeMainMenu()
	local template = ReplicatedStorage:FindFirstChild("MainMenu")
	if not template then
		return
	end
	local menu = template:Clone()
	menu.Parent = playerGui
	-- PLAY closes the menu but keeps the player at the booth: only the HUB button goes back to the hub
	menuClosed = menu:GetPropertyChangedSignal("Enabled"):Connect(function()
		if not menu.Enabled and current == MODES.mainmenu then
			task.defer(function()
				closeMainMenu()
				releasePlayer()
				showHint("Press E at the booth to open the menu again, or HUB to go back", 5)
			end)
		end
	end)
end

-- leaving a kit cancels whatever it was doing: open panels, blur, camera, the title screen
local function leaveKit(old, new)
	if old == MODES.mainmenu then
		closeMainMenu()
	end
	local stealEggHud = playerGui:FindFirstChild("HUD")
	local closeMenu = stealEggHud and stealEggHud:FindFirstChild("CloseOpenMenu")
	if closeMenu and old == MODES.stealegg then
		closeMenu:Fire()
	end
	for _, n in old.guis do
		local template = StarterGui:FindFirstChild(n)
		local copy = playerGui:FindFirstChild(n)
		if FRESH_ON_LEAVE[n] and template and copy then
			copy:Destroy()
			local fresh = template:Clone()
			fresh.Enabled = false
			fresh.Parent = playerGui
		end
	end
	if new == MODES.hub then
		for _, holder in { Lighting, camera } do
			for _, effect in holder:GetChildren() do
				if effect:IsA("BlurEffect") then
					effect.Size = 0
				end
			end
		end
	end
	if old ~= MODES.sakura then
		releasePlayer()
	end
end

-- where the player stood in the hub before opening a kit: the HUB button brings them back there
local returnSpot

function setMode(mode, travel)
	local old = current
	if old == MODES.hub and mode ~= MODES.hub and travel and player.Character then
		returnSpot = { pivot = player.Character:GetPivot(), camera = camera.CFrame }
	end
	current = mode
	if old ~= mode then
		leaveKit(old, mode)
	end
	apply()
	hubButton.Visible = mode ~= MODES.hub
	if mode.place == "stage" then
		updateBackdrop(mode)
	end
	if mode == MODES.mainmenu then
		openMainMenu()
	end
	if travel and mode == MODES.hub and returnSpot and player.Character then
		player.Character:PivotTo(returnSpot.pivot)
		camera.CFrame = returnSpot.camera
	elseif travel then
		local cf = placeFor(mode)
		if cf then
			moveTo(cf)
		end
	end
	if mode == MODES.hub then
		returnSpot = nil
	end
	showHint(mode == MODES.hub and mode.hint or `{mode.title}  |  {mode.hint}`, 5)
end

local function watchSticky(gui)
	if STICKY_GUIS[gui.Name] then
		gui:GetPropertyChangedSignal("Enabled"):Connect(function()
			task.defer(apply)
		end)
	end
end

playerGui.ChildAdded:Connect(function(child)
	if child.Name == "OverheadTags" and child:IsA("Folder") then
		tagFolder = child
		task.defer(updateTags)
	elseif child:IsA("ScreenGui") and KIT_GUIS[child.Name] then
		task.defer(apply)
		watchSticky(child)
	end
end)
for _, child in playerGui:GetChildren() do
	if child.Name == "OverheadTags" and child:IsA("Folder") then
		tagFolder = child
	elseif child:IsA("ScreenGui") then
		watchSticky(child)
	end
end

-- booths: press E at a booth to open its kit
local lastUse = 0
local function enterBooth(id)
	if os.clock() - lastUse < 0.5 then
		return
	end
	lastUse = os.clock()
	local mode = MODES[id]
	-- after PLAY the player is still at the main menu booth: E opens the menu again
	if mode == MODES.mainmenu and current == mode then
		if not playerGui:FindFirstChild("MainMenu") then
			openMainMenu()
		end
		return
	end
	if mode and mode ~= current then
		setMode(mode, true)
	end
end

for _, d in hub:GetDescendants() do
	if d:IsA("ProximityPrompt") and d.Parent:GetAttribute("Kit") then
		local id = d.Parent:GetAttribute("Kit")
		d.Triggered:Connect(function()
			enterBooth(id)
		end)
	end
end

hubButton.Activated:Connect(function()
	setMode(MODES.hub, true)
end)

local function boostWalkSpeed(character)
	local humanoid = character:WaitForChild("Humanoid", 10)
	if not humanoid then
		return
	end
	local function check()
		if humanoid.WalkSpeed == DEFAULT_WALK_SPEED then
			humanoid.WalkSpeed = HUB_WALK_SPEED
		end
	end
	humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(check)
	check()
end

-- players start in the hub, and respawning always lands there too, so the hub shows no kit
setMode(MODES.hub, false)
if player.Character then
	task.spawn(boostWalkSpeed, player.Character)
end
player.CharacterAdded:Connect(function(character)
	returnSpot = nil
	if current ~= MODES.hub then
		setMode(MODES.hub, false)
	end
	boostWalkSpeed(character)
end)

UserInputService.InputBegan:Connect(function(input, processed)
	if processed or not IS_STUDIO then
		return
	end
	if input.KeyCode == Enum.KeyCode.L then
		playerListShown = not playerListShown
		pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.PlayerList, playerListShown)
	end
end)
