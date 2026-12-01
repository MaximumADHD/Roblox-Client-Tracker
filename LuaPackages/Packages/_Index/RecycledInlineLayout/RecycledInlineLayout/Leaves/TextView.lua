--!strict
-- The view Text and MergedText share, so the two recycle each other's views in one pool: a merged
-- label's runs arrive as prebuilt Markup, a Text's as Text plus EngineTags, and the props the shown
-- Leaf doesn't set are nil. Either may have a stroke, a UIStroke that's disabled without one.
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local Foundation = require(Packages.Foundation)
local React = require(Packages.React)

local RichText = require(Root.Utils.RichText)
local TextBase = require(Root.Leaves.TextBase)
local useTestId = require(Root.Utils.useTestId)

local function TextView(props)
	local textProps = TextBase.foundationProps(props, Foundation.Hooks.useTokens())
	textProps.Size = UDim2.fromScale(1, 1)
	local ref = TextBase.useLineHeight(props.fontStyle)
	textProps.ref = ref
	useTestId(props.testId, { ref })
	-- All Bindings, so neither the content nor a switch between Leaves renders the view.
	local content = React.joinBindings({ text = props.Text, tags = props.EngineTags, markup = props.Markup })
	textProps.Text = content:map(function(values: any): string
		if values.markup ~= nil then
			return values.markup
		end
		return RichText.format(values.text or "", values.tags)
	end)
	textProps.RichText = content:map(function(values: any): boolean
		return values.markup ~= nil or RichText.hasTags(values.tags)
	end)
	local strokeStyle = props.strokeStyle
	textProps.children = {
		Stroke = React.createElement("UIStroke", {
			Enabled = strokeStyle:map(function(value: any): boolean
				return value ~= nil
			end),
			Color = strokeStyle:map(function(value: any): Color3
				return if value and value.Color3 then value.Color3 else Color3.new(0, 0, 0)
			end),
			Transparency = strokeStyle:map(function(value: any): number
				return if value and value.Transparency then value.Transparency else 0
			end),
			Thickness = props.strokeThickness:map(function(value: number?): number
				return value or 1
			end),
		}),
	}
	return React.createElement(Foundation.Text, textProps)
end

return React.memo(TextView)
