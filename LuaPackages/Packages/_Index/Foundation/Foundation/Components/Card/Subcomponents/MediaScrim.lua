local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local MediaScrimType = require(Foundation.Enums.MediaScrimType)

local View = require(Foundation.Components.View)

local getTestIdTag = require(Foundation.Utility.getTestIdTag)
local useScrimGradientVariants = require(script.Parent.Parent.useScrimGradientVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

type MediaScrimType = MediaScrimType.MediaScrimType

type CardMediaScrimProps = {
	scrimType: MediaScrimType,
	tag: string,
	testId: string,
}

local function CardMediaScrim(props: CardMediaScrimProps)
	local tokens = useTokens()
	local gradient = useScrimGradientVariants(tokens, props.scrimType)

	return React.createElement(View, {
		tag = props.tag,
		backgroundStyle = tokens.Color.Surface.Surface_0,
		testId = props.testId,
	}, {
		Gradient = React.createElement("UIGradient", {
			Rotation = gradient.rotation,
			Transparency = gradient.transparency,
			[React.Tag] = getTestIdTag(props.testId, "gradient"),
		}),
	})
end

return CardMediaScrim
