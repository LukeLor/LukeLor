local ceilings = game:GetService("CollectionService"):GetTagged("PartCeiling")
local floors = game:GetService("CollectionService"):GetTagged("PartFloor")
loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua"))()

local setup = LoadCustomInstance("https://github.com/LukeLor/LukeLor/blob/main/DrainerSetup.rbxm?raw=true")
local blob = setup.Blob:Clone()
local droplet = setup.Droplet:Clone()
local temp = setup.Temp:Clone()

local room = workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]
local chosenC = nil
local chosenF = nil
for _, ceiling in pairs(ceilings) do
	if ceiling:IsDescendantOf(room) then
		chosenC = ceiling
		break
	end
end
for _, floor in pairs(floors) do
	if floor:IsDescendantOf(room) then
		chosenF = floor
		break
	end
end
if chosenC == nil then
	
	chosenC = game.Players.LocalPlayer.Character.PrimaryPart
end
if chosenF == nil then

	chosenF = game.Players.LocalPlayer.Character.PrimaryPart
end
blob.Parent = workspace
blob.Anchored = true
blob.CanCollide = false
blob.CFrame = chosenC.CFrame
local blob2 = blob:Clone()
blob2.Parent = workspace
blob2.Position = Vector3.new(chosenC.Position.X, chosenF.Position.Y+0.3, chosenC.Position.Z)


task.wait(2)
for i = 1,math.random(3,10) do 
	task.wait(0.5)
	local dropClone = droplet:Clone()
	dropClone.Parent = workspace
	dropClone.Anchored = true
	dropClone.CanCollide = false
	dropClone.CFrame = blob.CFrame
	game:GetService("TweenService"):Create(dropClone, TweenInfo.new(5, Enum.EasingStyle.Back, Enum.EasingDirection.InOut),{Position = Vector3.new(chosenC.Position.X, chosenF.Position.Y-10, chosenC.Position.Z)}):Play()
	local c = coroutine.create(function()
		task.wait(3)
		game:GetService("TweenService"):Create(blob2, TweenInfo.new(1),{Size = Vector3.new(blob2.Size.X*1+(math.random(10,30)/10),blob2.Size.Y*1+(math.random(1,10)/10),blob2.Size.Z*1+(math.random(10,30)/10)), Position = Vector3.new(blob2.Position.X,blob2.Position.Y-(math.random(1,100)/500),blob2.Position.Z) }):Play()
dropClone:Destroy()
	end)
	coroutine.resume(c)
	
end

blob:Destroy()
local newBlob = blob2:Clone()

--newBlob.Size = Vector3.new(5,5,5)
task.wait(6)
newBlob.Parent = workspace
blob2:Destroy()
game:GetService("TweenService"):Create(newBlob, TweenInfo.new(3),{Size = Vector3.new(10,10,10), Position = Vector3.new(blob2.Position.X,blob2.Position.Y+8,blob2.Position.Z)}):Play()
game:GetService("TweenService"):Create(blob2, TweenInfo.new(3.3),{Size = Vector3.new(0,0,0), Position = Vector3.new(blob2.Position.X,blob2.Position.Y,blob2.Position.Z)}):Play()
local charClone = setup.CharTemp:Clone()
charClone.Parent = workspace
local humDesc = game.Players:GetHumanoidDescriptionFromUserIdAsync(game.Players.LocalPlayer.UserId)
charClone.Humanoid:ApplyDescriptionAsync(humDesc)

charClone:PivotTo(newBlob.CFrame)
temp.Parent = workspace
temp.ControllerManager.RootPart = charClone.HumanoidRootPart
for _, part in pairs(charClone:GetDescendants()) do
	if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
		part.CanCollide = false
		part.Anchored = false	
		part.Transparency = 0.5
		part.Material = Enum.Material.Glass
		temp.ControllerManager.RootPart = charClone.HumanoidRootPart
		part.Color = Color3.fromRGB(152, 194, 219)
		if part:IsA("MeshPart") then
			part.TextureID = ""
			if part:FindFirstChildOfClass("SurfaceAppearance") then
				part:FindFirstChildOfClass("SurfaceAppearance"):Destroy()
			end
		end
	elseif part:IsA("MeshPart") then
		
	
	if	part.Name == "HumanoidRootPart" or part.Name == "UpperTorso" or part.Name == "LowerTorso"  then
			local c = coroutine.create(function()
				while task.wait() do
					part.CanCollide = false
					end
			end)
			coroutine.resume(c)
			print(part.Name)
	end
	end

end
local touched= false
charClone.Parent = temp
temp.Name = "Drainer"

temp.HumanoidRootPart.ControllerPartSensor.SearchDistance = 3
temp.HumanoidRootPart.ControllerPartSensor.Parent = charClone.HumanoidRootPart
temp.HumanoidRootPart:Destroy()
charClone.Humanoid.EvaluateStateMachine = false
task.wait(4)
--newBlob.CanCollide = true
newBlob.Anchored = false
task.delay(4,function()
	newBlob.Anchored = true
end)
local entity = temp
local folder = Instance.new("Folder")
folder.Parent = workspace
temp.ControllerManager.RootPart = charClone.HumanoidRootPart
local walk = nil
if game.Players.LocalPlayer.Character:WaitForChild("Animations"):FindFirstChild("Forward") then
	walk = charClone.Humanoid:LoadAnimation(game.Players.LocalPlayer.Character:WaitForChild("Animations"):WaitForChild("Forward"))
	walk:Play()
end
if charClone:FindFirstChildOfClass("ShirtGraphic") then
	charClone:FindFirstChildOfClass("ShirtGraphic"):Destroy()
end
if charClone:FindFirstChildOfClass("Shirt") then
	charClone:FindFirstChildOfClass("Shirt"):Destroy()
end
if charClone:FindFirstChildOfClass("Pants") then
	charClone:FindFirstChildOfClass("Pants"):Destroy()
end
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Modules = {
	Module_Events = require(game.ReplicatedStorage.ClientModules.Module_Events :: ModuleScript),
	Main_Game = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game :: ModuleScript)
}
local Assets = {
	Repentance = LoadCustomInstance("https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/OutOfOrderRepentance.rbxm")
}
local Character = game.Players.LocalPlayer.Character
local function PlayerHasOut(itemTable, checkBackpack )
	for indNum, item in itemTable do 
		local tool = Character:FindFirstChild(item)

		if tool then
			return true, tool
		end
		if checkBackpack then
			local tool = game.Players.LocalPlayer.Backpack:FindFirstChild(item)
			if tool  then
				return true, tool
			end
		end
		if indNum == #itemTable then return false end
	end
end
local function CrucifixEntity(entity, tool)
	local model = entity
	local RootPart = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
	local resist = false

	local toolPivot = tool:GetPivot()
	local entityPivot = model:GetPivot()

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {game.Players.LocalPlayer.Character, model}
	local result = workspace:Raycast(entityPivot.Position, Vector3.new(0, -1000, 0), params)
	if not result then return end

	-- Setup
	model:SetAttribute("BeingBanished", true)

	local repentance = Assets.Repentance:Clone()
	local crucifix = repentance.Crucifix
	local pentagram = repentance.Pentagram
	local entityPart = repentance.Entity
	local sound =  crucifix.Sound
	local shaker = Modules.Main_Game.camShaker:StartShake(5, 20, 2, Vector3.new())

	local function waitUntil(t)
		repeat RunService.RenderStepped:Wait() until sound.TimePosition >= t
	end
	local function fadeOut()
		for _, c in next, pentagram:GetChildren() do
			if c.Name == "BeamFlat" then
				task.delay(c:GetAttribute("Delay"), function()
					TweenService:Create(c, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
						Brightness = 0
					}):Play()
				end)
			end
		end
	end

	repentance:PivotTo(CFrame.new(result.Position))
	crucifix.CFrame = toolPivot
	repentance.Entity.CFrame = entityPivot
	crucifix.BodyPosition.Position = (RootPart.CFrame * CFrame.new(0.5, 3, -6)).Position
	repentance.Parent = workspace
	sound:Play()

	task.spawn(function()
		while model.Parent and repentance.Parent do
			model:PivotTo(entityPart.CFrame)
			task.wait()
		end
		model:Destroy()
	end)

	-- Animation
	TweenService:Create(pentagram.Circle, TweenInfo.new(2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { CFrame = pentagram.Circle.CFrame - Vector3.new(0, 25, 0) }):Play()
	TweenService:Create(crucifix.BodyAngularVelocity, TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.In), { AngularVelocity = Vector3.new(0, 40, 0) }):Play()
	task.delay(2, pentagram.Circle.Destroy, pentagram.Circle)

	task.spawn(function()
		waitUntil(2.625)
		TweenService:Create(pentagram.Base.LightAttach.LightBright, TweenInfo.new(1.5, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), {
			Brightness = 5,
			Range = 40
		}):Play()
		TweenService:Create(crucifix.Light, TweenInfo.new(1.5, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), {
			Brightness = 11.25,
			Range = 30
		}):Play()
		task.wait(1.5)
		TweenService:Create(pentagram.Base.LightAttach.LightBright, TweenInfo.new(1.5, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), {
			Brightness = 0,
			Range = 0
		}):Play()
		TweenService:Create(crucifix.Light, TweenInfo.new(1.5, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), {
			Brightness = 0,
			Range = 0
		}):Play()

		if resist == false then
			TweenService:Create(crucifix.Light, TweenInfo.new(1, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), { Brightness = 15, Range = 40 }):Play()
			shaker:StartFadeOut(3)
			fadeOut()
			TweenService:Create(crucifix.BodyAngularVelocity, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { AngularVelocity = Vector3.new() }):Play()
		end
	end)

	-- Actions
	if resist == false then
		waitUntil(2)
		TweenService:Create(entityPart, TweenInfo.new(3, Enum.EasingStyle.Back, Enum.EasingDirection.In), { CFrame = repentance.Entity.CFrame - Vector3.new(0, 25, 0) }):Play()

		for _, v in next, model:GetDescendants() do
			if
				v:IsA("Sound")
				and not v:GetAttribute("VolumeIgnore")
			then
				TweenService:Create(v, TweenInfo.new(3, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Volume = 0 }):Play()
			end
		end

		waitUntil(6.75)
	else
		waitUntil(4)
		TweenService:Create(crucifix.BodyAngularVelocity, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { AngularVelocity = Vector3.new() }):Play()
		TweenService:Create(pentagram.Base.LightAttach.LightBright, TweenInfo.new(1.5, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), { Brightness = 0, Range = 0, Color = Color3.fromRGB(255, 116, 130) }):Play()
		TweenService:Create(crucifix.Light, TweenInfo.new(1.5, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), { Brightness = 0, Range = 0, Color = Color3.fromRGB(255, 116, 130) }):Play()
		shaker:StartFadeOut(3)
		task.spawn(function()
			local color = Instance.new("Color3Value")
			color.Value = Color3.fromRGB(137, 207, 255)

			local tween = TweenService:Create(color, TweenInfo.new(0.5, Enum.EasingStyle.Sine), { Value = Color3.fromRGB(255, 116, 130) })
			tween:Play()

			while tween.PlaybackState == Enum.PlaybackState.Playing do
				for _, d in next, repentance:GetDescendants() do
					if d.ClassName == "Beam" then
						d.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, color.Value), ColorSequenceKeypoint.new(1, color.Value)}

					elseif d.Name == "Crucifix" then
						d.Color = color.Value
					end
				end
				task.wait()
			end
		end)
		waitUntil(9.625)
	end

	-- Crucifix explode
	TweenService:Create(repentance.Crucifix, TweenInfo.new(1), { Size = repentance.Crucifix.Size * 3, Transparency = 1 }):Play()
	TweenService:Create(repentance.Pentagram.Base.LightAttach.LightBright, TweenInfo.new(1), { Brightness = 0, Range = 0 }):Play()
	TweenService:Create(repentance.Crucifix.Light, TweenInfo.new(1), { Brightness = 0, Range = 0 }):Play()
	--Badge()
	if not resist then
		repentance.Crucifix.ExplodeParticle:Emit(math.random(20, 30))
		Modules.Main_Game.camShaker:ShakeOnce(7.5, 7.5, 0.25, 1.5)
	else
		model:SetAttribute("BeingBanished", false)
		model:SetAttribute("Paused", false)
		fadeOut()
	end
	task.delay(5, repentance.Destroy, repentance)
end
local c = coroutine.create(function()
	while task.wait() do
		if charClone then
		charClone.UpperTorso.CanCollide = false
		charClone.HumanoidRootPart.CanCollide = false
		charClone.LowerTorso.CanCollide = false
		charClone.Humanoid.NameDisplayDistance = 0
		charClone.Humanoid.DisplayName = ""
		end
	
	end
end)

local airC = coroutine.create(function()
	while task.wait() do
		if not charClone then
			return
		end
		if charClone.HumanoidRootPart.ControllerPartSensor.SensedPart == nil then
			task.wait(2)
			if charClone.HumanoidRootPart.ControllerPartSensor.SensedPart == nil then
				newBlob.CFrame = workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value].RoomEntrance.CFrame
				charClone:PivotTo(newBlob.CFrame)
				newBlob.AssemblyLinearVelocity = Vector3.new(0,0,0)
				newBlob.Anchored = false
				charClone.HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0,0,0)

				print("respawn Drainer")
				task.wait(3)
				newBlob.Anchored = true
				end
		end
	end
end)
coroutine.resume(c)
coroutine.resume(airC)
charClone.Humanoid.NameDisplayDistance = 0
local ControllerManager = entity.ControllerManager
local function Move(node:Part)
	local path = game:GetService("PathfindingService"):FindPathAsync(entity.CharTemp.HumanoidRootPart.Position,node.Position)
	local oldnodepos = node.Position
	repeat task.wait()

		for _, waypoint in path:GetWaypoints() do
			ControllerManager.MovingDirection = (waypoint.Position-entity.CharTemp.HumanoidRootPart.Position).Unit
			ControllerManager.FacingDirection = (waypoint.Position-entity.CharTemp.HumanoidRootPart.Position).Unit

		end
		if node.Position ~= oldnodepos  then
			--print("changed pos to: "..tostring(node.Position))
			path = game:GetService("PathfindingService"):FindPathAsync(entity.CharTemp.HumanoidRootPart.Position,node.Position)

			oldnodepos = node.Position
			for _, waypoint in path:GetWaypoints() do
				ControllerManager.MovingDirection = (waypoint.Position-entity.CharTemp.HumanoidRootPart.Position).Unit
				ControllerManager.FacingDirection = (waypoint.Position-entity.CharTemp.HumanoidRootPart.Position).Unit
				for _, waypoint in path:GetWaypoints() do
					local rp = Instance.new("Part")
					rp.Parent = folder
					rp.Anchored = true
					rp.Position = waypoint.Position
					rp.Size = Vector3.new(1,1,1)
					--print("Made")
					rp.CanCollide = false
rp.Transparency = 1
					rp.Color = Color3.new(1, 0, 0)

				end
				repeat task.wait()
					if node.Position ~= oldnodepos  then
						break
					end


				until(entity.CharTemp.HumanoidRootPart.Position - waypoint.Position).Magnitude <= 7   

			end
			--	break
		end

	until (entity.CharTemp.HumanoidRootPart.Position - node.Position).Magnitude <= 7 
end



local mech = coroutine.create(function()
	while task.wait() do
		if (entity.CharTemp.HumanoidRootPart.Position - Character.HumanoidRootPart.Position).Magnitude <= 7 then
		local hasTool, tool = PlayerHasOut({"Crucifix","Isolated Chain"}, false)

		if hasTool and tool and not entity:GetAttribute("BeingBanished") then
			newBlob.Parent =temp
			newBlob.Anchored = true
			newBlob.CFrame = charClone.HumanoidRootPart.CFrame
			charClone.HumanoidRootPart.Anchored = true
			coroutine.close(c)
			entity.PrimaryPart = newBlob
			charClone.HumanoidRootPart.CanTouch = false
			for _, part in pairs(charClone:GetDescendants()) do
				if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
					part.CanCollide = false
					part.Anchored = false	
					part.Transparency = 0
					part.Material = Enum.Material.Glacier
					temp.ControllerManager.RootPart = charClone.HumanoidRootPart
					part.Color = Color3.fromRGB(152, 194, 219)
					if part:IsA("MeshPart") then
						part.TextureID = ""
						if part:FindFirstChildOfClass("SurfaceAppearance") then
							part:FindFirstChildOfClass("SurfaceAppearance"):Destroy()
						end
					end
				elseif part:IsA("MeshPart") then


					if	part.Name == "HumanoidRootPart" or part.Name == "UpperTorso" or part.Name == "LowerTorso"  then

					end
				end

			end
				walk:Stop()
				folder:Destroy()
			if Character:WaitForChild("Animations"):FindFirstChild("Jump") then
				local jump = charClone.Humanoid:LoadAnimation(Character:WaitForChild("Animations"):FindFirstChild("Jump"))
				jump:Play()
				jump:AdjustSpeed(0.3)
charClone.HumanoidRootPart.Anchored = true
			end
			CrucifixEntity(entity, tool)
			touched = true
		else
			
				touched = true
				temp:Destroy()
				break
		end
		end
		end
end)
coroutine.resume(mech)
while task.wait() do
	if touched == true then
		folder:Destroy()
	
		return
	end
	
	Move(game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart"))
end
