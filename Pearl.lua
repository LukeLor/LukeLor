loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua"))();
local pearl = LoadCustomInstance("https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/PearlModelNew.rbxm")
pearl.Parent = workspace
local despawning = false
local hardDespawn = false
function VisualizeNodes(room)
	local pfs = game:GetService("PathfindingService")
	local startPosition = room:WaitForChild("RoomEntrance").Position
	local goalPosition = room:WaitForChild("RoomExit").Position
	local path = pfs:CreatePath()
	path:ComputeAsync(startPosition, goalPosition)
	local generatednodes= {}
	local spart = Instance.new("Part")
	spart.Position = startPosition
	spart.Size= Vector3.new(1,1,1)
	spart.Parent = room
	spart.Anchored = true
	spart.CanCollide = false
	spart.Transparency = 1
	generatednodes[1] = spart
	local epart = Instance.new("Part")
	epart.Position = goalPosition
	epart.Size= Vector3.new(1,1,1)
	epart.Parent = room
	epart.Anchored = true
	epart.CanCollide = false
	epart.Transparency = 1
	generatednodes[2] = epart
	if #path:GetWaypoints() > 0 then
		for _, wpt in path:GetWaypoints() do
			local part = Instance.new("Part")
			part.Position = wpt.Position + Vector3.new(0,6,0)
			part.Size= Vector3.new(1,1,1)
			part.Parent = room
			part.Anchored = true
			part.CanCollide = false
			part.Transparency = 1
			generatednodes[#generatednodes +1] = part
		end
	else
		warn("Couldn't find any nodes. Start -- End is too obstructed making pathfind not work.")
	end
	if #generatednodes == 2 then
		warn("2 nodes have been found, most likely the Start and End of room.")
	else
		print("Found 2+ nodes!")
	end
	return generatednodes
end
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local Assets = {
LoadCustomInstance("https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/OutOfOrderRepentance.rbxm"),
}
local Modules = {
	Module_Events = require(ReplicatedStorage.ModulesClient.Module_Events :: ModuleScript),
	Main_Game = require(PlayerGui.MainUI.Initiator.Main_Game :: ModuleScript)
}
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
	despawning = true
	hardDespawn = true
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

	task.delay(0, function()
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
		print("HIIII1")
	end)

	-- Actions
	print(resist)
	--if resist == false then
		task.delay(2,function()
		print("Waited")
		TweenService:Create(entityPart, TweenInfo.new(3, Enum.EasingStyle.Back, Enum.EasingDirection.In), { CFrame = repentance.Entity.CFrame - Vector3.new(0, 25, 0) }):Play()
print("Hereeee")
		for _, v in next, model:GetDescendants() do
			if
				v:IsA("Sound")
				and not v:GetAttribute("VolumeIgnore")
			then
				TweenService:Create(v, TweenInfo.new(3, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Volume = 0 }):Play()
			end
		end
print("HIIII2")
		task.wait(4.75)
	
	--end
end)
	-- Crucifix explode
	task.delay(6.75, function()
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
		model.Parent = repentance
		task.delay(5, repentance.Destroy, repentance)
		end)
end
local character = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()

local function PlayerHasOut(itemTable, checkBackpack )
	for indNum, item in itemTable do 
		local tool = character:FindFirstChild(item)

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
local nodes = VisualizeNodes(workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value])
local cnode = nodes[math.random(1,#nodes)]
pearl:PivotTo(cnode.CFrame+Vector3.new(0,50,0))
game:GetService("TweenService"):Create(pearl.PrimaryPart, TweenInfo.new(4, Enum.EasingStyle.Back, Enum.EasingDirection.InOut), {CFrame = cnode.CFrame}):Play()
task.wait(4)
local PointA =  pearl.PrimaryPart.Position-- + Vector3.new(0,5,0)
local PointB =  (character:WaitForChild("HumanoidRootPart").CFrame + character:WaitForChild("HumanoidRootPart").CFrame.LookVector*20).Position
local Part = pearl.PrimaryPart

local Magnitude = (PointA - PointB).Magnitude
print(Magnitude)
local MidPosition = CFrame.new(PointA, PointB) * CFrame.new(0, 0, -Magnitude) * CFrame.new(Vector3.new(-math.random(Magnitude / 2),-math.random(Magnitude / 2),-math.random(Magnitude / 2)),Vector3.new(-math.random(Magnitude / 2),-math.random(Magnitude / 2),-math.random(Magnitude / 2))).Position

local function Lerp(a, b, c)
	return a + (b - a) * c
end

local function QuadBezier (StartPosition, MidPosition, EndPosition, Offset)
	local L1 = Lerp(StartPosition, MidPosition, Offset)
	local L2 = Lerp(MidPosition, EndPosition, Offset)
	local QuadBezier = Lerp(L1, L2, Offset)

	return QuadBezier
end

for Index = 1, 10 do
	local CurrentPosition = QuadBezier(PointA, MidPosition, PointB, Index / 10)

	local PositionTween = game.TweenService:Create(Part, TweenInfo.new(.3), {Position = 
		CurrentPosition})

	PositionTween:Play()
	task.wait(0.1)
--	PositionTween.Completed:Wait()
end
--task.wait(1)
local c = coroutine.create(function()
	while task.wait() do
		if (character:WaitForChild("HumanoidRootPart").Position - pearl.PrimaryPart.Position).Magnitude <= 4.7 then
			character:WaitForChild("Humanoid").Health -= 0.25
		firesignal(game.ReplicatedStorage:WaitForChild("RemotesFolder").DeathHint.OnClientEvent, {"You died to what I call Pearl.", "It's quite a simplistic entity if <i>I</i> say <i>myself.</i>", "All you gotta do is run, or <i>ahem...</i>", "...crucify,", "...Pearl!", "So, yeah.", "Goodluck next time!"}, "Blue")
			game.ReplicatedStorage.GameStats["Player_"..game.Players.LocalPlayer.Name].Total.DeathCause.Value = "Pearl"
				local hasTool, tool = PlayerHasOut({"Crucifix","Isolated Chain"}, false)
			if hasTool and tool and not pearl:GetAttribute("BeingBanished") then
				CrucifixEntity(pearl, tool)
			
				--require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption("Seems like it can't stand what I have. It's not being banished as it should though... maybe something's faulty.","thought")
			end

		end
	end
end)
game.TweenService:Create(pearl.PrimaryPart, TweenInfo.new(3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = pearl.PrimaryPart.Position + Vector3.new(0,5,0)}):Play()
task.wait(2.5)
local destCount = math.random(8,12)
coroutine.resume(c)
local ui = Instance.new("ScreenGui")
ui.Parent = game.Players.LocalPlayer.PlayerGui
ui.Name = "PearlVFX"
local mainframe = Instance.new("Frame")
ui.IgnoreGuiInset = true
mainframe.Parent = ui
mainframe.BackgroundTransparency = 1
mainframe.Size = UDim2.fromScale(1,1)

for i = 1, 10 do
	local frame = game.Players.LocalPlayer.PlayerGui.MainUI.MainFrame.WeirdVignette:Clone()
	frame.Parent = mainframe
	frame.Size = UDim2.fromScale(1.5,3)
	frame.Visible = true
	frame.ImageTransparency = 1
	local randomColor = math.random(1,3)
	frame.ImageColor3 = Color3.fromRGB(255, 255, 255)
	if randomColor == 1 then
		frame.ImageColor3 = Color3.fromRGB(182, 64, 255)
	elseif randomColor == 2 then
		frame.ImageColor3 = Color3.fromRGB(105, 120, 255)
	elseif randomColor == 3 then
		frame.ImageColor3 = Color3.fromRGB(255, 103, 92)
	else
		frame.ImageColor3 = Color3.fromRGB(255, 255, 255)
	end
	local spin = coroutine.create(function()
		while task.wait() do
			if despawning == true then break end
			frame.Rotation += math.random(1,4)
		end
	end)
	game:GetService("TweenService"):Create(frame, TweenInfo.new(2), {ImageTransparency = 0}):Play()

	coroutine.resume(coroutine.create(function()
		coroutine.resume(spin)

	end))
	
end

for i = 0, destCount do
	
 --[[PointA =  pearl.PrimaryPart.Position
 PointB =  (character:WaitForChild("HumanoidRootPart").CFrame - character:WaitForChild("HumanoidRootPart").CFrame.LookVector*10).Position
	local PositionTween = game.TweenService:Create(Part, TweenInfo.new(2, Enum.EasingStyle.Back, Enum.EasingDirection.InOut), {Position = 
		PointB})
	PositionTween:Play()
 MidPosition = CFrame.new(PointA, PointB) * CFrame.new(0, 0, -Magnitude) * CFrame.new(Vector3.new(-math.random(Magnitude / 2),-math.random(Magnitude / 2),-math.random(Magnitude / 2)),Vector3.new(-math.random(Magnitude / 2),-math.random(Magnitude / 2),-math.random(Magnitude / 2))).Position
	task.wait(2)
game.TweenService:Create(pearl.PrimaryPart, TweenInfo.new(3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = pearl.PrimaryPart.Position + Vector3.new(0,5,0)}):Play()
	
		task.wait(2)
	
PointA =  pearl.PrimaryPart.Position
PointB =  (character:WaitForChild("HumanoidRootPart").CFrame + character:WaitForChild("HumanoidRootPart").CFrame.LookVector*10).Position

MidPosition = CFrame.new(PointA, PointB) * CFrame.new(0, 0, -Magnitude) * CFrame.new(Vector3.new(-math.random(Magnitude / 2),-math.random(Magnitude / 2),-math.random(Magnitude / 2)),Vector3.new(-math.random(Magnitude / 2),-math.random(Magnitude / 2),-math.random(Magnitude / 2))).Position
	local PositionTween2 = game.TweenService:Create(Part, TweenInfo.new(2, Enum.EasingStyle.Back, Enum.EasingDirection.InOut), {Position = 
		PointB})
	PositionTween2:Play()
	task.wait(2)]]
	--game.TweenService:Create(pearl.PrimaryPart, TweenInfo.new(3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = pearl.PrimaryPart.Position + Vector3.new(0,5,0)}):Play()
--	task.wait(2)
	 PointA =  pearl.PrimaryPart.Position-- + Vector3.new(0,5,0)
	PointB =  (character:WaitForChild("HumanoidRootPart").CFrame ).Position --+ character:WaitForChild("HumanoidRootPart").CFrame.LookVector*10
	 Magnitude = (PointA - PointB).Magnitude

	MidPosition = CFrame.new(PointA, PointB) * CFrame.new(0, 0, -Magnitude) * CFrame.new(Vector3.new(-math.random(Magnitude / 2,Magnitude / 2),-math.random(Magnitude / 2,Magnitude / 2),-math.random(Magnitude / 2,Magnitude / 2)),Vector3.new(-math.random(Magnitude / 2,Magnitude / 2),-math.random(Magnitude / 2,Magnitude / 2),-math.random(Magnitude / 2,Magnitude / 2))).Position

	for Index = 1, 9 do
		local CurrentPosition = QuadBezier(PointA, MidPosition, PointB, Index / 10)

		local PositionTween = game.TweenService:Create(Part, TweenInfo.new(.1), {Position = 
			CurrentPosition})
		if despawning == true then
			break
		end
		PositionTween:Play()
		task.wait(0.06)
		--	PositionTween.Completed:Wait()
	end
	--game.TweenService:Create(pearl.PrimaryPart, TweenInfo.new(3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = pearl.PrimaryPart.Position + Vector3.new(0,5,0)}):Play()
	--task.wait(2)
	if despawning == true then
		break
	end
	PointA =  pearl.PrimaryPart.Position-- + Vector3.new(0,5,0)
	PointB =  (character:WaitForChild("HumanoidRootPart").CFrame).Position --  - character:WaitForChild("HumanoidRootPart").CFrame.LookVector*10
	Magnitude = (PointA - PointB).Magnitude

	MidPosition = CFrame.new(PointA, PointB) * CFrame.new(0, 0, -Magnitude) * CFrame.new(Vector3.new(-math.random(Magnitude / 2,Magnitude / 2),-math.random(Magnitude / 2,Magnitude / 2),-math.random(Magnitude / 2,Magnitude / 2)),Vector3.new(-math.random(Magnitude / 2,Magnitude / 2),-math.random(Magnitude / 2,Magnitude / 2),-math.random(Magnitude / 2,Magnitude / 2))).Position

	for Index = 1, 9 do
		local CurrentPosition = QuadBezier(PointA, MidPosition, PointB, Index / 10)
		if despawning == true then
			break
		end
		local PositionTween = game.TweenService:Create(Part, TweenInfo.new(.1), {Position = 
			CurrentPosition})

		PositionTween:Play()
		task.wait(0.06)
		--	PositionTween.Completed:Wait()
	end
	if despawning == true then
		break
	end
end
despawning = true
for _, thingy in mainframe:GetChildren() do
	game:GetService("TweenService"):Create(thingy, TweenInfo.new(2), {ImageTransparency = 1}):Play()
end
coroutine.close(c)

PointA =  pearl.PrimaryPart.Position
PointB =  pearl.PrimaryPart.Position + Vector3.new(0,50,0)

if hardDespawn == false then
	game.Debris:AddItem(pearl, 8)
	
end
game.Debris:AddItem(ui, 3)
MidPosition = CFrame.new(PointA, PointB) * CFrame.new(0, 0, -Magnitude) * CFrame.new(Vector3.new(-math.random(Magnitude / 2),-math.random(Magnitude / 2),-math.random(Magnitude / 2)),Vector3.new(-math.random(Magnitude / 2),-math.random(Magnitude / 2),-math.random(Magnitude / 2))).Position
for Index = 1, 10 do
	local CurrentPosition = QuadBezier(PointA, MidPosition, PointB, Index / 10)
	if hardDespawn == true then
		break
	end
	local PositionTween = game.TweenService:Create(Part, TweenInfo.new(1), {Position = 
		CurrentPosition})

	PositionTween:Play()
	task.wait(0.4)
	--	PositionTween.Completed:Wait()

end

