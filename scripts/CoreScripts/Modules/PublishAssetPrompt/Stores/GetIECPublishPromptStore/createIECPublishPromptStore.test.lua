--[[
	Verifies IEC prompt state transitions, queueing, and compatibility with the legacy publish flows.
]]
local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach
local Signals = require(CorePackages.Packages.Signals)

local PublishPromptRoot = script.Parent.Parent.Parent
local createIECPublishPromptStore = require(script.Parent.createIECPublishPromptStore)
local PromptType = require(PublishPromptRoot.PromptType)

type PromptState = createIECPublishPromptStore.PromptInfo & { resultModalType: EnumItem? }

local PromptResult = if game:GetEngineFeature("EnableImagePublish")
	then Enum.PromptCreatePlatformContentResult
	else (Enum :: any).PromptPublishAssetResult

local function readState(store: createIECPublishPromptStore.Store, scope: Signals.scope | false): PromptState
	return {
		promptType = store.getPromptType(scope),
		guid = store.getGuid(scope),
		scopes = store.getScopes(scope),
		assetInstance = store.getAssetInstance(scope),
		assetType = store.getAssetType(scope),
		accessoryType = store.getAccessoryType(scope),
		makeupEntries = store.getMakeupEntries(scope),
		humanoidModel = store.getHumanoidModel(scope),
		accessoryInstance = store.getAccessoryInstance(scope),
		priceInRobux = store.getPriceInRobux(scope),
		errorMessage = store.getErrorMessage(scope),
		promptVisible = store.getPromptVisible(scope),
		resultModalType = store.getResultModalType(scope),
	}
end

describe("createIECPublishPromptStore", function()
	local store
	local instances
	local dispose: Signals.dispose?

	beforeEach(function()
		store = createIECPublishPromptStore()
		instances = Instance.new("Folder")
	end)

	afterEach(function()
		if dispose then
			dispose()
			dispose = nil
		end
		instances:Destroy()
	end)

	it("starts without an active prompt or result modal", function()
		expect(readState(store, --[[scope =]] false)).toEqual({})
	end)

	it("opens a body prompt with its request metadata", function()
		local scopes = { Enum.ExperienceAuthScope.CreatorAssetsCreate }
		store.openPublishAvatarPrompt("body", scopes)

		expect(readState(store, --[[scope =]] false)).toEqual({
			promptType = PromptType.PublishAvatar,
			guid = "body",
			scopes = scopes,
		})
	end)

	it("opens an avatar asset prompt with its asset type", function()
		local scopes = { Enum.ExperienceAuthScope.CreatorAssetsCreate }
		store.openPublishAvatarAssetPrompt(Enum.AvatarAssetType.Hat, "hat", scopes)

		expect(readState(store, --[[scope =]] false)).toEqual({
			promptType = PromptType.PublishAvatarAsset,
			accessoryType = Enum.AvatarAssetType.Hat,
			guid = "hat",
			scopes = scopes,
		})
	end)

	it("opens a makeup prompt with its entries", function()
		local scopes = { Enum.ExperienceAuthScope.CreatorAssetsCreate }
		local makeupEntries = { { assetType = Enum.AvatarAssetType.EyeMakeup } }
		store.openPublishMakeupLookPrompt("makeup", scopes, makeupEntries)

		expect(readState(store, --[[scope =]] false)).toEqual({
			promptType = PromptType.PublishMakeupLook,
			guid = "makeup",
			scopes = scopes,
			makeupEntries = makeupEntries,
		})
	end)

	it("opens a generic asset prompt without reparenting a model", function()
		local model = Instance.new("Model")
		model.Parent = instances
		local scopes = { Enum.ExperienceAuthScope.CreatorAssetsCreate }
		store.openPublishAssetPrompt(model, Enum.AssetType.Model, "asset", scopes)

		expect(readState(store, --[[scope =]] false)).toEqual({
			promptType = PromptType.PublishAssetSingleStep,
			assetInstance = model,
			assetType = Enum.AssetType.Model,
			guid = "asset",
			scopes = scopes,
		})
		expect(model.Parent).toBe(instances)
	end)

	it("wraps an accessory in a model with a descendant BasePart as its PrimaryPart", function()
		local accessory = Instance.new("Accessory")
		accessory.Parent = instances
		local nestedFolder = Instance.new("Folder")
		nestedFolder.Parent = accessory
		local part = Instance.new("Part")
		part.Parent = nestedFolder

		store.openPublishAssetPrompt(accessory, Enum.AssetType.Hat, "hat", {})

		local model = store.getAssetInstance(--[[scope =]] false) :: Model
		expect(model.ClassName).toBe("Model")
		expect(model.Parent).toBe(instances)
		expect(accessory.Parent).toBe(model)
		expect(model.PrimaryPart).toBe(part)
		expect(store.getAssetType(--[[scope =]] false)).toBe(Enum.AssetType.Hat)
	end)

	it("retains the legacy accessory request when the accessory has no BasePart", function()
		local accessory = Instance.new("Accessory")
		accessory.Parent = instances

		store.openPublishAssetPrompt(accessory, Enum.AssetType.Hat, "missing-part", {})

		expect(store.getAssetInstance(--[[scope =]] false)).toBe(accessory)
		expect(store.getGuid(--[[scope =]] false)).toBe("missing-part")
		local model = accessory.Parent :: Model
		expect(model.ClassName).toBe("Model")
		expect(model.Parent).toBe(instances)
		expect(model.PrimaryPart).toBeNil()
	end)

	it("queues different prompt types in FIFO order without replacing the active request", function()
		local model = Instance.new("Model")
		model.Parent = instances
		local bodyScopes, hatScopes, makeupScopes, assetScopes = { "body" }, { "hat" }, { "makeup" }, { "asset" }
		local makeupEntries = { { assetType = Enum.AvatarAssetType.EyeMakeup } }
		store.openPublishAvatarPrompt("body", bodyScopes)
		store.setPriceInRobux(25)
		store.setPromptVisibility(true)
		store.openValidationErrorModal("body error")
		local activeRequest = readState(store, --[[scope =]] false)

		store.openPublishAvatarAssetPrompt(Enum.AvatarAssetType.Hat, "hat", hatScopes)
		store.openPublishMakeupLookPrompt("makeup", makeupScopes, makeupEntries)
		store.openPublishAssetPrompt(model, Enum.AssetType.Model, "asset", assetScopes)
		expect(readState(store, --[[scope =]] false)).toEqual(activeRequest)

		store.closeOpenPrompt()
		expect(readState(store, --[[scope =]] false)).toEqual({
			promptType = PromptType.PublishAvatarAsset,
			accessoryType = Enum.AvatarAssetType.Hat,
			guid = "hat",
			scopes = hatScopes,
		})
		store.closeOpenPrompt()
		expect(readState(store, --[[scope =]] false)).toEqual({
			promptType = PromptType.PublishMakeupLook,
			guid = "makeup",
			scopes = makeupScopes,
			makeupEntries = makeupEntries,
		})
		store.closeOpenPrompt()
		expect(readState(store, --[[scope =]] false)).toEqual({
			promptType = PromptType.PublishAssetSingleStep,
			assetInstance = model,
			assetType = Enum.AssetType.Model,
			guid = "asset",
			scopes = assetScopes,
		})
		store.closeOpenPrompt()
		expect(readState(store, --[[scope =]] false)).toEqual({})
	end)

	it("keeps the result modal while advancing the queue and clears it when the last prompt closes", function()
		store.openPublishAvatarPrompt("first", {})
		store.openPublishAvatarPrompt("second", {})
		store.openResultModal(PromptResult.Success)

		store.closeOpenPrompt()
		expect(store.getGuid(--[[scope =]] false)).toBe("second")
		expect(store.getResultModalType(--[[scope =]] false)).toBe(PromptResult.Success)

		store.closeOpenPrompt()
		expect(readState(store, --[[scope =]] false)).toEqual({})
	end)

	it("clears all active prompt fields when the last prompt closes", function()
		local model = Instance.new("Model")
		model.Parent = instances
		store.openPublishAssetPrompt(model, Enum.AssetType.Model, "asset", {})
		store.setHumanoidModel(model)
		store.setAccessoryInstance(model)
		store.setPriceInRobux(50)
		store.setPromptVisibility(true)
		store.openValidationErrorModal("validation error")
		store.openResultModal(PromptResult.Success)

		store.closeOpenPrompt()

		expect(readState(store, --[[scope =]] false)).toEqual({})
	end)

	it("closes a result modal without changing the active or queued prompts", function()
		store.openPublishAvatarPrompt("first", {})
		store.openPublishAvatarPrompt("second", {})
		local activeRequest = readState(store, --[[scope =]] false)
		store.openResultModal(PromptResult.Success)
		store.closeResultModal()

		expect(readState(store, --[[scope =]] false)).toEqual(activeRequest)
		store.closeOpenPrompt()
		expect(store.getGuid(--[[scope =]] false)).toBe("second")
	end)

	it("resets active state and discards pending requests before accepting a new prompt", function()
		local model = Instance.new("Model")
		model.Parent = instances
		store.openPublishMakeupLookPrompt("active", {}, { "entry" })
		store.setHumanoidModel(model)
		store.setAccessoryInstance(model)
		store.setPriceInRobux(50)
		store.setPromptVisibility(true)
		store.openValidationErrorModal("validation error")
		store.openResultModal(PromptResult.Success)
		store.openPublishAvatarPrompt("queued", {})

		store.reset()
		expect(readState(store, --[[scope =]] false)).toEqual({})
		store.openPublishAvatarPrompt("fresh", {})
		expect(store.getGuid(--[[scope =]] false)).toBe("fresh")
		store.closeOpenPrompt()
		expect(readState(store, --[[scope =]] false)).toEqual({})
	end)

	it("isolates state and pending queues between store instances", function()
		local otherStore = createIECPublishPromptStore()
		store.openPublishAvatarPrompt("first", {})
		store.openPublishAvatarPrompt("first-queued", {})
		otherStore.openPublishAvatarPrompt("other", {})
		otherStore.openPublishAvatarPrompt("other-queued", {})
		otherStore.openResultModal(PromptResult.Success)
		local otherState = readState(otherStore, --[[scope =]] false)

		store.reset()
		expect(readState(otherStore, --[[scope =]] false)).toEqual(otherState)
		otherStore.closeOpenPrompt()
		expect(otherStore.getGuid(--[[scope =]] false)).toBe("other-queued")
		expect(readState(store, --[[scope =]] false)).toEqual({})
	end)

	it.each({
		{ "setHumanoidModel", "getHumanoidModel" },
		{ "setAccessoryInstance", "getAccessoryInstance" },
	})("%s ignores nil updates and accepts replacement instances", function(setter, getter)
		local first = Instance.new("Model")
		first.Parent = instances
		local replacement = Instance.new("Model")
		replacement.Parent = instances
		store[setter](first)
		store[setter](nil)
		expect(store[getter](--[[scope =]] false)).toBe(first)

		store[setter](replacement)
		expect(store[getter](--[[scope =]] false)).toBe(replacement)
	end)

	it.each({
		{ "setPriceInRobux", "getPriceInRobux", 50, 0 },
		{ "setPromptVisibility", "getPromptVisible", true, false },
		{ "openValidationErrorModal", "getErrorMessage", "validation error", "" },
		{ "openResultModal", "getResultModalType", PromptResult.Success, PromptResult.UploadFailed },
	} :: { { string | number | boolean | EnumItem } })(
		"%s ignores nil updates without discarding valid replacement values",
		function(setter, getter, initial, replacement)
			store[setter](initial)
			store[setter](nil)
			expect(store[getter](--[[scope =]] false)).toBe(initial)

			store[setter](replacement)
			expect(store[getter](--[[scope =]] false)).toBe(replacement)
		end
	)

	it("notifies subscribers with complete snapshots when opening, advancing, and resetting prompts", function()
		local observed = {}
		dispose = Signals.createEffect(function(scope)
			table.insert(observed, readState(store, scope))
		end)
		local bodyScopes, hatScopes = { "body" }, { "hat" }

		store.openPublishAvatarPrompt("body", bodyScopes)
		store.openPublishAvatarAssetPrompt(Enum.AvatarAssetType.Hat, "hat", hatScopes)
		store.closeOpenPrompt()
		store.reset()

		local expected: { PromptState } = {
			{},
			{ promptType = PromptType.PublishAvatar, guid = "body", scopes = bodyScopes },
			{
				promptType = PromptType.PublishAvatarAsset,
				accessoryType = Enum.AvatarAssetType.Hat,
				guid = "hat",
				scopes = hatScopes,
			},
			{},
		}
		expect(observed).toEqual(expected)
	end)
end)
