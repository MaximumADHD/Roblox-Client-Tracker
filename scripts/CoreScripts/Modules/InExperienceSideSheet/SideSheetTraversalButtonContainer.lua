local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local BackButtonController = require(RobloxGui.Modules.Settings.BackButtonController)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)

local SideSheetTraversalButton = InExperienceSideSheet.SideSheetTraversalButton
local FFlagAddTraversalBackButton = CoreScriptsRoactCommon.Traversal.Flags.FFlagAddTraversalBackButton

-- AdTeleportMethod is not declared on the engine Enum type.
-- lute-lint-ignore(avoidAny): AdTeleportMethod is missing from the engine Enum type
local inGameMenuBackButton = (Enum :: any).AdTeleportMethod.InGameMenuBackButton

-- FFlagAddTraversalBackButton moves this button into the top bar. Hide the
-- side-sheet copy then so the same back action is not shown in both places.
local shouldShowLegacyTraversalButton = not FFlagAddTraversalBackButton and BackButtonController.hasReturnUniverse()

type Props = {
	layoutOrder: number?,
}

local function SideSheetTraversalButtonContainer(props: Props): React.ReactNode
	local text, setText = React.useState(BackButtonController.getTooltipText())

	React.useEffect(function(): () -> ()
		local alive = true
		BackButtonController.onTooltipTextReady(function()
			if alive then
				setText(BackButtonController.getTooltipText())
			end
		end)

		return function()
			alive = false
		end
	end, {})

	if SideSheetTraversalButton == nil then
		return nil
	end

	return React.createElement(SideSheetTraversalButton, {
		layoutOrder = props.layoutOrder,
		text = text,
		onActivated = function()
			BackButtonController.initiateBackButtonTeleport(inGameMenuBackButton)
		end,
	})
end

-- The sheet renders a divider whenever this component is passed, so the module is nil
-- when the button should stay hidden. Analyze needs a single return here: a bare nil
-- does not union with React.memo's type, and an early `nil :: never` return makes the
-- memo return unreachable.
return if shouldShowLegacyTraversalButton and SideSheetTraversalButton ~= nil
	then React.memo(SideSheetTraversalButtonContainer)
	else nil :: never
