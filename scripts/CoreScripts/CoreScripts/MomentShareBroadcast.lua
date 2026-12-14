local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local LocalizationService = game:GetService("LocalizationService")

local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local listenForMomentShareBroadcast = require(CorePackages.Workspace.Packages.Moments.ListenForMomentShareBroadcast)
local FFlagMomentsPostOutcomeShareAnalytics =
	require(CorePackages.Workspace.Packages.Moments.FFlagMomentsPostOutcomeShareAnalytics)

local localization = Localization.new(LocalizationService.RobloxLocaleId)

local stopListening = listenForMomentShareBroadcast({
	localize = function(key: string): string
		return localization:Format(key)
	end,
	showToast = function(message: string, _replaceShowing: boolean)
		GuiService:SendNotification({
			Title = message,
		})
	end,
	-- Read on Share, since CoreScripts can start before the game has loaded.
	getUniverseId = if FFlagMomentsPostOutcomeShareAnalytics
		then function(): string?
			return tostring(game.GameId)
		end
		else nil,
})

-- The subscription only lasts while something references its connection.
script.Destroying:Connect(stopListening)
