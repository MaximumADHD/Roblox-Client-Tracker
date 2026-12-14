--[[
	The main screen of the Developer storybook.
	Displays the story for the currently selected component.
]]
local Main = script.Parent.Parent.Parent.Parent
local Types = require(Main.Src.Types)
local React = require(Main.Packages.React)
local RoactRodux = require(Main.Packages.RoactRodux)
local Dash = require(Main.Packages.Dash)

local Framework = require(Main.Packages.Framework)
local ContextServices = Framework.ContextServices
local withContext = ContextServices.withContext

local forEach = Dash.forEach
local keys = Dash.keys
local join = Dash.join
local joinDeep = Dash.joinDeep
local mapOne = Dash.mapOne

local sort = table.sort

local UI = Framework.UI
local ScrollingFrame = UI.ScrollingFrame
local StyledDialog = UI.StyledDialog

local Foundation = require(Main.Packages.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local Popover = Foundation.Popover
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens

local Markdown = require(Main.Packages.Markdown)
local MarkdownViewer = Markdown.Components.MarkdownViewer

local GuiService = game:GetService("GuiService")
-- OpenBrowserWindow rejects github.com. External links go through StudioService.
local canOpenInBrowser = require(Main.Src.Redesign.Util.canOpenInBrowser)
local StudioService = canOpenInBrowser.StudioService

local SetLive = require(Main.Src.Actions.SetLive)

local PanelEntry = require(Main.Src.Redesign.Components.PanelEntry)
local PropsList = require(Main.Src.Components.PropsList)
local SelectedStoryRef = require(Main.Src.Redesign.Util.SelectedStoryRef)
local StoryLoader = require(Main.Src.Redesign.Util.StoryLoader)
local StoryTreeUtils = require(Main.Src.Redesign.Util.StoryTreeUtils)
local clearFlagDependents = require(Main.Src.Redesign.Util.clearFlagDependents)
local getControlDefaults = require(Main.Src.Redesign.Util.getControlDefaults)
local StylesList = require(Main.Src.Components.StylesList)
local Controls = require(Main.Src.Redesign.Components.Controls)
local SectionToc = require(Main.Src.Redesign.Components.SectionToc)
local StoryHost = require(Main.Src.Redesign.Components.StoryHost)
local ThemeSwitcher = Framework.Style.ThemeSwitcher

local TestLoader = require(Main.Packages.TestLoader)
local ModuleLoader = TestLoader.ModuleLoader

local STYLE_DESCRIPTION = "These values make up the component's Style table, which can be extended:"

type Props = {
	SelectedStory: Types.StoryItem?,
	PreviewGeneration: number?,
	Plugin: any,
	Tokens: Foundation.Tokens,
}
type State = {
	storyError: string?,
	storyProps: Types.StoryProps?,
	activeSection: string?,
	-- True while the story header is still on screen, so the contents control sits in that row.
	tocDocked: boolean,
	tocExpanded: boolean,
	-- The floating card keeps its own open state, which defaults to open.
	tocFloatingExpanded: boolean,
	-- Matches PreviewGeneration once a flag reload has finished.
	settledGeneration: number?,
	-- GitHub and Changelog call OpenInBrowser, which only works while editing.
	canOpenInBrowser: boolean?,
}

local function sectionLabel(name: any, fallback: string): string
	if typeof(name) == "string" and name ~= "" then
		return name
	end
	return fallback
end

local FFlagEnableLoadModule = game:GetFastFlag("EnableLoadModule")
local FFlagDeveloperStorybookMigrateStyledDialog =
	require(Main.Src.Flags.getFFlagDeveloperStorybookMigrateStyledDialog)()

local StudioFoundation = require(Main.Packages.StudioFoundation)
local StudioFoundationDialog = StudioFoundation.Components.Dialog
local StudioUri = StudioFoundation.Util.StudioUri

-- Padding.Large on both sides and Padding.Small, matching StyledDialog's window width
local DIALOG_HORIZONTAL_PADDING = 2 * 16 + 8
local LIVE_NOT_AVAILABLE_URI = StudioUri.fromWidget("DeveloperStorybook", "LiveNotAvailable")
local OK_URI = StudioUri.child(LIVE_NOT_AVAILABLE_URI, "ok")
local ESCAPE_URI = StudioUri.child(LIVE_NOT_AVAILABLE_URI, "Escape")

local FOUNDATION_DOCS_URL = "https://foundation.roblox.com/components/%s/code/"
local FOUNDATION_GITHUB_URL = "https://github.com/Roblox/foundation/tree/main/modules/foundation/src/Components/%s"
local FOUNDATION_CHANGELOG_URL = "https://github.com/Roblox/foundation/pulls?q=is%%3Apr+in%%3Atitle+%s"

local function getFoundationUrls(
	story: Types.StoryItem?,
	storyName: string?
): { docs: string, github: string, changelog: string }?
	if not story or not story.Script or not storyName then
		return nil
	end
	if not story.Script:FindFirstAncestor("Foundation") then
		return nil
	end
	local componentName = StoryTreeUtils.componentName(storyName)
	-- "ButtonGroup" -> "button-group"
	local slug = componentName:gsub("(%l)(%u)", "%1-%2"):gsub("%s+", "-"):lower()
	return {
		docs = FOUNDATION_DOCS_URL:format(slug),
		github = FOUNDATION_GITHUB_URL:format(componentName),
		changelog = FOUNDATION_CHANGELOG_URL:format(componentName),
	}
end

local SUMMARY_POPOVER_WIDTH = 320

local function SummaryInfo(props: { summary: string, LayoutOrder: number? })
	local open, setOpen = React.useState(false)
	return React.createElement(Popover.Root, {
		isOpen = open,
	}, {
		Anchor = React.createElement(Popover.Anchor, {
			LayoutOrder = props.LayoutOrder,
		}, {
			Button = React.createElement(IconButton, {
				icon = "circle-i",
				variant = ButtonVariant.Utility,
				size = InputSize.XSmall,
				testId = "story-summary-info",
				onActivated = function()
					setOpen(not open)
				end,
			}),
		}),
		Content = React.createElement(Popover.Content, {
			hasArrow = true,
			onPressedOutside = function()
				setOpen(false)
			end,
		}, {
			Body = React.createElement(View, {
				Size = UDim2.fromOffset(SUMMARY_POPOVER_WIDTH, 0),
				tag = "col gap-small auto-y padding-medium",
			}, {
				Title = React.createElement(Text, {
					LayoutOrder = 1,
					Text = "Why this story?",
					tag = "text-align-x-left size-full-0 auto-y text-wrap text-heading-small",
				}),
				Summary = React.createElement(MarkdownViewer, {
					Markdown = props.summary,
					WrapperProps = {
						LayoutOrder = 2,
					},
				}),
			}),
		}),
	})
end

local function renderDocsLink(text: string, url: string, layoutOrder: number, openWithStudio: boolean?)
	return React.createElement(Button, {
		LayoutOrder = layoutOrder,
		text = text,
		icon = "arrow-up-right-from-square",
		variant = ButtonVariant.Utility,
		size = InputSize.Small,
		onActivated = function()
			if openWithStudio and StudioService then
				StudioService:OpenInBrowser_DONOTUSE(url)
			else
				GuiService:OpenBrowserWindow(url)
			end
		end,
	})
end

type TocSection = SectionToc.TocSection

local function hostSection(
	sections: { TocSection },
	getSectionRef: (string) -> any,
	id: string,
	label: string,
	layoutOrder: number,
	child: any,
	fill: boolean?
)
	local ref = getSectionRef(id)
	table.insert(sections, {
		id = id,
		label = label,
		ref = ref,
	})
	local filled = fill == true
	return React.createElement(View, {
		LayoutOrder = layoutOrder,
		ref = ref,
		tag = {
			["col"] = true,
			["size-full-full"] = filled,
			["size-full-0 auto-y"] = not filled,
		},
	}, {
		Section = child,
	})
end

local function renderControls(
	storyProps: Types.StoryProps,
	setControls: (Types.StoryControls) -> (),
	inline: boolean,
	layoutOrder: number
)
	return React.createElement(Controls, {
		Controls = storyProps.definition.controls or {},
		ControlState = storyProps.controls,
		Inline = inline,
		LayoutOrder = layoutOrder,
		SetControls = setControls,
	})
end

local InfoPanel = React.PureComponent:extend("InfoPanel")

function InfoPanel:init()
	self.state = {
		tocDocked = true,
		tocExpanded = false,
		tocFloatingExpanded = true,
		settledGeneration = 0,
		canOpenInBrowser = canOpenInBrowser.canOpenInBrowser(),
	} :: State
	self.sectionRefs = {}
	self.currentSections = {}
	self.scrollRef = React.createRef()
	self.bodyRef = React.createRef()
	self.tocTop, self.setTocTop = React.createBinding(self.props.Tokens.Size.Size_1600)
	self.setTocExpanded = function(expanded: boolean)
		self:setState({
			tocExpanded = expanded,
		})
	end

	self.setTocFloatingExpanded = function(expanded: boolean)
		self:setState({
			tocFloatingExpanded = expanded,
		})
	end
	self.onScriptChange = function()
		if self.props.Live then
			self:updateStory(self.props.SelectedStory)
		end
	end
	self.scrollToSection = function(section)
		local scroller = self.scrollRef.current
		local target = section.ref.current
		self:setState({
			activeSection = section.id,
		})
		if not scroller or not target then
			return
		end
		local delta = target.AbsolutePosition.Y - scroller.AbsolutePosition.Y
		scroller.CanvasPosition = Vector2.new(0, math.max(0, scroller.CanvasPosition.Y + delta))
	end
	self.onScrollUpdate = function()
		local scroller = self.scrollRef.current
		local sections = self.currentSections
		if not scroller or not sections or #sections < 2 then
			return
		end
		local canvasHeight = math.round(scroller.AbsoluteCanvasSize.Y)
		local overflows = canvasHeight > math.round(scroller.AbsoluteSize.Y)
		local atBottom = overflows and math.round(scroller.CanvasPosition.Y + scroller.AbsoluteSize.Y) >= canvasHeight
		local activeId = nil
		if atBottom then
			activeId = sections[#sections].id
		else
			local top = scroller.AbsolutePosition.Y + self.props.Tokens.Padding.Small
			for _, section in sections do
				local inst = section.ref.current
				if inst and inst.AbsolutePosition.Y <= top then
					activeId = section.id
				end
			end
		end
		activeId = activeId or sections[1].id
		local docked = self:isTocDocked()
		if activeId ~= self.state.activeSection or docked ~= self.state.tocDocked then
			self:setState({
				activeSection = activeId,
				tocDocked = docked,
			})
		end
	end
end

-- The contents control stays in the header until that header has scrolled off.
function InfoPanel:isTocDocked(): boolean
	local header = self:getSectionRef("header").current
	local scroller = self.scrollRef.current
	if not header or not scroller then
		return true
	end
	return header.AbsolutePosition.Y + header.AbsoluteSize.Y
		>= scroller.AbsolutePosition.Y + self.props.Tokens.Padding.Small
end

function InfoPanel:syncTocAnchor(header: GuiObject)
	local body = self.bodyRef.current
	if body then
		local top = header.AbsolutePosition.Y
			+ header.AbsoluteSize.Y
			- body.AbsolutePosition.Y
			+ self.props.Tokens.Padding.Small
		self.setTocTop(math.max(0, top))
	end
	local docked = self:isTocDocked()
	if docked ~= self.state.tocDocked then
		self:setState({
			tocDocked = docked,
		})
	end
end

function InfoPanel:getSectionRef(id: string)
	local ref = self.sectionRefs[id]
	if not ref then
		ref = React.createRef()
		self.sectionRefs[id] = ref
	end
	return ref
end

function InfoPanel:didMount()
	ModuleLoader:connect(self.onScriptChange)
	self.unbindCanOpen = canOpenInBrowser.bindCanOpenInBrowser(function()
		self:setState({
			canOpenInBrowser = canOpenInBrowser.canOpenInBrowser(),
		})
	end)
	if self.props.SelectedStory then
		-- Avoid a breakpoint or yield in the scripts we are requiring from propagating a NoYield error up through React
		spawn(function()
			self:updateStory(self.props.SelectedStory)
		end)
	end
end

function InfoPanel:cleanupStory(storyProps: Types.StoryProps?)
	if storyProps and storyProps.definition.destroy then
		local destroy = storyProps.definition.destroy
		-- Clear first so a selection change followed by unmount does not run it twice.
		storyProps.definition.destroy = nil
		destroy(storyProps)
	end
end

function InfoPanel:willUnmount()
	ModuleLoader:disconnect(self.onScriptChange)
	if self.unbindCanOpen then
		self.unbindCanOpen()
	end
	self:cleanupStory(self.state.storyProps)
end

function InfoPanel:didUpdate(prevProps: Props)
	local props = self.props
	local story = props.SelectedStory
	if prevProps.SelectedStory ~= story then
		self:setState({
			storyError = React.None,
		})
		self:cleanupStory(self.state.storyProps)
		-- Avoid a breakpoint or yield in the scripts we are requiring from propagating a NoYield error up through React
		spawn(function()
			self:updateStory(story)
		end)
	elseif prevProps.PreviewGeneration ~= props.PreviewGeneration then
		local generation = props.PreviewGeneration
		-- A folder, a broken storybook, or an empty selection never finishes the reload
		-- below. Settle immediately so the next real story is not left hidden.
		if story and story.Script and not story.StorybookLoadError then
			self:cleanupStory(self.state.storyProps)
			-- The story host is already unmounted by this render. Drop modules only after that.
			spawn(function()
				clearFlagDependents()
				self:updateStory(story, true, generation)
			end)
		else
			self:setState({
				settledGeneration = generation,
			})
		end
	end
end

function InfoPanel:setControls(changes: Types.StoryControls)
	self:setState({
		storyProps = joinDeep(self.state.storyProps, {
			controls = changes,
		}),
	})
end

-- Asynchronously load the next story and update our state with the result
function InfoPanel:updateStory(storyItem: Types.StoryItem, preserveView: boolean?, generation: number?)
	-- Selection loads have no generation of their own. Catch up to the latest flag
	-- reload so a toggle made while nothing was loadable cannot hide this story.
	local requestedGeneration = if generation ~= nil then generation else self.props.PreviewGeneration

	-- before(), ModuleLoader:load, and create can yield. A newer selection or flag
	-- reload may have started by the time this one resumes, and applying it would
	-- put the previous story back on screen.
	local function isCurrent(): boolean
		return self.props.SelectedStory == storyItem and self.props.PreviewGeneration == requestedGeneration
	end

	if not isCurrent() then
		return
	end

	if not storyItem then
		self:setState({
			storyError = React.None,
			storyProps = React.None,
			settledGeneration = requestedGeneration,
		})
		return
	end

	if storyItem.StorybookLoadError then
		warn("Storybook load failed", storyItem.StorybookLoadError)
		self:setState({
			storyError = storyItem.StorybookLoadError,
			storyProps = React.None,
			settledGeneration = requestedGeneration,
		})
		return
	end

	if not storyItem.Script then
		self:setState({
			storyError = React.None,
			storyProps = React.None,
			settledGeneration = requestedGeneration,
		})
		return
	end
	local ok, err = xpcall(function()
		local storyDefinition = StoryLoader.loadDefinition(storyItem, isCurrent)
		if storyDefinition == nil then
			return
		end
		local controls = {}
		if preserveView and self.state.storyProps and self.state.storyProps.controls then
			controls = self.state.storyProps.controls
		elseif storyDefinition.controls then
			controls = getControlDefaults(storyDefinition.controls)
		end
		local storyProps = {
			controls = controls,
			setControls = function(changes)
				self:setControls(changes)
			end,
			storybook = storyItem.Storybook,
			script = storyItem.Script,
			definition = storyDefinition,
			story = storyDefinition.story,
		}
		if not isCurrent() then
			return
		end
		if storyDefinition.create then
			storyDefinition.create(storyProps)
		end
		if not isCurrent() then
			self:cleanupStory(storyProps)
			return
		end
		if preserveView then
			self:setState({
				storyError = React.None,
				storyProps = storyProps,
				settledGeneration = requestedGeneration,
			})
		else
			self.setTocTop(self.props.Tokens.Size.Size_1600)
			self:setState({
				storyError = React.None,
				storyProps = storyProps,
				activeSection = React.None,
				tocDocked = true,
				settledGeneration = requestedGeneration,
			})
		end
	end, function(err)
		return tostring(err) .. "\n" .. debug.traceback()
	end)
	if not ok then
		if not isCurrent() then
			return
		end
		warn("Story render failed", err)
		self:setState({
			storyError = err,
			storyProps = React.None,
			settledGeneration = requestedGeneration,
		})
	end
end

-- StoryHost re-renders its story whenever StoryProps is a new table.
function InfoPanel:getSubStoryProps(
	storyProps: Types.StoryProps,
	key: string | number,
	story: Types.Story
): Types.StoryProps
	if storyProps ~= self.subStoryPropsBase then
		self.subStoryPropsBase = storyProps
		self.subStoryPropsByKey = {}
	end
	local subStoryProps = self.subStoryPropsByKey[key]
	if subStoryProps == nil then
		subStoryProps = join(storyProps, {
			story = StoryLoader.getRoactComponent(story),
			key = key,
		})
		self.subStoryPropsByKey[key] = subStoryProps
	end
	return subStoryProps
end

function InfoPanel:render()
	local props = self.props
	local state = self.state
	local order = 0
	local function nextOrder()
		order = order + 1
		return order
	end

	local applyingFlags = (props.PreviewGeneration or 0) ~= (state.settledGeneration or 0)

	if self.state.storyError and not applyingFlags then
		return React.createElement(ScrollingFrame, {
			CanvasSize = UDim2.fromScale(1, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
		}, {
			Content = React.createElement(View, {
				tag = "size-full-0 auto-y padding-medium",
			}, {
				Prompt = React.createElement(Text, {
					Text = "An error occurred when loading the story:\n\n" .. self.state.storyError,
					tag = "Error auto-xy text-wrap text-align-x-left",
				}),
			}),
		})
	end

	local storyProps: Types.StoryProps? = state.storyProps

	if not storyProps then
		return React.createElement(View, {
			tag = "col align-x-center align-y-center gap-medium size-full-full",
		}, {
			Banner = React.createElement(View, {
				LayoutOrder = 1,
				tag = "row align-x-center align-y-center size-2400-2400 radius-circle bg-shift-200",
			}, {
				Icon = React.createElement(Icon, {
					name = "book-open",
					size = IconSize.XXLarge,
				}),
			}),
			Prompt = React.createElement(Text, {
				LayoutOrder = 2,
				Text = "Select a story from the tree",
				tag = "auto-xy",
			}),
		})
	end

	-- TODO CLI-42235: Luau If you return from inside a narrowing statement, the code below it should exclude narrowed type
	local definitelyStoryProps = storyProps :: Types.StoryProps

	local definition = definitelyStoryProps.definition
	local docs = definition.docs

	local foundationUrls = getFoundationUrls(props.SelectedStory, definition.name)
	local canOpenExternal = self.state.canOpenInBrowser == true
	local docsUrl = if foundationUrls then foundationUrls.docs else nil
	local githubUrl = if foundationUrls and canOpenExternal then foundationUrls.github else nil
	local changelogUrl = if foundationUrls and canOpenExternal then foundationUrls.changelog else nil

	local sections: { TocSection } = {}
	local function getSectionRef(id: string)
		return self:getSectionRef(id)
	end
	local function setControls(changes: Types.StoryControls)
		self:setControls(changes)
	end

	local headerOrder = nextOrder()
	local children = {}

	local hasControls = mapOne(definitelyStoryProps.controls) ~= nil

	-- Controls fold into the main story, or else into a sub-story named Playground.
	local playgroundKey = nil
	if hasControls and not definition.story and definition.stories then
		playgroundKey = mapOne(definition.stories, function(subDefinition, key)
			if subDefinition.story and (subDefinition.name == "Playground" or key == "Playground") then
				return key
			end
			return nil
		end)
	end

	if hasControls and not definition.story and playgroundKey == nil then
		local layoutOrder = nextOrder()
		children.Controls = hostSection(
			sections,
			getSectionRef,
			"controls",
			"Controls",
			layoutOrder,
			renderControls(definitelyStoryProps, setControls, false, layoutOrder)
		)
	end

	if definition.story then
		local layoutOrder = nextOrder()
		children.Story = hostSection(
			sections,
			getSectionRef,
			"story",
			"Story",
			layoutOrder,
			if applyingFlags
				then nil
				else React.createElement(StoryHost, {
					StoryRef = SelectedStoryRef,
					LayoutOrder = layoutOrder,
					Controls = if hasControls then renderControls(definitelyStoryProps, setControls, true, 1) else nil,
					StoryProps = definitelyStoryProps,
					ColorMode = props.ColorMode or ThemeSwitcher.getThemeName(),
					ThemeName = props.ThemeName,
					Platform = props.Platform,
					Settings = props.Settings,
					FixedSize = definitelyStoryProps.storybook.fixedSize,
				}),
			definitelyStoryProps.storybook.fixedSize
		)
	end

	if definition.stories then
		local subStoryKeys = keys(definition.stories)
		sort(subStoryKeys)
		forEach(subStoryKeys, function(key: string | number)
			local subDefinition = definition.stories[key]
			if not subDefinition.story then
				print("Skipping story that is currently false:", key)
				return
			end
			local layoutOrder = nextOrder()
			children["Story " .. key] = hostSection(
				sections,
				getSectionRef,
				"story:" .. tostring(key),
				sectionLabel(subDefinition.name, tostring(key)),
				layoutOrder,
				if applyingFlags
					then nil
					else React.createElement(StoryHost, {
						StoryRef = SelectedStoryRef,
						FixedSize = definitelyStoryProps.storybook.fixedSize,
						Name = subDefinition.name,
						Summary = subDefinition.summary,
						LayoutOrder = layoutOrder,
						Controls = if key == playgroundKey
							then renderControls(definitelyStoryProps, setControls, true, 1)
							else nil,
						StoryProps = self:getSubStoryProps(definitelyStoryProps, key, subDefinition.story),
						ColorMode = props.ColorMode or ThemeSwitcher.getThemeName(),
						ThemeName = props.ThemeName,
						Platform = props.Platform,
						Settings = props.Settings,
					}),
				definitelyStoryProps.storybook.fixedSize
			)
		end)
	end

	if docs and docs.Props then
		local layoutOrder = nextOrder()
		children.Props = hostSection(
			sections,
			getSectionRef,
			"props",
			"Props",
			layoutOrder,
			React.createElement(PropsList, {
				Header = "Props",
				LayoutOrder = layoutOrder,
				Props = docs.Props,
			})
		)
	end
	if docs and docs.Style then
		local stylesOrder = nextOrder()
		children.Styles = hostSection(
			sections,
			getSectionRef,
			"styles",
			"Styles",
			stylesOrder,
			React.createElement(StylesList, {
				Header = "Styles",
				LayoutOrder = stylesOrder,
				ComponentName = definition.name,
			})
		)
		local styleValuesOrder = nextOrder()
		children.StyleValues = hostSection(
			sections,
			getSectionRef,
			"styleValues",
			"Style Values",
			styleValuesOrder,
			React.createElement(PropsList, {
				Header = "Style Values",
				Description = STYLE_DESCRIPTION,
				LayoutOrder = styleValuesOrder,
				Props = docs.Style,
			})
		)
	end

	local headerRef = self:getSectionRef("header")

	local showToc = #sections >= 1
	self.currentSections = sections
	local activeId = self.state.activeSection
	if showToc then
		local activeFound = false
		for _, section in sections do
			if section.id == activeId then
				activeFound = true
				break
			end
		end
		if not activeFound then
			activeId = sections[1].id
		end
	end

	local summary = definition.summary
	local summaryInfo = if typeof(summary) == "string" and summary ~= ""
		then React.createElement(SummaryInfo, {
			summary = summary,
		})
		else nil
	local headerActions = nil
	if docsUrl or githubUrl or changelogUrl or (showToc and state.tocDocked) then
		headerActions = React.createElement(View, {
			tag = "row items-center gap-small auto-xy",
		}, {
			Docs = if docsUrl then renderDocsLink("Docs", docsUrl, 1) else nil,
			Props = if docsUrl then renderDocsLink("Props", docsUrl .. "#props", 2) else nil,
			Github = if githubUrl then renderDocsLink("GitHub", githubUrl, 3, true) else nil,
			Changelog = if changelogUrl then renderDocsLink("Changelog", changelogUrl, 4, true) else nil,
			Toc = if showToc and state.tocDocked
				then React.createElement(SectionToc, {
					placement = "header",
					LayoutOrder = 5,
					sections = sections,
					activeId = activeId,
					expanded = state.tocExpanded,
					onExpandedChange = self.setTocExpanded,
					onSelect = self.scrollToSection,
				})
				else nil,
		})
	end
	children.Header = React.createElement(View, {
		LayoutOrder = headerOrder,
		ref = headerRef,
		onAbsolutePositionChanged = function(rbx)
			self:syncTocAnchor(rbx)
		end,
		onAbsoluteSizeChanged = function(rbx)
			self:syncTocAnchor(rbx)
		end,
		tag = "col size-full-0 auto-y",
	}, {
		Section = React.createElement(PanelEntry, {
			IsTitle = true,
			Header = definition.name,
			HeaderBeside = summaryInfo,
			HeaderAction = headerActions,
			LayoutOrder = headerOrder,
		}),
	})

	local main

	if definitelyStoryProps.storybook.fixedSize then
		main = React.createElement(View, {
			LayoutOrder = 1,
			tag = "col fill gap-medium size-full-0 auto-y",
			ref = SelectedStoryRef,
		}, children)
	else
		main = React.createElement(ScrollingFrame, {
			LayoutOrder = 1,
			CanvasSize = UDim2.fromScale(1, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ForwardRef = self.scrollRef,
			OnScrollUpdate = self.onScrollUpdate,
		}, {
			Content = React.createElement(View, {
				tag = "col gap-medium size-full-0 auto-y",
				ref = SelectedStoryRef,
			}, children),
		})
	end

	return React.createElement(View, {
		tag = "flex-fill size-full-full clip",
	}, {
		Body = React.createElement(View, {
			tag = "size-full",
			ref = self.bodyRef,
		}, {
			Main = React.createElement(View, {
				tag = "col flex-fill size-full",
			}, {
				Main = main,
			}),
			Toc = if showToc
				then React.createElement(SectionToc, {
					placement = "float",
					docked = state.tocDocked,
					top = self.tocTop,
					sections = sections,
					activeId = activeId,
					expanded = if state.tocDocked then state.tocExpanded else state.tocFloatingExpanded,
					onExpandedChange = if state.tocDocked then self.setTocExpanded else self.setTocFloatingExpanded,
					onSelect = self.scrollToSection,
				})
				else nil,
		}),
		Dialog = if FFlagDeveloperStorybookMigrateStyledDialog
			then if props.Live and not FFlagEnableLoadModule
				then React.createElement(StudioFoundationDialog, {
					uri = LIVE_NOT_AVAILABLE_URI,
					type = "Default",
					title = nil,
					windowTitle = "Live Not Available",
					modal = false,
					width = 400 + DIALOG_HORIZONTAL_PADDING,
					primaryAction = {
						uri = OK_URI,
						text = "OK",
						onActivated = self.props.disableLive,
					},
					escapeAction = {
						uri = ESCAPE_URI,
						onClose = self.props.disableLive,
					},
				}, {
					Contents = React.createElement(
						"Frame",
						{
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 120),
						},
						React.createElement(Text, {
							Text = "To use Live mode, please set FFlagEnableLoadModule to True in your local build.\n\nWhen Live mode is enabled, any changes you make to scripts in Studio are immediately reflected in Storybook without having to reload.",
							tag = "size-full-0 auto-y text-wrap text-align-x-left content-action-alert",
						})
					),
				})
				else nil
			else React.createElement(StyledDialog, {
				Style = "Alert",
				Enabled = props.Live and not FFlagEnableLoadModule,
				Title = "Live Not Available",
				MinContentSize = Vector2.new(400, 120),
				Buttons = {
					{ Key = "ok", Text = "OK" },
				},
				OnButtonPressed = self.props.disableLive,
				OnClose = self.props.disableLive,
			}, {
				Contents = React.createElement(Text, {
					Text = "To use Live mode, please set FFlagEnableLoadModule to True in your local build.\n\nWhen Live mode is enabled, any changes you make to scripts in Studio are immediately reflected in Storybook without having to reload.",
					tag = "size-full-0 auto-y text-wrap text-align-x-left content-action-alert",
				}),
			}),
	})
end

local function withTokens(Component)
	return function(props)
		local tokens = useTokens()
		return React.createElement(
			Component,
			join(props, {
				Tokens = tokens,
			})
		)
	end
end

InfoPanel = withContext({
	Plugin = ContextServices.Plugin,
})(InfoPanel)

-- Keep outside withContext, which iterates the component it wraps and would call a function.
InfoPanel = withTokens(InfoPanel)

InfoPanel = RoactRodux.connect(function(state)
	return {
		Platform = state.Stories.platform,
		ColorMode = state.Stories.colorMode,
		ThemeName = state.Stories.themeName,
		SelectedStory = state.Stories.selectedStory,
		Live = state.Stories.live,
		Settings = state.Stories.settings,
		PreviewGeneration = state.Stories.previewGeneration,
	}
end, function(dispatch)
	return {
		disableLive = function()
			dispatch(SetLive(false))
		end,
	}
end)(InfoPanel)

return InfoPanel
