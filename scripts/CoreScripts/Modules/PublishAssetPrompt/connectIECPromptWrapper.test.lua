--[[
	Verifies the IEC prompt connector's prop, subscription, and component lifecycle contracts.
]]
local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach

local React = require(CorePackages.Packages.React)
local rtl = require(CorePackages.Packages.Dev.ReactTestingLibrary)
local act = require(CorePackages.Packages.ReactRoblox).act
local SignalsExperimental = require(CorePackages.Packages.SignalsExperimental)

local PublishPromptRoot = script.Parent
local GetIECPublishPromptStore = require(PublishPromptRoot.Stores.GetIECPublishPromptStore)
local connectIECPromptWrapper = require(PublishPromptRoot.connectIECPromptWrapper)

local Probe = React.Component:extend("IECPromptConnectorProbe")

function Probe:didMount()
	if self.props.onMount then
		self.props.onMount()
	end
end

function Probe:willUnmount()
	if self.props.onUnmount then
		self.props.onUnmount()
	end
end

function Probe:render()
	if self.props.onRender then
		self.props.onRender(self.props)
	end
	return React.createElement("TextLabel", {
		Text = (self.props.prefix or "") .. tostring(self.props.value),
	}, self.props.children)
end

local function mapPriceToProps(store, scope)
	return { value = store.getPriceInRobux(scope) }
end

describe("connectIECPromptWrapper", function()
	local store

	beforeEach(function()
		store = GetIECPublishPromptStore(--[[scope =]] false)
		store.reset()
	end)

	afterEach(function()
		rtl.cleanup()
		store.reset()
	end)

	it("passes incoming props and children while mapped props take precedence", function()
		store.setPriceInRobux(25)
		local Connected = connectIECPromptWrapper(mapPriceToProps)(Probe)
		local result = rtl.render(React.createElement(Connected, {
			prefix = "Price: ",
			value = "stale",
		}, {
			Child = React.createElement("TextLabel", { Text = "Child content" }),
		}))

		expect(result.getByText("Price: 25").Text).toBe("Price: 25")
		expect(result.getByText("Child content").Text).toBe("Child content")
	end)

	it("updates selected values and removes values cleared from the store", function()
		local Connected = connectIECPromptWrapper(mapPriceToProps)(Probe)
		local result = rtl.render(React.createElement(Connected))
		expect(result.getByText("nil").Text).toBe("nil")

		act(function()
			store.setPriceInRobux(0)
		end)
		expect(result.getByText("0").Text).toBe("0")

		act(function()
			store.reset()
		end)
		expect(result.getByText("nil").Text).toBe("nil")
	end)

	it("does not rerender for unrelated signals or unchanged derived props", function()
		store.setPriceInRobux(10)
		local renders = 0
		local Connected = connectIECPromptWrapper(function(promptStore, scope)
			return { value = promptStore.getPriceInRobux(scope) > 0 }
		end)(Probe)
		local result = rtl.render(React.createElement(Connected, {
			onRender = function()
				renders += 1
			end,
		}))
		local initialRenders = renders

		act(function()
			store.openValidationErrorModal("validation error")
			store.setPriceInRobux(20)
		end)
		expect(renders).toBe(initialRenders)
		expect(result.getByText("true").Text).toBe("true")

		act(function()
			store.setPriceInRobux(0)
		end)
		expect(renders).toBeGreaterThan(initialRenders)
		expect(result.getByText("false").Text).toBe("false")
	end)

	it("skips equal incoming props and preserves the child instance when props change", function()
		store.setPriceInRobux(10)
		local renders, mounts, unmounts = 0, 0, 0
		local Connected = connectIECPromptWrapper(mapPriceToProps)(Probe)
		local props = {
			prefix = "Before: ",
			onRender = function()
				renders += 1
			end,
			onMount = function()
				mounts += 1
			end,
			onUnmount = function()
				unmounts += 1
			end,
		}
		local result = rtl.render(React.createElement(Connected, props))
		local initialRenders = renders

		result.rerender(React.createElement(Connected, table.clone(props)))
		expect(renders).toBe(initialRenders)

		local nextProps = table.clone(props)
		nextProps.prefix = "After: "
		result.rerender(React.createElement(Connected, nextProps))
		expect(result.getByText("After: 10").Text).toBe("After: 10")
		expect(mounts).toBe(1)
		expect(unmounts).toBe(0)
	end)

	it("passes store operations through without executing or rebinding them", function()
		store.openPublishAvatarPrompt("first", {})
		store.openPublishMakeupLookPrompt("second", {}, {})
		local receivedProps
		local Connected = connectIECPromptWrapper(function(promptStore, scope)
			return {
				value = promptStore.getGuid(scope),
				closePrompt = promptStore.closeOpenPrompt,
			}
		end)(Probe)
		local result = rtl.render(React.createElement(Connected, {
			onRender = function(props)
				receivedProps = props
			end,
		}))

		expect(result.getByText("first").Text).toBe("first")
		expect(receivedProps.closePrompt).toBe(store.closeOpenPrompt)
		act(function()
			receivedProps.closePrompt()
		end)
		expect(store.getGuid(--[[scope =]] false)).toBe("second")
		expect(result.getByText("second").Text).toBe("second")
	end)

	it("observes batched updates as a complete selection", function()
		store.setPriceInRobux(10)
		store.setPromptVisibility(false)
		local observed = {}
		local Connected = connectIECPromptWrapper(function(promptStore, scope)
			return {
				value = tostring(promptStore.getPriceInRobux(scope)) .. ":" .. tostring(
					promptStore.getPromptVisible(scope)
				),
			}
		end)(Probe)
		local result = rtl.render(React.createElement(Connected, {
			onRender = function(props)
				table.insert(observed, props.value)
			end,
		}))
		table.clear(observed)

		act(function()
			SignalsExperimental.batch(function()
				store.setPriceInRobux(20)
				store.setPromptVisibility(true)
			end)
		end)

		expect(observed).toEqual({ "20:true" })
		expect(result.getByText("20:true").Text).toBe("20:true")
	end)

	it("stops evaluating the selection after its last consumer unmounts", function()
		local selections = 0
		local Connected = connectIECPromptWrapper(function(promptStore, scope)
			selections += 1
			return { value = promptStore.getPriceInRobux(scope) }
		end)(Probe)
		rtl.render(React.createElement(Connected))
		rtl.cleanup()
		local selectionsAfterUnmount = selections

		act(function()
			store.setPriceInRobux(20)
		end)
		expect(selections).toBe(selectionsAfterUnmount)
	end)
end)
