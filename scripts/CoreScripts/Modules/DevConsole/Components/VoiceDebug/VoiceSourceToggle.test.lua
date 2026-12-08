local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local it = JestGlobals.it
local expect = JestGlobals.expect
local Roact = require(CorePackages.Packages.Roact)

local VoiceSourceToggle = require(script.Parent.VoiceSourceToggle)
local Constants = require(script.Parent.Parent.Parent.Constants)

local function allTextButtons(instance): { TextButton }
	local buttons = {}
	for _, descendant in instance:GetDescendants() do
		if descendant:IsA("TextButton") then
			table.insert(buttons, descendant)
		end
	end
	return buttons
end

local function segmentElement(rootElement, source)
	return rootElement.props[Roact.Children][source]
end

it("should create and destroy without errors", function()
	local instance = Roact.mount(Roact.createElement(VoiceSourceToggle, {
		source = "inExperience",
		onSourceChanged = function() end,
	}))
	Roact.unmount(instance)
end)

it("should render both option labels", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(VoiceSourceToggle, {
			source = "inExperience",
			onSourceChanged = function() end,
		}),
		container
	)

	local labels = {}
	for _, button in allTextButtons(container) do
		table.insert(labels, button.Text)
	end
	Roact.unmount(instance)

	expect(table.find(labels, "In-experience")).toBeTruthy()
	expect(table.find(labels, "Party voice")).toBeTruthy()
end)

it("shows the selected segment in bright text with an underline, and the other dimmed with none", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(VoiceSourceToggle, {
			source = "inExperience",
			onSourceChanged = function() end,
		}),
		container
	)

	local selectedButton, unselectedButton
	for _, button in allTextButtons(container) do
		if button.Text == "In-experience" then
			selectedButton = button
		elseif button.Text == "Party voice" then
			unselectedButton = button
		end
	end

	local selectedHasUnderline = false
	for _, descendant in selectedButton:GetChildren() do
		if descendant.Name == "Underline" then
			selectedHasUnderline = true
		end
	end
	local unselectedHasUnderline = false
	for _, descendant in unselectedButton:GetChildren() do
		if descendant.Name == "Underline" then
			unselectedHasUnderline = true
		end
	end

	Roact.unmount(instance)

	expect(selectedButton.TextColor3).toBe(Constants.Color.Text)
	expect(unselectedButton.TextColor3).never.toBe(Constants.Color.Text)
	expect(selectedHasUnderline).toBe(true)
	expect(unselectedHasUnderline).toBe(false)
end)

it("invokes onSourceChanged with the other source when the unselected segment is activated", function()
	local requestedSource = nil
	local element = VoiceSourceToggle({
		source = "inExperience",
		onSourceChanged = function(newSource)
			requestedSource = newSource
		end,
	})

	segmentElement(element, "party").props[Roact.Event.Activated]()

	expect(requestedSource).toBe("party")
end)

it("does not invoke onSourceChanged when the already-selected segment is activated", function()
	local called = false
	local element = VoiceSourceToggle({
		source = "inExperience",
		onSourceChanged = function()
			called = true
		end,
	})

	segmentElement(element, "inExperience").props[Roact.Event.Activated]()

	expect(called).toBe(false)
end)
