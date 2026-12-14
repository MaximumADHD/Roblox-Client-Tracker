local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local Otter = require(Packages.Otter)
local React = require(Packages.React)
local ReactOtter = require(Packages.ReactOtter)

local Flags = require(Foundation.Utility.Flags)
local Orientation = require(Foundation.Enums.Orientation)
local Types = require(Foundation.Components.Types)
local useAnimatedHighlightByOrientation = require(Foundation.Utility.useAnimatedHighlightByOrientation)
local useTokens = require(Foundation.Providers.Style.useTokens)

local Wrappers = require(Foundation.Utility.Wrappers)
local Connection = Wrappers.Connection
local Instance = Wrappers.Instance
local Signal = Wrappers.Signal

type GuiObjectRef = useAnimatedHighlightByOrientation.GuiObjectRef

type ItemRefs = useAnimatedHighlightByOrientation.ItemRefs

local function useAnimatedHighlight(
	activeItemId: Types.ItemId?,
	containerRef: GuiObjectRef,
	itemRefs: ItemRefs,
	...: any
)
	if Flags.FoundationAnimatedHighlightByOrientation then
		local highlight =
			useAnimatedHighlightByOrientation(Orientation.Horizontal, activeItemId, containerRef, itemRefs, { ... })
		return {
			activeItemHeight = highlight.crossSize,
			highlightPosition = highlight.position,
			highlightWidth = highlight.size,
		}
	end

	local tokens = useTokens()
	local easeConfig = React.useMemo(function()
		return {
			easingStyle = tokens.Ease.StandardOut,
			duration = tokens.Time.Time_200,
		} :: Otter.EaseOptions
	end, { tokens })

	local previousItemId = React.useRef(activeItemId)
	local settledItemId = React.useRef(activeItemId)

	-- Only the position motor is watched. Position and width are separate motors driven with the
	-- same config, so either one settling means the highlight has arrived.
	local onHighlightSettled = React.useCallback(function()
		settledItemId.current = previousItemId.current
	end, {})

	local highlightPosition, setHighlightPosition = ReactOtter.useAnimatedBinding(0, onHighlightSettled)
	local highlightWidth, setHighlightWidth = ReactOtter.useAnimatedBinding(0)
	local activeItemHeight, setActiveItemHeight = React.useBinding(0)

	local updateHighlight = React.useCallback(function(activeItemRef: GuiObjectRef)
		if activeItemRef.current and containerRef.current then
			local activeItemPosition = activeItemRef.current.AbsolutePosition.X
			local currentContainerPosition = containerRef.current.AbsolutePosition.X
			local positionOffset = activeItemPosition - currentContainerPosition
			local itemSize = activeItemRef.current.AbsoluteSize.X

			if activeItemId == settledItemId.current then
				setHighlightWidth(ReactOtter.instant(itemSize) :: any)
				setHighlightPosition(ReactOtter.instant(positionOffset) :: any)
			else
				setHighlightPosition(ReactOtter.ease(positionOffset, easeConfig))
				setHighlightWidth(ReactOtter.ease(itemSize, easeConfig))
			end

			setActiveItemHeight(activeItemRef.current.AbsoluteSize.Y)
		end
	end, { easeConfig, activeItemId } :: { unknown })

	-- on activeItemChange, update connections
	-- lute-lint-ignore(exhaustiveDeps) UIBLOX-5675
	React.useEffect(function()
		if activeItemId then
			local activeItemRef = itemRefs[activeItemId] :: GuiObjectRef?
			local function animateHighlight()
				if activeItemRef then
					updateHighlight(activeItemRef)
				end
			end

			if activeItemRef and activeItemRef.current and containerRef.current then
				local sizeConnection = Signal.Connect(
					Instance.GetPropertyChangedSignal(activeItemRef.current, "AbsoluteSize"),
					animateHighlight
				)
				local positionConnection = Signal.Connect(
					Instance.GetPropertyChangedSignal(activeItemRef.current, "AbsolutePosition"),
					animateHighlight
				)
				local containerConnection = Signal.Connect(
					Instance.GetPropertyChangedSignal(containerRef.current, "AbsoluteSize"),
					animateHighlight
				)

				return function()
					Connection.Disconnect(sizeConnection)
					Connection.Disconnect(positionConnection)
					Connection.Disconnect(containerConnection)
				end
			end
		end

		return function() end
	end, { activeItemId })

	-- lute-lint-ignore(exhaustiveDeps) UIBLOX-5675
	React.useEffect(function()
		if activeItemId then
			local activeItemRef = itemRefs[activeItemId] :: GuiObjectRef?
			if activeItemRef and activeItemRef.current and containerRef.current then
				updateHighlight(activeItemRef)
			end
			previousItemId.current = activeItemId
		end
	end, { activeItemId, ... } :: { unknown })

	return {
		activeItemHeight = activeItemHeight,
		highlightPosition = highlightPosition,
		highlightWidth = highlightWidth,
	}
end

return useAnimatedHighlight
