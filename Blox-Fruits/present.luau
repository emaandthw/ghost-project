if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players = game:GetService("Players")
repeat
	task.wait()
until Players.LocalPlayer

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")

local CONFIG = {
	TARGET_TEAM = "Pirate",
	ISLAND = "North Pole",
	NOTICE_TEXT = "presents event will start in 1 minute",
	GMT_OFFSET = 7 * 3600,
	TWEEN_SPEED = 350,
	MAX_STEP = 18,
	MIN_CAP = 120,
	RUBBER_THRESHOLD = 40,
	YEET_DECALS = true,
	NOTIFY_TITLE = "test",
}

local function notify(text, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = CONFIG.NOTIFY_TITLE,
			Text = text,
			Duration = duration or 4,
		})
	end)
end

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local function fireButton(btn)
	btn.Selectable = true
	GuiService.SelectedObject = btn

	VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, btn)
	VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, btn)

	btn.Activated:Once(function()
		GuiService.SelectedObject = nil
	end)
end

local function getMainGui()
	return playerGui:FindFirstChild("Main (minimal)") or playerGui:FindFirstChild("Main")
end

local mainGui
repeat
	task.wait(0.2)
	mainGui = getMainGui()
until mainGui
	and mainGui:FindFirstChild("ChooseTeam")
	and mainGui.ChooseTeam.Visible
	and mainGui.ChooseTeam:FindFirstChild("Container")

task.wait(1)

while true do
	task.wait()

	pcall(function()
		local currentMain = getMainGui()
		local container = currentMain and currentMain.ChooseTeam.Container
		if not container then
			return
		end

		local teamButton = CONFIG.TARGET_TEAM == "Pirate"
			and container.Pirates.Frame.TextButton
			or container.Marines.Frame.TextButton

		fireButton(teamButton)
		task.wait(1)
	end)

	local m1 = playerGui:FindFirstChild("Main (minimal)")
	local m2 = playerGui:FindFirstChild("Main")
	if
		(m1 and m1:FindFirstChild("ChooseTeam") and not m1.ChooseTeam.Visible)
		or (m2 and m2:FindFirstChild("ChooseTeam") and not m2.ChooseTeam.Visible)
	then
		break
	end
end

GuiService.SelectedObject = nil

local character = player.Character or player.CharacterAdded:Wait()
character:WaitForChild("HumanoidRootPart")

notify("Loaded | Team: " .. CONFIG.TARGET_TEAM)

local terrain = workspace:FindFirstChildOfClass("Terrain")
local worldOrigin = workspace:WaitForChild("_WorldOrigin")

local function isImportantPart(obj)
	local model = obj:FindFirstAncestorOfClass("Model")
	if model and model:FindFirstChildOfClass("Humanoid") then
		return true
	end

	if obj.Name == "PresentPad" then
		return true
	end

	return false
end

local function optimizeInstance(obj)
	if isImportantPart(obj) then
		return
	end

	if obj:IsA("MeshPart") then
		obj.Transparency = 1
		obj.Material = Enum.Material.Plastic
		obj.Reflectance = 0
		obj.CastShadow = false
		obj.TextureID = "rbxassetid://10385902758728956"
	elseif obj:IsA("BasePart") then
		obj.Transparency = 1
		obj.Material = Enum.Material.Plastic
		obj.Reflectance = 0
		obj.CastShadow = false
	elseif (obj:IsA("Decal") or obj:IsA("Texture")) and CONFIG.YEET_DECALS then
		obj.Transparency = 1
	elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
		if not obj.Parent or obj.Parent.Name ~= "RelicFire" then
			obj.Enabled = false
			obj.Lifetime = NumberRange.new(0)
		end
	elseif obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("SpotLight") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
		obj.Enabled = false
	elseif obj:IsA("SpecialMesh") then
		obj.TextureId = ""
	elseif obj:IsA("Explosion") then
		obj.Visible = false
		obj.BlastPressure = 1
		obj.BlastRadius = 1
	end
end

local function disableAtmosphere(atmo)
	atmo.Density = 0
	atmo.Offset = 0
	atmo.Glare = 0
	atmo.Haze = 0
end

local function applyFpsBoost()
	Lighting.GlobalShadows = false
	Lighting.FogEnd = 9e9
	Lighting.Brightness = 1

	for _, effect in ipairs(Lighting:GetDescendants()) do
		if effect:IsA("PostEffect") then
			effect.Enabled = false
		elseif effect:IsA("Atmosphere") then
			disableAtmosphere(effect)
		elseif effect:IsA("Clouds") then
			effect.Enabled = false
		end
	end

	Lighting.DescendantAdded:Connect(function(effect)
		if effect:IsA("Atmosphere") then
			task.defer(disableAtmosphere, effect)
		elseif effect:IsA("PostEffect") or effect:IsA("Clouds") then
			effect.Enabled = false
		end
	end)

	if terrain then
		terrain.WaterWaveSize = 0
		terrain.WaterWaveSpeed = 0
		terrain.WaterReflectance = 0
		terrain.WaterTransparency = 1
		pcall(function()
			terrain.Decoration = false
		end)
	end

	pcall(function()
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
	end)

	task.spawn(function()
		local descendants = workspace:GetDescendants()
		for i, obj in ipairs(descendants) do
			optimizeInstance(obj)
			if i % 500 == 0 then
				task.wait()
			end
		end
	end)

	workspace.DescendantAdded:Connect(function(obj)
		task.defer(optimizeInstance, obj)
	end)

	worldOrigin.DescendantAdded:Connect(function(obj)
		task.defer(optimizeInstance, obj)
	end)
end

applyFpsBoost()

local remotes = ReplicatedStorage:WaitForChild("Remotes")
local sleighRemote = remotes:WaitForChild("ChristmasSleigh")
local commERemote = remotes:WaitForChild("CommE")
local commFRemote = remotes:WaitForChild("CommF_")

local moveId = 0
local isBusy = false
local handledDrop = nil

local isStoringGift = false
local storedGifts = {}

getgenv().CharSpeed = getgenv().CharSpeed or { cap = 1000, nextRaise = 0 }
local charSpeed = getgenv().CharSpeed

local function isHolidayGift(tool)
	return tool:IsA("Tool")
		and tool.Name:find("Holiday Gift", 1, true) ~= nil
		and not storedGifts[tool]
end

local function storeGift(tool)
	task.wait(0.2)

	if not tool.Parent or not isHolidayGift(tool) then
		return
	end

	while isStoringGift do
		task.wait(0.1)
	end

	if not tool.Parent or not isHolidayGift(tool) then
		return
	end

	isStoringGift = true

	local toolName = tool.Name
	local char = player.Character or player.CharacterAdded:Wait()
	local humanoid = char:WaitForChild("Humanoid")

	if tool.Parent ~= char then
		humanoid:EquipTool(tool)
		task.wait(0.3)
	end

	local ok, result = pcall(function()
		return commFRemote:InvokeServer("StoreHolidayGift")
	end)

	if ok and result == true then
		storedGifts[tool] = true
		print("[Gift] Stored:", toolName)
		notify("Stored: " .. toolName)
	else
		warn("[Gift] Failed:", toolName, "| ok:", ok, "| result:", result)
		notify("Failed: " .. toolName)
	end

	isStoringGift = false
end

local function watchContainer(container)
	if not container then
		return
	end

	for _, child in ipairs(container:GetChildren()) do
		if isHolidayGift(child) then
			task.spawn(storeGift, child)
		end
	end

	container.ChildAdded:Connect(function(child)
		if isHolidayGift(child) then
			task.spawn(storeGift, child)
		end
	end)
end

watchContainer(player:FindFirstChild("Backpack"))
player.ChildAdded:Connect(function(child)
	if child:IsA("Backpack") then
		watchContainer(child)
	end
end)

if player.Character then
	watchContainer(player.Character)
end
player.CharacterAdded:Connect(watchContainer)

local function getRoot()
	local char = player.Character
	return char and char:FindFirstChild("HumanoidRootPart")
end

local function getDropTime()
	local dropAt = workspace:GetAttribute("ChristmasPresentsAt")
	return typeof(dropAt) == "number" and dropAt or nil
end

local function isAtNorthPole()
	return player:GetAttribute("CurrentLocation") == CONFIG.ISLAND
		or player:GetAttribute("ExactLocation") == CONFIG.ISLAND
end

local function goToNorthPole()
	if isAtNorthPole() then
		return true
	end

	sleighRemote:FireServer("Call")

	local startTime = os.clock()
	while not isAtNorthPole() do
		if os.clock() - startTime > 30 then
			return false
		end
		task.wait(0.5)
	end

	return true
end

local function findMyPresent()
	for _, item in ipairs(worldOrigin:GetChildren()) do
		if item.Name == "Present" and item:FindFirstChildWhichIsA("Highlight", true) then
			return item
		end
	end
	return nil
end

local function stopTween()
	moveId += 1
	getgenv().noclip = false

	local root = getRoot()
	local floatForce = root and root:FindFirstChild("FloatForce")
	if floatForce then
		floatForce:Destroy()
	end
end

RunService.Stepped:Connect(function()
	if not getgenv().noclip or not player.Character then
		return
	end

	for _, part in ipairs(player.Character:GetDescendants()) do
		if part:IsA("BasePart") then
			part.CanCollide = false
		end
	end
end)

local function toTarget(goal, speed)
	local char = player.Character
	local humanoid = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")

	if not humanoid or not root or humanoid.Health <= 0 then
		return
	end

	speed = math.max(speed or CONFIG.TWEEN_SPEED, 1)

	stopTween()
	local currentMoveId = moveId

	if humanoid.Sit then
		humanoid.Sit = false
		humanoid.Jump = true
		task.wait(0.2)
		if currentMoveId ~= moveId then
			return
		end
		root.CFrame = root.CFrame * CFrame.new(0, 10, 0)
	end

	local floatForce = Instance.new("BodyVelocity")
	floatForce.Name = "FloatForce"
	floatForce.Velocity = Vector3.zero
	floatForce.MaxForce = Vector3.one * 100000
	floatForce.P = 10000
	floatForce.Parent = root

	getgenv().noclip = true

	task.spawn(function()
		local pos = root.Position
		local bestDist, bestTime = math.huge, tick()
		local checkRubber = true
		local lastPos, lastDist

		while
			currentMoveId == moveId
			and root.Parent == player.Character
			and humanoid.Health > 0
			and not root.Anchored
		do
			local dt = RunService.Heartbeat:Wait()
			if currentMoveId ~= moveId then
				return
			end

			local currentPos = root.Position
			local dist = (goal.Position - currentPos).Magnitude
			if dist <= 2.5 then
				break
			end

			if dist < bestDist - 5 then
				bestDist, bestTime = dist, tick()
			elseif tick() - bestTime > 2.5 then
				checkRubber = false
			end

			if checkRubber and lastDist and dist > lastDist + CONFIG.RUBBER_THRESHOLD then
				charSpeed.cap = math.max(charSpeed.cap * 0.7, CONFIG.MIN_CAP)
				charSpeed.nextRaise = tick() + 3
				pos = currentPos
			elseif checkRubber and lastPos and (currentPos - lastPos).Magnitude > CONFIG.RUBBER_THRESHOLD then
				pos = currentPos
			end

			local offset = goal.Position - pos
			local remain = offset.Magnitude
			local step = math.min(math.min(speed, charSpeed.cap) * dt, CONFIG.MAX_STEP)

			if remain > step and tick() >= charSpeed.nextRaise then
				charSpeed.cap = math.min(charSpeed.cap * 1.08, speed)
				charSpeed.nextRaise = tick() + 1.5
			end

			pos = (remain <= step or remain <= 0.05) and goal.Position or (pos + offset.Unit * step)
			root.CFrame = CFrame.new(pos)
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero

			lastPos, lastDist = pos, dist
		end

		if currentMoveId == moveId then
			if root.Parent == player.Character and (goal.Position - root.Position).Magnitude <= 2.5 then
				root.CFrame = goal
			end
			stopTween()
		end
	end)
end

local function moveTo(position)
	local goal = CFrame.new(position + Vector3.new(0, 3, 0))
	local previousId = moveId

	toTarget(goal, CONFIG.TWEEN_SPEED)
	if moveId == previousId then
		return false
	end

	local currentMoveId = moveId
	local startTime = os.clock()

	while moveId == currentMoveId do
		if os.clock() - startTime > 30 then
			stopTween()
			break
		end
		task.wait(0.1)
	end

	local root = getRoot()
	return root ~= nil and (root.Position - goal.Position).Magnitude <= 6
end

local function claimPresent(present)
	local prompt = present:FindFirstChildWhichIsA("ProximityPrompt", true)
	if not prompt or not moveTo(present:GetPivot().Position) then
		return false
	end

	task.wait(0.3)
	fireproximityprompt(prompt)
	return true
end

local function claimAfterDrop()
	while true do
		local present = findMyPresent()
		if present and claimPresent(present) then
			task.wait(1)
			if not findMyPresent() then
				return true
			end
		end
		task.wait(0.5)
	end
end

local function runEvent()
	local dropAt = getDropTime()
	local timeLeft = dropAt and (dropAt - workspace:GetServerTimeNow())

	if not timeLeft or timeLeft <= 0 or timeLeft > 75 then
		timeLeft = 60
	end

	local dropClock = os.clock() + timeLeft

	notify("Going to North Pole...")
	if not goToNorthPole() then
		warn("Could not reach North Pole")
		notify("Could not reach North Pole")
		return
	end

	local pad = workspace:FindFirstChild("PresentPad")
	if pad then
		moveTo(pad:GetPivot().Position)
	end

	notify("Waiting for present drop...")
	task.wait(math.max(0, dropClock - os.clock()))

	notify("Claiming present...")
	claimAfterDrop()
	print("Present claimed")
	notify("Present claimed!")
end

local function triggerEvent(source)
	if isBusy then
		return
	end

	isBusy = true
	print("Present event detected by " .. source)
	notify("Event detected (" .. source .. ")")

	local ok, err = pcall(runEvent)
	isBusy = false

	if not ok then
		warn(err)
		notify("Error: " .. tostring(err))
	end
end

commERemote.OnClientEvent:Connect(function(kind, message)
	if kind ~= "ChatNotification" or typeof(message) ~= "string" then
		return
	end

	if message:lower():find(CONFIG.NOTICE_TEXT, 1, true) then
		triggerEvent("notification")
	end
end)

while task.wait(1) do
	local dropAt = getDropTime()
	local timeLeft = dropAt and (dropAt - workspace:GetServerTimeNow())

	if timeLeft and timeLeft > 0 and timeLeft <= 60 and dropAt ~= handledDrop and not isBusy then
		handledDrop = dropAt
		task.spawn(triggerEvent, "countdown")
	end
end
