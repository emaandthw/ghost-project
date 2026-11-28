local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MaterialService = game:GetService("MaterialService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local Settings = {
    ["Remove Notifications"] = true,
    ["Boost Fps"] = true,
    ["More Fps"] = true,
    ["No Fog"] = true,
    ["Check PlaceId"] = true,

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

local PlaceIds = {
    Sea1 = { 2753915549, 85211729168715 },
    Sea2 = { 4442272183, 79091703265657 },
    Sea3 = { 7449423635, 100117331123089 },
    Dungeon = { 122478697296975 },
}

local CurrentPlace = nil
for name, ids in pairs(PlaceIds) do
    if table.find(ids, game.PlaceId) then
        CurrentPlace = name
        break
    end
end

local IsSea1 = CurrentPlace == "Sea1"
local IsSea2 = CurrentPlace == "Sea2"
local IsSea3 = CurrentPlace == "Sea3"
local IsDungeon = CurrentPlace == "Dungeon"

if Settings["Check PlaceId"] and not CurrentPlace then
    warn("Invalid PlaceId (not Sea 1/2/3 or Dungeon):", game.PlaceId)
    return nil
end
print("Place:", CurrentPlace, game.PlaceId)

local FRAME_BUDGET = 0.004
local STAGE_DELAY  = 1.5

local function chunked(list, fn)
    local clock = os.clock
    local last = clock()
    for _, v in next, list do
        pcall(fn, v)
        if clock() - last > FRAME_BUDGET then
            task.wait()
            last = clock()
        end
    end
end

if Settings["Remove Notifications"] then
    task.spawn(function()
        local Notification = require(ReplicatedStorage:WaitForChild("Notification"))
        local DisplayNoti = getupvalues(Notification.Display)[1]

        Notification.Dead = function(T)
            if Settings["Remove Notifications"] then
                return true
            else
                return tick() - T.CreationTime > T.Duration
            end
        end

        Notification.Display = function(T)
            if Settings["Remove Notifications"] then
                return true
            elseif T.Displayed then
                return false
            else
                T.Displayed = true
                T.CreationTime = tick()
                T.Label.Visible = true
                DisplayNoti:Add(T)
                return true
            end
        end
    end)
end

local function BoostFps()
    local Terrain = workspace.Terrain
    local startTick = tick()

    Terrain.WaterWaveSize = 0
    Terrain.WaterWaveSpeed = 0
    Terrain.WaterReflectance = 0
    Terrain.WaterTransparency = 0
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 9000000000
    Lighting.Brightness = 0
    settings().Rendering.QualityLevel = "Level01"

    chunked(Lighting:GetChildren(), function(R)
        if R:IsA("BlurEffect") or R:IsA("SunRaysEffect") or R:IsA("ColorCorrectionEffect")
            or R:IsA("BloomEffect") or R:IsA("DepthOfFieldEffect") then
            R.Enabled = false
        end
    end)

    task.wait(STAGE_DELAY)

    chunked(game:GetDescendants(), function(R)
        if R:IsA("Part") or R:IsA("Union") or R:IsA("CornerWedgePart") or R:IsA("TrussPart") then
            R.Material = "Plastic"
            R.Reflectance = 0
        elseif R:IsA("Decal") or R:IsA("Texture") then
            R.Transparency = 1
        elseif R:IsA("ParticleEmitter") or (R:IsA("Trail") and R.Parent.Name ~= "RelicFire") then
            R.Lifetime = NumberRange.new(0)
        elseif R:IsA("Explosion") then
            R.BlastPressure = 1
            R.BlastRadius = 1
        elseif R:IsA("Fire") or R:IsA("SpotLight") or R:IsA("Smoke") or R:IsA("Sparkles") then
            R.Enabled = false
        elseif R:IsA("MeshPart") then
            R.Material = "Plastic"
            R.Reflectance = 0
            R.TextureID = 10385902758728956
        end
    end)

    task.wait(STAGE_DELAY)

    local Map = workspace:WaitForChild("Map", 10)
    local Unloaded = ReplicatedStorage:WaitForChild("Unloaded", 10)
    local SmoothPlastic = Enum.Material.SmoothPlastic

    local function smooth(d)
        if d:IsA("BasePart") then
            d.Material = SmoothPlastic
        elseif d:IsA("Texture") and not d:GetAttribute("Offset") then
            d:Destroy()
        end
    end

    if Map then
        chunked(Map:GetDescendants(), smooth)
    end
    task.wait(STAGE_DELAY)
    if Unloaded then
        chunked(Unloaded:GetDescendants(), smooth)
    end

    pcall(function()
        LocalPlayer.PlayerScripts.OptimizerClientActor:SendMessage("Optimize", true)
    end)
    print("Boost Fps done in:", tick() - startTick, "seconds")
end

local IgnoreList  = {}
local ConsoleLogs = false

local function MoreFps()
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
        if table.find(IgnoreList, inst) then return true end
        for _, ignored in ipairs(IgnoreList) do
            if inst:IsDescendantOf(ignored) then return true end
        end
        return false
    end

    local function shouldProcess(inst)
        if inst:IsDescendantOf(Players) then return false end
        if inst:IsDescendantOf(CoreGui) then return false end
        if isIgnored(inst) then return false end
        if Settings.Players.IgnoreOthers then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and inst:IsDescendantOf(player.Character) then
                    return false
                end
            end
        end
        if Settings.Players.IgnoreTools and (inst:IsA("BackpackItem") or inst:FindFirstAncestorWhichIsA("BackpackItem")) then
            return false
        end
        return true
    end

    local function handleSound(inst)
        if not inst:IsA("Sound") then return end
        if not Settings.Other.NoLoopSounds then return end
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

        local cfg = Settings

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
        chunked(character:GetDescendants(), handleCharacterInst)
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
        chunked(model:GetDescendants(), handleNPCInst)
        model.DescendantAdded:Connect(function(inst)
            task.wait()
            handleNPCInst(inst)
        end)
    end

    local function stripPostEffects(parent)
        chunked(parent:GetDescendants(), function(inst)
            if inst:IsA("PostEffect") then inst.Enabled = false end
        end)
        parent.DescendantAdded:Connect(function(inst)
            if inst:IsA("PostEffect") then pcall(function() inst.Enabled = false end) end
        end)
    end

    stripPostEffects(Lighting)
    if workspace.CurrentCamera then stripPostEffects(workspace.CurrentCamera) end
    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
        if workspace.CurrentCamera then stripPostEffects(workspace.CurrentCamera) end
    end)

    if Settings.Other.NoCameraShake then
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
    task.wait(STAGE_DELAY)

    task.spawn(pcall, function()
        if not Settings.Other.LowWaterGraphics then return end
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
        if not Settings.Other.NoShadows then return end
        Lighting.GlobalShadows  = false
        Lighting.FogEnd         = 9e9
        Lighting.ShadowSoftness = 0
        if sethiddenproperty then sethiddenproperty(Lighting, "Technology", 2) end
    end)

    task.spawn(pcall, function()
        if not Settings.Other.LowRendering then return end
        settings().Rendering.QualityLevel        = 1
        settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level04
    end)

    task.spawn(pcall, function()
        if not Settings.Other.ResetMaterials then return end
        for _, v in ipairs(MaterialService:GetChildren()) do v:Destroy() end
        MaterialService.Use2022Materials = false
    end)

    task.spawn(pcall, function()
        if not Settings.Other.FPSCap then return end
        if not setfpscap then return end
        local cap = Settings.Other.FPSCap
        if type(cap) == "number" then setfpscap(cap) else setfpscap(1e6) end
    end)

    task.spawn(pcall, function()
        if not Settings.Other.ClearNilInstances then return end
        if not getnilinstances then return end
        for _, v in ipairs(getnilinstances()) do pcall(v.Destroy, v) end
    end)

    task.wait(STAGE_DELAY)

    if LocalPlayer.Character then stripCharacter(LocalPlayer.Character) end
    LocalPlayer.CharacterAdded:Connect(stripCharacter)

    chunked(workspace:GetDescendants(), function(model)
        if model:IsA("Model") and isNPC(model) then stripNPC(model) end
    end)

    workspace.DescendantAdded:Connect(function(inst)
        if inst:IsA("Model") and isNPC(inst) then stripNPC(inst) end
        if inst:IsA("Humanoid") then
            local model = inst.Parent
            if model and model:IsA("Model") and isNPC(model) then stripNPC(model) end
        end
    end)

    task.wait(STAGE_DELAY)

    chunked(game:GetDescendants(), processInstance)

    game.DescendantAdded:Connect(function(inst)
        processInstance(inst)
        if inst:IsA("BasePart") or inst:IsA("MeshPart") then
            task.wait()
            processInstance(inst)
        end
    end)

    print("More Fps done")
end

local function NoFog()
    Lighting.FogEnd = 100000
    chunked(Lighting:GetDescendants(), function(m)
        if m:IsA("Atmosphere") then
            m:Destroy()
        end
    end)
end

task.spawn(function()
    if Settings["No Fog"] then
        pcall(NoFog)
    end
    if Settings["Boost Fps"] then
        pcall(BoostFps)
        task.wait(STAGE_DELAY)
    end
    if Settings["More Fps"] then
        pcall(MoreFps)
    end
end)

if Settings["Boost Fps"] then
    task.spawn(function()
        repeat task.wait() until workspace:FindFirstChild("_WorldOrigin")
        workspace._WorldOrigin.DescendantAdded:Connect(function(T)
            task.defer(pcall, function()
                if T:IsA("Part") or T:IsA("Union") or T:IsA("CornerWedgePart") or T:IsA("TrussPart") then
                    T.Transparency = 1
                    T.Material = "Plastic"
                    T.Reflectance = 0
                end
                if T:IsA("Decal") or T:IsA("Texture") then
                    T.Transparency = 1
                end
                if T:IsA("ParticleEmitter") or T:IsA("Trail") then
                    if T.Parent.Name ~= "RelicFire" then
                        T.Enabled = false
                        T.Lifetime = NumberRange.new(0)
                    end
                end
                if T:IsA("Explosion") then
                    T.BlastPressure = 1
                    T.BlastRadius = 1
                end
                if T:IsA("Fire") or T:IsA("SpotLight") or T:IsA("Smoke") or T:IsA("Sparkles") then
                    T.Enabled = false
                end
                if T:IsA("MeshPart") then
                    T.Transparency = 1
                    T.Material = "Plastic"
                    T.Reflectance = 0
                    T.TextureID = 10385902758728956
                end
            end)
        end)
    end)
end
