local Main = script:FindFirstAncestor("StudioFoundation")
local Packages = Main.Parent

local Foundation = require(Packages.Foundation)
local Framework = require(Packages.Framework)
local React = require(Packages.React)
local ReactRoblox = require(Packages.ReactRoblox)
local Signals = require(Packages.Signals)
local DialogContext = require(Main.Contexts.DialogContext)
local DialogDmIdContext = require(Main.Contexts.DialogDmIdContext)
local FoundationProviderAdapter = require(Main.Components.FoundationProviderAdapter)
local StudioUri = require(Main.Util.StudioUri)
local uriToTestId = require(Main.Util.uriToTestId)

local FFlagStudioFoundationDialogContext = require(Main.SharedFlags.getFFlagStudioFoundationDialogContext)()

local ContextServices = Framework.ContextServices
local Plugin = ContextServices.Plugin
local Focus = ContextServices.Focus
local e = React.createElement

-- A single React element is a table with props. A children map is not.
local function isReactElement(value: any): boolean
	return typeof(value) == "table" and (value.props ~= nil or value.component ~= nil or value["$$typeof"] ~= nil)
end

-- DeveloperFramework overlays portal into Focus. Point that at this dialog's panel, or they land in the
-- main widget and a modal dialog blocks them.
local function withDialogFocus(panel: PluginGui, children: React.ReactNode?): React.ReactNode?
	if children == nil or not panel:IsA("LayerCollector") then
		return children
	end
	local childMap = if isReactElement(children) then { Child = children } else children
	if typeof(childMap) ~= "table" then
		childMap = { Child = children }
	end
	return ContextServices.provide({ Focus.new(panel) }, childMap :: any)
end
local useTokens = Foundation.Hooks.useTokens
local getTokens = Foundation.Utility.getTokens

local function getStudioColorMode(): Foundation.ColorMode
	local ok, themeName = pcall(function()
		return settings().Studio.Theme.Name
	end)
	return if ok and themeName == "Light" then "Light" :: any else "Dark" :: any
end

-- The title bar color is read before the panel and its FoundationProvider exist, so callers
-- without a FoundationProvider of their own fall back to tokens for the current Studio theme.
local function useTitleBarColor(): Color3
	local tokens = useTokens()
	local fallbackTokens = React.useMemo(function()
		return if tokens.Color == nil then getTokens(getStudioColorMode()) else nil
	end, { tokens })
	return (fallbackTokens or tokens).Color.Surface.Surface_200.Color3
end

export type Props = {
	uri: StudioUri,
	getSize: Signals.getter<Vector2>,
	onClose: () -> ()?,
	children: React.ReactNode?,
	--- Defaults to true
	modal: boolean?,
	toolDialog: boolean?,
	-- Native window title bar text. Distinct from DialogView's in-content title.
	windowTitle: string?,
	-- When true, the window can be dragged. Its opening size is minSize, and content measurement does not move it.
	resizable: boolean?,
	minSize: Vector2?,
	-- Disambiguates the native panel id when the same URI is shown by more than one DataModel; when
	-- nil the id is derived from the URI alone.
	dmId: number?,
}

local function DialogPanel(props: Props)
	local plugin: Plugin = Plugin.use():get()
	local titleBarColor = useTitleBarColor()

	-- TODO (STUDIOPLAT-41649): This shouldn't be needed once PanelsManager:CreateAsync exists
	-- Prefer the prop (regular dialogs thread it through our Dialog chain); custom dialogs are rendered
	-- by third-party components that don't forward it, so fall back to context.
	local contextDmId = React.useContext(DialogDmIdContext.Context)
	local dmId = props.dmId or contextDmId
	local dialogId = React.useMemo(function()
		local baseId = `Dialog_{uriToTestId(props.uri)}`
		return if dmId ~= nil then `{baseId}_{dmId}` else baseId
	end, { props.uri, dmId } :: { unknown })

	local panels = React.useMemo(function()
		return plugin:GetPluginComponent("Panels") :: Panels
	end, { plugin })

	-- TODO (STUDIOPLAT-41649): This shouldn't be needed once PanelsManager:CreateAsync exists
	local panelUri = React.useMemo(function()
		return StudioUri.join(plugin:GetUri(), {
			Category = "Panels",
			ItemId = dialogId,
		})
	end, { plugin, dialogId } :: { unknown })

	-- TODO: When the turbofish operator is added to Luau, replace with this:
	-- local panel, setPanel = React.useState<<PluginGui?>>(nil)
	local panel: PluginGui?, setPanel = React.useState(nil :: PluginGui?)

	React.useEffect(
		function()
			local newPanel

			local thread = task.spawn(function()
				newPanel = plugin:CreateQWidgetPluginGui(dialogId, {
					Id = dialogId,
					InitialEnabled = true,
					ToolDialog = props.toolDialog,
					Modal = props.modal ~= false,
					-- Vector2.max is not in the selene standard library yet
					-- selene: allow(incorrect_standard_library_use)
					Size = Vector2.max(props.getSize(false), Vector2.new(1, 1)),
					DisableTitleBar = props.onClose == nil,
					Title = props.windowTitle,
					TitleBarColor = titleBarColor,
					Resizable = props.resizable,
					MinSize = props.minSize,
				})
				if newPanel:IsA("PluginGui") then
					-- The Title creation option is not applied to the native title bar.
					-- PluginGui.Title is what the window actually displays.
					if props.windowTitle ~= nil then
						newPanel.Title = props.windowTitle
					end
					if props.onClose then
						newPanel:BindToClose(props.onClose)
					end
				end
				newPanel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				setPanel(newPanel)
			end)

			return function()
				task.cancel(thread)
				if newPanel then
					newPanel:Destroy()
				end
				setPanel(nil)
			end
		end,
		{
			plugin,
			dialogId,
			props.getSize,
			props.minSize,
			props.resizable,
			props.windowTitle,
			setPanel,
			titleBarColor,
		} :: { unknown }
	)

	React.useEffect(function(): (() -> ())?
		if not panel or props.resizable then
			-- A resizable window keeps the size the user dragged. Content measurement would snap it back.
			return nil
		end

		-- Update the panel size when the getSize signal updates
		-- Returns a disposal function
		return Signals.createEffect(function(scope)
			-- selene: allow(incorrect_standard_library_use)
			local size = Vector2.max(props.getSize(scope), Vector2.new(1, 1))
			task.spawn(function()
				panels:SetSizeAsync(panelUri, size)
			end)
		end)
	end, { panel, props.getSize, props.resizable, panels, panelUri } :: { unknown })

	local dialogContextValue = if FFlagStudioFoundationDialogContext
		then React.useMemo(function(): DialogContext.DialogContextType?
			if not panel then
				return nil
			end
			return {
				id = dialogId,
				pluginGui = panel,
			}
		end, { dialogId, panel } :: { unknown })
		else nil :: never

	-- Don't render anything, including children, if the dialog is not yet created
	if not panel then
		return nil
	end

	if FFlagStudioFoundationDialogContext then
		return ReactRoblox.createPortal(
			e(
				DialogContext.Provider,
				{
					value = dialogContextValue,
				},
				e(FoundationProviderAdapter, {
					overlayGui = panel :: GuiBase2d,
				}, withDialogFocus(panel, props.children))
			),
			panel
		)
	end

	return ReactRoblox.createPortal(
		e(FoundationProviderAdapter, {
			overlayGui = panel :: GuiBase2d,
		}, withDialogFocus(panel, props.children)),
		panel
	)
end

return React.memo(DialogPanel)
