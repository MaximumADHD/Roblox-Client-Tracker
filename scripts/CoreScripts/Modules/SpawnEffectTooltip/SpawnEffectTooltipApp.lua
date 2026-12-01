local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local Snackbar = Foundation.Snackbar_DEPRECATED
local View = Foundation.View
local IconName = Foundation.Enums.IconName

local FIntSpawnEffectTooltipDurationSeconds = game:DefineFastInt("SpawnEffectTooltipDurationSeconds", 4)

export type Props = {
	onDismissed: () -> (),
}

local function SpawnEffectTooltipApp(props: Props): React.ReactNode
	local visible, setVisible = React.useState(true)
	React.useEffect(function()
		local timer = task.delay(FIntSpawnEffectTooltipDurationSeconds, function()
			setVisible(false)
			props.onDismissed()
		end)
		return function()
			task.cancel(timer)
		end
	end, { props.onDismissed })

	if not visible then
		return nil
	end

	return React.createElement(View, {
		tag = "col align-x-center anchor-bottom-center size-full-0 auto-y",
		Position = UDim2.fromScale(0.5, 0.9),
	}, {
		SnackbarContent = React.createElement(Snackbar, {
			title = RobloxTranslator:FormatByKey("Feature.RobloxSubscription.Notification.SpawnEffectFTUX"),
			icon = IconName.RobloxPlus,
		}),
	})
end

return SpawnEffectTooltipApp
