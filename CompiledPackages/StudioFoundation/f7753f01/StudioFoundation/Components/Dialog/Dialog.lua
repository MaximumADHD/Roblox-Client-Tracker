local Main = script:FindFirstAncestor("StudioFoundation")
local Packages = Main.Parent

local DialogPanel = require(Main.Components.Dialog.DialogPanel)
local DialogView = require(Main.Components.Dialog.DialogView)
local Foundation = require(Packages.Foundation)
local React = require(Packages.React)
local Signals = require(Packages.Signals)
local Types = require(Main.Types)
local useDialogTelemetry = require(Main.Components.Dialog.useDialogTelemetry)

local FFlagStudioFoundationDialogWidthRenderFix =
	require(Main.SharedFlags.getFFlagStudioFoundationDialogWidthRenderFix)()
local FFlagStudioFoundationDialogFooterContent = require(Main.SharedFlags.getFFlagStudioFoundationDialogFooterContent)()

local e = React.createElement

type Bindable<T> = Foundation.Bindable<T>
type DialogAction = Types.DialogAction
type DialogEscapeButtonAction = Types.DialogEscapeButtonAction

export type Props = {
	uri: StudioUri,
	-- Forwarded to DialogPanel so multiple DataModels showing the same URI get distinct native panels.
	dmId: number?,

	type: Types.DialogType, -- Not bindable since Icon's name and style properties aren't bindable
	title: Bindable<string?>,
	description: Bindable<string?>,
	image: Bindable<string?>,
	showIndeterminateProgressIndicator: Bindable<boolean?>,

	-- Button properties aren't bindable since Button's text and onActivated properties aren't bindable
	primaryAction: DialogAction?,
	secondaryAction: DialogAction?,
	tertiaryAction: DialogAction?,
	escapeAction: DialogEscapeButtonAction?,

	-- Content width for a dialog that hugs its content. By default, 350px.
	width: number?,
	-- Native window title bar text. The `title` prop is the in-content heading.
	windowTitle: string?,
	resizable: boolean?,
	-- Size the window opens at. Only applies when `resizable` is set.
	minSize: Vector2?,

	children: React.Node?,

	footerContent: React.Node?,

	-- Optional custom-dialog presentation overrides
	isContentFullBleed: boolean?,
	--- Defaults to true
	modal: boolean?,
	tertiaryActionVariant: Types.DialogTertiaryActionVariant?,
	toolDialog: boolean?,
}

local function Dialog(props: Props)
	local wrappedDialogActions = useDialogTelemetry(props)

	local getSize: Signals.getter<Vector2>
	local setSize: Signals.setter<Vector2>

	-- Resizable windows do not track content, so they open at minSize. Others start short and grow to fit.
	local initialWidth = if props.resizable and props.minSize then props.minSize.X else props.width or 350
	local initialHeight = if props.resizable and props.minSize then props.minSize.Y else 102

	if FFlagStudioFoundationDialogWidthRenderFix then
		-- TODO (STUDIOPLAT-41652): Fix dialog sizing/positioning logic with soft attachments in PanelsManager
		-- This will allow us to remove this hardcoded initial size
		local initialSize = React.useState(Vector2.new(initialWidth, initialHeight))

		getSize, setSize = React.useMemo(function()
			return Signals.createSignal(initialSize)
		end, { initialSize })

		-- Instantly set size for immediate render
		React.useEffect(function()
			setSize(initialSize)
		end, { initialSize :: unknown, setSize :: unknown })
	else
		getSize, setSize = React.useMemo(function()
			return Signals.createSignal(Vector2.new(initialWidth, initialHeight))
		end, { initialWidth, initialHeight })
	end

	local onAbsoluteSizeChanged = React.useCallback(function(rbx: GuiObject)
		setSize(rbx.AbsoluteSize)
	end, { setSize })

	return e(DialogPanel, {
		uri = props.uri,
		dmId = props.dmId,
		getSize = getSize,
		onClose = if wrappedDialogActions.escapeAction then wrappedDialogActions.escapeAction.onClose else nil,
		modal = props.modal,
		toolDialog = props.toolDialog,
		windowTitle = props.windowTitle,
		resizable = props.resizable,
		minSize = props.minSize,
	}, {
		DialogView = e(DialogView, {
			type = props.type,
			title = props.title,
			description = props.description,
			image = props.image,
			showIndeterminateProgressIndicator = props.showIndeterminateProgressIndicator,
			primaryAction = wrappedDialogActions.primaryAction,
			secondaryAction = wrappedDialogActions.secondaryAction,
			tertiaryAction = wrappedDialogActions.tertiaryAction,
			width = props.width,
			resizable = props.resizable,
			isContentFullBleed = props.isContentFullBleed,
			tertiaryActionVariant = props.tertiaryActionVariant,
			footerContent = if FFlagStudioFoundationDialogFooterContent then props.footerContent else nil,
			onAbsoluteSizeChanged = onAbsoluteSizeChanged,
		}, props.children),
	})
end

return React.memo(Dialog)
