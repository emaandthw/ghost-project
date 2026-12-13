
getgenv().TweenSpeed = getgenv().TweenSpeed or 300
getgenv().ConfigV4["Account Up Gear"] = getgenv().ConfigV4["Account Up Gear"] or {}
getgenv().ConfigV4["Account Help"] = getgenv().ConfigV4["Account Help"] or {}
getgenv().ConfigV4["Method Kick"] = getgenv().ConfigV4["Method Kick"] or {}
		while true do
			wait()
			if not game:IsLoaded() then
				continue
			end
			if game.Players.LocalPlayer then
				break
			end
		end
		local settings = {}
		local CS2 = game:GetService("CollectionService")
		local CoreGui = game:GetService("CoreGui")
		local Lighting = game:GetService("Lighting")
		local Players2 = game:GetService("Players")
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local TweenRunService = game:GetService("RunService")
		local TweenService = game:GetService("TweenService")
		local VirtualInputManager = game:GetService("VirtualInputManager")
		local VirtualUser = game:GetService("VirtualUser")
		local HttpService2 = game:GetService("HttpService")
		local v238 = game.Players.LocalPlayer.Name .. "-NewKaitunV4.json"
		SaveSettings = function(p48, p49)
			if p48 ~= nil then
				settings[p48] = p49
			end
			if not isfolder("pnka") then
				makefolder("pnka")
			end
			writefile("pnka" .. "/" .. v238, HttpService2:JSONEncode(settings))
		end
		if getgenv().Config then
			settings = getgenv().Config
			SaveSettings()
		end
		ReadSetting = function()
			local ok, result = pcall(function()
				if not isfolder("pnka") then
					makefolder("pnka")
				end
				return HttpService2:JSONDecode(readfile("pnka" .. "/" .. v238))
			end)
			if ok then
				return result
			end
			SaveSettings()
			return ReadSetting()
		end
		settings = ReadSetting()
		getgenv().Settings = settings
		repeat
			wait()
		until game:FindFirstChild("CoreGui")
		repeat
			wait()
		until not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("LoadingScreen")
		while true do
			wait()
			if not game:IsLoaded() then
				continue
			end
			if game.Players.LocalPlayer:FindFirstChild("DataLoaded") then
				break
			end
		end
		if getgenv().LoadScript then
			return print("Double UI")
		end
		FireButton = function(p50)
			p50.Selectable = true
			game:GetService("GuiService").SelectedObject = p50
			game:GetService("VirtualInputManager"):SendKeyEvent(true, "Return", false, p50)
			game:GetService("VirtualInputManager"):SendKeyEvent(false, "Return", false, p50)
			p50.Activated:Connect(function()
				game:GetService("GuiService").SelectedObject = nil
			end)
		end
		while true do
			wait()
			if game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") then
				break
			elseif game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main") then
				break
			end
		end
		local MainMinimal = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)")
		MainMinimal = MainMinimal or game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main")
		repeat
			wait()
		until MainMinimal:FindFirstChild("ChooseTeam")
		while true do
			wait()
			pcall(function()
				FireButton(game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"].ChooseTeam.Container.Marines.Frame.TextButton)
				wait(1)
			end)
			local PlayerGui, Main, Main2
			if not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") then
				PlayerGui = game:GetService("Players").LocalPlayer.PlayerGui
				if not PlayerGui:FindFirstChild("Main") then
					continue
				end
				Main = game:GetService("Players").LocalPlayer.PlayerGui.Main
				if not Main:FindFirstChild("ChooseTeam") then
					continue
				end
				Main2 = game:GetService("Players").LocalPlayer.PlayerGui.Main
				if not Main2:WaitForChild("ChooseTeam").Visible then
					break
				end
			end
			if not game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"]:FindFirstChild("ChooseTeam") then
				PlayerGui = game:GetService("Players").LocalPlayer.PlayerGui
				if not PlayerGui:FindFirstChild("Main") then
					continue
				end
				Main = game:GetService("Players").LocalPlayer.PlayerGui.Main
				if not Main:FindFirstChild("ChooseTeam") then
					continue
				end
				Main2 = game:GetService("Players").LocalPlayer.PlayerGui.Main
				if Main2:WaitForChild("ChooseTeam").Visible then
					continue
				end
			elseif game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"]:WaitForChild("ChooseTeam").Visible then
				PlayerGui = game:GetService("Players").LocalPlayer.PlayerGui
				if not PlayerGui:FindFirstChild("Main") then
					continue
				end
				Main = game:GetService("Players").LocalPlayer.PlayerGui.Main
				if not Main:FindFirstChild("ChooseTeam") then
					continue
				end
				Main2 = game:GetService("Players").LocalPlayer.PlayerGui.Main
				if not Main2:WaitForChild("ChooseTeam").Visible then
					break
				end
			end
			break
		end
		game:GetService("GuiService").SelectedObject = nil
		do
			local genv = getgenv()
			local request_2 = syn and syn.request
			genv.ExploitReq = request_2 or identifyexecutor() == "Fluxus" and request or http_request or http.request or requests
		end
		getgenv().LoadScript = true
		local LocalPlayer2 = game.Players.LocalPlayer
		getgenv().getupvalue = debug.getupvalue
		getgenv().getupvalues = debug.getupvalues
		game:GetService("Players").LocalPlayer.Idled:connect(function()
			VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
			wait(1)
			VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
		end)
		loadstring([[    local MT = getrawmetatable(game)
    local OldNameCall = MT.__namecall
    setreadonly(MT, false)
    MT.__namecall = newcclosure(function(self, ...)
        local Method = getnamecallmethod()
        local Args = {...}
        if Method == 'FireServer' and self.Name == 'RemoteEvent' and AimPos and tostring(AimPos.X) ~= "nan" then
            if #Args == 1 and typeof(Args[1]) == "Vector3" then
                Args[1] = AimPos.Position
            end
            if #Args == 1 and typeof(Args[1]) == "CFrame" then
                Args[1] = AimPos
            end
        end
        return OldNameCall(self, unpack(Args))
    end)
    setreadonly(MT, true)
]])()
		tick()
		getgenv().IsPlayerDead = function()
			if LocalPlayer2.Character then
				if LocalPlayer2.Character:FindFirstChild("Humanoid") then
					if LocalPlayer2.Character.Humanoid.Health ~= 0 then
						return
					end
				end
			end
			return true
		end
		local tweenState = { LastTP = 0, LastCF = nil, ActiveConnection = nil }
		local TWEEN_ACCEL_THRESHOLD = 40
		getgenv().TweenManager = getgenv().TweenManager or {
			currentTween = nil,
			currentPart = nil,
			currentGoal = nil,
			TweenRunning = false,
			CancelTweenOnly = function()
				local M = getgenv().TweenManager
				if M.currentTween then
					pcall(function() M.currentTween:Cancel() end)
				end
				local t = getgenv().Tween
				if t and t ~= M.currentTween then
					pcall(function() t:Cancel() end)
				end
				M.currentTween = nil
				M.currentPart = nil
				M.currentGoal = nil
				M.TweenRunning = false
				getgenv().Tween = nil
			end,
		}
		local function getCharSpeedState()
			if not getgenv().CharSpeed then
				getgenv().CharSpeed = { cap = 1000, nextRaise = 0 }
			end
			return getgenv().CharSpeed
		end
		local function tagTeleporting()
			if not CS2:HasTag(LocalPlayer2, "Teleporting") then
				CS2:AddTag(LocalPlayer2, "Teleporting")
			end
		end
		TweenToCFrame = function(currentPart, lastCF, speed, epsilon)
			if tick() - (getgenv().LastToggleCancelTime or 0) < 0.8 then return end
			if not currentPart or typeof(lastCF) ~= "CFrame" then return end
			local character = LocalPlayer2.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if not character or currentPart.Parent ~= character or not humanoid or humanoid.Health <= 0 then
				return
			end
			if currentPart.Anchored then
				pcall(function() currentPart.Anchored = false end)
			end
			if tick() - tweenState.LastTP < 1 and lastCF == tweenState.LastCF then return end
			getgenv().TweenManager.CancelTweenOnly()
			if tweenState.ActiveConnection and coroutine.status(tweenState.ActiveConnection) == "suspended" then
				pcall(coroutine.close, tweenState.ActiveConnection)
			end
			local maxSpeed = math.max(tonumber(speed) or 300, 1)
			local stopDist = tonumber(epsilon) or 2.5
			tweenState.LastTP = tick()
			tweenState.LastCF = lastCF
			local paused = false
			local thread = nil
			local tweenObj = {}
			tweenObj.PlaybackState = Enum.PlaybackState.Playing
			local function finish()
				if tweenState.ActiveConnection == thread then
					tweenState.ActiveConnection = nil
				end
				local M = getgenv().TweenManager
				if M.currentTween == tweenObj then
					M.currentTween = nil
					M.currentPart = nil
					M.currentGoal = nil
					M.TweenRunning = false
				end
				if getgenv().Tween == tweenObj then
					getgenv().Tween = nil
				end
				tweenObj.PlaybackState = Enum.PlaybackState.Completed
			end
			tweenObj.Play = function() end
			tweenObj.Pause = function()
				paused = true
				tweenObj.PlaybackState = Enum.PlaybackState.Paused
				if thread and coroutine.status(thread) == "suspended" then
					pcall(coroutine.close, thread)
				end
			end
			tweenObj.Cancel = function(self)
				self:Pause()
				finish()
			end
			tweenObj.Destroy = function(self)
				self:Cancel()
			end
			thread = coroutine.create(function()
				local position = currentPart.Position
				local position2 = lastCF.Position
				local magnitude = (position2 - position).Magnitude
				local now = tick()
				local bestDist = math.huge
				local progressOk = true
				local prevDist = nil
				local lastStep = nil
				local stepAnchor = nil
				local capState = getCharSpeedState()
				while not paused do
					local character2 = LocalPlayer2.Character
					local humanoid2 = character2 and character2:FindFirstChildOfClass("Humanoid")
					local invalid = character2 ~= character
						or currentPart.Parent ~= character2
						or not humanoid2
						or humanoid2.Health <= 0
						or currentPart.Anchored
						or magnitude <= stopDist
					if invalid then break end
					local dt = TweenRunService.Heartbeat:Wait()
					local cap = getCharSpeedState()
					local position3 = currentPart.Position
					local distNow = (position2 - position3).Magnitude
					if distNow < bestDist - 5 then
						now = tick()
						bestDist = distNow
					elseif tick() - now > 2.5 then
						progressOk = false
					end
					if progressOk and stepAnchor and prevDist and distNow > prevDist + TWEEN_ACCEL_THRESHOLD then
						cap.cap = math.max(cap.cap * 0.7, 120)
						cap.nextRaise = tick() + 3
					elseif not (progressOk and stepAnchor and (position3 - stepAnchor).Magnitude > TWEEN_ACCEL_THRESHOLD) then
						position3 = position
					end
					local toGoal = position2 - position3
					local goalDist = toGoal.Magnitude
					local stepLen = math.min(math.min(maxSpeed, cap.cap) * dt, 18)
					local raise = goalDist > stepLen and tick() >= cap.nextRaise
					if raise then
						cap.cap = math.min(cap.cap * 1.08, maxSpeed)
						cap.nextRaise = tick() + 1.5
					end
					local nextPoint
					if goalDist <= stepLen or goalDist <= 0.05 then
						nextPoint = position2
					else
						nextPoint = position3 + toGoal / goalDist * stepLen
					end
					magnitude = (position2 - nextPoint).Magnitude
					tagTeleporting()
					getgenv().noclip = true
					currentPart.CFrame = CFrame.new(nextPoint)
					currentPart.AssemblyLinearVelocity = Vector3.zero
					currentPart.AssemblyAngularVelocity = Vector3.zero
					prevDist = distNow
					stepAnchor = nextPoint
					position = nextPoint
				end
				if not paused and currentPart.Parent == LocalPlayer2.Character and (position2 - currentPart.Position).Magnitude <= stopDist then
					currentPart.CFrame = lastCF
					currentPart.AssemblyLinearVelocity = Vector3.zero
					currentPart.AssemblyAngularVelocity = Vector3.zero
				end
				finish()
			end)
			tweenState.ActiveConnection = thread
			local M = getgenv().TweenManager
			M.currentTween = tweenObj
			M.currentPart = currentPart
			M.currentGoal = lastCF
			M.TweenRunning = true
			getgenv().Tween = tweenObj
			if not coroutine.resume(thread) then
				tweenObj:Cancel()
				return
			end
			return tweenObj
		end
		do
			local t23 = {}
			if game.Workspace:GetAttribute("MAP") == "Sea3" then
				t23["Temple Clock"] = Vector3.new(28282.5703, 14896.8505, 105.1042)
			end
			CS = game:GetService("CollectionService")
			cam = workspace.CurrentCamera
			LoadIslandByFakePoint = function(p51)
				local Part = Instance.new("Part")
				Part.Transparency = 1
				Part.CanCollide = false
				Part.Anchored = true
				Part.Size = Vector3.new(0, 0, 0)
				Part.CFrame = CFrame.new(p51:GetPivot().Position)
				CS:AddTag(Part, "LoDPosition")
				Part.Parent = cam
				return Part
			end
			spawn(function()
				pcall(function()
					for _, child in ipairs(workspace:GetChildren()) do
						if child:IsA("Model") and child:GetAttribute("LevelOfDetailDiameter") then
							LoadIslandByFakePoint(child)
						end
					end
					for _, child in ipairs(workspace.Map:GetChildren()) do
						if child:IsA("Model") then
							LoadIslandByFakePoint(child)
						end
					end
					for _, child in ipairs(game:GetService("ReplicatedStorage").FakeIslands:GetChildren()) do
						if child:IsA("Model") then
							LoadIslandByFakePoint(child)
						end
					end
				end)
			end)
			-- [PORTAL SEA 3] ---------------------------------------------------------
			local PORTAL_MIN_SAVING, PORTAL_GATE_RANGE, PORTAL_COOLDOWN = 1000, 5, 10
			local function PV(g, r)
				return { gate = Vector3.new(g[1], g[2], g[3]), remote = Vector3.new(r[1], r[2], r[3]) }
			end
			local P_CASTLE_HYDRA, P_HYDRA = {-5027.03, 326.79, -3206.70}, {5650.95, 1025.57, -350.38}
			local P_CASTLE_TIKI, P_TIKI = {-5095.44, 316.79, -3175.76}, {-16800.35, 60.26, 290.22}
			local P_CASTLE_MANSION, P_MANSION = {-5059.82, 326.79, -3192.29}, {-12463.6, 386.62, -7566.08}
			-- Hydra, Mansion, Castle: chi khi GetUnlockables().DefeatedIndraTrueForm
			local PORTALS_INDRA = {
				PV(P_CASTLE_HYDRA, P_HYDRA), PV(P_HYDRA, P_CASTLE_HYDRA),
				PV(P_CASTLE_MANSION, P_MANSION), PV(P_MANSION, P_CASTLE_MANSION),
			}
			-- Tiki <-> Castle: chi khi co "Liberator of the Sky"
			local PORTALS_TIKI = {
				PV(P_CASTLE_TIKI, P_TIKI), PV(P_TIKI, P_CASTLE_TIKI),
			}
			local portalFlags = { indra = false, liberator = false, lastFetch = 0, busy = false }
			local function portalRefresh()
				if portalFlags.busy or tick() - portalFlags.lastFetch < 120 then return end
				portalFlags.busy = true
				portalFlags.lastFetch = tick()
				task.spawn(function()
					local CommF = game.ReplicatedStorage.Remotes.CommF_
					local ok, un = pcall(function() return CommF:InvokeServer("GetUnlockables") end)
					portalFlags.indra = ok and type(un) == "table" and un.DefeatedIndraTrueForm == true
					local ok2, inv = pcall(function() return CommF:InvokeServer("getInventory") end)
					local lib = false
					if ok2 and type(inv) == "table" then
						for _, item in next, inv do
							if type(item) == "table" and item.Name == "Liberator of the Sky" then
								lib = true
								break
							end
						end
					end
					portalFlags.liberator = lib
					portalFlags.busy = false
				end)
			end
			local function PortalPick(pos, target)
				if game.Workspace:GetAttribute("MAP") ~= "Sea3" then return nil end
				if tick() < (getgenv().PortalCooldown or 0) then return nil end
				portalRefresh()
				local list = {}
				if portalFlags.indra then
					for _, p in ipairs(PORTALS_INDRA) do table.insert(list, p) end
				end
				if portalFlags.liberator then
					for _, p in ipairs(PORTALS_TIKI) do table.insert(list, p) end
				end
				local best, bestCost = nil, (pos - target).Magnitude - PORTAL_MIN_SAVING
				for _, p in ipairs(list) do
					local cost = (pos - p.gate).Magnitude + (p.remote - target).Magnitude
					if cost < bestCost then best, bestCost = p, cost end
				end
				return best
			end
			local function PortalUse(portal)
				if getgenv().Tween then
					getgenv().Tween:Pause()
					getgenv().Tween:Cancel()
				end
				getgenv().CurrentTargetPos = nil
				tagTeleporting()
				pcall(function()
					game.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", portal.remote)
				end)
				getgenv().PortalCooldown = tick() + PORTAL_COOLDOWN
				task.wait(0.1)
			end
			-- [/PORTAL SEA 3] --------------------------------------------------------
			toTarget = function(p52, p53, p54, p55, p56)
				if IsPlayerDead() then
					if getgenv().Tween then
						getgenv().Tween:Pause()
						getgenv().Tween:Cancel()
					end
					repeat
						wait()
						if getgenv().Tween then
							getgenv().Tween:Pause()
							getgenv().Tween:Cancel()
						end
					until LocalPlayer2.Character:FindFirstChild("Humanoid") and LocalPlayer2.Character.Humanoid.Health > 0
					wait(3)
					return
				end
				if LocalPlayer2.Character:FindFirstChild("Humanoid") and LocalPlayer2.Character.Humanoid.Sit then
					if getgenv().Tween then
						getgenv().Tween:Pause()
						getgenv().Tween:Cancel()
					end
					wait(1)
					getgenv().noclip = false
					VirtualInputManager:SendKeyEvent(true, "Space", false, game)
					wait()
					VirtualInputManager:SendKeyEvent(false, "Space", false, game)
					wait(1)
					if LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") then
						if LocalPlayer2.Character.HumanoidRootPart:FindFirstChild("EffectsSY") then
							LocalPlayer2.Character.HumanoidRootPart.EffectsSY:Destroy()
						end
					end
					wait(0.5)
					LocalPlayer2.Character.Humanoid.Jump = true
					wait(1)
					LocalPlayer2.Character.HumanoidRootPart.CFrame *= CFrame.new(0, 10, 0)
					return
				end
				local TweenService = game:service("TweenService")
				if LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") then
					do -- [PORTAL SEA 3] chon cong neu di qua cong ngan hon > 1000 stud
						local hrpPortal = LocalPlayer2.Character.HumanoidRootPart
						local portal = PortalPick(hrpPortal.Position, p53)
						if portal then
							if (hrpPortal.Position - portal.gate).Magnitude > PORTAL_GATE_RANGE then
								p53, p54, p56 = portal.gate, CFrame.new(portal.gate), true
							else
								PortalUse(portal)
								return
							end
						end
					end
					for k, v in pairs(t23) do
						if not ((p53 - v).Magnitude <= 3000) then
							continue
						end
						if not ((p53 - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude >= 3000) then
							continue
						end
						getgenv().noclip = true
						local speed = getgenv().TweenSpeed or 300
						getgenv().Tween = TweenToCFrame(LocalPlayer2.Character:WaitForChild("HumanoidRootPart"), CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375) * CFrame.new(0, 4, -2), speed)
						getgenv().noclip = true
						getgenv().Tween:Play()
						if (CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375).Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude < 15 then
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check")
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport")
							game.ReplicatedStorage.MapStash["Temple of Time"].Parent = workspace.Map
							LocalPlayer2.CharacterAdded:Once(function()
								if not workspace:GetAttribute("RestartingTemple") then
									workspace:SetAttribute("RestartingTemple", true)
									task.delay(0.1, function()
										workspace:SetAttribute("RestartingTemple", nil)
									end)
									if workspace.Map:FindFirstChild("Temple of Time") then
										workspace.Map["Temple of Time"].Parent = game.ReplicatedStorage.MapStash
									end
								end
							end)
						end
						return
					end
					local speed = getgenv().TweenSpeed or 300
					local tweenInfo = TweenInfo.new((p53 - p52).Magnitude / speed, Enum.EasingStyle.Linear)
					if game.Workspace:GetAttribute("MAP") == "Sea3" then
						if (p53 - Vector3.new(28609.3925, 14896.5332, 106.4216)).Magnitude > 3000 then
							if (Vector3.new(28609.3925, 14896.5332, 106.4216) - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 3000 then
								getgenv().Tween = TweenToCFrame(LocalPlayer2.Character:WaitForChild("HumanoidRootPart"), CFrame.new(28609.3925, 14896.5332, 106.4216), speed)
								getgenv().noclip = true
								getgenv().Tween:Play()
								if (Vector3.new(28609.3925, 14896.5332, 106.4216) - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude < 8 then
									game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check")
									game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "TeleportBack")
									if getgenv().Tween then
										getgenv().Tween:Pause()
										getgenv().Tween:Cancel()
									end
								end
								return
							end
						end
					end
					local targetPos = p54.Position
					local distToTarget = (targetPos - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude
					if distToTarget > 15 or p55 or ReadyToDodge then
						if LocalPlayer2.Character:FindFirstChild("Humanoid") and LocalPlayer2.Character.Humanoid.Health > 0 then
							local cFrame = CFrame.new(0, 0, 0)
							if not p56 and ReadyToDodge then
								cFrame = CFrame.new(0, 200, 0)
							end
							if (Vector3.new(0, LocalPlayer2.Character.HumanoidRootPart.Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude <= 60 then
								LocalPlayer2.Character.HumanoidRootPart.CFrame *= CFrame.new(0, 20, 0)
							end
							local finalGoal = p54 * cFrame
							local isSameTarget = getgenv().CurrentTargetPos and (getgenv().CurrentTargetPos - finalGoal.Position).Magnitude < 5
							if not (isSameTarget and getgenv().Tween and getgenv().Tween.PlaybackState == Enum.PlaybackState.Playing) then
								if getgenv().Tween then
									getgenv().Tween:Cancel()
								end
								getgenv().CurrentTargetPos = finalGoal.Position
								local tweenDist = (finalGoal.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude
								local dynamicTweenInfo = TweenInfo.new(math.max(tweenDist / speed, 0.05), Enum.EasingStyle.Linear)
								getgenv().Tween = TweenToCFrame(LocalPlayer2.Character.HumanoidRootPart, finalGoal, speed)
								getgenv().Tween:Play()
							end
							getgenv().noclip = true
						end
					else
						getgenv().noclip = true
						if getgenv().Tween then
							getgenv().Tween:Pause()
							getgenv().Tween:Cancel()
						end
						getgenv().CurrentTargetPos = nil
						LocalPlayer2.Character.HumanoidRootPart.CFrame = p54
					end
				end
			end
		end
		getgenv().AnimCache = {}
		local Animation = Instance.new("Animation")
		PlayCachedAnimation = function(p57, p58)
			Animation.AnimationId = p58
			if not getgenv().AnimCache[p58] then
				getgenv().AnimCache[p58] = p57:LoadAnimation(Animation)
			end
			local v266 = getgenv().AnimCache[p58]
			for _, v in ipairs(p57.Animator:GetPlayingAnimationTracks()) do
				if v ~= v266 then
					v:Stop()
				end
			end
			v266:Play()
		end
		getgenv().SendMessage = function(p59)
			task.wait(1)
			local v269 = "rbxassetid://" .. "507766666" .. "=bananauser=" .. tostring(p59)
			PlayCachedAnimation(game.Players.LocalPlayer.Character:WaitForChild("Humanoid"), v269)
		end
		getgenv().SendMessageActiveRace = function(p60)
			local LocalPlayer3 = game.Players.LocalPlayer
			local v271 = "rbxassetid://" .. "507766666" .. "=bananauser=" .. p60 .. " " .. LocalPlayer3.Name
			PlayCachedAnimation(LocalPlayer3.Character:WaitForChild("Humanoid"), v271)
		end
		local v272 = math.random(100000, 999999)
		getgenv().SendAccMain = function()
			SendMessage("AccMain:" .. tostring(v272))
		end
		getgenv().AcountHelp = {}
		getgenv().AccountMain = {}
		getgenv().AccountFarmTrain = {}
		do
			local function v273(p61)
				for _, v in ipairs(getgenv().ConfigV4["Account Up Gear"]) do
					if v == p61 then
						return true
					end
				end
				return false
			end
			getgenv().SendMessageAgain = true
			getgenv().SendMessageAgain2 = true
			local function v276(p62)
				p62.AnimationPlayed:Connect(function(p63)
					local match = p63.Animation.AnimationId:match("bananauser=(.+)")
					if not match then
						return
					end
					local v278 = string.split(match, " ")
					local v279 = v278[1]
					local v280 = v278[2] or ""
					if v280 == game.Players.LocalPlayer.Name then
						return
					end
					if not v279 then
						return
					end
					local AccountFarmTrain = getgenv().AccountFarmTrain
					if v279 ~= "FarmTrain" then
						if v279 == "DoneFarmTrain" then
							local v282 = table.find(AccountFarmTrain, v280)
							if v282 then
								table.remove(AccountFarmTrain, v282)
							end
						elseif v279 == "ActiveRace" then
							getgenv().TurnonRacev3 = true
						elseif v279 == "JoinJobID" then
							local v283 = v278[2]
							local v284 = v278[3]
							if getgenv().AutoJoinEnabled and v284 ~= game.Players.LocalPlayer.Name and v283 and v283 ~= "" then
								task.spawn(function()
									wait(1)
									print("ccc")
									print("[JOIN] Received JobID:", v283, "from", v284)
									game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", v283)
								end)
							end
						elseif v279 == "RequestStatus" then
							local v285 = v278[2]
							if v273(game.Players.LocalPlayer.Name) and v285 ~= game.Players.LocalPlayer.Name then
								getgenv().SendMessageAgain = true
								getgenv().SendMessageAgain2 = true
								print("[UPGEAR] Returned status to:", v285)
							end
						end
					elseif not table.find(AccountFarmTrain, v280) then
						table.insert(AccountFarmTrain, v280)
					end
				end)
			end
			local function v286(p64)
				if p64.Character then
					local Humanoid = p64.Character:FindFirstChild("Humanoid")
					if Humanoid then
						v276(Humanoid, p64)
					end
				end
				p64.CharacterAdded:Connect(function(character)
					local Humanoid = character:WaitForChild("Humanoid", 5)
					if Humanoid then
						v276(Humanoid, p64)
					end
				end)
			end
			for _, player in ipairs(game.Players:GetPlayers()) do
				v286(player)
			end
			game.Players.PlayerAdded:Connect(function(player)
				v286(player)
				task.wait(1)
				if v273(player.Name) then
					getgenv().SendMessage("RequestStatus " .. player.Name)
				end
			end)
		end
		CountFarmTrain = function()
			local LocalPlayer3 = game.Players.LocalPlayer
			local n23 = 0
			for _, v in ipairs(getgenv().ConfigV4["Account Up Gear"]) do
				if not Players2:FindFirstChild(v) then
					continue
				end
				n23 += 1
				if v == LocalPlayer3.Name then
					return n23
				end
			end
			return nil
		end
		DetectNamePlayer = function()
			local t24 = {}
			for _, child in pairs(Players2:GetChildren()) do
				if not (child.Name == LocalPlayer2.Name or table.find(t24, child.Name)) then
					table.insert(t24, child.Name)
				end
			end
			return t24
		end
		CheckRace = function()
			local response = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
			local response2 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1")
			if game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed") then
				return " V4"
			end
			if response == -2 then
				return " V3"
			end
			if response2 == -2 then
				return " V2"
			end
			return " V1"
		end
		DetectItemPlr = function(p65)
			if not LocalPlayer2.Character:FindFirstChild(p65) then
				if not LocalPlayer2.Backpack:FindFirstChild(p65) then
					return
				end
			end
			return true
		end
		CreateTweenFloat = function()
			if not LocalPlayer2.Character.HumanoidRootPart:FindFirstChild("EffectsSY") then
				local BodyVelocity = Instance.new("BodyVelocity")
				BodyVelocity.Parent = LocalPlayer2.Character.HumanoidRootPart
				BodyVelocity.Name = "EffectsSY"
				BodyVelocity.Velocity = Vector3.new(0, 0, 0)
				BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
			end
		end
		game:GetService("RunService").Stepped:Connect(function()
			if getgenv().noclip then
				if LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") then
					if LocalPlayer2.Character:FindFirstChild("Humanoid") then
						local next_ = next
						local descendants, v305 = LocalPlayer2.Character:GetDescendants()
						for _, v in next_, descendants, v305 do
							if (v:IsA("MeshPart") or v:IsA("Part")) and v.CanCollide then
								v.CanCollide = false
							end
						end
					end
				end
			end
		end)
		game:GetService("RunService").Stepped:connect(function()
			pcall(function()
				if getgenv().noclip then
					if LocalPlayer2.Character:FindFirstChild("Humanoid") then
						CreateTweenFloat()
					end
				end
				if not getgenv().noclip then
					if LocalPlayer2.Character:FindFirstChild("Humanoid") then
						if LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") then
							if LocalPlayer2.Character.HumanoidRootPart:FindFirstChild("EffectsSY") then
								LocalPlayer2.Character.HumanoidRootPart.EffectsSY:Destroy()
							end
						end
					end
				end
			end)
		end)
		local u308
		sizepart = function(p66)
			u308 = p66
			if not p66.HumanoidRootPart:FindFirstChild("vando") and LocalPlayer2:DistanceFromCharacter(p66.HumanoidRootPart.Position) <= 50 then
				local next_ = next
				local descendants, v311 = p66:GetDescendants()
				for _, v in next_, descendants, v311 do
					if (v:IsA("Part") or v:IsA("MeshPart")) and v.CanCollide then
						v.CanCollide = false
					end
				end
			end
		end
		do
			local u314
			local CFrame_
			DeleteIgnoredMob = function()
				for _, child in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
					if child:IsA("Model") and child:FindFirstChild("Ignored") then
						child.Ignored:Destroy()
					end
				end
			end
			IsMobAlive = function(p67)
				if p67 and p67.Parent and p67:FindFirstChild("HumanoidRootPart") and p67:FindFirstChildWhichIsA("Humanoid") and p67.Humanoid.Health > 0 then
					return true
				end
			end
			DetectMob = function(p68)
				local huge = math.huge
				local v319
				for _, child in pairs(game.Workspace.Enemies:GetChildren()) do
					if (typeof(p68) == "table" and table.find(p68, child.Name) or child.Name == p68) and IsMobAlive(child) then
						local magnitude = (child.HumanoidRootPart.Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).magnitude
						if magnitude < huge then
							huge = magnitude
							v319 = child
						end
					end
				end
				return v319
			end
			local function v323(p69)
				local children, v325 = game.ReplicatedStorage:GetChildren()
				for _, v in next, children, v325 do
					if (typeof(p69) == "table" and table.find(p69, v.Name) or v.Name == p69) and IsMobAlive(v) then
						return v
					end
				end
				local children2, v329 = game.Workspace.Enemies:GetChildren()
				for _, v in next, children2, v329 do
					if (typeof(p69) == "table" and table.find(p69, v.Name) or v.Name == p69) and IsMobAlive(v) then
						return v
					end
				end
			end
			CheckNameBoss = v323
			local t25 = {}
			getcenter = function(p70)
				local n24 = 0
				local Position
				if string.find(p70, "Lv.") then
					name1 = p70:gsub(" %pLv. %d+%p", "")
				end
				for _, v in pairs(t25) do
					local v337
					if string.find(v.Name, "Lv.") then
						v337 = v.Name:gsub(" %pLv. %d+%p", "")
					end
					if v:IsA("Part") and (v337 and v337 == p70 or p70 == v.Name or name1 and v.Name == name1) then
						if Position == nil then
							Position = v.Position
							n24 += 1
						else
							Position += v.Position
							n24 += 1
						end
					end
				end
				return CFrame.new(Position / n24)
			end
			DetectPartMobBring = function(p71, p72, p73, p74)
				local t26 = {}
				local v339
				if string.find(p71, "Lv.") then
					v339 = p71:gsub(" %pLv. %d+%p", "")
				end
				for _, v in pairs(t25) do
					local v342
					if string.find(v.Name, "Lv.") then
						v342 = v.Name:gsub(" %pLv. %d+%p", "")
					end
					if v:IsA("Part") then
						if (not v342 or v342 ~= p71) and p71 ~= v.Name then
							if not v339 then
								continue
							end
							if v.Name ~= v339 then
								continue
							end
						end
						table.insert(t26, v)
					end
				end
				if p73 then
					local huge = math.huge
					local v344
					for _, v in next, t26, nil do
						local Magnitude = (p72.HumanoidRootPart.Position - v.Position).Magnitude
						if Magnitude < huge then
							huge = Magnitude
							v344 = v
						end
					end
					return v344
				end
				local t27 = {}
				for _, v in next, t26, nil do
					if (p74.Position - v.Position).Magnitude <= 200 then
						table.insert(t27, v)
					end
				end
				if #t27 < #t26 then
					return true
				end
			end
			isnetworkowner2 = function(p75)
				local children, v352 = game.Workspace.Characters:GetChildren()
				for _, v in next, children, v352 do
					if v.Name == LocalPlayer2.Name then
						continue
					end
					if not v:FindFirstChild("HumanoidRootPart") then
						continue
					end
					if (v.HumanoidRootPart.Position - p75.Position).Magnitude <= 300 then
						return false
					end
				end
				return true
			end
			BringMob = function(p76)
				if p76 and u314 ~= p76 then
					u314 = p76
					CFrame_ = DetectPartMobBring(p76.Name, p76, true).CFrame
					if game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg" then
						if LocalPlayer2.Character:FindFirstChild("RaceTransformed") and LocalPlayer2.Character.RaceTransformed.Value then
							CFrame_ = getcenter(p76.Name)
						end
					end
					DeleteIgnoredMob()
				end
				if DaBringMob then
					delay(0.1, function()
						getgenv().DaBringMob = false
					end)
					return
				end
				local t28 = {}
				if not p76:FindFirstChild("Ignored") then
					table.insert(t28, p76)
				end
				local n25 = 200
				local n26 = 2
				if game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg" then
					if LocalPlayer2.Character:FindFirstChild("RaceTransformed") and LocalPlayer2.Character.RaceTransformed.Value then
						n25 = 300
						n26 = 6
					end
				end
				for _, child in pairs(workspace.Enemies:GetChildren()) do
					if child ~= p76 and child.Name == p76.Name and not child:FindFirstChild("Ignored") and IsMobAlive(child) and isnetworkowner2(child.HumanoidRootPart) and (child.HumanoidRootPart.Position - CFrame_.Position).Magnitude <= n25 and n26 > #t28 then
						table.insert(t28, child)
					end
				end
				if CFrame_ and (LocalPlayer2.Character.HumanoidRootPart.Position - p76.HumanoidRootPart.Position).Magnitude <= 50 and isnetworkowner2(LocalPlayer2.Character.HumanoidRootPart) and #t28 >= 2 then
					for _, v in pairs(t28) do
						sizepart(v)
						if isnetworkowner2(v.HumanoidRootPart) then
							v.HumanoidRootPart.CFrame = CFrame_ * CFrame.new(0, math.random(0, 2), math.random(0, 2))
							task.spawn(function()
								local Health = v.Humanoid.Health
								task.wait(2.2)
								if not (v.Humanoid.Health ~= Health or v:FindFirstChild("Ignored")) then
									v.HumanoidRootPart.CFrame = v.WorldPivot
									Instance.new("IntValue", v).Name = "Ignored"
									task.wait(0.3)
								end
							end)
						else
							v.HumanoidRootPart.CFrame = v.WorldPivot
							Instance.new("IntValue", v).Name = "Ignored"
							task.wait(0.3)
						end
						getgenv().DaBringMob = true
					end
				end
			end
			for _, v in pairs(getnilinstances()) do
				local v365
				if v:GetAttribute("DisplayName") then
					if string.find(v:GetAttribute("DisplayName"), "Lv.") then
						v365 = v:GetAttribute("DisplayName"):gsub(" %pLv. %d+%p", "")
					end
				end
				if v365 then
					table.insert(t25, v)
				end
			end
			for _, child in pairs(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()) do
				local v368
				if child:GetAttribute("DisplayName") and string.find(child:GetAttribute("DisplayName"), "Lv.") then
					v368 = child:GetAttribute("DisplayName"):gsub(" %pLv. %d+%p", "")
				end
				if v368 then
					table.insert(t25, child)
				end
			end
			DetectPartSpawnMob = function(p77, p78)
				local v369
				if string.find(p77, "Lv.") then
					v369 = p77:gsub(" %pLv. %d+%p", "")
				end
				for _, v in pairs(t25) do
					local v372
					if string.find(v.Name, "Lv.") then
						v372 = v.Name:gsub(" %pLv. %d+%p", "")
					end
					if not v:IsA("Part") or (not v372 or v372 ~= p77) and p77 ~= v.Name and (not v369 or v.Name ~= v369) or (not p78 or v:FindFirstChild("Ignored")) and p78 then
						continue
					end
					if not table.find(t25, v) then
						table.insert(t25, v)
					end
					return v
				end
				for _, child in pairs(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()) do
					local v375
					if string.find(child.Name, "Lv.") then
						v375 = child.Name:gsub(" %pLv. %d+%p", "")
					end
					if not child:IsA("Part") or (not v375 or v375 ~= p77) and p77 ~= child.Name and (not v369 or child.Name ~= v369) or (not p78 or child:FindFirstChild("Ignored")) and p78 then
						continue
					end
					if not table.find(t25, child) then
						table.insert(t25, child)
					end
					return child
				end
				for _, v in pairs(getnilinstances()) do
					local v378
					if string.find(v.Name, "Lv.") then
						v378 = v.Name:gsub(" %pLv. %d+%p", "")
					end
					if not v:IsA("Part") then
						continue
					end
					if (not v378 or v378 ~= p77) and p77 ~= v.Name then
						if not v369 then
							continue
						end
						if v.Name ~= v369 then
							continue
						end
					end
					if (not p78 or v:FindFirstChild("Ignored")) and p78 then
						continue
					end
					if not p78 then
					end
					if not table.find(t25, v) then
						table.insert(t25, v)
					end
					return v
				end
				return nil
			end
		end
		local function v379(p79, p80, p81)
			local t29 = {}
			for _, child in pairs(p79:GetChildren()) do
				if child:IsA("BasePart") and (child.Position - p80).magnitude <= p81 then
					t29[#t29 + 1] = child
				end
			end
			return t29
		end
		GetAllChildAttack = function(p82)
			local children = workspace:WaitForChild("Enemies"):GetChildren()
			local children2 = workspace:WaitForChild("Characters"):GetChildren()
			local t30 = {}
			for _, child in pairs(children) do
				table.insert(t30, child)
			end
			if p82 then
				for _, v in pairs(children2) do
					table.insert(t30, v)
				end
			end
			return t30
		end
		getgenv().getBladeHits = function(p83, p84, p85, p86)
			game:GetService("CollectionService")
			local t31 = {}
			local v391 = GetAllChildAttack(p86)
			for _, v in pairs(p84) do
				for _, v2 in pairs(v391) do
					if v2:IsDescendantOf(game.Workspace) then
						local v396 = p85
						if game.Players:GetPlayerFromCharacter(v2) then
							v396 /= 1.5
						end
						if v2 ~= p83 and v2:FindFirstChild("HumanoidRootPart") then
							local t32 = { v2.HumanoidRootPart.Position }
							if v2.HumanoidRootPart.Size.Y > 5 then
								table.insert(t32, (v2.HumanoidRootPart.CFrame * CFrame.new(0, -v2.HumanoidRootPart.Size.Y * 1.5 + 3, 0)).p)
							end
							local v398 = false
							for _, v3 in pairs(t32) do
								if (v3 - v.Position).magnitude < 10 + v396 + v2.HumanoidRootPart.Size.X / 2 then
									v398 = true
									break
								end
							end
							if v398 then
								local v401 = v379(v2, v.Position, v396 + v2.HumanoidRootPart.Size.X / 2)
								for _, v3 in pairs(v401) do
									t31[#t31 + 1] = v3
								end
							end
						end
					end
				end
			end
			return t31
		end
		do
			local RERegisterAttack = game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RE/RegisterAttack")
			local RegisterHit = require(game.ReplicatedStorage.Modules.Net):RemoteEvent("RegisterHit", true)
			local t33 = {}
			for _, v in {
				"RightUpperArm",
				"RightLowerArm",
				"RightHand",
				"RightUpperLeg",
				"RightLowerLeg",
				"RightFoot",
				"LeftUpperArm",
				"LeftLowerArm",
				"LeftHand",
				"LeftUpperLeg",
				"LeftLowerLeg",
				"LeftFoot",
				"UpperTorso",
				"LowerTorso",
				"Head"
			}, nil, nil do
				t33[v] = true
			end
			local CombatUtil = require(game:GetService("ReplicatedStorage").Modules.CombatUtil)
			AttackAOE = function(p87, p88)
				local t34 = {}
				local t35 = {}
				local v412
				local v413
				local getBladeHits = getgenv().getBladeHits
				local Character = LocalPlayer2.Character
				local t36 = { LocalPlayer2.Character.HumanoidRootPart }
				local v417 = p87 or 80
				for _, v in getBladeHits(Character, t36, v417, p88) do
					local rigOfHitPart = CombatUtil:GetRigOfHitPart(v)
					if not rigOfHitPart then
						warn("No rig found for hit part:", v)
					elseif t33[v.Name] then
						local Summoner = rigOfHitPart:FindFirstChild("Summoner")
						local Summoner2 = LocalPlayer2.Character:FindFirstChild("Summoner")
						if not Summoner2 or rigOfHitPart ~= Summoner2.Value.Character then
							if game.Players:GetPlayerFromCharacter(LocalPlayer2.Character) and Summoner then
								if Summoner.Value == game.Players:GetPlayerFromCharacter(LocalPlayer2.Character) then
									continue
								end
							end
							if not v159 or not rigOfHitPart:IsDescendantOf(workspace.Enemies) or Summoner2 or Summoner then
								if rigOfHitPart ~= l_Parent_0 and CombatUtil:IsVulnerable(rigOfHitPart) then
									v412 = rigOfHitPart
									v413 = v
									table.insert(t34, {
										rigOfHitPart,
										v
									})
									table.insert(t35, rigOfHitPart)
								end
							end
						end
					end
				end
				local t37 = {}
				for _, v in pairs(t34) do
					table.insert(t37, v)
				end
				table.insert(t37, {
					v412,
					v413
				})
				if #t37 > 0 then
					return t37
				end
			end
			AttackFunction = function(p89)
				if game.Players.LocalPlayer.Character.Stun.Value == 0 then
					bladehit = AttackAOE(p89)
					if bladehit then
						RERegisterAttack:FireServer(0)
						RegisterHit:FireServer(table.remove(bladehit, 1)[2], bladehit)
						table.clear(bladehit)
					end
				end
			end
		end
		getgenv().ClickM1 = function(p90, p91)
			if LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") then
				if (LocalPlayer2.Character.HumanoidRootPart.Position - p90.HumanoidRootPart.Position).Magnitude < 70 and p90.Humanoid.Health > 0 then
					if p91 then
						AttackFunction(80)
					else
						AttackFunction(30)
					end
				end
			end
		end
		NameWeapon = function(p92, p93)
			local children, v427 = LocalPlayer2.Backpack:GetChildren()
			for _, v in next, children, v427 do
				if not v:IsA("Tool") then
					continue
				end
				if v.ToolTip ~= p92 then
					continue
				end
				if p93 then
					return v
				end
				return v.Name
			end
			local children2, v431 = LocalPlayer2.Character:GetChildren()
			for _, v in next, children2, v431 do
				if not v:IsA("Tool") or v.ToolTip ~= p92 then
					continue
				end
				if p93 then
					return v
				end
				return v.Name
			end
		end
		equiptool = function(p94)
			if p94 and LocalPlayer2:FindFirstChild("Backpack") then
				if LocalPlayer2.Backpack:FindFirstChild(p94) and not LocalPlayer2.Character.Humanoid.Sit then
					LocalPlayer2.Character.Humanoid:EquipTool(LocalPlayer2.Backpack:FindFirstChild(p94))
				end
			end
		end
		local function v434()
			equiptool(NameWeapon("Melee"))
		end
		UsedualFlock = v434
		checkplatebarito = function()
			local BartiloPlates = game:GetService("Workspace").Map.Dressrosa.BartiloPlates
			for i = 1, 8 do
				local v437 = BartiloPlates["Plate" .. i]
				if not v437 then
					continue
				end
				if v437.BrickColor == BrickColor.new("Sand yellow") then
					return "Plate" .. i
				end
			end
		end
		local t38 = {}
		DetectNameTablePart = function(p95)
			for _, v in next, p95, nil do
				if not table.find(t38, v) then
					return v
				end
			end
		end
		AutoQuestBarito = function()
			if getgenv().SetStatus then
				getgenv().SetStatus("Doing Bartilo Quest")
			end
			if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") ~= 0 then
				if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
					local Jeremy = CheckNameBoss("Jeremy")
					if Jeremy then
						repeat
							task.wait()
							sizepart(Jeremy)
							UsedualFlock()
							ClickM1(Jeremy)
							toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, Jeremy.HumanoidRootPart.Position, Jeremy.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
						until not IsMobAlive(Jeremy)
					end
				elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
					repeat
						task.wait()
						if (LocalPlayer2.Character.HumanoidRootPart.Position - Vector3.new(-1835.65, 10.4325, 1679.75)).Magnitude > 100 then
							toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, Vector3.new(-1835.65, 10.4325, 1679.75), CFrame.new(-1835.65, 10.4325, 1679.75))
						else
							LocalPlayer2.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()].CFrame
							task.wait()
							firetouchinterest(game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()], game.Players.LocalPlayer.Character.HumanoidRootPart, 0)
							firetouchinterest(game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()], game.Players.LocalPlayer.Character.HumanoidRootPart, 1)
						end
					until game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 3
				end
			elseif string.find(game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Swan Pirates") and string.find(game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "50") and game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible then
				local v442 = DetectMob("Swan Pirate")
				if v442 then
					repeat
						task.wait()
						sizepart(v442)
						BringMob(v442)
						UsedualFlock()
						ClickM1(v442)
						toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v442.HumanoidRootPart.Position, v442.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					until not IsMobAlive(v442)
				elseif typeof("Swan Pirate") == "table" then
					if #t38 >= 11 then
						t38 = {}
						return
					end
					local v443 = DetectPartSpawnMob(DetectNameTablePart("Swan Pirate"))
					if v443 then
						table.insert(t38, DetectNameTablePart("Swan Pirate"))
						while true do
							wait()
							toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v443.Position, v443.CFrame * CFrame.new(0, 60, 0))
							if (v443.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 100 then
								break
							elseif DetectMob("Swan Pirate") then
								break
							end
						end
						wait(1)
					end
				else
					local v444 = DetectPartSpawnMob("Swan Pirate", true)
					if v444 then
						Instance.new("IntValue", v444).Name = "Ignored"
						while true do
							wait()
							toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v444.Position, v444.CFrame * CFrame.new(0, 60, 0))
							if (v444.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 100 then
								break
							elseif DetectMob("Swan Pirate") then
								break
							end
						end
						wait(1)
					else
						DeleteIgnoredMobSpawn()
					end
				end
			elseif (LocalPlayer2.Character.HumanoidRootPart.Position - CFrame.new(-456.28952, 73.0200958, 299.895966).Position).Magnitude > 8 then
				toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, CFrame.new(-456.28952, 73.0200958, 299.895966).Position, CFrame.new(-456.28952, 73.0200958, 299.895966))
			else
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
					"StartQuest",
					"BartiloQuest",
					1
				}))
			end
		end
		getgenv().Chests = {}
		getgenv().BlBossHuman = {}
		loadstring([[    getgenv().GetChests = function()
        local Dist = math.huge
        local Chest
        local Counter
        for _, v in next, game:GetService("CollectionService"):GetTagged("_ChestTagged") do
            if #getgenv().Chests < 10 then
                local Mag = game.Players.LocalPlayer:DistanceFromCharacter(v.Position)
                if Mag < Dist then
                    Counter = i
                    Dist = Mag
                    Chest = v
                    table.insert(getgenv().Chests, Chest)
                end
            end
        end
    end
]])()
		PathFindChest = function()
			local children, v446 = game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()
			for _, v in next, children, v446 do
				if v:IsA("Model") and v:FindFirstChild("Part") and not v:FindFirstChild("Ignored") then
					return v
				end
			end
		end
		TweenFindChest = function()
			local v449 = PathFindChest()
			if v449 then
				toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v449.Part.Position, v449.Part.CFrame)
				if (v449.Part.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
					Instance.new("IntValue", v449).Name = "Ignored"
				end
			else
				local game_ = game
				for _, child in pairs(game_:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
					if child:FindFirstChild("Ignored") then
						child:FindFirstChild("Ignored"):Destroy()
					end
				end
			end
		end
		GetNearestChest = function()
			local huge = math.huge
			local v454
			local tagged, v456 = game:GetService("CollectionService"):GetTagged("_ChestTagged")
			for _, v in next, tagged, v456 do
				if not v:GetAttribute("IsDisabled") and not v:FindFirstChild("Ignored") then
					local v459 = LocalPlayer2:DistanceFromCharacter(v.Position)
					if v459 < huge then
						huge = v459
						v454 = v
					end
				end
			end
			return v454
		end
		AutoMinkV2 = function()
			local v460 = GetNearestChest()
			if v460 then
				local now2
				repeat
					task.wait()
					if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v460.Position).Magnitude <= 5 then
						if not now2 then
							now2 = tick()
						elseif tick() - now2 >= 5 then
							Instance.new("IntValue", v460).Name = "Ignored"
							wait(0.5)
						end
						getgenv().noclip = false
						game:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, game)
						wait()
						game:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, game)
						firetouchinterest(v460, game.Players.LocalPlayer.Character.HumanoidRootPart, 0)
						firetouchinterest(v460, game.Players.LocalPlayer.Character.HumanoidRootPart, 1)
					else
						toTarget(game.Players.LocalPlayer.Character.HumanoidRootPart.Position, v460.Position, v460.CFrame * CFrame.new(0, 1, 0), true)
					end
				until not v460.Parent or v460:GetAttribute("IsDisabled") or v460:FindFirstChild("Ignored")
				wait(1)
			else
				local v462 = PathFindChest()
				if v462 then
					toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v462.Part.Position, v462.Part.CFrame)
					if (v462.Part.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
						Instance.new("IntValue", v462).Name = "Ignored"
					end
				else
					for _, child in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
						if child:FindFirstChild("Ignored") then
							child:FindFirstChild("Ignored"):Destroy()
						end
					end
				end
			end
		end
		Remote = function(p96, p97, p98)
			if not p96 and p98 then
				game.ReplicatedStorage.Remotes.CommF_:InvokeServer(p97, true)
			else
				game.ReplicatedStorage.Remotes.CommF_:InvokeServer(p96, p97, p98)
			end
		end
		getgenv().tablefruitausea3 = {}
		do
			local t39 = {}
			local t40 = {}
			local next_ = next
			local response, v469 = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", false)
			for _, v in next_, response, v469 do
				if v.Price >= 1000000 then
					table.insert(t39, string.split(v.Name, "-")[1] .. " Fruit")
					getgenv().tablefruitausea3[v.Name] = v.Price
				end
				table.insert(t40, v.Name)
			end
			getgenv().tablefruitausea3["Dragon (East)-Dragon (East)"] = 15000000
			getgenv().tablefruitausea3["Dragon (West)-Dragon (West)"] = 15000000
			getbackpack = function()
				mybackpack = {}
				local children, v473 = game.Players.LocalPlayer.Backpack:GetChildren()
				for _, v in next, children, v473 do
					if v:IsA("Tool") and table.find(t39, v.Name) then
						table.insert(mybackpack, v.Name)
					end
				end
				local children2, v477 = game.Players.LocalPlayer.Character:GetChildren()
				for _, v in next, children2, v477 do
					if v:IsA("Tool") and table.find(t39, v.Name) then
						table.insert(mybackpack, v.Name)
					end
				end
				return mybackpack
			end
		end
		CheckFruitplr = function()
			local Name2
			for _, child in pairs(LocalPlayer2.Backpack:GetChildren()) do
				if string.find(child.Name, "Fruit") then
					Name2 = child.Name
				end
			end
			for _, child in pairs(LocalPlayer2.Character:GetChildren()) do
				if string.find(child.Name, "Fruit") then
					Name2 = child.Name
				end
			end
			return Name2
		end
		TakeFruitInventory = function(p99)
			local huge = math.huge
			local v486
			local response, v488 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("getInventory")
			for _, v in next, response, v488 do
				if v.Type ~= "Blox Fruit" then
					continue
				end
				if p99 then
					if not getgenv().tablefruitausea3[v.Name] then
						return v.Name
					end
					continue
				end
				for k, v2 in pairs(getgenv().tablefruitausea3) do
					if v.Name == k and tonumber(v2) < tonumber(huge) then
						huge = v2
						v486 = k
					end
				end
			end
			return v486
		end
		CheckCDSkillTransformation2 = function(p100, p101)
			local children, v494 = game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills[p100]:GetChildren()
			for _, v in next, children, v494 do
				if v:IsA("Frame") and (v.Name ~= "Template" and not string.find(v.Title.Text, "Transformation") and p101[v.Name] and v.Title.TextColor3 == Color3.new(1, 1, 1) and v.Cooldown.Size == UDim2.new(0, 0, 1, -1) or v.Cooldown.Size == UDim2.new(1, 0, 1, -1)) then
					return v
				end
			end
		end
		CheckCDSkillTransformation = function(p102, p103)
			local children, v498 = game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills[p102]:GetChildren()
			for _, v in next, children, v498 do
				if not v:IsA("Frame") then
					continue
				end
				if v.Name ~= "Template" and not string.find(v.Title.Text, "Transformation") and p103[v.Name] and v.Title.TextColor3 == Color3.new(1, 1, 1) and v.Cooldown.Size == UDim2.new(0, 0, 1, -1) or v.Cooldown.Size == UDim2.new(1, 0, 1, -1) then
					return v
				end
			end
		end
		AutoAllSkill = function()
			local t41 = {
				Z = true,
				X = true,
				C = true,
				V = true,
				F = true
			}
			local Melee = NameWeapon("Melee")
			local Sword = NameWeapon("Sword")
			local v504 = NameWeapon("Blox Fruit")
			local Gun = NameWeapon("Gun")
			local Skills = game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills
			if Melee and not Skills:FindFirstChild(Melee) or Sword and not Skills:FindFirstChild(Sword) or v504 and not Skills:FindFirstChild(v504) or Gun and not Skills:FindFirstChild(Gun) then
				if Melee then
					equiptool(Melee)
				end
				wait(0.2)
				if Sword then
					equiptool(Sword)
				end
				wait(0.2)
				if v504 then
					equiptool(v504)
				end
				wait(0.2)
				if Gun then
					equiptool(Gun)
				end
				return
			end
			local v507 = Melee and CheckCDSkillTransformation(Melee, t41) or Sword and CheckCDSkillTransformation(Sword, t41) or v504 and CheckCDSkillTransformation(v504, t41) or Gun and CheckCDSkillTransformation(Gun, t41)
			if v507 then
				equiptool(v507.Parent.Name)
				game:GetService("VirtualInputManager"):SendKeyEvent(true, v507.Name, false, game)
				task.wait(0.5)
				game:GetService("VirtualInputManager"):SendKeyEvent(false, v507.Name, false, game)
			end
		end
		DetectSeabeast = function()
			local children, v509 = game:GetService("Workspace").SeaBeasts:GetChildren()
			for _, v in next, children, v509 do
				if v.Name ~= "SeaBeast1" then
					continue
				end
				local v512 = v.HealthBBG.Frame.TextLabel.Text:gsub("/%d+,%d+", "")
				local Text = v.HealthBBG.Frame.TextLabel.Text
				local v514
				if string.find(v512, ",") then
					v514 = Text:gsub("%d+,%d+/", "")
				else
					v514 = Text:gsub("%d+/", "")
				end
				local v515 = v514:gsub(",", "")
				if tonumber(v515) >= 90000 then
					return v
				end
			end
			return false
		end
		TeleportSeaEvents = function(p104)
			if p104:FindFirstChild("Engine") then
				toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, p104.Engine.Position, p104.Engine.CFrame * CFrame.new(0, -30, 0))
				return
			end
			if p104.Name ~= "SeaBeast1" then
				local n27 = 20
				if p104.Name == "Terrorshark" then
					n27 = 60
				end
				toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, p104.HumanoidRootPart.Position, p104.HumanoidRootPart.CFrame * CFrame.new(0, n27, 0))
			elseif (Vector3.new(0, p104:FindFirstChild("HumanoidRootPart").Position.Y, 0) - Vector3.new(0, game:GetService("Workspace").Map["WaterBase-Plane"].Position.Y, 0)).Magnitude <= 175 then
				toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, p104.HumanoidRootPart.Position, p104.HumanoidRootPart.CFrame * CFrame.new(0, 200, 50))
			else
				toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, Vector3.new(p104.HumanoidRootPart.Position.X, game:GetService("Workspace").Map["WaterBase-Plane"].Position.Y, p104.HumanoidRootPart.Position.Z), CFrame.new(p104.HumanoidRootPart.Position.X, game:GetService("Workspace").Map["WaterBase-Plane"].Position.Y + 200, p104.HumanoidRootPart.Position.Z))
			end
		end
		AutoFishV2 = function()
			local v517 = DetectSeabeast()
			local v518 = checkboat()
			if v517 then
				repeat
					task.wait()
					TeleportSeaEvents(v517)
					local HumanoidRootPart = v517:FindFirstChild("HumanoidRootPart")
					getgenv().AimPos = CFrame.new(HumanoidRootPart.Position.X, 40, HumanoidRootPart.Position.Z)
					if LocalPlayer2:DistanceFromCharacter(HumanoidRootPart.Position) < 400 then
						AutoAllSkill()
					end
				until not v517.Parent or v517.Health.Value <= 0
			elseif v518 then
				local cFrame = CFrame.new(753.06536865234375, v518.WorldPivot.Y, 6994.5146484375)
				if (v518.VehicleSeat.Position - cFrame.Position).Magnitude > 50 then
					v518.VehicleSeat.CFrame = cFrame
				elseif not LocalPlayer2.Character.Humanoid.Sit then
					toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, v518.VehicleSeat.Position, v518.VehicleSeat.CFrame)
				end
			else
				local cFrame = CFrame.new(-11.948337554931641, 10.293913841247559, 2957.010498046875)
				if (cFrame.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude > 8 then
					toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, cFrame.Position, cFrame)
				else
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
				end
			end
		end
		do
			local t42 = {}
			local t43 = {}
			DetectPlayerAngel = function()
				for _, child in pairs(Players2:GetChildren()) do
					if child.Name == LocalPlayer2.Name then
						continue
					end
					if not game:GetService("Workspace").Characters:FindFirstChild(child.Name) or child.Data.Race.Value ~= "Skypiea" or table.find(t42, child.Name) then
						continue
					end
					if child.Character:FindFirstChild("Humanoid") and child.Character.Humanoid.Health > 0 then
						return child
					end
				end
			end
			DetectPlayerGhoul = function()
				for _, child in pairs(Players2:GetChildren()) do
					if child.Name == LocalPlayer2.Name then
						continue
					end
					if not game:GetService("Workspace").Characters:FindFirstChild(child.Name) or table.find(t43, child.Name) then
						continue
					end
					if child.Character:FindFirstChild("Humanoid") and child.Character.Humanoid.Health > 0 then
						return child
					end
				end
			end
			CheckSafezone = function(p105)
				for _, child in pairs(game:GetService("Workspace")._WorldOrigin.SafeZones:GetChildren()) do
					if child:IsA("Part") and (child.Position - p105.HumanoidRootPart.Position).magnitude <= 400 and p105.Humanoid.Health / p105.Humanoid.MaxHealth >= 0.9 then
						return true
					end
				end
				return false
			end
			CheckPlayercantAttack = function(p106)
				for _, descendant in pairs(game.Players.LocalPlayer.PlayerGui.Notifications:GetDescendants()) do
					if not descendant:IsA("TextLabel") or not string.find(descendant.Text, "attack") or descendant:FindFirstChild(p106.Name) then
						continue
					end
					local TextBox = Instance.new("TextBox")
					TextBox.Parent = descendant.Parent
					TextBox.Name = p106.Name
					descendant:Destroy()
					return true
				end
			end
			CheckAcientOneStatus = function()
				if not game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed") then
					return "You have yet to achieve greatness"
				end
				local response, v536, v537 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Check")
				if response == 1 then
					return "Required Train More"
				end
				if response == 2 or response == 4 or response == 7 then
					return "Can Buy Gear With " .. v537 .. " Fragments"
				end
				if response == 3 then
					return "Required Train More"
				end
				if response == 5 then
					return "You Are Done Your Race."
				end
				if response == 6 then
					return "Upgrades completed: " .. v536 - 2 .. "/3, Need Trains More"
				end
				if response == 8 then
					return "Remaining " .. 10 - v536 .. " training sessions."
				end
				if response == 0 then
					return "Ready For Trial"
				end
				return "You have yet to achieve greatness"
			end
			CheckGoTrain = function()
				local v538 = CheckAcientOneStatus()
				if string.find(v538, "Upgrades completed") or v538 == "Required Train More" or string.find(v538, "training sessions.") or string.find(v538, "Can Buy Gear") then
					return true
				end
			end
			local t44 = {
				{
					"Baking Staff",
					"Head Baker",
					"Cake Guard",
					"Cookie Crafter"
				},
				{
					"Peanut Scout",
					"Peanut President",
					"Ice Cream Chef",
					"Ice Cream Commander"
				},
				{
					"Reborn Skeleton",
					"Demonic Soul",
					"Living Zombie",
					"Posessed Mummy"
				},
				{
					"Cocoa Warrior",
					"Chocolate Bar Battler",
					"Candy Rebel",
					"Sweet Thief"
				},
				{
					"Isle Champion",
					"Serpent Hunter",
					"Skull Slayer",
					"Sun-kissed Warrior"
				},
				{
					"Fishman Raider",
					"Fishman Captain"
				},
				{
					"Forest Pirate",
					"Mythological Pirate"
				},
				{
					"Jungle Pirate",
					"Musketeer Pirate"
				},
				{
					"Dragon Crew Warrior",
					"Dragon Crew Archer",
					"Hydra Enforcer",
					"Venomous Assailant"
				},
				{
					"Pirate Millionaire",
					"Pistol Billionaire"
				}
			}
			BuyGearV4 = function()
				if string.find(CheckAcientOneStatus(), "Can Buy Gear") then
					game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy")
				end
			end
			VerifyNearbyTrial = function()
				local t45 = {
					"Trial of the Machine",
					"Trial of Speed",
					"Trial of Strength",
					"Trial of Water",
					"Trial of the King",
					"Trial of Carnage"
				}
				local children, v542 = workspace._WorldOrigin.Locations:GetChildren()
				for _, v in next, children, v542 do
					if not table.find(t45, v.Name) then
						continue
					end
					if LocalPlayer2:DistanceFromCharacter(v.Position) < 1500 then
						return true
					end
				end
			end
			TeleportSeabeast2 = function(p107)
				if (Vector3.new(0, p107:FindFirstChild("HumanoidRootPart").Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude <= 175 then
					toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, p107.HumanoidRootPart.Position, p107.HumanoidRootPart.CFrame * CFrame.new(0, 200, 50))
				else
					toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, Vector3.new(p107.HumanoidRootPart.Position.X, -60, p107.HumanoidRootPart.Position.Z), CFrame.new(p107.HumanoidRootPart.Position.X, 140, p107.HumanoidRootPart.Position.Z))
				end
			end
			TrialHuman = function()
				if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Strength") then
					StrengthPart = game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"]
					if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
						for _, child in pairs(game.Workspace.Enemies:GetChildren()) do
							if IsMobAlive(child) and (child.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
								return child
							end
						end
					end
				end
			end
			local function v547()
				local _WorldOrigin = workspace:FindFirstChild("_WorldOrigin")
				if not _WorldOrigin then
					return nil
				end
				local Locations = _WorldOrigin:FindFirstChild("Locations")
				if not Locations then
					return nil
				end
				local TrialOfCarnage = Locations:FindFirstChild("Trial of Carnage")
				if not TrialOfCarnage then
					return nil
				end
				local HumanoidRootPart = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not HumanoidRootPart then
					return nil
				end
				if (HumanoidRootPart.Position - TrialOfCarnage.Position).Magnitude > 1000 then
					return nil
				end
				local v552
				local huge = math.huge
				for _, child in pairs(workspace.Enemies:GetChildren()) do
					if IsMobAlive(child) and child:FindFirstChild("HumanoidRootPart") then
						local Magnitude = (child.HumanoidRootPart.Position - TrialOfCarnage.Position).Magnitude
						if Magnitude <= 1000 and Magnitude < huge then
							huge = Magnitude
							v552 = child
						end
					end
				end
				return v552
			end
			GetSeaBeastTrial = function()
				if not game.Workspace.Map:FindFirstChild("FishmanTrial") then
					return
				end
				local TrialOfWater
				if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") then
					TrialOfWater = game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water")
				end
				if TrialOfWater then
					local next_ = next
					local children, v560 = game:GetService("Workspace").SeaBeasts:GetChildren()
					for _, v in next_, children, v560 do
						if not string.find(v.Name, "SeaBeast") then
							continue
						end
						if not v:FindFirstChild("HumanoidRootPart") then
							continue
						end
						if not ((v.HumanoidRootPart.Position - TrialOfWater.Position).Magnitude <= 1500) then
							continue
						end
						if v.Health.Value > 0 then
							return v
						end
					end
				end
			end
			DetectGearUp = function()
				local Buttons = require(game:GetService("Players").LocalPlayer.PlayerGui.TempleGui.LocalScriptTemple.Buttons)
				Buttons.Gear1.GearType = "Default"
				Buttons.Gear4.GearType = "Default"
				Buttons.Gear5.GearType = "Default"
				Buttons.Gear2.GearType = "Alpha"
				Buttons.Gear2.CanSelect = false
				Buttons.Gear3.CanSelect = false
				l_Data_1 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TempleClock", "Check")
				v33 = l_Data_1.Race
				v11 = l_Data_1.HadPoint == true
				v10 = l_Data_1.RaceLevel >= 2
				v12 = l_Data_1.RaceDetails
				Buttons.Gear2.GearType = l_Data_1.RaceDetails.Gears[1] == "A" and "Alpha" or l_Data_1.RaceDetails.Gears[1] == "B" and "Omega" or "Blank"
				Buttons.Gear3.GearType = l_Data_1.RaceDetails.Gears[2] == "A" and "Alpha" or l_Data_1.RaceDetails.Gears[2] == "B" and "Omega" or "Blank"
				local Gear4 = Buttons.Gear4
				local gearType = l_Data_1.RaceDetails.Gears[3] == "A" and "Alpha" or l_Data_1.RaceDetails.Gears[3] == "B" and "Omega"
				Gear4.GearType = gearType or "Blank"
				local Gear2 = Buttons.Gear2
				local unlocked = false
				if l_Data_1.RaceDetails.A + l_Data_1.RaceDetails.B >= 0 then
					unlocked = v10
				end
				Gear2.Unlocked = unlocked
				local Gear3 = Buttons.Gear3
				local unlocked2 = false
				if l_Data_1.RaceDetails.A + l_Data_1.RaceDetails.B >= 1 then
					unlocked2 = v10
				end
				Gear3.Unlocked = unlocked2
				local Gear42 = Buttons.Gear4
				local unlocked3 = false
				if l_Data_1.RaceDetails.A + l_Data_1.RaceDetails.B >= 2 then
					unlocked3 = v10
				end
				Gear42.Unlocked = unlocked3
				Buttons.Gear5.CanSelect = false
				Buttons.Gear5.Unlocked = false
				if l_Data_1.RaceDetails.C >= 1 then
					Buttons.Gear5.Unlocked = true
				end
				Buttons.Gear1.Unlocked = true
				if v10 then
					Buttons.Gear1.CanSelect = false
					Buttons.Gear1.GearType = "Default"
				else
					Buttons.Gear1.CanSelect = true
					Buttons.Gear1.GearType = "Blank"
					v11 = true
				end
				if v11 then
					local Gear22 = Buttons.Gear2
					local canSelect = false
					if l_Data_1.RaceDetails.A + l_Data_1.RaceDetails.B == 0 then
						canSelect = v10
					end
					Gear22.CanSelect = canSelect
					local Gear32 = Buttons.Gear3
					local canSelect2 = false
					if l_Data_1.RaceDetails.A + l_Data_1.RaceDetails.B == 1 then
						canSelect2 = v10
					end
					Gear32.CanSelect = canSelect2
					local Gear43 = Buttons.Gear4
					local canSelect3 = false
					if l_Data_1.RaceDetails.A + l_Data_1.RaceDetails.B >= 2 then
						canSelect3 = v10
					end
					Gear43.CanSelect = canSelect3
					if l_Data_1.RaceDetails.A + l_Data_1.RaceDetails.B >= 3 then
						Buttons.Gear2.CanSelect = true
						Buttons.Gear3.CanSelect = true
						Buttons.Gear4.CanSelect = true
						if Buttons.Gear2.GearType == "Alpha" and Buttons.Gear3.GearType == "Alpha" and Buttons.Gear4.GearType == "Omega" then
							Buttons.Gear4.CanSelect = false
						elseif Buttons.Gear2.GearType == "Omega" and Buttons.Gear3.GearType == "Omega" and Buttons.Gear4.GearType == "Alpha" then
							Buttons.Gear4.CanSelect = false
						elseif Buttons.Gear2.GearType == "Alpha" and Buttons.Gear3.GearType == "Omega" and Buttons.Gear4.GearType == "Omega" then
							Buttons.Gear4.CanSelect = false
							Buttons.Gear2.CanSelect = false
						elseif Buttons.Gear2.GearType == "Omega" and Buttons.Gear3.GearType == "Alpha" and Buttons.Gear4.GearType == "Omega" then
							Buttons.Gear4.CanSelect = false
							Buttons.Gear3.CanSelect = false
						elseif Buttons.Gear2.GearType == "Omega" and Buttons.Gear3.GearType == "Alpha" and Buttons.Gear4.GearType == "Alpha" then
							Buttons.Gear4.CanSelect = false
							Buttons.Gear2.CanSelect = false
						elseif Buttons.Gear2.GearType == "Alpha" and Buttons.Gear3.GearType == "Omega" and Buttons.Gear4.GearType == "Alpha" then
							Buttons.Gear4.CanSelect = false
							Buttons.Gear3.CanSelect = false
						end
					end
				else
					Buttons.Gear2.CanSelect = false
					Buttons.Gear3.CanSelect = false
					Buttons.Gear4.CanSelect = false
				end
				for k, v in next, Buttons, nil do
					if v.CanSelect then
						return k
					end
				end
			end
			ChooseGearV4 = function()
				local response = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TempleClock", "Check")
				if response and response.HadPoint and DetectGearUp() then
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TempleClock", "SpendPoint", DetectGearUp(), "Omega")
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TempleClock", "SpendPoint", DetectGearUp(), "Alpha")
				end
			end
			CheckMultiAccount = function()
				local t46 = {}
				for _, child in pairs(Players2:GetChildren()) do
					if table.find(getgenv().ConfigV4["Account Help"], child.Name) then
						t46[child.Name] = child.Data.Race.Value
					end
				end
				return t46
			end
			CheckMultiTeleDoor = function()
				local n28 = 0
				local children, v587 = game.Workspace.Characters:GetChildren()
				for _, v in next, children, v587 do
					local v590 = CheckMultiAccount()[v.Name]
					if v590 then
						if (v.HumanoidRootPart.Position - game:GetService("Workspace").Map["Temple of Time"][v590 .. "Corridor"].Door.Door.RightDoor.Union.Position).Magnitude < 100 then
							n28 += 1
						end
					end
				end
				if n28 >= 2 then
					return true
				end
			end
			local MobileUIController = require(game:GetService("ReplicatedStorage").Controllers.UI.MobileUIController)
			local t47 = {
				"Last Resort",
				"Agility",
				"Water Body",
				"Heavenly Blood",
				"Energy Core",
				"Heightened Senses"
			}
			DetectNameAbility = function(p108)
				local children, v594 = p108:GetChildren()
				for _, v in next, children, v594 do
					if table.find(t47, v.Name) then
						return true
					end
				end
			end
			GetOtherPlayerRaces = function(p109)
				local t48 = {}
				for _, child in pairs(Players2:GetChildren()) do
					if child.Name == p109 then
						t48[child.Name] = child.Data.Race.Value
					end
				end
				return t48
			end
			local function v601(p110)
				return "pnka" .. "/RaceTrainState_" .. p110 .. ".json"
			end
			local u602
			local n29 = 0
			WriteMyTrainState = function(p111)
				local now2 = os.clock()
				if p111 ~= u602 or now2 - n29 >= 1 then
					u602 = p111
					n29 = now2
					pcall(function()
						if not isfolder("pnka") then
							makefolder("pnka")
						end
						writefile(v601(LocalPlayer2.Name), HttpService2:JSONEncode({
							state = p111,
							t = os.time()
						}))
					end)
				end
			end
			ReadTrainState = function(p112)
				local ok, result = pcall(function()
					return HttpService2:JSONDecode(readfile(v601(p112)))
				end)
				if ok and type(result) == "table" then
					return result
				end
				return nil
			end
			CheckMainGoTrial = function()
				for _, v in ipairs(getgenv().ConfigV4["Account Up Gear"]) do
					if not game.Players:FindFirstChild(v) then
						continue
					end
					local v609 = ReadTrainState(v)
					if v609 and v609.state == "done" then
						if os.time() - (v609.t or 0) <= 15 then
							return v
						end
					end
					if not v609 and not table.find(getgenv().AccountFarmTrain, v) then
						return v
					end
				end
				return nil
			end
			CheckMultiPlayerNearDoor = function()
				local n30 = 0
				local v611 = CheckMainGoTrial()
				if v611 then
					local next_ = next
					local children, v614 = game.Workspace.Characters:GetChildren()
					for _, v in next_, children, v614 do
						if v.Name == v611 then
							local v617 = GetOtherPlayerRaces(v.Name)[v.Name]
							if v617 and DetectNameAbility(v.HumanoidRootPart) then
								if (v.HumanoidRootPart.Position - game:GetService("Workspace").Map["Temple of Time"][v617 .. "Corridor"].Door.Door.RightDoor.Union.Position).Magnitude < 100 then
									n30 += 1
								end
							end
						end
					end
				end
				if n30 >= 1 then
					return true
				end
			end
			local t49 = {}
			getfm = function()
				if game:GetService("Lighting"):GetAttribute("MoonPhase") == 5 and (math.floor(game.Lighting.ClockTime) >= 12 or math.floor(game.Lighting.ClockTime) < 5) then
					return " | Full Moon"
				end
				if game:GetService("Lighting"):GetAttribute("MoonPhase") == 4 then
					return " | Next Night"
				end
				return " | Bad Moon"
			end
			getgenv().WebhookDoneTrain = function()
				local t50 = {
					content = "",
					username = "pnka",
					embeds = { {
						title = "pnka Notification",
						description = "**Main Status**\nUsername : ||" .. tostring(LocalPlayer2.Name) .. "||",
						color = tonumber(16776960),
						footer = {
							text = "pnka"
						},
						fields = { {
							name = "**Status**",
							value = "```\nDONE TRAIN\n```",
							inline = true
						} },
						thumbnail = {
							url = "https://cdn.discordapp.com/attachments/1017024488665264218/1262729537578471504/banner_server.jpg?ex=6697a806&is=66965686&hm=e0bd7cbb8460651cc19481bf516ede631dc881b52dcebd9ab54791c37d5dc893&"
						},
						timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
					} }
				}
				if not (http_request or request) then
				end
				ExploitReq({
					Url = getgenv().ConfigV4.Webhook.url,
					Method = "POST",
					Headers = {
						["Content-Type"] = "application/json"
					},
					Body = game:GetService("HttpService"):JSONEncode(t50)
				})
			end
			getgenv().WebhookDoneTrial = function()
				local t51 = {
					content = "",
					username = "pnka",
					embeds = { {
						title = "pnka Notification",
						description = "**Main Status**\nUsername : ||" .. tostring(LocalPlayer2.Name) .. "||",
						color = tonumber(16776960),
						footer = {
							text = "pnka"
						},
						fields = { {
							name = "**Status**",
							value = "```\nDONE TRIAL\n```",
							inline = true
						} },
						thumbnail = {
							url = "https://cdn.discordapp.com/attachments/1017024488665264218/1262729537578471504/banner_server.jpg?ex=6697a806&is=66965686&hm=e0bd7cbb8460651cc19481bf516ede631dc881b52dcebd9ab54791c37d5dc893&"
						},
						timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
					} }
				}
				if not (http_request or request) then
				end
				ExploitReq({
					Url = getgenv().ConfigV4.Webhook.url,
					Method = "POST",
					Headers = {
						["Content-Type"] = "application/json"
					},
					Body = game:GetService("HttpService"):JSONEncode(t51)
				})
			end
			local function v621(p113)
				return "pnka" .. "/RaceV3Ready_" .. p113 .. ".json"
			end
			local function v622()
				local contextButton = MobileUIController:GetContextButton("BoundActionRaceAbility")
				if not contextButton then
					return false
				end
				local Cooldown
				if contextButton:FindFirstChild("HotkeyIcon") then
					Cooldown = contextButton:FindFirstChild("Cooldown")
				else
					Cooldown = contextButton:FindFirstChild("Button") and contextButton.Button:FindFirstChild("Cooldown")
				end
				if Cooldown and Cooldown:GetAttribute("Percentage") and not (Cooldown:GetAttribute("Percentage") < 0) then
					return false
				end
				return true
			end
			local function v625()
				game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
			end
			local u626
			local n31 = 0
			local function v628(p114)
				local v629 = p114 and true or false
				local now2 = os.clock()
				if v629 ~= u626 or now2 - n31 >= 1 then
					u626 = v629
					n31 = now2
					pcall(function()
						if not isfolder("pnka") then
							makefolder("pnka")
						end
						writefile(v621(LocalPlayer2.Name), HttpService2:JSONEncode({
							ready = v629,
							t = os.time()
						}))
					end)
				end
			end
			pcall(function()
				local v631 = v622()
				v628(v631)
			end)
			local function v632(p115)
				local ok, result = pcall(function()
					return HttpService2:JSONDecode(readfile(v621(p115)))
				end)
				if ok and type(result) == "table" then
					return result
				end
				return nil
			end
			local function v635()
				local t52 = {}
				local v637 = CheckMainGoTrial()
				if v637 then
					if game.Players:FindFirstChild(v637) then
						table.insert(t52, v637)
					end
				end
				local accountHelp = getgenv().ConfigV4["Account Help"] or {}
				for _, v in ipairs(accountHelp) do
					if game.Players:FindFirstChild(v) and not table.find(t52, v) then
						table.insert(t52, v)
					end
				end
				return t52
			end
			local function v641()
				local v642 = v635()
				if #v642 < 2 then
					return false
				end
				for _, v in ipairs(v642) do
					local v645 = v632(v)
					if not v645 or not v645.ready then
						return false
					end
					if os.time() - (v645.t or 0) > 6 then
						return false
					end
				end
				return true
			end
			local function v646()
				local v647 = CheckMainGoTrial()
				local v648 = v632(v647)
				if not v648 or v648.ready then
					return
				end
				return true
			end
			local function v649()
				local v650 = v632(LocalPlayer2.Name)
				if v650 then
					if v650.ready then
						return true
					end
				end
			end
			pcall(function()
				for _, v in ipairs({
					v601(LocalPlayer2.Name),
					v621(LocalPlayer2.Name)
				}) do
					if isfile(v) then
						delfile(v)
					end
				end
			end)
			local u653
			spawn(function()
				while task.wait() do
					local _, result = pcall(function()
						local v656 = CheckRace()
						if getgenv().ConfigV4["Auto Change Race"] and getgenv().ConfigV4["Auto Change Race"].Enabled then
							if not table.find(getgenv().ConfigV4["Auto Change Race"].Race, game:GetService("Players").LocalPlayer.Data.Race.Value) then
								game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
								return
							end
						end
						if v656 == " V1" then
							if game.Workspace:GetAttribute("MAP") ~= "Sea2" then
								if getgenv().SetStatus then getgenv().SetStatus("Traveling to Sea 2 (Dressrosa)") end
								game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "TravelDressrosa" }))
								return
							end
							if LocalPlayer2.Data.Beli.Value < 500000 then
								getgenv().SetStatus("Get Race V2 No Money")
								wait(5)
								return
							end
							if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
								game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "2")
							elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") ~= 1 then
								if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") ~= 2 then
									AutoQuestBarito()
								elseif (CFrame.new(-2777.6001, 72.9661407, -3571.42285).Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude < 8 then
									toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, CFrame.new(-2777.6001, 72.9661407, -3571.42285).Position, CFrame.new(-2777.6001, 72.9661407, -3571.42285))
								else
									game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Alchemist", "3")
								end
							elseif not DetectItemPlr("Flower 1") then
								getgenv().SetStatus("Get Race V2 Take Flower 1")
								toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, game:GetService("Workspace").Flower1.Position, game:GetService("Workspace").Flower1.CFrame)
							elseif not DetectItemPlr("Flower 2") then
								getgenv().SetStatus("Get Race V2 Take Flower 2")
								toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, game:GetService("Workspace").Flower2.Position, game:GetService("Workspace").Flower2.CFrame)
							elseif not DetectItemPlr("Flower 3") then
								getgenv().SetStatus("Get Race V2 Take Flower 3")
								local v657 = DetectMob("Swan Pirate")
								if v657 then
									repeat
										task.wait()
										sizepart(v657)
										BringMob(v657)
										UsedualFlock()
										ClickM1(v657)
										toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v657.HumanoidRootPart.Position, v657.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
									until not IsMobAlive(v657)
								elseif typeof("Swan Pirate") == "table" then
									if #t49 >= 11 then
										t49 = {}
										return
									end
									local v658 = DetectPartSpawnMob(DetectNameTablePart("Swan Pirate"))
									if v658 then
										table.insert(t49, DetectNameTablePart("Swan Pirate"))
										while true do
											wait()
											toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v658.Position, v658.CFrame * CFrame.new(0, 60, 0))
											if (v658.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 100 then
												break
											elseif DetectMob("Swan Pirate") then
												break
											end
										end
										wait(1)
									end
								else
									local v659 = DetectPartSpawnMob("Swan Pirate", true)
									if v659 then
										Instance.new("IntValue", v659).Name = "Ignored"
										while true do
											wait()
											toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v659.Position, v659.CFrame * CFrame.new(0, 60, 0))
											if (v659.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 100 then
												break
											elseif DetectMob("Swan Pirate") then
												break
											end
										end
										wait(1)
									else
										DeleteIgnoredMobSpawn()
									end
								end
							end
						elseif v656 == " V2" then
							if game.Workspace:GetAttribute("MAP") ~= "Sea2" then
								if getgenv().SetStatus then getgenv().SetStatus("Traveling to Sea 2 (Dressrosa)") end
								game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "TravelDressrosa" }))
								return
							end
							local response = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
							if response == 0 then
								game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
								return
							end
							if response == 2 then
								game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
								return
							end
							if response == -1 then
								getgenv().SetStatus("Get Race V3  No Money")
								wait(5)
								return
							end
							local v661 = game:GetService("Players").LocalPlayer.Data.Race.Value .. v656
							if v661 == "Human V2" then
								local Jeremy = not table.find(BlBossHuman, "Jeremy") and CheckNameBoss("Jeremy") or not table.find(BlBossHuman, "Orbitus") and CheckNameBoss("Orbitus") or not table.find(BlBossHuman, "Diamond") and CheckNameBoss("Diamond")
								if Jeremy then
									getgenv().SetStatus("Attack Boss ( Get Race V3 Human )")
									local v663 = CheckNameBoss(Jeremy.Name)
									if v663 then
										repeat
											task.wait()
											sizepart(v663)
											UsedualFlock()
											ClickM1(v663)
											toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v663.HumanoidRootPart.Position, v663.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
										until not IsMobAlive(v663)
										if not table.find(BlBossHuman, Jeremy.Name) then
											table.insert(BlBossHuman, Jeremy.Name)
										end
									end
								else
									getgenv().SetStatus("Waiting Boss ( Get Race V3 Human )")
									wait(5)
								end
							elseif v661 == "Mink V2" then
								getgenv().SetStatus(" Farm Chest ( Get Race V3 Mink )")
								AutoMinkV2()
							elseif v661 == "Cyborg V2" then
								getgenv().SetStatus("( Get Race V3 Cyborg )")
								if not CheckFruitplr() and TakeFruitInventory(true) then
									game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory(true))
								end
							elseif v661 == "Fishman V2" then
								getgenv().SetStatus("Attack Sea Beast ( Get Race V3 Fishman )")
								AutoFishV2()
							elseif v661 == "Skypiea V2" then
								getgenv().SetStatus("( Get Race V3 Sky )")
								local v664 = DetectPlayerAngel()
								if v664 then
									table.insert(t42, v664.Name)
									local now2 = tick()
									while true do
										wait()
										spawn(function()
											if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
												game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
											end
										end)
										spawn(function()
											getgenv().AimPos = CFrame.new(v664.Character.HumanoidRootPart.CFrame.p, v664.Character.HumanoidRootPart.Position + v664.Character.HumanoidRootPart.Velocity / 1.2)
											if LocalPlayer2:DistanceFromCharacter(v664.Character.HumanoidRootPart.Position) < 50 then
												LocalPlayer2.Character.HumanoidRootPart.CFrame = v664.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
											else
												toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v664.Character.HumanoidRootPart.Position, v664.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
											end
										end)
										spawn(function()
											if LocalPlayer2:DistanceFromCharacter(v664.Character.HumanoidRootPart.Position) < 50 then
												AutoAllSkill(true)
											end
										end)
										if tick() - now2 >= 70 then
											break
										elseif not v664.Character or not v664.Character.Parent or v664.Character.Humanoid.Health == 0 or CheckSafezone(v664.Character) or CheckPlayercantAttack(v664.Character) then
											break
										end
									end
								else
									HopServer()
									wait(5)
								end
							elseif v661 == "Ghoul V2" then
								getgenv().SetStatus("( Get Race V3 Ghoul )")
								local v666 = DetectPlayerGhoul()
								if v666 then
									table.insert(t43, v666.Name)
									local now2 = tick()
									while true do
										wait()
										spawn(function()
											if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
												game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
											end
										end)
										spawn(function()
											getgenv().AimPos = CFrame.new(v666.Character.HumanoidRootPart.CFrame.p, v666.Character.HumanoidRootPart.Position + v666.Character.HumanoidRootPart.Velocity / 1.2)
											if LocalPlayer2:DistanceFromCharacter(v666.Character.HumanoidRootPart.Position) < 50 then
												LocalPlayer2.Character.HumanoidRootPart.CFrame = v666.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
											else
												toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v666.Character.HumanoidRootPart.Position, v666.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
											end
										end)
										spawn(function()
											if LocalPlayer2:DistanceFromCharacter(v666.Character.HumanoidRootPart.Position) < 50 then
												AutoAllSkill(true)
											end
										end)
										if tick() - now2 >= 70 then
											break
										elseif not v666.Character or not v666.Character.Parent or v666.Character.Humanoid.Health == 0 or CheckSafezone(v666.Character) or CheckPlayercantAttack(v666.Character) then
											break
										end
									end
								else
									HopServer()
									wait(5)
								end
							end
						else
							if game.Workspace:GetAttribute("MAP") ~= "Sea3" then
								if getgenv().SetStatus then getgenv().SetStatus("Traveling to Sea 3 (Zou)") end
								game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
								return
							end
							if CheckGoTrain() and table.find(getgenv().ConfigV4["Account Up Gear"], LocalPlayer2.Name) then
								WriteMyTrainState("farming")
								if getgenv().ConfigV4["Method Kick"]["End Moon"] then
									if getfm() == " | Full Moon" then
										getgenv().AutoKick = true
									elseif getgenv().AutoKick then
										game.Players.LocalPlayer:Kick("Auto Kick Reset Server")
									end
								end
								if not u653 then
									u653 = CountFarmTrain() + 1
									task.wait(0.01)
								end
								getgenv().SendMessageAgain1 = true
								if getgenv().SendMessageAgain then
									getgenv().SendMessageActiveRace("FarmTrain")
									getgenv().SendMessageAgain = false
								end
								local v668 = CheckAcientOneStatus()
								if string.find(v668, "Can Buy Gear") then
									getgenv().WEbhookTrain = true
									local v669 = tonumber(v668:match("%d+"))
									local v670 = t44[1]
									getgenv().SetStatus("Farming Fragment [ Fragment " .. game.Players.LocalPlayer.Data.Fragments.Value .. " / " .. tostring(v669) .. " ] ( Get Race V4 )")
									if game.Players.LocalPlayer.Data.Fragments.Value < v669 then
										local v671 = DetectMob(v670)
										if v671 then
											repeat
												task.wait()
												sizepart(v671)
												BringMob(v671)
												UsedualFlock()
												ClickM1(v671)
												toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v671.HumanoidRootPart.Position, v671.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
											until not IsMobAlive(v671)
										else
											local v672 = v670
											if typeof(v672) == "table" then
												if #v672 <= #t49 then
													t49 = {}
													return
												end
												local v673 = DetectPartSpawnMob(DetectNameTablePart(v672))
												if v673 then
													table.insert(t49, DetectNameTablePart(v672))
													while true do
														wait()
														toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v673.Position, v673.CFrame * CFrame.new(0, 60, 0))
														if (v673.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 100 then
															break
														elseif DetectMob(v672) then
															break
														end
													end
													wait(1)
												end
											else
												local v674 = DetectPartSpawnMob(v672, true)
												if v674 then
													Instance.new("IntValue", v674).Name = "Ignored"
													while true do
														wait()
														toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v674.Position, v674.CFrame * CFrame.new(0, 60, 0))
														if (v674.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 100 then
															break
														elseif DetectMob(v672) then
															break
														end
													end
													wait(1)
												else
													DeleteIgnoredMobSpawn()
												end
											end
										end
										return
									end
								end
								getgenv().SetStatus("Training Race ( Get Race V4 )")
								local v675 = t44[u653]
								local v676 = DetectMob(v675)
								if v676 then
									while true do
										task.wait()
										sizepart(v676)
										BringMob(v676)
										UsedualFlock()
										ClickM1(v676)
										toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v676.HumanoidRootPart.Position, v676.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
										if not IsMobAlive(v676) then
											break
										elseif not CheckGoTrain() then
											break
										end
									end
								else
									local v677 = v675
									if typeof(v677) == "table" then
										if #v677 <= #t49 then
											t49 = {}
											return
										end
										local v678 = DetectPartSpawnMob(DetectNameTablePart(v677))
										if v678 then
											table.insert(t49, DetectNameTablePart(v677))
											while true do
												wait()
												toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v678.Position, v678.CFrame * CFrame.new(0, 60, 0))
												if (v678.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 100 then
													break
												elseif DetectMob(v677) or not CheckGoTrain() then
													break
												end
											end
											wait(1)
										end
									else
										local v679 = DetectPartSpawnMob(v677, true)
										if v679 then
											Instance.new("IntValue", v679).Name = "Ignored"
											while true do
												wait()
												toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v679.Position, v679.CFrame * CFrame.new(0, 60, 0))
												if (v679.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 100 then
													break
												elseif DetectMob(v677) or not CheckGoTrain() then
													break
												end
											end
											wait(1)
										else
											DeleteIgnoredMobSpawn()
										end
									end
								end
							else
								if getgenv().ConfigV4["Method Kick"]["End Moon"] then
									if getfm() == " | Full Moon" then
										getgenv().AutoKick = true
									elseif getgenv().AutoKick then
										game.Players.LocalPlayer:Kick("Auto Kick Reset Server")
									end
								end
								if getgenv().WEbhookTrain then
									if getgenv().ConfigV4.Webhook and getgenv().ConfigV4.Webhook["Done Train"] then
										getgenv().WebhookDoneTrain()
									end
									getgenv().WEbhookTrain = false
								end
								if table.find(getgenv().ConfigV4["Account Up Gear"], LocalPlayer2.Name) then
									WriteMyTrainState("done")
									getgenv().SendMessageAgain = true
									if getgenv().SendMessageAgain1 then
										getgenv().SendMessageActiveRace("DoneFarmTrain")
										getgenv().SendMessageAgain1 = false
									end
									if CheckMainGoTrial() ~= LocalPlayer2.Name then
										getgenv().SetStatus("Waiting " .. CheckMainGoTrial() .. " Go Trial ( Get Race V4 )")
										toTarget(game.Players.LocalPlayer.Character.HumanoidRootPart.Position, CFrame.new(-12463.8740234375, 374.91445922851562, -7523.77392578125).Position, CFrame.new(-12463.8740234375, 374.91445922851562, -7523.77392578125))
										return
									end
								end
								if not workspace.Map:FindFirstChild("Temple of Time") and not VerifyNearbyTrial() then
									if getgenv().SetStatus then getgenv().SetStatus("Going to Temple of Time ( Get Race V4 )") end
									toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, Vector3.new(28282.5703125, 14896.8505859375, 105.10427093505859), CFrame.new(28282.5703125, 14896.8505859375, 105.10427093505859))
									return
								end
								local ok = not workspace.Map:FindFirstChild("Temple of Time")
								if not ok then
									ok = not workspace.Map["Temple of Time"].FFABorder:FindFirstChild("Forcefield") or workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency ~= 1
								end
								local Union, v682, v683, Value, v685, game_, DistanceFromCharacter, Locations, TrialOfWater, v690, HumanoidRootPart, DistanceFromCharacter2, FinishPart, v694, game_2, game_3
								if ok then
									if VerifyNearbyTrial() then
										local game_4 = game
										if game_4:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
											if VerifyNearbyTrial() and not getgenv().VerifyTrial then
												getgenv().VerifyTrial = true
											end
											while true do
												wait()
												if VerifyNearbyTrial() then
													break
												else
													local game_5 = game
													if not game_5:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
														break
													end
												end
											end
											Value = game.Players.LocalPlayer.Data.Race.Value
											if Value == "Human" then
												getgenv().SetStatus("Auto Trial Human ( Get Race V4 )")
												while true do
													task.wait()
													v694 = TrialHuman()
													if v694 then
														while true do
															task.wait()
															sizepart(v694)
															toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v694.HumanoidRootPart.Position, v694.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
															ClickM1(v694)
															UsedualFlock()
															if not IsMobAlive(v694) then
																break
															end
															game_2 = game
															if game_2:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
																game_3 = game
																if not ((game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game_3:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude > 1000) then
																	continue
																end
															end
															break
														end
													end
													local game_5 = game
													if game_5:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
														local game_6 = game
														if not ((game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game_6:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude > 1000) then
															continue
														end
													end
													break
												end
											elseif Value == "Skypiea" then
												getgenv().SetStatus("Auto Trial Sky ( Get Race V4 )")
												while true do
													task.wait()
													local game_5 = game
													if game_5:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"] then
														local game_6 = game
														if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game_6:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"].CFrame.Position).Magnitude <= 1000 then
															FinishPart = game:GetService("Workspace").Map.SkyTrial.Model.FinishPart
															toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, FinishPart.Position, FinishPart.CFrame)
															task.wait(3)
														end
													end
													local game_6 = game
													if game_6:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
														local Map = workspace.Map
														if not Map:FindFirstChild("Temple of Time") or workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency ~= 0 then
															local game_7 = game
															if not (LocalPlayer2:DistanceFromCharacter(game_7:GetService("Workspace").Map.SkyTrial.Model.FinishPart.Position) > 1000) then
																continue
															end
														end
													end
													break
												end
											elseif Value == "Fishman" then
												getgenv().SetStatus("Auto Trial Fishman ( Get Race V4 )")
												TrialOfWater = nil
												local Locations2 = game:GetService("Workspace")._WorldOrigin.Locations
												if Locations2:FindFirstChild("Trial of Water") then
													TrialOfWater = game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water")
												end
												if TrialOfWater and (TrialOfWater.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude < 1500 then
													v690 = GetSeaBeastTrial()
													while true do
														task.wait()
														if v690 then
															HumanoidRootPart = v690:FindFirstChild("HumanoidRootPart")
															getgenv().AimPos = CFrame.new(HumanoidRootPart.Position.X, 40, HumanoidRootPart.Position.Z)
															TeleportSeabeast2(v690)
															if LocalPlayer2:DistanceFromCharacter(HumanoidRootPart.Position) < 400 then
																AutoAllSkill()
															end
														end
														if v690 and v690.Parent and v690.Health.Value ~= 0 then
															local game_5 = game
															if game_5:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
																local Map = workspace.Map
																if not Map:FindFirstChild("Temple of Time") or workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency ~= 0 then
																	DistanceFromCharacter2 = LocalPlayer2.DistanceFromCharacter
																	local Locations3 = game:GetService("Workspace")._WorldOrigin.Locations
																	if not (DistanceFromCharacter2(LocalPlayer2, Locations3:FindFirstChild("Trial of Water").Position) > 1000) then
																		continue
																	end
																end
															end
														end
														break
													end
												end
											elseif Value == "Mink" then
												local DistanceFromCharacter3 = LocalPlayer2.DistanceFromCharacter
												local Locations2 = game:GetService("Workspace")._WorldOrigin.Locations
												if DistanceFromCharacter3(LocalPlayer2, Locations2:FindFirstChild("Trial of Speed").Position) < 1000 then
													getgenv().SetStatus("Auto Trial Mink ( Get Race V4 )")
													while true do
														task.wait()
														local game_5 = game
														if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game_5:GetService("Workspace")._WorldOrigin.Locations["Trial of Speed"].Position).Magnitude <= 1000 then
															toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, game:GetService("Workspace").StartPoint.Position, game:GetService("Workspace").StartPoint.CFrame * CFrame.new(0, 2, 0))
														end
														local game_6 = game
														if game_6:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
															local DistanceFromCharacter4 = LocalPlayer2.DistanceFromCharacter
															local Locations3 = game:GetService("Workspace")._WorldOrigin.Locations
															if not (DistanceFromCharacter4(LocalPlayer2, Locations3:FindFirstChild("Trial of Speed").Position) > 1000) then
																continue
															end
														end
														break
													end
												end
											elseif Value == "Ghoul" then
												local DistanceFromCharacter3 = LocalPlayer2.DistanceFromCharacter
												local Locations2 = game:GetService("Workspace")._WorldOrigin.Locations
												if DistanceFromCharacter3(LocalPlayer2, Locations2:FindFirstChild("Trial of Carnage").Position) < 1000 then
													getgenv().SetStatus("Auto Trial Ghoul ( Get Race V4 )")
													while true do
														task.wait()
														v685 = v547()
														if v685 then
															while true do
																task.wait()
																sizepart(v685)
																toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v685.HumanoidRootPart.Position, v685.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
																ClickM1(v685)
																UsedualFlock()
																if not IsMobAlive(v685) then
																	break
																end
																game_ = game
																if game_:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
																	DistanceFromCharacter = LocalPlayer2.DistanceFromCharacter
																	Locations = game:GetService("Workspace")._WorldOrigin.Locations
																	if not (DistanceFromCharacter(LocalPlayer2, Locations:FindFirstChild("Trial of Carnage").Position) > 1000) then
																		continue
																	end
																end
																break
															end
														end
														local game_5 = game
														if game_5:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
															local DistanceFromCharacter4 = LocalPlayer2.DistanceFromCharacter
															local Locations3 = game:GetService("Workspace")._WorldOrigin.Locations
															if not (DistanceFromCharacter4(LocalPlayer2, Locations3:FindFirstChild("Trial of Carnage").Position) > 1000) then
																continue
															end
														end
														break
													end
												end
											elseif Value == "Cyborg" then
												getgenv().SetStatus("Auto Trial Cyborg ( Get Race V4 )")
												local game_5
												repeat
													task.wait()
													toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, Vector3.new(28282.5703125, 14896.8505859375, 105.10427093505859), CFrame.new(28282.5703125, 14896.8505859375, 105.10427093505859))
													game_5 = game
												until not game_5:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
											end
										else
											Union = game:GetService("Workspace").Map["Temple of Time"][game.Players.LocalPlayer.Data.Race.Value .. "Corridor"].Door.Door.RightDoor.Union
											if not (LocalPlayer2:DistanceFromCharacter(Union.Position) > 8) then
												if getfm() == " | Full Moon" then
													v682 = v622()
													v628(v682)
													v683 = CheckMainGoTrial()
													if v682 and v641() and LocalPlayer2.Name == v683 then
														getgenv().SetStatus("Go Trial ( Get Race V4 )")
														v625()
														v628(false)
														getgenv().TurnonRacev3 = false
													elseif LocalPlayer2.Name ~= v683 and v646() and v649() then
														getgenv().SetStatus("Go Trial ( Get Race V4 )")
														v625()
														v628(false)
													else
														getgenv().SetStatus("Waiting All Acc Ready Race ( Get Race V4 )")
													end
												else
													v628(false)
													getgenv().SetStatus("Waiting Full Moon ( Get Race V4 )")
												end
												return
											end
											getgenv().SetStatus("Go Door Trial ( Get Race V4 )")
											v628(false)
											toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, Union.Position, Union.CFrame)
										end
									else
										if getgenv().VerifyTrial then
											if getgenv().ConfigV4.Webhook and getgenv().ConfigV4.Webhook["Done Trial"] then
												getgenv().WebhookDoneTrial()
											end
											getgenv().VerifyTrial = false
										end
										if workspace.Map:FindFirstChild("Temple of Time") and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency ~= 1 and not table.find(getgenv().ConfigV4["Account Up Gear"], LocalPlayer2.Name) then
											LocalPlayer2.Character.Humanoid.Health = 0
										end
									end
								elseif game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
									if VerifyNearbyTrial() and not getgenv().VerifyTrial then
										getgenv().VerifyTrial = true
									end
									while true do
										wait()
										if VerifyNearbyTrial() then
											break
										else
											if not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
												break
											end
										end
									end
									Value = game.Players.LocalPlayer.Data.Race.Value
									if Value == "Human" then
										getgenv().SetStatus("Auto Trial Human ( Get Race V4 )")
										while true do
											task.wait()
											v694 = TrialHuman()
											if v694 then
												while true do
													task.wait()
													sizepart(v694)
													toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v694.HumanoidRootPart.Position, v694.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
													ClickM1(v694)
													UsedualFlock()
													if not IsMobAlive(v694) then
														break
													end
													game_2 = game
													if game_2:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
														game_3 = game
														if not ((game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game_3:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude > 1000) then
															continue
														end
													end
													break
												end
											end
											if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
												if not ((game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude > 1000) then
													continue
												end
											end
											break
										end
									elseif Value == "Skypiea" then
										getgenv().SetStatus("Auto Trial Sky ( Get Race V4 )")
										while true do
											task.wait()
											if game:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"] then
												if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"].CFrame.Position).Magnitude <= 1000 then
													FinishPart = game:GetService("Workspace").Map.SkyTrial.Model.FinishPart
													toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, FinishPart.Position, FinishPart.CFrame)
													task.wait(3)
												end
											end
											if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
												if not workspace.Map:FindFirstChild("Temple of Time") or workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency ~= 0 then
													if not (LocalPlayer2:DistanceFromCharacter(game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.Position) > 1000) then
														continue
													end
												end
											end
											break
										end
									elseif Value == "Fishman" then
										getgenv().SetStatus("Auto Trial Fishman ( Get Race V4 )")
										TrialOfWater = nil
										if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") then
											TrialOfWater = game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water")
										end
										if TrialOfWater and (TrialOfWater.Position - LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude < 1500 then
											v690 = GetSeaBeastTrial()
											while true do
												task.wait()
												if v690 then
													HumanoidRootPart = v690:FindFirstChild("HumanoidRootPart")
													getgenv().AimPos = CFrame.new(HumanoidRootPart.Position.X, 40, HumanoidRootPart.Position.Z)
													TeleportSeabeast2(v690)
													if LocalPlayer2:DistanceFromCharacter(HumanoidRootPart.Position) < 400 then
														AutoAllSkill()
													end
												end
												if v690 and v690.Parent and v690.Health.Value ~= 0 then
													if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
														if not workspace.Map:FindFirstChild("Temple of Time") or workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency ~= 0 then
															DistanceFromCharacter2 = LocalPlayer2.DistanceFromCharacter
															if not (DistanceFromCharacter2(LocalPlayer2, game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water").Position) > 1000) then
																continue
															end
														end
													end
												end
												break
											end
										end
									elseif Value ~= "Mink" then
										if Value == "Ghoul" then
											if LocalPlayer2:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage").Position) < 1000 then
												getgenv().SetStatus("Auto Trial Ghoul ( Get Race V4 )")
												while true do
													task.wait()
													v685 = v547()
													if v685 then
														while true do
															task.wait()
															sizepart(v685)
															toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v685.HumanoidRootPart.Position, v685.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
															ClickM1(v685)
															UsedualFlock()
															if not IsMobAlive(v685) then
																break
															end
															game_ = game
															if game_:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
																DistanceFromCharacter = LocalPlayer2.DistanceFromCharacter
																Locations = game:GetService("Workspace")._WorldOrigin.Locations
																if not (DistanceFromCharacter(LocalPlayer2, Locations:FindFirstChild("Trial of Carnage").Position) > 1000) then
																	continue
																end
															end
															break
														end
													end
													if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
														if not (LocalPlayer2:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage").Position) > 1000) then
															continue
														end
													end
													break
												end
											end
										elseif Value == "Cyborg" then
											getgenv().SetStatus("Auto Trial Cyborg ( Get Race V4 )")
											repeat
												task.wait()
												toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, Vector3.new(28282.5703125, 14896.8505859375, 105.10427093505859), CFrame.new(28282.5703125, 14896.8505859375, 105.10427093505859))
											until not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
										end
									elseif LocalPlayer2:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Speed").Position) < 1000 then
										getgenv().SetStatus("Auto Trial Mink ( Get Race V4 )")
										while true do
											task.wait()
											if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Speed"].Position).Magnitude <= 1000 then
												toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, game:GetService("Workspace").StartPoint.Position, game:GetService("Workspace").StartPoint.CFrame * CFrame.new(0, 2, 0))
											end
											if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
												if not (LocalPlayer2:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Speed").Position) > 1000) then
													continue
												end
											end
											break
										end
									end
								else
									Union = game:GetService("Workspace").Map["Temple of Time"][game.Players.LocalPlayer.Data.Race.Value .. "Corridor"].Door.Door.RightDoor.Union
									if not (LocalPlayer2:DistanceFromCharacter(Union.Position) > 8) then
										if getfm() == " | Full Moon" then
											v682 = v622()
											v628(v682)
											v683 = CheckMainGoTrial()
											if v682 and v641() and LocalPlayer2.Name == v683 then
												getgenv().SetStatus("Go Trial ( Get Race V4 )")
												v625()
												v628(false)
												getgenv().TurnonRacev3 = false
											elseif LocalPlayer2.Name ~= v683 and v646() and v649() then
												getgenv().SetStatus("Go Trial ( Get Race V4 )")
												v625()
												v628(false)
											else
												getgenv().SetStatus("Waiting All Acc Ready Race ( Get Race V4 )")
											end
										else
											v628(false)
											getgenv().SetStatus("Waiting Full Moon ( Get Race V4 )")
										end
										return
									end
									getgenv().SetStatus("Go Door Trial ( Get Race V4 )")
									v628(false)
									toTarget(LocalPlayer2.Character.HumanoidRootPart.Position, Union.Position, Union.CFrame)
								end
							end
						end
					end)
					if result then
						print(result)
					end
				end
			end)
		end
		require(game:GetService("ReplicatedStorage").FruitInfo)
		StoreFruit = function(p116)
			for _, child in pairs(p116:GetChildren()) do
				if string.find(child.Name, "Fruit") then
					if not child:FindFirstChild("Ignored") then
						local v724 = string.gsub(child.Name, " Fruit", "")
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StoreFruit", string.gsub(child.Name, " Fruit", "-" .. v724), p116:FindFirstChild(child.Name))
						Instance.new("IntValue", child).Name = "Ignored"
						wait(2)
					end
				end
			end
		end
		FFCMatch = function(p117, p118)
			for _, child in pairs(p117:GetChildren()) do
				if string.match(child.Name, p118) then
					return child
				end
			end
			return nil
		end
		spawn(function()
			while task.wait() do
				pcall(function()
					if not FFCMatch(LocalPlayer2.Character, "_BusoLayer1") then
						if not LocalPlayer2.Character:FindFirstChild("HasBuso") then
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
							task.wait(2)
						end
					end
					ChooseGearV4()
					BuyGearV4()
					StoreFruit(LocalPlayer2.Backpack)
					StoreFruit(LocalPlayer2.Character)
					if LocalPlayer2.Character:FindFirstChild("RaceEnergy") and LocalPlayer2.Character.RaceEnergy.Value >= 1 then
						if LocalPlayer2.Character:FindFirstChild("RaceTransformed") and not LocalPlayer2.Character.RaceTransformed.Value then
							LocalPlayer2.Backpack.Awakening.RemoteFunction:InvokeServer(unpack({ true }))
						end
					end
					if not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("SpinnerWindow") then
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Cousin", "Buy")
					elseif not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("SpinnerWindow").Enabled then
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Cousin", "Buy")
						return
					elseif game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("SpinnerWindow").Enabled then
						if game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("SpinnerWindow").CloseButton.Visible then
							Spinner:Close()
						end
					end
				end)
			end
		end)
		spawn(function()
			wait(5)
			if not getgenv().SetSimulationRadiusRun then
				getgenv().SetSimulationRadiusRun = true
				game:GetService("RunService").Stepped:connect(function()
					sethiddenproperty(LocalPlayer2, "SimulationRadius", math.huge)
				end)
			end
		end)
		spawn(function()
			local function v727()
				local s7 = ""
				for i = 1, 5 do
					s7 ..= string.sub(tostring({}), 18, math.random(-5, -2))
				end
				return s7
			end
		game:GetService("RunService")
		local LocalPlayer3 = Players2.LocalPlayer
		local LocalPlayer3 = Players2.LocalPlayer
		getgenv().SetStatus = getgenv().SetStatus or function() end
		local Luna = loadstring(game:HttpGet("https://raw.githubusercontent.com/Nebula-Softworks/Luna-Interface-Suite/refs/heads/master/source.lua", true))()
		local Window = Luna:CreateWindow({
			Name = "KAITUN V4",
			Subtitle = "by pnka x .ltz_5",
			LogoID = "6031097225",
			LoadingEnabled = false,
			ConfigSettings = { ConfigFolder = "pnka" },
			KeySystem = false
		})
		local Home = Window:CreateTab({
			Name = "Home",
			Icon = "home",
			ImageSource = "Material",
			ShowTitle = false
		})

		Home:CreateSection("Information")
		local statusLabel = Home:CreateLabel({ Text = "Status: Idle", Style = 2 })
		local leverLabel = Home:CreateLabel({ Text = "Pull Lever: 🔴", Style = 1 })
		task.spawn(function()
			local lastPulled = false
			while true do
				local ok, result = pcall(function()
					return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CheckTempleDoor")
				end)
				if ok then
					local pulled = result and true or false
					if pulled ~= lastPulled then
						lastPulled = pulled
						leverLabel:Set("Pull Lever: " .. (pulled and "🟢" or "🔴"))
					end
				end
				task.wait(3)
			end
		end)
		local tierLabel = Home:CreateLabel({ Text = "Tiers - V4: N/A", Style = 1 })
		local raceLabel = Home:CreateLabel({ Text = "Race: N/A", Style = 1 })
		getgenv().SetStatus = function(text)
			statusLabel:Set("Status: " .. tostring(text))
		end
		task.spawn(function()
			local lastTier, lastRace
			while task.wait(0.3) do
				local tier, race = "N/A", "N/A"
				pcall(function()
					local Data = LocalPlayer3:FindFirstChild("Data") or LocalPlayer3:WaitForChild("Data", 1)
					if Data then
						for _, descendant in pairs(Data:GetDescendants()) do
							if descendant.Name:lower() == "race" and descendant:IsA("StringValue") then
								race = descendant.Value
							elseif descendant.Name == "C" and descendant:IsA("ValueBase") then
								tier = tostring(descendant.Value)
							end
						end
					end
				end)
				if race ~= lastRace then
					lastRace = race
					raceLabel:Set("Race: " .. race)
				end
				if tier ~= lastTier then
					lastTier = tier
					tierLabel:Set("Tiers - V4: " .. tier)
				end
			end
		end)

		Home:CreateSection("Server")
		local jobId = ""
		Home:CreateInput({
			Name = "Job ID",
			Description = "It will automatically join the server if already in the same one.",
			PlaceholderText = "Enter Job ID here...",
			CurrentValue = "",
			Numeric = false,
			Enter = false,
			Callback = function(text)
				jobId = text
			end
		}, "JobIdInput")
		Home:CreateButton({
			Name = "Join Job",
			Callback = function()
				if jobId == "" then
					getgenv().SetStatus("Please enter Job ID first!")
					return
				end
				local joiningJobID = jobId
				pcall(function()
					getgenv().SendMessageActiveRace("JoinJobID " .. joiningJobID)
				end)
				getgenv().SetStatus("Joining JobID: " .. joiningJobID)
				pcall(function()
					game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", joiningJobID)
				end)
			end
		})
		getgenv().AutoJoinEnabled = getgenv().ConfigV4 and getgenv().ConfigV4["Auto Join"] or false
		Home:CreateToggle({
			Name = "Auto Join",
			CurrentValue = getgenv().AutoJoinEnabled,
			Callback = function(value)
				getgenv().AutoJoinEnabled = value
				if not getgenv().ConfigV4 then
					getgenv().ConfigV4 = {}
				end
				getgenv().ConfigV4["Auto Join JobId"] = value
			end
		}, "AutoJoin")
		Home:CreateButton({
			Name = "Hop Less",
			Callback = function()
				getgenv().SetStatus("Hopping to less server...")
				pcall(function()
					require(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>pnka : Hop Server<Color=/>"):Display()
					local t55 = {}
					local s9 = ""
					local hour = os.date("!*t").hour
					if not pcall(function()
						t55 = game:GetService("HttpService"):JSONDecode(readfile("pnka/NotSameServers.json"))
					end) then
						table.insert(t55, hour)
						writefile("pnka/NotSameServers.json", game:GetService("HttpService"):JSONEncode(t55))
					end
					HopServerLess = function()
						local data
						if s9 == "" then
							data = game.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
						else
							data = game.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. s9))
						end
						if data.nextPageCursor and data.nextPageCursor ~= "null" and data.nextPageCursor ~= nil then
							s9 = data.nextPageCursor
						end
						local n34 = 0
						for _, v in pairs(data.data) do
							local v797 = true
							local v798 = tostring(v.id)
							local v799 = tonumber(v.maxPlayers)
							if tonumber(v.playing) < v799 and tonumber(v.playing) <= 3 then
								for _, v2 in pairs(t55) do
									if n34 == 0 then
										if tonumber(hour) ~= tonumber(v2) then
											pcall(function()
												delfile("pnka/NotSameServers.json")
												t55 = {}
												table.insert(t55, hour)
											end)
										end
									elseif v798 == tostring(v2) then
										v797 = false
									end
									n34 += 1
								end
								if v797 == true then
									table.insert(t55, v798)
									wait()
									pcall(function()
										writefile("pnka/NotSameServers.json", game:GetService("HttpService"):JSONEncode(t55))
										wait()
										game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", v798)
										getgenv().limit_type("clearAll")
									end)
									wait(4)
								end
							end
						end
					end
					while wait() do
						HopServerLess()
					end
				end)
			end
		})
		Home:CreateButton({
			Name = "Copy JobID",
			Callback = function()
				setclipboard(tostring(game.JobId))
			end
		})
		if not (bit32 or bit) then
			local t54 = {
				bxor = function(p129, p130)
					local n32 = 0
					local n33 = 1
					while p129 > 0 or p130 > 0 do
						local v778 = p129 % 2
						local v779 = p130 % 2
						if v778 ~= v779 then
							n32 += n33
						end
						p129 = (p129 - v778) / 2
						p130 = (p130 - v779) / 2
						n33 *= 2
					end
					return n32
				end
			}
		end
		local QUALITY_MAX = 21
		local function getQualityLevel()
			local n = getgenv().Settings and tonumber(getgenv().Settings["Quality Level"])
			if not n or n < 1 or n > QUALITY_MAX then n = 1 end
			return math.floor(n)
		end
		local function applyQuality()
			local enumName = "Level" .. string.format("%02d", getQualityLevel())
			pcall(function()
				settings().Rendering.QualityLevel = Enum.QualityLevel[enumName]
			end)
		end
		local function spreadEach(list, fn)
			local start = os.clock()
			for i = 1, #list do
				pcall(fn, list[i])
				if os.clock() - start > 0.008 then
					task.wait()
					start = os.clock()
				end
			end
		end
		local function applyFpsBoost()
			if getgenv().FpsBoostRan then return end
			getgenv().FpsBoostRan = true
			applyQuality()
			local Terrain = workspace.Terrain
			Terrain.WaterWaveSize = 0
			Terrain.WaterWaveSpeed = 0
			Terrain.WaterReflectance = 0
			Terrain.WaterTransparency = 0
			Lighting.GlobalShadows = false
			Lighting.FogEnd = 9000000000
			Lighting.Brightness = 0
			spreadEach(workspace:GetDescendants(), function(obj)
				if obj:IsA("BasePart") then
					obj.Material = Enum.Material.Plastic
					obj.Reflectance = 0
					if obj:IsA("MeshPart") then
						obj.TextureID = "rbxassetid://10385902758728956"
					end
				elseif obj:IsA("Decal") or obj:IsA("Texture") then
					obj.Transparency = 1
				elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
					if not (obj.Parent and obj.Parent.Name == "RelicFire") then
						obj.Lifetime = NumberRange.new(0)
					end
				elseif obj:IsA("Explosion") then
					obj.BlastPressure = 1
					obj.BlastRadius = 1
				elseif obj:IsA("Fire") or obj:IsA("SpotLight") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
					obj.Enabled = false
				end
			end)
			for _, effect in ipairs(Lighting:GetChildren()) do
				if effect:IsA("BlurEffect") or effect:IsA("SunRaysEffect")
					or effect:IsA("ColorCorrectionEffect") or effect:IsA("BloomEffect")
					or effect:IsA("DepthOfFieldEffect") then
					effect.Enabled = false
				end
			end
			local mapFolder = workspace:FindFirstChild("Map")
			local unloaded = game:GetService("ReplicatedStorage"):FindFirstChild("Unloaded")
			local lastYield = os.clock()
			local function maybeYield()
				if os.clock() - lastYield > 0.008 then
					task.wait()
					lastYield = os.clock()
				end
			end
			for _, folder in ipairs({mapFolder, unloaded}) do
				if folder then
					for _, obj in ipairs(folder:GetDescendants()) do
						if obj:IsA("BasePart") then
							obj.Material = Enum.Material.SmoothPlastic
							maybeYield()
						elseif obj:IsA("Texture") and not obj:GetAttribute("Offset") then
							obj:Destroy()
						end
					end
				end
			end
			local player = game.Players.LocalPlayer
			local optimizer = player:FindFirstChild("PlayerScripts") and player.PlayerScripts:FindFirstChild("OptimizerClientActor")
			if optimizer then
				pcall(function() optimizer:SendMessage("Optimize", true) end)
			end
			_G.Ignore        = _G.Ignore or {}
			_G.ConsoleLogs   = _G.ConsoleLogs or false
			_G.Settings = _G.Settings or {
			    Players = {
			        IgnoreMe     = false,
			        IgnoreOthers = true,
			        IgnoreTools  = true,
			    },
			    Meshes = {
			        NoMesh    = false,
			        NoTexture = true,
			        Destroy   = false,
			    },
			    Images = {
			        Invisible = true,
			        Destroy   = false,
			    },
			    Explosions = {
			        Smaller   = true,
			        Invisible = false,
			        Destroy   = false,
			    },
			    Particles = {
			        Invisible = true,
			        Destroy   = true,
			    },
			    TextLabels = {
			        LowerQuality = false,
			        Invisible    = false,
			        Destroy      = false,
			    },
			    MeshParts = {
			        LowerQuality = true,
			        Invisible    = false,
			        NoTexture    = true,
			        NoMesh       = false,
			        Destroy      = false,
			    },
			    Other = {
			        FPSCap              = true,
			        NoCameraEffects     = true,
			        NoCameraShake       = true,
			        NoClothes           = true,
			        LowWaterGraphics    = true,
			        NoShadows           = true,
			        LowRendering        = true,
			        LowQualityParts     = true,
			        LowQualityModels    = true,
			        ResetMaterials      = true,
			        LowQualityMeshParts = true,
			        ClearNilInstances   = false,
			        NoVFX               = true,
			        NoLoopSounds        = true,
			    },
			}
			local Players           = game:GetService("Players")
			local Lighting          = game:GetService("Lighting")
			local MaterialService   = game:GetService("MaterialService")
			local RunService        = game:GetService("RunService")
			local LocalPlayer    = Players.LocalPlayer
			local PARTICLE_TYPES = { "ParticleEmitter", "Trail", "Smoke", "Fire", "Sparkles" }
			local VFX_DESTROY    = {
			    "Beam", "SelectionBox", "SelectionSphere", "Highlight",
			    "BillboardGui", "SurfaceGui",
			}
			local VFX_DISABLE    = {
			    "ParticleEmitter", "Trail", "Smoke", "Fire", "Sparkles",
			    "PointLight", "SpotLight", "SurfaceLight",
			    "BlurEffect", "ColorCorrectionEffect", "SunRaysEffect",
			    "BloomEffect", "DepthOfFieldEffect",
			}
			local SOUND_EFFECTS  = {
			    "ReverbSoundEffect", "DistortionSoundEffect", "EchoSoundEffect",
			    "EqualizerSoundEffect", "FlangeSoundEffect", "PitchShiftSoundEffect",
			    "TremoloSoundEffect", "ChorusSoundEffect", "CompressorSoundEffect",
			}
			local function isIgnored(inst)
			    if table.find(_G.Ignore, inst) then return true end
			    for _, ignored in ipairs(_G.Ignore) do
			        if inst:IsDescendantOf(ignored) then return true end
			    end
			    return false
			end
			local function shouldProcess(inst)
			    if inst:IsDescendantOf(Players) then return false end
			    if isIgnored(inst) then return false end
			    if _G.Settings.Players.IgnoreOthers then
			        for _, player in ipairs(Players:GetPlayers()) do
			            if player ~= LocalPlayer and player.Character and inst:IsDescendantOf(player.Character) then
			                return false
			            end
			        end
			    end
			    if _G.Settings.Players.IgnoreTools and (inst:IsA("BackpackItem") or inst:FindFirstAncestorWhichIsA("BackpackItem")) then
			        return false
			    end
			    return true
			end
			local function handleSound(inst)
			    if not inst:IsA("Sound") then return end
			    if not _G.Settings.Other.NoLoopSounds then return end
			    pcall(function()
			        if inst.Looped then
			            inst.Looped  = false
			            inst.Playing = false
			            inst:Stop()
			        end
			        for _, fx in ipairs(inst:GetChildren()) do
			            if table.find(SOUND_EFFECTS, fx.ClassName) then
			                fx:Destroy()
			            end
			        end
			    end)
			end
			local function nukeTextures(inst)
			    pcall(function()
			        if inst:IsA("MeshPart") then
			            inst.TextureID      = ""
			            inst.Reflectance    = 0
			            inst.RenderFidelity = Enum.RenderFidelity.Automatic
			            inst.CastShadow     = false
			        elseif inst:IsA("SpecialMesh") then
			            inst.TextureId = ""
			            inst.MeshId    = ""
			        elseif inst:IsA("SurfaceAppearance") then
			            inst:Destroy()
			        elseif inst:IsA("Decal") or inst:IsA("Texture") then
			            inst:Destroy()
			        elseif inst:IsA("BasePart") then
			            inst.Material    = Enum.Material.Plastic
			            inst.Reflectance = 0
			            inst.CastShadow  = false
			        end
			    end)
			end
			local function nukeVFX(inst)
			    pcall(function()
			        if table.find(VFX_DESTROY, inst.ClassName) then
			            inst:Destroy()
			        elseif table.find(VFX_DISABLE, inst.ClassName) then
			            inst.Enabled = false
			        elseif table.find(SOUND_EFFECTS, inst.ClassName) then
			            inst:Destroy()
			        elseif inst:IsA("PostEffect") then
			            inst.Enabled = false
			        end
			    end)
			end
			local function processInstance(inst)
			    if not shouldProcess(inst) then return end
			    nukeVFX(inst)
			    nukeTextures(inst)
			    handleSound(inst)
			    local cfg = _G.Settings
			    if inst:IsA("SpecialMesh") then
			        if cfg.Meshes.NoMesh    then pcall(function() inst.MeshId    = "" end) end
			        if cfg.Meshes.NoTexture then pcall(function() inst.TextureId = "" end) end
			        if cfg.Meshes.Destroy   then inst:Destroy() return end
			    elseif inst:IsA("FaceInstance") then
			        if cfg.Images.Invisible then pcall(function() inst.Transparency = 1; inst.Shiny = 1 end) end
			        if cfg.Images.Destroy   then inst:Destroy() return end
			    elseif inst:IsA("ShirtGraphic") then
			        if cfg.Images.Invisible then pcall(function() inst.Graphic = "" end) end
			        if cfg.Images.Destroy   then inst:Destroy() return end
			    elseif table.find(PARTICLE_TYPES, inst.ClassName) then
			        if cfg.Particles.Invisible then pcall(function() inst.Enabled = false end) end
			        if cfg.Particles.Destroy   then inst:Destroy() return end
			    elseif inst:IsA("Explosion") then
			        if cfg.Explosions.Smaller or cfg.Explosions.Invisible then
			            pcall(function() inst.BlastPressure = 1; inst.BlastRadius = 1 end)
			        end
			        if cfg.Explosions.Invisible then pcall(function() inst.Visible = false end) end
			        if cfg.Explosions.Destroy   then inst:Destroy() return end
			    elseif inst:IsA("Clothing") or inst:IsA("SurfaceAppearance") or inst:IsA("BaseWrap") then
			        if cfg.Other.NoClothes then inst:Destroy() return end
			    elseif inst:IsA("MeshPart") then
			        if cfg.MeshParts.LowerQuality then
			            pcall(function()
			                inst.RenderFidelity = Enum.RenderFidelity.Automatic
			                inst.Reflectance    = 0
			                inst.CastShadow     = false
			            end)
			        end
			        if cfg.MeshParts.NoTexture then pcall(function() inst.TextureID = "" end) end
			        if cfg.MeshParts.NoMesh    then pcall(function() inst.MeshId    = "" end) end
			        if cfg.MeshParts.Destroy   then inst:Destroy() return end
			    elseif inst:IsA("BasePart") then
			        if cfg.Other.LowQualityParts then
			            pcall(function()
			                inst.Material    = Enum.Material.Plastic
			                inst.Reflectance = 0
			                inst.CastShadow  = false
			            end)
			        end
			    elseif inst:IsA("TextLabel") and inst:IsDescendantOf(workspace) then
			        if cfg.TextLabels.LowerQuality then
			            pcall(function()
			                inst.Font       = Enum.Font.SourceSans
			                inst.TextScaled = false
			                inst.RichText   = false
			                inst.TextSize   = 14
			            end)
			        end
			        if cfg.TextLabels.Invisible then pcall(function() inst.Visible = false end) end
			        if cfg.TextLabels.Destroy   then inst:Destroy() return end
			    elseif inst:IsA("Model") then
			        if cfg.Other.LowQualityModels then
			            pcall(function() inst.LevelOfDetail = Enum.ModelLevelOfDetail.Disabled end)
			        end
			    end
			end
			local function handleCharacterInst(inst)
			    pcall(function()
			        if inst:IsA("Clothing") or inst:IsA("SurfaceAppearance") or inst:IsA("BaseWrap") then
			            inst:Destroy()
			        elseif inst:IsA("Decal") or inst:IsA("Texture") then
			            inst:Destroy()
			        elseif inst:IsA("FaceInstance") then
			            inst.Transparency = 1
			        elseif inst:IsA("ShirtGraphic") then
			            inst.Graphic = ""
			        elseif inst:IsA("MeshPart") then
			            inst.TextureID      = ""
			            inst.Reflectance    = 0
			            inst.RenderFidelity = Enum.RenderFidelity.Automatic
			            inst.CastShadow     = false
			        elseif inst:IsA("SpecialMesh") then
			            inst.TextureId = ""
			        elseif table.find(VFX_DESTROY, inst.ClassName) then
			            inst:Destroy()
			        elseif table.find(VFX_DISABLE, inst.ClassName) then
			            inst.Enabled = false
			        elseif table.find(SOUND_EFFECTS, inst.ClassName) then
			            inst:Destroy()
			        elseif inst:IsA("Sound") then
			            handleSound(inst)
			        end
			    end)
			end
			local function stripCharacter(character)
			    for _, inst in ipairs(character:GetDescendants()) do
			        handleCharacterInst(inst)
			    end
			    character.DescendantAdded:Connect(function(inst)
			        task.wait()
			        handleCharacterInst(inst)
			    end)
			end
			local function isNPC(model)
			    if not model:FindFirstChildOfClass("Humanoid") then return false end
			    for _, player in ipairs(Players:GetPlayers()) do
			        if player.Character == model then return false end
			    end
			    return true
			end
			local function handleNPCInst(inst)
			    pcall(function()
			        if inst:IsA("Clothing") or inst:IsA("SurfaceAppearance") or inst:IsA("BaseWrap") then
			            inst:Destroy()
			        elseif inst:IsA("Decal") or inst:IsA("Texture") then
			            inst:Destroy()
			        elseif inst:IsA("FaceInstance") then
			            inst.Transparency = 1
			        elseif inst:IsA("ShirtGraphic") then
			            inst.Graphic = ""
			        elseif inst:IsA("MeshPart") then
			            inst.TextureID      = ""
			            inst.Reflectance    = 0
			            inst.RenderFidelity = Enum.RenderFidelity.Automatic
			            inst.Material       = Enum.Material.Plastic
			            inst.Color          = Color3.fromRGB(163, 162, 165)
			            inst.CastShadow     = false
			        elseif inst:IsA("BasePart") then
			            inst.Reflectance = 0
			            inst.Material    = Enum.Material.Plastic
			            inst.Color       = Color3.fromRGB(163, 162, 165)
			            inst.CastShadow  = false
			        elseif table.find(VFX_DESTROY, inst.ClassName) then
			            inst:Destroy()
			        elseif table.find(VFX_DISABLE, inst.ClassName) then
			            inst.Enabled = false
			        elseif table.find(SOUND_EFFECTS, inst.ClassName) then
			            inst:Destroy()
			        elseif inst:IsA("Sound") then
			            handleSound(inst)
			        end
			    end)
			end
			local function stripNPC(model)
			    for _, inst in ipairs(model:GetDescendants()) do
			        handleNPCInst(inst)
			    end
			    model.DescendantAdded:Connect(function(inst)
			        task.wait()
			        handleNPCInst(inst)
			    end)
			end
			local function stripPostEffects(parent)
			    for _, inst in ipairs(parent:GetDescendants()) do
			        if inst:IsA("PostEffect") then pcall(function() inst.Enabled = false end) end
			    end
			    parent.DescendantAdded:Connect(function(inst)
			        if inst:IsA("PostEffect") then pcall(function() inst.Enabled = false end) end
			    end)
			end
			stripPostEffects(Lighting)
			stripPostEffects(workspace.CurrentCamera)
			workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
			    if workspace.CurrentCamera then stripPostEffects(workspace.CurrentCamera) end
			end)
			if _G.Settings.Other.NoCameraShake then
			    local shakeConn
			    local function startShakeLock()
			        if shakeConn then shakeConn:Disconnect() end
			        shakeConn = RunService.RenderStepped:Connect(function()
			            local char = LocalPlayer.Character
			            if char then
			                local hum = char:FindFirstChildOfClass("Humanoid")
			                if hum then hum.CameraOffset = Vector3.zero end
			            end
			            local cam = workspace.CurrentCamera
			            if cam then
			                if cam.FieldOfView ~= 70 then cam.FieldOfView = 70 end
			                local cx, cy, cz = cam.CFrame:ToEulerAnglesYXZ()
			                if math.abs(cz) > 0.001 then
			                    cam.CFrame = CFrame.new(cam.CFrame.Position) * CFrame.Angles(cx, cy, 0)
			                end
			            end
			        end)
			    end
			    startShakeLock()
			    LocalPlayer.CharacterAdded:Connect(startShakeLock)
			    task.spawn(function()
			        local util = ReplicatedStorage:FindFirstChild("Util")
			        if not util then
			            repeat task.wait() until ReplicatedStorage:FindFirstChild("Util")
			            util = ReplicatedStorage:FindFirstChild("Util")
			        end
			        local shakeFolder = util and util:FindFirstChild("CameraShake")
			        if not shakeFolder then return end
			        local cameraShakeModule = shakeFolder:FindFirstChild("CameraShake")
			        if not cameraShakeModule then return end
			        local cameraShakeInstance = cameraShakeModule:FindFirstChild("CameraShakeInstance")
			        if not cameraShakeInstance then return end
			        local ok, inst = pcall(require, cameraShakeInstance)
			        if ok and inst and inst.UpdateShake then
			            inst.UpdateShake = function() return Vector3.zero, Vector3.zero end
			        end
			        local ok2, ctrl = pcall(require, cameraShakeModule)
			        if ok2 and ctrl then
			            local noop = function() end
			            if ctrl.ShakeOnce     then ctrl.ShakeOnce     = noop end
			            if ctrl.StartShake    then ctrl.StartShake    = noop end
			            if ctrl.Shake         then ctrl.Shake         = noop end
			            if ctrl.StopAllShakes then ctrl.StopAllShakes = noop end
			        end
			    end)
			    task.spawn(function()
			        if not hookfunction or not getrawmetatable or not setreadonly or not newcclosure then return end
			        local ok, mt = pcall(getrawmetatable, game)
			        if not ok or not mt then return end
			        local oldNamecall = rawget(mt, "__namecall")
			        if not oldNamecall then return end
			        setreadonly(mt, false)
			        mt.__namecall = newcclosure(function(self, ...)
			            local ok2, method = pcall(getnamecallmethod)
			            if ok2 and method and (method == "FireServer" or method == "InvokeServer") then
			                local ok3, name = pcall(function() return self.Name:lower() end)
			                if ok3 and name and (name:find("shake") or name:find("effect") or name:find("camera")) then
			                    return
			                end
			            end
			            return oldNamecall(self, ...)
			        end)
			        setreadonly(mt, true)
			    end)
			end
			if not game:IsLoaded() then game.Loaded:Wait() end
			task.spawn(pcall, function()
			    if not _G.Settings.Other.LowWaterGraphics then return end
			    local terrain = workspace:FindFirstChildOfClass("Terrain")
			    if not terrain then
			        repeat task.wait() until workspace:FindFirstChildOfClass("Terrain")
			        terrain = workspace:FindFirstChildOfClass("Terrain")
			    end
			    terrain.WaterWaveSize     = 0
			    terrain.WaterWaveSpeed    = 0
			    terrain.WaterReflectance  = 0
			    terrain.WaterTransparency = 0
			    if sethiddenproperty then sethiddenproperty(terrain, "Decoration", false) end
			end)
			task.spawn(pcall, function()
			    if not _G.Settings.Other.NoShadows then return end
			    Lighting.GlobalShadows  = false
			    Lighting.FogEnd         = 9e9
			    Lighting.ShadowSoftness = 0
			    if sethiddenproperty then sethiddenproperty(Lighting, "Technology", 2) end
			end)
			task.spawn(pcall, function()
			    if not _G.Settings.Other.LowRendering then return end
			    settings().Rendering.QualityLevel        = 1
			    settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level04
			end)
			task.spawn(pcall, function()
			    if not _G.Settings.Other.ResetMaterials then return end
			    for _, v in ipairs(MaterialService:GetChildren()) do v:Destroy() end
			    MaterialService.Use2022Materials = false
			end)
			task.spawn(pcall, function()
			    if not _G.Settings.Other.FPSCap then return end
			    if not setfpscap then return end
			    local cap = _G.Settings.Other.FPSCap
			    if type(cap) == "number" then setfpscap(cap) else setfpscap(1e6) end
			end)
			task.spawn(pcall, function()
			    if not _G.Settings.Other.ClearNilInstances then return end
			    if not getnilinstances then return end
			    spreadEach(getnilinstances(), function(v) v:Destroy() end)
			end)
			if LocalPlayer.Character then stripCharacter(LocalPlayer.Character) end
			LocalPlayer.CharacterAdded:Connect(stripCharacter)
			spreadEach(workspace:GetDescendants(), function(model)
			    if model:IsA("Model") and isNPC(model) then stripNPC(model) end
			end)
			workspace.DescendantAdded:Connect(function(inst)
			    if inst:IsA("Model") and isNPC(inst) then stripNPC(inst) end
			    if inst:IsA("Humanoid") then
			        local model = inst.Parent
			        if model and model:IsA("Model") and isNPC(model) then stripNPC(model) end
			    end
			end)
			spreadEach(game:GetDescendants(), processInstance)
			game.DescendantAdded:Connect(function(inst)
			    processInstance(inst)
			    if inst:IsA("BasePart") or inst:IsA("MeshPart") then
			        task.wait()
			        processInstance(inst)
			    end
			end)
		end
		task.spawn(function()
			while not workspace:FindFirstChild("_WorldOrigin") do
				task.wait(1)
			end
			workspace._WorldOrigin.DescendantAdded:Connect(function(obj)
				if obj:IsA("BasePart") then
					obj.Transparency = 1
					obj.Material = Enum.Material.Plastic
					obj.Reflectance = 0
				elseif obj:IsA("Decal") or obj:IsA("Texture") then
					obj.Transparency = 1
				elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
					if not (obj.Parent and obj.Parent.Name == "RelicFire") then
						obj.Enabled = false
						obj.Lifetime = NumberRange.new(0)
					end
				elseif obj:IsA("MeshPart") then
					obj.Transparency = 1
					obj.Material = Enum.Material.Plastic
					obj.Reflectance = 0
					obj.TextureID = "rbxassetid://10385902758728956"
				elseif obj:IsA("Explosion") then
					obj.Enabled = false
					obj.BlastPressure = 1
					obj.BlastRadius = 1
				elseif obj:IsA("Fire") or obj:IsA("SpotLight") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
					obj.Enabled = false
				end
			end)
		end)
		task.spawn(applyFpsBoost)
		local function v804()
			return {
				encode = function(p131)
					return (p131:gsub(".", function(p132)
						local s10 = ""
						local v806 = p132:byte()
						for i = 8, 1, -1 do
							s10 ..= v806 % 2 ^ i - v806 % 2 ^ (i - 1) > 0 and "1" or "0"
						end
						return s10
					end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(p133)
						if #p133 < 6 then
							return ""
						end
						local n35 = 0
						for i = 1, 6 do
							n35 += p133:sub(i, i) == "1" and 2 ^ (6 - i) or 0
						end
						return ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):sub(n35 + 1, n35 + 1)
					end) .. ({
						"",
						"==",
						"="
					})[#p131 % 3 + 1]
				end,
				decode = function(p134)
					return string.gsub(p134, "[^ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=]", ""):gsub(".", function(p135)
						if p135 == "=" then
							return ""
						end
						local s11 = ""
						local v811 = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):find(p135) - 1
						for i = 6, 1, -1 do
							s11 ..= v811 % 2 ^ i - v811 % 2 ^ (i - 1) > 0 and "1" or "0"
						end
						return s11
					end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(p136)
						if #p136 ~= 8 then
							return ""
						end
						local n36 = 0
						for i = 1, 8 do
							n36 += p136:sub(i, i) == "1" and 2 ^ (8 - i) or 0
						end
						return string.char(n36)
					end)
				end
			}
		end
		v804()
	end)