-- Client runner for the CCL Animate, the Animate script the CCL (Character Controller Library) / AbilityManager provides (dual-mode). It drives only the LocalPlayer's own character. It enables prediction
-- on the Animator + Humanoid so that under Server Authority the animation state is Predicted; the Animate module's dual-mode
-- gate then lets the owning client always drive its own character (under Client Authority it simply drives locally).
--
-- Synced from this repository it is a LocalScript (a .local.luau file), which runs only in the LocalPlayer's own character. The
-- engine copies this source into a Script with RunContext Client, which runs for
-- every character that replicates to this client and can run before Player.Character is this one. So it waits for the
-- LocalPlayer's Character to become this character rather than checking once, and does nothing for another player's.
--
-- SetPredictionMode is pcall-guarded: it can throw when Server Authority isn't possible for the build.
-- workspace.AuthorityMode is NOT read here (that property is RobloxScript-gated).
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
