--[[
	Adds a Lua listener to external c++ AssetService.h events,
	so that we can open a lua prompt when we receive a game-engine signal.
	This file is not a Roact component because we need to ensure that AssetService events are connected immediately
	on startup. This prevents a potential bug where prompts would not open if triggered early.
	More info here: https://jira.rbx.com/browse/AVBURST-10955
]]
local AssetService = game:GetService("AssetService")
local AvatarCreationService = game:GetService("AvatarCreationService")
local ExpAuthSvc = game:GetService("ExperienceAuthService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local CorePackages = game:GetService("CorePackages")
local SignalsExperimental = require(CorePackages.Packages.SignalsExperimental)

local PublishAssetPrompt = script.Parent
local FFlagUseSignalsForPublishAssetPrompt = require(PublishAssetPrompt.Flags.FFlagUseSignalsForPublishAssetPrompt)
local createIECPublishPromptStore =
	require(PublishAssetPrompt.Stores.GetIECPublishPromptStore.createIECPublishPromptStore)
local OpenPublishAssetPrompt = require(PublishAssetPrompt.Thunks.OpenPublishAssetPrompt)
local OpenPublishAvatarPrompt = require(PublishAssetPrompt.Thunks.OpenPublishAvatarPrompt)
local OpenPublishAvatarAssetPrompt = require(PublishAssetPrompt.Thunks.OpenPublishAvatarAssetPrompt)
local OpenPublishMakeupLookPrompt = require(PublishAssetPrompt.Thunks.OpenPublishMakeupLookPrompt)
local OpenResultModal = require(PublishAssetPrompt.Thunks.OpenResultModal)
local SetHumanoidModel = require(PublishAssetPrompt.Actions.SetHumanoidModel)
local SetAccessoryInstance = require(PublishAssetPrompt.Actions.SetAccessoryInstance)
local SetPriceInRobux = require(PublishAssetPrompt.Actions.SetPriceInRobux)
local OpenValidationErrorModal = require(PublishAssetPrompt.Actions.OpenValidationErrorModal)
local Analytics = require(CorePackages.Workspace.Packages.PurchasePrompt).PublishAssetAnalytics

local EngineFeaturePromptImportAnimationClipFromVideoAsyncEnabled =
	game:GetEngineFeature("PromptImportAnimationClipFromVideoAsyncEnabled")

local function updateModelAttachmentsWithWrapDeformers(avatarModel: Instance)
	-- The Avatar model needs to be parented to the DataModel for GetDeformedCFrameAsync to work
	avatarModel.Parent = RobloxReplicatedStorage

	for _, child in avatarModel:GetChildren() do
		if not child:IsA("MeshPart") then
			continue
		end

		local wrapDeformer = child:FindFirstChildWhichIsA("WrapDeformer")
		if not wrapDeformer then
			continue
		end

		for _, meshPartChild in child:GetChildren() do
			if not meshPartChild:IsA("Attachment") then
				continue
			end

			meshPartChild.CFrame = wrapDeformer:GetDeformedCFrameAsync(meshPartChild.CFrame)
		end
	end
end

local function setAnalyticsItemDetails(metadata)
	if metadata["instanceToPublish"] or metadata["serializedInstance"] then
		Analytics.setItemDetails(Analytics.ItemType.Asset, metadata["assetType"].Name)
	elseif metadata["outfitToPublish"] then
		Analytics.setItemDetails(Analytics.ItemType.Outfit, Enum.OutfitType.Avatar.Name)
	elseif metadata["makeupLookToPublish"] then
		Analytics.setItemDetails(Analytics.ItemType.Outfit, Enum.OutfitType.Makeup.Name)
	elseif metadata["accessoryToPublish"] then
		Analytics.setItemDetails(Analytics.ItemType.Asset, metadata["accessoryType"].Name)
	end
end

-- Remove with FFlagUseSignalsForPublishAssetPrompt.
type LegacyStore = {
	getState: (LegacyStore) -> { promptRequest: { promptInfo: { promptType: string?, guid: string? } } },
	dispatch: (LegacyStore, any) -> (),
}

local function ConnectAssetServiceEvents(promptStore: createIECPublishPromptStore.Store | LegacyStore)
	-- The rollout flag selects the implementation, but cannot narrow this union for Luau.
	local signalsStore = promptStore :: createIECPublishPromptStore.Store
	local store = promptStore :: LegacyStore -- Remove with FFlagUseSignalsForPublishAssetPrompt.
	local connections = {}

	-- Event that fires when the dev triggers the in-experience "Publish Asset" prompt.
	table.insert(
		connections,
		ExpAuthSvc.OpenAuthPrompt:Connect(function(guid, scopes, metadata)
			local isVideoToAnimationFlow = EngineFeaturePromptImportAnimationClipFromVideoAsyncEnabled
				and metadata["isVideoToAnimationFlow"]
			-- Check scopes; we only want to show the publish prompt for the CreatorAssetsCreate scope (but not for videoToAnimationFlow)
			if
				#scopes == 1
				and scopes[1] == Enum.ExperienceAuthScope.CreatorAssetsCreate
				and not isVideoToAnimationFlow
			then
				setAnalyticsItemDetails(metadata)

				-- We need to handle asset passed as either instance or as serialized string.
				if metadata["instanceToPublish"] then
					if FFlagUseSignalsForPublishAssetPrompt then
						signalsStore.openPublishAssetPrompt(
							metadata["instanceToPublish"],
							metadata["assetType"],
							guid,
							scopes
						)
					else
						store:dispatch(
							OpenPublishAssetPrompt(metadata["instanceToPublish"], metadata["assetType"], guid, scopes)
						)
					end
				elseif metadata["serializedInstance"] then
					local instance = AssetService:DeserializeInstance(metadata["serializedInstance"])
					if FFlagUseSignalsForPublishAssetPrompt then
						signalsStore.openPublishAssetPrompt(instance, metadata["assetType"], guid, scopes)
					else
						store:dispatch(OpenPublishAssetPrompt(instance, metadata["assetType"], guid, scopes))
					end
				elseif metadata["outfitToPublish"] then
					if FFlagUseSignalsForPublishAssetPrompt then
						signalsStore.openPublishAvatarPrompt(guid, scopes)
					else
						store:dispatch(OpenPublishAvatarPrompt(guid, scopes))
					end
				elseif metadata["makeupLookToPublish"] then
					local makeupEntries = metadata["makeupEntries"]
					if FFlagUseSignalsForPublishAssetPrompt then
						signalsStore.openPublishMakeupLookPrompt(guid, scopes, makeupEntries)
					else
						store:dispatch(OpenPublishMakeupLookPrompt(guid, scopes, makeupEntries))
					end
				elseif metadata["accessoryToPublish"] then
					local accessoryType = metadata["accessoryType"]
					if FFlagUseSignalsForPublishAssetPrompt then
						signalsStore.openPublishAvatarAssetPrompt(accessoryType, guid, scopes)
					else
						store:dispatch(OpenPublishAvatarAssetPrompt(accessoryType, guid, scopes))
					end
				end
			end
		end)
	)
	-- Event that fires when the publish flow succeeds or fails and we want to inform the user.
	-- Examples: publish success, bad name/description, server error.
	table.insert(
		connections,
		AssetService.OpenPublishResultModal:Connect(function(statusCode)
			if FFlagUseSignalsForPublishAssetPrompt then
				signalsStore.openResultModal(statusCode)
			else
				store:dispatch(OpenResultModal(statusCode))
			end
		end)
	)
	local function checkNewEventsExist()
		return AvatarCreationService.UgcValidationSuccess and AvatarCreationService.UgcValidationFailure
	end

	-- TODO AVBURST-15088 Needed for older versions of game engine (especially passing PR tests), should be removed once long enough has passed
	if pcall(checkNewEventsExist) then
		table.insert(
			connections,
			AvatarCreationService.UgcValidationSuccess:Connect(function(guid, serializedModel, priceFromToken)
				local isAccessoryOrMakeupPrompt
				local isMatchingGuid
				if FFlagUseSignalsForPublishAssetPrompt then
					local promptType = signalsStore.getPromptType(--[[scope =]] false)
					isAccessoryOrMakeupPrompt = promptType == "PublishAvatarAsset" or promptType == "PublishMakeupLook"
					isMatchingGuid = signalsStore.getGuid(--[[scope =]] false) == guid
				else
					local state = store:getState()
					isAccessoryOrMakeupPrompt = state
						and (
							state.promptRequest.promptInfo.promptType == "PublishAvatarAsset"
							or state.promptRequest.promptInfo.promptType == "PublishMakeupLook"
						)
					isMatchingGuid = state and state.promptRequest.promptInfo.guid == guid
				end
				if isAccessoryOrMakeupPrompt then
					local avatarAssetInstance = AvatarCreationService:DeserializeAvatarModel(serializedModel)
					if FFlagUseSignalsForPublishAssetPrompt then
						SignalsExperimental.batch(function()
							signalsStore.setAccessoryInstance(avatarAssetInstance)
							if priceFromToken then
								signalsStore.setPriceInRobux(priceFromToken)
							end
						end)
					else
						store:dispatch(SetAccessoryInstance(avatarAssetInstance))
						if priceFromToken then
							store:dispatch(SetPriceInRobux(priceFromToken))
						end
					end

					return
				end

				-- check that guid matches for the prompt to update humanoid model
				if isMatchingGuid then
					local deserializedModel = AvatarCreationService:DeserializeAvatarModel(serializedModel)

					updateModelAttachmentsWithWrapDeformers(deserializedModel)

					if FFlagUseSignalsForPublishAssetPrompt then
						SignalsExperimental.batch(function()
							signalsStore.setHumanoidModel(deserializedModel)
							signalsStore.setPriceInRobux(priceFromToken)
						end)
					else
						store:dispatch(SetHumanoidModel(deserializedModel))
						store:dispatch(SetPriceInRobux(priceFromToken))
					end
				end
			end)
		)
	end

	-- TODO AVBURST-15088 Needed for older versions of game engine (especially passing PR tests), should be removed once long enough has passed
	if pcall(checkNewEventsExist) then
		table.insert(
			connections,
			AvatarCreationService.UgcValidationFailure:Connect(function(guid, errorMessage)
				local isMatchingGuid
				if FFlagUseSignalsForPublishAssetPrompt then
					isMatchingGuid = signalsStore.getGuid(--[[scope =]] false) == guid
				else
					local state = store:getState()
					isMatchingGuid = state and state.promptRequest.promptInfo.guid == guid
				end
				-- check that guid matches for the prompt to show related error message
				if isMatchingGuid then
					if FFlagUseSignalsForPublishAssetPrompt then
						signalsStore.openValidationErrorModal(errorMessage)
					else
						store:dispatch(OpenValidationErrorModal(errorMessage))
					end
				end
			end)
		)
	end

	return connections
end

return ConnectAssetServiceEvents
