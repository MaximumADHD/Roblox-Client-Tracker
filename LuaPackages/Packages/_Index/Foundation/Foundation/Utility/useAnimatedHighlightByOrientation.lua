local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local Otter = require(Packages.Otter)
local React = require(Packages.React)
local ReactOtter = require(Packages.ReactOtter)

local Orientation = require(Foundation.Enums.Orientation)
local Types = require(Foundation.Components.Types)
local useTokens = require(Foundation.Providers.Style.useTokens)

local Wrappers = require(Foundation.Utility.Wrappers)
local Connection = Wrappers.Connection
local Instance = Wrappers.Instance
local Signal = Wrappers.Signal

export type GuiObjectRef = React.RefObject<GuiObject?>

export type ItemRefs = { [Types.ItemId]: GuiObjectRef }

-- Tracks the active item along the orientation's axis: `position` and `size` follow the axis, `crossSize` spans the other one
local function useAnimatedHighlightByOrientation(
	orientation: Orientation.Orientation,
	activeItemId: Types.ItemId?,
	containerRef: GuiObjectRef,
	itemRefs: ItemRefs,
	deps: { unknown }?
)
	local tokens = useTokens()
	local easeConfig = React.useMemo(function(): Otter.EaseOptions
		return {
			easingStyle = tokens.Ease.StandardOut,
			duration = tokens.Time.Time_200,
		}
	end, { tokens })

	local previousItemId = React.useRef(activeItemId)
	local settledItemId = React.useRef(activeItemId)

	-- Only the position motor is watched. Position and size are separate motors driven with the
	-- same config, so either one settling means the highlight has arrived.
	local onHighlightSettled = React.useCallback(function()
		settledItemId.current = previousItemId.current
	end, {})

	local highlightPosition, setHighlightPosition = ReactOtter.useAnimatedBinding(0, onHighlightSettled)
	local size, setSize = ReactOtter.useAnimatedBinding(0)
	local crossSize, setCrossSize = React.useBinding(0)

	local updateHighlight = React.useCallback(function(activeItemRef: GuiObjectRef)
		if activeItemRef.current and containerRef.current then
			local offset = activeItemRef.current.AbsolutePosition - containerRef.current.AbsolutePosition
			local axisSize = activeItemRef.current.AbsoluteSize
			if orientation == Orientation.Vertical then
				offset = Vector2.new(offset.Y, offset.X)
				axisSize = Vector2.new(axisSize.Y, axisSize.X)
			end

			if activeItemId == settledItemId.current then
				setSize(ReactOtter.instant(axisSize.X) :: any)
				setHighlightPosition(ReactOtter.instant(offset.X) :: any)
			else
				setHighlightPosition(ReactOtter.ease(offset.X, easeConfig))
				setSize(ReactOtter.ease(axisSize.X, easeConfig))
			end

			setCrossSize(axisSize.Y)
		end
	end, { easeConfig, activeItemId, orientation } :: { unknown })

	React.useEffect(function()
		if activeItemId then
			local activeItemRef: GuiObjectRef? = itemRefs[activeItemId]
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
	end, { activeItemId, itemRefs, updateHighlight } :: { unknown })

	React.useEffect(function()
		if activeItemId then
			local activeItemRef: GuiObjectRef? = itemRefs[activeItemId]
			if activeItemRef and activeItemRef.current and containerRef.current then
				updateHighlight(activeItemRef)
			end
			previousItemId.current = activeItemId
		end
	end, { activeItemId, itemRefs, updateHighlight, table.unpack(deps or {}) } :: { unknown })

	return {
		crossSize = crossSize,
		position = highlightPosition,
		size = size,
	}
end

return useAnimatedHighlightByOrientation
