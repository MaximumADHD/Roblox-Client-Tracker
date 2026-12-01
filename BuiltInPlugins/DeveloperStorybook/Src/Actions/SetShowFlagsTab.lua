--[[
	Shows or hides the Flags tab in the sidebar.
]]

local Main = script.Parent.Parent.Parent
local Util = require(Main.Packages.Framework).Util
local Action = Util.Action

export type Props = {
	showFlagsTab: boolean,
}

return Action(script.Name, function(showFlagsTab: boolean): Props
	return {
		showFlagsTab = showFlagsTab,
	}
end)
