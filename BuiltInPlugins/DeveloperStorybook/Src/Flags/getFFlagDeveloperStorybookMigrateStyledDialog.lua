local Packages = script.Parent.Parent.Parent.Packages
local getFFlagDevFrameworkRemoveStyledDialog =
	require(Packages.Framework).SharedFlags.getFFlagDevFrameworkRemoveStyledDialog

game:DefineFastFlag("DeveloperStorybookMigrateStyledDialog", false)

-- StyledDialog asserts once DevFrameworkRemoveStyledDialog is on, so that flag forces the migrated path.
return function()
	return game:GetFastFlag("DeveloperStorybookMigrateStyledDialog") or getFFlagDevFrameworkRemoveStyledDialog()
end
