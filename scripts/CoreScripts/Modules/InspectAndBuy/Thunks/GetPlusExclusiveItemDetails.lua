local CorePackages = game:GetService("CorePackages")
local InspectAndBuyFolder = script.Parent.Parent
local Thunk = require(InspectAndBuyFolder.Thunk)
local Network = require(InspectAndBuyFolder.Services.Network)
local SendCounter = require(InspectAndBuyFolder.Thunks.SendCounter)
local Constants = require(InspectAndBuyFolder.Constants)
local AssetInfo = require(InspectAndBuyFolder.Models.AssetInfo)
local SetAssets = require(InspectAndBuyFolder.Actions.SetAssets)
local AvatarExperienceInspectAndBuy = require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

type BatchItemDetailsResponse = AvatarExperienceInspectAndBuy.BatchItemDetailsResponse
type BatchItemDetailsRequest = AvatarExperienceInspectAndBuy.BatchItemDetailsRequest

local requiredServices = {
	Network,
}

--[[
	Refetch the item details of the given assets in one request and store them with a single SetAssets,
	e.g. to refresh Plus-exclusive items' purchase status after the viewer's Roblox Plus status changes.
]]
local function GetPlusExclusiveItemDetails(assetIds: { string })
	return Thunk.new(script.Name, requiredServices, function(store, services)
		local network = services[Network]

		local request: { BatchItemDetailsRequest } = {}
		for _, assetId in assetIds do
			table.insert(request, { itemType = Enum.AvatarItemType.Asset.Value, id = tonumber(assetId) or 0 })
		end

		return network.getBatchItemDetailsV2(request):andThen(function(results: BatchItemDetailsResponse)
			if results and results.data then
				local assets = {}
				for _, result in results.data do
					table.insert(assets, AssetInfo.fromGetItemDetailsV2(result))
				end
				store:dispatch(SetAssets(assets))
			end
			store:dispatch(
				SendCounter(Constants.Counters.BatchGetItemDetails .. Constants.CounterSuffix.RequestSucceeded)
			)
		end, function()
			store:dispatch(
				SendCounter(Constants.Counters.BatchGetItemDetails .. Constants.CounterSuffix.RequestRejected)
			)
		end)
	end)
end

return GetPlusExclusiveItemDetails
