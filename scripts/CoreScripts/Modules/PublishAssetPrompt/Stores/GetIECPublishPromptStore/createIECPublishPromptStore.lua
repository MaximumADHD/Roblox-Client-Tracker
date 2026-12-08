--[[
	Shared Signals state for IEC publishing prompts.
	Owns the active prompt, pending queue, and validation/result state across publishing flows.
]]
local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local SignalsExperimental = require(CorePackages.Packages.SignalsExperimental)

local PublishPromptRoot = script.Parent.Parent.Parent
local PromptType = require(PublishPromptRoot.PromptType)

export type PromptInfo = {
	promptType: string?,
	guid: string?,
	scopes: any,
	assetInstance: Instance?,
	assetType: Enum.AssetType?,
	accessoryType: Enum.AvatarAssetType?,
	makeupEntries: any,
	humanoidModel: Instance?,
	accessoryInstance: Instance?,
	priceInRobux: number?,
	errorMessage: string?,
	promptVisible: boolean?,
}

local function createIECPublishPromptStore()
	local queue: { PromptInfo } = {}
	local getPromptType, setPromptType = Signals.createSignal(nil :: string?)
	local getGuid, setGuid = Signals.createSignal(nil :: string?)
	local getScopes, setScopes = Signals.createSignal(nil :: any)
	local getAssetInstance, setAssetInstance = Signals.createSignal(nil :: Instance?)
	local getAssetType, setAssetType = Signals.createSignal(nil :: Enum.AssetType?)
	local getAccessoryType, setAccessoryType = Signals.createSignal(nil :: Enum.AvatarAssetType?)
	local getMakeupEntries, setMakeupEntries = Signals.createSignal(nil :: any)
	local getHumanoidModel, setHumanoidModel = Signals.createSignal(nil :: Instance?)
	local getAccessoryInstance, setAccessoryInstance = Signals.createSignal(nil :: Instance?)
	local getPriceInRobux, setPriceInRobux = Signals.createSignal(nil :: number?)
	local getErrorMessage, setErrorMessage = Signals.createSignal(nil :: string?)
	local getPromptVisible, setPromptVisible = Signals.createSignal(nil :: boolean?)
	local getResultModalType: Signals.getter<EnumItem?>, setResultModalType: Signals.setter<EnumItem?> =
		Signals.createSignal(nil :: EnumItem?)

	local function setPromptInfo(info: PromptInfo)
		setPromptType(info.promptType)
		setGuid(info.guid)
		setScopes(info.scopes)
		setAssetInstance(info.assetInstance)
		setAssetType(info.assetType)
		setAccessoryType(info.accessoryType)
		setMakeupEntries(info.makeupEntries)
		setHumanoidModel(info.humanoidModel)
		setAccessoryInstance(info.accessoryInstance)
		setPriceInRobux(info.priceInRobux)
		setErrorMessage(info.errorMessage)
		setPromptVisible(info.promptVisible)
	end

	local function openPrompt(info: PromptInfo)
		if
			getPromptType(--[[scope =]] false)
		then
			table.insert(queue, info)
		else
			SignalsExperimental.batch(function()
				setPromptInfo(info)
			end)
		end
	end

	local function openPublishAssetPrompt(assetInstance: Instance, assetType: Enum.AssetType, guid: string, scopes: any)
		if assetInstance:IsA("Accessory") then
			local newModel = Instance.new("Model")
			newModel.Parent = assetInstance.Parent
			assetInstance.Parent = newModel
			local primaryPart = assetInstance:FindFirstChildWhichIsA("BasePart", true)
			if primaryPart == nil then
				print("Error: accessory to be published does not contain a BasePart")
			else
				newModel.PrimaryPart = primaryPart
				assetInstance = newModel
			end
		end

		openPrompt({
			promptType = PromptType.PublishAssetSingleStep,
			assetInstance = assetInstance,
			assetType = assetType,
			guid = guid,
			scopes = scopes,
		})
	end

	local function openPublishAvatarPrompt(guid: string, scopes: any)
		openPrompt({
			promptType = PromptType.PublishAvatar,
			guid = guid,
			scopes = scopes,
		})
	end

	local function openPublishAvatarAssetPrompt(accessoryType: Enum.AvatarAssetType, guid: string, scopes: any)
		openPrompt({
			promptType = PromptType.PublishAvatarAsset,
			accessoryType = accessoryType,
			guid = guid,
			scopes = scopes,
		})
	end

	local function openPublishMakeupLookPrompt(guid: string, scopes: any, makeupEntries: any)
		openPrompt({
			promptType = PromptType.PublishMakeupLook,
			guid = guid,
			scopes = scopes,
			makeupEntries = makeupEntries,
		})
	end

	local function closeOpenPrompt()
		SignalsExperimental.batch(function()
			if #queue == 0 then
				setPromptInfo({})
				setResultModalType(nil)
			else
				setPromptInfo(table.remove(queue, 1) :: PromptInfo)
			end
		end)
	end

	local function reset()
		SignalsExperimental.batch(function()
			table.clear(queue)
			setPromptInfo({})
			setResultModalType(nil)
		end)
	end

	return {
		getPromptType = getPromptType,
		getGuid = getGuid,
		getScopes = getScopes,
		getAssetInstance = getAssetInstance,
		getAssetType = getAssetType,
		getAccessoryType = getAccessoryType,
		getMakeupEntries = getMakeupEntries,
		getHumanoidModel = getHumanoidModel,
		getAccessoryInstance = getAccessoryInstance,
		getPriceInRobux = getPriceInRobux,
		getErrorMessage = getErrorMessage,
		getPromptVisible = getPromptVisible,
		getResultModalType = getResultModalType,
		openPublishAssetPrompt = openPublishAssetPrompt,
		openPublishAvatarPrompt = openPublishAvatarPrompt,
		openPublishAvatarAssetPrompt = openPublishAvatarAssetPrompt,
		openPublishMakeupLookPrompt = openPublishMakeupLookPrompt,
		closeOpenPrompt = closeOpenPrompt,
		reset = reset,
		openResultModal = function(value: EnumItem?)
			if value ~= nil then
				setResultModalType(value)
			end
		end,
		closeResultModal = function()
			setResultModalType(nil)
		end,
		setHumanoidModel = function(value: Instance?)
			if value ~= nil then
				setHumanoidModel(value)
			end
		end,
		setAccessoryInstance = function(value: Instance?)
			if value ~= nil then
				setAccessoryInstance(value)
			end
		end,
		setPriceInRobux = function(value: number?)
			if value ~= nil then
				setPriceInRobux(value)
			end
		end,
		setPromptVisibility = function(value: boolean?)
			if value ~= nil then
				setPromptVisible(value)
			end
		end,
		openValidationErrorModal = function(value: string?)
			if value ~= nil then
				setErrorMessage(value)
			end
		end,
	}
end

export type Store = typeof(createIECPublishPromptStore())

return createIECPublishPromptStore
