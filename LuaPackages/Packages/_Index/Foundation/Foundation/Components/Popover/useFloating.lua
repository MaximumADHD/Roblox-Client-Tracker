local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local Flags = require(Foundation.Utility.Flags)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local React = require(Packages.React)
local getHardwareSafeAreaInsets = require(Foundation.Components.Sheet.getHardwareSafeAreaInsets)
local positioning = require(script.Parent.positioning)

local Types = require(Foundation.Components.Types)

type PopoverSide = PopoverSide.PopoverSide
type PopoverAlign = PopoverAlign.PopoverAlign
type PopoverAnchor = Types.PopoverAnchor

export type SideConfig = {
	position: PopoverSide,
	offset: number,
} | PopoverSide

export type AlignConfig = {
	position: PopoverAlign,
	offset: number,
} | PopoverAlign

-- Conditionally connects signals, which useEventConnection does not support
local function useConnectSignals(
	instance: PopoverAnchor? | Instance?,
	signalNames: { string },
	callbackRef: (() -> ()) | { current: () -> () }
)
	local connections = React.useRef({})

	-- lute-lint-ignore(exhaustiveDeps) UIBLOX-5675
	React.useLayoutEffect(function()
		if instance ~= nil then
			for _, signalName in signalNames do
				-- This condition is here because of type system quirks. Feel free to simplify with the solver V2 or make a cast, it's horrific.
				local signal = if typeof(instance) == "Instance"
					then instance:GetPropertyChangedSignal(signalName)
					else instance:GetPropertyChangedSignal(signalName)
				connections.current[signalName] = (signal :: Types.MeasurableObjectSignal<any>):Connect(
					if type(callbackRef) == "table"
						then function()
							callbackRef.current()
						end
						else callbackRef
				)
			end
		end

		return function()
			for _, connection in connections.current do
				connection:Disconnect()
			end
		end
	end, { instance, callbackRef } :: { unknown })
end

-- Absolute positions can differ by sub-pixel rounding, so edges within this distance count as the same edge.
local SAFE_AREA_EDGE_TOLERANCE = 1

-- The overlay is inset by the device safe area, but surfaces may bleed into it to reach the physical
-- screen edge (e.g. console side sheets), so their anchors are visible while outside the overlay.
local function getAnchorVisibilityBounds(overlay: GuiBase2d, overlayRect: Rect): Rect
	-- OverlayProvider passes a frame inside its ScreenGui, so check the ScreenGui that owns the overlay.
	local overlayScreenGui = if overlay:IsA("ScreenGui")
		then overlay
		else overlay:FindFirstAncestorWhichIsA("ScreenGui")
	if not overlayScreenGui or overlayScreenGui.ScreenInsets ~= Enum.ScreenInsets.DeviceSafeInsets then
		return overlayRect
	end

	-- Only overlay edges on the safe-area edge border the margin; others (e.g. above the on-screen keyboard) do not.
	local safeAreaMin = overlayScreenGui.AbsolutePosition
	local safeAreaMax = safeAreaMin + overlayScreenGui.AbsoluteSize
	local function getEdgeMargin(overlayEdge: number, safeAreaEdge: number, inset: number): number
		return if math.abs(overlayEdge - safeAreaEdge) < SAFE_AREA_EDGE_TOLERANCE then inset else 0
	end
	local insets = getHardwareSafeAreaInsets()
	return Rect.new(
		overlayRect.Min
			- Vector2.new(
				getEdgeMargin(overlayRect.Min.X, safeAreaMin.X, insets.left),
				getEdgeMargin(overlayRect.Min.Y, safeAreaMin.Y, insets.top)
			),
		overlayRect.Max
			+ Vector2.new(
				getEdgeMargin(overlayRect.Max.X, safeAreaMax.X, insets.right),
				getEdgeMargin(overlayRect.Max.Y, safeAreaMax.Y, insets.bottom)
			)
	)
end

local function useFloating(
	isOpen: boolean,
	anchor: PopoverAnchor?,
	content: GuiObject?,
	overlay: GuiBase2d?,
	sideConfig: SideConfig,
	alignConfig: AlignConfig,
	arrowSize: number?
)
	local position, setPosition = React.useBinding(Vector2.new())
	local isVisible, setIsVisible = React.useBinding(true)
	local contentSize, setContentSize = React.useBinding(UDim2.new())
	local screenSize, setScreenSize = React.useBinding(Vector2.new())
	local arrowPosition, setArrowPosition = React.useBinding(Vector2.new())
	local anchorPoint, setAnchorPoint = React.useBinding(Vector2.new(0, 0))
	local recalculatePositionRef = React.useRef(function() end)
	local clippingAncestorsRef: { current: { GuiObject } }? = React.useRef({} :: { GuiObject })
	local pendingRecalcRef: { current: boolean }? = React.useRef(false)

	local recalculatePosition = React.useCallback(function()
		if not isOpen or not anchor or not content or not overlay then
			setIsVisible(false)
			return
		end

		local anchorPosition = anchor.AbsolutePosition
		local anchorSize = anchor.AbsoluteSize
		-- selene: allow(shadowing)
		local contentSize = content.AbsoluteSize
		-- selene: allow(shadowing)
		local screenSize = overlay.AbsoluteSize
		local screenPosition = overlay.AbsolutePosition
		local anchorRect = Rect.new(anchorPosition, anchorPosition + anchorSize)
		local screenRect = Rect.new(screenPosition, screenPosition + screenSize)

		if Flags.FoundationPopoverClampOffscreenAnchor then
			if not positioning.isOnScreen(anchorRect, getAnchorVisibilityBounds(overlay, screenRect)) then
				setIsVisible(false)
				return
			end
		else
			-- If the anchor is not visible on the screen, hide the popover
			if not positioning.isOnScreen(anchorRect, screenRect) then
				setIsVisible(false)
				return
			end
		end
		local clippingAncestors = (clippingAncestorsRef :: { current: { GuiObject } }).current
		local clipRect: Rect? = nil
		for _, clippingAncestor in clippingAncestors do
			local rect = Rect.new(
				clippingAncestor.AbsolutePosition,
				clippingAncestor.AbsolutePosition + clippingAncestor.AbsoluteSize
			)
			if clipRect == nil then
				clipRect = rect
			else
				clipRect = Rect.new(
					Vector2.new(math.max(clipRect.Min.X, rect.Min.X), math.max(clipRect.Min.Y, rect.Min.Y)),
					Vector2.new(math.min(clipRect.Max.X, rect.Max.X), math.min(clipRect.Max.Y, rect.Max.Y))
				)
			end
		end
		if clipRect and not positioning.isOnScreen(anchorRect, clipRect) then
			setIsVisible(false)
			return
		end
		if Flags.FoundationPopoverClampOffscreenAnchor then
			if not positioning.isOnScreen(anchorRect, screenRect) then
				-- Visible in the safe-area margin: keep the popover inside the overlay, against its nearest edge.
				anchorRect = positioning.clampRectToScreen(anchorRect, screenRect)
			end
		end

		local side: PopoverSide = if type(sideConfig) == "table" then sideConfig.position else sideConfig
		local sideOffset = if type(sideConfig) == "table" then sideConfig.offset else 0
		local align: PopoverAlign = alignConfig :: PopoverAlign
		-- We may want to configure this in the future if there is a demand.
		local flipAlign: boolean = false
		local alignOffset: number = 0
		if type(alignConfig) == "table" then
			align = alignConfig.position
			alignOffset = alignConfig.offset
		end

		local arrowOffset = arrowSize or 0

		-- Though this calculation includes side, it doesn't care about switching sides, so we can reuse it
		local popoverSize = positioning.calculatePopoverBounds(side, sideOffset, alignOffset, arrowOffset, contentSize)

		-- If the content is too large to fit on the selected side, switch sides if space allows on the other side
		side = positioning.calculateSide(side, anchorRect, screenRect, popoverSize)
		if flipAlign then
			align = positioning.calculateAlign(side, align, anchorRect, screenRect, popoverSize)
		end

		local calculatedPosition, calculatedArrowPosition, calculatedAnchorPoint = positioning.calculatePositions(
			side,
			sideOffset,
			align,
			alignOffset,
			anchorRect,
			screenRect,
			arrowOffset,
			contentSize
		)

		setContentSize(UDim2.fromOffset(contentSize.X, contentSize.Y))
		setScreenSize(screenSize)
		setArrowPosition(calculatedArrowPosition + calculatedPosition)
		setPosition(calculatedPosition)
		setAnchorPoint(calculatedAnchorPoint)
		setIsVisible(true)

		-- Force update re-layout for quantum GUI to prevent jello effect
		-- https://roblox.atlassian.net/wiki/spaces/UIC/pages/1588593391/Quantum+Gui
		local _ = content.AbsolutePosition
	end, { isOpen, anchor, content, overlay, sideConfig, alignConfig, arrowSize } :: { unknown })
	-- Coalesce recalc fires within a frame into a single deferred recalc.
	local pending = pendingRecalcRef :: { current: boolean }
	recalculatePositionRef.current = function()
		if pending.current then
			return
		end
		pending.current = true
		task.defer(function()
			pending.current = false
			recalculatePosition()
		end)
	end
	useConnectSignals(anchor, { "AbsolutePosition", "AbsoluteSize" }, recalculatePositionRef)
	useConnectSignals(content, { "AbsoluteSize" }, recalculatePositionRef)
	useConnectSignals(overlay, { "AbsoluteSize" }, recalculatePositionRef)
	React.useLayoutEffect(function()
		if not isOpen then
			return
		end
		if typeof(anchor) ~= "Instance" or not anchor:IsA("GuiObject") then
			return
		end
		local guiAnchor = anchor :: GuiObject
		local ref = clippingAncestorsRef :: { current: { GuiObject } }
		local propConnections: { RBXScriptConnection } = {}

		local function rebuild()
			for _, conn in propConnections do
				conn:Disconnect()
			end
			table.clear(propConnections)

			-- Limitation: an ancestor toggling ClipsDescendants at runtime won't update the cache.
			local clippingAncestors: { GuiObject } = {}
			local current = guiAnchor.Parent
			while current and current:IsA("GuiObject") do
				if current.ClipsDescendants then
					table.insert(clippingAncestors, current)
					table.insert(
						propConnections,
						current:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
							recalculatePositionRef.current()
						end)
					)
					table.insert(
						propConnections,
						current:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
							recalculatePositionRef.current()
						end)
					)
				end
				current = current.Parent
			end

			ref.current = clippingAncestors
			-- Skip recalc when there are no ancestors; the recalc layout effect handles it.
			if #clippingAncestors > 0 then
				recalculatePositionRef.current()
			end
		end

		rebuild()
		local ancestryConn = guiAnchor.AncestryChanged:Connect(rebuild)

		return function()
			ancestryConn:Disconnect()
			for _, conn in propConnections do
				conn:Disconnect()
			end
			ref.current = {}
		end
	end, { anchor, isOpen } :: { unknown })

	React.useLayoutEffect(function()
		recalculatePosition()
	end, { recalculatePosition })

	return position, isVisible, contentSize, arrowPosition, screenSize, anchorPoint
end

return useFloating
