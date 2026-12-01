local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local ChromeService = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local ConnectIcon = require(script.Parent.ConnectIcon)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local ChromeIntegrationUtils = require(Chrome.Integrations.ChromeIntegrationUtils)
local LocalStore = require(Chrome.ChromeShared.Service.LocalStore)

local MappedSignal = ChromeUtils.MappedSignal

local GetFStringConnectTooltipLocalStorageKey = require(Chrome.Flags.GetFStringConnectTooltipLocalStorageKey)

local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local Symbol = require(CorePackages.Workspace.Packages.AppCommonLib).Symbol

local ChromeFocusUtils = require(CorePackages.Workspace.Packages.Chrome).FocusUtils
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)

local ChromePackage = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromePackage.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromePackage.Enums.SideSheetPlacement

local FFlagAppChatInExpUseUnibarNotification = game:DefineFastFlag("AppChatInExpUseUnibarNotification", false)

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local FFlagAppChatDistinctUnibarEntryPoint = SharedFlags.FFlagAppChatDistinctUnibarEntryPoint
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local ChatEntryPointNames = require(CorePackages.Workspace.Packages.SocialCommon).Enums.ChatEntryPointNames

local connectVisibilitySignal = MappedSignal.new(InExperienceAppChatModal.default.visibilitySignal.Event, function()
	return InExperienceAppChatModal:getVisible()
end)

return function(id: string, initialAvailability: number)
	-- only enable squad (a.k.a. party) indicator for the unibar icon, other variants, like dropdown icon, won't need it
	local isSquadIndicatorEnabled = id == "connect_unibar" and GetFFlagIsSquadEnabled()

	-- connect_unibar is the unibar chat entry point in the rename-off arm; attribute
	-- its opens to the unibar rather than the shared dropdown fallback.
	local unibarEntryPoint = if FFlagAppChatDistinctUnibarEntryPoint and id == "connect_unibar"
		then ChatEntryPointNames.ChromeUnibar
		else nil
	local integration = ChromeService:register({
		id = id,
		sideSheetPlacement = if id == "connect_unibar" then SideSheetPlacement.Unibar else SideSheetPlacement.BelowFold,
		sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu
			then SideSheetOpenBehavior.WindowBesideSheet
			else nil,
		label = if UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology()
			then "Feature.Chat.Title.FriendsChat"
			else "Feature.Squads.Label.Party",
		activated = function()
			local claimedBesideSideSheet = FFlagKeepSideSheetOpenBesideMenu
				and InExperienceSideSheet.getWindowShownBesideSideSheet(false)
					== InExperienceSideSheet.Constants.IntegrationIds.ConnectDropdown

			if InExperienceAppChatModal:getVisible() then
				-- The open modal follows the claimed rectangle itself. Hiding it would
				-- release the claim and close the sheet.
				if not claimedBesideSideSheet then
					InExperienceAppChatModal.default:setVisible(false)
				end
			else
				local function openFriendsChat()
					local inputModeStore = Responsive.GetInputModeStore(false)
					if inputModeStore.getLastInputType(false) == Responsive.Input.Directional then
						ChromeFocusUtils.FocusOffChrome()
					end
					InExperienceAppChatModal.default:setVisible(true, unibarEntryPoint)
				end

				-- The side sheet row already claimed the spot and dismisses the menu itself.
				-- Dismissing the menu here would close the sheet before the chat can take its place.
				if claimedBesideSideSheet then
					openFriendsChat()
				else
					ChromeIntegrationUtils.dismissRobloxMenuAndRun(openFriendsChat)
				end
			end
			LocalStore.storeForLocalPlayer(GetFStringConnectTooltipLocalStorageKey(), true)
		end,
		isActivated = connectVisibilitySignal,
		components = {
			Icon = function(props)
				return React.createElement(ConnectIcon, {
					integrationId = id,
					isIconVisible = props.visible,
					shouldShowCustomBadge = not FFlagAppChatInExpUseUnibarNotification,
					isSquadIndicatorEnabled = isSquadIndicatorEnabled,
				})
			end,
		},
		initialAvailability = initialAvailability,
	})

	-- Note: this logic won't be used until AppChat unread count is accurate enough
	if FFlagAppChatInExpUseUnibarNotification then
		if isSquadIndicatorEnabled then
			local function updateNotificationBadge(newCount: number, hasCurrentSquad: boolean)
				-- The squad presence dot is prioritized over the unread count.
				if newCount == 0 or hasCurrentSquad then
					integration.notification:clear()
				else
					integration.notification:fireCount(newCount)
				end
			end

			InExperienceAppChatModal.default.currentSquadIdSignal.Event:Connect(function(currentSquadId)
				updateNotificationBadge(InExperienceAppChatModal.default.unreadCount, currentSquadId ~= "")
			end)

			InExperienceAppChatModal.default.unreadCountSignal.Event:Connect(function(newUnreadCount)
				updateNotificationBadge(newUnreadCount, InExperienceAppChatModal.default.currentSquadId ~= "")
			end)

			updateNotificationBadge(
				InExperienceAppChatModal.default.unreadCount,
				InExperienceAppChatModal.default.currentSquadId ~= ""
			)
		else
			local function updateUnreadMessageCount(newCount)
				if newCount == 0 then
					integration.notification:clear()
				else
					integration.notification:fireCount(newCount)
				end
			end

			InExperienceAppChatModal.default.unreadCountSignal.Event:Connect(function(newUnreadCount)
				updateUnreadMessageCount(newUnreadCount)
			end)

			updateUnreadMessageCount(InExperienceAppChatModal.default.unreadCount)
		end
	end

	-- Force the cursor to show when the AppChat modal is visible
	local MOUSE_OVERRIDE_KEY = Symbol.named("InExperienceRobloxConnect")
	InExperienceAppChatModal.default.visibilitySignal.Event:Connect(function(visible)
		if visible then
			MouseIconOverrideService.push(MOUSE_OVERRIDE_KEY, Enum.OverrideMouseIconBehavior.ForceShow)
		else
			MouseIconOverrideService.pop(MOUSE_OVERRIDE_KEY)
		end
	end)

	return integration
end
