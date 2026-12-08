--!nonstrict

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local AnalyticsService = game:GetService("RbxAnalyticsService")
local Cryo = require(CorePackages.Packages.Cryo)
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local LoggingProtocol = require(CorePackages.Workspace.Packages.LoggingProtocol)
local defaultLoggingProtocol = LoggingProtocol.default
local EventStreamReporter = require(CorePackages.Workspace.Packages.TelemetryService).EventStreamReporter
local FFlagAXEnableInspectAndBuyVersionAnalytics =
	require(script.Parent.Parent.Flags.FFlagAXEnableInspectAndBuyVersionAnalytics)
local UnifiedEventLogEnums = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).UnifiedEventLogEnums
local UnifiedLoggingSurface =
	require(CorePackages.Workspace.Packages.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local UnifiedEventLogConstants =
	require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).UnifiedEventLogConstants
local ItemTypeEnum = require(CorePackages.Workspace.Packages.AvatarExperienceModel).Enums.ItemTypeEnum
local TIMED_OPTION_BY_DAYS =
	require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Constants.TIMED_OPTION_BY_DAYS
local AXUnifiedEventFilter = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).AXUnifiedEventFilter
local UnifiedEventCounterAggregator =
	require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).UnifiedEventCounterAggregator
local FFlagAXUnifiedEventCounters =
	require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads =
	require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local FFlagAXUnifiedEventJourneySession =
	require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXUnifiedEventJourneySession
local JourneySession = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Lib.JourneySession
local getMarketplaceUnifiedItemType =
	require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Utils.getMarketplaceUnifiedItemType
local getMarketplaceUnifiedAssetType =
	require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Utils.getMarketplaceUnifiedAssetType
local getMarketplaceUnifiedBundleType =
	require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Utils.getMarketplaceUnifiedBundleType

export type PurchaseOptions = {
	itemSubType: string?,
	timedOptionDays: number?,
	price: number?,
}

local MarketplaceEventSenderAPI = {
	SEND_EVENT_DEFERRED = 0,
	SEND_EVENT_IMMEDIATELY = 1,
	SEND_ROBLOX_TELEMETRY_EVENT = 2,
}

local Analytics = {}

Analytics.__index = Analytics
Analytics.__tostring = function()
	return "Service(Analytics)"
end

local INSPECT_TAG = "inspectAndBuy"

function Analytics.new(inspecteeUid, ctx, version: number?)
	local service = {}

	setmetatable(service, Analytics)

	service.eventStream = EventStreamReporter.new(defaultLoggingProtocol)

	service.pid = tostring(game.PlaceId)
	service.uid = tostring(Players.LocalPlayer.UserId)
	service.feature = "inspectAndBuy"
	service.inspecteeUid = inspecteeUid
	service.ctx = ctx
	service.version = if FFlagAXEnableInspectAndBuyVersionAnalytics then version else nil

	function service.reportOpenInspectMenu()
		local eventName = "inspectUser"
		local additionalFields = {}

		service:report(eventName, additionalFields)
	end

	function service.reportTryOnButtonClicked(itemType, itemID)
		local eventName = "tryItem"
		local additionalFields = {
			itemType = itemType,
			itemID = itemID,
		}

		service:report(eventName, additionalFields)
	end

	function service.reportFavoriteItem(itemType, itemID, favorite, success, failureReason, favoriteCount)
		local eventName = "favoriteItem"
		local additionalFields = {
			itemType = itemType,
			itemID = itemID,
			favorite = favorite,
			success = success,
			failureReason = failureReason,
			favoriteCount = favoriteCount,
		}

		service:report(eventName, additionalFields)
	end

	function service.reportPurchaseAttempt(itemType, itemID)
		local eventName = "purchaseAttemptItem"
		local additionalFields = {
			itemType = itemType,
			itemID = itemID,
		}

		service:report(eventName, additionalFields)
	end

	function service.reportPurchaseAttemptUnifiedEvent(itemType, itemID, options: PurchaseOptions)
		service:reportUnifiedEvent({
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT,
			itemId = if FFlagAXUnifiedEventStrictPayloads and itemID ~= nil then tostring(itemID) else itemID,
			itemType = if FFlagAXUnifiedEventStrictPayloads then getMarketplaceUnifiedItemType(itemType) else itemType,
			organicTimedOption = if options.timedOptionDays ~= nil
				then TIMED_OPTION_BY_DAYS[options.timedOptionDays]
				else nil,
			assetType = if itemType == ItemTypeEnum.Asset
				then (if FFlagAXUnifiedEventStrictPayloads
					then getMarketplaceUnifiedAssetType(options.itemSubType)
					else options.itemSubType)
				else nil,
			bundleType = if itemType == ItemTypeEnum.Bundle
				then (if FFlagAXUnifiedEventStrictPayloads
					then getMarketplaceUnifiedBundleType(options.itemSubType)
					else options.itemSubType)
				else nil,
			organicItemPrice = options.price or 0,
		})

		-- send old event as well for backwards compatibility
		local eventName = "purchaseAttemptItem"
		local additionalFields = {
			itemType = itemType,
			itemID = itemID,
		}
		service:report(eventName, additionalFields)
	end

	function service.reportPurchaseSuccessUnifiedEvent(itemType, itemID, options: PurchaseOptions)
		service:reportUnifiedEvent({
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_SUCCESS,
			itemId = if FFlagAXUnifiedEventStrictPayloads and itemID ~= nil then tostring(itemID) else itemID,
			itemType = if FFlagAXUnifiedEventStrictPayloads then getMarketplaceUnifiedItemType(itemType) else itemType,
			organicTimedOption = if options.timedOptionDays ~= nil
				then TIMED_OPTION_BY_DAYS[options.timedOptionDays]
				else nil,
			assetType = if itemType == ItemTypeEnum.Asset
				then (if FFlagAXUnifiedEventStrictPayloads
					then getMarketplaceUnifiedAssetType(options.itemSubType)
					else options.itemSubType)
				else nil,
			bundleType = if itemType == ItemTypeEnum.Bundle
				then (if FFlagAXUnifiedEventStrictPayloads
					then getMarketplaceUnifiedBundleType(options.itemSubType)
					else options.itemSubType)
				else nil,
			organicItemPrice = options.price or 0,
		})

		-- send old event as well for backwards compatibility
		local eventName = "purchaseSuccessItem"
		local additionalFields = {
			itemType = itemType,
			itemID = itemID,
		}
		service:report(eventName, additionalFields)
	end

	function service.reportPurchaseSuccess(itemType, itemID)
		local eventName = "purchaseSuccessItem"
		local additionalFields = {
			itemType = itemType,
			itemID = itemID,
		}

		service:report(eventName, additionalFields)
	end

	--[[
		itemType: Bundle/Asset
		itemID: BundleId/AssetId
	]]
	function service.reportItemDetailPageOpened(itemType, itemID)
		local eventName = "itemDetailView"
		local additionalFields = {
			itemType = itemType,
			itemID = itemID,
		}

		service:report(eventName, additionalFields)
	end

	local function getPlatformString()
		local platform = UserInputService:GetPlatform()
		local platformStr = "Unknown"

		if platform == Enum.Platform.Windows then
			platformStr = "Windows"
		elseif platform == Enum.Platform.OSX then
			platformStr = "OSX"
		elseif platform == Enum.Platform.IOS then
			platformStr = "IOS"
		elseif platform == Enum.Platform.Android then
			local useragent = HttpService:GetUserAgent()
			if string.find(useragent, "AmazonAppStore") then
				platformStr = "Amazon"
			else
				platformStr = "Android"
			end
			if string.find(useragent, "OculusQuest3Store") then
				platformStr = "Quest"
			end
		elseif platform == Enum.Platform.XBoxOne or platform == Enum.Platform.XBox360 then
			platformStr = "XBox"
		elseif platform == Enum.Platform.UWP then
			platformStr = "UWP"
		elseif platform == Enum.Platform.PS4 or platform == Enum.Platform.PS3 or platform == Enum.Platform.PS5 then
			platformStr = "PlayStation"
		end

		return platformStr
	end

	service.platformStr = getPlatformString()

	function service.sendCounter(eventName)
		if RunService:IsStudio() then
			return
		end
		local counterName = INSPECT_TAG .. "_" .. service.platformStr .. "_" .. eventName

		AnalyticsService:ReportCounter(counterName)
	end

	return service
end

function Analytics:report(eventName, additionalFields)
	local requiredFields = {
		pid = self.pid,
		uid = self.uid,
		inspecteeUid = self.inspecteeUid,
		feature = INSPECT_TAG,
		event_sender_api = MarketplaceEventSenderAPI.SEND_ROBLOX_TELEMETRY_EVENT,
		inspectAndBuyVersion = if FFlagAXEnableInspectAndBuyVersionAnalytics then self.version else nil,
	}

	local fields = Cryo.Dictionary.join(requiredFields, additionalFields)
	self.eventStream:sendTelemetryEvent(self.ctx, eventName, fields)
end

function Analytics:reportUnifiedEvent(additionalFields)
	local defaultFields = {
		surface = UnifiedLoggingSurface.IN_EXPERIENCE_INSPECT_BUY,
	}

	local fields = Cryo.Dictionary.join(
		defaultFields,
		additionalFields,
		if FFlagAXUnifiedEventJourneySession then { journeySessionId = JourneySession.get() } else {}
	)

	if FFlagAXUnifiedEventCounters then
		UnifiedEventCounterAggregator.record(fields, AXUnifiedEventFilter.filter(fields, { skipReporting = true }))
	end

	self.eventStream:sendTelemetryEvent(self.ctx, UnifiedEventLogConstants.EVENT_NAME, fields)
end

return Analytics
