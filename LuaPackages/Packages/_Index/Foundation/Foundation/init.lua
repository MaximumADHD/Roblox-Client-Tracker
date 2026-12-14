local strict = require(script.Utility.strict)

local PreferencesProvider = require(script.Providers.Preferences)
local Responsive = require(script.Providers.Responsive)
local ResponsiveProvider = Responsive.ResponsiveProvider
local Tokens = require(script.Providers.Style.Tokens)
local Types = require(script.Components.Types)

local StyleSheetRegistry = require(script.StyleSheet.StyleSheetRegistry)

local Packages = script.Parent
local BuilderIcons = require(Packages.BuilderIcons)

export type ActionProps = Types.ActionProps
export type AspectRatio = Types.AspectRatio
export type Bindable<T> = Types.Bindable<T>
export type CommonProps = Types.CommonProps
export type CornerRadius = Types.CornerRadius
export type FlexItem = Types.FlexItem
export type ListLayout = Types.ListLayout
export type Padding = Types.Padding
export type PopoverAnchor = Types.PopoverAnchor
export type Preferences = PreferencesProvider.PreferencesProps
export type PreferencesProviderProps = PreferencesProvider.PreferencesProviderProps
export type ResponsiveProviderProps = Responsive.ResponsiveProviderProps
export type Selection = Types.Selection
export type SelectionGroup = Types.SelectionGroup
export type StateChangedCallback = Types.StateChangedCallback
export type StateLayer = Types.StateLayer
export type Stroke = Types.Stroke
export type Tags = Types.Tags

-- Token types
export type ColorStyle = Types.ColorStyle
export type ColorStyleValue = Types.ColorStyleValue
export type FontStyle = Types.FontStyle
export type Tokens = Tokens.Tokens
export type TokenOverrides = Tokens.TokenOverrides

-- Enums and their types
local AccessoryType = require(script.Enums.AccessoryType)
local AlertSeverity = require(script.Enums.AlertSeverity)
local AlertVariant = require(script.Enums.AlertVariant)
local AvatarGroupType = require(script.Enums.AvatarGroupType)
local AvatarIconSize = require(script.Enums.AvatarIconSize)
local AvatarSize = require(script.Enums.AvatarSize)
local BadgeShape = require(script.Enums.BadgeShape)
local BadgeSize = require(script.Enums.BadgeSize)
local BadgeVariant = require(script.Enums.BadgeVariant)
local BannerContextPresentation = require(script.Enums.BannerContextPresentation)
local BannerContextVariant = require(script.Enums.BannerContextVariant)
local BannerSize = require(script.Enums.BannerSize)
local BannerVariant = require(script.Enums.BannerVariant)
local Breakpoint = require(script.Enums.Breakpoint)
local ButtonVariant = require(script.Enums.ButtonVariant)
local CardDensity = require(script.Enums.CardDensity)
local CardHeaderSize = require(script.Enums.CardHeaderSize)
local CardHeight = require(script.Enums.CardHeight)
local CardMediaAspectRatio = require(script.Enums.CardMediaAspectRatio)
local CardMediaPlacement = require(script.Enums.CardMediaPlacement)
local CardVariant = require(script.Enums.CardVariant)
local ChipGroupVariant = require(script.Enums.ChipGroupVariant)
local ChipSize = require(script.Enums.ChipSize)
local ChipVariant = require(script.Enums.ChipVariant)
local ColorMode = require(script.Enums.ColorMode)
local ColorSliderType = require(script.Enums.ColorSliderType)
local ControlState = require(script.Enums.ControlState)
local CursorType = require(script.Enums.CursorType)
local DataSliderAccessoryPlacement = require(script.Enums.DataSliderAccessoryPlacement)
local DateTimePickerVariant = require(script.Enums.DateTimePickerVariant)
local Device = require(script.Enums.Device)
local DialogSize = require(script.Enums.DialogSize)
local DividerVariant = require(script.Enums.DividerVariant)
local FillBehavior = require(script.Enums.FillBehavior)
local FontName = require(script.Enums.FontName)
local IconButtonIndicatorType = require(script.Enums.IconButtonIndicatorType)
local IconName = BuilderIcons.Icon
local IconPosition = require(script.Enums.IconPosition)
local IconSize = require(script.Enums.IconSize)
local IconVariant = BuilderIcons.IconVariant
local IdentityIndicatorSize = require(script.Enums.IdentityIndicatorSize)
local InputFocusBehavior = require(script.Enums.InputFocusBehavior)
local InputLabelSize = require(script.Enums.InputLabelSize)
local InputPlacement = require(script.Enums.InputPlacement)
local InputSize = require(script.Enums.InputSize)
local InputVariant = require(script.Enums.InputVariant)
local LineClamp = require(script.Enums.LineClamp)
local LinkVariant = require(script.Enums.LinkVariant)
local ListItemInputType = require(script.Enums.ListItemInputType)
local MediaAspectRatio = require(script.Enums.MediaAspectRatio)
local MediaOrientation = require(script.Enums.MediaOrientation)
local MediaScrimType = require(script.Enums.MediaScrimType)
local MetadataSize = require(script.Enums.MetadataSize)
local NumberInputControlsVariant = require(script.Enums.NumberInputControlsVariant)
local OnChangeCallbackReason = require(script.Enums.OnChangeCallbackReason)
local OnCloseCallbackReason = require(script.Enums.OnCloseCallbackReason)
local OptionSelectorGroupSize = require(script.Enums.OptionSelectorGroupSize)
local Orientation = require(script.Enums.Orientation)
local PaginationSize = require(script.Enums.PaginationSize)
local PaginationVariant = require(script.Enums.PaginationVariant)
local Placement = require(script.Enums.Placement)
local PopoverAlign = require(script.Enums.PopoverAlign)
local PopoverSide = require(script.Enums.PopoverSide)
local ProgressShape = require(script.Enums.ProgressShape)
local ProgressSize = require(script.Enums.ProgressSize)
local Radius = require(script.Enums.Radius)
local RatingValue = require(script.Enums.RatingValue)
local ReactionName = require(script.Enums.ReactionName)
local ScrollBarVisibility = require(script.Enums.ScrollBarVisibility)
local ScrubBehavior = require(script.Enums.ScrubBehavior)
local SearchInputShape = require(script.Enums.SearchInputShape)
local SegmentedControlVariant = require(script.Enums.SegmentedControlVariant)
local ShortcutSeparator = require(script.Enums.ShortcutSeparator)
local ShortcutVariant = require(script.Enums.ShortcutVariant)
local SliderType = require(script.Enums.SliderType)
local SliderVariant = require(script.Enums.SliderVariant)
local StateLayerAffordance = require(script.Enums.StateLayerAffordance)
local StateLayerMode = require(script.Enums.StateLayerMode)
local StatusBadgeShape = require(script.Enums.StatusBadgeShape)
local StatusBadgeSize = require(script.Enums.StatusBadgeSize)
local StatusBadgeVariant = require(script.Enums.StatusBadgeVariant)
local StatusIndicatorShape = require(script.Enums.StatusIndicatorShape)
local StatusIndicatorSize = require(script.Enums.StatusIndicatorSize)
local StatusIndicatorVariant = require(script.Enums.StatusIndicatorVariant)
local SwipeBehavior = require(script.Enums.SwipeBehavior)
local TextOverflow = require(script.Enums.TextOverflow)
-- **DEPRECATED**: Theme is deprecated. Use ColorMode instead.
local Theme = require(script.Enums.Theme)
local ThemeName = require(script.Enums.ThemeName)
local ThumbnailSize = require(script.Enums.ThumbnailSize)
local ThumbnailType = require(script.Enums.ThumbnailType)
local UserPresence = require(script.Enums.UserPresence)
local Visibility = require(script.Enums.Visibility)

export type AccessoryType = AccessoryType.AccessoryType
export type AlertSeverity = AlertSeverity.AlertSeverity
export type AlertVariant = AlertVariant.AlertVariant
export type BannerContextPresentation = BannerContextPresentation.BannerContextPresentation
export type BannerContextVariant = BannerContextVariant.BannerContextVariant
export type BannerSize = BannerSize.BannerSize
export type BannerVariant = BannerVariant.BannerVariant
export type AvatarGroupType = AvatarGroupType.AvatarGroupType
export type AvatarIconSize = AvatarIconSize.AvatarIconSize
export type AvatarSize = AvatarSize.AvatarSize
export type BadgeShape = BadgeShape.BadgeShape
export type BadgeSize = BadgeSize.BadgeSize
export type BadgeVariant = BadgeVariant.BadgeVariant
export type Breakpoint = Breakpoint.Breakpoint
export type ButtonVariant = ButtonVariant.ButtonVariant
export type CardDensity = CardDensity.CardDensity
export type CardHeaderSize = CardHeaderSize.CardHeaderSize
export type CardHeight = CardHeight.CardHeight
export type CardMediaAspectRatio = CardMediaAspectRatio.CardMediaAspectRatio
export type CardMediaPlacement = CardMediaPlacement.CardMediaPlacement
export type CardVariant = CardVariant.CardVariant
export type ChipGroupVariant = ChipGroupVariant.ChipGroupVariant
export type ChipSize = ChipSize.ChipSize
export type ChipVariant = ChipVariant.ChipVariant
export type ColorMode = ColorMode.ColorMode
export type ColorSliderType = ColorSliderType.ColorSliderType
export type ControlState = ControlState.ControlState
export type CursorType = CursorType.CursorType
export type DataSliderAccessoryPlacement = DataSliderAccessoryPlacement.DataSliderAccessoryPlacement
export type DateTimePickerVariant = DateTimePickerVariant.DateTimePickerVariant
export type Device = Device.Device
export type DialogSize = DialogSize.DialogSize
export type DividerVariant = DividerVariant.DividerVariant
export type FillBehavior = FillBehavior.FillBehavior
export type FontName = FontName.FontName
export type IconButtonIndicatorType = IconButtonIndicatorType.IconButtonIndicatorType
export type IconName = BuilderIcons.Icon
export type IconPosition = IconPosition.IconPosition
export type IconSize = IconSize.IconSize
export type IconVariant = BuilderIcons.IconVariant
export type IdentityIndicatorSize = IdentityIndicatorSize.IdentityIndicatorSize
export type InputFocusBehavior = InputFocusBehavior.InputFocusBehavior
export type InputLabelSize = InputLabelSize.InputLabelSize
export type InputPlacement = InputPlacement.InputPlacement
export type InputSize = InputSize.InputSize
export type InputVariant = InputVariant.InputVariant
export type LineClamp = LineClamp.LineClamp
export type LinkVariant = LinkVariant.LinkVariant
export type ListItemInputType = ListItemInputType.ListItemInputType
export type MediaAspectRatio = MediaAspectRatio.MediaAspectRatio
export type MediaOrientation = MediaOrientation.MediaOrientation
export type MediaScrimType = MediaScrimType.MediaScrimType
export type MetadataSize = MetadataSize.MetadataSize
export type NumberInputControlsVariant = NumberInputControlsVariant.NumberInputControlsVariant
export type ScrubBehavior = ScrubBehavior.ScrubBehavior
export type OnChangeCallbackReason = OnChangeCallbackReason.OnChangeCallbackReason
export type OnCloseCallbackReason = OnCloseCallbackReason.OnCloseCallbackReason
export type OptionSelectorGroupSize = OptionSelectorGroupSize.OptionSelectorGroupSize
export type Orientation = Orientation.Orientation
export type PaginationSize = PaginationSize.PaginationSize
export type PaginationVariant = PaginationVariant.PaginationVariant
export type Placement = Placement.Placement
export type PopoverAlign = PopoverAlign.PopoverAlign
export type PopoverSide = PopoverSide.PopoverSide
export type ProgressShape = ProgressShape.ProgressShape
export type ProgressSize = ProgressSize.ProgressSize
export type RatingValue = RatingValue.RatingValue
export type Radius = Radius.Radius
export type ReactionName = ReactionName.ReactionName
export type ScrollBarVisibility = ScrollBarVisibility.ScrollBarVisibility
export type SearchInputShape = SearchInputShape.SearchInputShape
export type SegmentedControlVariant = SegmentedControlVariant.SegmentedControlVariant
export type ShortcutSeparator = ShortcutSeparator.ShortcutSeparator
export type ShortcutVariant = ShortcutVariant.ShortcutVariant
export type SliderType = SliderType.SliderType
export type SliderVariant = SliderVariant.SliderVariant
export type StateLayerAffordance = StateLayerAffordance.StateLayerAffordance
export type StateLayerMode = StateLayerMode.StateLayerMode
export type StatusBadgeShape = StatusBadgeShape.StatusBadgeShape
export type StatusBadgeSize = StatusBadgeSize.StatusBadgeSize
export type StatusBadgeVariant = StatusBadgeVariant.StatusBadgeVariant
export type StatusIndicatorShape = StatusIndicatorShape.StatusIndicatorShape
export type StatusIndicatorSize = StatusIndicatorSize.StatusIndicatorSize
export type StatusIndicatorVariant = StatusIndicatorVariant.StatusIndicatorVariant
export type SwipeBehavior = SwipeBehavior.SwipeBehavior
export type TextOverflow = TextOverflow.TextOverflow
-- **DEPRECATED**: Theme is deprecated. Use ColorMode instead.
export type Theme = Theme.Theme
export type ThemeName = ThemeName.ThemeName
export type ThumbnailSize = ThumbnailSize.ThumbnailSize
export type ThumbnailType = ThumbnailType.ThumbnailType
export type UserPresence = UserPresence.UserPresence
export type Visibility = Visibility.Visibility
-- enums end

-- Components and their types
local Accordion = require(script.Components.Accordion)
export type AccordionProps = Accordion.AccordionProps
export type AccordionItemProps = Accordion.AccordionItemProps

local Alert = require(script.Components.Alert)
export type AlertProps = Alert.AlertProps

local BannerContext = require(script.Components.BannerContext)
export type BannerContextProps = BannerContext.BannerContextProps

local Banner = require(script.Components.Banner)
export type BannerProps = Banner.BannerProps

local Avatar = require(script.Components.Avatar)
export type AvatarProps = Avatar.AvatarProps

local AvatarGroup = require(script.Components.AvatarGroup)
export type AvatarGroupProps = AvatarGroup.AvatarGroupProps
export type AvatarGroupItem = AvatarGroup.AvatarGroupItem

local AvatarIcon = require(script.Components.AvatarIcon)
export type AvatarIconProps = AvatarIcon.AvatarIconProps

local AvatarIconGroup = require(script.Components.AvatarIconGroup)
export type AvatarIconGroupProps = AvatarIconGroup.AvatarIconGroupProps

local Badge = require(script.Components.Badge)
export type BadgeProps = Badge.BadgeProps

local BaseMenu = require(script.Components.BaseMenu)
export type BaseMenuProps<Item = BaseMenuItem> = BaseMenu.BaseMenuProps<Item>
export type BaseMenuItem = BaseMenu.BaseMenuItem
export type BaseMenuItems<Item = BaseMenuItem> = BaseMenu.BaseMenuItems<Item>
export type BaseMenuItemGroup<Item = BaseMenuItem> = BaseMenu.BaseMenuItemGroup<Item>

local Breadcrumb = require(script.Components.Breadcrumb)
export type BreadcrumbProps = Breadcrumb.BreadcrumbProps
export type BreadcrumbItem = Breadcrumb.BreadcrumbItem

local Button = require(script.Components.Button)
export type ButtonProps = Button.ButtonProps

local ButtonGroup = require(script.Components.ButtonGroup)
export type ButtonGroupProps = ButtonGroup.ButtonGroupProps
export type ButtonGroupItem = ButtonGroup.ButtonGroupItem

local Card = require(script.Components.Card)
export type CardProps = Card.CardProps

local Checkbox = require(script.Components.Checkbox)
export type CheckboxProps = Checkbox.CheckboxProps

local CheckboxGroup = require(script.Components.CheckboxGroup)
export type CheckboxGroupProps = CheckboxGroup.CheckboxGroupProps

local Coachmark = require(script.Components.Coachmark)
export type CoachmarkProps = Coachmark.CoachmarkProps

local EducationalTooltip = require(script.Components.EducationalTooltip)
export type EducationalTooltipProps = EducationalTooltip.EducationalTooltipProps

local Chip = require(script.Components.Chip)
export type ChipProps = Chip.ChipProps

local ChipGroup = require(script.Components.ChipGroup)
export type ChipGroupProps = ChipGroup.ChipGroupProps
export type ChipGroupItem = ChipGroup.ChipGroupItem

local ColorPicker = require(script.Components.ColorPicker)
export type ColorPickerProps = ColorPicker.ColorPickerProps

local ColorSlider = require(script.Components.ColorSlider)
export type ColorSliderProps = ColorSlider.ColorSliderProps

local DataSlider = require(script.Components.DataSlider)
export type DataSliderProps = DataSlider.DataSliderProps
export type DataSliderAccessory = DataSlider.DataSliderAccessory

local Dialog = require(script.Components.Dialog)
export type DialogProps = Dialog.DialogProps
export type DialogActionsProps = Dialog.DialogActionsProps
export type DialogContentProps = Dialog.DialogContentProps
export type DialogTextProps = Dialog.DialogTextProps
export type DialogHeroMediaProps = Dialog.DialogHeroMediaProps
export type DialogTitleProps = Dialog.DialogTitleProps

local DateTimePicker = require(script.Components.DateTimePicker)
export type DateTimePickerProps = DateTimePicker.DateTimePickerProps

local Divider = require(script.Components.Divider)
export type DividerProps = Divider.DividerProps

local Dropdown = require(script.Components.Dropdown)
export type DropdownProps = Dropdown.DropdownProps
export type DropdownItem = Dropdown.DropdownItem
export type DropdownItems = Dropdown.DropdownItems

local Grid = require(script.Components.Grid)
export type GridProps = Grid.GridProps
export type GridCellProps = Grid.GridCellProps
export type GridDebugProps = Grid.GridDebugProps

local HeaderBar = require(script.Components.HeaderBar)
export type HeaderBarAction = HeaderBar.HeaderBarAction
export type HeaderBarActionsProps = HeaderBar.HeaderBarActionsProps
export type HeaderBarContentProps = HeaderBar.HeaderBarContentProps
export type HeaderBarLeadingProps = HeaderBar.HeaderBarLeadingProps
export type HeaderBarProps = HeaderBar.HeaderBarProps
export type HeaderBarTrailingProps = HeaderBar.HeaderBarTrailingProps

local Empty = require(script.Components.Empty)
export type EmptyProps = Empty.EmptyProps

local FeedbackAlert = require(script.Components.FeedbackAlert)
export type FeedbackAlertProps = FeedbackAlert.FeedbackAlertProps

local FloatingBanner = require(script.Components.FloatingBanner)
export type FloatingBannerProps = FloatingBanner.FloatingBannerProps

local Icon = require(script.Components.Icon)
export type IconProps = Icon.IconProps

local IconButton = require(script.Components.IconButton)
export type IconButtonProps = IconButton.IconButtonProps
export type IconButtonIndicator = IconButton.IconButtonIndicator

local IdentityIndicator = require(script.Components.IdentityIndicator)
export type IdentityIndicatorProps = IdentityIndicator.IdentityIndicatorProps

local Image = require(script.Components.Image)
export type ImageProps = Image.ImageProps

local InputChip = require(script.Components.InputChip)
export type InputChipProps = InputChip.InputChipProps

local InputLabel = require(script.Components.InputLabel)
export type InputLabelProps = InputLabel.InputLabelProps

local InputSlider = require(script.Components.InputSlider)
export type InputSliderProps = InputSlider.InputSliderProps

-- **DEPRECATED**: KeyLabel is deprecated. Use Shortcut instead.
local KeyLabel = require(script.Components.KeyLabel)
export type KeyLabelProps = KeyLabel.KeyLabelProps

local Knob = require(script.Components.Knob)
export type KnobProps = Knob.KnobProps

local Link = require(script.Components.Link)
export type LinkProps = Link.LinkProps

local List = require(script.Components.List)
export type ListProps = List.ListProps
export type ListItemProps = List.ListItemProps
export type ListAccessoryProps = List.ListAccessoryProps

local Loading = require(script.Components.Loading)
export type LoadingProps = Loading.LoadingProps

local Media = require(script.Components.Media)
export type MediaProps = Media.MediaProps
export type MediaContent = Media.MediaContent
export type MediaImage = Media.MediaImage

local Metadata = require(script.Components.Metadata)
export type MetadataProps = Metadata.MetadataProps
export type MetadataAccessory = Metadata.MetadataAccessory
export type MetadataItem = Metadata.MetadataItem

local Menu = require(script.Components.Menu)
export type MenuProps = Menu.MenuProps
export type MenuItem = Menu.MenuItem
export type MenuItems = Menu.MenuItems

local NavigationBar = require(script.Components.NavigationBar)
export type NavigationBarProps = NavigationBar.NavigationBarProps
export type NavigationBarItem = NavigationBar.NavigationBarItem

local NavigationDrawer = require(script.Components.NavigationDrawer)
export type NavigationDrawerProps = NavigationDrawer.NavigationDrawerProps

local NavigationRail = require(script.Components.NavigationRail)
export type NavigationRailProps = NavigationRail.NavigationRailProps
export type NavigationRailItem = NavigationRail.NavigationRailItem
export type NavigationRailPane = NavigationRail.NavigationRailPane
export type NavigationRailPaneGroup = NavigationRail.NavigationRailPaneGroup
export type NavigationRailPaneItem = NavigationRail.NavigationRailPaneItem
export type NavigationRailSectionBreak = NavigationRail.NavigationRailSectionBreak
export type NavigationRailEntry = NavigationRail.NavigationRailEntry
export type NavigationRailCollapse = NavigationRail.NavigationRailCollapse

local NumberInput = require(script.Components.NumberInput)
export type NumberInputProps = NumberInput.NumberInputProps

local OptionSelectorGroup = require(script.Components.OptionSelectorGroup)
export type OptionSelectorGroupProps = OptionSelectorGroup.OptionSelectorGroupProps
export type OptionSelectorGroupItemProps = OptionSelectorGroup.OptionSelectorGroupItemProps

local Pagination = require(script.Components.Pagination)
export type PaginationProps = Pagination.PaginationProps

local Popover = require(script.Components.Popover)
export type PopoverProps = Popover.PopoverProps
export type PopoverAnchorProps = Popover.PopoverAnchorProps
export type PopoverContentProps = Popover.PopoverContentProps

local Progress = require(script.Components.Progress)
export type ProgressProps = Progress.ProgressProps

local RadioGroup = require(script.Components.RadioGroup)
export type RadioGroupProps = RadioGroup.RadioGroupProps
export type RadioGroupItemProps = RadioGroup.RadioGroupItemProps

local Rating = require(script.Components.Rating)
export type RatingProps = Rating.RatingProps

local SearchInput = require(script.Components.SearchInput)
export type SearchInputProps = SearchInput.SearchInputProps

local ScrollView = require(script.Components.ScrollView)
export type ScrollViewProps = ScrollView.ScrollViewProps

local SegmentedControl = require(script.Components.SegmentedControl)
export type SegmentedControlProps = SegmentedControl.SegmentedControlProps

local Sheet = require(script.Components.Sheet)
export type SheetProps = Sheet.SheetProps
export type SheetActionsProps = Sheet.SheetActionsProps
export type SheetContentProps = Sheet.SheetContentProps
export type SheetFullBleedProps = Sheet.SheetFullBleedProps
export type SheetHeaderProps = Sheet.SheetHeaderProps
export type SheetRef = Sheet.SheetRef

local Shortcut = require(script.Components.Shortcut)
export type ShortcutProps = Shortcut.ShortcutProps
export type ShortcutKey = Shortcut.ShortcutKey
export type ShortcutSize = Shortcut.ShortcutSize

local Skeleton = require(script.Components.Skeleton)
export type SkeletonProps = Skeleton.SkeletonProps

local Slider = require(script.Components.Slider)
export type SliderProps = Slider.SliderProps

local Snackbar_DEPRECATED = require(script.Components.Snackbar_DEPRECATED)
export type SnackbarProps_DEPRECATED = Snackbar_DEPRECATED.SnackbarProps_DEPRECATED
export type SnackbarAction_DEPRECATED = Snackbar_DEPRECATED.SnackbarAction_DEPRECATED
-- **DEPRECATED**: SnackbarProps is deprecated. Use SnackbarProps_DEPRECATED instead.
export type SnackbarProps = SnackbarProps_DEPRECATED
-- **DEPRECATED**: SnackbarAction is deprecated. Use SnackbarAction_DEPRECATED instead.
export type SnackbarAction = SnackbarAction_DEPRECATED

local StatusBadge = require(script.Components.StatusBadge)
export type StatusBadgeProps = StatusBadge.StatusBadgeProps

local StatusIndicator = require(script.Components.StatusIndicator)
export type StatusIndicatorProps = StatusIndicator.StatusIndicatorProps

local Stepper = require(script.Components.Stepper)
export type StepperProps = Stepper.StepperProps
export type Step = Stepper.Step

local AlertActions = require(script.Components.AlertActions)
export type AlertAction = AlertActions.AlertAction

local SystemBanner = require(script.Components.SystemBanner)
export type SystemBannerProps = SystemBanner.SystemBannerProps

local Tabs = require(script.Components.Tabs)
export type TabsProps = Tabs.TabsProps
export type TabItem = Tabs.TabItem
export type TabsAccessory = Tabs.TabsAccessory

local Text = require(script.Components.Text)
export type TextProps = Text.TextProps

local TextArea = require(script.Components.TextArea)
export type TextAreaProps = TextArea.TextAreaProps

local TextInput = require(script.Components.TextInput)
export type TextInputProps = TextInput.TextInputProps
export type TextInputRef = Types.TextInputRef

local TileIcon = require(script.Components.TileIcon)
export type TileIconProps = TileIcon.TileIconProps
export type TileIconIndicator = TileIcon.TileIconIndicator

local TilePlayer = require(script.Components.TilePlayer)
export type TilePlayerProps = TilePlayer.TilePlayerProps

local Toggle = require(script.Components.Toggle)
export type ToggleProps = Toggle.ToggleProps

local ToggleGroup = require(script.Components.ToggleGroup)
export type ToggleGroupProps = ToggleGroup.ToggleGroupProps

local Tooltip = require(script.Components.Tooltip)
export type TooltipProps = Tooltip.TooltipProps

local Toast = require(script.Components.Toast)
export type ToastProps = Toast.ToastProps

local View = require(script.Components.View)
export type ViewProps = View.ViewProps
-- Components and types end

local Foundation = strict({
	-- Components
	Accordion = Accordion,
	Alert = Alert,
	Banner = Banner,
	BannerContext = BannerContext,
	Avatar = Avatar,
	AvatarGroup = AvatarGroup,
	AvatarIcon = AvatarIcon,
	AvatarIconGroup = AvatarIconGroup,
	Badge = Badge,
	Breadcrumb = Breadcrumb,
	Button = Button,
	ButtonGroup = ButtonGroup,
	Card = Card,
	Checkbox = Checkbox,
	CheckboxGroup = CheckboxGroup,
	Chip = Chip,
	ChipGroup = ChipGroup,
	Coachmark = Coachmark,
	ColorPicker = ColorPicker,
	ColorSlider = ColorSlider,
	DataSlider = DataSlider,
	DateTimePicker = DateTimePicker,
	Dialog = Dialog,
	Divider = Divider,
	Dropdown = Dropdown,
	EducationalTooltip = EducationalTooltip,
	Grid = Grid,
	HeaderBar = HeaderBar,
	Empty = Empty,
	FeedbackAlert = FeedbackAlert,
	FloatingBanner = FloatingBanner,
	Icon = Icon,
	IconButton = IconButton,
	IdentityIndicator = IdentityIndicator,
	Image = Image,
	InputChip = InputChip,
	InputLabel = InputLabel,
	InputSlider = InputSlider,
	-- **DEPRECATED**: KeyLabel is deprecated. Use Shortcut instead.
	KeyLabel = KeyLabel,
	Knob = Knob,
	Link = Link,
	List = List,
	Loading = Loading,
	Media = Media,
	Metadata = Metadata,
	Menu = Menu,
	NavigationBar = NavigationBar,
	NavigationDrawer = NavigationDrawer,
	NavigationRail = NavigationRail,
	NumberInput = NumberInput,
	OptionSelectorGroup = OptionSelectorGroup,
	Pagination = Pagination,
	Pill = Chip,
	Popover = Popover,
	Progress = Progress,
	RadioGroup = RadioGroup,
	Rating = Rating,
	SearchInput = SearchInput,
	ScrollView = ScrollView,
	SegmentedControl = SegmentedControl,
	Sheet = Sheet,
	Shortcut = Shortcut,
	Skeleton = Skeleton,
	Slider = Slider,
	Snackbar_DEPRECATED = Snackbar_DEPRECATED,
	StatusBadge = StatusBadge,
	StatusIndicator = StatusIndicator,
	Stepper = Stepper,
	SystemBanner = SystemBanner,
	Tabs = Tabs,
	Text = Text,
	TextArea = TextArea,
	TextInput = TextInput,
	TileIcon = TileIcon,
	TilePlayer = TilePlayer,
	Toggle = Toggle,
	ToggleGroup = ToggleGroup,
	Tooltip = Tooltip,
	Toast = Toast,
	View = View,

	-- Providers
	FoundationProvider = require(script.Providers.Foundation),
	OverlayProvider = require(script.Providers.Overlay),
	ResponsiveProvider = ResponsiveProvider,
	BackgroundStyleContext = require(script.Providers.Style.BackgroundStyleContext),

	-- Hooks
	Hooks = {
		useBreakpoint = require(script.Providers.Responsive.Hooks.useBreakpoint),
		useResponsiveValue = require(script.Providers.Responsive.Hooks.useResponsiveValue),
		useResponsive = require(script.Providers.Responsive.useResponsive),
		useCumulativeBackground = require(script.Utility.useCumulativeBackground),
		useCursor = require(script.Providers.Cursor.useCursor),
		useDefaultTags = require(script.Utility.useDefaultTags),
		useDialogNavigation = require(script.Components.Dialog.useDialogNavigation),
		useSheetNavigation = require(script.Components.Sheet.useSheetNavigation),
		useHeaderBarHeight = require(script.Components.HeaderBar.useHeaderBarHeight),
		useIconSize = require(script.Utility.useIconSize),
		useMeasurableRef = require(script.Components.Popover.useMeasurableRef),
		useNavigationRailCollapse = require(script.Components.NavigationRail.useNavigationRailCollapse),
		useOverlay = require(script.Providers.Overlay.useOverlay),
		usePointerPosition = require(script.Utility.usePointerPosition),
		usePreferences = require(script.Providers.Preferences.usePreferences),
		usePulseBinding = require(script.Utility.usePulseBinding),
		useRotation = require(script.Utility.useRotation),
		useScaledValue = require(script.Utility.useScaledValue),
		useStyleSheet = require(script.Providers.Style.StyleSheetContext).useStyleSheet,
		useStyleTags = require(script.Providers.Style.useStyleTags),
		useTextSize = require(script.Utility.useTextSize),
		useTextSizeOffset = require(script.Providers.Style.useTextSizeOffset),
		useTokens = require(script.Providers.Style.useTokens),
		withCursor = require(script.Providers.Cursor.withCursor),
		withTokens_DEPRECATED = require(script.Providers.Style.withTokens_DEPRECATED),
	},

	-- Enums
	Enums = {
		AccessoryType = AccessoryType,
		AlertSeverity = AlertSeverity,
		AlertVariant = AlertVariant,
		BannerSize = BannerSize,
		BannerVariant = BannerVariant,
		BannerContextPresentation = BannerContextPresentation,
		BannerContextVariant = BannerContextVariant,
		AvatarGroupType = AvatarGroupType,
		AvatarIconSize = AvatarIconSize,
		AvatarSize = AvatarSize,
		BadgeShape = BadgeShape,
		BadgeSize = BadgeSize,
		BadgeVariant = BadgeVariant,
		Breakpoint = Breakpoint,
		-- **DEPRECATED**: ButtonSize is deprecated. Use InputSize instead.
		ButtonSize = require(script.Enums.InputSize),
		ButtonVariant = ButtonVariant,
		CardDensity = CardDensity,
		CardHeaderSize = CardHeaderSize,
		CardHeight = CardHeight,
		CardMediaAspectRatio = CardMediaAspectRatio,
		CardMediaPlacement = CardMediaPlacement,
		CardVariant = CardVariant,
		-- **DEPRECATED**: CheckboxSize is deprecated. Use InputSize instead.
		CheckboxSize = require(script.Enums.InputSize),
		ControlState = ControlState,
		ChipGroupVariant = ChipGroupVariant,
		ChipSize = ChipSize,
		ChipVariant = ChipVariant,
		ColorMode = ColorMode,
		ColorSliderType = ColorSliderType,
		CursorType = CursorType,
		DataSliderAccessoryPlacement = DataSliderAccessoryPlacement,
		DateTimePickerVariant = DateTimePickerVariant,
		Device = Device,
		DialogSize = DialogSize,
		-- **DEPRECATED**: DividerOrientation is deprecated. Use Orientation instead.
		DividerOrientation = require(script.Enums.Orientation),
		DividerVariant = DividerVariant,
		FillBehavior = FillBehavior,
		FontName = FontName,
		IconButtonIndicatorType = IconButtonIndicatorType,
		IconName = IconName,
		IconPosition = IconPosition,
		IconSize = IconSize,
		IconVariant = IconVariant,
		IdentityIndicatorSize = IdentityIndicatorSize,
		InputFocusBehavior = InputFocusBehavior,
		InputSize = InputSize,
		InputVariant = InputVariant,
		InputPlacement = InputPlacement,
		InputLabelSize = InputLabelSize,
		LineClamp = LineClamp,
		LinkVariant = LinkVariant,
		ListItemInputType = ListItemInputType,
		MediaAspectRatio = MediaAspectRatio,
		MediaOrientation = MediaOrientation,
		MediaScrimType = MediaScrimType,
		MetadataSize = MetadataSize,
		NumberInputControlsVariant = NumberInputControlsVariant,
		ScrubBehavior = ScrubBehavior,
		OnChangeCallbackReason = OnChangeCallbackReason,
		OnCloseCallbackReason = OnCloseCallbackReason,
		OptionSelectorGroupSize = OptionSelectorGroupSize,
		Orientation = Orientation,
		PaginationSize = PaginationSize,
		PaginationVariant = PaginationVariant,
		Placement = Placement,
		PopoverAlign = PopoverAlign,
		PopoverSide = PopoverSide,
		ProgressShape = ProgressShape,
		ProgressSize = ProgressSize,
		RatingValue = RatingValue,
		Radius = Radius,
		ReactionName = ReactionName,
		SearchInputShape = SearchInputShape,
		SegmentedControlVariant = SegmentedControlVariant,
		ShortcutSeparator = ShortcutSeparator,
		ShortcutVariant = ShortcutVariant,
		ScrollBarVisibility = ScrollBarVisibility,
		SliderType = SliderType,
		SliderVariant = SliderVariant,
		StateLayerAffordance = StateLayerAffordance,
		StateLayerMode = StateLayerMode,
		StatusBadgeShape = StatusBadgeShape,
		StatusBadgeSize = StatusBadgeSize,
		StatusBadgeVariant = StatusBadgeVariant,
		StatusIndicatorShape = StatusIndicatorShape,
		StatusIndicatorSize = StatusIndicatorSize,
		StatusIndicatorVariant = StatusIndicatorVariant,
		SwipeBehavior = SwipeBehavior,
		TextOverflow = TextOverflow,
		-- **DEPRECATED**: Theme is deprecated. Use ColorMode instead.
		Theme = Theme,
		ThemeName = ThemeName,
		ThumbnailType = ThumbnailType,
		ThumbnailSize = ThumbnailSize,
		-- **DEPRECATED**: ToggleSize is deprecated. Use InputSize instead.
		ToggleSize = require(script.Enums.InputSize),
		UserPresence = UserPresence,
		Visibility = Visibility,
	},

	-- Utility
	Utility = {
		getStyleSheet = StyleSheetRegistry.getStyleSheet,
		addStyleTags = StyleSheetRegistry.addStyleTags,
		releaseStyleSheet = StyleSheetRegistry.releaseStyleSheet,
		getTokens = Tokens.getTokens,
		blendColors = require(script.Utility.blendColors),
		composeStyleVariant = require(script.Utility.composeStyleVariant),
		getBuilderIconForKeycode = require(script.Utility.getBuilderIconForKeycode),
		getBuilderIconForCurrentPlatform = require(script.Utility.getBuilderIconForCurrentPlatform),
		getBuilderIconVariant = require(script.Utility.getBuilderIconVariant),
		getGridMetrics = require(script.Utility.getGridMetrics),
		getRbxThumb = require(script.Utility.getRbxThumb),
		getIconRichText = require(script.Utility.getIconRichText),
		getTextBoundsAsync = require(script.Utility.getTextBoundsAsync),
		getTextSizeOffset = require(script.Utility.getTextSizeOffset),
		indexBindable = require(script.Utility.indexBindable),
		-- **DEPRECATED**: Utility.mockComponent is deprecated. Use FoundationTestingLibrary.mockComponent instead.
		mockComponent = require(script.Utility.mockComponent),
		withCommonProps = require(script.Utility.withCommonProps),
		withDefaults = require(script.Utility.withDefaults),
		isBuilderIcon = require(script.Utility.isBuilderIcon),
		isPointInGuiObjectBounds = require(script.Utility.isPointInGuiObjectBounds),
		normalizeFontFace = require(script.Utility.normalizeFontFace),
		preloadCloudAssets = require(script.Utility.preloadAssets),
		Flags = require(script.Utility.Flags),
	},

	-- Unstable APIs, do not use
	UNSTABLE = {
		-- Use View/Text/Image instead
		Interactable = require(script.Components.Interactable),
		withCursorMigration = require(script.Providers.Cursor.withCursorMigration),
		BaseMenu = BaseMenu,
	},
})

if _G.__FOUNDATION_TRACK_USAGE__ then
	local UsageTracker = require(script.Parent.UsageTracker)

	Foundation = UsageTracker.trackMemberAccess("Foundation", Foundation, UsageTracker.isReactComponent)
end

if _G.__FOUNDATION_TRACE_LOG__ then
	local Logger = require(script.Utility.Logger)
	Logger:enableTraceLog()
end

return Foundation
