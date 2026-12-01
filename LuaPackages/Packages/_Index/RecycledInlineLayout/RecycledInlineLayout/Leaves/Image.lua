--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local React = require(Packages.React)

local Toolkit = require(Root.Toolkit)

local function measure(props: Toolkit.Props): Vector2
	return Vector2.new(props.Width or 0, props.Height or 0)
end

local function withDefault(binding: any, default: any): any
	return binding:map(function(value)
		return if value ~= nil then value else default
	end)
end

local function ImageView(props)
	local ref = React.useRef(nil :: ImageLabel?)
	Toolkit.Utils.useTestId(props.testId, { ref })
	return React.createElement("ImageLabel", {
		ref = ref,
		Size = UDim2.fromScale(1, 1),
		Image = props.Image,
		ImageColor3 = withDefault(props.ImageColor3, Color3.new(1, 1, 1)),
		ImageTransparency = withDefault(props.ImageTransparency, 0),
		BackgroundColor3 = withDefault(props.BackgroundColor3, Color3.new(1, 1, 1)),
		BackgroundTransparency = withDefault(props.BackgroundTransparency, 1),
		BorderSizePixel = 0,
		ScaleType = withDefault(props.ScaleType, Enum.ScaleType.Stretch),
		ResampleMode = withDefault(props.ResampleMode, Enum.ResamplerMode.Default),
	})
end

local Image, definition = Toolkit.defineLeaf({
	name = "Image",
	view = React.memo(ImageView),
	props = {
		-- In pixels. Only layout reads them (the view fills its frame), so bindings keep them from
		-- rendering the view.
		Width = { layout = "measure", delivery = "binding" },
		Height = { layout = "measure", delivery = "binding" },
		Image = { layout = "none", delivery = "binding" },
		ImageColor3 = { layout = "none", delivery = "binding" },
		ImageTransparency = { layout = "none", delivery = "binding" },
		BackgroundColor3 = { layout = "none", delivery = "binding" },
		BackgroundTransparency = { layout = "none", delivery = "binding" },
		ScaleType = { layout = "none", delivery = "binding" },
		ResampleMode = { layout = "none", delivery = "binding" },
	},
	measure = measure,
})

return {
	Image = Image,
	definition = definition,
}
