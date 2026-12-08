local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)

local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local UIBlox = require(CorePackages.Packages.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local DataHydration = require(CorePackages.Workspace.Packages.DataHydration)

local getAgeRecommendationStore = DataHydration.Game.getAgeRecommendationStore
local DataStatus = DataHydration.DataHydrationTypes.DataStatus

local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)

local DEFAULT_AGE_RATING_TEXT = "12+"

return function(): React.React_Node
	local style = useStyle()

	local position = if isSideSheetEnabled then UDim2.fromOffset(-6, -2) else UDim2.fromOffset(0, 2)

	local displayText
	local universeId = tostring(game.GameId)
	local getAgeRatingText = React.useCallback(function(scope): string?
		local ageRecommendation = getAgeRecommendationStore(scope).getAndFetchAgeRecommendation(universeId)
		local status = ageRecommendation.status(scope)	

		-- Render default rating if failed, and nothing if not ready to avoid flashing default
		if status == DataStatus.Failed then
			return DEFAULT_AGE_RATING_TEXT
		elseif status == DataStatus.NotReady then
			return nil
		end

		local data = ageRecommendation.data(scope)
		local minimumAgeDisplay = data and data.minimumAgeDisplay
		if minimumAgeDisplay then
			return minimumAgeDisplay
		end
		return DEFAULT_AGE_RATING_TEXT
	end, { universeId })

	displayText = SignalsReact.useSignalState(getAgeRatingText)
	if displayText == nil then
		return nil
	end

	return React.createElement("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = position,
		Text = displayText or DEFAULT_AGE_RATING_TEXT,
		Font = AppFonts.default:getBold(),
		TextSize = 12,
		TextColor3 = style.Theme.TextEmphasis.Color,
		BackgroundColor3 = style.Theme.BackgroundUIContrast.Color,
		BackgroundTransparency = 0,
		AutomaticSize = Enum.AutomaticSize.XY,
		LineHeight = 1.25,
		ZIndex = 2,
	}, {
		Padding = React.createElement("UIPadding", {
			PaddingTop = UDim.new(0, 2),
			PaddingBottom = UDim.new(0, 2),
			PaddingLeft = UDim.new(0, 6),
			PaddingRight = UDim.new(0, 6),
		}),
		Shape = React.createElement("UICorner", {
			CornerRadius = UDim.new(0, 8),
		}),
	})
end
