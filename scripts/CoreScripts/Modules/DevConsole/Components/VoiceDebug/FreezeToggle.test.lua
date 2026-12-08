local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local it = JestGlobals.it
local expect = JestGlobals.expect
local Roact = require(CorePackages.Packages.Roact)

local FreezeToggle = require(script.Parent.FreezeToggle)

it("labels the button Freeze when not frozen", function()
	local element = FreezeToggle({ frozen = false, onToggle = function() end })
	expect(element.props.Text).toBe("Freeze")
end)

it("labels the button Frozen when frozen", function()
	local element = FreezeToggle({ frozen = true, onToggle = function() end })
	expect(element.props.Text).toBe("Frozen")
end)

it("invokes onToggle when activated", function()
	local called = false
	local element = FreezeToggle({
		frozen = false,
		onToggle = function()
			called = true
		end,
	})

	element.props[Roact.Event.Activated]()

	expect(called).toBe(true)
end)

it("should create and destroy without errors", function()
	local instance = Roact.mount(Roact.createElement(FreezeToggle, {
		frozen = false,
		onToggle = function() end,
	}))
	Roact.unmount(instance)
end)
