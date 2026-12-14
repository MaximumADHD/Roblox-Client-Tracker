local Foundation = script:FindFirstAncestor("Foundation")

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps

type PaneVariantProps = {
	backLeading: { tag: string },
	backRow: { tag: string },
	backText: { tag: string },
	body: { tag: string },
	content: { tag: string },
	fadingContent: { tag: string },
	group: { tag: string },
	groupHeader: { tag: string },
	groupHeaderText: { tag: string },
	groupItems: { tag: string },
	groupRows: { tag: string },
	header: { tag: string },
	headerContent: { tag: string },
	headerDivider: { tag: string },
	list: { tag: string },
	separator: { ZIndex: number },
}

local function variantsFactory(_tokens: Tokens)
	local common = {
		backLeading = {
			tag = "row align-x-center align-y-center size-1000-1000",
		},
		backRow = {
			tag = "row align-y-center size-full-1000 padding-left-xsmall radius-medium",
		},
		backText = {
			tag = "fill auto-y padding-x-small text-label-medium text-align-x-left text-truncate-end content-emphasis",
		},
		body = {
			tag = "fill size-full-0",
		},
		content = {
			tag = "col size-full-full",
		},
		fadingContent = {
			tag = "size-full-full",
		},
		group = {
			tag = "col size-full-0 auto-y",
		},
		groupHeader = {
			tag = "row align-y-center size-full-1000 padding-left-xsmall padding-right-small radius-medium",
		},
		groupHeaderText = {
			tag = "fill auto-y padding-x-small text-body-medium text-align-x-left text-truncate-end content-emphasis",
		},
		groupItems = {
			tag = "clip",
		},
		groupRows = {
			tag = "col gap-xxsmall size-full-0 auto-y",
		},
		header = {
			tag = "size-full-1600",
		},
		headerContent = {
			tag = "size-full-full padding-medium",
		},
		headerDivider = {
			tag = "position-bottom-left anchor-bottom-left size-full-0 auto-y padding-x-large",
		},
		list = {
			tag = "col gap-xsmall size-full-0 auto-y padding-medium",
		},
		separator = {
			-- Draws above the fading pane content.
			ZIndex = 2,
		},
	}

	local hasHeader: { [boolean]: VariantProps } = {
		-- [hasHeader]
		[false] = {
			groupItems = {
				tag = "size-full-0 auto-y",
			},
		},
		[true] = {
			groupRows = {
				tag = "padding-top-xxsmall",
			},
		},
	}

	return { common = common, hasHeader = hasHeader }
end

return function(tokens: Tokens, hasHeader: boolean): PaneVariantProps
	local props = VariantsContext.useVariants("NavigationRailPane", variantsFactory, tokens)
	return composeStyleVariant(props.common, props.hasHeader[hasHeader])
end
