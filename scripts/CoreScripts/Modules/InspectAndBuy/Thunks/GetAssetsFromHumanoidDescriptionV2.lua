--!nonstrict

--[[
    Thunk to fetch avatar preview details from a humanoid description model
]]
local InspectAndBuyFolder = script.Parent.Parent
local Thunk = require(InspectAndBuyFolder.Thunk)
local AssetInfo = require(InspectAndBuyFolder.Models.AssetInfo)
local SetEquippedAssets = require(InspectAndBuyFolder.Actions.SetEquippedAssets)
local Constants = require(InspectAndBuyFolder.Constants)
local GetAvatarPreview = require(InspectAndBuyFolder.Thunks.GetAvatarPreview)
local SendCounter = require(InspectAndBuyFolder.Thunks.SendCounter)

local CorePackages = game:GetService("CorePackages")
local Promise = require(CorePackages.Packages.Promise)
local AvatarExperienceFlags = require(CorePackages.Workspace.Packages.AvatarExperienceFlags)
local AvatarBackground = require(CorePackages.Workspace.Packages.DataHydration.AvatarBackground)
local FFlagAXInspectAndBuyMakeupSupport = AvatarExperienceFlags.FFlagAXInspectAndBuyMakeupSupport
local FFlagAXInspectAndBuyAvatarBackground = AvatarExperienceFlags.FFlagAXInspectAndBuyAvatarBackground
local FFlagAXInspectAndBuySpawnEffects = AvatarExperienceFlags.FFlagAXInspectAndBuySpawnEffects

local requiredServices = {}

local function getAssetIds(humanoidDescription)
	local assets = {}

	local headAssetParsed = false

	for assetTypeId, name in Constants.AssetTypeIdStringToHumanoidDescriptionProp do
		if Constants.AssetTypeIdToAccessoryTypeEnum[assetTypeId] == nil then
			local assetIds = humanoidDescription[name] or ""

			--[[
				The avatar preview API does not allow duplicate asset IDs to be passed in.
				The humanoid description contains attributes for both classic and dynamic heads.
				If a head asset  (dynamic or classic)has already been encountered, it should not
				be added again when parsing further asset IDs.

				It appears the engine humanoid description stores the asset id of the head twice - 
				if a classic head is equipped, the dynamic head attribute will also have this id,
				and visa versa.
			]]
			local isHeadAsset = assetTypeId == tostring(Enum.AssetType.Head.Value)
				or assetTypeId == tostring(Enum.AssetType.DynamicHead.Value)
			if headAssetParsed and isHeadAsset then
				continue
			end
			if isHeadAsset then
				headAssetParsed = true
			end
			for _, id in string.split(assetIds) do
				if tonumber(id) and id ~= "0" then
					table.insert(assets, AssetInfo.fromHumanoidDescription(id))
				end
			end
		end
	end

	local accessories = humanoidDescription:GetAccessories(--[[includeRigidAccessories =]] true)
	for _, accessory in accessories do
		assets[#assets + 1] = AssetInfo.fromHumanoidDescriptionAccessory(accessory)
	end

	local emotes = humanoidDescription:GetEmotes()

	for _, emote in emotes do
		for _, assetId in emote do
			assets[#assets + 1] = AssetInfo.fromHumanoidDescription(assetId)
		end
	end

	if FFlagAXInspectAndBuyMakeupSupport then
		for _, child in humanoidDescription:GetChildren() do
			if child:IsA("MakeupDescription") and child.AssetId > 0 then
				assets[#assets + 1] = AssetInfo.fromHumanoidDescription(child.AssetId)
			end
		end
	end

	if FFlagAXInspectAndBuySpawnEffects then
		for _, child in humanoidDescription:GetChildren() do
			if child:IsA("AvatarEffectDescription") and child.AssetId > 0 then
				assets[#assets + 1] = AssetInfo.fromHumanoidDescription(child.AssetId)
			end
		end
	end

	return assets
end

local function withEquippedBackground(store, assets, userId)
	if userId == nil or userId == "" then
		return Promise.resolve(assets)
	end
	return AvatarBackground.getAvatarBackgroundStore(false)
		.awaitAvatarBackground(userId)
		:andThen(function(background)
			if not background.assetId then
				return assets
			end
			local assetsWithBackground = table.clone(assets)
			table.insert(assetsWithBackground, AssetInfo.fromHumanoidDescription(background.assetId))
			return assetsWithBackground
		end)
		:catch(function()
			store:dispatch(SendCounter(Constants.Counters.GetAvatarBackground .. Constants.CounterSuffix.RequestFailed))
			return assets
		end)
end

--[[
	Requests the avatar preview with the inspected player's equipped background included. With no
	player id (InspectPlayerFromHumanoidDescription) there's no background to look up, so it resolves
	right away. getIsMenuOpen is only passed when the lookup can be async, and skips the dispatch if
	the menu closed before it finished.
]]
local function dispatchPreviewWithEquippedBackground(store, assets, getIsMenuOpen)
	withEquippedBackground(store, assets, store:getState().playerId):andThen(function(previewAssets)
		if getIsMenuOpen and not getIsMenuOpen() then
			return
		end
		store:dispatch(GetAvatarPreview(previewAssets))
	end)
end

--[[
	Given a humanoid description object, parse through the asset ids and get information for each asset.
    The Avatar Inspect API should return a list of assets and bundles available for purchase based off
    the humanoid description.
]]
local function GetAssetsFromHumanoidDescriptionV2(humanoidDescription, isForLocalPlayer, getIsMenuOpen)
	return Thunk.new(script.Name, requiredServices, function(store, services)
		local assets = getAssetIds(humanoidDescription)
		if not isForLocalPlayer then
			if FFlagAXInspectAndBuyAvatarBackground then
				dispatchPreviewWithEquippedBackground(store, assets, getIsMenuOpen)
			else
				store:dispatch(GetAvatarPreview(assets))
			end
		else
			store:dispatch(SetEquippedAssets(assets))
		end
	end)
end

return GetAssetsFromHumanoidDescriptionV2
