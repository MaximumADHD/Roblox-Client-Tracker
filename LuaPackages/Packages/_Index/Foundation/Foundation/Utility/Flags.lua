--!nolint ImportUnused
local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent
local SafeFlags = require(Packages.SafeFlags)
local FoundationEducationalTooltipRefresh = SafeFlags.createGetFFlag("FoundationEducationalTooltipRefresh3")()
local FoundationSliderRebuild2 = SafeFlags.createGetFFlag("FoundationSliderRebuild2")()
local FoundationSliderAutoSizeFix = FoundationSliderRebuild2
	and SafeFlags.createGetFFlag("FoundationSliderAutoSizeFix")()
local FoundationSliderCapture = SafeFlags.createGetFFlag("FoundationSliderCapture")() or FoundationSliderAutoSizeFix
local FoundationSliderRebuild = FoundationSliderCapture and FoundationSliderRebuild2

return {
	-- Foundation@1.47.0
	FoundationUsePath2DSpinner = SafeFlags.createGetFFlag("FoundationUsePath2DSpinner")(),

	-- Foundation@1.78.0
	FoundationDisableTokenScaling = SafeFlags.createGetFFlag("FoundationDisableTokenScaling2")(),

	-- Foundation@1.93.0
	FoundationBaseMenuContentSizing = SafeFlags.createGetFFlag("FoundationBaseMenuContentSizing")(),

	-- Foundation@1.97.0
	FoundationViewMemoizationChanges = SafeFlags.createGetFFlag("FoundationViewMemoizationChanges")(),

	-- Foundation@1.98.0
	FoundationWidgetManagerSnapshotFlush = SafeFlags.createGetFFlag("FoundationWidgetManagerSnapshotFlush")(),

	-- Foundation@1.99.0
	FoundationSegmentedControlBeta = SafeFlags.createGetFFlag("FoundationSegmentedControlBeta")(),

	-- Foundation@1.100.0
	FoundationPopoverPluginAnchorRefresh = SafeFlags.createGetFFlag("FoundationPopoverPluginAnchorRefresh")(),

	-- Foundation@1.101.0
	FoundationPopoverContentAnchorFix = SafeFlags.createGetFFlag("FoundationPopoverContentAnchorFix")(),
	FoundationPopoverRecomputeContentSize = SafeFlags.createGetFFlag("FoundationPopoverRecomputeContentSize")(),

	-- Foundation@1.104.0
	FoundationProviderStableEmptyTable = SafeFlags.createGetFFlag("FoundationProviderStableEmptyTable")(),

	-- Foundation@1.112.0
	FoundationPluginShadowSize = SafeFlags.createGetFFlag("FoundationPluginShadowSize")(),

	-- Foundation@1.117.0
	FoundationRemoveDeprecatedSemanticTokens = SafeFlags.createGetFFlag("FoundationRemoveDeprecatedSemanticTokens")(),

	-- Foundation@1.120.0
	FoundationFixTabsFitGap = SafeFlags.createGetFFlag("FoundationFixTabsFitGap")(),
	FoundationSliderRebuild = FoundationSliderRebuild,

	-- Foundation@1.121.0
	FoundationAlertUseLink = SafeFlags.createGetFFlag("FoundationAlertUseLink")(),
	FoundationBadgeOverMediaAdaptive = SafeFlags.createGetFFlag("FoundationBadgeOverMediaAdaptive")(),

	-- Foundation@1.122.0
	FoundationBottomSheetInternalBackdrop = SafeFlags.createGetFFlag("FoundationBottomSheetInternalBackdrop")(),
	FoundationCenterSheetInternalBackdrop = SafeFlags.createGetFFlag("FoundationCenterSheetInternalBackdrop")(),
	FoundationDevOnlyPropAsserts = SafeFlags.createGetFFlag("FoundationDevOnlyPropAsserts")(),
	FoundationDialogInternalBackdrop = SafeFlags.createGetFFlag("FoundationDialogInternalBackdrop")(),
	FoundationEducationalTooltipBodyOnlyContentLayout = FoundationEducationalTooltipRefresh
		and SafeFlags.createGetFFlag("FoundationEducationalTooltipBodyOnlyContentLayout")(),
	FoundationEducationalTooltipRefresh = FoundationEducationalTooltipRefresh,
	FoundationSideSheetInternalBackdrop = SafeFlags.createGetFFlag("FoundationSideSheetInternalBackdrop")(),

	-- Foundation@1.123.0
	FoundationInternalNoticeUseLink = SafeFlags.createGetFFlag("FoundationInternalNoticeUseLink")(),
	FoundationNumberInputScrubEndedAlone = SafeFlags.createGetFFlag("FoundationNumberInputScrubEndedAlone")(),
	FoundationSideSheetInternalDrawer = SafeFlags.createGetFFlag("FoundationSideSheetInternalDrawer")(),

	-- Foundation@1.124.0
	FoundationBottomSheetKeepsSnapPoint = SafeFlags.createGetFFlag("FoundationBottomSheetKeepsSnapPoint")(),
	FoundationFloatingElevationLayer = SafeFlags.createGetFFlag("FoundationFloatingElevationLayer")(),
	FoundationHeaderBarSlotSizing = SafeFlags.createGetFFlag("FoundationHeaderBarSlotSizing")(),
	FoundationMetadataTruncateFallback = SafeFlags.createGetFFlag("FoundationMetadataTruncateFallback")(),
	FoundationPopoverPluginPoolReclaim = SafeFlags.createGetFFlag("FoundationPopoverPluginPoolReclaim")(),
	FoundationScreenRegionProvider = SafeFlags.createGetFFlag("FoundationScreenRegionProvider")(),
	FoundationSharedViewportBreakpoint = SafeFlags.createGetFFlag("FoundationSharedViewportBreakpoint")(),

	-- Foundation@1.125.0
	FoundationColorPickerSliderRebuild = SafeFlags.createGetFFlag("FoundationColorPickerSliderRebuild")(),
	FoundationPopoverClampOffscreenAnchor = SafeFlags.createGetFFlag("FoundationPopoverClampOffscreenAnchor")(),
	FoundationSliderSharedPieces = FoundationSliderRebuild
		and SafeFlags.createGetFFlag("FoundationSliderSharedPieces")(),

	-- Foundation@1.127.0
	FoundationNumberInputBetterFormatting = SafeFlags.createGetFFlag("FoundationNumberInputBetterFormatting")(),
	FoundationPopoverPluginSettleRenders = SafeFlags.createGetFFlag("FoundationPopoverPluginSettleRenders")(),
	FoundationScrimLayerPixelSnap = SafeFlags.createGetFFlag("FoundationScrimLayerPixelSnap")(),

	-- Foundation@1.128.0
	FoundationCenterSheetOverlayShadow = SafeFlags.createGetFFlag("FoundationCenterSheetOverlayShadow2")(),
	FoundationDialogOverlayShadow = SafeFlags.createGetFFlag("FoundationDialogOverlayShadow2")(),
	FoundationInputSliderTypedValueSteps = SafeFlags.createGetFFlag("FoundationInputSliderTypedValueSteps")(),
	FoundationShareTokenSets = SafeFlags.createGetFFlag("FoundationShareTokenSets")(),

	-- Foundation@1.129.0
	FoundationInputSliderVariant = SafeFlags.createGetFFlag("FoundationInputSliderVariant")(),

	-- Foundation@1.130.0
	FoundationAnimatedHighlightByOrientation = SafeFlags.createGetFFlag("FoundationAnimatedHighlightByOrientation")(),
	FoundationCardActionAffordance = SafeFlags.createGetFFlag("FoundationCardActionAffordance")(),
	FoundationDeprecateCloseAffordance = SafeFlags.createGetFFlag("FoundationDeprecateCloseAffordance")(),
	FoundationNavigationRailPixelSnap = SafeFlags.createGetFFlag("FoundationNavigationRailPixelSnap")(),
	FoundationSliderSharedCapture = SafeFlags.createGetFFlag("FoundationSliderSharedCapture")(),

	-- Foundation@1.131.0
	FoundationCardSideMediaAspectRatio = SafeFlags.createGetFFlag("FoundationCardSideMediaAspectRatio")(),
	FoundationTileIconMatchHandoff = SafeFlags.createGetFFlag("FoundationTileIconMatchHandoff")(),

	-- Foundation@1.132.0
	FoundationSliderAutoSizeFix = FoundationSliderAutoSizeFix,
	FoundationSliderCapture = FoundationSliderCapture,

	-- Unreleased flags
}
