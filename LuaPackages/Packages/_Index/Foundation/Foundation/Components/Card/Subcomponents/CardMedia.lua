local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local CardMediaPlacement = require(Foundation.Enums.CardMediaPlacement)
local ControlState = require(Foundation.Enums.ControlState)
local MediaScrimType = require(Foundation.Enums.MediaScrimType)

local CardMediaScrim = require(script.Parent.MediaScrim)
local Image = require(Foundation.Components.Image)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local cardMediaLayout = require(script.Parent.Parent.cardMediaLayout)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local useTokens = require(Foundation.Providers.Style.useTokens)

type CardMediaPlacement = CardMediaPlacement.CardMediaPlacement
type ControlState = ControlState.ControlState
type MediaScrimType = MediaScrimType.MediaScrimType
type FlexItem = Types.FlexItem
type SizeConstraint = Types.SizeConstraint

type CardMediaProps = {
	image: string,
	width: number,
	placement: CardMediaPlacement,
	bodyAbsoluteSize: React.Binding<Vector2>,
	scrimType: MediaScrimType,
	controlState: React.Binding<ControlState>?,
	isFillHeight: boolean,
	bottomHeight: number,
	tag: string,
	testId: string,
}

local REFERENCE_SIZE = 100

local function CardMedia(props: CardMediaProps): React.ReactNode
	local tokens = useTokens()
	local ancestorScale, setAncestorScale = React.useBinding(1)
	local backgroundOffsetSize = React.useMemo(function()
		return React.joinBindings({ size = props.bodyAbsoluteSize, scale = ancestorScale })
			:map(function(values: { size: Vector2, scale: number })
				return UDim2.fromOffset(values.size.X / values.scale, values.size.Y / values.scale)
			end)
	end, { props.bodyAbsoluteSize, ancestorScale } :: { unknown })
	local onReferenceSizeChanged = React.useCallback(function(instance: GuiObject)
		if instance.AbsoluteSize.X > 0 then
			setAncestorScale(instance.AbsoluteSize.X / REFERENCE_SIZE)
		end
	end, {})
	local stateLayerStyle = React.useMemo(function(): Types.ColorStyle?
		return if props.controlState
			then props.controlState:map(function(state)
				return getStateLayerStyle(tokens, nil, state :: ControlState)
			end)
			else nil
	end, { props.controlState, tokens } :: { unknown })
	local size: UDim2? = nil
	local sizeConstraint: SizeConstraint? = nil
	local flexItem: FlexItem? = nil
	if cardMediaLayout.isSidePlacement(props.placement) then
		size = UDim2.new(0, props.width, if props.isFillHeight then 1 else 0, 0)
		sizeConstraint = {
			MaxSize = Vector2.new(props.width, math.huge),
		}
		flexItem = {
			FlexMode = Enum.UIFlexMode.Shrink,
			ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
		}
	elseif props.placement ~= CardMediaPlacement.Background then
		size = UDim2.new(1, 0, 0, props.bottomHeight)
	end

	local image = React.createElement(
		Image,
		{
			Image = props.image,
			ScaleType = Enum.ScaleType.Crop,
			tag = props.tag,
			Size = size,
			sizeConstraint = sizeConstraint,
			flexItem = flexItem,
			-- Start leads the content; End and Bottom follow it.
			LayoutOrder = if props.placement == CardMediaPlacement.Start then 0 else 2,
			testId = `{props.testId}--image`,
		},
		if props.placement == CardMediaPlacement.Background
			then {
				MediaScrim = React.createElement(CardMediaScrim, {
					scrimType = props.scrimType,
					tag = props.tag,
					testId = `{props.testId}--media-scrim`,
				}),
			}
			else nil
	)

	if props.placement ~= CardMediaPlacement.Background then
		return image
	end

	return React.createElement(View, {
		Size = backgroundOffsetSize,
		ZIndex = 0,
	}, {
		-- AbsoluteSize includes any ancestor UIScale, so the card's size is divided by the scale this reference measures.
		Reference = React.createElement(View, {
			Size = UDim2.fromOffset(REFERENCE_SIZE, 0),
			onAbsoluteSizeChanged = onReferenceSizeChanged,
			testId = `{props.testId}--scale-reference`,
		}),
		Image = image,
		-- Over the image, under the card content, so hover and press still show.
		StateLayer = if stateLayerStyle
			then React.createElement(View, {
				tag = props.tag,
				backgroundStyle = stateLayerStyle,
				ZIndex = 2,
				testId = `{props.testId}--state-layer`,
			})
			else nil,
	})
end

return CardMedia
