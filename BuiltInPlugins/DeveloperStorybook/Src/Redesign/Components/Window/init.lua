local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)
local RoactRodux = require(Main.Packages.RoactRodux)

local Framework = require(Main.Packages.Framework)

local UI = Framework.UI
local SplitPane = UI.SplitPane

local FilterTree = require(Main.Src.Components.FilterTree)
local FlagsPanel = require(Main.Src.Redesign.Components.FlagsPanel)
local StoryTree = require(Main.Src.Redesign.Components.StoryTree)
local TopBar = require(Main.Src.Redesign.Components.TopBar)
local InfoPanel = require(Main.Src.Redesign.Components.InfoPanel)

local Foundation = require(Main.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Tooltip = Foundation.Tooltip
local InputSize = Foundation.Enums.InputSize
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant

local useEasedNumber = require(Main.Src.Redesign.Util.useEasedNumber)

local DEFAULT_SIDEBAR_WIDTH = 300

local SIDEBAR_TABS = {
	{ id = "stories", text = "Stories", icon = "book-open" },
	{ id = "flags", text = "Flags", icon = "flag" },
}

-- Foundation.Tabs sits in a scroll frame that lays out at height 0 when
-- FoundationUnifiedScrimScrolling is off, so the buttons cannot be clicked.
local function SidebarTabs(props: {
	activeId: string,
	onActivated: (string) -> (),
	LayoutOrder: number?,
	hasMatchingFlags: boolean?,
	showFlagsTab: boolean,
})
	-- Call before the early return so toggling the Flags tab does not change hook order.
	local tokens = useTokens()

	-- A lone Stories tab is not a tab. Hide the bar with the Flags tab.
	if not props.showFlagsTab then
		return nil
	end

	local tabs = {}
	for index, tab in SIDEBAR_TABS do
		local active = props.activeId == tab.id
		tabs[tab.id] = React.createElement(View, {
			LayoutOrder = index,
			testId = "sidebar-tabs--item-" .. tab.id,
			onActivated = function()
				props.onActivated(tab.id)
			end,
			tag = "col align-x-center fill gap-xsmall size-full-0 auto-y padding-top-small",
		}, {
			Label = React.createElement(View, {
				LayoutOrder = 1,
				tag = "row align-x-center align-y-center gap-xsmall auto-xy",
			}, {
				Icon = React.createElement(Icon, {
					LayoutOrder = 1,
					name = tab.icon,
					size = IconSize.Small,
					style = if active then tokens.Color.Content.Default else tokens.Color.Content.Muted,
				}),
				Text = React.createElement(Text, {
					LayoutOrder = 2,
					Text = tab.text,
					tag = {
						["auto-xy text-label-medium"] = true,
						["content-default"] = active,
						["content-muted"] = not active,
					},
				}),
				Warning = if tab.id == "flags" and props.hasMatchingFlags
					then React.createElement(Tooltip, {
						LayoutOrder = 3,
						title = "In view component is Flagged.",
					}, {
						Icon = React.createElement(Icon, {
							name = "triangle-exclamation",
							size = IconSize.Small,
							style = tokens.Color.System.Alert,
							testId = "sidebar-tabs--flags-warning",
						}),
					})
					else nil,
			}),
			Indicator = React.createElement(View, {
				LayoutOrder = 2,
				Size = UDim2.new(1, 0, 0, if active then tokens.Stroke.Thicker else tokens.Stroke.Standard),
				backgroundStyle = if active then tokens.Color.System.Contrast else tokens.Color.Stroke.Default,
			}),
		})
	end

	return React.createElement(View, {
		LayoutOrder = props.LayoutOrder,
		tag = "row size-full-0 auto-y",
		testId = "sidebar-tabs",
	}, tabs)
end

local function SidebarToggle(props: { expanded: boolean, onActivated: () -> () })
	return React.createElement(Tooltip, {
		title = if props.expanded then "Collapse sidebar" else "Expand sidebar",
	}, {
		Button = React.createElement(IconButton, {
			icon = {
				name = "sidebar",
				variant = if props.expanded then IconVariant.Filled else IconVariant.Regular,
			},
			size = InputSize.Small,
			testId = "sidebar-toggle",
			onActivated = props.onActivated,
		}),
	})
end

type SideBarProps = {
	topPadding: number?,
	layoutWidth: number,
	onCollapse: () -> (),
	showFlagsTab: boolean,
}

local function SideBar(props: SideBarProps)
	local padding = props.topPadding or 0
	local tokens = useTokens()
	local activeTab, setActiveTab = React.useState("stories")
	local hasMatchingFlags, setHasMatchingFlags = React.useState(false)
	local showFlagsTab = props.showFlagsTab ~= false
	-- Keep the last Flags selection so turning the tab back on returns to it.
	local shownTab = if showFlagsTab then activeTab else "stories"
	-- Fixed width so the tree does not reflow while the pane eases narrower.
	return React.createElement(View, {
		tag = "size-full-full clip bg-surface-100",
	}, {
		Content = React.createElement(View, {
			Size = UDim2.new(0, math.max(props.layoutWidth, tokens.Size.Size_1000), 1, 0),
			padding = {
				top = UDim.new(0, padding + tokens.Padding.Small),
				left = UDim.new(0, tokens.Padding.Small),
				bottom = UDim.new(0, tokens.Padding.Small),
				right = UDim.new(0, tokens.Padding.Small),
			},
			tag = "col gap-medium",
		}, {
			Toolbar = React.createElement(TopBar, {
				LayoutOrder = 1,
				TrailingAction = React.createElement(SidebarToggle, {
					expanded = true,
					onActivated = props.onCollapse,
				}),
			}),
			Tabs = React.createElement(SidebarTabs, {
				LayoutOrder = 2,
				activeId = shownTab,
				hasMatchingFlags = hasMatchingFlags,
				showFlagsTab = showFlagsTab,
				onActivated = setActiveTab,
			}),
			-- Both pages stay mounted so the tree scroll and the flags story survive tab switches.
			Panel = React.createElement(View, {
				LayoutOrder = 3,
				tag = "fill size-full-0",
			}, {
				Stories = React.createElement(View, {
					Visible = shownTab == "stories",
					tag = "col gap-medium size-full-full",
				}, {
					FilterInput = React.createElement(FilterTree, {
						LayoutOrder = 1,
					}),
					TreeArea = React.createElement(View, {
						LayoutOrder = 2,
						tag = "fill size-full-0",
					}, {
						Tree = React.createElement(StoryTree),
					}),
				}),
				Flags = React.createElement(View, {
					Visible = shownTab == "flags",
					tag = "size-full-full",
				}, {
					Flags = React.createElement(FlagsPanel, {
						onHasMatchingFlagsChange = setHasMatchingFlags,
					}),
				}),
			}),
		}),
	})
end

local ConnectedSideBar = RoactRodux.connect(function(state)
	return {
		showFlagsTab = state.Stories.showFlagsTab,
	}
end)(SideBar)

-- Narrow stand-in for SideBar. Same SplitPane child slot, so ContentPanel is not remounted.
local function CollapsedRail(props: { topPadding: number?, onExpand: () -> () })
	local tokens = useTokens()
	return React.createElement(View, {
		padding = {
			top = UDim.new(0, (props.topPadding or 0) + tokens.Padding.Small),
		},
		tag = "col items-center size-full bg-surface-100",
	}, {
		SidebarToggle = React.createElement(SidebarToggle, {
			expanded = false,
			onActivated = props.onExpand,
		}),
	})
end

function Window(props: { sideBarPadding: number? })
	local tokens = useTokens()
	local minPaneWidth = tokens.Size.Size_2500
	local railWidth = tokens.Size.Size_1000
	local sidebarExpanded, setSidebarExpanded = React.useState(true)
	local paneSizes, setPaneSizes = React.useState({
		UDim.new(0, DEFAULT_SIDEBAR_WIDTH),
		UDim.new(1, -DEFAULT_SIDEBAR_WIDTH),
	})
	local dragging = React.useRef(false)
	local expandedWidth = paneSizes[1].Offset
	local targetWidth = if sidebarExpanded then expandedWidth else railWidth
	local easedWidth = useEasedNumber(targetWidth, dragging)
	local paneWidth = math.floor(easedWidth + 0.5)
	local showRail = not sidebarExpanded and paneWidth <= railWidth

	-- ContentPanel stays the second SplitPane child in both states. Swapping the
	-- root for a different tree would remount InfoPanel and reload the story.
	local sidebar = if showRail
		then React.createElement(CollapsedRail, {
			key = "Sidebar",
			topPadding = props.sideBarPadding,
			onExpand = function()
				setSidebarExpanded(true)
			end,
		})
		else React.createElement(ConnectedSideBar, {
			key = "Sidebar",
			topPadding = props.sideBarPadding,
			layoutWidth = expandedWidth,
			onCollapse = function()
				setSidebarExpanded(false)
			end,
		})

	return React.createElement(SplitPane, {
		ClampSize = true,
		UseDeficit = true,
		HideBars = showRail,
		MinSizes = if sidebarExpanded
			then {
				UDim.new(0, minPaneWidth),
				UDim.new(0, minPaneWidth),
			}
			else {
				UDim.new(0, railWidth),
				UDim.new(0, minPaneWidth),
			},
		OnResizeStart = function()
			dragging.current = true
		end,
		OnResizeEnd = function()
			dragging.current = false
		end,
		OnSizesChange = function(newSizes)
			-- The collapsed rail is a fixed width. Ignore drags so expanding restores paneSizes.
			if sidebarExpanded then
				setPaneSizes(newSizes)
			end
		end,
		Sizes = {
			UDim.new(0, paneWidth),
			UDim.new(1, -paneWidth),
		},
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 0, 1, 0),
	}, {
		-- Do not assing table keys, it will break split pane
		sidebar,
		React.createElement(View, {
			key = "ContentPanel",
			tag = "flex-fill size-full-full bg-surface-0",
		}, {
			InfoPanel = React.createElement(InfoPanel),
		}),
	})
end

return Window
