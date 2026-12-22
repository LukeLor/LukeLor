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
local crouch = nil
if game.Players.LocalPlayer.Character:WaitForChild("Animations"):FindFirstChild("Crouch") then
	crouch = charClone.Humanoid:LoadAnimation(game.Players.LocalPlayer.Character:WaitForChild("Animations"):WaitForChild("Crouch"))
	--crouch:Play()
end
local idle = nil
if game.Players.LocalPlayer.Character:WaitForChild("Animations"):FindFirstChild("Crouch") then
	idle = charClone.Humanoid:LoadAnimation(game.Players.LocalPlayer.Character:WaitForChild("Animations"):WaitForChild("Idle"))
--	idle:Play()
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
if game.Players.LocalPlayer.Character:GetAttribute("Hiding") == true then
			entity.ControllerManager.BaseMoveSpeed = 0
			if walk ~= nil then
				walk:Stop()
			end
			if idle ~= nil then
				if not idle.IsPlaying then
					idle:Play()
					end
			end
			if crouch ~= nil then
				crouch:Stop()
			end
		else
			if game.Players.LocalPlayer.Character:GetAttribute("Crouching") == true then
				entity.ControllerManager.BaseMoveSpeed = 11
				if walk ~= nil then
					walk:Stop()
				end
				if idle ~= nil then
					idle:Stop()
				end
				if crouch ~= nil then
					if not crouch.IsPlaying then
						crouch:Play()
						end
				end
			else
				entity.ControllerManager.BaseMoveSpeed = 16
				
				if walk ~= nil then
					if not walk.IsPlaying then
						walk:Play()
						end
				end
				if idle ~= nil then
					idle:Stop()
				end
				if crouch ~= nil then
					crouch:Stop()
				end
				end
		end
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

	if game.Players.LocalPlayer.Character:GetAttribute("Hiding") == true then
			entity.ControllerManager.BaseMoveSpeed = 0
			if walk ~= nil then
				walk:Stop()
			end
			if idle ~= nil then
				if not idle.IsPlaying then
					idle:Play()
					end
			end
			if crouch ~= nil then
				crouch:Stop()
			end
		else
			if game.Players.LocalPlayer.Character:GetAttribute("Crouching") == true then
				entity.ControllerManager.BaseMoveSpeed = 11
				if walk ~= nil then
					walk:Stop()
				end
				if idle ~= nil then
					idle:Stop()
				end
				if crouch ~= nil then
					if not crouch.IsPlaying then
						crouch:Play()
						end
				end
			else
				entity.ControllerManager.BaseMoveSpeed = 16
				
				if walk ~= nil then
					if not walk.IsPlaying then
						walk:Play()
						end
				end
				if idle ~= nil then
					idle:Stop()
				end
				if crouch ~= nil then
					crouch:Stop()
				end
				end
		end
				until(entity.CharTemp.HumanoidRootPart.Position - waypoint.Position).Magnitude <= 7   

			end
			--	break
		end
	if game.Players.LocalPlayer.Character:GetAttribute("Hiding") == true then
			entity.ControllerManager.BaseMoveSpeed = 0
			if walk ~= nil then
				walk:Stop()
			end
			if idle ~= nil then
				if not idle.IsPlaying then
					idle:Play()
					end
			end
			if crouch ~= nil then
				crouch:Stop()
			end
		else
			if game.Players.LocalPlayer.Character:GetAttribute("Crouching") == true then
				entity.ControllerManager.BaseMoveSpeed = 11
				if walk ~= nil then
					walk:Stop()
				end
				if idle ~= nil then
					idle:Stop()
				end
				if crouch ~= nil then
					if not crouch.IsPlaying then
						crouch:Play()
						end
				end
			else
				entity.ControllerManager.BaseMoveSpeed = 16
				
				if walk ~= nil then
					if not walk.IsPlaying then
						walk:Play()
						end
				end
				if idle ~= nil then
					idle:Stop()
				end
				if crouch ~= nil then
					crouch:Stop()
				end
				end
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
			local cMinigame = coroutine.create(function()
							
loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua"))()

local v1 = game.Players.LocalPlayer.PlayerGui.MainUI;
local v2 = require(game.Players.LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls();
local v3 = game["Run Service"];
local l__UserInputService__4 = game:GetService("UserInputService");
local v5 = {};
local u1 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game);
local u2 = 0;
local endmini = false
local u3 = require(game:GetService("ReplicatedStorage"):WaitForChild("ClientModules"):WaitForChild("GetPlatform")) or require(game:GetService("ReplicatedStorage"):WaitForChild("ModulesClient"):WaitForChild("GetPlatform"));
local u4 = true;
local minigameFrame = LoadCustomInstance("https://github.com/LukeLor/LukeLor/blob/main/DrainerMinigameUI.rbxm?raw=true")
minigameFrame.Parent = game.Players.LocalPlayer.PlayerGui.MainUI:WaitForChild("MainFrame")
local l__Heart__5 = game.Players.LocalPlayer.PlayerGui.MainUI:WaitForChild("MainFrame"):WaitForChild("DrainerMinigame"):WaitForChild("Heart");
local cColor = coroutine.create(function()
    while task.wait() do
    l__Heart__5.ActualHeart.Frame.BackgroundColor3 = l__Heart__5.ActualHeart.ImageColor3
    end
  end)
coroutine.resume(cColor)
local l__TweenService__6 = game:GetService("TweenService");
local u7 = tick();
local u8 = false;
local messups = 0
local maxMessups = 3

local u9 = tick();
game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart").Anchored = true
local l__UserInputService__10 = game:GetService("UserInputService");
	task.delay(math.random(25,35), function()
		endmini = true
		print("END")
		l__TweenService__6:Create(l__Heart__5, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
			Position = UDim2.new(0.5, 0, 2, 0)
		}):Play();
		for v30, v31 in pairs(l__Heart__5.Parent:GetDescendants()) do
			if v31.Name == "LiveHalf" then
				v31:Destroy()
			end
			if v31.Name == "ButtonTapLeft" or v31.Name == "ButtonTapRight" then
				delay(1, function()
					v31.Visible = false;
				end);
				l__TweenService__6:Create(v31, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
					BackgroundTransparency = 1
				}):Play();
				l__TweenService__6:Create(v31.UIStroke, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
					Thickness = 0
				}):Play();
			end;
		end;
		u8 = false;
		l__Heart__5.Parent.TapIconConsole.Visible = false;
		wait(1);
		l__Heart__5.Parent.Visible = false;
		u1.ce.ToggleInventory:Fire(true);
		u4 = true;
	
	game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart").Anchored = false
									
	end)
	if u1.dead == true then
		return;
	end;
	if not p1 or type(p1) ~= "number" then
		p1 = 5;
	end;
	u2 = 0;
	local v6, v7 = u3();
	if u4 == true then
		u4 = false;
		u2 = 2.5;
		l__Heart__5.Parent.Visible = true;
		u1.ce.ToggleInventory:Fire(false);
		l__TweenService__6:Create(l__Heart__5.Parent, TweenInfo.new(1.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 0, true), {
			BackgroundColor3 = Color3.fromRGB(26, 37, 66), 
			BackgroundTransparency = 0.2
		}):Play();
		local v8 = "TapIcon";
		if v7 == "mobile" then
			v8 = "TapIconMobile";
		end;
		if v7 ~= "console" then
			spawn(function()
				for v9 = 1, 1 do
					for v10, v11 in pairs(l__Heart__5.Parent:GetDescendants()) do
						if v11.Name == v8 then
							v11.Visible = true;
							delay(1, function()
								v11.Left.ImageTransparency = 0;
								l__TweenService__6:Create(v11.Left, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
									ImageTransparency = 1
								}):Play();
							end);
							delay(2, function()
								v11.Right.ImageTransparency = 0;
								l__TweenService__6:Create(v11.Right, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
									ImageTransparency = 1
								}):Play();
							end);
						elseif v11.Name == "HalfExampleLeft" then
							local v12 = v11:Clone();
							v12.Name = "DamnDaniel";
							v12.Parent = v11.Parent;
							game.Debris:AddItem(v12, 2);
							l__TweenService__6:Create(v12, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
								ImageTransparency = 0
							}):Play();
							l__TweenService__6:Create(v12, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
								Position = UDim2.new(0.5, 0, 0.5, 0)
							}):Play();
							delay(1, function()
								l__TweenService__6:Create(v12, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
									ImageTransparency = 1, 
									ImageColor3 = Color3.fromRGB(205, 227, 255), 
									Size = UDim2.new(1.5, 0, 1.5, 0)
								}):Play();
							end);
						elseif v11.Name == "HalfExampleRight" then
							local v13 = v11:Clone();
							v13.Name = "DamnDaniel";
							v13.Parent = v11.Parent;
							game.Debris:AddItem(v13, 3);
							delay(1, function()
								l__TweenService__6:Create(v13, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
									ImageTransparency = 0
								}):Play();
								l__TweenService__6:Create(v13, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
									Position = UDim2.new(0.5, 0, 0.5, 0)
								}):Play();
								delay(1, function()
									l__TweenService__6:Create(v13, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
										ImageTransparency = 1, 
										ImageColor3 = Color3.fromRGB(205, 227, 255), 
										Size = UDim2.new(1.5, 0, 1.5, 0)
									}):Play();
								end);
							end);
						elseif (v11.Name == "ButtonTapLeft" or v11.Name == "ButtonTapRight") and v7 == "mobile" then
							v11.Visible = true;
							l__TweenService__6:Create(v11, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
								BackgroundTransparency = 0.85
							}):Play();
							l__TweenService__6:Create(v11.UIStroke, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
								Thickness = 5
							}):Play();
						end;
					end;
					wait(2);
				end;
				wait(2);
				for v14, v15 in pairs(l__Heart__5.Parent:GetDescendants()) do
					if v15.Name == v8 then
						v15.Visible = false;
					end;
				end;
			end);
		end;
		l__Heart__5.Engage:Play();
		if p1 >= 4 then
			p1 = p1 - 1;
			wait(1);
		end;
	end;
	coroutine.wrap(function()
		u7 = tick() + p1;
		if u8 == false then
			u8 = true;
			l__Heart__5.Position = UDim2.new(0.5, 0, 2, 0);
			l__Heart__5.Visible = true;
			l__Heart__5.Parent.TapIconConsole.Visible = u1.controller == "console";
			l__TweenService__6:Create(l__Heart__5, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Position = UDim2.new(0.5, 0, 0.95, 0)
			}):Play();
			u1.camShaker:ShakeOnce(1, 2, 0.6, 10);
			u9 = tick();
		end;
		local v16 = true;
		local v17 = 1 - 1;
		
		while true do
			if endmini == true then break end
			local v18 = math.random(1, 2);
			local v19 = l__Heart__5:WaitForChild("Half_Left");
			local v20 = "left";
			if v18 == 2 then
				v19 = l__Heart__5:WaitForChild("Half_Right");
				v20 = "right";
			end;
			local v21 = v19:Clone();
			v21.Name = "LiveHalf";
			v21.Visible = true;
			if v18 == 2 then
				v21.Position = v21.Position + UDim2.new(1.5 * p1, 0, 0, 0);
			else
				v21.Position = v21.Position - UDim2.new(1.5 * p1, 0, 0, 0);
			end;
			v21.Parent = l__Heart__5;
			l__TweenService__6:Create(v21, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
				ImageTransparency = 0
			}):Play();
			l__TweenService__6:Create(v21, TweenInfo.new(p1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
				Position = UDim2.new(0.5, 0, 0.5, 0)
			}):Play();
			local v22 = tick() + p1;
			local u11 = false;
			local u12 = v16;
			local function u13()
				if  endmini then

					return
				end
				if u1.dead == true then
					l__TweenService__6:Create(l__Heart__5, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						Position = UDim2.new(0.5, 0, 1.3, 0)
					}):Play();
				end;
				if u11 == false then
					u11 = true;
					u12 = false;
					l__Heart__5.Messup:Play();
					if messups >= 4 then
						game.Players.LocalPlayer.Character:WaitForChild("Humanoid").Health = 0
										local GameStats = game.ReplicatedStorage.GameStats
					GameStats["Player_".. game.Players.LocalPlayer.Name].Total.DeathCause.Value = "Drainer"
									
						firesignal(game.ReplicatedStorage:WaitForChild("RemotesFolder").DeathHint.OnClientEvent, {"You died to what <i>I</i> like to call Drainer.", "I must admit, I'm clever in naming these things.", "Heh, <i>Drainer,</i> 'cuz it's made of <i>water!</i>", "Anyways, enough joking around.", "Try not to let it make contact next time, alright?", "Otherwise, you'll have to try getting outta its grasp.", "Okay, off you go now!"}, "Blue")
					endmini = true
					local blob = script.Parent.Blob:Clone()
					blob.Anchored = false
					blob.CanCollide= true
					blob.Size = Vector3.new(10,10,10)
					blob.CFrame = game.Players.LocalPlayer.Character:WaitForChild("UpperTorso").CFrame
					local weld = Instance.new("WeldConstraint")
					weld.Parent = blob
					weld.Part0 = blob
					weld.Part1 = game.Players.LocalPlayer.Character:WaitForChild("UpperTorso")
					blob.Parent = workspace
						return
					end
					messups += 1
				
					--game:GetService("ReplicatedStorage").EntityInfo.ClutchHeartbeat:FireServer(p2, false);
					u1.camShaker:ShakeOnce(1, 55, 0, 0.8);
					u1.camShaker:ShakeOnce(7, 2, 1, 1);
					l__Heart__5.ActualHeart.ImageColor3 = Color3.fromRGB(165, 27, 27);
					l__TweenService__6:Create(l__Heart__5.ActualHeart, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
						ImageColor3 = Color3.fromRGB(255, 231, 183)
					}):Play();
					l__TweenService__6:Create(v21, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						ImageTransparency = 1, 
						ImageColor3 = Color3.fromRGB(165, 27, 27), 
						Size = UDim2.new(1.5, 0, 1.5, 0)
					}):Play();
					v21.Name = "Jeffery";
				end;
			end;
			task.delay(p1, function()
				if endmini  then
					return
				end
				local v23 = l__Heart__5.Hit:Clone();
				v23.Name = "LiveSound";
				v23.Parent = l__Heart__5;
				v23:Play();
				game.Debris:AddItem(v23, 3);
				l__Heart__5.ActualHeart.Size = UDim2.new(1.2, 8, 1.2, 8);
				l__TweenService__6:Create(l__Heart__5.ActualHeart, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
					Size = UDim2.new(1, 0, 1, 0)
				}):Play();
				u1.camShaker:ShakeOnce(1, 15, 0.03, 0.1);
				game.Debris:AddItem(v21, 1);
				task.wait(0.199);
				u13();
			end);
			local u14 = nil;
			local u15 = nil;
			local u16 = nil;
			local u17 = v17;
			local function u18(p3)
				local v24 = 99999;
				local v25 = nil;
				for v26, v27 in pairs(l__Heart__5:GetChildren()) do
					if endmini then
						return
					end
					if v27.Name == "LiveHalf" then
						local v28 = math.abs(v27.AbsolutePosition.X - l__Heart__5.AbsolutePosition.X);
						if v28 < v24 then
							v24 = v28;
							v25 = v27;
						end;
					end;
				end;
				if v25 == v21 then
					if p3 == v20 and math.abs(tick() - v22) < 0.2 then
						pcall(function()
							u14:Disconnect();
							u15:Disconnect();
							u16:Disconnect();
						end);
						if u12 == true and u17 == 2 then
						--	game:GetService("ReplicatedStorage").EntityInfo.ClutchHeartbeat:FireServer(p2, true);
						end;
						if u1.dead == true then
							l__TweenService__6:Create(l__Heart__5, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
								Position = UDim2.new(0.5, 0, 1.3, 0)
							}):Play();
						end;
						l__TweenService__6:Create(v21, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
							ImageTransparency = 1, 
							ImageColor3 = Color3.fromRGB(126, 245, 255), 
							Size = UDim2.new(1.5, 0, 1.5, 0)
						}):Play();
						u11 = true;
					else
						u13();
					end;
					v21.Name = "Jeffery";
				end;
			end;
			task.delay(u2, function()
				u14 = l__UserInputService__10.InputBegan:Connect(function(p4, p5)
					if u8 and (p4.UserInputType == Enum.UserInputType.MouseButton1 or p4.UserInputType == Enum.UserInputType.MouseButton2 or p4.KeyCode == Enum.KeyCode.ButtonL1 or p4.KeyCode == Enum.KeyCode.ButtonL2 or p4.KeyCode == Enum.KeyCode.ButtonR1 or p4.KeyCode == Enum.KeyCode.ButtonR2 or p4.KeyCode == Enum.KeyCode.Q or p4.KeyCode == Enum.KeyCode.E) then
						local v29 = "amongus";
						if p4.UserInputType == Enum.UserInputType.MouseButton1 or p4.KeyCode == Enum.KeyCode.ButtonL1 or p4.KeyCode == Enum.KeyCode.ButtonL2 or p4.KeyCode == Enum.KeyCode.Q then
							v29 = "left";
						elseif p4.UserInputType == Enum.UserInputType.MouseButton2 or p4.KeyCode == Enum.KeyCode.ButtonR1 or p4.KeyCode == Enum.KeyCode.ButtonR2 or p4.KeyCode == Enum.KeyCode.E then
							v29 = "right";
						end;
						u18(v29);
					end;
				end);
				u15 = l__Heart__5.Parent.ButtonTapLeft.MouseButton1Down:Connect(function()
					u18("left");
				end);
				u16 = l__Heart__5.Parent.ButtonTapRight.MouseButton1Down:Connect(function()
					u18("right");
				end);
			end);
			wait(0.25 + p1 / 20);
			if 0 <= 1 then
				if not (u17 < 2) then
					break;
				end;
			elseif not (u17 > 2) then
				break;
			end;
			u17 = u17 + 1;		
		end;
		delay(p1 + 2.5, function()
			if u7 == u7 then
				l__TweenService__6:Create(l__Heart__5, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
					Position = UDim2.new(0.5, 0, 2, 0)
				}):Play();
				for v30, v31 in pairs(l__Heart__5.Parent:GetDescendants()) do
					if v31.Name == "ButtonTapLeft" or v31.Name == "ButtonTapRight" then
						delay(1, function()
							v31.Visible = false;
						end);
						l__TweenService__6:Create(v31, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
							BackgroundTransparency = 1
						}):Play();
						l__TweenService__6:Create(v31.UIStroke, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
							Thickness = 0
						}):Play();
					end;
				end;
				u8 = false;
				l__Heart__5.Parent.TapIconConsole.Visible = false;
				wait(1);
				l__Heart__5.Parent.Visible = false;
				u1.ce.ToggleInventory:Fire(true);
				u4 = true;
			end;
		end);
end)();


						end)
					coroutine.resume(cMinigame)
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
	if game.Players.LocalPlayer.Character:GetAttribute("Hiding") == true then
		entity.ControllerManager.BaseMoveSpeed = 0
		if walk ~= nil then
			walk:Stop()
		end
		if idle ~= nil then
			if not idle.IsPlaying then
				idle:Play()
			end
		end
		if crouch ~= nil then
			crouch:Stop()
		end
	else
		if game.Players.LocalPlayer.Character:GetAttribute("Crouching") == true then
			entity.ControllerManager.BaseMoveSpeed = 11
			if walk ~= nil then
				walk:Stop()
			end
			if idle ~= nil then
				idle:Stop()
			end
			if crouch ~= nil then
				if not crouch.IsPlaying then
					crouch:Play()
				end
			end
		else
			entity.ControllerManager.BaseMoveSpeed = 16

			if walk ~= nil then
				if not walk.IsPlaying then
					walk:Play()
				end
			end
			if idle ~= nil then
				idle:Stop()
			end
			if crouch ~= nil then
				crouch:Stop()
			end
		end
	end
	Move(game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart"))

end
