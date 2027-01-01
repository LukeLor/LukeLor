print("Bg time!!!")
local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local Camera = workspace.CurrentCamera
local DeathName = "DeathBackgroundBlue"
loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua"))()
local remotesfolder = game.ReplicatedStorage:WaitForChild("RemotesFolder")
local backgroundColor = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 255, 150)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 150, 255))
})

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local MainUI = PlayerGui:WaitForChild("MainUI")
local Death = MainUI:WaitForChild("Death")
local HelpfulDialogue = Death:WaitForChild("HelpfulDialog")
local MainGame = MainUI:WaitForChild("Initiator"):WaitForChild("Main_Game")
local Health = MainGame:WaitForChild("Health")
local Music = Health:WaitForChild("Music")

function GetGitSound(GithubSnd, SoundName)
    local url = GithubSnd
    if not isfile(SoundName..".mp3") then
	    writefile(SoundName..".mp3", game:HttpGet(url))
	end
	return (getcustomasset or getsynasset)(SoundName..".mp3")
end

function CustomSound(soundLink, vol, sndName)
    local sound = Instance.new("Sound")
    sound.SoundId = GetGitSound(soundLink, sndName)
    sound.Parent = Music
    sound.Name = "Isolated"
    sound.Volume = vol or 0.5
    --sound:Play()
	return sound
end
local shouldDetect = true
print("Waiting for plr to die")
task.wait(1.5)
--Camera.ChildAdded:Connect(function(Child)
    if not Camera:FindFirstChild(DeathName) then return end
    if shouldDetect==false then return end
  --[[  for _, Asset in Music:GetChildren() do
        if Asset:IsA("Sound") then
            Asset:Destroy()
        end
    end]]
		print("go, Go, GO!! (Death)")
		MainGame = require(MainGame)
		--FOV Stuff
		if MainGame.fovtarget then
			local ogFov = MainGame.fovtarget
			task.wait(0.1)
		MainGame.fovtarget = MainGame.fovtarget + 30
			local value = Instance.new("NumberValue")
value.Parent = workspace
			value.Value= fovtarget
		game:GetService("TweenService"):Create(value, TweenInfo.new(5),{Value=ogFov}):Play()
			local c = coroutine.create(function()
					while task.wait() do
					MainGame.fovtarget = value.Value
					end
				end)
			local cRun = coroutine.create(function()
					
			coroutine.resume(c)
					task.wait(5)
					coroutine.close(c)
					task.wait(1)
					value:Destroy()
				end)
			coroutine.resume(cRun)
			end
		print("Main stuff, settle on FOV")
local Main = Child:WaitForChild("MainPart")
local CharAtt = Main:WaitForChild("CharAttach")
local CharAttBelow = Main:WaitForChild("CharAttachBelow")
local CamAtt = Main:WaitForChild("CamAttach")
CharAtt.Position = CharAtt.Position + Vector3.new(0.521, 5.681, 2.420)
	CamAtt.Orientation = CamAtt.Orientation - Vector3.new(0, 40.234,0) -- X is 14.522
	CamAtt.Position = CamAtt.Position - Vector3.new(13.938, -1.928, 0.628)
	--CamAtt.CFrame = CFrame.new(CamAtt.Position, Child.Lights.BigLight.Position).Rotation
	wait(0.1)
	CharAttBelow.Position = CharAtt.Position


--local d_anim = "rbxassetid://107897966884951"
--Child.CharAnim.AnimationId = d_anim
    local Lights = Child:WaitForChild("Lights")
    local Fog = Child:WaitForChild("FogAndSmaller")
    local Water = Child:WaitForChild("Water")


    for _, Light in Lights:GetDescendants() do
        if Light:IsA("SpotLight") then
            Light.Color = Color3.fromRGB(150, 255, 150)
        end
        if Light:IsA("ParticleEmitter") then
            Light.Color = backgroundColor
        end
    end

    for _, FogL in Fog:GetChildren() do
        FogL.Color = backgroundColor
    end

    for _, WaterL in Water:GetChildren() do
        WaterL.Color = backgroundColor
    end

    local BigLight = Lights:FindFirstChild("BigLight")
    if BigLight then
        local Attachment = BigLight:FindFirstChild("Attachment")
        if Attachment then
            local Moon = Attachment:FindFirstChild("Moon")
            if Moon then
               	Moon.Texture = "rbxassetid://108114349730544"
				Moon.LightEmission = 0.5
				Moon.Brightness = 0.5
				Moon.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1,1,1)),ColorSequenceKeypoint.new(1, Color3.new(1,1,1))})
			
            end
        end
    end

   local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0,Color3.fromHex("69ff69")),
		ColorSequenceKeypoint.new(0.402,Color3.fromHex("85ffb8")),
		ColorSequenceKeypoint.new(0.696,Color3.fromHex("4cb7ff")),
		ColorSequenceKeypoint.new(1,Color3.fromHex("63d5ff"))}
)

	HelpfulDialogue.TextColor3 = Color3.fromRGB(255, 255, 255)
	
	
	gradient.Parent = HelpfulDialogue
	gradient.Rotation = 45
		HelpfulDialogue.RichText = true
local LightOST = CustomSound("https://github.com/LukeLor/LukeLor/blob/main/IsolatedLightDeathLoopNew.mp3?raw=true", 1, "Isolated")--NewIsolatedLightDeath
local LightOSTEnd = CustomSound("https://github.com/LukeLor/LukeLor/blob/main/IsolatedLightDeathEnd.mp3?raw=true", 1, "End")
LightOSTEnd.Parent = LightOST
		Music.Blue.PlaybackSpeed = 0.8
		Music.Blue.End.PlaybackSpeed = 0.8
		Music.Blue.SoundId = LightOST.SoundId
		Music.Blue.Looped = true
		Music.Blue.End.SoundId = LightOSTEnd.SoundId
	while task.wait() do
		if Music.Blue.Playing == false then
			Music.Blue.End.TimePosition = 0
			Music.Blue.End.Volume= 1
			Music.Blue.End:Play()
			print("Music Ended")
			--task.wait(5)
			game:GetService("TweenService"):Create(Music.Blue.End, TweenInfo.new(7), {Volume = 0}):Play()
			print("tween")
			shouldDetect = false
			break
		end
	end
			--CustomSound("https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/LLMuffledNew.mp3", 1, "Little_DeathHint")

--end)
