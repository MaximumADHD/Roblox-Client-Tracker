--[[
  This is the base container for the Inspect and Buy 2.0 pop-up menu. This container also contains all the
  redux-level dependencies that are passed down as callbacks to the ResponsivePanelLayout component.
]]

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local InspectAndBuyFolder = script.Parent.Parent
local React = require(CorePackages.Packages.React)
local AvatarExperienceFlags = require(CorePackages.Workspace.Packages.AvatarExperienceFlags)
local AvatarViewport = require(InspectAndBuyFolder.Components.AvatarViewport)
local AvatarExperienceInspectAndBuy = require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)
local AvatarExperienceTimedOptions = require(CorePackages.Workspace.Packages.AvatarExperienceTimedOptions)
local PopoverFocusRestorationContext = AvatarExperienceTimedOptions.PopoverFocusRestorationContext
local useViewBreakpoints = AvatarExperienceInspectAndBuy.Hooks.useViewBreakpoints
local ResponsivePanelLayout = AvatarExperienceInspectAndBuy.Components.ResponsivePanelLayout
local useResponsivePanelLayoutProps = AvatarExperienceInspectAndBuy.Hooks.useResponsivePanelLayoutProps
local applyTryOnItemToHumanoidDescription = AvatarExperienceInspectAndBuy.Utils.applyTryOnItemToHumanoidDescription
local useInspectAndBuyFocusNavigation = AvatarExperienceInspectAndBuy.Hooks.useInspectAndBuyFocusNavigation
local buildBulkPurchaseAnalyticsPayload = AvatarExperienceInspectAndBuy.Utils.buildBulkPurchaseAnalyticsPayload

local UpdateBulkPuchaseResults = require(InspectAndBuyFolder.Actions.UpdateBulkPuchaseResults)
local GetProductInfo = require(InspectAndBuyFolder.Thunks.GetProductInfo)
local GetFavoriteForAsset = require(InspectAndBuyFolder.Thunks.GetFavoriteForAsset)
local getFavoriteForBundle = require(InspectAndBuyFolder.Thunks.GetFavoriteForBundle)
local CreateFavoriteForAsset = require(InspectAndBuyFolder.Thunks.CreateFavoriteForAsset)
local DeleteFavoriteForAsset = require(InspectAndBuyFolder.Thunks.DeleteFavoriteForAsset)
local CreateFavoriteForBundle = require(InspectAndBuyFolder.Thunks.CreateFavoriteForBundle)
local DeleteFavoriteForBundle = require(InspectAndBuyFolder.Thunks.DeleteFavoriteForBundle)
local PromptPurchase = require(InspectAndBuyFolder.Thunks.PromptPurchase)
local GetItemDetails = require(InspectAndBuyFolder.Thunks.GetItemDetails)
local GetPlusExclusiveItemDetails = require(InspectAndBuyFolder.Thunks.GetPlusExclusiveItemDetails)
local RoactUtils = require(CorePackages.Workspace.Packages.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local AvatarExperienceModel = require(CorePackages.Workspace.Packages.AvatarExperienceModel)
local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
type ItemType = AvatarExperienceModel.ItemType
local OpenOverlay = require(InspectAndBuyFolder.Actions.OpenOverlay)
local OverlayEnum = require(InspectAndBuyFolder.Enums.Overlay)
local Overlay = require(InspectAndBuyFolder.Components.Overlay)

local useUnifiedEventListenerInExperience =
	require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).useUnifiedEventListener.useUnifiedEventListenerInExperience

local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local AvatarBackground = require(CorePackages.Workspace.Packages.DataHydration.AvatarBackground)

local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Modules = CoreGui.RobloxGui.Modules
local Theme = require(Modules.Settings.Theme)
local TopBarConstants = require(Modules.TopBar.Constants)
local tutils = require(CorePackages.Packages.tutils)

type PromptBulkPurchaseFinishedResult = AvatarExperienceInspectAndBuy.PromptBulkPurchaseFinishedResult
type AvatarItem = AvatarExperienceInspectAndBuy.AvatarItem
type TryOnItem = AvatarExperienceInspectAndBuy.TryOnItem
type LocalPlayerModel = AvatarExperienceInspectAndBuy.LocalPlayerModel
type PriceStatus = AvatarExperienceInspectAndBuy.PriceStatus
type AssetInfo = AvatarExperienceInspectAndBuy.AssetInfo
type ItemData = AvatarExperienceInspectAndBuy.ItemData
type InspectAndBuyState = AvatarExperienceInspectAndBuy.InspectAndBuyState

-- this flag controls whether the avatar model rotates when the user is not interacting with it
local FFlagEnableAvatarViewportAutoRotation = game:DefineFastFlag("EnableAvatarViewportAutoRotation", false)
-- this fint controls the zoom of the viewport camera
local FIntViewportCameraFieldOfView = game:DefineFastInt("AXViewportCameraFieldOfView", 68)
local FFlagAXEnableBatchItemDetailsFetchV2 = AvatarExperienceFlags.FFlagAXEnableBatchItemDetailsFetchV2
local FFlagAXEnableInspectAndBuyFocusNavigation = AvatarExperienceFlags.FFlagAXEnableInspectAndBuyFocusNavigation
local FFlagAXInspectAndBuyAvatarBackground = AvatarExperienceFlags.FFlagAXInspectAndBuyAvatarBackground
local FFlagAXIaBPlusExclusiveUpsell = AvatarExperienceFlags.FFlagAXIaBPlusExclusiveUpsell
local RobloxSubscriptionPurchaseApp = require(CorePackages.Workspace.Packages.RobloxSubscriptionPurchaseApp)
local ItemSelectionStoreContext = AvatarExperienceInspectAndBuy.Contexts.ItemSelectionStoreContext
local ItemSelectionStoreProvider = ItemSelectionStoreContext.Provider
local useItemSelectionStore = ItemSelectionStoreContext.useItemSelectionStore

export type InspectAndBuyBaseContainerProps = {
	localPlayerModel: LocalPlayerModel?,
	analytics: any, -- Analytics service instance
	playerId: number?,
}

local getAssetsMap = function(state: InspectAndBuyState)
	return state.assets
end

local getCollectibleResellableInstances = function(state: InspectAndBuyState)
	return state.collectibleResellableInstances
end

local getBundlesMap = function(state: InspectAndBuyState)
	return state.bundles
end

local function useAvatarBackgroundImageUrl(userId: number?): string?
	local getImageUrl = React.useMemo(function()
		local result = if userId ~= nil
			then AvatarBackground.getAvatarBackgroundStore(false).getAndFetchAvatarBackground(userId)
			else nil
		return Signals.createComputed(function(scope)
			local background = result and result.data(scope)
			local assetId = background and background.assetId
			return if assetId then AvatarBackground.getAvatarBackgroundImageUrl(assetId) else nil
		end)
	end, { userId })
	return useSignalState(getImageUrl)
end

--[[
	Plus-exclusive items' purchase status depends on whether the viewer has Roblox Plus, so refetch
	their item details when that changes (e.g. after subscribing from the Get Roblox Plus button).
]]
local function useRefetchPlusExclusiveItemsOnSubscriptionChange(
	assetsMap: { [string]: AssetInfo }?,
	dispatch: (any) -> ()
)
	local hasRobloxSubscription =
		useSignalState(RobloxSubscriptionPurchaseApp.RobloxSubscriptionSignals.get().getHasRobloxSubscription)
	-- The subscription status the Plus-exclusive items were last fetched with. Starts as the status
	-- at mount, since the initial avatar preview fetch already used it.
	local fetchedWithSubscriptionRef = React.useRef(hasRobloxSubscription)

	React.useEffect(function()
		if fetchedWithSubscriptionRef.current == hasRobloxSubscription or assetsMap == nil then
			return
		end
		local plusExclusiveAssetIds = {}
		for assetId, assetInfo in assetsMap do
			if assetInfo.isPlusExclusive then
				table.insert(plusExclusiveAssetIds, assetId)
			end
		end
		fetchedWithSubscriptionRef.current = hasRobloxSubscription
		if #plusExclusiveAssetIds > 0 then
			dispatch(GetPlusExclusiveItemDetails(plusExclusiveAssetIds))
		end
	end, { hasRobloxSubscription, assetsMap, dispatch } :: { unknown })
end

local function InspectAndBuyBaseContainer(props)
	local viewBreakpoints = useViewBreakpoints(TopBarConstants.TopBarHeight)
	local tokens = useTokens()
	local dispatch = useDispatch()

	local itemSelectionStore = useItemSelectionStore()
	local itemDataMap = useSignalState(itemSelectionStore.getItemDataMap)

	local assetsMap = useSelector(getAssetsMap, tutils.deepEqual)
	local collectibleResellableInstances = useSelector(getCollectibleResellableInstances, tutils.deepEqual)
	local bundlesMap = useSelector(getBundlesMap, tutils.deepEqual)

	local avatarBackgroundImageUrl: string? = nil
	if FFlagAXInspectAndBuyAvatarBackground then
		avatarBackgroundImageUrl = useAvatarBackgroundImageUrl(props.playerId)
	end

	if FFlagAXIaBPlusExclusiveUpsell then
		useRefetchPlusExclusiveItemsOnSubscriptionChange(assetsMap, dispatch)
	end

	--[[
		Close and unmount the inspect and buy menu
	]]
	local onInspectMenuClosed = React.useCallback(function()
		GuiService:CloseInspectMenu()
	end, {})

	--[[
		When a bulk purchase is finished, update the bulk purchase results (owndership status)
	]]
	local onBulkPurchaseFinished = React.useCallback(
		function(player, status, result: PromptBulkPurchaseFinishedResult)
			dispatch(UpdateBulkPuchaseResults(result))

			-- refresh the item card price line content (mainly for resale items)
			for _, item in result.Items do
				-- only report purchase success if the item was purchased successfully
				if item.status == Enum.MarketplaceItemPurchaseStatus.Success then
					local isAsset = item.type == Enum.MarketplaceProductType.AvatarAsset
					local itemId = item.id
					local itemAvatarType = if isAsset then Enum.AvatarItemType.Asset else Enum.AvatarItemType.Bundle
					local itemTypeEnum: ItemType = if isAsset then ItemTypeEnum.Asset else ItemTypeEnum.Bundle

					local storedData = itemDataMap[tostring(itemId)]
					local payload = buildBulkPurchaseAnalyticsPayload({
						itemId = tostring(itemId),
						itemType = itemTypeEnum,
						assetsMap = assetsMap,
						bundlesMap = bundlesMap,
						collectibleResellableInstances = collectibleResellableInstances,
						storedData = storedData,
					})
					if payload then
						props.analytics.reportPurchaseSuccessUnifiedEvent(itemTypeEnum, itemId, payload)
					end
					dispatch(GetItemDetails(itemId, itemAvatarType))
				end
			end
		end,
		{
			dispatch,
			assetsMap,
			bundlesMap,
			collectibleResellableInstances,
			itemDataMap,
			props.analytics.reportPurchaseSuccessUnifiedEvent,
		} :: { any }
	)

	--[[
		when item details is opened, we need to call additional APIs to get more information
		1. Economy Product Info
		2. Favorites status for the selected item
		3. Saved versions for item attribution
		   3a. Experience Playability
		   3b. Experience Info
	]]
	local onItemDetailsOpened = React.useCallback(function(item: AvatarItem)
		-- TODO [ACS-5423]: use the performFetchStatus to check if the data is already fetched as a perf improvement

		if item.itemType == ItemTypeEnum.Asset then
			dispatch(GetFavoriteForAsset(item.id))
			dispatch(GetProductInfo(item.id))

			if FFlagAXEnableBatchItemDetailsFetchV2 then
				-- IEC attribution currently only supported for assets.
				dispatch(GetItemDetails(item.id, Enum.AvatarItemType.Asset))
			end
		elseif item.itemType == ItemTypeEnum.Bundle then
			dispatch(getFavoriteForBundle(item.id))
		end
	end, { dispatch })

	--[[
		when the favorite button is clicked, call the appropriate API to toggle the favorite status
	]]
	local onToggleFavorite = React.useCallback(function(item: AvatarItem, isFavorited: boolean)
		if item.itemType == ItemTypeEnum.Asset then
			if isFavorited then
				dispatch(DeleteFavoriteForAsset(item.id))
			else
				dispatch(CreateFavoriteForAsset(item.id))
			end
		elseif item.itemType == ItemTypeEnum.Bundle then
			if isFavorited then
				dispatch(DeleteFavoriteForBundle(item.id))
			else
				dispatch(CreateFavoriteForBundle(item.id))
			end
		end
	end, { dispatch })

	local openAttributionOverlay = React.useCallback(function(experienceInfo)
		dispatch(OpenOverlay(OverlayEnum.AttributionTraversal, experienceInfo))
	end, { dispatch })

	--[[
	Prompts a purchase for a single item.

	NOTE: PromptPurchase Thunk enforces stricter parameter types than its implementation needs. 
	Collectible-related parameters are effectively nullable, so this callback keeps everything as generic types. 
	Otherwise, we would need to assign fake "default" values (e.g. 0 or "") just to satisfy 
	the type checker — a hacky workaround that could be misinterpreted as real data and cause bugs.

	Future action item could be to properly type the PromptPurchase Thunk and all consumers.

	Arguments (type breakdown):
	- itemId (string , required) — ID of the item to purchase
	- itemType (string, required) — "Asset" or "Bundle"
	- collectibleItemId (string, optional)
	- collectibleLowestAvailableResaleProductId (string, optional)
	- collectibleLowestAvailableResaleItemInstanceId (string, optional)
	- collectibleLowestResalePrice (number, optional)
	- isLimited20OrLimitedCollectible (boolean, optional) — true if item is Limited, Limited Unique, or Limited 2.0

	Purchase Flow:
	1. If collectibleLowestAvailableResaleProductId exists AND itemType ≠ "Bundle":
	   → MarketplaceService:PromptCollectiblesPurchase (resale of Limited collectibles)

	2. If itemType = "Bundle":
	   → MarketplaceService:PromptBundlePurchase

	3. If itemType = "Asset":
	   a. If collectibleItemId exists AND item is not Limited/Limited 2.0:
	      → MarketplaceService:PromptPurchase (unlimited collectibles)
	   b. Otherwise:
	      → MarketplaceService:PromptRobloxPurchase (non-collectibles or original Limiteds)
]]

	local onPromptPurchase = function(
		itemId: any,
		itemType: any,
		collectibleItemId: any,
		collectibleLowestAvailableResaleProductId: any,
		collectibleLowestAvailableResaleItemInstanceId: any,
		collectibleLowestResalePrice: any,
		isLimited20OrLimitedCollectible: any
	)
		dispatch(
			PromptPurchase(
				itemId,
				itemType,
				collectibleItemId,
				collectibleLowestAvailableResaleProductId,
				collectibleLowestAvailableResaleItemInstanceId,
				collectibleLowestResalePrice,
				isLimited20OrLimitedCollectible
			)
		)
	end

	local renderTryOnViewport = React.useCallback(function(tryOnItem: TryOnItem): React.ReactElement<any>?
		if props.localPlayerModel and props.localPlayerModel.Humanoid then
			local humanoid = props.localPlayerModel.Humanoid
			local humanoidDescription = humanoid.HumanoidDescription:Clone()
			applyTryOnItemToHumanoidDescription(tryOnItem, humanoidDescription)
			return React.createElement(AvatarViewport, {
				size = UDim2.new(1, 0, 1, 0),
				position = UDim2.new(0.5, 0, 0.5, 0),
				humanoidDescription = humanoidDescription,
				model = props.localPlayerModel,
				visible = true,
				backgroundTransparency = 1,
				disableAutoRotation = not FFlagEnableAvatarViewportAutoRotation,
				offsetOptions = {
					defaultCameraOffset = CFrame.new(0, 0.5, -5),
					toolOffset = CFrame.new(0, 2, -8),
				},
				cameraFieldOfView = FIntViewportCameraFieldOfView,
				resetCameraAndAutoRotationOnModelChange = true,
			})
		end
		return nil
	end, { props.localPlayerModel })

	local responsivePanelLayoutProps = useResponsivePanelLayoutProps({
		onInspectMenuClosed = onInspectMenuClosed,
		onBulkPurchaseFinished = onBulkPurchaseFinished,
		onItemDetailsOpened = onItemDetailsOpened,
		onToggleFavorite = onToggleFavorite,
		openAttributionOverlay = openAttributionOverlay,
		onPromptPurchase = onPromptPurchase,
		renderTryOnViewport = renderTryOnViewport,
		localPlayerModel = props.localPlayerModel :: LocalPlayerModel,
		analytics = props.analytics,
		avatarBackgroundImageUrl = avatarBackgroundImageUrl,
	})

	useUnifiedEventListenerInExperience()

	if FFlagAXEnableInspectAndBuyFocusNavigation then
		-- Focus navigation (handles purchase modal detection and auto-focus)
		local focusNavigationConfig = useInspectAndBuyFocusNavigation()

		local focusNavigationFrame = React.createElement("Frame", {
			ref = focusNavigationConfig.setFocusRef,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			SelectionGroup = focusNavigationConfig.focusNavigationProps.SelectionGroup,
			SelectionBehaviorDown = focusNavigationConfig.focusNavigationProps.SelectionBehaviorDown,
			SelectionBehaviorLeft = focusNavigationConfig.focusNavigationProps.SelectionBehaviorLeft,
			SelectionBehaviorRight = focusNavigationConfig.focusNavigationProps.SelectionBehaviorRight,
			SelectionBehaviorUp = focusNavigationConfig.focusNavigationProps.SelectionBehaviorUp,
		}, {
			Content = React.createElement(Foundation.View, {
				Size = viewBreakpoints.OverlaySize,
				Position = viewBreakpoints.OverlayPosition,
				backgroundStyle = tokens.Color.Common.Shadow,
				stateLayer = {
					affordance = Foundation.Enums.StateLayerAffordance.None,
				},
				onActivated = function()
					GuiService:CloseInspectMenu()
				end,
			}, {
				ContainerView = React.createElement(Foundation.View, {
					AnchorPoint = viewBreakpoints.ContainerAnchorPoint,
					ClipsDescendants = true,
					Size = viewBreakpoints.ContainerSize,
					Position = viewBreakpoints.ContainerPosition,
					backgroundStyle = {
						Color3 = Theme.color("MenuContainer"),
						Transparency = Theme.transparency("MenuContainer", 1) * GuiService.PreferredTransparency,
					},
					stateLayer = {
						affordance = Foundation.Enums.StateLayerAffordance.None,
					},
					onActivated = function() end, -- stop click events from propagating up to overlay
				}, {
					UICorner = React.createElement("UICorner", {
						CornerRadius = Theme.DefaultCornerRadius,
					}),
					ResponsivePanelLayout = React.createElement(ResponsivePanelLayout, responsivePanelLayoutProps),
				}),
				Overlay = React.createElement(Overlay),
			}),
		})

		-- Opt this CoreScripts subtree into manual popover-anchor focus restoration:
		-- useGlobalFocusHandler is not mounted here, so timed-options popovers cannot
		-- rely on it + SelectionGroup memory to return focus to the trigger on close.
		return React.createElement(PopoverFocusRestorationContext.Provider, {
			value = true,
		}, {
			InspectAndBuyContent = focusNavigationFrame,
		}) :: React.ReactElement<any, any>
	else
		return React.createElement(Foundation.View, {
			Size = viewBreakpoints.OverlaySize,
			Position = viewBreakpoints.OverlayPosition,
			backgroundStyle = tokens.Color.Common.Shadow,
			stateLayer = {
				affordance = Foundation.Enums.StateLayerAffordance.None,
			},
			onActivated = function()
				GuiService:CloseInspectMenu()
			end,
		}, {
			ContainerView = React.createElement(Foundation.View, {
				AnchorPoint = viewBreakpoints.ContainerAnchorPoint,
				ClipsDescendants = true,
				Size = viewBreakpoints.ContainerSize,
				Position = viewBreakpoints.ContainerPosition,
				backgroundStyle = {
					Color3 = Theme.color("MenuContainer"),
					Transparency = Theme.transparency("MenuContainer", 1) * GuiService.PreferredTransparency,
				},
				stateLayer = {
					affordance = Foundation.Enums.StateLayerAffordance.None,
				},
				onActivated = function() end, -- stop click events from propagating up to overlay
			}, {
				UICorner = React.createElement("UICorner", {
					CornerRadius = Theme.DefaultCornerRadius,
				}),
				ResponsivePanelLayout = React.createElement(ResponsivePanelLayout, responsivePanelLayoutProps),
			}),
			Overlay = React.createElement(Overlay),
		}) :: any
	end
end

local function InspectAndBuyBaseContainerWithSignalsProvider(props)
	return React.createElement(ItemSelectionStoreProvider :: any, {}, {
		Inner = React.createElement(InspectAndBuyBaseContainer, props),
	})
end

return InspectAndBuyBaseContainerWithSignalsProvider
