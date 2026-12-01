local Main = script.Parent.Parent.Parent
local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

-- Restoring scans Studio's services and loads every storybook it finds. Find none.
jest.mock(Main.Src.Util.findStorybooks, function()
	return function()
		return {}
	end
end)

local Rodux = require(Main.Packages.Rodux)
local MainReducer = require(Main.Src.Reducers.MainReducer)
local RestoreState = require(script.Parent.RestoreState)

local function createStore()
	return Rodux.Store.new(MainReducer, nil, {
		Rodux.thunkMiddleware,
	})
end

describe("RestoreState", function()
	it("should keep the Flags tab hidden when it was turned off", function()
		local store = createStore()
		store:dispatch(RestoreState({
			searchFilter = "",
			showFlagsTab = false,
		}))
		expect(store:getState().Stories.showFlagsTab).toBe(false)
	end)

	it("should show the Flags tab for saves made before the setting existed", function()
		local store = createStore()
		store:dispatch(RestoreState({
			searchFilter = "",
		}))
		expect(store:getState().Stories.showFlagsTab).toBe(true)
	end)
end)
