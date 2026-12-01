local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local Rodux = require(CorePackages.Packages.Rodux)
local Promise = require(CorePackages.Packages.Promise)
local InspectAndBuyFolder = script.Parent.Parent
local Reducer = require(InspectAndBuyFolder.Reducers.InspectAndBuyReducer)
local Network = require(InspectAndBuyFolder.Services.Network)
local Thunk = require(InspectAndBuyFolder.Thunk)
local SetAssets = require(InspectAndBuyFolder.Actions.SetAssets)
local GetPlusExclusiveItemDetails = require(script.Parent.GetPlusExclusiveItemDetails)

local function createNetwork(response: any?, shouldFail: boolean?)
	local requests = {}
	local network = {
		getBatchItemDetailsV2 = function(items)
			table.insert(requests, items)
			if shouldFail then
				return Promise.reject("network failure")
			end
			return Promise.resolve(response)
		end,
	}
	return network, requests
end

describe("GetPlusExclusiveItemDetails", function()
	it("fetches all the assets in one request and keeps their Plus exclusivity", function()
		local store = Rodux.Store.new(Reducer)
		store:dispatch(SetAssets({
			{ assetId = "111", isPlusExclusive = true, isForSale = false },
			{ assetId = "333", isPlusExclusive = true, isForSale = false },
		}))
		local network, requests = createNetwork({
			data = {
				{ id = 111, itemType = "Asset", isPurchasable = true, price = 0 },
				{ id = 333, itemType = "Asset", isPurchasable = true, price = 0 },
			},
		})

		Thunk.test(GetPlusExclusiveItemDetails({ "111", "333" }), store, { [Network] = network })

		expect(requests).toEqual({
			{
				{ itemType = Enum.AvatarItemType.Asset.Value, id = 111 },
				{ itemType = Enum.AvatarItemType.Asset.Value, id = 333 },
			},
		})
		local assets = store:getState().assets
		expect(assets["111"].isForSale).toBe(true)
		expect(assets["111"].isPlusExclusive).toBe(true)
		expect(assets["333"].isForSale).toBe(true)
	end)

	it("leaves the assets unchanged when the request fails", function()
		local store = Rodux.Store.new(Reducer)
		store:dispatch(SetAssets({ { assetId = "111", isPlusExclusive = true, isForSale = false } }))
		local network = createNetwork(nil, true)

		Thunk.test(GetPlusExclusiveItemDetails({ "111" }), store, { [Network] = network })

		expect(store:getState().assets["111"].isForSale).toBe(false)
	end)
end)
