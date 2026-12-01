local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local AppStorageService = game:GetService("AppStorageService")

local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)

local SpawnEffectTooltipApp = require(script.SpawnEffectTooltipApp)

local APP_STORAGE_KEY = "HasSeenFirstSpawnEffect"
local FIntSpawnEffectTooltipDelaySeconds = game:DefineFastInt("SpawnEffectTooltipDelaySeconds", 3)
-- Polling starts on join, not spawn; many experiences hold the first spawn behind a loading screen.
local FIntSpawnEffectTooltipMaxPollSeconds = game:DefineFastInt("SpawnEffectTooltipMaxPollSeconds", 60)

local function hasSeenTooltip(): boolean
	local success, value = pcall(function()
		return AppStorageService:GetItem(APP_STORAGE_KEY)
	end)
	return success and value == "true"
end

local function markTooltipSeen()
	pcall(function()
		AppStorageService:SetItem(APP_STORAGE_KEY, "true")
		AppStorageService:Flush()
	end)
end

local function showToast()
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "SpawnEffectTooltip"
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 10
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = CoreGui

	local root = ReactRoblox.createRoot(screenGui)

	markTooltipSeen()

	root:render(React.createElement(Foundation.FoundationProvider, {
		colorMode = Foundation.Enums.ColorMode.Dark,
	}, {
		App = React.createElement(SpawnEffectTooltipApp, {
			onDismissed = function()
				task.defer(function()
					root:unmount()
					screenGui:Destroy()
				end)
			end,
		}),
	}))
end

local function init()
	if not game:GetEngineFeature("SpawnEffectPlayedSignal") or not game:GetEngineFeature("HasSeenFirstSpawnEffect") then
		return
	end

	local localPlayer = Players.LocalPlayer
	if not localPlayer then
		return
	end

	local isSubscriber = game:GetEngineFeature("ReadHasRobloxSubscriptionLua")
		and (localPlayer :: Player).HasRobloxSubscription
	if not isSubscriber then
		return
	end

	if hasSeenTooltip() then
		return
	end

	-- HasSpawnEffectPlayed isn't in the local Luau type stubs yet. Remove this cast when the
	-- SpawnEffectPlayedSignal engine feature is cleaned up.
	local function hasSpawnEffectPlayed(): boolean
		-- lute-lint-ignore(avoidAny): see the comment above
		return (localPlayer :: any):HasSpawnEffectPlayed()
	end

	-- The engine only exposes a latched HasSpawnEffectPlayed() to CoreScripts, with no event to connect to,
	-- so poll until the first spawn effect has played rather than showing the tooltip before it.
	task.spawn(function()
		local elapsed = 0
		while not hasSpawnEffectPlayed() do
			if elapsed >= FIntSpawnEffectTooltipMaxPollSeconds then
				return
			end
			task.wait(0.5)
			elapsed += 0.5
		end

		task.delay(FIntSpawnEffectTooltipDelaySeconds, function()
			if not hasSeenTooltip() then
				showToast()
			end
		end)
	end)
end

return init
