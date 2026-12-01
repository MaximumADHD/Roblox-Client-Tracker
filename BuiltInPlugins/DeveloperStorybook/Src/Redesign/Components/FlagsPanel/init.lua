--[[
	Hosts the Foundation Flags story in the sidebar.

	The story mutates the Flags table that other stories read, so this loads that
	module instead of the plugin's own Foundation copy.
]]
local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)
local RoactRodux = require(Main.Packages.RoactRodux)

local Framework = require(Main.Packages.Framework)
local ThemeSwitcher = Framework.Style.ThemeSwitcher

local Foundation = require(Main.Packages.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local TextInput = Foundation.TextInput
local ScrollView = Foundation.ScrollView
local InputSize = Foundation.Enums.InputSize
local Visibility = Foundation.Enums.Visibility

local Dash = require(Main.Packages.Dash)
local join = Dash.join

local Types = require(Main.Src.Types)
local FlagsLookup = require(Main.Src.Redesign.Util.FlagsLookup)
local StoryLoader = require(Main.Src.Redesign.Util.StoryLoader)
local StoryTreeUtils = require(Main.Src.Redesign.Util.StoryTreeUtils)
local canOpenInBrowser = require(Main.Src.Redesign.Util.canOpenInBrowser)
local StoryHost = require(Main.Src.Redesign.Components.StoryHost)
local PreviewFlagsChanged = require(Main.Src.Actions.PreviewFlagsChanged)

local SCROLL_VIEW_LAYOUT = {
	FillDirection = Enum.FillDirection.Vertical,
	SortOrder = Enum.SortOrder.LayoutOrder,
	HorizontalFlex = Enum.UIFlexAlignment.Fill,
}

local SCROLL_VIEW_PROPS = {
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.new(),
	ScrollingDirection = Enum.ScrollingDirection.Y,
	scrollBarVisibility = Visibility.Auto,
}

type FlagsStoryProps = Types.StoryProps & {
	componentName: string,
	searchText: string,
	inset: boolean,
	onFlagsChanged: () -> (),
	onMatchCount: (count: number) -> (),
}

local function loadFlagsStory(item: Types.StoryItem)
	local storybook = item.Storybook
	if not storybook or not item.Script then
		error("Flags story has no storybook")
	end
	local definition = StoryLoader.loadDefinition(item)
	if definition.story == nil then
		error("Flags story did not return a story component")
	end
	return {
		controls = {},
		setControls = function() end,
		theme = "",
		colorMode = "",
		themeName = "",
		definition = definition,
		storybook = storybook,
		script = item.Script,
		story = definition.story,
	}
end

-- Flag keys are named after the component, so "Accordion.Item" searches as "Accordion".
local function componentOnView(story: Types.StoryItem?): string
	if story == nil or story.Script == nil or story.Name == "" then
		return ""
	end
	return StoryTreeUtils.componentName(story.Name)
end

local function searchCaption(componentName: string, searchText: string, matchCount: number?): string?
	if searchText == "" or matchCount == nil then
		return nil
	end
	local prefilled = componentName ~= "" and searchText == componentName
	if prefilled and matchCount > 0 then
		return `Showing flags for {componentName}`
	elseif prefilled then
		return `No flags seem to apply to {componentName}. Clear the search to inspect all flags.`
	elseif matchCount == 0 then
		return "No matching flags."
	end
	return nil
end

local function FlagsPanel(props: {
	stories: { Types.StoryItem },
	selectedStory: Types.StoryItem?,
	colorMode: string?,
	themeName: string,
	platform: string,
	settings: Types.Settings,
	reloadPreview: () -> (),
	onHasMatchingFlagsChange: ((boolean) -> ())?,
})
	local storyProps, setStoryProps = React.useState<<Types.StoryProps?>>(nil)
	local loadError, setLoadError = React.useState<<string?>>(nil)
	local storyRef = React.useRef<<Instance?>>(nil)
	-- The Flags story snapshots RunService:IsEdit() when it is required. Reload it
	-- when Play or Run starts so its open button is captured again.
	local canOpenExternal = canOpenInBrowser.useCanOpenInBrowser()

	React.useEffect(function()
		local alive = true
		local item = FlagsLookup.findFlagsStory(props.stories)
		if not item then
			setStoryProps(nil)
			setLoadError(nil)
			return
		end
		-- Requiring the story can yield, and a breakpoint in it must not surface as a React NoYield.
		spawn(function()
			local ok, result = xpcall(function()
				return loadFlagsStory(item)
			end, function(err)
				return tostring(err) .. "\n" .. debug.traceback()
			end)
			if not alive then
				return
			end
			if ok then
				setStoryProps(result)
				setLoadError(nil)
			else
				setStoryProps(nil)
				setLoadError(result)
			end
		end)
		return function()
			alive = false
		end
	end, { props.stories, canOpenExternal })

	local componentName = componentOnView(props.selectedStory)
	local searchText, setSearchText = React.useState(componentName)
	local matchReport, setMatchReport = React.useState<<{ query: string, count: number }?>>(nil)
	local hasMatchingFlags, setHasMatchingFlags = React.useState(false)
	-- Follow the component on view. Typing sticks until that component changes.
	React.useEffect(function()
		setHasMatchingFlags(false)
		if componentName ~= "" then
			setSearchText(componentName)
		end
	end, { componentName })

	local onHasMatchingFlagsChange = props.onHasMatchingFlagsChange
	React.useEffect(function()
		if onHasMatchingFlagsChange then
			onHasMatchingFlagsChange(hasMatchingFlags)
		end
	end, { hasMatchingFlags, onHasMatchingFlagsChange })

	local reloadPreviewRef = React.useRef(props.reloadPreview)
	reloadPreviewRef.current = props.reloadPreview
	local reportMatchCountRef = React.useRef(function(_count: number) end)
	reportMatchCountRef.current = function(count: number)
		setMatchReport({
			query = searchText,
			count = count,
		})
		if componentName ~= "" and searchText == componentName then
			setHasMatchingFlags(count > 0)
		end
	end

	local hostedStoryProps = React.useMemo(function(): FlagsStoryProps?
		if storyProps == nil then
			return nil
		end
		return join(storyProps, {
			-- The story filters on this and skips its own field. Other hosts omit it.
			componentName = componentName,
			searchText = searchText,
			-- Sidebar already pads the column. The story padding would inset the field.
			inset = false,
			onFlagsChanged = function()
				reloadPreviewRef.current()
			end,
			onMatchCount = function(count: number)
				reportMatchCountRef.current(count)
			end,
		})
	end, { storyProps, componentName, searchText })

	local body
	if loadError or not hostedStoryProps then
		body = React.createElement(Text, {
			Text = if loadError
				then "An error occurred when loading flags:\n\n" .. loadError
				else "Flags story is not in this place.",
			testId = "flags-panel-status",
			tag = {
				["auto-xy text-wrap text-align-x-left"] = true,
				["content-action-alert"] = loadError ~= nil,
				["content-muted"] = loadError == nil,
			},
		})
	else
		body = React.createElement(ScrollView, {
			tag = "size-full-full",
			layout = SCROLL_VIEW_LAYOUT,
			scroll = SCROLL_VIEW_PROPS,
		}, {
			Story = React.createElement(StoryHost, {
				Bare = true,
				LayoutOrder = 1,
				StoryProps = hostedStoryProps,
				ColorMode = props.colorMode or ThemeSwitcher.getThemeName(),
				ThemeName = props.themeName,
				Platform = props.platform,
				Settings = props.settings,
				StoryRef = storyRef,
			}),
		})
	end

	local reportedCount = if matchReport and matchReport.query == searchText then matchReport.count else nil
	local caption = searchCaption(componentName, searchText, reportedCount)

	return React.createElement(View, {
		ref = storyRef,
		tag = "col gap-medium size-full-full",
		testId = "flags-panel",
	}, {
		-- Same slot as the story tree search: full column width, above the scrolling list.
		Search = if hostedStoryProps
			then React.createElement(View, {
				LayoutOrder = 1,
				tag = "col gap-xsmall size-full-0 auto-y",
			}, {
				Input = React.createElement(TextInput, {
					LayoutOrder = 1,
					iconLeading = "magnifying-glass",
					label = "",
					size = InputSize.Small,
					width = UDim.new(1, 0),
					placeholder = "Search...",
					text = searchText,
					onChanged = setSearchText,
					iconTrailing = {
						name = "circle-x",
						onActivated = function()
							setSearchText("")
						end,
					},
				}),
				Caption = if caption
					then React.createElement(Text, {
						LayoutOrder = 2,
						Text = caption,
						testId = "flags-search-caption",
						tag = "auto-xy text-body-small text-wrap text-align-x-left content-muted",
					})
					else nil,
			})
			else nil,
		Body = React.createElement(View, {
			LayoutOrder = 2,
			tag = "fill size-full-0",
		}, {
			Content = body,
		}),
	})
end

return RoactRodux.connect(function(state)
	return {
		stories = state.Stories.stories,
		selectedStory = state.Stories.selectedStory,
		colorMode = state.Stories.colorMode,
		themeName = state.Stories.themeName,
		platform = state.Stories.platform,
		settings = state.Stories.settings,
	}
end, function(dispatch)
	return {
		reloadPreview = function()
			dispatch(PreviewFlagsChanged())
		end,
	}
end)(FlagsPanel)
