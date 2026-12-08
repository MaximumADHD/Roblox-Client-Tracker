-- Runs in the ad DataModel of Studio's simulated pre-roll ad (the engine's PrerollAdSimulator), which shows while play
-- solo's client joins behind it. It mounts InterstitialAdPlayer with the engine host, as InterstitialAdStarterScript does
-- on mobile, a placeholder ad, and Studio's environment: a placeholder video and no side effects. It fires finished once,
-- with the player's result, when the ad no longer needs the screen. Any script error in this DataModel ends the ad as
-- Failed (the engine listens for them), so it does nothing else.
local CorePackages = game:GetService("CorePackages")

local CoreScriptsInitializer = require(CorePackages.Workspace.Packages.CoreScriptsInitializer)
local UIBlox = require(CorePackages.Packages.UIBlox)

-- Before the player is required: its focus navigation reads UIBlox's config as it loads.
UIBlox.init(CoreScriptsInitializer.UIBloxInGameConfig)

local InterstitialAdPlayer = require(CorePackages.Workspace.Packages.InterstitialAdPlayer)

local finished: BindableEvent, durationSeconds: number, skipAfterSeconds: number, userId: number, universeId: number, placeId: number =
	...

-- The Luau kill switch for Studio's simulated ad: off, the ad fails at once and play solo continues without it.
if InterstitialAdPlayer.FFlagLuaAppStudioPrerollAdSimulation then
	-- Never fired: createEngineHost listens to it from the start, and Studio's viewport isn't hidden when Studio loses
	-- focus, so the ad never holds for it.
	local visibilityChanged = Instance.new("BindableEvent")

	-- No screenOrientationRequested: the Device Emulator sets Studio's orientation, not the ad.
	-- The engine tears the DataModel down after finished, so the player is never unmounted.
	InterstitialAdPlayer.mount(
		InterstitialAdPlayer.createEngineHost({
			ad = InterstitialAdPlayer.createStudioAd(skipAfterSeconds),
			userId = userId,
			experience = { universeId = universeId, placeId = placeId },
			finished = finished,
			visibilityChanged = visibilityChanged,
		}),
		InterstitialAdPlayer.createStudioEnvironment(durationSeconds)
	)
else
	finished:Fire("Failed")
end
