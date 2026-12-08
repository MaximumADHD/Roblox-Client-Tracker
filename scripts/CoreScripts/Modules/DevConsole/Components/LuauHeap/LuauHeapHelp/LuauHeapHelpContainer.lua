--!strict
local CorePackages = game:GetService("CorePackages")
local Packages = CorePackages.Packages
local React = require(Packages.React)

local LuauHeapHelpView = require(script.Parent.LuauHeapHelpView)
local useLuauHeapHelpViewModel = require(script.Parent.useLuauHeapHelpViewModel)

local function LuauHeapHelpContainer(props: useLuauHeapHelpViewModel.Props)
	local viewProps = useLuauHeapHelpViewModel(props)
	return React.createElement(LuauHeapHelpView, viewProps)
end

return LuauHeapHelpContainer
