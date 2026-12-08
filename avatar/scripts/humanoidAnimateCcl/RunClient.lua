-- Starts Animate for the local player's own character. It turns on prediction for the Animator and Humanoid, so under
-- Server Authority the client predicts its own animation; under Client Authority the client drives it locally. This
-- script can run for every character that replicates to the client, and before Player.Character is set, so it waits
-- until the LocalPlayer's Character is this character and does nothing for another player's.
--
-- SetPredictionMode is pcall-guarded: it can throw when Server Authority isn't available.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local character = script.Parent.Parent -- the Animate module's parent = the character
local localPlayer = Players.LocalPlayer

local function run()
	local humanoid = character:WaitForChild("Humanoid")
	local animator = humanoid:WaitForChild("Animator")
	pcall(function()
		RunService:SetPredictionMode(animator, Enum.PredictionMode.On)
		RunService:SetPredictionMode(humanoid, Enum.PredictionMode.On)
	end)
	require(script.Parent).setupAnimation(character)
end

if localPlayer then
	if localPlayer.Character == character then
		run()
	else
		local connection
		connection = localPlayer:GetPropertyChangedSignal("Character"):Connect(function()
			if localPlayer.Character == character then
				connection:Disconnect()
				run()
			end
		end)
		-- Another player's character never becomes ours, and a respawn replaces this one.
		character.Destroying:Once(function()
			connection:Disconnect()
		end)
	end
end
