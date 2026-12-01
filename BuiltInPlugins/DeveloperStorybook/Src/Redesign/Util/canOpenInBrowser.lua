--[[
	StudioService:OpenInBrowser_DONOTUSE does nothing in Play or Run, and the play
	embed stubs StudioService. External links that use it stay hidden in both cases.
	Docs links use GuiService and are not gated here.
]]
local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)

local RunService = game:GetService("RunService")
-- StudioService does not exist in the player, where an embedded storybook can run.
local hasStudioService, studioService = pcall(function()
	return game:GetService("StudioService")
end)
local StudioService = if hasStudioService then studioService else nil

local function isEmbedded(): boolean
	return script:FindFirstAncestor("RunStorybook") ~= nil
end

local function allowed(isEdit: boolean, embedded: boolean): boolean
	return isEdit and not embedded
end

local function canOpenInBrowser(): boolean
	return hasStudioService and allowed(RunService:IsEdit(), isEmbedded())
end

-- RunState flips when Studio enters or leaves Play or Run, so a button that
-- mounted during edit does not stay up after the click would do nothing.
local function bindCanOpenInBrowser(onChange: () -> ()): () -> ()
	local connection = RunService:GetPropertyChangedSignal("RunState"):Connect(onChange)
	return function()
		connection:Disconnect()
	end
end

local function useCanOpenInBrowser(): boolean
	local canOpen, setCanOpen = React.useState(canOpenInBrowser())
	React.useEffect(function()
		return bindCanOpenInBrowser(function()
			setCanOpen(canOpenInBrowser())
		end)
	end, {})
	return canOpen
end

return {
	StudioService = StudioService,
	allowed = allowed,
	bindCanOpenInBrowser = bindCanOpenInBrowser,
	canOpenInBrowser = canOpenInBrowser,
	useCanOpenInBrowser = useCanOpenInBrowser,
}
