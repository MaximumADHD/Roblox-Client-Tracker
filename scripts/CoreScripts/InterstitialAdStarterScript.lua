-- Runs in the interstitial ad's DataModel, which the engine (InterstitialAdExperienceController) starts while the game
-- joins behind it. It mounts InterstitialAdPlayer for the ad and fires finished once, with the player's result, when the
-- ad no longer needs the screen. Any script error in this DataModel ends the ad as Failed, so it does nothing else.
local CorePackages = game:GetService("CorePackages")

local CoreScriptsInitializer = require(CorePackages.Workspace.Packages.CoreScriptsInitializer)
local UIBlox = require(CorePackages.Packages.UIBlox)

-- Before the player is required: its focus navigation reads UIBlox's config as it loads.
UIBlox.init(CoreScriptsInitializer.UIBloxInGameConfig)

-- A static require, which is what puts the player into the InExperience patch.
local InterstitialAdPlayer = require(CorePackages.Workspace.Packages.InterstitialAdPlayer)

local ad: InterstitialAdPlayer.AdConfig, userId: number, finished: BindableEvent, visibilityChanged: BindableEvent, experience: InterstitialAdPlayer.Experience, screenOrientationRequested: BindableEvent? =
	...

-- The engine tears the DataModel down after finished, so the player is never unmounted.
InterstitialAdPlayer.mount(InterstitialAdPlayer.createEngineHost({
	ad = ad,
	userId = userId,
	experience = experience,
	finished = finished,
	visibilityChanged = visibilityChanged,
	screenOrientationRequested = screenOrientationRequested,
}))
