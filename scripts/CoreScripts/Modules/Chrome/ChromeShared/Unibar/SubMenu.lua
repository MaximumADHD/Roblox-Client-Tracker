local Root = script:FindFirstAncestor("ChromeShared")

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagEnableMenuTrailingBadge = SharedFlags.FFlagEnableMenuTrailingBadge
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local FFlagAvatarSwitcherHamburgerExposure = game:DefineFastFlag("AvatarSwitcherHamburgerExposure", false)
local FStringAvatarSwitcherIXPLayer = game:DefineFastString("AvatarSwitcherIXPLayer", "UIEcosystem.User.Migration")

local ChromeFlags = require(script.Parent.Parent.Parent.Flags)
local FFlagUnibarMenuOpenSubmenu = ChromeFlags.FFlagUnibarMenuOpenSubmenu

local ChromeSharedFlags = require(Root.Flags)
local FFlagTokenizeUnibarConstantsWithStyleProvider = ChromeSharedFlags.FFlagTokenizeUnibarConstantsWithStyleProvider

local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local GamepadUtils = if FFlagEnableConsoleExpControls
	then require(CorePackages.Workspace.Packages.InputUi).Gamepad.GamepadUtils
	else nil :: never
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local Interactable = UIBlox.Core.Control.Interactable
local ControlState = UIBlox.Core.Control.Enum.ControlState
local VerticalScrollView = UIBlox.App.Container.VerticalScrollView
local ScrollBarType = UIBlox.App.Container.Enum.ScrollBarType
local ReactOtter = require(CorePackages.Packages.ReactOtter)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper

local Foundation = require(CorePackages.Packages.Foundation)
local useCursor = Foundation.Hooks.useCursor

local ChromeService = require(Root.Service)
local ChromePackage = require(CorePackages.Workspace.Packages.Chrome)
local ViewportUtil = require(Root.Service.ViewportUtil)
local Constants = require(Root.Unibar.Constants)
local MenuIconContext = if FFlagEnableConsoleExpControls
	then require(Root.Parent.Parent.TopBar.Components.MenuIconContext)
	else nil :: never
local SubMenuContext = require(Root.Unibar.SubMenuContext)
local MenuTrailingBadge = if FFlagEnableMenuTrailingBadge then require(Root.Unibar.MenuTrailingBadge) else nil :: never
local UnibarStyle = ChromePackage.UnibarStyle

local UserInputService = game:GetService("UserInputService")

local useChromeMenuItems = require(Root.Hooks.useChromeMenuItems)
local useObservableValue = require(Root.Hooks.useObservableValue)
local useTopbarInsetHeight = require(Root.Hooks.useTopbarInsetHeight)
local useMappedObservableValue = require(Root.Hooks.useMappedObservableValue)

local FFlagFixChromeIntegrationLayoutBug = game:DefineFastFlag("FixChromeIntegrationLayoutBug", false)

local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local isInExperienceUIVREnabled =
	require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP

local UIManager
if isInExperienceUIVREnabled then
	local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
	UIManager = VrSpatialUi.UIManager
end

local IconHost = require(Root.Unibar.ComponentHosts.IconHost)
local CURSOR_TYPE = Foundation.Enums.CursorType.RoundedSlot

local lastTouchPosition = Vector2.new(0, 0)

local AnimationStatus = { Closed = 0, Open = 1 }
-- Matches the in-experience side sheet's disabled items
local DISABLED_TRANSPARENCY = 0.5
-- Rows of disabled integrations, so a mouse or touch tap on one doesn't dismiss the menu like a tap outside it
local disabledRows: { [Instance]: true } = {}

local function isOverDisabledRow(position: Vector2): boolean
	for _, guiObject in CoreGui:GetGuiObjectsAtPosition(position.X, position.Y) do
		for row in disabledRows do
			if guiObject == row or guiObject:IsDescendantOf(row) then
				return true
			end
		end
	end
	return false
end
local lastItemList = {}
local lastSubMenu = nil

type IntegrationComponentProps = ChromePackage.IntegrationComponentProps

type Table = { [any]: any }

export type SubMenuProps = {
	items: { [number]: IntegrationComponentProps },
	menuTransition: any?,
	panelSize: Vector2?,
}

function MenuRow(props: IntegrationComponentProps)
	local style = useStyle()
	local unibarStyle
	local theme = style.Theme
	local defaultBgColor = {
		Color = Color3.new(0, 0, 0),
		Transparency = 1,
	}
	local iconSize
	local rowHeight
	local submenuPaddingLeft
	local submenuPaddingRight
	local submenuRowLabelFont
	local submenuRowPadding
	local submenuCornerRadius
	if FFlagTokenizeUnibarConstantsWithStyleProvider then
		unibarStyle = UnibarStyle.use()
		iconSize = unibarStyle.ICON_SIZE
		rowHeight = unibarStyle.SUB_MENU_ROW_HEIGHT
		submenuPaddingLeft = unibarStyle.SUBMENU_PADDING_LEFT
		submenuPaddingRight = unibarStyle.SUBMENU_PADDING_RIGHT
		submenuRowLabelFont = unibarStyle.SUBMENU_ROW_LABEL_FONT
		submenuRowPadding = unibarStyle.SUBMENU_ROW_PADDING
		submenuCornerRadius = unibarStyle.SUBMENU_ROW_CORNER_RADIUS
	else
		iconSize = Constants.ICON_SIZE
		rowHeight = Constants.SUB_MENU_ROW_HEIGHT
		submenuPaddingLeft = Constants.SUBMENU_PADDING_LEFT
		submenuPaddingRight = Constants.SUBMENU_PADDING_RIGHT
		submenuRowLabelFont = Constants.SUBMENU_ROW_LABEL_FONT
		submenuRowPadding = Constants.SUBMENU_ROW_PADDING
		submenuCornerRadius = Constants.SUBMENU_ROW_CORNER_RADIUS
	end

	local menuTransition = React.useContext(SubMenuContext)
	local menuIconContext = if FFlagEnableConsoleExpControls then React.useContext(MenuIconContext) else nil :: never

	local highlightColor, setHighlightColor = React.useBinding(defaultBgColor)

	local stateChange = React.useCallback(function(_, newState)
		if newState == ControlState.Pressed then
			setHighlightColor(theme.BackgroundOnPress)
		elseif newState == ControlState.Hover then
			setHighlightColor(theme.BackgroundOnHover)
		else
			setHighlightColor(defaultBgColor)
		end
	end)

	local trailingBadge = if FFlagEnableMenuTrailingBadge then props.integration.menuTrailingBadgeConfig else nil
	local isDisabled = FFlagAllowGrayUnsupportedFeatures and props.integration.isDisabled == true

	local rowRef = if FFlagAllowGrayUnsupportedFeatures then React.useRef(nil :: GuiObject?) else nil
	if FFlagAllowGrayUnsupportedFeatures then
		React.useEffect(function(): (() -> ())?
			local row = if rowRef then rowRef.current else nil
			if not isDisabled or not row then
				return nil
			end
			disabledRows[row] = true
			return function()
				disabledRows[row] = nil
			end
		end, { isDisabled })
	end

	local onMenuRowActivatedDeps = if FFlagAllowGrayUnsupportedFeatures
		then { props.id, props.activated, props.integration, isDisabled } :: { unknown }
		else { props.id }
	local onMenuRowActivated = React.useCallback(function()
		if FFlagAllowGrayUnsupportedFeatures and isDisabled then
			if props.integration.disabledActivated then
				props.integration.disabledActivated(props.integration)
			end
			return
		end

		if FFlagEnableConsoleExpControls then
			ChromeService:disableFocusNav()
			GuiService.SelectedCoreObject = nil
			ChromeService:setShortcutBar(nil)
			ChromeService:selectedItem():set(nil)
			props.activated()
		else
			props.activated()
		end
	end, onMenuRowActivatedDeps)

	-- When the trailing badge is enabled the label fills remaining row width via
	-- UIFlexItem(Fill) so the badge takes only its natural width; otherwise it keeps
	-- the original explicit-width sizing.
	local styledLabel = React.createElement(StyledTextLabel, {
		size = if FFlagEnableMenuTrailingBadge
			then UDim2.fromScale(1, 1)
			else UDim2.new(1, -iconSize - submenuPaddingLeft - submenuPaddingRight, 1, 0),
		lineHeight = 1,
		fontStyle = submenuRowLabelFont,
		colorStyle = if menuTransition
			then {
				Color = theme.TextEmphasis.Color,
				Transparency = menuTransition:map(function(v: number)
					if FFlagAllowGrayUnsupportedFeatures and isDisabled then
						return 1 - v * (1 - DISABLED_TRANSPARENCY)
					end
					return 1 - v
				end),
			}
			elseif FFlagAllowGrayUnsupportedFeatures and isDisabled then {
				Color = theme.TextEmphasis.Color,
				Transparency = 1 - (1 - theme.TextEmphasis.Transparency) * (1 - DISABLED_TRANSPARENCY),
			}
			else theme.TextEmphasis,
		text = props.integration.label,
		textTruncate = Enum.TextTruncate.AtEnd,
		textXAlignment = Enum.TextXAlignment.Left,
		fluidSizing = true,
		richText = true,
	})

	-- Wrap the label in a flex(Fill) frame so it shares the row with the trailing
	-- badge; without the badge the label is used directly with its explicit width.
	local labelElement = if FFlagEnableMenuTrailingBadge
		then React.createElement("Frame", {
			Size = UDim2.fromScale(0, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}, {
			UIFlexItem = React.createElement("UIFlexItem", {
				FlexMode = Enum.UIFlexMode.Fill,
			}),
			StyledTextLabel = styledLabel,
		})
		else styledLabel

	local rowFragment = React.createElement(React.Fragment, nil, {
		UIPadding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, submenuPaddingLeft),
			PaddingRight = UDim.new(0, submenuPaddingRight),
		}),

		UIListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, submenuRowPadding),
		}),

		IconHost = React.createElement(
			IconHost,
			{
				integration = props,
				disableButtonBehaviors = true,
			} :: any
		),

		Label = labelElement,

		TrailingBadge = if FFlagEnableMenuTrailingBadge and trailingBadge
			then React.createElement(MenuTrailingBadge, {
				integrationId = props.integration.id,
				config = trailingBadge,
			})
			else nil,
	})
	local heightScale = if isInExperienceUIVREnabled and not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled()
		then UIManager.getInstance():getAdditionalCameraScaleIfNeeded()
		else 1

	return React.createElement(Interactable, {
		Size = UDim2.new(1, 0, 0, rowHeight * heightScale),
		BorderSizePixel = 0,
		BackgroundTransparency = highlightColor:map(function(v)
			return v.Transparency
		end),
		BackgroundColor3 = highlightColor:map(function(v)
			return v.Color
		end),
		SelectionImageObject = useCursor(CURSOR_TYPE :: any),
		[React.Event.Activated] = onMenuRowActivated,
		ref = if FFlagAllowGrayUnsupportedFeatures then rowRef else nil,
		LayoutOrder = props.order,
		onStateChanged = stateChange,
		NextSelectionLeft = if FFlagEnableConsoleExpControls then menuIconContext.menuIconRef else nil,
	}, {
		UICorner = React.createElement("UICorner", {
			CornerRadius = UDim.new(0, submenuCornerRadius),
		}),
		RowLabel = if FFlagFixChromeIntegrationLayoutBug
			then React.createElement("Frame", {
				Size = UDim2.new(1, 0, 1, 0),
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				LayoutOrder = props.order,
			}, {
				-- Keyed so React doesn't warn about a list child without a key; Fragments don't create an Instance
				RowContent = rowFragment,
			})
			else rowFragment,
	})
end

function isLeft(alignment)
	return alignment == Enum.HorizontalAlignment.Left
end

function SubMenu(props: SubMenuProps)
	local style = useStyle()
	local unibarStyle
	local theme = style.Theme
	local menuRef = React.useRef(nil)
	local screenSize = useObservableValue(ViewportUtil.screenSize) :: Vector2
	local topbarInsetHeight = useTopbarInsetHeight()
	local unibarLeftMargin
	local iconCellWidth
	local unibarEndPadding
	local rowHeight
	local submenuCornerRadius
	local submenuBottomPadding
	if FFlagTokenizeUnibarConstantsWithStyleProvider then
		unibarStyle = UnibarStyle.use()
		unibarLeftMargin = unibarStyle.UNIBAR_LEFT_MARGIN
		iconCellWidth = unibarStyle.ICON_CELL_WIDTH
		unibarEndPadding = unibarStyle.UNIBAR_END_PADDING
		rowHeight = unibarStyle.SUB_MENU_ROW_HEIGHT
		submenuCornerRadius = unibarStyle.SUBMENU_CORNER_RADIUS
		submenuBottomPadding = unibarStyle.SUBMENU_BOTTOM_PADDING
	else
		unibarLeftMargin = Constants.UNIBAR_LEFT_MARGIN
		iconCellWidth = Constants.ICON_CELL_WIDTH
		unibarEndPadding = Constants.UNIBAR_END_PADDING
		rowHeight = Constants.SUB_MENU_ROW_HEIGHT
		submenuCornerRadius = Constants.SUBMENU_CORNER_RADIUS
		submenuBottomPadding = Constants.SUBMENU_BOTTOM_PADDING
	end
	local scrollOffset = rowHeight * 0.5
	React.useEffect(function()
		local function moveLeft()
			local selectedWithinMenu = menuRef.current and menuRef.current:IsAncestorOf(GuiService.SelectedCoreObject)
			if selectedWithinMenu then
				ChromeService:setSelectedByOffset(-1)
			end
		end

		local function moveRight()
			local selectedWithinMenu = menuRef.current and menuRef.current:IsAncestorOf(GuiService.SelectedCoreObject)
			if selectedWithinMenu then
				ChromeService:setSelectedByOffset(1)
			end
		end

		local connInputChanged
		if FFlagEnableConsoleExpControls then
			-- A manual Left, Right exit out of the sub-menu, back into Unibar
			-- Need two events since thumbstick and DPad trigger on different events
			connInputChanged = UserInputService.InputChanged:Connect(function(input)
				local gamepadState = UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)
				for _, input in gamepadState do
					local key = input.KeyCode
					if key == Enum.KeyCode.Thumbstick1 then
						-- Never is meant to work around a typing issue.
						local thumbstickVector =
							GamepadUtils.normalizeStickByDeadzone(Vector2.new(input.Position.X, input.Position.Y))
						local SENSITIVITY = 0.5
						local LEFT_SENSITIVITY = -SENSITIVITY
						local RIGHT_SENSITIVITY = SENSITIVITY
						local dx = thumbstickVector.X
						if dx < LEFT_SENSITIVITY then
							moveLeft()
						elseif dx > RIGHT_SENSITIVITY then
							moveRight()
						end
					end
				end
			end)
		end

		local conn = UserInputService.InputBegan:Connect(function(input)
			local key = input.KeyCode
			if key == Enum.KeyCode.Left or key == Enum.KeyCode.DPadLeft then
				moveLeft()
			elseif key == Enum.KeyCode.Right or key == Enum.KeyCode.DPadRight then
				moveRight()
			end
		end)

		return function()
			if FFlagEnableConsoleExpControls then
				connInputChanged:Disconnect()
			end
			conn:Disconnect()
		end
	end, {})

	-- Avatar Switcher IXP exposure: fire exposure event when the hamburger submenu is opened
	if FFlagAvatarSwitcherHamburgerExposure then
		React.useEffect(function()
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAvatarSwitcherIXPLayer)
		end, {})
	end

	local topBuffer = topbarInsetHeight + iconCellWidth
	local canvasSize = if props and props.items then rowHeight * #props.items else 0
	local heightScale = if isInExperienceUIVREnabled and not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled()
		then UIManager.getInstance():getAdditionalCameraScaleIfNeeded()
		else 1
	local contentHeight = canvasSize * heightScale
	local spatialViewportHeight = if props.panelSize then props.panelSize.Y else contentHeight
	local isSpatialSubMenu = isInExperienceUIVREnabled and isSpatial()
	local useSpatialSizing = isSpatialSubMenu
	local minSize = if useSpatialSizing
		then math.min(contentHeight, spatialViewportHeight)
		else math.min(screenSize.Y - topBuffer, canvasSize)

	-- scroll affordance: if submenu does not fully fit, shrink height to half of last integration that partially fits
	if not useSpatialSizing and screenSize.Y - topBuffer < canvasSize then
		local numberItemsFullyFit = math.floor((screenSize.Y - topBuffer) / rowHeight)
		if (rowHeight * numberItemsFullyFit) + scrollOffset <= (screenSize.Y - topBuffer) then
			minSize = rowHeight * numberItemsFullyFit + scrollOffset
		else
			minSize = rowHeight * numberItemsFullyFit - scrollOffset
		end
	end

	local rows: Table = {
		UIListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
		UISizeConstraint = React.createElement("UISizeConstraint", {
			MinSize = if not UserGameSettings.ReducedMotion and props.menuTransition
				then props.menuTransition:map(function(v)
					return Vector2.new(0, minSize * v)
				end)
				else Vector2.new(0, minSize),
		}),
		-- extra padding to account for broken AutomaticSize + Padding
		BottomPadding = React.createElement("Frame", {
			Size = UDim2.new(0, 0, 0, submenuBottomPadding),
			BackgroundTransparency = 1,
			LayoutOrder = 10000,
		}),
	}
	for _, item in props.items do
		rows[item.id] = React.createElement(MenuRow, item)
	end

	local leftAlign = useMappedObservableValue(ChromeService:orderAlignment(), isLeft)

	local preferredTransparency = style.Theme.BackgroundUIContrast.Transparency * style.Settings.PreferredTransparency
	local anchorPoint
	if isSpatialSubMenu then
		anchorPoint = Vector2.new(0, 1)
	else
		anchorPoint = if leftAlign then Vector2.zero else Vector2.new(1, 0)
	end
	return React.createElement("Frame", {
		Size = if isSpatialSubMenu
			then UDim2.new(
				1,
				0,
				0,
				if useSpatialSizing then math.min(contentHeight, spatialViewportHeight) else contentHeight
			)
			else UDim2.new(0, iconCellWidth * 4 + unibarLeftMargin + unibarEndPadding * 2, 0, 0),
		AnchorPoint = anchorPoint,
		Position = if isSpatialSubMenu
			then UDim2.new(0, 0, 1, 0)
			else UDim2.new(0, -topbarInsetHeight - 2 + unibarLeftMargin, 0, 0),
		BackgroundColor3 = theme.BackgroundUIContrast.Color,
		BackgroundTransparency = if props.menuTransition
			then props.menuTransition:map(function(v)
				return preferredTransparency + (1 - preferredTransparency) * (1 - v)
			end)
			else preferredTransparency,
		AutomaticSize = if isSpatialSubMenu then nil else Enum.AutomaticSize.Y,
		ref = menuRef,
		SelectionGroup = if FFlagEnableConsoleExpControls then true else nil,
		SelectionBehaviorDown = if FFlagEnableConsoleExpControls then Enum.SelectionBehavior.Stop else nil,
	}, {
		UICorner = React.createElement("UICorner", {
			CornerRadius = UDim.new(0, submenuCornerRadius),
		}),
		ScrollingFrame = React.createElement(VerticalScrollView, {
			size = UDim2.new(1, 0, 1, 0),
			canvasSizeY = UDim.new(0, if useSpatialSizing then contentHeight else canvasSize),
			selectable = false,
			scrollBarType = ScrollBarType.Compact,
		}, rows),
	})
end

export type SubMenuHostProps = {
	subMenuHostRef: any,
	panelSize: Vector2?,
}

return function(props: SubMenuHostProps) -- SubMenuHost
	local children: Table = {}

	local connection: { current: RBXScriptConnection? } = React.useRef(nil)
	local connectionTapped: { current: RBXScriptConnection? } = React.useRef(nil)
	local connectionTapStart: { current: RBXScriptConnection? } = React.useRef(nil)
	local currentSubMenu = useObservableValue(ChromeService:currentSubMenu())

	local _openState, setOpenState = React.useState(AnimationStatus.Closed)

	local menuItems = useChromeMenuItems()
	local subMenuItems = {}

	local menuTransition, setMenuTransition = ReactOtter.useAnimatedBinding(AnimationStatus.Closed, function(v)
		setOpenState(v)
	end)

	-- close submenu on click outside
	React.useEffect(function()
		lastItemList = subMenuItems
		lastSubMenu = currentSubMenu

		if currentSubMenu then
			setOpenState(AnimationStatus.Closed)
			setMenuTransition(ReactOtter.spring(AnimationStatus.Open, Constants.MENU_ANIMATION_SPRING))

			connectionTapStart.current = UserInputService.TouchStarted:Connect(function(touch)
				lastTouchPosition = Vector2.new(touch.Position.X, touch.Position.Y)
			end)

			connectionTapped.current = UserInputService.TouchTap:Connect(function(evt)
				if evt[1] - lastTouchPosition ~= Vector2.zero then
					return
				end

				if FFlagAllowGrayUnsupportedFeatures and isOverDisabledRow(evt[1]) then
					return
				end

				local subMenuId = ChromeService:currentSubMenu():get()
				if subMenuId then
					ChromeService:toggleSubMenu(subMenuId)
				end
			end)

			connection.current = UserInputService.InputEnded:Connect(function(inputChangedObj: InputObject, _)
				if isInExperienceUIVREnabled and isSpatial() then
					-- drag SubMenu in SpatialUI should not dismiss SubMenu
					-- but if panel is moved to center, dragging is disabled
					-- and the submenu should be dismissed
					if not InExperienceUIVRIXP:isMovePanelToCenter() then
						return
					end
				end
				local pressed = inputChangedObj.UserInputType == Enum.UserInputType.MouseButton1

				if
					FFlagAllowGrayUnsupportedFeatures
					and pressed
					and isOverDisabledRow(Vector2.new(inputChangedObj.Position.X, inputChangedObj.Position.Y))
				then
					return
				end

				local subMenuId = ChromeService:currentSubMenu():get()
				if subMenuId and pressed then
					ChromeService:toggleSubMenu(subMenuId)
				end
			end)
		else
			setOpenState(AnimationStatus.Open)
			setMenuTransition(ReactOtter.spring(AnimationStatus.Closed, Constants.MENU_ANIMATION_SPRING))
		end

		return function()
			if connection.current then
				connection.current:Disconnect()
				connection.current = nil
			end
			if connectionTapped.current then
				connectionTapped.current:Disconnect()
				connectionTapped.current = nil
			end
			if connectionTapStart.current then
				connectionTapStart.current:Disconnect()
				connectionTapStart.current = nil
			end
		end
	end, { currentSubMenu })

	if currentSubMenu and menuItems then
		-- todo: scanning for the menu id isn't ideal - improve
		for i, v in menuItems do
			if currentSubMenu == v.id then
				subMenuItems = v.children
				break
			end
		end
	end

	if #subMenuItems > 0 then
		children[currentSubMenu] = React.createElement(SubMenu, {
			items = subMenuItems,
			menuTransition = menuTransition,
			panelSize = props.panelSize,
		})
	elseif #lastItemList > 0 then
		children[lastSubMenu] = React.createElement(SubMenu, {
			items = lastItemList,
			menuTransition = menuTransition,
			panelSize = props.panelSize,
		})
	end

	return React.createElement("Frame", {
		Name = "SubMenuHost",
		Size = if isInExperienceUIVREnabled and isSpatial() then UDim2.new(1, 0, 1, 0) else UDim2.new(0, 0, 1, 0),
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		ref = if FFlagUnibarMenuOpenSubmenu then props.subMenuHostRef else nil,
	}, React.createElement(SubMenuContext.Provider, { value = menuTransition }, children))
end
