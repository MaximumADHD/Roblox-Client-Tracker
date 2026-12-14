--[[
	Fades a subtree while a NavigationRail resize runs, then draws it as a Frame.

	GroupTransparency is the only fade a divider has, and View renders any non-zero value as a
	CanvasGroup. A CanvasGroup draws through a texture and softens settled content, so the binding
	is applied only while isFading is true and passed as nil at rest.

	Children are portaled into a frame that is reparented onto whichever host is mounted. They
	survive the host swapping between CanvasGroup and Frame, and AutomaticSize lets an auto-sized
	host keep measuring them.
]]

local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)
local ReactRoblox = require(Packages.ReactRoblox)

local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)

type Bindable<T> = Types.Bindable<T>
type ColorStyle = Types.ColorStyle
type Padding = Types.Padding
type Tags = Types.Tags

export type StableFadeHostProps = {
	AnchorPoint: Bindable<Vector2>?,
	backgroundStyle: ColorStyle?,
	children: React.ReactNode,
	-- How the stand-in frame reports size to an auto-sized host. Y keeps a full-width line. None fills the host.
	contentSize: Enum.AutomaticSize,
	-- True while the transparency binding is moving. The host is a CanvasGroup only then.
	isFading: boolean,
	LayoutOrder: Bindable<number>?,
	padding: Padding?,
	Position: Bindable<UDim2>?,
	Size: Bindable<UDim2>?,
	tag: Tags?,
	testId: string?,
	transparency: React.Binding<number>?,
	ZIndex: Bindable<number>?,
}

local function useSizedStableContainer(contentSize: Enum.AutomaticSize): (Frame, (rbx: GuiObject?) -> ())
	local container = React.useMemo(function()
		local frame = Instance.new("Frame")
		frame.Name = "StableContent"
		frame.BackgroundTransparency = 1
		frame.BorderSizePixel = 0
		frame.AutomaticSize = contentSize
		frame.Size = if contentSize == Enum.AutomaticSize.Y
			then UDim2.fromScale(1, 0)
			elseif contentSize == Enum.AutomaticSize.None then UDim2.fromScale(1, 1)
			else UDim2.fromOffset(0, 0)
		return frame
	end, { contentSize })

	React.useEffect(function()
		return function()
			container:Destroy()
		end
	end, { container })

	local hostRef = React.useCallback(function(rbx: GuiObject?)
		-- Detach before React destroys the old host, which would otherwise destroy the portaled content.
		container.Parent = rbx
	end, { container })

	return container, hostRef
end

local function StableFadeHost(props: StableFadeHostProps)
	local container, hostRef = useSizedStableContainer(props.contentSize)

	return React.createElement(React.Fragment, nil, {
		Host = React.createElement(View, {
			AnchorPoint = props.AnchorPoint,
			Position = props.Position,
			Size = props.Size,
			ZIndex = props.ZIndex,
			padding = props.padding,
			tag = props.tag,
			backgroundStyle = props.backgroundStyle,
			LayoutOrder = props.LayoutOrder,
			testId = props.testId,
			-- A CanvasGroup renders through a texture, which softens text and edges, so only fade through one while animating.
			GroupTransparency = if props.isFading then props.transparency else nil,
			ref = hostRef,
		}),
		Content = if props.children ~= nil then ReactRoblox.createPortal(props.children, container) else nil,
	})
end

return StableFadeHost
