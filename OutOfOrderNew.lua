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
    sound.Name = sndName
    sound.Volume = vol or 0.5
  return sound
end

local LoopM = CustomSound("https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/IsolatedLightDeathLoopNew.mp3", 1, "IsolatedLightDeathLoop")
local EndM = CustomSound("https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/IsolatedLightDeathEnd.mp3", 1, "IsolatedLightDeathEnd")



local ILChaseHappened = false
local ICVal = Instance.new("BoolValue")
ICVal.Parent = game.ReplicatedStorage.GameData
ICVal.Name = "IsolatedLightChaseHappened"
ICVal.Value = false

local floorsToText = {
	["Hotel"] = "The Hotel",
	["Mines"] = "The Mines",
	["Rooms"] = "The Rooms",
	["Backdoor"] = "The Backdoor",
	["Archives"] = "The Archives",
	["Stairwell"] = "The Stairwell",
	["Outdoors"] = "The Outdoors"
}

local floorName = game.ReplicatedStorage.GameData.Floor.Value 
local floorToSay = "this floor"
if floorsToText[floorName] then
	floorToSay = floorsToText[floorName]
else
	floorToSay = "this floor"
end
print("Running \"Out Of Order,\" doing intro lines!")
require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption("Something feels off about "..floorToSay.."...", "thought")
task.wait(5)
require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption("It's probably best if I keep an eye out for anything...","thought")


print("alr, mode stuff roll out.")


local nodeEntities = {
	--"https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/Poltergeist.lua",
	"https://github.com/LukeLor/LukeLor/blob/main/Dasher.lua?raw=true",
	"https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/Poltergeist.lua"
}
local preventNodeSpawns = {
"RushMoving",
"AmbushMoving",
"BashMoving",
"Scribbles",
"A60",
"A120",
"BackdoorRush"
}

local OutOfOrderEntities = {
	"Poltergeist",
	"Dasher",
	"Drainer",
	"Pearl",
	"Isolated Light",
	"The Universal Eye",
	"Stomper"
}

local Character = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()

local drainerChance = 0
local pearlChance = 0


Character:WaitForChild("Humanoid").Died:Connect(function()
		if ILChaseHappened == false then
if table.find(OutOfOrderEntities, tostring(game.ReplicatedStorage.GameStats["Player_"..game.Players.LocalPlayer].Total.DeathCause.Value)) then
loadstring(game:HttpGet("https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/IsolatedLightBg.lua"))()
		end
	end
end)
	
game.ReplicatedStorage.GameData.LatestRoom.GetPropertyChangedSignal("Value"):Connect(function()
		drainerChance += 1
		pearlChance += 0.3
		task.wait(math.random(0,3))
		for _, preventingEntity in preventNodeSpawns do
				if workspace:FindFirstChild(preventingEntity) then
					repeat task.wait(1) print("Entity is waiting to spawn...") until not workspace:FindFirstChild(preventingEntity)
			    end 
		end
	if math.random(2,100) <= drainerChance then
			loadstring(game:HttpGet("https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/DrainerMain.lua"))()
			drainerChance = 0
	end
		if math.random(1,15) <= pearlChance then
			loadstring(game:HttpGet("https://raw.githubusercontent.com/LukeLor/LukeLor/refs/heads/main/Pearl.lua"))()
			pearlChance = 0
		end
if math.random(1,3) == 3 and game.ReplicatedStorage.GameData.LatestRoom.Value < 96 then
				loadstring(game:HttpGet(nodeEntities[math.random(1,#nodeEntities)]))()
	end
end)

