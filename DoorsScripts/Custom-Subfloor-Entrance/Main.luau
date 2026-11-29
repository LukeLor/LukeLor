local subfloorCutscene = {}

loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua"))()

subfloorCutscene.MakeCutscene = function(doorModel, LightColor, VoidColor)
	local environmentModel = LoadCustomInstance("https://github.com/LukeLor/LukeLor/blob/main/SubfloorEntranceRemake.rbxm?raw=true")
	environmentModel.Parent = workspace
	local lightUi = Instance.new("ScreenGui")
	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(5,5)
	frame.Position = UDim2.fromScale(0,-1)
	frame.BackgroundColor3 = Color3.new(1,1,1)
	frame.BorderSizePixel = 0
	frame.Parent = lightUi
	frame.BackgroundTransparency = 1
	lightUi.Name = "CustomSubfloorSceneFlash"
	lightUi.Parent = game.Players.LocalPlayer.PlayerGui
	environmentModel:PivotTo(workspace:WaitForChild(game.Players.LocalPlayer.Name):WaitForChild("HumanoidRootPart").CFrame + Vector3.new(0,300,0))

	local camFold = environmentModel.SubfloorEntryCam



	local Cam = workspace.CurrentCamera
	local oldSubject = ( Cam.CameraSubject.Name ~= "LockOn" and Cam.CameraSubject) or ( Cam.CameraSubject.Name == "LockOn" and game.Players.LocalPlayer.Character:WaitForChild("Humanoid"))
	local oldCamType = Cam.CameraType
	local Pos1 = camFold.FarCam
	local Pos2 = camFold.MidCam
	local Pos3 = camFold.CloseCam
	local TS = game:GetService("TweenService")
	local Gavity = workspace.Gravity
	local hasDoorFrame = true
	local lightColor = (LightColor ~= nil and LightColor) or Color3.fromRGB(255, 190, 61)
	local voidColor = (VoidColor ~= nil and VoidColor) or Color3.fromRGB(218, 138, 85)

	if hasDoorFrame ~= true then
		environmentModel.Environment.DoorFrame:Destroy()
	end
	for _, light in environmentModel.Environment:GetDescendants() do
		if light:IsA("PointLight") or light:IsA("SpotLight") or light:IsA("SurfaceLight")  then
			light.Color = lightColor
		end
	end
	local lockCam = false
	local maingame = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)

	local lock = coroutine.create(function()
		while task.wait() do
			if lockCam == true then
			Cam.CameraSubject = environmentModel.SubfloorEntryCam.LockOn
				Cam.CameraType = Enum.CameraType.Scriptable
				Cam.CFrame = environmentModel.SubfloorEntryCam.LockOn.CFrame
				print(Cam.CFrame)
			end
			if lockCam == "done" then
				break
			end
		end
	end)
	--coroutine.resume(lock)
	Cam = maingame.cam
	environmentModel.SubfloorEntryCam.LockOn.CFrame = Pos1.CFrame
	environmentModel.Environment.Void.Color = voidColor
	Cam.CameraType = Enum.CameraType.Scriptable
	Cam.CameraSubject = Pos1
	Cam.CFrame = Pos1.CFrame
	

	workspace.Gravity = 25

	local DoorModel =  game.ReplicatedStorage.Misc:FindFirstChild("CinematicYellowDoorDefault"):Clone() or LoadCustomInstance("https://github.com/LukeLor/LukeLor/blob/main/BackdoorsDoorNoFrame.rbxm?raw=true")
		if  doorModel then
		DoorModel = doorModel
	end
	DoorModel.Parent = workspace
	if DoorModel.PrimaryPart == nil then
		warn("Can't Pivot Door. Make sure to set PrimaryPart, or cutscene will not work.")
		return
	end
	
	maingame.stopcam = true;
	maingame.freemouse = true;
	--maingame.hideplayers = -1;

	DoorModel:PivotTo(environmentModel.Environment.Pivot.CFrame)

	maingame.camlock = environmentModel.SubfloorEntryCam.LockOn.Position
	local shake = maingame.camShaker
	lockCam = true
	Cam = maingame.cam
	local ogFOV = maingame.fovtarget
	print(ogFOV)
	
	--environmentModel.SubfloorEntryCam.LockOn
	local v15 = tick() + 2.5
	local l_TweenService_0 = game:GetService("TweenService");
	maingame.update()
	shake:ShakeOnce(15,1,0,4)
	local l_FieldOfView_0 =Cam.FieldOfView
	for _ = 1, 100000 do
		local v26 = (3 - math.abs(tick() - v15)) / 3;
		local l_l_TweenService_0_Value_6 = l_TweenService_0:GetValue(v26, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
		if tick() <= v15 then
			Cam.CFrame = Pos1.CFrame:Lerp(Pos2.CFrame, l_l_TweenService_0_Value_6) * maingame.csgo;
			Cam.FieldOfView = l_FieldOfView_0 + (maingame.fovspring - l_FieldOfView_0) * l_l_TweenService_0_Value_6;

			task.wait();
		else
			break;
		end;
	end;
	
	local Tween1 = TS:Create(Cam, TweenInfo.new(4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {CFrame = Pos2.CFrame})
	--Tween1:Play()

	--task.wait(2.5)
	for _, part in DoorModel:GetDescendants() do
		if part:IsA("BasePart") then
			part.Anchored = false
			part.CanCollide = false
			part.AssemblyLinearVelocity = Vector3.new(0,math.random(-35,0),0)
			part.AssemblyAngularVelocity = Vector3.new(math.random(-12,12),math.random(-1,1),math.random(-12,12))

		end
		if part:IsA("Weld") or part:IsA("ManualWeld") or part:IsA("WeldConstraint") then
			part:Destroy()
		end
	end
	l_TweenService_0:Create(maingame.cam, TweenInfo.new(2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
		FieldOfView = 90
	}):Play();
	shake:ShakeOnce(1,1,0,0.1)

	local Tween2 = TS:Create(Cam, TweenInfo.new(3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {CFrame = Pos3.CFrame})
	shake:ShakeOnce(20,1,0,3)
	local v26 = tick() + 3;
	task.delay(2, function()
		l_TweenService_0:Create(maingame.cam, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
		FieldOfView = 60
		}):Play();
		task.wait(0.7)
		l_TweenService_0:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
			BackgroundTransparency = 0
		}):Play();
	end)
	for _ = 1, 100000 do
		local v28 = (3 - math.abs(tick() - v26)) / 3;
		local l_l_TweenService_0_Value_1 = l_TweenService_0:GetValue(v28, Enum.EasingStyle.Back, Enum.EasingDirection.In);
		if tick() <= v26 then
		Cam.CFrame = Pos2.CFrame:Lerp(Pos3.CFrame, l_l_TweenService_0_Value_1) * maingame.csgo;
			Cam.FieldOfView = l_FieldOfView_0 + (maingame.fovspring - l_FieldOfView_0) * l_l_TweenService_0_Value_1;

			task.wait();
		else
			break;
		end;
	end;
	
	print(ogFOV, maingame.targetfov)
	maingame.targetfov = ogFOV
	--Tween2:Play()
	print("ee")
	print("New",ogFOV, maingame.targetfov)
--	task.wait(3)
	shake:ShakeOnce(15,1,0,5)
	task.delay(0, function()
	l_TweenService_0:Create(frame, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
		BackgroundTransparency = 1
	}):Play();
	end)
	DoorModel:Destroy()
	Cam.CameraType = oldCamType
	workspace.Gravity = Gavity
	Cam.CameraSubject = oldSubject
	lockCam = "done"
	maingame.stopcam = false
	maingame.freemouse = false
	maingame.camlock = nil
	--maingame.hideplayers = 0;
	task.wait(2)
lightUi:Destroy()
	environmentModel:Destroy()
	
end

return subfloorCutscene
