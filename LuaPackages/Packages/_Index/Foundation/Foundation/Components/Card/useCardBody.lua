local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Flags = require(Foundation.Utility.Flags)

type SizeProps = {
	ref: React.Ref<GuiObject>?,
	onAbsoluteSizeChanged: (GuiObject) -> (),
}

type CardBody = {
	width: number,
	height: number,
	-- 1 when no ancestor UIScale applies. AbsoluteSize already includes that scale.
	scale: number,
	bodyAbsoluteSize: React.Binding<Vector2>,
	sizeProps: SizeProps,
}

local function measureAncestorScale(instance: Instance): number
	local scale = 1
	local current: Instance? = instance
	while current ~= nil do
		local uiScale = current:FindFirstChildOfClass("UIScale")
		if uiScale ~= nil and uiScale:IsA("UIScale") then
			scale *= uiScale.Scale
		end
		current = current.Parent
	end
	return if scale > 0 then scale else 1
end

local function useCardBody(hasImmersiveBackground: boolean, tracksHeight: boolean): CardBody
	local width, setWidth = React.useState(0)
	-- Background media reads the binding. Height is state so side media can size from it.
	local bodyAbsoluteSize, setBodyAbsoluteSize = React.useBinding(Vector2.zero)
	local bodyRef = React.useRef(nil :: GuiObject?)
	local height = 0
	local setHeight = function(_nextHeight: number) end
	local scale = 1
	local setScale = function(_nextScale: number) end
	local lastHeight = { current = 0 }
	-- The flag is static for this module, so this branch calls the same hooks on every render.
	if Flags.FoundationCardSideMediaAspectRatio then
		height, setHeight = React.useState(0)
		scale, setScale = React.useState(1)
		lastHeight = React.useRef(0)
		React.useEffect(function()
			if tracksHeight then
				setHeight(lastHeight.current)
			end
		end, { tracksHeight })
	end

	local onBodyAbsoluteSizeChanged = React.useCallback(function(rbx: GuiObject)
		local nextWidth = rbx.AbsoluteSize.X
		setWidth(function(previous)
			return if previous == nextWidth then previous else nextWidth
		end)
		if Flags.FoundationCardSideMediaAspectRatio then
			local nextHeight = rbx.AbsoluteSize.Y
			local nextScale = measureAncestorScale(rbx)
			lastHeight.current = nextHeight
			setScale(nextScale)
			if tracksHeight then
				setHeight(nextHeight)
			end
		end
	end, { tracksHeight })

	-- The background sits outside the body, so the body's size can still shrink.
	local onBackgroundBodySizeChanged = React.useCallback(function(rbx: GuiObject)
		onBodyAbsoluteSizeChanged(rbx)
		setBodyAbsoluteSize(rbx.AbsoluteSize)
	end, { onBodyAbsoluteSizeChanged })

	-- AbsoluteSize only reports later changes, so a card that gains background media
	-- after it has laid out reads the size it already has.
	React.useEffect(function()
		if hasImmersiveBackground and bodyRef.current ~= nil then
			setBodyAbsoluteSize(bodyRef.current.AbsoluteSize)
		end
	end, { hasImmersiveBackground })

	local sizeProps: SizeProps = if hasImmersiveBackground
		then {
			ref = bodyRef,
			onAbsoluteSizeChanged = onBackgroundBodySizeChanged,
		}
		else {
			onAbsoluteSizeChanged = onBodyAbsoluteSizeChanged,
		}

	return {
		width = width,
		height = height,
		scale = scale,
		bodyAbsoluteSize = bodyAbsoluteSize,
		sizeProps = sizeProps,
	}
end

return useCardBody
