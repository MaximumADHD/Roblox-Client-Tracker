local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)
local ReactUtils = require(Packages.ReactUtils)

local Flags = require(Foundation.Utility.Flags)
local StudioUri = require(Foundation.Utility.Plugin.StudioUri)
type StudioUri = StudioUri.StudioUri

local Types = require(script.Parent.Types)
type PanelHandle = Types.PanelHandle
type PanelPosition = Types.PanelPosition

local function usePanel(props: {
	isOpen: boolean,
	anchorUri: StudioUri,
	onClose: () -> (),
	position: PanelPosition,
	depth: number?,
	parentPopoverId: string?,
	isFocusable: boolean?,
	initialSize: Vector2?,
	registerPanelAsync: (
		anchorUri: StudioUri,
		position: PanelPosition,
		onClose: () -> (),
		depth: number?,
		parentPopoverId: string?,
		isFocusable: boolean?,
		initialSize: Vector2?
	) -> (PanelHandle, () -> ()),
})
	local closePanelRef = React.useRef(nil :: (() -> ())?)
	local registerPropsRef = ReactUtils.useRefToState({
		anchorUri = props.anchorUri,
		position = props.position,
		depth = props.depth,
		parentPopoverId = props.parentPopoverId,
		isFocusable = if Flags.FoundationPopoverPluginFocusable then props.isFocusable else nil :: never,
		initialSize = if Flags.FoundationPopoverPluginPoolReclaim then props.initialSize else nil :: never,
	})

	-- These functions MUST be stable, otherwise the popover will be closed
	-- every time the component re-renders because of a complicated series of
	-- events.
	local stableOnClose = React.useRef(props.onClose)
	stableOnClose.current = props.onClose

	local stableRegisterPanelAsync = React.useRef(props.registerPanelAsync)
	stableRegisterPanelAsync.current = props.registerPanelAsync

	local panel: PanelHandle?
	local attachedWith = if Flags.FoundationPopoverPluginSettleRenders
		then React.useRef<<{ anchorUri: StudioUri, position: PanelPosition }?>>(nil)
		else nil :: never
	if Flags.FoundationPopoverPluginSettleRenders then
		local forceClosed, setForceClosed = React.useState(false)

		local handleExternalClose = React.useCallback(function()
			setForceClosed(true)
			stableOnClose.current()
		end, {})

		-- Store only the handle so async status changes do not re-render closed popovers.
		local registeredPanel, setRegisteredPanel = React.useState<<PanelHandle?>>(nil)
		local shouldRegister = props.isOpen and not forceClosed
		React.useEffect(function(): (() -> ())?
			if not shouldRegister then
				if closePanelRef.current then
					closePanelRef.current()
					closePanelRef.current = nil
				end
				attachedWith.current = nil
				setRegisteredPanel(nil)
				return nil
			end

			local registerProps = registerPropsRef.current
			local thread = task.spawn(function()
				local ok, panelHandler, onClose = pcall(
					stableRegisterPanelAsync.current,
					registerProps.anchorUri,
					registerProps.position,
					handleExternalClose,
					registerProps.depth,
					registerProps.parentPopoverId,
					if Flags.FoundationPopoverPluginFocusable then registerProps.isFocusable else nil,
					if Flags.FoundationPopoverPluginPoolReclaim then registerProps.initialSize else nil
				)
				if not ok then
					setRegisteredPanel(nil)
					return
				end
				closePanelRef.current = onClose
				attachedWith.current = { anchorUri = registerProps.anchorUri, position = registerProps.position }
				setRegisteredPanel(panelHandler)
			end)
			return function()
				task.cancel(thread)
			end
		end, { shouldRegister })

		panel = if not forceClosed then registeredPanel else nil

		React.useEffect(function()
			if not props.isOpen then
				setForceClosed(false)
			end
		end, { props.isOpen })
	else
		local forceClosed, setForceClosed = React.useState(false)

		local handleExternalClose = React.useCallback(function()
			setForceClosed(true)
			stableOnClose.current()
		end, {})

		local registeredPanelAsyncState = ReactUtils.useAsync(function(): PanelHandle?
			if props.isOpen and not forceClosed then
				local panelHandler, onClose = stableRegisterPanelAsync.current(
					registerPropsRef.current.anchorUri,
					registerPropsRef.current.position,
					handleExternalClose,
					registerPropsRef.current.depth,
					registerPropsRef.current.parentPopoverId,
					if Flags.FoundationPopoverPluginFocusable then registerPropsRef.current.isFocusable else nil,
					if Flags.FoundationPopoverPluginPoolReclaim then registerPropsRef.current.initialSize else nil
				)
				closePanelRef.current = onClose
				return panelHandler
			end

			if closePanelRef.current then
				closePanelRef.current()
				closePanelRef.current = nil
			end

			return nil
		end, { props.isOpen, registerPropsRef, forceClosed } :: { unknown })

		panel = if not forceClosed and registeredPanelAsyncState.status == "ok"
			then registeredPanelAsyncState.value
			else nil

		React.useEffect(function()
			if not props.isOpen then
				setForceClosed(false)
			end
		end, { props.isOpen })
	end

	if Flags.FoundationPopoverPluginSettleRenders then
		React.useEffect(function(): (() -> ())?
			if not panel then
				return nil
			end
			-- Registration sets the attachment. Skip its duplicate native call.
			local attached = attachedWith.current
			if attached and attached.anchorUri == props.anchorUri and attached.position == props.position then
				return nil
			end
			attachedWith.current = { anchorUri = props.anchorUri, position = props.position }
			local thread = task.spawn(function()
				panel.updateAsync({
					targetWidgetUri = props.anchorUri,
					targetAnchorPoint = props.position.targetAnchorPoint,
					subjectAnchorPoint = props.position.subjectAnchorPoint,
					offset = props.position.offset,
				})
			end)
			return function()
				task.cancel(thread)
			end
		end, { panel, props.anchorUri, props.position } :: { unknown })
	else
		ReactUtils.useAsync(function()
			if not panel then
				return nil
			end
			panel.updateAsync({
				targetWidgetUri = props.anchorUri,
				targetAnchorPoint = props.position.targetAnchorPoint,
				subjectAnchorPoint = props.position.subjectAnchorPoint,
				offset = props.position.offset,
			})
			return nil
		end, { panel, props.anchorUri, props.position } :: { unknown })
	end

	React.useEffect(function()
		return function()
			if closePanelRef.current then
				closePanelRef.current()
			end
		end
	end, {})

	return panel
end

return usePanel
