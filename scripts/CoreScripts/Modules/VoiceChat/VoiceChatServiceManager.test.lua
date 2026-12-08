--!nonstrict

local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeAll = JestGlobals.beforeAll
local afterAll = JestGlobals.afterAll
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach
local Promise = require(CorePackages.Packages.Promise)
local Cryo = require(CorePackages.Packages.Cryo)

local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local HttpService = game:GetService("HttpService")
local log = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger
local VoiceChatPromptType = require(RobloxGui.Modules.VoiceChatPrompt.PromptType)
local MockAvatarChatService = require(RobloxGui.Modules.VoiceChat.Mocks.MockAvatarChatService)
local MockAppStorageService = require(RobloxGui.Modules.VoiceChat.Mocks.MockAppStorageService)
local Roact = require(CorePackages.Packages.Roact)
local act = Roact.act
local VoiceChatServiceStub = require(CorePackages.Workspace.Packages.MockEngineServices).MockVoiceChatService
local makeMockUser = VoiceChatServiceStub.makeMockUser

local waitForEvents = require(CorePackages.Workspace.Packages.TestUtils).DeferredLuaHelpers.waitForEvents
local waitForEventsTimes = require(CorePackages.Workspace.Packages.TestUtils).DeferredLuaHelpers.waitForEventsTimes

local GetFFlagJoinWithoutMicPermissions =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagJoinWithoutMicPermissions
local GetFFlagEnableSeamlessVoiceDataConsentToast =
	require(RobloxGui.Modules.Flags.GetFFlagEnableSeamlessVoiceDataConsentToast)
local GetFFlagSeamlessVoiceConsentToastPolicy =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagSeamlessVoiceConsentToastPolicy
local GetFFlagOnlyEnableJoinVoiceInVoiceEnabledUniverses =
	require(script.Parent.Flags.GetFFlagOnlyEnableJoinVoiceInVoiceEnabledUniverses)

local CoreVoiceManagerKlass = require(CorePackages.Workspace.Packages.VoiceChatCore).CoreVoiceManager
local GetFFlagFixGetPlayerByUserIdStringCast =
	require(CorePackages.Workspace.Packages.VoiceChatCore).Flags.GetFFlagFixGetPlayerByUserIdStringCast

local FFlagVoiceChatBanDurationUseServerTime = require(script.Parent.Flags.FFlagVoiceChatBanDurationUseServerTime)
local FFlagProactiveVoiceRestrictionsUFR =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagProactiveVoiceRestrictionsUFR
local FFlagReactiveVoiceRestrictionsUFR =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagReactiveVoiceRestrictionsUFR
local FFlagMicIndicatorRequiresVoiceDevice =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagMicIndicatorRequiresVoiceDevice
local voiceInterventionReceivedSignal =
	require(CorePackages.Workspace.Packages.InterventionShared).Signals.voiceInterventionReceivedSignal

local GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 =
	require(script.Parent.Flags.GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2)
local GetFFlagVoiceChatDisruptiveVoiceNudgeForceUseNewDACopy =
	require(script.Parent.Flags.GetFFlagVoiceChatDisruptiveVoiceNudgeForceUseNewDACopy)

local noop = function() end
local legacyIt = if FFlagProactiveVoiceRestrictionsUFR then it.skip else it
local stub = function(val)
	return function()
		return val
	end
end

local stubPromise = function(val, promise)
	return function()
		return promise and promise(val) or Promise.resolve(val)
	end
end

local expectToResolve = function(promise)
	local done = false
	local res = promise:andThen(function()
		done = true
	end)
	res:await()
	expect(done).toBe(true)
end

local expectToReject = function(promise)
	local done = false
	local res = promise:catch(function()
		done = true
	end)
	res:await()
	expect(done).toBe(true)
end

local function createVoiceOptionsJSONStub(options)
	return stub(HttpService:JSONEncode(options))
end
local mockPolicyMapper = function(policy)
	return {
		getGameInfoShowChatFeatures = function()
			return true
		end,
		getDisplayCheckboxInVoiceConsent = function()
			return true
		end,
		getDisplayDataConsentToast = function()
			return if GetFFlagSeamlessVoiceConsentToastPolicy() then true else false
		end,
	}
end

log:addSink({
	maxLevel = log.Levels.Warning,
	log = function(self, message, context) end,
})

local showLegacyVoiceRestriction = jest.fn()
jest.mock(script.Parent.Helpers.showLegacyVoiceRestriction, function()
	return showLegacyVoiceRestriction
end)
local showUFRVoiceRestriction = jest.fn()
jest.mock(script.Parent.Helpers.showUFRVoiceRestriction, function()
	return showUFRVoiceRestriction
end)
local actualGetServerNow = jest.requireActual(script.Parent.Helpers.getServerNow)
local getServerNowMock, getServerNow = jest.fn(actualGetServerNow)
jest.mock(script.Parent.Helpers.getServerNow, function()
	return getServerNow
end)

local VoiceChatServiceManagerKlass = require(script.Parent.VoiceChatServiceManager)
local VoiceChatConstants = require(script.Parent.Constants)
local PermissionsProtocol = require(CorePackages.Workspace.Packages.PermissionsProtocol).PermissionsProtocol

local BlockMock = Instance.new("BindableEvent")
local VoiceChatServiceManager
local AvatarChatServiceStub =
	MockAvatarChatService.new(stub(true), stub(true), stub(Instance.new("BindableEvent")), stub(true))

local tutils = require(CorePackages.Packages.tutils)

local deepEqual = tutils.deepEqual

local HTTPServiceStub = {
	GetAsyncFullUrlCB = noop,
}

function HTTPServiceStub:GetAsyncFullUrl(url)
	return self.GetAsyncFullUrlCB(url)
end

local PermissionServiceStub = {
	requestPermissionsCB = stubPromise(nil),
	hasPermissionsCB = stubPromise(nil),
}

local getPermissionsFunction = function(resolution)
	return function(callback)
		return callback({ status = resolution })
	end
end

function PermissionServiceStub:requestPermissions(type)
	return self.requestPermissionsCB(type)
end

function PermissionServiceStub:hasPermissions(type)
	return self.hasPermissionsCB(type)
end

local isStudio = false
local runServiceStub = {}
function runServiceStub:IsStudio()
	return isStudio
end

-- TODO: Change this api to use a named table instead of positional arguments
local createCoreVoiceManager = function(
	voiceChatServiceStub,
	httpServiceStub,
	permissionsService,
	permissionFn,
	block,
	notificationMock,
	avatarChatServiceStub,
	voiceOverlayOverride,
	appStorageService
)
	local coreManager = CoreVoiceManagerKlass.new(
		block,
		permissionsService,
		httpServiceStub,
		voiceChatServiceStub,
		nil,
		notificationMock,
		avatarChatServiceStub or AvatarChatServiceStub,
		appStorageService
	)

	coreManager._getShowAgeVerificationOverlayResult = Cryo.Dictionary.join({
		showAgeVerificationOverlay = false,
		elegibleToSeeVoiceUpsell = false,
		showVoiceOptInOverlay = false,
		showVoiceInExperienceUpsell = false,
		showVoiceInExperienceUpsellVariant = nil,
		showAvatarVideoOptInOverlay = false,
		universePlaceVoiceEnabledSettings = {
			isUniverseEnabledForVoice = true,
			isUniverseEnabledForAvatarVideo = true,
		},
		voiceSettings = {
			isVoiceEnabled = true,
			isUserOptIn = true,
			isUserEligible = true,
			isBanned = false,
			banReason = 0,
			bannedUntil = nil,
			canVerifyAgeForVoice = true,
			isVerifiedForVoice = true,
			denialReason = 0,
			isOptInDisabled = false,
			hasEverOpted = true,
			isAvatarVideoEnabled = true,
			isAvatarVideoOptIn = true,
			isAvatarVideoOptInDisabled = false,
			isAvatarVideoEligible = true,
			hasEverOptedAvatarVideo = true,
			userHasAvatarCameraAlwaysAvailable = false,
			canVerifyPhoneForVoice = false,
			seamlessVoiceStatus = 1,
			allowVoiceDataUsage = false,
		},
		showDataConsentToast = false,
	}, voiceOverlayOverride or {})

	return coreManager
end

beforeEach(function()
	local robloxEventReceived = Instance.new("BindableEvent")
	local robloxConnectionChanged = Instance.new("BindableEvent")
	local NotificationMock = {
		RobloxEventReceived = robloxEventReceived.Event,
		RobloxConnectionChanged = robloxConnectionChanged.Event,
	}

	BlockMock = Instance.new("BindableEvent")
	HTTPServiceStub.GetAsyncFullUrlCB = noop
	isStudio = false
	VoiceChatServiceStub:resetMocks()

	VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
		createCoreVoiceManager(
			VoiceChatServiceStub,
			nil,
			nil,
			getPermissionsFunction,
			BlockMock.Event,
			NotificationMock
		),
		VoiceChatServiceStub,
		nil,
		nil,
		BlockMock.Event,
		nil,
		NotificationMock,
		getPermissionsFunction,
		AvatarChatServiceStub
	)
	VoiceChatServiceManager.policyMapper = mockPolicyMapper
	VoiceChatServiceManager:SetupParticipantListeners()
end)

afterEach(function()
	VoiceChatServiceManager:UnmountPrompt()
	VoiceChatServiceManager:Disconnect()
end)

beforeEach(function()
	jest.useFakeTimers()
	jest.setEngineFrameTime(16)
end)

afterEach(function()
	jest.useRealTimers()
end)

describe("VoiceChatServiceManager Recent Users Interaction", function()
	local fflagClearUserFromRecentVoiceDataOnLeave
	local fintVoiceUsersInteractionExpiryTimeSeconds
	local fflagVoiceChatServiceManagerUseAvatarChat

	beforeAll(function()
		fflagClearUserFromRecentVoiceDataOnLeave =
			game:SetFastFlagForTesting("ClearUserFromRecentVoiceDataOnLeave", false)
		fintVoiceUsersInteractionExpiryTimeSeconds =
			game:SetFastIntForTesting("VoiceUsersInteractionExpiryTimeSeconds", 600)
		fflagVoiceChatServiceManagerUseAvatarChat =
			game:SetFastFlagForTesting("VoiceChatServiceManagerUseAvatarChat", false)
	end)

	afterAll(function()
		game:SetFastFlagForTesting("ClearUserFromRecentVoiceDataOnLeave", fflagClearUserFromRecentVoiceDataOnLeave)
		game:SetFastIntForTesting("VoiceUsersInteractionExpiryTimeSeconds", fintVoiceUsersInteractionExpiryTimeSeconds)
		game:SetFastFlagForTesting("VoiceChatServiceManagerUseAvatarChat", fflagVoiceChatServiceManagerUseAvatarChat)
	end)

	it("Should record the timestamp when another user has unmuted", function()
		local currentFlagFixGetPlayerByUserId = GetFFlagFixGetPlayerByUserIdStringCast()
		game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", true)
		local mockUserA = makeMockUser("001")
		mockUserA.isMuted = true
		local mockUserB = makeMockUser("002")
		mockUserB.isMuted = true

		expect(VoiceChatServiceManager).never.toBeNil()
		expect(Cryo.isEmpty(VoiceChatServiceManager:getRecentUsersInteractionData())).toBe(true)
		VoiceChatServiceStub:addUsers({ mockUserA, mockUserB })
		expect(Cryo.isEmpty(VoiceChatServiceManager:getRecentUsersInteractionData())).toBe(true)
		mockUserA.isMuted = false
		VoiceChatServiceStub:setUserStates({ mockUserA })
		expect(#Cryo.Dictionary.values(VoiceChatServiceManager:getRecentUsersInteractionData())).toBe(1)
		game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", currentFlagFixGetPlayerByUserId)
	end)

	it("Recent user data cache should expire according to FIntVoiceUsersInteractionExpiryTimeSeconds", function()
		local currentFlagFixGetPlayerByUserId = GetFFlagFixGetPlayerByUserIdStringCast()
		game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", true)
		local old = game:SetFastIntForTesting("VoiceUsersInteractionExpiryTimeSeconds", 0)

		local mockUserA = makeMockUser("001")
		mockUserA.isMuted = true
		local mockUserB = makeMockUser("002")
		mockUserB.isMuted = true

		expect(VoiceChatServiceManager).never.toBeNil()
		expect(Cryo.isEmpty(VoiceChatServiceManager:getRecentUsersInteractionData())).toBe(true)
		VoiceChatServiceStub:addUsers({ mockUserA, mockUserB })
		expect(Cryo.isEmpty(VoiceChatServiceManager:getRecentUsersInteractionData())).toBe(true)
		mockUserA.isMuted = false
		VoiceChatServiceStub:setUserStates({ mockUserA })
		expect(Cryo.isEmpty(VoiceChatServiceManager:getRecentUsersInteractionData())).toBe(false)
		mockUserA.isMuted = true
		VoiceChatServiceStub:setUserStates({ mockUserA })
		expect(Cryo.isEmpty(VoiceChatServiceManager:getRecentUsersInteractionData())).toBe(true)

		game:SetFastIntForTesting("VoiceUsersInteractionExpiryTimeSeconds", old)
		game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", currentFlagFixGetPlayerByUserId)
	end)

	it("mutedAnyone gets set when user is local muted", function()
		expect(VoiceChatServiceManager).never.toBeNil()
		VoiceChatServiceStub:addUsers({ makeMockUser("001"), makeMockUser("002") })
		expect(VoiceChatServiceManager:GetMutedAnyone()).toBe(false)
		VoiceChatServiceStub.IsSubscribePausedCB = stub(false)
		VoiceChatServiceManager:ToggleMutePlayer("002")
		expect(VoiceChatServiceManager:GetMutedAnyone()).toBe(true)
		VoiceChatServiceManager:ToggleMutePlayer("002")
		-- Should still be true after un-muting user
		expect(VoiceChatServiceManager:GetMutedAnyone()).toBe(true)
	end)

	it("mutedAnyone gets set when muteAll is called", function()
		expect(VoiceChatServiceManager).never.toBeNil()
		VoiceChatServiceStub:addUsers({ makeMockUser("001"), makeMockUser("002") })
		expect(VoiceChatServiceManager:GetMutedAnyone()).toBe(false)
		VoiceChatServiceManager:MuteAll(true)
		expect(VoiceChatServiceManager:GetMutedAnyone()).toBe(true)
		VoiceChatServiceManager:MuteAll(false)
		-- Should still be true after un-muting everyone
		expect(VoiceChatServiceManager:GetMutedAnyone()).toBe(true)
	end)

	it("mutedAnyone gets set when ToggleMuteSome is called", function()
		expect(VoiceChatServiceManager).never.toBeNil()
		VoiceChatServiceStub:addUsers({ makeMockUser("001"), makeMockUser("002"), makeMockUser("003") })
		expect(VoiceChatServiceManager:GetMutedAnyone()).toBe(false)
		VoiceChatServiceStub.IsSubscribePausedCB = stub(false)
		VoiceChatServiceManager:ToggleMuteSome({ "001", "002" }, true)
		expect(VoiceChatServiceManager:GetMutedAnyone()).toBe(true)
		VoiceChatServiceManager:ToggleMuteSome({ "001", "002" }, false)
		-- Should still be true after un-muting some
		expect(VoiceChatServiceManager:GetMutedAnyone()).toBe(true)
	end)
end)

describe("Voice Chat Service Manager", function()
	local fflagVoiceChatServiceManagerUseAvatarChat
	local debugSkipVoicePermissionCheck

	beforeAll(function()
		fflagVoiceChatServiceManagerUseAvatarChat =
			game:SetFastFlagForTesting("VoiceChatServiceManagerUseAvatarChat", false)
		debugSkipVoicePermissionCheck = game:SetFastFlagForTesting("DebugSkipVoicePermissionCheck", false)
	end)
	afterAll(function()
		game:SetFastFlagForTesting("VoiceChatServiceManagerUseAvatarChat", fflagVoiceChatServiceManagerUseAvatarChat)
		game:SetFastFlagForTesting("DebugSkipVoicePermissionCheck", debugSkipVoicePermissionCheck)
	end)

	if GetFFlagOnlyEnableJoinVoiceInVoiceEnabledUniverses() then
		it("The JoinVoice Button should only be shown in Unibar in voice enabled experiences", function()
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
				createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub),
				VoiceChatServiceStub,
				HTTPServiceStub
			)
			VoiceChatServiceManager.policyMapper = mockPolicyMapper
			VoiceChatServiceManager.runService = runServiceStub
			HTTPServiceStub.GetAsyncFullUrlCB = createVoiceOptionsJSONStub({
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = true,
				},
			})
			if VoiceChatServiceManager:IsSeamlessVoice() then
				expect(VoiceChatServiceManager:ShouldShowJoinVoice()).toBe(true)
			else
				expect(VoiceChatServiceManager:ShouldShowJoinVoice()).toBe(false)
			end
		end)
	end

	it("Participants are tracked properly when added and removed", function()
		local currentFlagFixGetPlayerByUserId = GetFFlagFixGetPlayerByUserIdStringCast()
		game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", true)
		expect(VoiceChatServiceManager).never.toBeNil()
		VoiceChatServiceStub:addUsers({ makeMockUser("001"), makeMockUser("002") })
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["001"] = makeMockUser("001"),
			["002"] = makeMockUser("002"),
		})).toBe(true)
		VoiceChatServiceStub:addUsers({ makeMockUser("003"), makeMockUser("004") })
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["001"] = makeMockUser("001"),
			["002"] = makeMockUser("002"),
			["003"] = makeMockUser("003"),
			["004"] = makeMockUser("004"),
		})).toBe(true)
		VoiceChatServiceStub:kickUsers({ "001", "002", "004" })
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["003"] = makeMockUser("003"),
		})).toBe(true)
		VoiceChatServiceStub:addUsers({ makeMockUser("005"), makeMockUser("006") })
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["003"] = makeMockUser("003"),
			["005"] = makeMockUser("005"),
			["006"] = makeMockUser("006"),
		})).toBe(true)
		game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", currentFlagFixGetPlayerByUserId)
	end)
	it.skip("Participants are cleared when player leaves voicechat", function()
		-- TODO: Finish this when VoiceChatState is added to Enum Globally
		expect(VoiceChatServiceManager).never.toBeNil()
		VoiceChatServiceStub:addUsers({ makeMockUser("001"), makeMockUser("002") })
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["001"] = makeMockUser("001"),
			["002"] = makeMockUser("002"),
		})).toBe(true)
		VoiceChatServiceStub:Disconnect()
		expect(deepEqual(VoiceChatServiceManager.participants, {})).toBe(true)
	end)
	it("requestMicPermission throws when a malformed response is given", function()
		local permFn = getPermissionsFunction()
		VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
			createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub, PermissionServiceStub, permFn),
			VoiceChatServiceStub,
			HTTPServiceStub,
			PermissionServiceStub,
			nil,
			nil,
			nil,
			permFn
		)
		expectToReject(VoiceChatServiceManager:requestMicPermission())
	end)

	it("requestMicPermission rejects when permissions protocol response is denied", function()
		local permFn = getPermissionsFunction(PermissionsProtocol.Status.DENIED)
		VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
			createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub, PermissionServiceStub, permFn),
			VoiceChatServiceStub,
			HTTPServiceStub,
			PermissionServiceStub,
			nil,
			nil,
			nil,
			permFn
		)
		PermissionServiceStub.requestPermissionsCB = stubPromise({ status = PermissionsProtocol.Status.DENIED })
		expectToReject(VoiceChatServiceManager:requestMicPermission())
	end)
	it("requestMicPermission resolves when permissions protocol response is approved", function()
		local permFn = getPermissionsFunction(PermissionsProtocol.Status.AUTHORIZED)
		VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
			createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub, PermissionServiceStub, permFn),
			VoiceChatServiceStub,
			HTTPServiceStub,
			PermissionServiceStub,
			nil,
			nil,
			nil,
			permFn
		)
		PermissionServiceStub.requestPermissionsCB = stubPromise({ status = PermissionsProtocol.Status.AUTHORIZED })
		expectToResolve(VoiceChatServiceManager:requestMicPermission())
	end)

	it("VoiceChatServiceManager asyncInit returns a promise", function()
		VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
			createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub),
			VoiceChatServiceStub,
			HTTPServiceStub
		)
		local asyncInitPromise = VoiceChatServiceManager:asyncInit()
		expect(asyncInitPromise).never.toBeNil()
	end)

	describe("permission prompt", function()
		if not GetFFlagJoinWithoutMicPermissions() then
			it.skip("shows correct prompt when user does not give voice permission", function()
				local permFn = getPermissionsFunction(PermissionsProtocol.Status.DENIED)
				VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
					createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub, PermissionServiceStub, permFn),
					VoiceChatServiceStub,
					HTTPServiceStub,
					PermissionServiceStub,
					nil,
					nil,
					nil,
					permFn
				)
				VoiceChatServiceManager.policyMapper = mockPolicyMapper
				VoiceChatServiceManager.userEligible = true
				PermissionServiceStub.hasPermissionsCB = stubPromise({ status = PermissionsProtocol.Status.DENIED })
				act(function()
					VoiceChatServiceManager:CheckAndShowPermissionPrompt()
				end)
				waitForEvents.act()
				expect(CoreGui.RobloxVoiceChatPromptGui).never.toBeNil()

				local ToastContainer = CoreGui:FindFirstChild("ToastContainer", true)
				local expectedToastText = "Unable to access Microphone"

				expect(ToastContainer.Toast.ToastFrame.ToastMessageFrame.ToastTextFrame.ToastTitle.Text).toBe(
					expectedToastText
				)
			end)
		end

		legacyIt("shows or does not show toast when user is voice banned and has acknowledged ban", function()
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
				createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub),
				VoiceChatServiceStub,
				HTTPServiceStub
			)
			VoiceChatServiceManager.policyMapper = mockPolicyMapper
			VoiceChatServiceManager.runService = runServiceStub
			HTTPServiceStub.GetAsyncFullUrlCB = createVoiceOptionsJSONStub({
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = false,
				},
				voiceSettings = {
					isVoiceEnabled = false,
					isBanned = true,
					bannedUntil = { Seconds = 1 },
				},
				isBanned = true,
				bannedUntil = { Seconds = 1 },
				informedOfBan = true,
			})

			local mock, mockFn = jest.fn()

			act(function()
				VoiceChatServiceManager:userAndPlaceCanUseVoice()
				VoiceChatServiceManager:createPromptInstance(noop)
				VoiceChatServiceManager.promptSignal.Event:Connect(mockFn)
			end)
			waitForEvents.act()

			expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceChatSuspendedTemporaryToast)
		end)

		legacyIt("shows correct ban modal for ban reason 7 when calling userAndPlaceCanUseVoice", function()
			local core = createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub)
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(core, VoiceChatServiceStub, HTTPServiceStub)
			VoiceChatServiceManager.policyMapper = mockPolicyMapper
			VoiceChatServiceManager.runService = runServiceStub
			core.communicationPermissionsResult = {
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = false,
				},
				voiceSettings = {
					isVoiceEnabled = false,
					isBanned = true,
					bannedUntil = { Seconds = 1 },
					banReason = 7,
				},
				isBanned = true,
				bannedUntil = { Seconds = 1 },
				banReason = 7,
				informedOfBan = false,
			}
			HTTPServiceStub.GetAsyncFullUrlCB = createVoiceOptionsJSONStub({
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = false,
				},
				voiceSettings = {
					isVoiceEnabled = false,
					isBanned = true,
					bannedUntil = { Seconds = 1 },
					banReason = 7,
				},
				isBanned = true,
				bannedUntil = { Seconds = 1 },
				banReason = 7,
				informedOfBan = false,
			})

			local mock, mockFn = jest.fn()

			act(function()
				VoiceChatServiceManager:userAndPlaceCanUseVoice()
				VoiceChatServiceManager:createPromptInstance(noop)
				VoiceChatServiceManager.promptSignal.Event:Connect(mockFn)
			end)
			waitForEvents.act()

			if
				GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
				and GetFFlagVoiceChatDisruptiveVoiceNudgeForceUseNewDACopy()
			then
				expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceChatSuspendedTemporaryBV2)
			else
				expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceChatSuspendedTemporaryB)
			end
		end)

		legacyIt("shows correct ban modal for ban reason 7 when calling ShowPlayerModeratedMessage", function()
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
				createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub),
				VoiceChatServiceStub,
				HTTPServiceStub
			)
			VoiceChatServiceManager.policyMapper = mockPolicyMapper
			VoiceChatServiceManager.runService = runServiceStub
			HTTPServiceStub.GetAsyncFullUrlCB = createVoiceOptionsJSONStub({
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = false,
				},
				voiceSettings = {
					isVoiceEnabled = false,
					isBanned = true,
					bannedUntil = { Seconds = 1 },
					banReason = 7,
				},
				isBanned = true,
				bannedUntil = { Seconds = 1 },
				banReason = 7,
				informedOfBan = false,
			})

			local mock, mockFn = jest.fn()

			act(function()
				VoiceChatServiceManager:ShowPlayerModeratedMessage()
				VoiceChatServiceManager:createPromptInstance(noop)
				VoiceChatServiceManager.promptSignal.Event:Connect(mockFn)
			end)
			waitForEvents.act()

			if
				GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
				and GetFFlagVoiceChatDisruptiveVoiceNudgeForceUseNewDACopy()
			then
				expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceChatSuspendedTemporaryBV2)
			else
				expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceChatSuspendedTemporaryB)
			end
		end)

		legacyIt("shows ban modal for ban reason other than 7 from ShowPlayerModeratedMessage", function()
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
				createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub),
				VoiceChatServiceStub,
				HTTPServiceStub
			)
			VoiceChatServiceManager.policyMapper = mockPolicyMapper
			VoiceChatServiceManager.runService = runServiceStub
			HTTPServiceStub.GetAsyncFullUrlCB = createVoiceOptionsJSONStub({
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = false,
				},
				voiceSettings = {
					isVoiceEnabled = false,
					isBanned = true,
					bannedUntil = { Seconds = 1 },
					banReason = 6,
				},
				isBanned = true,
				bannedUntil = { Seconds = 1 },
				banReason = 6,
				informedOfBan = false,
			})

			local mock, mockFn = jest.fn()

			act(function()
				VoiceChatServiceManager:ShowPlayerModeratedMessage()
				VoiceChatServiceManager:createPromptInstance(noop)
				VoiceChatServiceManager.promptSignal.Event:Connect(mockFn)
			end)
			waitForEvents.act()

			expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceChatSuspendedTemporary)
		end)

		it("shows the data consent toast when the necessary criteria are met", function()
			local core = createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub)
			local overlayData = VoiceChatServiceManager:FetchAgeVerificationOverlay()
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(core, VoiceChatServiceStub, HTTPServiceStub)
			VoiceChatServiceManager.policyMapper = mockPolicyMapper
			VoiceChatServiceManager.runService = runServiceStub
			core.communicationPermissionsResult = {
				showAgeVerificationOverlay = true,
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = true,
				},
				voiceSettings = {
					isVoiceEnabled = true,
					seamlessVoiceStatus = 2,
				},
				showDataConsentToast = overlayData.showDataConsentToast,
			}
			HTTPServiceStub.GetAsyncFullUrlCB = createVoiceOptionsJSONStub({
				showAgeVerificationOverlay = true,
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = true,
				},
				voiceSettings = {
					isVoiceEnabled = true,
					seamlessVoiceStatus = 2,
				},
				showDataConsentToast = overlayData.showDataConsentToast,
			})

			local mock, mockFn = jest.fn()

			act(function()
				VoiceChatServiceManager:showDataConsentToast()
				VoiceChatServiceManager:createPromptInstance(noop)
				VoiceChatServiceManager.promptSignal.Event:Connect(mockFn)
			end)
			waitForEvents.act()
			if
				GetFFlagEnableSeamlessVoiceDataConsentToast()
				and GetFFlagSeamlessVoiceConsentToastPolicy()
				and core.showDataConsentToast
			then
				expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceDataConsentOptOutToast)
			end
		end)

		legacyIt("shows ban modal for ban reason other than 7 from userAndPlaceCanUseVoice", function()
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
				createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub),
				VoiceChatServiceStub,
				HTTPServiceStub
			)
			VoiceChatServiceManager.policyMapper = mockPolicyMapper
			VoiceChatServiceManager.runService = runServiceStub
			HTTPServiceStub.GetAsyncFullUrlCB = createVoiceOptionsJSONStub({
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = false,
				},
				voiceSettings = {
					isVoiceEnabled = false,
					isBanned = true,
					bannedUntil = { Seconds = 1 },
					banReason = 6,
				},
				isBanned = true,
				bannedUntil = { Seconds = 1 },
				banReason = 6,
				informedOfBan = false,
			})

			local mock, mockFn = jest.fn()

			act(function()
				VoiceChatServiceManager:ShowPlayerModeratedMessage()
				VoiceChatServiceManager:createPromptInstance(noop)
				VoiceChatServiceManager.promptSignal.Event:Connect(mockFn)
			end)
			waitForEvents.act()

			expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceChatSuspendedTemporary)
		end)
	end)

	describe("Reverse Nudge", function()
		local reverseNudgeUXDisplayTimeSeconds = 0.1
		local fintVoiceReverseNudgeUXDisplayTimeSeconds

		beforeAll(function()
			fintVoiceReverseNudgeUXDisplayTimeSeconds =
				game:SetFastIntForTesting("VoiceReverseNudgeUXDisplayTimeSeconds", reverseNudgeUXDisplayTimeSeconds)
		end)

		afterAll(function()
			game:SetFastIntForTesting(
				"VoiceReverseNudgeUXDisplayTimeSeconds",
				fintVoiceReverseNudgeUXDisplayTimeSeconds
			)
		end)

		it("Reverse nudge toxic user removal callback is cleared after a set delay", function()
			local testUserId = "12345"
			local addReverseNudgeToxicUserEventMock, addReverseNudgeToxicUserEventMockFn = jest.fn()
			local removeReverseNudgeToxicUserEventMock, removeReverseNudgeToxicUserEventMockFn = jest.fn()
			VoiceChatServiceManager:AddReverseNudgeToxicUser(
				testUserId,
				addReverseNudgeToxicUserEventMockFn,
				removeReverseNudgeToxicUserEventMockFn
			)
			waitForEvents()
			expect(removeReverseNudgeToxicUserEventMock).toHaveBeenCalledTimes(0)
			act(function()
				jest.advanceTimersByTime((reverseNudgeUXDisplayTimeSeconds + 0.1) * 1000)
			end)
			expect(addReverseNudgeToxicUserEventMock).toHaveBeenCalledTimes(1)
			expect(removeReverseNudgeToxicUserEventMock).toHaveBeenCalledTimes(1)
		end)

		it(
			"Reverse nudge toxic user removal callback is cancelled upon multiple notifications for the same user",
			function()
				local testUserId = "12345"
				local addReverseNudgeToxicUserEventMock, addReverseNudgeToxicUserEventMockFn = jest.fn()
				local removeReverseNudgeToxicUserEventMock, removeReverseNudgeToxicUserEventMockFn = jest.fn()
				VoiceChatServiceManager:AddReverseNudgeToxicUser(
					testUserId,
					addReverseNudgeToxicUserEventMockFn,
					removeReverseNudgeToxicUserEventMockFn
				)
				VoiceChatServiceManager:AddReverseNudgeToxicUser(
					testUserId,
					addReverseNudgeToxicUserEventMockFn,
					removeReverseNudgeToxicUserEventMockFn
				)
				VoiceChatServiceManager:AddReverseNudgeToxicUser(
					testUserId,
					addReverseNudgeToxicUserEventMockFn,
					removeReverseNudgeToxicUserEventMockFn
				)
				act(function()
					jest.advanceTimersByTime((reverseNudgeUXDisplayTimeSeconds + 0.1) * 1000)
				end)
				expect(addReverseNudgeToxicUserEventMock).toHaveBeenCalledTimes(3)
				expect(removeReverseNudgeToxicUserEventMock).toHaveBeenCalledTimes(1)
			end
		)
	end)

	describe("Enable voice mic prompt toasts", function()
		local oldToasts
		beforeEach(function()
			oldToasts = game:SetFastFlagForTesting("EnableUniveralVoiceToasts", true)
		end)
		afterEach(function()
			game:SetFastFlagForTesting("EnableUniveralVoiceToasts", oldToasts)
		end)
		if not GetFFlagJoinWithoutMicPermissions() then
			it.skip("shows correct prompt when user does not give voice permission", function()
				local permFn = getPermissionsFunction(PermissionsProtocol.Status.DENIED)
				VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
					createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub, PermissionServiceStub, permFn),
					VoiceChatServiceStub,
					HTTPServiceStub,
					PermissionServiceStub,
					nil,
					nil,
					nil,
					permFn
				)
				VoiceChatServiceManager.policyMapper = mockPolicyMapper
				VoiceChatServiceManager.userEligible = true
				PermissionServiceStub.hasPermissionsCB = stubPromise({ status = PermissionsProtocol.Status.DENIED })
				act(function()
					VoiceChatServiceManager:CheckAndShowPermissionPrompt()
				end)
				waitForEvents.act()
				expect(CoreGui.RobloxVoiceChatPromptGui).never.toBeNil()

				local ToastContainer = CoreGui:FindFirstChild("ToastContainer", true)
				local expectedToastText = "Unable to access Microphone"

				expect(ToastContainer.Toast.ToastFrame.ToastMessageFrame.ToastTextFrame.ToastTitle.Text).toBe(
					expectedToastText
				)
			end)
		end

		legacyIt("shows or does not show toast when user is voice banned and has acknowledged ban", function()
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
				createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub),
				VoiceChatServiceStub,
				HTTPServiceStub
			)
			VoiceChatServiceManager.policyMapper = mockPolicyMapper
			VoiceChatServiceManager.runService = runServiceStub
			HTTPServiceStub.GetAsyncFullUrlCB = createVoiceOptionsJSONStub({
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = false,
				},
				voiceSettings = {
					isVoiceEnabled = false,
					isBanned = true,
					bannedUntil = { Seconds = 1 },
				},
				isBanned = true,
				bannedUntil = { Seconds = 1 },
				informedOfBan = true,
			})

			local mock, mockFn = jest.fn()

			act(function()
				VoiceChatServiceManager:userAndPlaceCanUseVoice()
				VoiceChatServiceManager:createPromptInstance(noop)
				VoiceChatServiceManager.promptSignal.Event:Connect(mockFn)
			end)
			waitForEvents.act()

			expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceChatSuspendedTemporaryToast)
		end)

		legacyIt("shows correct ban modal for ban reason 7 when calling userAndPlaceCanUseVoice", function()
			local core = createCoreVoiceManager(VoiceChatServiceStub, HTTPServiceStub)
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(core, VoiceChatServiceStub, HTTPServiceStub)
			VoiceChatServiceManager.policyMapper = mockPolicyMapper
			VoiceChatServiceManager.runService = runServiceStub
			core.communicationPermissionsResult = {
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = false,
				},
				voiceSettings = {
					isVoiceEnabled = false,
					isBanned = true,
					bannedUntil = { Seconds = 1 },
					banReason = 7,
				},
				isBanned = true,
				bannedUntil = { Seconds = 1 },
				banReason = 7,
				informedOfBan = false,
			}
			HTTPServiceStub.GetAsyncFullUrlCB = createVoiceOptionsJSONStub({
				universePlaceVoiceEnabledSettings = {
					isUniverseEnabledForVoice = true,
					isPlaceEnabledForVoice = false,
				},
				voiceSettings = {
					isVoiceEnabled = false,
					isBanned = true,
					bannedUntil = { Seconds = 1 },
					banReason = 7,
				},
				isBanned = true,
				bannedUntil = { Seconds = 1 },
				banReason = 7,
				informedOfBan = false,
			})

			local mock, mockFn = jest.fn()

			act(function()
				VoiceChatServiceManager:userAndPlaceCanUseVoice()
				VoiceChatServiceManager:createPromptInstance(noop)
				VoiceChatServiceManager.promptSignal.Event:Connect(mockFn)
			end)
			waitForEvents.act()

			if
				GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
				and GetFFlagVoiceChatDisruptiveVoiceNudgeForceUseNewDACopy()
			then
				expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceChatSuspendedTemporaryBV2)
			else
				expect(mock).toHaveBeenCalledWith(VoiceChatPromptType.VoiceChatSuspendedTemporaryB)
			end
		end)
	end)

	it("VoiceChatAvailable Returns the correct values", function()
		VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(createCoreVoiceManager())
		expect(VoiceChatServiceManager:VoiceChatAvailable()).toBe(false)
		VoiceChatServiceManager =
			VoiceChatServiceManagerKlass.new(createCoreVoiceManager(VoiceChatServiceStub), VoiceChatServiceStub)
		VoiceChatServiceStub.GetVoiceChatApiVersionCB = stub(2)
		expect(VoiceChatServiceManager:VoiceChatAvailable()).toBe(false)
		VoiceChatServiceStub.GetVoiceChatApiVersionCB = stub(6)
		expect(VoiceChatServiceManager:VoiceChatAvailable()).toBe(false)
		VoiceChatServiceStub.GetVoiceChatAvailableCB = stub(0)
		expect(VoiceChatServiceManager:VoiceChatAvailable()).toBe(false)
		-- We set available to nil because we cache it to keep init() itempotent
		VoiceChatServiceManager.available = nil
		VoiceChatServiceStub.GetVoiceChatAvailableCB = stub(2)
		expect(VoiceChatServiceManager:VoiceChatAvailable()).toBe(true)
	end)

	describe("BlockingUtils", function()
		it("we call subscribe block when a user is blocked", function()
			local currentFlagFixGetPlayerByUserId = GetFFlagFixGetPlayerByUserIdStringCast()
			game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", true)
			local BlockMock = Instance.new("BindableEvent")
			local permFn = getPermissionsFunction()
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
				createCoreVoiceManager(
					VoiceChatServiceStub,
					HTTPServiceStub,
					PermissionServiceStub,
					permFn,
					BlockMock.Event
				),
				VoiceChatServiceStub,
				HTTPServiceStub,
				PermissionServiceStub,
				BlockMock.Event,
				nil,
				nil,
				permFn
			)
			VoiceChatServiceManager:SetupParticipantListeners()
			local player = makeMockUser("001")
			VoiceChatServiceStub:addUsers({ player })

			local spy, func = jest.fn(noop)
			VoiceChatServiceStub.SubscribeBlockCB = func

			BlockMock:Fire(player.UserId, true)
			waitForEvents()
			expect(spy).toHaveBeenCalledTimes(1)
			game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", currentFlagFixGetPlayerByUserId)
		end)

		it("we call subscribe unblock when a user is unblocked", function()
			local UnblockMock = Instance.new("BindableEvent")
			local permFn = getPermissionsFunction()
			VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
				createCoreVoiceManager(
					VoiceChatServiceStub,
					HTTPServiceStub,
					PermissionServiceStub,
					permFn,
					UnblockMock.Event
				),
				VoiceChatServiceStub,
				HTTPServiceStub,
				PermissionServiceStub,
				UnblockMock.Event,
				nil,
				nil,
				permFn
			)
			VoiceChatServiceManager:SetupParticipantListeners()
			local player = makeMockUser("001")
			VoiceChatServiceStub:addUsers({ player })

			local spy, func = jest.fn(noop)
			VoiceChatServiceStub.SubscribeUnblockCB = func

			UnblockMock:Fire(player.UserId, false)
			waitForEvents()
			expect(spy).toHaveBeenCalledTimes(1)
		end)
	end)

	it("MuteUser toggles isMutedLocally", function()
		local currentFlagFixGetPlayerByUserId = GetFFlagFixGetPlayerByUserIdStringCast()
		game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", true)
		expect(VoiceChatServiceManager).never.toBeNil()
		VoiceChatServiceStub:addUsers({ makeMockUser("001"), makeMockUser("002") })
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["001"] = makeMockUser("001"),
			["002"] = makeMockUser("002"),
		})).toBe(true)
		VoiceChatServiceStub.IsSubscribePausedCB = stub(false)
		VoiceChatServiceManager:ToggleMutePlayer("002")
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["001"] = makeMockUser("001"),
			["002"] = makeMockUser("002", true),
		})).toBe(true)

		VoiceChatServiceStub.IsSubscribePausedCB = stub(true)

		local spy, func = jest.fn(noop)
		VoiceChatServiceManager.participantsUpdate.Event:Connect(func)
		VoiceChatServiceManager:ToggleMutePlayer("002")
		waitForEvents()

		expect(spy).toHaveBeenCalledTimes(1)
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["001"] = makeMockUser("001"),
			["002"] = makeMockUser("002"),
		})).toBe(true)
		game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", currentFlagFixGetPlayerByUserId)
	end)

	it("ToggleMuteSome toggles isMutedLocally", function()
		local currentFlagFixGetPlayerByUserId = GetFFlagFixGetPlayerByUserIdStringCast()
		game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", true)
		expect(VoiceChatServiceManager).never.toBeNil()
		VoiceChatServiceStub:addUsers({ makeMockUser("001"), makeMockUser("002"), makeMockUser("003") })
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["001"] = makeMockUser("001"),
			["002"] = makeMockUser("002"),
			["003"] = makeMockUser("003"),
		})).toBe(true)
		VoiceChatServiceStub.IsSubscribePausedCB = stub(false)
		VoiceChatServiceManager:ToggleMuteSome({ "001", "002" }, true)
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["001"] = makeMockUser("001", true),
			["002"] = makeMockUser("002", true),
			["003"] = makeMockUser("003"),
		})).toBe(true)
		VoiceChatServiceStub.IsSubscribePausedCB = stub(false)
		VoiceChatServiceManager:ToggleMuteSome({ "003" }, true)
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["001"] = makeMockUser("001", true),
			["002"] = makeMockUser("002", true),
			["003"] = makeMockUser("003", true),
		})).toBe(true)

		VoiceChatServiceStub.IsSubscribePausedCB = stub(true)
		VoiceChatServiceManager:ToggleMuteSome({ "001", "002", "003" }, false)
		expect(deepEqual(VoiceChatServiceManager.participants, {
			["001"] = makeMockUser("001"),
			["002"] = makeMockUser("002"),
			["003"] = makeMockUser("003"),
		})).toBe(true)
		game:SetFastFlagForTesting("FixGetPlayerByUserIdStringCast", currentFlagFixGetPlayerByUserId)
	end)
end)

describe("VoiceChatServiceManager ban duration flag", function()
	local NOW = 1700000000
	local capturedBanEnd
	local originalMount
	local originalGetBanEnd
	local getBanEndMock

	beforeEach(function()
		capturedBanEnd = nil
		originalMount = Roact.mount
		originalGetBanEnd = VoiceChatServiceManagerKlass.getBanEnd
		Roact.mount = function(element)
			capturedBanEnd = element.props.bannedUntil
			return nil
		end
		local getBanEndFn
		getBanEndMock, getBanEndFn = jest.fn(originalGetBanEnd)
		VoiceChatServiceManagerKlass.getBanEnd = getBanEndFn
		jest.setSystemTime(NOW)
	end)

	afterEach(function()
		Roact.mount = originalMount
		VoiceChatServiceManagerKlass.getBanEnd = originalGetBanEnd
		getBanEndMock.mockReset()
	end)

	if FFlagVoiceChatBanDurationUseServerTime then
		it("passes server-derived ban facts to the prompt despite a skewed client clock", function()
			jest.setSystemTime(0)
			local bannedUntilSeconds = NOW + 30 * 60
			local banFacts = { minutes = 30, absoluteSeconds = bannedUntilSeconds }
			getBanEndMock.mockReturnValue(banFacts)
			VoiceChatServiceManager.bannedUntil = { Seconds = bannedUntilSeconds }
			VoiceChatServiceManager:createPromptInstance(noop, VoiceChatPromptType.VoiceChatSuspendedTemporaryB)

			expect(getBanEndMock).toHaveBeenCalledWith(
				VoiceChatServiceManager,
				expect.any("number"),
				bannedUntilSeconds
			)
			local serverNow = getBanEndMock.mock.calls[1][2]
			expect(serverNow).toBeGreaterThan(0)
			expect(capturedBanEnd).toBe(banFacts)
		end)
	else
		it("preserves client-clock minute strings for B modals when the flag is off", function()
			VoiceChatServiceManager.bannedUntil = { Seconds = NOW + 30 * 60 }
			VoiceChatServiceManager:createPromptInstance(noop, VoiceChatPromptType.VoiceChatSuspendedTemporaryB)
			expect(capturedBanEnd).toBe("30")
			expect(getBanEndMock).never.toHaveBeenCalled()
		end)
	end
end)

if FFlagProactiveVoiceRestrictionsUFR then
	describe("VoiceChatServiceManager legacy restriction routing", function()
		local settings
		local informed
		local requests
		local showPrompt

		beforeEach(function()
			settings = { isBanned = true, banReason = 7, bannedUntil = { Seconds = 2000000000 } }
			informed = false
			requests = {}
			showPrompt = jest.fn()
			rawset(VoiceChatServiceManager, "showPrompt", showPrompt)
			-- __newindex stores ban fields on the shared class table, so they would otherwise leak between tests.
			VoiceChatServiceManager.bannedUntil = nil
			VoiceChatServiceManager.banReason = nil
			VoiceChatServiceManager.coreVoiceManager.HttpRbxApiService = HTTPServiceStub
			HTTPServiceStub.GetAsyncFullUrlCB = function(url)
				table.insert(requests, url)
				if string.find(url, "/v1/settings/", 1, true) then
					return HttpService:JSONEncode(settings)
				end
				if string.find(url, "/v1/moderation/informed-of-ban", 1, true) then
					return HttpService:JSONEncode({ informedOfBan = informed })
				end
				error("Unexpected voice restriction request: " .. url)
			end
			showLegacyVoiceRestriction:mockClear()
		end)

		it("routes a join-time ban without a reason through direct UFR and existing informed status", function()
			settings.banReason = 0
			local checkSpy = jest.spyOn(VoiceChatServiceManager.voiceRestrictionController, "check")
			VoiceChatServiceManager.coreVoiceManager:emit("OnUserAndPlaceCanUseVoiceResolved", settings, {})
			checkSpy.mock.results[1].value:await()
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("restricted")
			expect(showLegacyVoiceRestriction).toHaveBeenCalledTimes(1)
			expect(showLegacyVoiceRestriction.mock.calls[1][1].settings).toBe(settings)
			expect(showLegacyVoiceRestriction.mock.calls[1][1].trigger).toBe("gameJoin")
			expect(requests).toHaveLength(1)
			expect(requests[1]).toContain("/v1/moderation/informed-of-ban")
			expect(showPrompt).never.toHaveBeenCalled()
		end)

		it("keeps an informed join passive and resurfaces it on mic activation", function()
			informed = true
			local checkSpy = jest.spyOn(VoiceChatServiceManager.voiceRestrictionController, "check")
			VoiceChatServiceManager.coreVoiceManager:emit("OnUserAndPlaceCanUseVoiceResolved", settings, {})
			checkSpy.mock.results[1].value:await()
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("restricted")
			expect(showLegacyVoiceRestriction).never.toHaveBeenCalled()
			VoiceChatServiceManager:ShowVoiceRestriction()
			checkSpy.mock.results[2].value:await()
			expect(requests).toHaveLength(2)
			expect(requests[2]).toContain("/v1/settings/")
			expect(showLegacyVoiceRestriction).toHaveBeenCalledTimes(1)
			expect(showLegacyVoiceRestriction.mock.calls[1][1].trigger).toBe("micTap")
			expect(showPrompt).never.toHaveBeenCalled()
		end)

		it("uses settings after a removal from voice without fetching informed status", function()
			local checkSpy = jest.spyOn(VoiceChatServiceManager.voiceRestrictionController, "check")
			VoiceChatServiceManager:ShowPlayerModeratedMessage()
			checkSpy.mock.results[1].value:await()
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("restricted")
			expect(requests).toHaveLength(1)
			expect(requests[1]).toContain("/v1/settings/")
			expect(showLegacyVoiceRestriction).toHaveBeenCalledTimes(1)
			expect(showLegacyVoiceRestriction.mock.calls[1][1].settings).toEqual(settings)
			expect(showLegacyVoiceRestriction.mock.calls[1][1].trigger).toBe("removedFromVoice")
			expect(showPrompt).never.toHaveBeenCalled()
		end)

		it("suppresses the leave voice toast only while voice is restricted", function()
			local function shownPrompts()
				local prompts = {}
				for _, call in showPrompt.mock.calls do
					table.insert(prompts, call[2])
				end
				return prompts
			end

			VoiceChatServiceManager.runService = runServiceStub
			local VoiceChatState = (Enum :: any).VoiceChatState
			VoiceChatServiceManager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Joined, VoiceChatState.Ended)
			expect(shownPrompts()).toContain(VoiceChatPromptType.LeaveVoice)

			showPrompt:mockClear()
			settings.bannedUntil = nil
			local checkSpy = jest.spyOn(VoiceChatServiceManager.voiceRestrictionController, "check")
			VoiceChatServiceManager:ShowPlayerModeratedMessage()
			checkSpy.mock.results[1].value:await()
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("restricted")
			VoiceChatServiceManager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Joined, VoiceChatState.Ended)
			expect(shownPrompts()).never.toContain(VoiceChatPromptType.LeaveVoice)
		end)

		it("migrates modal nudges while keeping toxicity toasts and live voice presentation", function()
			VoiceChatServiceManager.coreVoiceManager:emit("OnVoiceToxicityModal")
			expect(showLegacyVoiceRestriction.mock.calls[1][1].settings).toBeNil()
			expect(showLegacyVoiceRestriction.mock.calls[1][1].trigger).toBe("toxicityModal")
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("normal")
			expect(requests).toHaveLength(0)
			VoiceChatServiceManager.coreVoiceManager:emit("OnVoiceToxicityToast")
			expect(showPrompt).toHaveBeenCalledTimes(1)
			local prompt = showPrompt.mock.calls[1][2]
			expect(
				prompt == VoiceChatPromptType.VoiceToxicityToast or prompt == VoiceChatPromptType.VoiceToxicityToastV2
			).toBe(true)
		end)
	end)

	describe("ban duration display", function()
		local NOW = 1700000000

		it("rounds up to the nearest minute remaining", function()
			expect(VoiceChatServiceManager:calculateBanDuration(1000, 1000 + 90)).toBe(2)
		end)

		it("returns a negative number when the clock passed as now is after the ban end", function()
			-- Reproduces the original bug: if the caller's "now" is ahead of the ban end (e.g. a skewed
			-- client clock), the duration goes negative instead of staying at/above zero.
			expect(VoiceChatServiceManager:calculateBanDuration(1000 + 5 * 60, 1000)).toBe(-5)
		end)

		-- getBanEnd just supplies both raw facts (computed against server time, not the client clock,
		-- which can be skewed); deciding which one to actually display is the Frame's job. Those cases
		-- (in-range, negative, >60 minutes, non-B modal, BV2) are pending a follow-up PR that ports
		-- them into VoiceChatPromptFrame.test.lua once its Jest3 migration lands.
		it("returns both the minute count and the absolute ban-end timestamp", function()
			local minutesUntilBanEnds = 30
			local bannedUntilSeconds = NOW + minutesUntilBanEnds * 60
			expect(VoiceChatServiceManager:getBanEnd(NOW, bannedUntilSeconds)).toEqual({
				minutes = minutesUntilBanEnds,
				absoluteSeconds = bannedUntilSeconds,
			})
		end)

		it("does not clamp or otherwise interpret an out-of-range minute count", function()
			local minutesUntilBanEnds = -5
			local bannedUntilSeconds = NOW + minutesUntilBanEnds * 60
			expect(VoiceChatServiceManager:getBanEnd(NOW, bannedUntilSeconds)).toEqual({
				minutes = minutesUntilBanEnds,
				absoluteSeconds = bannedUntilSeconds,
			})
		end)
	end)
end

local function voiceIntervention(type: string, startOffsetSeconds: number, durationSeconds: number)
	return {
		type = type,
		abuseVector = "voice",
		timeoutStartTime = DateTime.fromUnixTimestamp(DateTime.now().UnixTimestamp + startOffsetSeconds):ToIsoDate(),
		timeoutDurationSeconds = durationSeconds,
		decisionEventId = "decision-event-id",
		acknowledgeable = true,
	}
end

if FFlagProactiveVoiceRestrictionsUFR and FFlagReactiveVoiceRestrictionsUFR then
	describe("VoiceChatServiceManager UFR restriction routing", function()
		local settings
		local requests
		local leaveVoice
		local clientNow
		local serverNow

		beforeEach(function()
			settings = { isBanned = true, banReason = 8, bannedUntil = { Seconds = 2000000000 } }
			requests = {}
			-- Fake timers do not fake the server clock, so it follows the fake client clock unless a test skews it.
			clientNow = DateTime.now().UnixTimestamp
			serverNow = clientNow
			getServerNowMock.mockImplementation(function()
				return serverNow
			end)
			-- Every live manager receives the signal, so stub the class method to keep the engine's leave path out of tests.
			leaveVoice = jest.spyOn(getmetatable(VoiceChatServiceManager.coreVoiceManager), "LeaveVoiceForRestriction")
				.mockImplementation(function() end)
			VoiceChatServiceManager.coreVoiceManager.HttpRbxApiService = HTTPServiceStub
			HTTPServiceStub.GetAsyncFullUrlCB = function(url)
				table.insert(requests, url)
				if string.find(url, "/v1/settings/", 1, true) then
					return HttpService:JSONEncode(settings)
				end
				error("Unexpected voice restriction request: " .. url)
			end
			showLegacyVoiceRestriction:mockClear()
			showUFRVoiceRestriction:mockClear()
		end)

		afterEach(function()
			leaveVoice.mockRestore()
			getServerNowMock.mockImplementation(actualGetServerNow)
		end)

		it("restricts and leaves voice for an active UFR timeout push without fetching settings", function()
			voiceInterventionReceivedSignal:fire(voiceIntervention("timeout", 0, 600))
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("restricted")
			expect(leaveVoice).toHaveBeenCalledWith(VoiceChatServiceManager.coreVoiceManager)
			expect(requests).toHaveLength(0)
		end)

		it.each({
			{ name = "a nudge", detail = voiceIntervention("nudge", 0, 0) },
			{ name = "an expired timeout", detail = voiceIntervention("timeout", -1200, 600) },
		})("keeps live voice for $name", function(testCase)
			voiceInterventionReceivedSignal:fire(testCase.detail)
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("normal")
			expect(leaveVoice).never.toHaveBeenCalled()
		end)

		it("opens the fetched voice dialog on join without informed-of-ban", function()
			local checkSpy = jest.spyOn(VoiceChatServiceManager.voiceRestrictionController, "check")
			VoiceChatServiceManager.coreVoiceManager:emit("OnUserAndPlaceCanUseVoiceResolved", settings, {})
			checkSpy.mock.results[1].value:await()
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("restricted")
			expect(showUFRVoiceRestriction).toHaveBeenCalledTimes(1)
			expect(showUFRVoiceRestriction.mock.calls[1][1].onAcknowledgementSuccess).toEqual(
				expect.any("function")
			)
			expect(showLegacyVoiceRestriction).never.toHaveBeenCalled()
			expect(requests).toHaveLength(0)
		end)

		it("keeps an acknowledged restriction passive on join and resurfaces it from the mic", function()
			settings.banReason = 9
			local checkSpy = jest.spyOn(VoiceChatServiceManager.voiceRestrictionController, "check")
			VoiceChatServiceManager.coreVoiceManager:emit("OnUserAndPlaceCanUseVoiceResolved", settings, {})
			checkSpy.mock.results[1].value:await()
			expect(showUFRVoiceRestriction).never.toHaveBeenCalled()

			VoiceChatServiceManager:ShowVoiceRestriction()
			checkSpy.mock.results[2].value:await()
			expect(showUFRVoiceRestriction).toHaveBeenCalledTimes(1)
			expect(showUFRVoiceRestriction.mock.calls[1][1].onAcknowledgementSuccess).toEqual(
				expect.any("function")
			)
			expect(requests).toHaveLength(1)
			expect(requests[1]).toContain("/v1/settings/")
		end)

		it("hides voice until rejoin on join when the restriction ended on the server clock", function()
			settings.bannedUntil.Seconds = clientNow + 600
			serverNow = clientNow + 1200
			local checkSpy = jest.spyOn(VoiceChatServiceManager.voiceRestrictionController, "check")
			VoiceChatServiceManager.coreVoiceManager:emit("OnUserAndPlaceCanUseVoiceResolved", settings, {})
			checkSpy.mock.results[1].value:await()
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("hiddenUntilRejoin")
			expect(showUFRVoiceRestriction).toHaveBeenCalledTimes(1)
			expect(requests).toHaveLength(0)
		end)

		it("keeps voice and shows the dialog once for an unbanned join that only needs an acknowledgement", function()
			settings = { isBanned = false, banReason = 10, bannedUntil = { Seconds = clientNow - 600 } }
			VoiceChatServiceManager.coreVoiceManager:emit("OnUserAndPlaceCanUseVoiceResolved", settings, {})
			VoiceChatServiceManager.coreVoiceManager:emit("OnJoinAgeVerificationOverlayFetched", {
				voiceSettings = settings,
			})
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("normal")
			expect(showUFRVoiceRestriction).toHaveBeenCalledTimes(1)
			expect(showUFRVoiceRestriction.mock.calls[1][1].settings).toEqual(settings)
			expect(requests).toHaveLength(0)
		end)

		it("hides voice until rejoin with one dialog when a banned join reads an ended restriction", function()
			settings = { isBanned = false, banReason = 10, bannedUntil = { Seconds = clientNow - 5 } }
			local checkSpy = jest.spyOn(VoiceChatServiceManager.voiceRestrictionController, "check")
			VoiceChatServiceManager.coreVoiceManager:emit("OnUserAndPlaceCanUseVoiceResolved", { isBanned = true }, {})
			VoiceChatServiceManager.coreVoiceManager:emit("OnJoinAgeVerificationOverlayFetched", {
				voiceSettings = settings,
			})
			checkSpy.mock.results[1].value:await()
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("hiddenUntilRejoin")
			expect(showUFRVoiceRestriction).toHaveBeenCalledTimes(1)
			expect(requests).toHaveLength(1)
		end)

		it("ignores a UFR timeout push that already ended on the server clock", function()
			serverNow = clientNow + 10000
			voiceInterventionReceivedSignal:fire(voiceIntervention("timeout", 10000 - 1200, 600))
			expect(VoiceChatServiceManager:GetVoiceRestrictionState(false)).toBe("normal")
			expect(leaveVoice).never.toHaveBeenCalled()
		end)
	end)
else
	describe("VoiceChatServiceManager without UFR restrictions", function()
		it("ignores voice intervention pushes", function()
			local leaveVoice = jest.spyOn(
				getmetatable(VoiceChatServiceManager.coreVoiceManager),
				"LeaveVoiceForRestriction"
			)
				.mockImplementation(function() end)
			voiceInterventionReceivedSignal:fire(voiceIntervention("timeout", 0, 600))
			expect(leaveVoice).never.toHaveBeenCalled()
			leaveVoice.mockRestore()
		end)
	end)
end

describe("Voice ConnectCookie", function()
	it("VoiceConnectCookie Get/Set Work Correctly", function()
		local success = VoiceChatServiceManager:SetVoiceConnectCookieValue(false)
		local cookie = VoiceChatServiceManager:GetVoiceConnectCookieValue()
		if success then
			expect(cookie).toBe(false)
		else
			expect(cookie).toBe(true)
		end
	end)
end)

describe("Voice In-Experience Upsell Features", function()
	it("EnableVoice should work as expected", function()
		local mockEnableVoice = function()
			return true
		end
		local mockIsEnabled = function()
			return true
		end
		local mockPropertyChangedEvent = Instance.new("BindableEvent")
		local mockGetPropertyChangedSignal = function()
			return mockPropertyChangedEvent.Event
		end
		local mockGetClientFeaturesAsync = function()
			return 0xFF
		end
		local AvatarChatServiceStub = MockAvatarChatService.new(
			mockIsEnabled,
			mockEnableVoice,
			mockGetPropertyChangedSignal,
			mockGetClientFeaturesAsync
		)
		VoiceChatServiceManager = VoiceChatServiceManagerKlass.new(
			createCoreVoiceManager(
				VoiceChatServiceStub,
				HTTPServiceStub,
				PermissionServiceStub,
				nil,
				nil,
				nil,
				AvatarChatServiceStub
			),
			VoiceChatServiceStub,
			HTTPServiceStub,
			PermissionServiceStub,
			nil,
			nil,
			nil,
			nil,
			AvatarChatServiceStub
		)
		local voiceRejoinEvent = Instance.new("BindableEvent")
		local mockRejoinCalled, mockJoin = jest.fn()
		voiceRejoinEvent.Event:Connect(mockJoin)
		VoiceChatServiceManager.attemptVoiceRejoin = voiceRejoinEvent
		act(function()
			VoiceChatServiceManager:EnableVoice()
			mockPropertyChangedEvent:Fire()
		end)
		waitForEvents()
		waitForEvents.act()
		expect(mockRejoinCalled).toHaveBeenCalled()
	end)
end)

describe("VoiceChatServiceManager SignalR watcher", function()
	describe("checkAndUpdateSequence VoiceChatReportOutOfOrderSequence on", function()
		local fflagVoiceChatServiceManagerUseAvatarChat

		beforeAll(function()
			fflagVoiceChatServiceManagerUseAvatarChat =
				game:SetFastFlagForTesting("VoiceChatServiceManagerUseAvatarChat", false)
		end)

		afterAll(function()
			game:SetFastFlagForTesting(
				"VoiceChatServiceManagerUseAvatarChat",
				fflagVoiceChatServiceManagerUseAvatarChat
			)
		end)

		it("should return 0 if a sequence increments normally", function()
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 101)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 102)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 103)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 104)).toBe(0)
		end)

		it("should return negative if a sequence number repeats", function()
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 101)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 102)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 102)).toBe(-1)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 101)).toBe(-2)
		end)

		it("should return positive if it skips a number", function()
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 101)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 103)).toBe(1)
		end)

		it("should return 0 if two sequences increment on their own", function()
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test1", 101)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test2", 201)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test2", 202)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test1", 102)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test1", 103)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test2", 203)).toBe(0)
		end)

		it("should return positive if either sequence skips", function()
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test1", 101)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test2", 201)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test1", 103)).toBe(1)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test2", 202)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test1", 104)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test2", 204)).toBe(1)
		end)

		it("should ignore nil values", function()
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 101)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", nil)).toBe(0)
			expect(VoiceChatServiceManager:checkAndUpdateSequence("test", 102)).toBe(0)
		end)
	end)
end)

local VoiceChatCoreFlags = require(CorePackages.Workspace.Packages.VoiceChatCore).Flags
local registryEnabled = VoiceChatCoreFlags.GetFFlagMicConsumerRegistry()
	and VoiceChatCoreFlags.GetFFlagCoreMicManagerRefactor()
local syncsVoiceDeviceToServer = VoiceChatCoreFlags.FFlagMicSyncVoiceDeviceAcrossRejoin
	and VoiceChatCoreFlags.GetFFlagCoreMicManagerRefactor()
	and game:GetService("VoiceChatService").UseNewAudioApi

-- Mirrors the Chrome ToggleMic listener that owns mic indicator readiness. Under deferred signal behavior it runs
-- after the Joined handler has already synced the device.
local function connectDeferredMicIndicatorReadiness()
	local micManager = VoiceChatServiceManager:GetMicManager()
	return micManager.hasConsumersChanged.Event:Connect(function()
		task.defer(function()
			micManager:SetMicIndicatorReady(micManager:GetConsumerCount() > 0)
		end)
	end)
end

-- Managers from earlier tests stay subscribed to PlayerRemoving, which would pass these fake devices to
-- onInstanceRemove, so they must not outlive their test.
local fakeVoiceDeviceOwners = {}

afterEach(function()
	for device, coreVoiceManager in fakeVoiceDeviceOwners do
		coreVoiceManager.audioDevices[device] = nil
	end
	table.clear(fakeVoiceDeviceOwners)
end)

local function trackLocalVoiceDevice(sentValues)
	local coreVoiceManager = VoiceChatServiceManager.coreVoiceManager
	local device = { Active = false, Player = game:GetService("Players").LocalPlayer }
	coreVoiceManager.audioDevices[device] = {}
	fakeVoiceDeviceOwners[device] = coreVoiceManager
	local sendMuteEvent = {
		FireServer = function(_, value)
			table.insert(sentValues, value)
		end,
	}
	coreVoiceManager.GetSendMuteEvent = function()
		return sendMuteEvent
	end
	return device
end

local localVoiceDevices: { AudioDeviceInput } = {}

afterEach(function()
	for _, device in localVoiceDevices do
		VoiceChatServiceManager.coreVoiceManager:onInstanceRemove(device)
		device:Destroy()
	end
	table.clear(localVoiceDevices)
end)

-- With FFlagMicIndicatorRequiresVoiceDevice the voice consumer waits for the local player's default voice device,
-- which the server tags and parents under the player after they join.
local function addLocalVoiceDevice()
	local localPlayer = game:GetService("Players").LocalPlayer
	local device = Instance.new("AudioDeviceInput")
	device.Player = localPlayer
	device:AddTag("RbxDefaultVoiceDevice")
	device.Parent = localPlayer
	VoiceChatServiceManager.coreVoiceManager:_onAudioDeviceInputAdded(device)
	table.insert(localVoiceDevices, device)
end

if registryEnabled then
	describe("voice_chat mic consumer across a voice rejoin", function()
		local VoiceChatState = (Enum :: any).VoiceChatState

		local function leaveAndRejoin()
			VoiceChatServiceStub:changeState(VoiceChatState.Joined, VoiceChatState.Ended)
			VoiceChatServiceStub:changeState(VoiceChatState.Ended, VoiceChatState.Joining)
			VoiceChatServiceStub:changeState(VoiceChatState.Joining, VoiceChatState.Joined)
		end

		if FFlagMicIndicatorRequiresVoiceDevice then
			beforeEach(addLocalVoiceDevice)
		end

		it("unregisters the voice_chat consumer when voice ends", function()
			local micManager = VoiceChatServiceManager:GetMicManager()
			expect(micManager:HasConsumer("voice_chat")).toBe(true)

			VoiceChatServiceStub:changeState(VoiceChatState.Joined, VoiceChatState.Ended)

			expect(micManager:HasConsumer("voice_chat")).toBe(false)
			expect(micManager:GetConsumerCount()).toBe(0)
		end)

		if VoiceChatCoreFlags.FFlagMicSyncVoiceDeviceAcrossRejoin then
			it("re-registers the voice_chat consumer when voice rejoins", function()
				local micManager = VoiceChatServiceManager:GetMicManager()

				leaveAndRejoin()

				expect(micManager:HasConsumer("voice_chat")).toBe(true)
				expect(micManager:GetConsumerCount()).toBe(1)
			end)
		else
			it("leaves the voice_chat consumer unregistered after voice rejoins", function()
				local micManager = VoiceChatServiceManager:GetMicManager()

				leaveAndRejoin()

				expect(micManager:HasConsumer("voice_chat")).toBe(false)
			end)
		end

		if syncsVoiceDeviceToServer then
			it("activates the voice device on the server once the mic indicator is ready after a rejoin", function()
				local readinessConnection = connectDeferredMicIndicatorReadiness()
				local sentValues = {}
				local device = trackLocalVoiceDevice(sentValues)

				leaveAndRejoin()
				-- Under deferred signals, readiness waits on the hasConsumersChanged event and then the listener's task.defer.
				waitForEventsTimes(2)
				readinessConnection:Disconnect()

				expect(VoiceChatServiceManager.localMuted).toBe(false)
				expect(device.Active).toBe(true)
				expect(sentValues[#sentValues]).toBe(true)
			end)

			it("keeps a user-muted voice device inactive when readiness returns after a rejoin", function()
				local previousPublishPaused = VoiceChatServiceStub.publishPaused
				VoiceChatServiceStub.publishPaused = false
				local sentValues = {}
				local device = trackLocalVoiceDevice(sentValues)
				VoiceChatServiceStub:changeState(VoiceChatState.Joining, VoiceChatState.Joined)
				VoiceChatServiceManager:ToggleMic("test")
				local readinessConnection = connectDeferredMicIndicatorReadiness()

				leaveAndRejoin()
				-- Under deferred signals, readiness waits on the hasConsumersChanged event and then the listener's task.defer.
				waitForEventsTimes(2)
				readinessConnection:Disconnect()
				VoiceChatServiceStub.publishPaused = previousPublishPaused

				expect(VoiceChatServiceManager.localMuted).toBe(true)
				expect(device.Active).toBe(false)
				expect(table.find(sentValues, true)).toBeNil()
			end)
		end
	end)
end

describe("voice state JoiningRetry", function()
	local VoiceChatState = (Enum :: any).VoiceChatState
	local previousPublishPaused

	beforeEach(function()
		previousPublishPaused = VoiceChatServiceStub.publishPaused
		VoiceChatServiceStub.publishPaused = false
		VoiceChatServiceStub:changeState(VoiceChatState.Joining, VoiceChatState.Joined)
		VoiceChatServiceStub:changeState(VoiceChatState.Joined, VoiceChatState.Ended)
	end)

	afterEach(function()
		VoiceChatServiceStub.publishPaused = previousPublishPaused
	end)

	if VoiceChatCoreFlags.FFlagMicSyncVoiceDeviceAcrossRejoin then
		it("leaves the mic state unset until the rejoin completes", function()
			VoiceChatServiceStub:changeState(VoiceChatState.Ended, VoiceChatState.JoiningRetry)

			expect(VoiceChatServiceManager.localMuted).toBeNil()
		end)

		it("ignores a mic toggle until the rejoin completes", function()
			VoiceChatServiceStub:changeState(VoiceChatState.Ended, VoiceChatState.JoiningRetry)
			VoiceChatServiceManager:ToggleMic("test")

			expect(VoiceChatServiceManager.localMuted).toBeNil()
		end)
	else
		it("derives the mic state from the engine while rejoining", function()
			VoiceChatServiceStub:changeState(VoiceChatState.Ended, VoiceChatState.JoiningRetry)

			expect(VoiceChatServiceManager.localMuted).toBe(false)
		end)
	end

	if syncsVoiceDeviceToServer then
		it("deactivates the local voice device on the client and server while rejoining", function()
			local sentValues = {}
			local device = trackLocalVoiceDevice(sentValues)
			device.Active = true

			VoiceChatServiceStub:changeState(VoiceChatState.Ended, VoiceChatState.JoiningRetry)

			expect(device.Active).toBe(false)
			expect(sentValues).toEqual({ false })
		end)

		it("keeps handling the state change while the SetUserActive remote is missing", function()
			trackLocalVoiceDevice({})
			VoiceChatServiceManager.coreVoiceManager.GetSendMuteEvent = function()
				coroutine.yield()
				return nil
			end
			VoiceChatServiceStub:changeState(VoiceChatState.Ended, VoiceChatState.Joining)
			local retryRequested = false
			VoiceChatServiceManager.coreVoiceManager:subscribe("OnRetryRequested", function()
				retryRequested = true
			end)

			VoiceChatServiceStub:changeState(VoiceChatState.Joining, VoiceChatState.Ended)

			expect(retryRequested).toBe(true)
		end)
	end
end)

local REWARM_KEY = require(CorePackages.Workspace.Packages.VoiceChatCore).Constants.VOICE_REWARM_KEY

-- The flag matrix can't produce every combination these tests need, so they set flags directly and
-- re-require the manager. Returns a context with helpers that build a manager isolated to the rewarm path.
local function setUpFreshRewarmManager(flags: { [string]: boolean })
	local context = {}
	local previousFlags = {}
	local previousReArmCount
	local FreshVoiceChatServiceManagerKlass
	local FreshCoreVoiceManagerKlass

	beforeAll(function()
		for name, value in flags do
			previousFlags[name] = game:SetFastFlagForTesting(name, value)
		end
		jest.resetModules()
		-- The reset drops the UIBlox instance the suite's setup file initialized.
		require(CorePackages.Packages.UIBlox).init(require(CorePackages.Workspace.Packages.RobloxAppUIBloxConfig))
		FreshVoiceChatServiceManagerKlass = require(script.Parent.VoiceChatServiceManager)
		-- createManager stubs this on the shared class table, so keep the real one for tests that need it.
		context.realVoiceChatEnded = FreshVoiceChatServiceManagerKlass.VoiceChatEnded
		FreshCoreVoiceManagerKlass = require(CorePackages.Workspace.Packages.VoiceChatCore).CoreVoiceManager
	end)

	afterAll(function()
		for name, value in previousFlags do
			game:SetFastFlagForTesting(name, value)
		end
		jest.resetModules()
	end)

	beforeEach(function()
		previousReArmCount = game:SetFastIntForTesting("VoiceRewarmReArmCount", 0)
	end)

	afterEach(function()
		game:SetFastIntForTesting("VoiceRewarmReArmCount", previousReArmCount)
	end)

	function context.createManager(rewarmCookie: string?)
		context.storage = MockAppStorageService.new({ [REWARM_KEY] = rewarmCookie })
		local coreManager = FreshCoreVoiceManagerKlass.new(
			nil,
			nil,
			HTTPServiceStub,
			VoiceChatServiceStub,
			nil,
			nil,
			AvatarChatServiceStub,
			context.storage
		)
		local manager = FreshVoiceChatServiceManagerKlass.new(coreManager, VoiceChatServiceStub, HTTPServiceStub)
		-- These fields live on the shared class table, so reset them between tests.
		manager.joinVoiceButtonContext = nil
		manager.hasReportedRewarmShown = false
		context.realAnalytics = manager.Analytics
		manager.Analytics = {
			reportJoinVoiceButtonEvent = jest.fn(),
			reportVoiceRewarmShown = jest.fn(),
			reportVoiceRewarmClicked = jest.fn(),
			reportConnectDisconnectEvents = jest.fn(),
			reportVoiceConnected = jest.fn(),
			reportVoiceDisconnected = jest.fn(),
			reportJoinVoiceButtonEventWithVoiceSessionId = jest.fn(),
		}
		-- Isolate the rewarm check: every other ShouldShowJoinVoice / JoinVoice branch is off.
		manager.EligibleForFaeUpsell = stub(false)
		manager.HasSeamlessVoiceFeature = stub(false)
		manager.GetVoiceConnectCookie = stub("false")
		manager.UserVoiceEnabled = stub(true)
		manager.VoiceChatEnded = stub(true)
		context.manager = manager
		return manager
	end

	function context.joinVoiceWithNoOtherBranches()
		local manager = context.manager
		manager.FetchAgeVerificationOverlay = stub({})
		manager.UserVoiceEnabled = stub(false)
		manager.UserOnlyEligibleForVoice = stub(false)
		manager.UserOnlyEligibleForVoiceViaOverlay = stub(false)
		manager.EligibleForAgeCheckToast = stub(false)
		manager.FetchPhoneVerificationUpsell = stub(nil)
		manager.IsSeamlessVoice = stub(false)
		manager.reportJoinVoiceUpsellEvent = jest.fn()
		manager:JoinVoice()
	end

	return context
end

describe("VoiceChatServiceManager voice rewarm re-arm", function()
	-- The allOn sweep can't force re-arm off, so that half only runs in the default sweep.
	local reArmStates = if game:GetFastFlag("EnableVoiceRewarmReArmV2") then { true } else { false, true }
	for _, reArmEnabled in reArmStates do
		describe("WHEN EnableVoiceRewarmReArmV2 is " .. tostring(reArmEnabled), function()
			local context = setUpFreshRewarmManager({
				ShowJoinVoiceWhenDisconnectedV3 = true,
				EnableVoiceRewarmReArmV2 = reArmEnabled,
			})
			local VoiceChatState = (Enum :: any).VoiceChatState

			it("SHOULD show the rewarm WHEN the cookie was never set", function()
				local manager = context.createManager(nil)

				expect(manager:ShouldShowJoinVoice()).toBe(true)
			end)

			it("SHOULD NOT show the rewarm WHEN it was consumed and the re-arm count is unchanged", function()
				local manager = context.createManager("true")

				expect(manager:ShouldShowJoinVoice()).toBe(false)
			end)

			if reArmEnabled then
				it("SHOULD show the rewarm again to legacy-consumed users WHEN the re-arm count is bumped", function()
					local manager = context.createManager("true")
					game:SetFastIntForTesting("VoiceRewarmReArmCount", 1)

					expect(manager:ShouldShowJoinVoice()).toBe(true)
				end)

				it("SHOULD NOT show a re-armed rewarm WHEN the user joined voice after the bump", function()
					local manager = context.createManager("true")
					game:SetFastIntForTesting("VoiceRewarmReArmCount", 1)

					manager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Joining, VoiceChatState.Joined)

					expect(context.storage:GetItem(REWARM_KEY)).toBe("1")
					expect(manager:ShouldShowJoinVoice()).toBe(false)
				end)

				it("SHOULD NOT spend the rewarm WHEN voice is still joining", function()
					local manager = context.createManager("true")
					game:SetFastIntForTesting("VoiceRewarmReArmCount", 1)

					manager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Idle, VoiceChatState.Joining)

					expect(context.storage:GetItem(REWARM_KEY)).toBe("true")
					expect(manager:ShouldShowJoinVoice()).toBe(true)
				end)

				it("SHOULD NOT rewrite the cookie WHEN the rewarm is already spent", function()
					local manager = context.createManager("1")
					game:SetFastIntForTesting("VoiceRewarmReArmCount", 1)
					local setItemSpy = jest.spyOn(context.storage, "SetItem")

					manager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Joining, VoiceChatState.Joined)

					expect(setItemSpy).never.toHaveBeenCalledWith(context.storage, REWARM_KEY, expect.anything())
				end)

				it("SHOULD NOT spend the rewarm on JoinVoice before voice joins", function()
					local manager = context.createManager("true")
					game:SetFastIntForTesting("VoiceRewarmReArmCount", 1)

					context.joinVoiceWithNoOtherBranches()

					expect(context.storage:GetItem(REWARM_KEY)).toBe("true")
					manager.UserVoiceEnabled = stub(true)
					expect(manager:ShouldShowJoinVoice()).toBe(true)
				end)
			else
				it("SHOULD ignore the re-arm count WHEN re-arm is disabled", function()
					local manager = context.createManager("true")
					game:SetFastIntForTesting("VoiceRewarmReArmCount", 1)

					expect(manager:ShouldShowJoinVoice()).toBe(false)
				end)

				it("SHOULD consume the rewarm with the legacy value on JoinVoice", function()
					context.createManager(nil)
					game:SetFastIntForTesting("VoiceRewarmReArmCount", 2)

					context.joinVoiceWithNoOtherBranches()

					expect(context.storage:GetItem(REWARM_KEY)).toBe("true")
				end)

				it("SHOULD NOT spend the rewarm WHEN voice joins", function()
					local manager = context.createManager(nil)

					manager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Joining, VoiceChatState.Joined)

					expect(context.storage:GetItem(REWARM_KEY)).toBeNil()
					expect(manager:ShouldShowJoinVoice()).toBe(true)
				end)
			end
		end)
	end
end)

if
	VoiceChatCoreFlags.FFlagMicSyncVoiceDeviceAcrossRejoin
	and VoiceChatCoreFlags.GetFFlagCoreMicManagerRefactor()
	and game:GetService("VoiceChatService").UseNewAudioApi
then
	describe("mic mute across a voice rejoin", function()
		local VoiceChatState = (Enum :: any).VoiceChatState
		local previousPublishPaused
		local readinessConnection
		local sentValues
		local device
		local muteChangedValues
		local muteChangedConnection

		local function leaveAndRejoin()
			VoiceChatServiceStub:changeState(VoiceChatState.Joined, VoiceChatState.Leaving)
			VoiceChatServiceStub:changeState(VoiceChatState.Leaving, VoiceChatState.Ended)
			VoiceChatServiceStub:changeState(VoiceChatState.Ended, VoiceChatState.JoiningRetry)
			VoiceChatServiceStub:changeState(VoiceChatState.JoiningRetry, VoiceChatState.Joined)
			-- Under deferred signals, readiness waits on the hasConsumersChanged event and then the listener's task.defer.
			waitForEventsTimes(2)
		end

		beforeEach(function()
			previousPublishPaused = VoiceChatServiceStub.publishPaused
			VoiceChatServiceStub.publishPaused = false
			if registryEnabled then
				readinessConnection = connectDeferredMicIndicatorReadiness()
			end
			sentValues = {}
			device = trackLocalVoiceDevice(sentValues)
			if FFlagMicIndicatorRequiresVoiceDevice then
				addLocalVoiceDevice()
			end
			VoiceChatServiceStub:changeState(VoiceChatState.Joining, VoiceChatState.Joined)
			muteChangedValues = {}
			muteChangedConnection = VoiceChatServiceManager.muteChanged.Event:Connect(function(muted)
				table.insert(muteChangedValues, muted)
			end)
		end)

		afterEach(function()
			muteChangedConnection:Disconnect()
			if readinessConnection then
				readinessConnection:Disconnect()
				readinessConnection = nil
			end
			VoiceChatServiceStub.publishPaused = previousPublishPaused
		end)

		it("re-applies a mute that the engine reports as unmuted after a rejoin", function()
			VoiceChatServiceManager:ToggleMic("test")
			expect(VoiceChatServiceManager.localMuted).toBe(true)
			waitForEvents()
			table.clear(sentValues)
			table.clear(muteChangedValues)

			leaveAndRejoin()

			expect(VoiceChatServiceManager.localMuted).toBe(true)
			expect(device.Active).toBe(false)
			expect(sentValues[#sentValues]).toBe(false)
			expect(table.find(sentValues, true)).toBeNil()
			expect(muteChangedValues).toEqual({ true })
		end)

		it("re-applies an automated mute that was active before a rejoin", function()
			VoiceChatServiceManager:ToggleMic("AudioFocusManagement - UGC deafenAll")
			expect(VoiceChatServiceManager.localMuted).toBe(true)
			waitForEvents()
			table.clear(muteChangedValues)

			leaveAndRejoin()

			expect(VoiceChatServiceManager.localMuted).toBe(true)
			expect(device.Active).toBe(false)
			expect(sentValues[#sentValues]).toBe(false)
			expect(muteChangedValues).toEqual({ true })
		end)

		it("resumes unmuted after a rejoin when the mic was unmuted", function()
			leaveAndRejoin()

			expect(VoiceChatServiceManager.localMuted).toBe(false)
			expect(device.Active).toBe(true)
			expect(sentValues[#sentValues]).toBe(true)
		end)

		it("resumes unmuted after a rejoin when the mic was unmuted again before it", function()
			VoiceChatServiceManager:ToggleMic("test")
			VoiceChatServiceManager:ToggleMic("test")

			leaveAndRejoin()

			expect(VoiceChatServiceManager.localMuted).toBe(false)
			expect(device.Active).toBe(true)
			expect(sentValues[#sentValues]).toBe(true)
		end)
	end)
end

describe("VoiceChatServiceManager voice rewarm Grafana metrics", function()
	-- The allOn sweep can't force the metrics flag off, so that half only runs in the default sweep.
	local metricsStates = if game:GetFastFlag("VoiceRewarmGrafanaMetricsV2") then { true } else { false, true }
	for _, metricsEnabled in metricsStates do
		describe("WHEN VoiceRewarmGrafanaMetricsV2 is " .. tostring(metricsEnabled), function()
			local context = setUpFreshRewarmManager({
				ShowJoinVoiceWhenDisconnectedV3 = true,
				VoiceRewarmTelemetryV2 = true,
				VoiceRewarmGrafanaMetricsV2 = metricsEnabled,
				EnableVoiceRewarmReArmV2 = true,
			})

			if metricsEnabled then
				it("SHOULD build Analytics that implements the rewarm counters", function()
					context.createManager(nil)

					expect(context.realAnalytics.reportVoiceRewarmShown).toEqual(expect.any("function"))
					expect(context.realAnalytics.reportVoiceRewarmClicked).toEqual(expect.any("function"))
				end)

				it("SHOULD NOT report the rewarm as shown from the ShouldShowJoinVoice predicate", function()
					local manager = context.createManager(nil)

					expect(manager:ShouldShowJoinVoice()).toBe(true)

					expect(manager.Analytics.reportVoiceRewarmShown).never.toHaveBeenCalled()
				end)

				it("SHOULD report the rewarm as shown once per session", function()
					local manager = context.createManager(nil)
					manager:ShouldShowJoinVoice()

					manager:reportVoiceRewarmShown()
					manager:reportVoiceRewarmShown()

					expect(manager.Analytics.reportVoiceRewarmShown).toHaveBeenCalledTimes(1)
					expect(manager.Analytics.reportVoiceRewarmShown).toHaveBeenCalledWith(manager.Analytics, false)
				end)

				it("SHOULD mark the shown rewarm as rearmed WHEN the user had already consumed one", function()
					local manager = context.createManager("true")
					game:SetFastIntForTesting("VoiceRewarmReArmCount", 1)
					manager:ShouldShowJoinVoice()

					manager:reportVoiceRewarmShown()

					expect(manager.Analytics.reportVoiceRewarmShown).toHaveBeenCalledWith(manager.Analytics, true)
				end)

				it("SHOULD NOT report the rewarm as shown WHEN the join voice button is not the rewarm", function()
					local manager = context.createManager("true")
					manager:ShouldShowJoinVoice()

					manager:reportVoiceRewarmShown()

					expect(manager.Analytics.reportVoiceRewarmShown).never.toHaveBeenCalled()
				end)

				it("SHOULD report a rewarm click with the pre-click rearmed state", function()
					local manager = context.createManager("true")
					game:SetFastIntForTesting("VoiceRewarmReArmCount", 1)
					manager:ShouldShowJoinVoice()

					context.joinVoiceWithNoOtherBranches()

					expect(manager.Analytics.reportVoiceRewarmClicked).toHaveBeenCalledTimes(1)
					expect(manager.Analytics.reportVoiceRewarmClicked).toHaveBeenCalledWith(
						manager.Analytics,
						true,
						nil
					)
				end)

				it("SHOULD NOT report a rewarm click WHEN the join voice button was not the rewarm", function()
					local manager = context.createManager(nil)

					context.joinVoiceWithNoOtherBranches()

					expect(manager.Analytics.reportVoiceRewarmClicked).never.toHaveBeenCalled()
				end)
			else
				it("SHOULD NOT report a rewarm click", function()
					local manager = context.createManager(nil)

					manager:ShouldShowJoinVoice()
					context.joinVoiceWithNoOtherBranches()

					expect(manager.Analytics.reportVoiceRewarmClicked).never.toHaveBeenCalled()
				end)
			end
		end)
	end
end)

describe("VoiceChatServiceManager connect and disconnect Grafana metrics", function()
	-- The allOn sweep can't force the metrics flag off, so that half only runs in the default sweep.
	local metricsStates = if game:GetFastFlag("VoiceConnectDisconnectGrafanaMetrics") then { true } else { false, true }
	for _, metricsEnabled in metricsStates do
		describe("WHEN VoiceConnectDisconnectGrafanaMetrics is " .. tostring(metricsEnabled), function()
			local context = setUpFreshRewarmManager({
				VoiceConnectDisconnectGrafanaMetrics = metricsEnabled,
			})
			local VoiceChatState = (Enum :: any).VoiceChatState

			if metricsEnabled then
				it("SHOULD count an AUTO_CONNECT connect WHEN voice joins without a user join", function()
					local manager = context.createManager(nil)

					manager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Joining, VoiceChatState.Joined)

					expect(manager.Analytics.reportVoiceConnected).toHaveBeenCalledTimes(1)
					expect(manager.Analytics.reportVoiceConnected).toHaveBeenCalledWith(
						manager.Analytics,
						"AUTO_CONNECT"
					)
				end)

				it("SHOULD label the connect with the pending source WHEN a user join completes", function()
					local manager = context.createManager(nil)
					manager.IsSeamlessVoice = stub(false)
					manager.pendingConnectionSource = VoiceChatConstants.VOICE_CONNECTION_SOURCE.SETTINGS_TOGGLE_ON
					manager.attemptVoiceRejoin:Fire()
					waitForEvents()

					manager.coreVoiceManager:emit("OnVoiceJoin")

					expect(manager.Analytics.reportVoiceConnected).toHaveBeenCalledWith(
						manager.Analytics,
						"SETTINGS_TOGGLE_ON"
					)
				end)

				it("SHOULD count a USER_DISCONNECT disconnect WHEN the user left voice", function()
					local manager = context.createManager(nil)
					manager.pendingDisconnectReason = VoiceChatConstants.VOICE_DISCONNECT_REASON.USER_DISCONNECT

					manager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Joined, VoiceChatState.Ended)

					expect(manager.Analytics.reportVoiceDisconnected).toHaveBeenCalledTimes(1)
					expect(manager.Analytics.reportVoiceDisconnected).toHaveBeenCalledWith(
						manager.Analytics,
						"USER_DISCONNECT"
					)
				end)

				it("SHOULD count a SYSTEM disconnect WHEN voice ended without a user or moderation reason", function()
					local manager = context.createManager(nil)

					manager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Joined, VoiceChatState.Ended)

					expect(manager.Analytics.reportVoiceDisconnected).toHaveBeenCalledWith(manager.Analytics, "SYSTEM")
				end)
			else
				it("SHOULD NOT count connects or disconnects", function()
					local manager = context.createManager(nil)

					manager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Joining, VoiceChatState.Joined)
					manager.coreVoiceManager:emit("OnStateChanged", VoiceChatState.Joined, VoiceChatState.Ended)

					expect(manager.Analytics.reportVoiceConnected).never.toHaveBeenCalled()
					expect(manager.Analytics.reportVoiceDisconnected).never.toHaveBeenCalled()
				end)
			end
		end)
	end
end)

describe("VoiceChatServiceManager Join intent through the age check", function()
	-- The allOn sweep can't force the flag off, so that half only runs in the default sweep.
	local flagStates = if game:GetFastFlag("AgeCheckJoinIntentUnmutes") then { true } else { false, true }
	for _, flagEnabled in flagStates do
		describe("WHEN AgeCheckJoinIntentUnmutes is " .. tostring(flagEnabled), function()
			local context = setUpFreshRewarmManager({
				AgeCheckJoinIntentUnmutes = flagEnabled,
			})

			-- Without a mic manager (FFlagCoreMicManagerRefactor off), the unmute falls back to ToggleMic.
			local function createJoiningManager(fromAgeCheck: boolean, muted: boolean, hasMicManager: boolean?)
				local manager = context.createManager(nil)
				manager.IsSeamlessVoice = stub(false)
				manager.coreVoiceManager._ageCheckJoinIntentPending = fromAgeCheck
				manager.coreVoiceManager.localMuted = muted
				manager.ToggleMic = jest.fn()
				local micManager = if hasMicManager then { SetMicActive = jest.fn() } else nil
				manager.GetMicManager = stub(micManager)
				return manager, micManager
			end

			local function createManagerEndingAgeCheckWithoutVoice(shouldShowJoinVoice: boolean, consumerCount: number)
				local manager = context.createManager(nil)
				manager.ShouldShowJoinVoice = stub(shouldShowJoinVoice)
				local micManager = {
					GetConsumerCount = stub(consumerCount),
					SetMicActiveForAllConsumers = jest.fn(),
				}
				manager.GetMicManager = stub(micManager)
				local joinHidden = jest.fn()
				local connection = if manager.ageCheckEndedWithoutVoice
					then manager.ageCheckEndedWithoutVoice.Event:Connect(function()
						joinHidden()
					end)
					else nil
				manager.coreVoiceManager.hasOptedToJoinVoiceOnAgeVerification = true
				manager.coreVoiceManager:emit("OnAgeCheckCompletedWithoutVoice")
				waitForEvents()
				if connection then
					connection:Disconnect()
				end
				return micManager, joinHidden, manager
			end

			if flagEnabled then
				it("SHOULD unmute through the mic manager WHEN voice joins after a Join age check", function()
					local manager, micManager = createJoiningManager(true, true, true)

					manager.coreVoiceManager:emit("OnVoiceJoin")

					expect(micManager.SetMicActive).toHaveBeenCalledTimes(1)
					expect(micManager.SetMicActive).toHaveBeenCalledWith(micManager, true)
					expect(manager.ToggleMic).never.toHaveBeenCalled()
					expect(manager.coreVoiceManager:ConsumeAgeCheckJoinIntent()).toBe(false)
				end)

				it("SHOULD unmute with ToggleMic WHEN there's no mic manager", function()
					local manager = createJoiningManager(true, true)

					manager.coreVoiceManager:emit("OnVoiceJoin")

					expect(manager.ToggleMic).toHaveBeenCalledTimes(1)
					expect(manager.coreVoiceManager:ConsumeAgeCheckJoinIntent()).toBe(false)
				end)

				for _, hasMicManager in { false, true } do
					local suffix = if hasMicManager then " with a mic manager" else " without a mic manager"

					it("SHOULD stay muted WHEN voice joins without an age check started from Join" .. suffix, function()
						local manager, micManager = createJoiningManager(false, true, hasMicManager)

						manager.coreVoiceManager:emit("OnVoiceJoin")

						expect(manager.ToggleMic).never.toHaveBeenCalled()
						if micManager then
							expect(micManager.SetMicActive).never.toHaveBeenCalled()
						end
					end)

					it("SHOULD leave the unmute to the Join route WHEN entering from JOIN_VOICE" .. suffix, function()
						local manager, micManager = createJoiningManager(true, true, hasMicManager)
						manager.inExpUpsellEntrypoint = VoiceChatConstants.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE

						manager.coreVoiceManager:emit("OnVoiceJoin")

						expect(manager.ToggleMic).never.toHaveBeenCalled()
						if micManager then
							expect(micManager.SetMicActive).never.toHaveBeenCalled()
						end
						expect(manager.coreVoiceManager:ConsumeAgeCheckJoinIntent()).toBe(false)
					end)
				end

				it("SHOULD NOT toggle the mic WHEN voice joins already unmuted without a mic manager", function()
					local manager = createJoiningManager(true, false)

					manager.coreVoiceManager:emit("OnVoiceJoin")

					expect(manager.ToggleMic).never.toHaveBeenCalled()
				end)

				it("SHOULD hide Join and turn the mic on WHEN the age check ends without voice", function()
					local micManager, joinHidden = createManagerEndingAgeCheckWithoutVoice(false, 1)

					expect(joinHidden).toHaveBeenCalledTimes(1)
					expect(micManager.SetMicActiveForAllConsumers).toHaveBeenCalledWith(
						micManager,
						true,
						"AgeCheckJoinIntent"
					)
				end)

				it("SHOULD hide Join without turning the mic on WHEN there's no mic consumer", function()
					local micManager, joinHidden = createManagerEndingAgeCheckWithoutVoice(false, 0)

					expect(joinHidden).toHaveBeenCalledTimes(1)
					expect(micManager.SetMicActiveForAllConsumers).never.toHaveBeenCalled()
				end)

				it("SHOULD keep Join and the Join click WHEN the user can still retry the age check", function()
					local micManager, joinHidden, manager = createManagerEndingAgeCheckWithoutVoice(true, 1)

					expect(joinHidden).never.toHaveBeenCalled()
					expect(micManager.SetMicActiveForAllConsumers).never.toHaveBeenCalled()
					expect(manager.coreVoiceManager.hasOptedToJoinVoiceOnAgeVerification).toBe(true)
				end)

				it("SHOULD use up the Join click WHEN the age check ends without voice", function()
					local _, _, manager = createManagerEndingAgeCheckWithoutVoice(false, 1)

					expect(manager.coreVoiceManager.hasOptedToJoinVoiceOnAgeVerification).toBe(false)
				end)
			else
				for _, hasMicManager in { false, true } do
					local suffix = if hasMicManager then " with a mic manager" else " without a mic manager"

					it("SHOULD stay muted WHEN voice joins after an age check started from Join" .. suffix, function()
						local manager, micManager = createJoiningManager(true, true, hasMicManager)

						manager.coreVoiceManager:emit("OnVoiceJoin")

						expect(manager.ToggleMic).never.toHaveBeenCalled()
						if micManager then
							expect(micManager.SetMicActive).never.toHaveBeenCalled()
						end
					end)
				end

				it("SHOULD keep Join and the mic WHEN the age check ends without voice", function()
					local micManager, _, manager = createManagerEndingAgeCheckWithoutVoice(false, 1)

					expect(manager.ageCheckEndedWithoutVoice).toBeNil()
					expect(micManager.SetMicActiveForAllConsumers).never.toHaveBeenCalled()
				end)
			end
		end)
	end
end)

describe("VoiceChatServiceManager settings voice toggle", function()
	local context = setUpFreshRewarmManager({})
	local VoiceChatState = (Enum :: any).VoiceChatState
	local VOICE_CONNECTION_SOURCE = VoiceChatConstants.VOICE_CONNECTION_SOURCE
	local VOICE_DISCONNECT_REASON = VoiceChatConstants.VOICE_DISCONNECT_REASON

	-- Records the pending connection source/disconnect reason at the moment JoinVoice or Leave runs, since both are
	-- consumed (cleared) by the analytics those calls trigger.
	local function createToggleManager(voiceState)
		local manager = context.createManager(nil)
		manager.VoiceChatEnded = context.realVoiceChatEnded
		manager.service = if voiceState then { VoiceChatState = voiceState } else nil
		manager.GetConnectDisconnectButtonAnalyticsData = function()
			return 1, 2, "playSessionId", "voiceSessionId"
		end
		local calls = {}
		manager.JoinVoice = jest.fn(function(self)
			calls.joinSource = self.pendingConnectionSource
		end)
		manager.Leave = jest.fn(function(self)
			calls.leaveReason = self.pendingDisconnectReason
		end)
		return manager, calls
	end

	afterEach(function()
		context.manager.pendingConnectionSource = nil
		context.manager.pendingDisconnectReason = nil
	end)

	describe("WHEN asked to connect", function()
		for _, stateName in { "Joined", "Joining", "JoiningRetry" } do
			it("SHOULD NOT join or report a click WHEN voice is " .. stateName, function()
				local manager = createToggleManager(VoiceChatState[stateName])

				manager:UserToggleVoice(true)

				expect(manager.JoinVoice).never.toHaveBeenCalled()
				expect(manager.Analytics.reportJoinVoiceButtonEventWithVoiceSessionId).never.toHaveBeenCalled()
			end)
		end

		for _, stateName in { "Ended", "Idle", "Failed", "Leaving" } do
			it("SHOULD join with the settings toggle source WHEN voice is " .. stateName, function()
				local manager, calls = createToggleManager(VoiceChatState[stateName])

				manager:UserToggleVoice(true)

				expect(manager.JoinVoice).toHaveBeenCalledTimes(1)
				expect(calls.joinSource).toBe(VOICE_CONNECTION_SOURCE.SETTINGS_TOGGLE_ON)
			end)
		end

		it("SHOULD join WHEN voice has not been initialized", function()
			local manager = createToggleManager(nil)

			manager:UserToggleVoice(true)

			expect(manager.JoinVoice).toHaveBeenCalledTimes(1)
		end)

		it("SHOULD report the settings toggle click WHEN it joins", function()
			local manager = createToggleManager(VoiceChatState.Ended)

			manager:UserToggleVoice(true)

			expect(manager.Analytics.reportJoinVoiceButtonEventWithVoiceSessionId).toHaveBeenCalledTimes(1)
			expect(manager.Analytics.reportJoinVoiceButtonEventWithVoiceSessionId.mock.calls[1][2]).toBe("clicked")
		end)
	end)

	describe("WHEN asked to disconnect", function()
		for _, stateName in { "Ended", "Failed" } do
			it("SHOULD NOT leave or report a click WHEN voice is " .. stateName, function()
				local manager = createToggleManager(VoiceChatState[stateName])

				manager:UserToggleVoice(false)

				expect(manager.Leave).never.toHaveBeenCalled()
				expect(manager.Analytics.reportJoinVoiceButtonEventWithVoiceSessionId).never.toHaveBeenCalled()
			end)
		end

		it("SHOULD NOT leave WHEN voice has not been initialized", function()
			local manager = createToggleManager(nil)

			manager:UserToggleVoice(false)

			expect(manager.Leave).never.toHaveBeenCalled()
		end)

		for _, stateName in { "Joined", "Joining", "JoiningRetry", "Leaving" } do
			it("SHOULD leave as a settings toggle user disconnect WHEN voice is " .. stateName, function()
				local manager, calls = createToggleManager(VoiceChatState[stateName])

				manager:UserToggleVoice(false)

				expect(manager.Leave).toHaveBeenCalledTimes(1)
				expect(calls.leaveReason).toBe(VOICE_DISCONNECT_REASON.USER_DISCONNECT)
			end)
		end

		it("SHOULD report the settings toggle click WHEN it leaves", function()
			local manager = createToggleManager(VoiceChatState.Joined)

			manager:UserToggleVoice(false)

			expect(manager.Analytics.reportJoinVoiceButtonEventWithVoiceSessionId).toHaveBeenCalledTimes(1)
			expect(manager.Analytics.reportJoinVoiceButtonEventWithVoiceSessionId.mock.calls[1][2]).toBe("clicked")
		end)
	end)

	describe("GetVoiceToggleDisplayState", function()
		it("SHOULD show Connected WHEN voice is Joined", function()
			local manager = createToggleManager(VoiceChatState.Joined)

			expect(manager:GetVoiceToggleDisplayState()).toBe("Connected")
		end)

		for _, stateName in { "Ended", "Failed", "Idle" } do
			it("SHOULD show Disconnected WHEN voice is " .. stateName, function()
				local manager = createToggleManager(VoiceChatState[stateName])

				expect(manager:GetVoiceToggleDisplayState()).toBe("Disconnected")
			end)
		end

		it("SHOULD show Disconnected WHEN voice has not been initialized", function()
			local manager = createToggleManager(nil)

			expect(manager:GetVoiceToggleDisplayState()).toBe("Disconnected")
		end)

		for _, stateName in { "Joining", "JoiningRetry", "Leaving" } do
			it("SHOULD leave the toggle as it is WHEN voice is " .. stateName, function()
				local manager = createToggleManager(VoiceChatState[stateName])

				expect(manager:GetVoiceToggleDisplayState()).toBeNil()
			end)
		end

		-- The engine fires StateChanged before updating VoiceChatState, so handlers pass the new state.
		it("SHOULD use the passed state over the stale live state", function()
			local manager = createToggleManager(VoiceChatState.Ended)

			expect(manager:GetVoiceToggleDisplayState(VoiceChatState.Joined)).toBe("Connected")
		end)
	end)
end)

describe("VoiceChatServiceManager settings voice toggle disconnect from Idle", function()
	-- The allOn sweep can't force the flag off, so that half only runs in the default sweep.
	local idleStates = if game:GetFastFlag("VoiceEndedCheckDisregardIdleState") then { true } else { false, true }
	for _, disregardIdle in idleStates do
		describe("WHEN VoiceEndedCheckDisregardIdleState is " .. tostring(disregardIdle), function()
			local context = setUpFreshRewarmManager({
				VoiceEndedCheckDisregardIdleState = disregardIdle,
			})
			local VoiceChatState = (Enum :: any).VoiceChatState

			afterEach(function()
				context.manager.pendingDisconnectReason = nil
			end)

			if disregardIdle then
				it("SHOULD leave so the disconnected preference is saved WHEN voice is Idle", function()
					local manager = context.createManager(nil)
					manager.VoiceChatEnded = context.realVoiceChatEnded
					manager.service = { VoiceChatState = VoiceChatState.Idle }
					manager.GetConnectDisconnectButtonAnalyticsData = function()
						return 1, 2, "playSessionId", "voiceSessionId"
					end
					manager.Leave = jest.fn()

					manager:UserToggleVoice(false)

					expect(manager.Leave).toHaveBeenCalledTimes(1)
				end)
			else
				it("SHOULD NOT leave WHEN voice is Idle", function()
					local manager = context.createManager(nil)
					manager.VoiceChatEnded = context.realVoiceChatEnded
					manager.service = { VoiceChatState = VoiceChatState.Idle }
					manager.Leave = jest.fn()

					manager:UserToggleVoice(false)

					expect(manager.Leave).never.toHaveBeenCalled()
				end)
			end
		end)
	end
end)
