--[[
	Hosts a story component, mounting a separate React tree to display the story provided.

	Storybook allows stories to be reloaded using ModuleLoader, meaning that the copy of
	React that the story uses may also get reloaded. React can't render elements created
	from a separate load, so this provides a boundary which eliminates this issue.

	This also provides the benefit of letting stories use different versions or implementations
	of React to the Storybook itself, which is currently inherent as plugins do not share
	libraries with the Lua App.

	StoryHost also activates a React Inspector session for the story's React tree.
]]

local Main = script.Parent.Parent.Parent.Parent
local Types = require(Main.Src.Types)
local React = require(Main.Packages.React)
local Dash = require(Main.Packages.Dash)

local Framework = require(Main.Packages.Framework)
local ContextServices = Framework.ContextServices
local withContext = ContextServices.withContext

local Foundation = require(Main.Packages.Foundation)
local Text = Foundation.Text
local View = Foundation.View

local join = Dash.join
local reverse = Dash.reverse

local insert = table.insert

local PanelEntry = require(Main.Src.Redesign.Components.PanelEntry)

local StoryHost = React.PureComponent:extend("StoryHost")

type Props = {
	Name: string?,
	StoryRef: any,
	StoryProps: Types.StoryProps,
	ColorMode: string,
	ThemeName: string,
	Platform: string,
	Settings: Types.Settings,
	Focus: any,
	Plugin: any,
	-- Shown above the story.
	Controls: React.ReactNode?,
	-- Skip the info-panel chrome and render only the story frame.
	Bare: boolean?,
}

type State = {
	storyError: string?,
}

function StoryHost:init()
	self.paneRef = React.createRef()
	self.handle = nil
	self.state = { storyError = nil } :: State
	self.mounted = false
	self.mountedStory = nil
	self.root = nil
end

function StoryHost:didMount()
	self.mounted = true
	local ok, result = xpcall(function()
		self:_mountStory()
	end, function(err)
		local fullErr = tostring(err) .. "\n" .. debug.traceback()
		warn(fullErr)
		return fullErr
	end)
	if not ok then
		self:setState({
			storyError = result,
		})
	end
end

function StoryHost:_mountStory()
	local props = self.props :: Props
	local storyProps = self:getStoryProps()
	local storyComponent = storyProps.story
	local myReact = storyProps.definition.roact
	local myReactRoblox = storyProps.definition.reactRoblox
	local element = myReact.createElement(storyComponent, storyProps)
	if myReact.mount then
		-- Still using Roact or RoactCompat
		self.handle = myReact.mount(element, self.paneRef.current)
	else
		self.root = myReactRoblox.createRoot(self.paneRef.current)
		self.root:render(element)
	end
	-- StoryRef is optional. This thread is uncaught, so indexing a missing ref
	-- shows up as ERR and fails the FTF run even when the story mounted.
	local storyRef = props.StoryRef
	if storyRef == nil then
		return
	end
	spawn(function()
		-- Wait until the story has been loaded and Frame ref has become available
		while self.mounted do
			local currentHost = storyRef.current
			if currentHost then
				self:_mountInspector(currentHost)
				return
			else
				wait()
			end
		end
	end)
end

function StoryHost:_mountInspector(currentHost: Instance)
	local props = self.props :: Props
	local name = props.Name or "Story"
	local pluginGui = currentHost:FindFirstAncestorWhichIsA("PluginGui")
	local frameName = props.Name and "Story " .. name or "Story"
	local reversePrefix = { frameName }
	local parent = currentHost
	while parent ~= pluginGui do
		insert(reversePrefix, parent.Name)
		parent = parent.Parent
	end
	-- The inspector can fail to attach in certain weak security contexts
	pcall(function()
		self.inspector = Main.Packages.DeveloperTools.forLibrary("DeveloperStorybook", {
			rootInstance = pluginGui,
			rootPrefix = reverse(reversePrefix),
			pickerParent = currentHost:FindFirstAncestor("InfoPanel"),
		})
		self.inspector:addRoactTree(name, self.handle, React)
	end)
end

function StoryHost:_unmountStory()
	local storyProps = self:getStoryProps()
	local myReact = storyProps.definition.roact
	if self.root then
		self.root:unmount()
		self.root = nil
	elseif self.handle then
		myReact.unmount(self.handle)
		self.handle = nil
	end
	if self.inspector then
		self.inspector:destroy()
		self.inspector = nil
	end
end

function StoryHost:didUpdate(prevProps: Props)
	local props = self.props :: Props
	-- Don't update when our own state changes
	if
		props.StoryProps == prevProps.StoryProps
		and props.ColorMode == prevProps.ColorMode
		and props.ThemeName == prevProps.ThemeName
		and props.Platform == prevProps.Platform
		and props.Settings == prevProps.Settings
	then
		return
	end
	local storyProps = self:getStoryProps()
	local storyComponent = storyProps.story
	local myReact = storyProps.definition.roact
	-- A reloaded story is a new component. The previous root still points at the old modules.
	if self.mountedStory ~= nil and self.mountedStory ~= storyComponent then
		self:_unmountStory()
	end
	self.mountedStory = storyComponent
	local element = myReact.createElement(storyComponent, storyProps)
	-- Catch and display any error from trying to mount or update the story
	local ok, result = xpcall(function()
		if self.root then
			self.root:render(element)
		elseif self.handle then
			myReact.update(self.handle, element)
		else
			-- If the previous mounts have failed, try again now
			self:_mountStory()
		end
	end, function(err)
		return tostring(err) .. "\n" .. debug.traceback()
	end)
	if ok then
		self:setState({
			storyError = React.None,
		})
	else
		if self.root ~= nil or self.handle ~= nil then
			-- Try to clean up the failed story
			local ok2, err = pcall(function()
				self:_unmountStory()
			end)
			if not ok2 then
				warn(err)
			end
			self.root = nil
			self.handle = nil
		end
		self:setState({
			storyError = result,
		})
	end
end

function StoryHost:willUnmount()
	self.mounted = false
	self:_unmountStory()
end

function StoryHost:getStoryProps(): Types.StoryProps
	local props = self.props :: Props
	local storyProps = props.StoryProps
	return join(storyProps, {
		plugin = props.Plugin:get(),
		host = self.paneRef.current,
		focus = props.Focus:get(),
		-- Deprecated. Use colorMode instead.
		theme = props.ColorMode,
		colorMode = props.ColorMode,
		themeName = props.ThemeName,
		platform = props.Platform,
		settings = props.Settings,
		design = props.Design:get(),
	})
end

function StoryHost:render()
	local props = self.props
	local state = self.state

	local name = props.Name
	local layoutOrder = props.LayoutOrder

	local Error = if state.storyError
		then React.createElement(Text, {
			LayoutOrder = 4,
			Text = "An error occurred when loading the story:\n\n" .. state.storyError,
			tag = "auto-xy text-wrap text-align-x-left content-action-alert",
		})
		else nil

	-- If FoundationProvider is being provided around the story it will break any tags applied to this element.
	-- tags are dynamically registered in the nearest ancestor provider,
	-- but stylsheet added in the child FoundationProvider will take precedence and the tags may not be in it.
	-- Style this one only through props.
	-- lute-lint-ignore(noEnginePrimitives)
	local frame = React.createElement("Frame", {
		LayoutOrder = 3,
		ref = self.paneRef,
		AutomaticSize = if props.FixedSize then Enum.AutomaticSize.None else Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Size = if props.FixedSize then UDim2.fromScale(1, 1) else UDim2.fromScale(1, 0),
	})

	if props.Bare then
		return React.createElement(View, {
			LayoutOrder = layoutOrder,
			tag = "col size-full-0 auto-y",
		}, {
			Error = Error,
			Frame = frame,
		})
	end

	return React.createElement(PanelEntry, {
		Header = name or "Story",
		HideHeader = props.Controls ~= nil,
		Description = props.Summary or "",
		LayoutOrder = layoutOrder,
		Size = if props.FixedSize then UDim2.fromScale(1, 1) else nil,
	}, {
		Controls = props.Controls,
		Frame = if props.Controls
			then React.createElement(View, {
				LayoutOrder = 3,
				Size = if props.FixedSize then UDim2.fromScale(1, 1) else nil,
				tag = {
					["padding-large stroke-standard stroke-default radius-medium"] = true,
					["size-full-0 auto-y"] = not props.FixedSize,
				},
			}, {
				Frame = frame,
			})
			else frame,
		Error = Error,
	})
end

StoryHost = withContext({
	Design = ContextServices.Design or nil,
	Focus = ContextServices.Focus or nil,
	Plugin = ContextServices.Plugin or nil,
})(StoryHost)

return StoryHost
