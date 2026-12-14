PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["trackFlag"]
        3 MOVE                             R4 R1
        4 CALL                             R3 1 0
        5 FASTCALL3                        RAWSET R0 R1 R2
        7 MOVE                             R4 R0
        8 MOVE                             R5 R1
        9 MOVE                             R6 R2
       10 GETIMPORT                        R3 K2 [rawset]
       12 CALL                             R3 3 0
       13 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["AssistantHarness"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Engine"]
       16 GETTABLEKS                       R2 R2 K9 ["EngineFlags"]
       18 GETTABLEKS                       R3 R1 K10 ["TestableFlags"]
       20 NEWTABLE                         R5 512 0
       22 DUPTABLE                         R6 K12 [{"__newindex"}]
       23 DUPCLOSURE                       R7 K13 [PROTO_0]
       24 CAPTURE                          VAL R3
       25 SETTABLEKS                       R7 R6 K11 ["__newindex"]
       27 FASTCALL2                        SETMETATABLE R5 R6 ; [+3]
       29 GETIMPORT                        R4 K15 [setmetatable]
       31 CALL                             R4 2 1
       32 GETTABLEKS                       R5 R3 K16 ["createGetFFlag"]
       34 LOADK                            R6 K17 ["VirtualInputEnabled"]
       35 CALL                             R5 1 1
       36 CALL                             R5 0 1
       37 GETTABLEKS                       R6 R3 K18 ["createGetDFFlag"]
       39 LOADK                            R7 K19 ["MCPVideoCapture2"]
       40 CALL                             R6 1 1
       41 CALL                             R6 0 1
       42 GETTABLEKS                       R7 R3 K16 ["createGetFFlag"]
       44 LOADK                            R8 K20 ["AssistantStartMcpServerWithoutUI"]
       45 CALL                             R7 1 1
       46 CALL                             R7 0 1
       47 GETTABLEKS                       R8 R3 K21 ["createGetDFString"]
       49 LOADK                            R9 K22 ["GenerationServiceSchemaDefinitionPartsKey"]
       50 LOADK                            R10 K23 ["Groups"]
       51 CALL                             R8 2 1
       52 CALL                             R8 0 1
       53 SETTABLEKS                       R8 R4 K24 ["DFStringGenerationServiceSchemaDefinitionPartsKey"]
       55 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
       57 LOADK                            R9 K26 ["AssistantBridgeStandalone"]
       58 CALL                             R8 1 1
       59 CALL                             R8 0 1
       60 SETTABLEKS                       R8 R4 K27 ["EngineFeatureAssistantBridgeStandalone"]
       62 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
       64 LOADK                            R9 K28 ["AssistantEnableAnimationGeneration"]
       65 CALL                             R8 1 1
       66 CALL                             R8 0 1
       67 SETTABLEKS                       R8 R4 K29 ["EngineFeatureAssistantEnableAnimationGeneration"]
       69 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
       71 LOADK                            R9 K30 ["AssistantExecuteLuauArguments"]
       72 CALL                             R8 1 1
       73 CALL                             R8 0 1
       74 SETTABLEKS                       R8 R4 K31 ["EngineFeatureAssistantExecuteLuauArguments"]
       76 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
       78 LOADK                            R9 K32 ["AssistantExecuteLuauTimeout"]
       79 CALL                             R8 1 1
       80 CALL                             R8 0 1
       81 SETTABLEKS                       R8 R4 K33 ["EngineFeatureAssistantExecuteLuauTimeout"]
       83 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
       85 LOADK                            R9 K34 ["AssistantGen3dImagePreview"]
       86 CALL                             R8 1 1
       87 CALL                             R8 0 1
       88 SETTABLEKS                       R8 R4 K35 ["EngineFeatureAssistantGen3dImagePreview"]
       90 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
       92 LOADK                            R9 K36 ["AssistantMCPProxyTokenEnabled"]
       93 CALL                             R8 1 1
       94 CALL                             R8 0 1
       95 SETTABLEKS                       R8 R4 K37 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
       97 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
       99 LOADK                            R9 K38 ["AssistantMCPProxyTokenSharedReadEnabled"]
      100 CALL                             R8 1 1
      101 CALL                             R8 0 1
      102 SETTABLEKS                       R8 R4 K39 ["EngineFeatureAssistantMCPProxyTokenSharedReadEnabled"]
      104 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      106 LOADK                            R9 K40 ["AssistantMcpActivityReportingEnabled"]
      107 CALL                             R8 1 1
      108 CALL                             R8 0 1
      109 SETTABLEKS                       R8 R4 K41 ["EngineFeatureAssistantMcpActivityReportingEnabled"]
      111 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      113 LOADK                            R9 K42 ["AssistantMcpCaptureHook"]
      114 CALL                             R8 1 1
      115 CALL                             R8 0 1
      116 SETTABLEKS                       R8 R4 K43 ["EngineFeatureAssistantMcpCaptureHook"]
      118 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      120 LOADK                            R9 K44 ["AvatarAutosetupNonHumanoidRiggingOption"]
      121 CALL                             R8 1 1
      122 CALL                             R8 0 1
      123 SETTABLEKS                       R8 R4 K45 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
      125 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      127 LOADK                            R9 K46 ["AvatarAutosetupPipelineStageSelectOption"]
      128 CALL                             R8 1 1
      129 CALL                             R8 0 1
      130 SETTABLEKS                       R8 R4 K47 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
      132 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      134 LOADK                            R9 K48 ["BranchServiceTeamCreateMergeLuau"]
      135 CALL                             R8 1 1
      136 CALL                             R8 0 1
      137 SETTABLEKS                       R8 R4 K49 ["EngineFeatureBranchServiceTeamCreateMergeLuau"]
      139 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      141 LOADK                            R9 K50 ["StudioAssistantMcpOriginated"]
      142 CALL                             R8 1 1
      143 CALL                             R8 0 1
      144 SETTABLEKS                       R8 R4 K51 ["EngineFeatureStudioAssistantMcpOriginated"]
      146 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      148 LOADK                            R9 K52 ["StudioAssistantPermissionsDefaultGrant"]
      149 CALL                             R8 1 1
      150 CALL                             R8 0 1
      151 SETTABLEKS                       R8 R4 K53 ["EngineFeatureStudioAssistantPermissionsDefaultGrant"]
      153 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      155 LOADK                            R9 K54 ["StudioAssistantPermissionsWildcardScopes"]
      156 CALL                             R8 1 1
      157 CALL                             R8 0 1
      158 SETTABLEKS                       R8 R4 K55 ["EngineFeatureStudioAssistantPermissionsWildcardScopes"]
      160 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      162 LOADK                            R9 K56 ["StudioPanelsResolveFullPluginGuiId"]
      163 CALL                             R8 1 1
      164 CALL                             R8 0 1
      165 SETTABLEKS                       R8 R4 K57 ["EngineFeatureStudioPanelsResolveFullPluginGuiId"]
      167 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      169 LOADK                            R9 K58 ["StudioPlaceSaver"]
      170 CALL                             R8 1 1
      171 CALL                             R8 0 1
      172 SETTABLEKS                       R8 R4 K59 ["EngineFeatureStudioPlaceSaver"]
      174 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      176 LOADK                            R9 K60 ["StudioPluginCaptureFromOwnWindow"]
      177 CALL                             R8 1 1
      178 CALL                             R8 0 1
      179 SETTABLEKS                       R8 R4 K61 ["EngineFeatureStudioPluginCaptureFromOwnWindow"]
      181 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      183 LOADK                            R9 K62 ["VirtualFileSystemAgentGrants"]
      184 CALL                             R8 1 1
      185 CALL                             R8 0 1
      186 SETTABLEKS                       R8 R4 K63 ["EngineFeatureVirtualFileSystemAgentGrants"]
      188 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      190 LOADK                            R9 K64 ["StudioStandaloneTeamTestSessionsEnabled"]
      191 CALL                             R8 1 1
      192 CALL                             R8 0 1
      193 SETTABLEKS                       R8 R4 K65 ["EngineFeatureStudioStandaloneTeamTestSessionsEnabled"]
      195 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      197 LOADK                            R9 K66 ["AllowThreadSuspendOverride"]
      198 CALL                             R8 1 1
      199 CALL                             R8 0 1
      200 SETTABLEKS                       R8 R4 K67 ["FFlagAllowThreadSuspendOverride"]
      202 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      204 LOADK                            R9 K68 ["AnimationGenOpenACE2"]
      205 CALL                             R8 1 1
      206 CALL                             R8 0 1
      207 SETTABLEKS                       R8 R4 K69 ["FFlagAnimationGenOpenACE"]
      209 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      211 LOADK                            R9 K70 ["AssistantACPBatchHistoryReplay"]
      212 CALL                             R8 1 1
      213 CALL                             R8 0 1
      214 SETTABLEKS                       R8 R4 K71 ["FFlagAssistantACPBatchHistoryReplay"]
      216 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      218 LOADK                            R9 K72 ["AssistantACPFixPendingToolCall2"]
      219 CALL                             R8 1 1
      220 CALL                             R8 0 1
      221 SETTABLEKS                       R8 R4 K73 ["FFlagAssistantACPFixPendingToolCall"]
      223 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      225 LOADK                            R9 K74 ["AssistantActivatePluginTool"]
      226 CALL                             R8 1 1
      227 CALL                             R8 0 1
      228 SETTABLEKS                       R8 R4 K75 ["FFlagAssistantActivatePluginTool"]
      230 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      232 LOADK                            R9 K76 ["AssistantAnimationGenPluginGate"]
      233 CALL                             R8 1 1
      234 CALL                             R8 0 1
      235 SETTABLEKS                       R8 R4 K77 ["FFlagAssistantAnimationGenPluginGate"]
      237 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      239 LOADK                            R9 K78 ["AssistantAnimationGenCombinedDragger"]
      240 CALL                             R8 1 1
      241 CALL                             R8 0 1
      242 SETTABLEKS                       R8 R4 K79 ["FFlagAssistantAnimationGenCombinedDragger"]
      244 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      246 LOADK                            R9 K80 ["AssistantAnimationGenClipPreviewLoadingSpinner"]
      247 CALL                             R8 1 1
      248 CALL                             R8 0 1
      249 SETTABLEKS                       R8 R4 K81 ["FFlagAssistantAnimationGenClipPreviewLoadingSpinner"]
      251 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      253 LOADK                            R9 K82 ["AssistantAnimationGenDisablePreviewSelectionFollowing"]
      254 CALL                             R8 1 1
      255 CALL                             R8 0 1
      256 SETTABLEKS                       R8 R4 K83 ["FFlagAssistantAnimationGenDisablePreviewSelectionFollowing"]
      258 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      260 LOADK                            R9 K84 ["AssistantAnimationGenEditModeOnly"]
      261 CALL                             R8 1 1
      262 CALL                             R8 0 1
      263 SETTABLEKS                       R8 R4 K85 ["FFlagAssistantAnimationGenEditModeOnly"]
      265 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      267 LOADK                            R9 K86 ["AssistantAnimationGenEnablePublishForMCP"]
      268 CALL                             R8 1 1
      269 CALL                             R8 0 1
      270 SETTABLEKS                       R8 R4 K87 ["FFlagAssistantAnimationGenEnablePublishForMCP"]
      272 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      274 LOADK                            R9 K88 ["AssistantAnimationFromVideoTool"]
      275 CALL                             R8 1 1
      276 CALL                             R8 0 1
      277 SETTABLEKS                       R8 R4 K89 ["FFlagAssistantAnimationFromVideoTool"]
      279 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      281 LOADK                            R9 K90 ["AssistantAnimationFromVideoTelemetry"]
      282 CALL                             R8 1 1
      283 CALL                             R8 0 1
      284 SETTABLEKS                       R8 R4 K91 ["FFlagAssistantAnimationFromVideoTelemetry"]
      286 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      288 LOADK                            R9 K92 ["AssistantAnimationFromVideoAssetId"]
      289 CALL                             R8 1 1
      290 CALL                             R8 0 1
      291 SETTABLEKS                       R8 R4 K93 ["FFlagAssistantAnimationFromVideoAssetId"]
      293 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      295 LOADK                            R9 K94 ["AssistantAnimationFromVideoEnableExternalMCP"]
      296 CALL                             R8 1 1
      297 CALL                             R8 0 1
      298 SETTABLEKS                       R8 R4 K95 ["FFlagAssistantAnimationFromVideoEnableExternalMCP"]
      300 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      302 LOADK                            R9 K96 ["AssistantAnimationGenExternalHeadless"]
      303 CALL                             R8 1 1
      304 CALL                             R8 0 1
      305 SETTABLEKS                       R8 R4 K97 ["FFlagAssistantAnimationGenExternalHeadless"]
      307 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      309 LOADK                            R9 K98 ["AssistantAnimationGenFixPoseSelect"]
      310 CALL                             R8 1 1
      311 CALL                             R8 0 1
      312 SETTABLEKS                       R8 R4 K99 ["FFlagAssistantAnimationGenFixPoseSelect"]
      314 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      316 LOADK                            R9 K100 ["AssistantAnimationGenAlwaysShowFades"]
      317 CALL                             R8 1 1
      318 CALL                             R8 0 1
      319 SETTABLEKS                       R8 R4 K101 ["FFlagAssistantAnimationGenAlwaysShowFades"]
      321 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      323 LOADK                            R9 K102 ["AssistantAnimationGenForwardPromptVerbatim"]
      324 CALL                             R8 1 1
      325 CALL                             R8 0 1
      326 SETTABLEKS                       R8 R4 K103 ["FFlagAssistantAnimationGenForwardPromptVerbatim"]
      328 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      330 LOADK                            R9 K104 ["AssistantAnimationGenMissingRigFallback"]
      331 CALL                             R8 1 1
      332 CALL                             R8 0 1
      333 SETTABLEKS                       R8 R4 K105 ["FFlagAssistantAnimationGenMissingRigFallback"]
      335 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      337 LOADK                            R9 K106 ["AssistantAnimationGenMoveKeyframeKeepRoot"]
      338 CALL                             R8 1 1
      339 CALL                             R8 0 1
      340 SETTABLEKS                       R8 R4 K107 ["FFlagAssistantAnimationGenMoveKeyframeKeepRoot"]
      342 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      344 LOADK                            R9 K108 ["AssistantAnimationGenPausePlaybackOnCollapse"]
      345 CALL                             R8 1 1
      346 CALL                             R8 0 1
      347 SETTABLEKS                       R8 R4 K109 ["FFlagAssistantAnimationGenPausePlaybackOnCollapse"]
      349 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      351 LOADK                            R9 K110 ["AssistantAnimationGenPausePlaybackOnUnmount"]
      352 CALL                             R8 1 1
      353 CALL                             R8 0 1
      354 SETTABLEKS                       R8 R4 K111 ["FFlagAssistantAnimationGenPausePlaybackOnUnmount"]
      356 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      358 LOADK                            R9 K112 ["AssistantAnimationGenSkipUpscaleSubmitConfirmation"]
      359 CALL                             R8 1 1
      360 CALL                             R8 0 1
      361 SETTABLEKS                       R8 R4 K113 ["FFlagAssistantAnimationGenSkipUpscaleSubmitConfirmation"]
      363 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      365 LOADK                            R9 K114 ["AssistantAnimationGenRigInsertFallback"]
      366 CALL                             R8 1 1
      367 CALL                             R8 0 1
      368 SETTABLEKS                       R8 R4 K115 ["FFlagAssistantAnimationGenRigInsertFallback"]
      370 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      372 LOADK                            R9 K116 ["AssistantAnimationGenRotationIntentV3"]
      373 CALL                             R8 1 1
      374 CALL                             R8 0 1
      375 SETTABLEKS                       R8 R4 K117 ["FFlagAssistantAnimationGenRotationIntentV3"]
      377 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      379 LOADK                            R9 K118 ["AssistantAnimationGenShowPublishButton"]
      380 CALL                             R8 1 1
      381 CALL                             R8 0 1
      382 SETTABLEKS                       R8 R4 K119 ["FFlagAssistantAnimationGenShowPublishButton"]
      384 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      386 LOADK                            R9 K120 ["AssistantAnimationGenTelemetry"]
      387 CALL                             R8 1 1
      388 CALL                             R8 0 1
      389 SETTABLEKS                       R8 R4 K121 ["FFlagAssistantAnimationGenTelemetry"]
      391 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      393 LOADK                            R9 K122 ["AssistantAnimationGenTrackMcpPublish"]
      394 CALL                             R8 1 1
      395 CALL                             R8 0 1
      396 SETTABLEKS                       R8 R4 K123 ["FFlagAssistantAnimationGenTrackMcpPublish"]
      398 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      400 LOADK                            R9 K124 ["AssistantAnimationGenFixGeneratedClipGuid"]
      401 CALL                             R8 1 1
      402 CALL                             R8 0 1
      403 SETTABLEKS                       R8 R4 K125 ["FFlagAssistantAnimationGenFixGeneratedClipGuid"]
      405 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      407 LOADK                            R9 K126 ["AssistantAnimationGenLogResolvedMode"]
      408 CALL                             R8 1 1
      409 CALL                             R8 0 1
      410 SETTABLEKS                       R8 R4 K127 ["FFlagAssistantAnimationGenLogResolvedMode"]
      412 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      414 LOADK                            R9 K128 ["AssistantAnimationGenLocalizeStrings"]
      415 CALL                             R8 1 1
      416 CALL                             R8 0 1
      417 SETTABLEKS                       R8 R4 K129 ["FFlagAssistantAnimationGenLocalizeStrings"]
      419 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      421 LOADK                            R9 K130 ["AssistantAnimationGenSnapToEditedPoses"]
      422 CALL                             R8 1 1
      423 CALL                             R8 0 1
      424 SETTABLEKS                       R8 R4 K131 ["FFlagAssistantAnimationGenSnapToEditedPoses"]
      426 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      428 LOADK                            R9 K132 ["AssistantAnimationGenSolveRetargetedPoses"]
      429 CALL                             R8 1 1
      430 CALL                             R8 0 1
      431 SETTABLEKS                       R8 R4 K133 ["FFlagAssistantAnimationGenSolveRetargetedPoses"]
      433 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      435 LOADK                            R9 K134 ["AssistantAnimationGenCustomRigPosing"]
      436 CALL                             R8 1 1
      437 CALL                             R8 0 1
      438 SETTABLEKS                       R8 R4 K135 ["FFlagAssistantAnimationGenCustomRigPosing"]
      440 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      442 LOADK                            R9 K136 ["AssistantAnimationGenUndoRedo"]
      443 CALL                             R8 1 1
      444 CALL                             R8 0 1
      445 SETTABLEKS                       R8 R4 K137 ["FFlagAssistantAnimationGenUndoRedo"]
      447 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      449 LOADK                            R9 K138 ["AssistantAnimationGenSolveLimbRoots"]
      450 CALL                             R8 1 1
      451 CALL                             R8 0 1
      452 SETTABLEKS                       R8 R4 K139 ["FFlagAssistantAnimationGenSolveLimbRoots"]
      454 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      456 LOADK                            R9 K140 ["AssistantAnimationGenTurnOffRetargetingForR15Plus"]
      457 CALL                             R8 1 1
      458 CALL                             R8 0 1
      459 SETTABLEKS                       R8 R4 K141 ["FFlagAssistantAnimationGenTurnOffRetargetingForR15Plus"]
      461 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      463 LOADK                            R9 K142 ["AssistantAnimationGenPoseR15PlusJoints"]
      464 CALL                             R8 1 1
      465 CALL                             R8 0 1
      466 SETTABLEKS                       R8 R4 K143 ["FFlagAssistantAnimationGenPoseR15PlusJoints"]
      468 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      470 LOADK                            R9 K144 ["AssistantAnimationGenNewPosing"]
      471 CALL                             R8 1 1
      472 CALL                             R8 0 1
      473 SETTABLEKS                       R8 R4 K145 ["FFlagAssistantAnimationGenNewPosing"]
      475 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      477 LOADK                            R9 K146 ["AssistantAnimationGenDrawUnposeableBones"]
      478 CALL                             R8 1 1
      479 CALL                             R8 0 1
      480 SETTABLEKS                       R8 R4 K147 ["FFlagAssistantAnimationGenDrawUnposeableBones"]
      482 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      484 LOADK                            R9 K148 ["AssistantAnimationGenTool"]
      485 CALL                             R8 1 1
      486 CALL                             R8 0 1
      487 SETTABLEKS                       R8 R4 K149 ["FFlagAssistantAnimationGenTool"]
      489 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      491 LOADK                            R9 K150 ["AssistantAnimationGenRemoveEditFormPrompt"]
      492 CALL                             R8 1 1
      493 CALL                             R8 0 1
      494 SETTABLEKS                       R8 R4 K151 ["FFlagAssistantAnimationGenRemoveEditFormPrompt"]
      496 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      498 LOADK                            R9 K152 ["AssistantAnimationGenShowThoughts"]
      499 CALL                             R8 1 1
      500 CALL                             R8 0 1
      501 SETTABLEKS                       R8 R4 K153 ["FFlagAssistantAnimationGenShowThoughts"]
      503 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      505 LOADK                            R9 K154 ["AssistantAnimationGenSkill"]
      506 CALL                             R8 1 1
      507 CALL                             R8 0 1
      508 SETTABLEKS                       R8 R4 K155 ["FFlagAssistantAnimationGenSkill"]
      510 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      512 LOADK                            R9 K156 ["AssistantAnimationGenSkillToolDescription"]
      513 CALL                             R8 1 1
      514 CALL                             R8 0 1
      515 SETTABLEKS                       R8 R4 K157 ["FFlagAssistantAnimationGenSkillToolDescription"]
      517 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      519 LOADK                            R9 K158 ["AssistantAskInputExpandableRows"]
      520 CALL                             R8 1 1
      521 CALL                             R8 0 1
      522 SETTABLEKS                       R8 R4 K159 ["FFlagAssistantAskInputExpandableRows"]
      524 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      526 LOADK                            R9 K160 ["AssistantAskInputFooterResolver"]
      527 CALL                             R8 1 1
      528 CALL                             R8 0 1
      529 SETTABLEKS                       R8 R4 K161 ["FFlagAssistantAskInputFooterResolver"]
      531 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      533 LOADK                            R9 K162 ["AssistantAskInputRequiredMarkers"]
      534 CALL                             R8 1 1
      535 CALL                             R8 0 1
      536 SETTABLEKS                       R8 R4 K163 ["FFlagAssistantAskInputRequiredMarkers"]
      538 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      540 LOADK                            R9 K164 ["AssistantAskInputToolLLM2"]
      541 CALL                             R8 1 1
      542 CALL                             R8 0 1
      543 SETTABLEKS                       R8 R4 K165 ["FFlagAssistantAskInputToolLLM"]
      545 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      547 LOADK                            R9 K166 ["AssistantAssetSearchCreatorStoreUtm"]
      548 CALL                             R8 1 1
      549 CALL                             R8 0 1
      550 SETTABLEKS                       R8 R4 K167 ["FFlagAssistantAssetSearchCreatorStoreUtm"]
      552 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      554 LOADK                            R9 K168 ["AssistantAssetSearchDirectInsert"]
      555 CALL                             R8 1 1
      556 CALL                             R8 0 1
      557 SETTABLEKS                       R8 R4 K169 ["FFlagAssistantAssetSearchDirectInsert"]
      559 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      561 LOADK                            R9 K170 ["AssistantAssetTileNamePreview"]
      562 CALL                             R8 1 1
      563 CALL                             R8 0 1
      564 SETTABLEKS                       R8 R4 K171 ["FFlagAssistantAssetTileNamePreview"]
      566 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      568 LOADK                            R9 K172 ["AssistantAvatarAutoSetupModular"]
      569 CALL                             R8 1 1
      570 CALL                             R8 0 1
      571 SETTABLEKS                       R8 R4 K173 ["FFlagAssistantAvatarAutoSetupModular"]
      573 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      575 LOADK                            R9 K174 ["AssistantAvatarAutoSetupTool5"]
      576 CALL                             R8 1 1
      577 CALL                             R8 0 1
      578 SETTABLEKS                       R8 R4 K175 ["FFlagAssistantAvatarAutoSetupTool"]
      580 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      582 LOADK                            R9 K176 ["AssistantAvatarGenAccessoriesAfterParent"]
      583 CALL                             R8 1 1
      584 CALL                             R8 0 1
      585 SETTABLEKS                       R8 R4 K177 ["FFlagAssistantAvatarGenAccessoriesAfterParent"]
      587 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      589 LOADK                            R9 K178 ["AssistantAvatarGenAccessoriesFromMeshParts"]
      590 CALL                             R8 1 1
      591 CALL                             R8 0 1
      592 SETTABLEKS                       R8 R4 K179 ["FFlagAssistantAvatarGenAccessoriesFromMeshParts"]
      594 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      596 LOADK                            R9 K180 ["AssistantAvatarGenCompactName2"]
      597 CALL                             R8 1 1
      598 CALL                             R8 0 1
      599 SETTABLEKS                       R8 R4 K181 ["FFlagAssistantAvatarGenCompactName"]
      601 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      603 LOADK                            R9 K182 ["AssistantAvatarGenHumanoidRigDescription"]
      604 CALL                             R8 1 1
      605 CALL                             R8 0 1
      606 SETTABLEKS                       R8 R4 K183 ["FFlagAssistantAvatarGenHumanoidRigDescription"]
      608 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      610 LOADK                            R9 K184 ["AssistantAvatarGenPlaceWithoutRotation"]
      611 CALL                             R8 1 1
      612 CALL                             R8 0 1
      613 SETTABLEKS                       R8 R4 K185 ["FFlagAssistantAvatarGenPlaceWithoutRotation"]
      615 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      617 LOADK                            R9 K186 ["AssistantAvatarGenPlatformPipeline"]
      618 CALL                             R8 1 1
      619 CALL                             R8 0 1
      620 SETTABLEKS                       R8 R4 K187 ["FFlagAssistantAvatarGenPlatformPipeline"]
      622 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      624 LOADK                            R9 K188 ["AssistantAvatarGenReferenceImage"]
      625 CALL                             R8 1 1
      626 CALL                             R8 0 1
      627 SETTABLEKS                       R8 R4 K189 ["FFlagAssistantAvatarGenReferenceImage"]
      629 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      631 LOADK                            R9 K190 ["AssistantAvatarGenSlashCommand"]
      632 CALL                             R8 1 1
      633 CALL                             R8 0 1
      634 SETTABLEKS                       R8 R4 K191 ["FFlagAssistantAvatarGenSlashCommand"]
      636 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      638 LOADK                            R9 K192 ["AssistantAvatarGenTool"]
      639 CALL                             R8 1 1
      640 CALL                             R8 0 1
      641 SETTABLEKS                       R8 R4 K193 ["FFlagAssistantAvatarGenTool"]
      643 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      645 LOADK                            R9 K194 ["AssistantAvatarGenUsageTelemetry"]
      646 CALL                             R8 1 1
      647 CALL                             R8 0 1
      648 SETTABLEKS                       R8 R4 K195 ["FFlagAssistantAvatarGenUsageTelemetry"]
      650 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      652 LOADK                            R9 K196 ["AssistantBestPracticesCodeNotes"]
      653 CALL                             R8 1 1
      654 CALL                             R8 0 1
      655 SETTABLEKS                       R8 R4 K197 ["FFlagAssistantBestPracticesCodeNotes"]
      657 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      659 LOADK                            R9 K198 ["AssistantBestPracticesTool"]
      660 CALL                             R8 1 1
      661 CALL                             R8 0 1
      662 SETTABLEKS                       R8 R4 K199 ["FFlagAssistantBestPracticesTool"]
      664 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      666 LOADK                            R9 K200 ["AssistantBestPracticesToolInternal"]
      667 CALL                             R8 1 1
      668 CALL                             R8 0 1
      669 SETTABLEKS                       R8 R4 K201 ["FFlagAssistantBestPracticesToolInternal"]
      671 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      673 LOADK                            R9 K202 ["AssistantBetaFeatureSkills"]
      674 CALL                             R8 1 1
      675 CALL                             R8 0 1
      676 SETTABLEKS                       R8 R4 K203 ["FFlagAssistantBetaFeatureSkills"]
      678 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      680 LOADK                            R9 K204 ["AssistantBranchServiceTool"]
      681 CALL                             R8 1 1
      682 CALL                             R8 0 1
      683 SETTABLEKS                       R8 R4 K205 ["FFlagAssistantBranchServiceTool"]
      685 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      687 LOADK                            R9 K206 ["AssistantBuildParityFreshChat"]
      688 CALL                             R8 1 1
      689 CALL                             R8 0 1
      690 SETTABLEKS                       R8 R4 K207 ["FFlagAssistantBuildParityFreshChat"]
      692 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      694 LOADK                            R9 K208 ["AssistantBuildParityRetryAfterTransientError"]
      695 CALL                             R8 1 1
      696 CALL                             R8 0 1
      697 SETTABLEKS                       R8 R4 K209 ["FFlagAssistantBuildParityRetryAfterTransientError"]
      699 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      701 LOADK                            R9 K210 ["AssistantBuildParityUX"]
      702 CALL                             R8 1 1
      703 CALL                             R8 0 1
      704 SETTABLEKS                       R8 R4 K211 ["FFlagAssistantBuildParityUX"]
      706 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      708 LOADK                            R9 K212 ["AssistantBuildParityUXExp"]
      709 CALL                             R8 1 1
      710 CALL                             R8 0 1
      711 SETTABLEKS                       R8 R4 K213 ["FFlagAssistantBuildParityUXExp"]
      713 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      715 LOADK                            R9 K214 ["AssistantCapturePluginGuiFocusPanel"]
      716 CALL                             R8 1 1
      717 CALL                             R8 0 1
      718 SETTABLEKS                       R8 R4 K215 ["FFlagAssistantCapturePluginGuiFocusPanel"]
      720 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      722 LOADK                            R9 K216 ["AssistantCapturePluginGuiTool"]
      723 CALL                             R8 1 1
      724 CALL                             R8 0 1
      725 SETTABLEKS                       R8 R4 K217 ["FFlagAssistantCapturePluginGuiTool"]
      727 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      729 LOADK                            R9 K218 ["AssistantChatFollowBottomThreshold"]
      730 CALL                             R8 1 1
      731 CALL                             R8 0 1
      732 SETTABLEKS                       R8 R4 K219 ["FFlagAssistantChatFollowBottomThreshold"]
      734 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      736 LOADK                            R9 K220 ["AssistantCloseDropdownsOnWidgetHidden"]
      737 CALL                             R8 1 1
      738 CALL                             R8 0 1
      739 SETTABLEKS                       R8 R4 K221 ["FFlagAssistantCloseDropdownsOnWidgetHidden"]
      741 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      743 LOADK                            R9 K222 ["AssistantConsoleOutputTailFromEnd2"]
      744 CALL                             R8 1 1
      745 CALL                             R8 0 1
      746 SETTABLEKS                       R8 R4 K223 ["FFlagAssistantConsoleOutputTailFromEnd"]
      748 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      750 LOADK                            R9 K224 ["AssistantContentRowHideNewButton"]
      751 CALL                             R8 1 1
      752 CALL                             R8 0 1
      753 SETTABLEKS                       R8 R4 K225 ["FFlagAssistantContentRowHideNewButton"]
      755 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      757 LOADK                            R9 K226 ["AssistantCreateSkillTextArea"]
      758 LOADB                            R10 0
      759 CALL                             R8 2 1
      760 CALL                             R8 0 1
      761 SETTABLEKS                       R8 R4 K227 ["FFlagAssistantCreateSkillTextArea"]
      763 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      765 LOADK                            R9 K228 ["AssistantCreditMetering3"]
      766 CALL                             R8 1 1
      767 CALL                             R8 0 1
      768 SETTABLEKS                       R8 R4 K229 ["FFlagAssistantCreditMetering"]
      770 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      772 LOADK                            R9 K230 ["AssistantCreditMeteringAdditionalUsage"]
      773 LOADB                            R10 1
      774 CALL                             R8 2 1
      775 CALL                             R8 0 1
      776 SETTABLEKS                       R8 R4 K231 ["FFlagAssistantCreditMeteringAdditionalUsage"]
      778 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      780 LOADK                            R9 K232 ["AssistantCreditMeteringInferBlockReason"]
      781 CALL                             R8 1 1
      782 CALL                             R8 0 1
      783 SETTABLEKS                       R8 R4 K233 ["FFlagAssistantCreditMeteringInferBlockReason"]
      785 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      787 LOADK                            R9 K234 ["AssistantCreditMeteringLocalBackend"]
      788 CALL                             R8 1 1
      789 CALL                             R8 0 1
      790 SETTABLEKS                       R8 R4 K235 ["FFlagAssistantCreditMeteringLocalBackend"]
      792 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      794 LOADK                            R9 K236 ["AssistantCreditMeteringLocalBackendExp"]
      795 CALL                             R8 1 1
      796 CALL                             R8 0 1
      797 SETTABLEKS                       R8 R4 K237 ["FFlagAssistantCreditMeteringLocalBackendExp"]
      799 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      801 LOADK                            R9 K238 ["AssistantCreditMeteringResetPeriod"]
      802 CALL                             R8 1 1
      803 CALL                             R8 0 1
      804 SETTABLEKS                       R8 R4 K239 ["FFlagAssistantCreditMeteringResetPeriod"]
      806 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      808 LOADK                            R9 K240 ["AssistantDestroySessionMonitorsOnClose"]
      809 CALL                             R8 1 1
      810 CALL                             R8 0 1
      811 SETTABLEKS                       R8 R4 K241 ["FFlagAssistantDestroySessionMonitorsOnClose"]
      813 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      815 LOADK                            R9 K242 ["AssistantDisableACPResetGenerationWarningTimer"]
      816 CALL                             R8 1 1
      817 CALL                             R8 0 1
      818 SETTABLEKS                       R8 R4 K243 ["FFlagAssistantDisableACPResetGenerationWarningTimer"]
      820 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      822 LOADK                            R9 K244 ["AssistantDisableApplyEditDataModelAvailability"]
      823 CALL                             R8 1 1
      824 CALL                             R8 0 1
      825 SETTABLEKS                       R8 R4 K245 ["FFlagAssistantDisableApplyEditDataModelAvailability"]
      827 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      829 LOADK                            R9 K246 ["AssistantDisableAssetInsertAutoGrantPermissions"]
      830 CALL                             R8 1 1
      831 CALL                             R8 0 1
      832 SETTABLEKS                       R8 R4 K247 ["FFlagAssistantDisableAssetInsertAutoGrantPermissions"]
      834 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      836 LOADK                            R9 K248 ["AssistantDisableBranching"]
      837 CALL                             R8 1 1
      838 CALL                             R8 0 1
      839 SETTABLEKS                       R8 R4 K249 ["FFlagAssistantDisableBranching"]
      841 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      843 LOADK                            R9 K250 ["AssistantDisableGenerationIndicatorStillWorkingText"]
      844 CALL                             R8 1 1
      845 CALL                             R8 0 1
      846 SETTABLEKS                       R8 R4 K251 ["FFlagAssistantDisableGenerationIndicatorStillWorkingText"]
      848 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      850 LOADK                            R9 K252 ["AssistantDisablePersistExternalJobsViaMcp"]
      851 CALL                             R8 1 1
      852 CALL                             R8 0 1
      853 SETTABLEKS                       R8 R4 K253 ["FFlagAssistantDisablePersistExternalJobsViaMcp"]
      855 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      857 LOADK                            R9 K254 ["AssistantDisableRemoteACPSessionCatchUp"]
      858 CALL                             R8 1 1
      859 CALL                             R8 0 1
      860 SETTABLEKS                       R8 R4 K255 ["FFlagAssistantDisableRemoteACPSessionCatchUp"]
      862 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      864 LOADK                            R9 K256 ["AssistantDisableReplyToUnknownClientTool"]
      865 CALL                             R8 1 1
      866 CALL                             R8 0 1
      867 SETTABLEKS                       R8 R4 K257 ["FFlagAssistantDisableReplyToUnknownClientTool"]
      869 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      871 LOADK                            R9 K258 ["AssistantDisableSessionFilter"]
      872 CALL                             R8 1 1
      873 CALL                             R8 0 1
      874 SETTABLEKS                       R8 R4 K259 ["FFlagAssistantDisableSessionFilter"]
      876 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      878 LOADK                            R9 K260 ["AssistantDisableVersionTag"]
      879 CALL                             R8 1 1
      880 CALL                             R8 0 1
      881 SETTABLEKS                       R8 R4 K261 ["FFlagAssistantDisableVersionTag"]
      883 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      885 LOADK                            R9 K262 ["AssistantDMNetworkingLongUnreachableTimeout"]
      886 CALL                             R8 1 1
      887 CALL                             R8 0 1
      888 SETTABLEKS                       R8 R4 K263 ["FFlagAssistantDMNetworkingLongUnreachableTimeout"]
      890 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      892 LOADK                            R9 K264 ["AssistantEditDataModelDuringPlay"]
      893 CALL                             R8 1 1
      894 CALL                             R8 0 1
      895 SETTABLEKS                       R8 R4 K265 ["FFlagAssistantEditDataModelDuringPlay"]
      897 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      899 LOADK                            R9 K266 ["AssistantEnableRestoreMostRecentThreadForBuildParityUX"]
      900 CALL                             R8 1 1
      901 CALL                             R8 0 1
      902 SETTABLEKS                       R8 R4 K267 ["FFlagAssistantEnableRestoreMostRecentThreadForBuildParityUX"]
      904 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      906 LOADK                            R9 K268 ["AssistantExecLuauCancellation"]
      907 CALL                             R8 1 1
      908 CALL                             R8 0 1
      909 SETTABLEKS                       R8 R4 K269 ["FFlagAssistantExecLuauCancellation"]
      911 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      913 LOADK                            R9 K270 ["AssistantExecLuauTimeout"]
      914 CALL                             R8 1 1
      915 CALL                             R8 0 1
      916 SETTABLEKS                       R8 R4 K271 ["FFlagAssistantExecLuauTimeout"]
      918 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      920 LOADK                            R9 K272 ["AssistantExecLuauYieldHint2"]
      921 CALL                             R8 1 1
      922 CALL                             R8 0 1
      923 SETTABLEKS                       R8 R4 K273 ["FFlagAssistantExecLuauYieldHint"]
      925 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      927 LOADK                            R9 K274 ["AssistantExecLuauYieldHintInternal"]
      928 CALL                             R8 1 1
      929 CALL                             R8 0 1
      930 SETTABLEKS                       R8 R4 K275 ["FFlagAssistantExecLuauYieldHintInternal"]
      932 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      934 LOADK                            R9 K276 ["AssistantExternalMCPPluginSettingRedundancy"]
      935 CALL                             R8 1 1
      936 CALL                             R8 0 1
      937 SETTABLEKS                       R8 R4 K277 ["FFlagAssistantExternalMCPPluginSettingRedundancy"]
      939 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      941 LOADK                            R9 K278 ["AssistantFeedbackView"]
      942 CALL                             R8 1 1
      943 CALL                             R8 0 1
      944 SETTABLEKS                       R8 R4 K279 ["FFlagAssistantFeedbackView"]
      946 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      948 LOADK                            R9 K280 ["AssistantFixStartPlayHang"]
      949 CALL                             R8 1 1
      950 CALL                             R8 0 1
      951 SETTABLEKS                       R8 R4 K281 ["FFlagAssistantFixStartPlayHang"]
      953 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      955 LOADK                            R9 K282 ["AssistantForceBuildParityUXForInternal"]
      956 CALL                             R8 1 1
      957 CALL                             R8 0 1
      958 SETTABLEKS                       R8 R4 K283 ["FFlagAssistantForceBuildParityUXForInternal"]
      960 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      962 LOADK                            R9 K284 ["AssistantForceRemoteServiceForInternal"]
      963 CALL                             R8 1 1
      964 CALL                             R8 0 1
      965 SETTABLEKS                       R8 R4 K285 ["FFlagAssistantForceRemoteServiceForInternal"]
      967 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      969 LOADK                            R9 K286 ["AssistantGameTreeYield"]
      970 CALL                             R8 1 1
      971 CALL                             R8 0 1
      972 SETTABLEKS                       R8 R4 K287 ["FFlagAssistantGameTreeYield"]
      974 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      976 LOADK                            R9 K288 ["AssistantGen3DAssetPublishTracking"]
      977 CALL                             R8 1 1
      978 CALL                             R8 0 1
      979 SETTABLEKS                       R8 R4 K289 ["FFlagAssistantGen3DAssetPublishTracking"]
      981 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      983 LOADK                            R9 K290 ["AssistantGen3dAutoSegmentation"]
      984 CALL                             R8 1 1
      985 CALL                             R8 0 1
      986 SETTABLEKS                       R8 R4 K291 ["FFlagAssistantGen3dAutoSegmentation"]
      988 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      990 LOADK                            R9 K292 ["AssistantGen3dBackendSegmentationSuggestion"]
      991 CALL                             R8 1 1
      992 CALL                             R8 0 1
      993 SETTABLEKS                       R8 R4 K293 ["FFlagAssistantGen3dBackendSegmentationSuggestion"]
      995 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      997 LOADK                            R9 K294 ["AssistantGen3dCancelCompletionTelemetry"]
      998 CALL                             R8 1 1
      999 CALL                             R8 0 1
     1000 SETTABLEKS                       R8 R4 K295 ["FFlagAssistantGen3dCancelCompletionTelemetry"]
     1002 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1004 LOADK                            R9 K296 ["AssistantGen3dMcpArgsParity"]
     1005 CALL                             R8 1 1
     1006 CALL                             R8 0 1
     1007 SETTABLEKS                       R8 R4 K297 ["FFlagAssistantGen3dMcpArgsParity"]
     1009 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1011 LOADK                            R9 K298 ["AssistantGen3DImagePreviewTelemetry"]
     1012 CALL                             R8 1 1
     1013 CALL                             R8 0 1
     1014 SETTABLEKS                       R8 R4 K299 ["FFlagAssistantGen3DImagePreviewTelemetry"]
     1016 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1018 LOADK                            R9 K300 ["AssistantGen3DTelemetryV2"]
     1019 CALL                             R8 1 1
     1020 CALL                             R8 0 1
     1021 SETTABLEKS                       R8 R4 K301 ["FFlagAssistantGen3DTelemetryV2"]
     1023 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1025 LOADK                            R9 K302 ["AssistantGenerateLayoutCalloutCancel"]
     1026 CALL                             R8 1 1
     1027 CALL                             R8 0 1
     1028 SETTABLEKS                       R8 R4 K303 ["FFlagAssistantGenerateLayoutCalloutCancel"]
     1030 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1032 LOADK                            R9 K304 ["AssistantGenerateLayoutTool"]
     1033 CALL                             R8 1 1
     1034 CALL                             R8 0 1
     1035 SETTABLEKS                       R8 R4 K305 ["FFlagAssistantGenerateLayoutTool"]
     1037 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1039 LOADK                            R9 K306 ["AssistantGenerateSceneInputValidation"]
     1040 CALL                             R8 1 1
     1041 CALL                             R8 0 1
     1042 SETTABLEKS                       R8 R4 K307 ["FFlagAssistantGenerateSceneInputValidation"]
     1044 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1046 LOADK                            R9 K308 ["AssistantGenerateSceneMeshGenToggle"]
     1047 CALL                             R8 1 1
     1048 CALL                             R8 0 1
     1049 SETTABLEKS                       R8 R4 K309 ["FFlagAssistantGenerateSceneMeshGenToggle"]
     1051 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1053 LOADK                            R9 K310 ["AssistantGenerateSceneQuality"]
     1054 CALL                             R8 1 1
     1055 CALL                             R8 0 1
     1056 SETTABLEKS                       R8 R4 K311 ["FFlagAssistantGenerateSceneQuality"]
     1058 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1060 LOADK                            R9 K312 ["AssistantGrepSearchKeepEmptyLines"]
     1061 CALL                             R8 1 1
     1062 CALL                             R8 0 1
     1063 SETTABLEKS                       R8 R4 K313 ["FFlagAssistantGrepSearchKeepEmptyLines"]
     1065 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1067 LOADK                            R9 K314 ["AssistantHideContent"]
     1068 CALL                             R8 1 1
     1069 CALL                             R8 0 1
     1070 SETTABLEKS                       R8 R4 K315 ["FFlagAssistantHideContent"]
     1072 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1074 LOADK                            R9 K316 ["AssistantAddPaddingToFillRow"]
     1075 CALL                             R8 1 1
     1076 CALL                             R8 0 1
     1077 SETTABLEKS                       R8 R4 K317 ["FFlagAssistantAddPaddingToFillRow"]
     1079 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1081 LOADK                            R9 K318 ["AssistantHidePinForBuild"]
     1082 CALL                             R8 1 1
     1083 CALL                             R8 0 1
     1084 SETTABLEKS                       R8 R4 K319 ["FFlagAssistantHidePinForBuild"]
     1086 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1088 LOADK                            R9 K320 ["AssistantHintMultiEditOverExecLuau"]
     1089 CALL                             R8 1 1
     1090 CALL                             R8 0 1
     1091 SETTABLEKS                       R8 R4 K321 ["FFlagAssistantHintMultiEditOverExecLuau"]
     1093 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1095 LOADK                            R9 K322 ["AssistantHttpGetAnyTermQuery"]
     1096 CALL                             R8 1 1
     1097 CALL                             R8 0 1
     1098 SETTABLEKS                       R8 R4 K323 ["FFlagAssistantHttpGetAnyTermQuery"]
     1100 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1102 LOADK                            R9 K324 ["AssistantImageGenAbortPollOn4xx"]
     1103 CALL                             R8 1 1
     1104 CALL                             R8 0 1
     1105 SETTABLEKS                       R8 R4 K325 ["FFlagAssistantImageGenAbortPollOn4xx"]
     1107 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1109 LOADK                            R9 K326 ["AssistantImageGenImageAssetUpload"]
     1110 CALL                             R8 1 1
     1111 CALL                             R8 0 1
     1112 SETTABLEKS                       R8 R4 K327 ["FFlagAssistantImageGenImageAssetUpload"]
     1114 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1116 LOADK                            R9 K328 ["AssistantImageSelectionWizardModeMeshGen"]
     1117 CALL                             R8 1 1
     1118 CALL                             R8 0 1
     1119 SETTABLEKS                       R8 R4 K329 ["FFlagAssistantImageSelectionWizardModeMeshGen"]
     1121 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1123 LOADK                            R9 K330 ["AssistantImageSelectionWizardModePrimitiveGen"]
     1124 CALL                             R8 1 1
     1125 CALL                             R8 0 1
     1126 SETTABLEKS                       R8 R4 K331 ["FFlagAssistantImageSelectionWizardModePrimitiveGen"]
     1128 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1130 LOADK                            R9 K332 ["AssistantImageSelectionWizardModeTextureGen"]
     1131 CALL                             R8 1 1
     1132 CALL                             R8 0 1
     1133 SETTABLEKS                       R8 R4 K333 ["FFlagAssistantImageSelectionWizardModeTextureGen"]
     1135 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1137 LOADK                            R9 K334 ["AssistantIncorrectAttachPrimGenImageToInput"]
     1138 CALL                             R8 1 1
     1139 CALL                             R8 0 1
     1140 SETTABLEKS                       R8 R4 K335 ["FFlagAssistantIncorrectAttachPrimGenImageToInput"]
     1142 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1144 LOADK                            R9 K336 ["AssistantInsertAssetSandboxProceduralModels"]
     1145 CALL                             R8 1 1
     1146 CALL                             R8 0 1
     1147 SETTABLEKS                       R8 R4 K337 ["FFlagAssistantInsertAssetSandboxProceduralModels"]
     1149 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1151 LOADK                            R9 K338 ["AssistantInsertAssetSandboxRemoveLoadOwnedAsset"]
     1152 CALL                             R8 1 1
     1153 CALL                             R8 0 1
     1154 SETTABLEKS                       R8 R4 K339 ["FFlagAssistantInsertAssetSandboxRemoveLoadOwnedAsset"]
     1156 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1158 LOADK                            R9 K340 ["AssistantInsertAssetSandboxScripts"]
     1159 CALL                             R8 1 1
     1160 CALL                             R8 0 1
     1161 SETTABLEKS                       R8 R4 K341 ["FFlagAssistantInsertAssetSandboxScripts"]
     1163 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1165 LOADK                            R9 K342 ["AssistantJobWaitExternalMcp"]
     1166 CALL                             R8 1 1
     1167 CALL                             R8 0 1
     1168 SETTABLEKS                       R8 R4 K343 ["FFlagAssistantJobWaitExternalMcp"]
     1170 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1172 LOADK                            R9 K344 ["AssistantKeepToolConfirmationForRemoteService"]
     1173 CALL                             R8 1 1
     1174 CALL                             R8 0 1
     1175 SETTABLEKS                       R8 R4 K345 ["FFlagAssistantKeepToolConfirmationForRemoteService"]
     1177 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1179 LOADK                            R9 K346 ["AssistantListPluginGuisTool"]
     1180 CALL                             R8 1 1
     1181 CALL                             R8 0 1
     1182 SETTABLEKS                       R8 R4 K347 ["FFlagAssistantListPluginGuisTool"]
     1184 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1186 LOADK                            R9 K348 ["AssistantMarkdownStreaming"]
     1187 CALL                             R8 1 1
     1188 CALL                             R8 0 1
     1189 SETTABLEKS                       R8 R4 K349 ["FFlagAssistantMarkdownStreaming"]
     1191 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1193 LOADK                            R9 K350 ["AssistantMcpClosePlaceDiscardUnsaved"]
     1194 CALL                             R8 1 1
     1195 CALL                             R8 0 1
     1196 SETTABLEKS                       R8 R4 K351 ["FFlagAssistantMcpClosePlaceDiscardUnsaved"]
     1198 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1200 LOADK                            R9 K352 ["AssistantMcpImageGenShortcut"]
     1201 CALL                             R8 1 1
     1202 CALL                             R8 0 1
     1203 SETTABLEKS                       R8 R4 K353 ["FFlagAssistantMcpImageGenShortcut"]
     1205 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1207 LOADK                            R9 K354 ["AssistantMcpListPlaceTool"]
     1208 CALL                             R8 1 1
     1209 CALL                             R8 0 1
     1210 SETTABLEKS                       R8 R4 K355 ["FFlagAssistantMcpListPlaceTool"]
     1212 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1214 LOADK                            R9 K356 ["AssistantMcpListSkillsTool"]
     1215 CALL                             R8 1 1
     1216 CALL                             R8 0 1
     1217 SETTABLEKS                       R8 R4 K357 ["FFlagAssistantMcpListSkillsTool"]
     1219 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1221 LOADK                            R9 K358 ["AssistantMcpListStudiosFullPath"]
     1222 CALL                             R8 1 1
     1223 CALL                             R8 0 1
     1224 SETTABLEKS                       R8 R4 K359 ["FFlagAssistantMcpListStudiosFullPath"]
     1226 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1228 LOADK                            R9 K360 ["AssistantMcpListStudiosTool"]
     1229 CALL                             R8 1 1
     1230 CALL                             R8 0 1
     1231 SETTABLEKS                       R8 R4 K361 ["FFlagAssistantMcpListStudiosTool"]
     1233 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1235 LOADK                            R9 K362 ["AssistantMcpPermissionTools"]
     1236 CALL                             R8 1 1
     1237 CALL                             R8 0 1
     1238 SETTABLEKS                       R8 R4 K363 ["FFlagAssistantMcpPermissionTools"]
     1240 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1242 LOADK                            R9 K364 ["AssistantMcpRobloxSkillToolNames"]
     1243 CALL                             R8 1 1
     1244 CALL                             R8 0 1
     1245 SETTABLEKS                       R8 R4 K365 ["FFlagAssistantMcpRobloxSkillToolNames"]
     1247 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1249 LOADK                            R9 K366 ["AssistantMcpSubmitFeedbackTool"]
     1250 CALL                             R8 1 1
     1251 CALL                             R8 0 1
     1252 SETTABLEKS                       R8 R4 K367 ["FFlagAssistantMcpSubmitFeedbackTool"]
     1254 GETTABLEKS                       R9 R3 K16 ["createGetFFlag"]
     1256 LOADK                            R10 K368 ["AssistantMcpCapturePerTurn"]
     1257 CALL                             R9 1 1
     1258 CALL                             R9 0 1
     1259 AND                              R8 R9 R7
     1260 SETTABLEKS                       R8 R4 K369 ["FFlagAssistantMcpCapturePerTurn"]
     1262 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1264 LOADK                            R9 K370 ["MCPWebSocketRetryOnStartError"]
     1265 CALL                             R8 1 1
     1266 CALL                             R8 0 1
     1267 JUMPIFNOT                        R8 ; [+5]
     1268 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1270 LOADK                            R9 K371 ["AssistantMCPProxyAuthRejectedWarn"]
     1271 CALL                             R8 1 1
     1272 CALL                             R8 0 1
     1273 SETTABLEKS                       R8 R4 K372 ["FFlagAssistantMCPProxyAuthRejectedWarn"]
     1275 GETTABLEKS                       R9 R3 K16 ["createGetFFlag"]
     1277 LOADK                            R10 K373 ["AssistantMCPVideoCapture"]
     1278 CALL                             R9 1 1
     1279 CALL                             R9 0 1
     1280 AND                              R8 R9 R6
     1281 SETTABLEKS                       R8 R4 K374 ["FFlagAssistantMCPVideoCapture"]
     1283 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1285 LOADK                            R9 K375 ["AssistantMeshGenAutoExpandCollapse"]
     1286 CALL                             R8 1 1
     1287 CALL                             R8 0 1
     1288 SETTABLEKS                       R8 R4 K376 ["FFlagAssistantMeshGenAutoExpandCollapse"]
     1290 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1292 LOADK                            R9 K377 ["AssistantMeshGenHintImage"]
     1293 CALL                             R8 1 1
     1294 CALL                             R8 0 1
     1295 SETTABLEKS                       R8 R4 K378 ["FFlagAssistantMeshGenHintImage"]
     1297 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1299 LOADK                            R9 K379 ["AssistantMeshGenImageGenPromptTemplateEnabled"]
     1300 CALL                             R8 1 1
     1301 CALL                             R8 0 1
     1302 SETTABLEKS                       R8 R4 K380 ["FFlagAssistantMeshGenImageGenPromptTemplateEnabled"]
     1304 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1306 LOADK                            R9 K381 ["AssistantMeshGenRemoveAdminOptions"]
     1307 CALL                             R8 1 1
     1308 CALL                             R8 0 1
     1309 SETTABLEKS                       R8 R4 K382 ["FFlagAssistantMeshGenRemoveAdminOptions"]
     1311 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1313 LOADK                            R9 K383 ["AssistantMeshGenSharedPlacement"]
     1314 CALL                             R8 1 1
     1315 CALL                             R8 0 1
     1316 SETTABLEKS                       R8 R4 K384 ["FFlagAssistantMeshGenSharedPlacement"]
     1318 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1320 LOADK                            R9 K385 ["AssistantMultiEditExternalClient"]
     1321 CALL                             R8 1 1
     1322 CALL                             R8 0 1
     1323 SETTABLEKS                       R8 R4 K386 ["FFlagAssistantMultiEditExternalClient"]
     1325 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1327 LOADK                            R9 K387 ["AssistantNumberRowPartialInput"]
     1328 CALL                             R8 1 1
     1329 CALL                             R8 0 1
     1330 SETTABLEKS                       R8 R4 K388 ["FFlagAssistantNumberRowPartialInput"]
     1332 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1334 LOADK                            R9 K389 ["AssistantOmitSlashToolCallDroppedFields"]
     1335 CALL                             R8 1 1
     1336 CALL                             R8 0 1
     1337 SETTABLEKS                       R8 R4 K390 ["FFlagAssistantOmitSlashToolCallDroppedFields"]
     1339 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1341 LOADK                            R9 K391 ["AssistantOpenCloudInvokeFormFieldsAndBlocks"]
     1342 CALL                             R8 1 1
     1343 CALL                             R8 0 1
     1344 SETTABLEKS                       R8 R4 K392 ["FFlagAssistantOpenCloudInvokeFormFieldsAndBlocks"]
     1346 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1348 LOADK                            R9 K393 ["AssistantOpenCloudInvokeTool2"]
     1349 CALL                             R8 1 1
     1350 CALL                             R8 0 1
     1351 SETTABLEKS                       R8 R4 K394 ["FFlagAssistantOpenCloudInvokeTool"]
     1353 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1355 LOADK                            R9 K395 ["AssistantPinForBuildUI"]
     1356 CALL                             R8 1 1
     1357 CALL                             R8 0 1
     1358 SETTABLEKS                       R8 R4 K396 ["FFlagAssistantPinForBuildUI"]
     1360 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1362 LOADK                            R9 K397 ["AssistantPlanRevisionList"]
     1363 CALL                             R8 1 1
     1364 CALL                             R8 0 1
     1365 SETTABLEKS                       R8 R4 K398 ["FFlagAssistantPlanRevisionList"]
     1367 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1369 LOADK                            R9 K399 ["AssistantPlaytestContext"]
     1370 CALL                             R8 1 1
     1371 CALL                             R8 0 1
     1372 SETTABLEKS                       R8 R4 K400 ["FFlagAssistantPlaytestContext"]
     1374 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1376 LOADK                            R9 K401 ["AssistantPlaytestKGEnabled"]
     1377 CALL                             R8 1 1
     1378 CALL                             R8 0 1
     1379 SETTABLEKS                       R8 R4 K402 ["FFlagAssistantPlaytestKGEnabled"]
     1381 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1383 LOADK                            R9 K403 ["AssistantPlaytestToolFix"]
     1384 CALL                             R8 1 1
     1385 CALL                             R8 0 1
     1386 SETTABLEKS                       R8 R4 K404 ["FFlagAssistantPlaytestToolFix"]
     1388 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1390 LOADK                            R9 K405 ["AssistantPromptHistoryFromConversation"]
     1391 CALL                             R8 1 1
     1392 CALL                             R8 0 1
     1393 SETTABLEKS                       R8 R4 K406 ["FFlagAssistantPromptHistoryFromConversation"]
     1395 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1397 LOADK                            R9 K407 ["AssistantPromptModeratedError"]
     1398 CALL                             R8 1 1
     1399 CALL                             R8 0 1
     1400 SETTABLEKS                       R8 R4 K408 ["FFlagAssistantPromptModeratedError"]
     1402 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1404 LOADK                            R9 K409 ["AssistantReadFileRejectRangeWithEntireFile"]
     1405 CALL                             R8 1 1
     1406 CALL                             R8 0 1
     1407 SETTABLEKS                       R8 R4 K410 ["FFlagAssistantReadFileRejectRangeWithEntireFile"]
     1409 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1411 LOADK                            R9 K411 ["AssistantRemoveWaitForPendingSavesOnDestroy"]
     1412 CALL                             R8 1 1
     1413 CALL                             R8 0 1
     1414 SETTABLEKS                       R8 R4 K412 ["FFlagAssistantRemoveWaitForPendingSavesOnDestroy"]
     1416 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1418 LOADK                            R9 K413 ["AssistantRestoreCameraStateInExec"]
     1419 CALL                             R8 1 1
     1420 CALL                             R8 0 1
     1421 SETTABLEKS                       R8 R4 K414 ["FFlagAssistantRestoreCameraStateInExec"]
     1423 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1425 LOADK                            R9 K415 ["AssistantRestoreCameraStateInExecWarn"]
     1426 CALL                             R8 1 1
     1427 CALL                             R8 0 1
     1428 SETTABLEKS                       R8 R4 K416 ["FFlagAssistantRestoreCameraStateInExecWarn"]
     1430 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1432 LOADK                            R9 K417 ["AssistantRestoreMostRecentThread"]
     1433 CALL                             R8 1 1
     1434 CALL                             R8 0 1
     1435 SETTABLEKS                       R8 R4 K418 ["FFlagAssistantRestoreMostRecentThread"]
     1437 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1439 LOADK                            R9 K419 ["AssistantSavePlaceTool"]
     1440 CALL                             R8 1 1
     1441 CALL                             R8 0 1
     1442 SETTABLEKS                       R8 R4 K420 ["FFlagAssistantSavePlaceTool"]
     1444 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1446 LOADK                            R9 K421 ["AssistantMcpOpenPlaceTool"]
     1447 CALL                             R8 1 1
     1448 CALL                             R8 0 1
     1449 JUMPIFNOT                        R8 ; [+5]
     1450 GETTABLEKS                       R8 R4 K361 ["FFlagAssistantMcpListStudiosTool"]
     1452 JUMPIFNOT                        R8 ; [+2]
     1453 GETTABLEKS                       R8 R4 K420 ["FFlagAssistantSavePlaceTool"]
     1455 SETTABLEKS                       R8 R4 K422 ["FFlagAssistantMcpOpenPlaceTool"]
     1457 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1459 LOADK                            R9 K423 ["AssistantScreenCaptureFailFast"]
     1460 CALL                             R8 1 1
     1461 CALL                             R8 0 1
     1462 SETTABLEKS                       R8 R4 K424 ["FFlagAssistantScreenCaptureFailFast"]
     1464 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1466 LOADK                            R9 K425 ["AssistantScreenCaptureSubagentPluginGuis"]
     1467 CALL                             R8 1 1
     1468 CALL                             R8 0 1
     1469 SETTABLEKS                       R8 R4 K426 ["FFlagAssistantScreenCaptureSubagentPluginGuis"]
     1471 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1473 LOADK                            R9 K427 ["AssistantScreenCaptureTargetDataModel"]
     1474 CALL                             R8 1 1
     1475 CALL                             R8 0 1
     1476 SETTABLEKS                       R8 R4 K428 ["FFlagAssistantScreenCaptureTargetDataModel"]
     1478 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1480 LOADK                            R9 K429 ["AssistantScrollableAskInputForm"]
     1481 CALL                             R8 1 1
     1482 CALL                             R8 0 1
     1483 SETTABLEKS                       R8 R4 K430 ["FFlagAssistantScrollableAskInputForm"]
     1485 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1487 LOADK                            R9 K431 ["AssistantSegmentationBridge"]
     1488 CALL                             R8 1 1
     1489 CALL                             R8 0 1
     1490 SETTABLEKS                       R8 R4 K432 ["FFlagAssistantSegmentationBridge"]
     1492 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1494 LOADK                            R9 K433 ["AssistantSegmentationUIFixes"]
     1495 CALL                             R8 1 1
     1496 CALL                             R8 0 1
     1497 SETTABLEKS                       R8 R4 K434 ["FFlagAssistantSegmentationUIFixes"]
     1499 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1501 LOADK                            R9 K435 ["AssistantSegmentMeshCleanupWorldWrapper"]
     1502 CALL                             R8 1 1
     1503 CALL                             R8 0 1
     1504 SETTABLEKS                       R8 R4 K436 ["FFlagAssistantSegmentMeshCleanupWorldWrapper"]
     1506 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1508 LOADK                            R9 K437 ["AssistantSegmentMeshTool"]
     1509 CALL                             R8 1 1
     1510 CALL                             R8 0 1
     1511 SETTABLEKS                       R8 R4 K438 ["FFlagAssistantSegmentMeshTool"]
     1513 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1515 LOADK                            R9 K439 ["AssistantSegmentMeshUseSourceMeshCFrame"]
     1516 CALL                             R8 1 1
     1517 CALL                             R8 0 1
     1518 SETTABLEKS                       R8 R4 K440 ["FFlagAssistantSegmentMeshUseSourceMeshCFrame"]
     1520 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1522 LOADK                            R9 K441 ["AssistantSelectionContext"]
     1523 CALL                             R8 1 1
     1524 CALL                             R8 0 1
     1525 SETTABLEKS                       R8 R4 K442 ["FFlagAssistantSelectionContext"]
     1527 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1529 LOADK                            R9 K443 ["AssistantSharedVector3Input"]
     1530 CALL                             R8 1 1
     1531 CALL                             R8 0 1
     1532 SETTABLEKS                       R8 R4 K444 ["FFlagAssistantSharedVector3Input"]
     1534 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1536 LOADK                            R9 K445 ["AssistantShorterCapturePluginGuiDescription"]
     1537 CALL                             R8 1 1
     1538 CALL                             R8 0 1
     1539 SETTABLEKS                       R8 R4 K446 ["FFlagAssistantShorterCapturePluginGuiDescription"]
     1541 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1543 LOADK                            R9 K447 ["AssistantSkillsButtonLoading"]
     1544 CALL                             R8 1 1
     1545 CALL                             R8 0 1
     1546 SETTABLEKS                       R8 R4 K448 ["FFlagAssistantSkillsButtonLoading"]
     1548 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1550 LOADK                            R9 K449 ["AssistantSkillsShowDisabled"]
     1551 CALL                             R8 1 1
     1552 CALL                             R8 0 1
     1553 SETTABLEKS                       R8 R4 K450 ["FFlagAssistantSkillsShowDisabled"]
     1555 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1557 LOADK                            R9 K451 ["AssistantSkillToolNameReplace"]
     1558 CALL                             R8 1 1
     1559 CALL                             R8 0 1
     1560 SETTABLEKS                       R8 R4 K452 ["FFlagAssistantSkillToolNameReplace"]
     1562 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1564 LOADK                            R9 K453 ["AssistantSlashCommandStepBackNavigation"]
     1565 CALL                             R8 1 1
     1566 CALL                             R8 0 1
     1567 SETTABLEKS                       R8 R4 K454 ["FFlagAssistantSlashCommandStepBackNavigation"]
     1569 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1571 LOADK                            R9 K455 ["AssistantSlashToolNameAndError"]
     1572 CALL                             R8 1 1
     1573 CALL                             R8 0 1
     1574 SETTABLEKS                       R8 R4 K456 ["FFlagAssistantSlashToolNameAndError"]
     1576 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1578 LOADK                            R9 K457 ["AssistantSmallerSettingsButtons"]
     1579 LOADB                            R10 0
     1580 CALL                             R8 2 1
     1581 CALL                             R8 0 1
     1582 SETTABLEKS                       R8 R4 K458 ["FFlagAssistantSmallerSettingsButtons"]
     1584 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1586 LOADK                            R9 K459 ["AssistantStartStopPlayBusyCheck"]
     1587 CALL                             R8 1 1
     1588 CALL                             R8 0 1
     1589 SETTABLEKS                       R8 R4 K460 ["FFlagAssistantStartStopPlayBusyCheck"]
     1591 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1593 LOADK                            R9 K461 ["AssistantStartStopPlayTeamTest"]
     1594 CALL                             R8 1 1
     1595 CALL                             R8 0 1
     1596 SETTABLEKS                       R8 R4 K462 ["FFlagAssistantStartStopPlayTeamTest"]
     1598 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1600 LOADK                            R9 K463 ["AssistantTestLLMPreserveThinking"]
     1601 LOADB                            R10 1
     1602 CALL                             R8 2 1
     1603 CALL                             R8 0 1
     1604 SETTABLEKS                       R8 R4 K464 ["FFlagAssistantTestLLMPreserveThinking"]
     1606 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1608 LOADK                            R9 K465 ["AssistantTestLLMThinkingEnabled"]
     1609 LOADB                            R10 1
     1610 CALL                             R8 2 1
     1611 CALL                             R8 0 1
     1612 SETTABLEKS                       R8 R4 K466 ["FFlagAssistantTestLLMThinkingEnabled"]
     1614 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1616 LOADK                            R9 K467 ["AssistantSceneGenImageAssetUpload"]
     1617 CALL                             R8 1 1
     1618 CALL                             R8 0 1
     1619 SETTABLEKS                       R8 R4 K468 ["FFlagAssistantSceneGenImageAssetUpload"]
     1621 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1623 LOADK                            R9 K469 ["AssistantTextureGenAutoSelectView"]
     1624 CALL                             R8 1 1
     1625 CALL                             R8 0 1
     1626 SETTABLEKS                       R8 R4 K470 ["FFlagAssistantTextureGenAutoSelectView"]
     1628 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1630 LOADK                            R9 K471 ["AssistantTextureGenHintImageAssetUpload"]
     1631 CALL                             R8 1 1
     1632 CALL                             R8 0 1
     1633 SETTABLEKS                       R8 R4 K472 ["FFlagAssistantTextureGenHintImageAssetUpload"]
     1635 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1637 LOADK                            R9 K473 ["AssistantTextureGenMcpPreviewReference"]
     1638 CALL                             R8 1 1
     1639 CALL                             R8 0 1
     1640 SETTABLEKS                       R8 R4 K474 ["FFlagAssistantTextureGenMcpPreviewReference"]
     1642 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1644 LOADK                            R9 K475 ["AssistantTextureGenMcpQualityAutoView"]
     1645 CALL                             R8 1 1
     1646 CALL                             R8 0 1
     1647 SETTABLEKS                       R8 R4 K476 ["FFlagAssistantTextureGenMcpQualityAutoView"]
     1649 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1651 LOADK                            R9 K477 ["AssistantTextureGenModelSelection"]
     1652 CALL                             R8 1 1
     1653 CALL                             R8 0 1
     1654 SETTABLEKS                       R8 R4 K478 ["FFlagAssistantTextureGenModelSelection"]
     1656 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1658 LOADK                            R9 K479 ["AssistantTextureGenTool"]
     1659 CALL                             R8 1 1
     1660 CALL                             R8 0 1
     1661 SETTABLEKS                       R8 R4 K480 ["FFlagAssistantTextureGenTool"]
     1663 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1665 LOADK                            R9 K481 ["AssistantTextureGenUseSourceMeshCFrame"]
     1666 CALL                             R8 1 1
     1667 CALL                             R8 0 1
     1668 SETTABLEKS                       R8 R4 K482 ["FFlagAssistantTextureGenUseSourceMeshCFrame"]
     1670 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1672 LOADK                            R9 K483 ["AssistantTexturePreviewImageAssetUpload"]
     1673 CALL                             R8 1 1
     1674 CALL                             R8 0 1
     1675 SETTABLEKS                       R8 R4 K484 ["FFlagAssistantTexturePreviewImageAssetUpload"]
     1677 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1679 LOADK                            R9 K485 ["AssistantToolPermissionQuestion"]
     1680 CALL                             R8 1 1
     1681 CALL                             R8 0 1
     1682 SETTABLEKS                       R8 R4 K486 ["FFlagAssistantToolPermissionQuestion"]
     1684 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1686 LOADK                            R9 K487 ["AssistantToolSkillDescriptions"]
     1687 CALL                             R8 1 1
     1688 CALL                             R8 0 1
     1689 SETTABLEKS                       R8 R4 K488 ["FFlagAssistantToolSkillDescriptions"]
     1691 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1693 LOADK                            R9 K489 ["AssistantTruncatePrimGenHeader"]
     1694 CALL                             R8 1 1
     1695 CALL                             R8 0 1
     1696 SETTABLEKS                       R8 R4 K490 ["FFlagAssistantTruncatePrimGenHeader"]
     1698 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1700 LOADK                            R9 K491 ["AssistantUntitledChatPlaceholder"]
     1701 CALL                             R8 1 1
     1702 CALL                             R8 0 1
     1703 SETTABLEKS                       R8 R4 K492 ["FFlagAssistantUntitledChatPlaceholder"]
     1705 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1707 LOADK                            R9 K493 ["AssistantUseFoundationOverflowMenu"]
     1708 LOADB                            R10 0
     1709 CALL                             R8 2 1
     1710 CALL                             R8 0 1
     1711 SETTABLEKS                       R8 R4 K494 ["FFlagAssistantUseFoundationOverflowMenu"]
     1713 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1715 LOADK                            R9 K495 ["AssistantUseFoundationTextArea"]
     1716 CALL                             R8 1 1
     1717 CALL                             R8 0 1
     1718 SETTABLEKS                       R8 R4 K496 ["FFlagAssistantUseFoundationTextArea"]
     1720 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1722 LOADK                            R9 K497 ["AssistantUseNewTags"]
     1723 CALL                             R8 1 1
     1724 CALL                             R8 0 1
     1725 SETTABLEKS                       R8 R4 K498 ["FFlagAssistantUseNewTags"]
     1727 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1729 LOADK                            R9 K499 ["AssistantUseRemoteService2"]
     1730 CALL                             R8 1 1
     1731 CALL                             R8 0 1
     1732 SETTABLEKS                       R8 R4 K500 ["FFlagAssistantUseRemoteService"]
     1734 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1736 LOADK                            R9 K501 ["AssistantUseRemoteServiceExp"]
     1737 CALL                             R8 1 1
     1738 CALL                             R8 0 1
     1739 SETTABLEKS                       R8 R4 K502 ["FFlagAssistantUseRemoteServiceExp"]
     1741 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1743 LOADK                            R9 K503 ["AssistantUseVariantHttpTransport"]
     1744 CALL                             R8 1 1
     1745 CALL                             R8 0 1
     1746 SETTABLEKS                       R8 R4 K504 ["FFlagAssistantUseVariantHttpTransport"]
     1748 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1750 LOADK                            R9 K505 ["AssistantUserInputPluginGuiTarget"]
     1751 CALL                             R8 1 1
     1752 CALL                             R8 0 1
     1753 SETTABLEKS                       R8 R4 K506 ["FFlagAssistantUserInputPluginGuiTarget"]
     1755 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1757 LOADK                            R9 K507 ["AssistantVersionMismatchWarning"]
     1758 CALL                             R8 1 1
     1759 CALL                             R8 0 1
     1760 SETTABLEKS                       R8 R4 K508 ["FFlagAssistantVersionMismatchWarning"]
     1762 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1764 LOADK                            R9 K509 ["AssistantVideoCaptureTool"]
     1765 CALL                             R8 1 1
     1766 CALL                             R8 0 1
     1767 SETTABLEKS                       R8 R4 K510 ["FFlagAssistantVideoCaptureTool"]
     1769 GETTABLEKS                       R9 R3 K16 ["createGetFFlag"]
     1771 LOADK                            R10 K511 ["AssistantVirtualInputEnabled"]
     1772 CALL                             R9 1 1
     1773 CALL                             R9 0 1
     1774 AND                              R8 R9 R5
     1775 SETTABLEKS                       R8 R4 K512 ["FFlagAssistantVirtualInputEnabled"]
     1777 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1779 LOADK                            R9 K513 ["AvatarPreviewerAvatarCreationDefaultBodyOnly"]
     1780 CALL                             R8 1 1
     1781 CALL                             R8 0 1
     1782 SETTABLEKS                       R8 R4 K514 ["FFlagAvatarPreviewerAvatarCreationDefaultBodyOnly"]
     1784 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1786 LOADK                            R9 K515 ["AvatarPreviewerAvatarCreationDynamicHeadOff"]
     1787 CALL                             R8 1 1
     1788 CALL                             R8 0 1
     1789 SETTABLEKS                       R8 R4 K516 ["FFlagAvatarPreviewerAvatarCreationDynamicHeadOff"]
     1791 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1793 LOADK                            R9 K517 ["AvatarPreviewerAvatarCreationDynamicHeadOption"]
     1794 CALL                             R8 1 1
     1795 CALL                             R8 0 1
     1796 SETTABLEKS                       R8 R4 K518 ["FFlagAvatarPreviewerAvatarCreationDynamicHeadOption"]
     1798 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1800 LOADK                            R9 K519 ["AvatarPreviewerAvatarCreationR15PlusOn"]
     1801 CALL                             R8 1 1
     1802 CALL                             R8 0 1
     1803 SETTABLEKS                       R8 R4 K520 ["FFlagAvatarPreviewerAvatarCreationR15PlusOn"]
     1805 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1807 LOADK                            R9 K521 ["AvatarPreviewerAvatarCreationR15PlusOption"]
     1808 CALL                             R8 1 1
     1809 CALL                             R8 0 1
     1810 SETTABLEKS                       R8 R4 K522 ["FFlagAvatarPreviewerAvatarCreationR15PlusOption"]
     1812 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1814 LOADK                            R9 K523 ["DebugAssistantAgentSpecPicker"]
     1815 CALL                             R8 1 1
     1816 CALL                             R8 0 1
     1817 SETTABLEKS                       R8 R4 K524 ["FFlagDebugAssistantAgentSpecPicker"]
     1819 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1821 LOADK                            R9 K525 ["DebugAssistantEval"]
     1822 CALL                             R8 1 1
     1823 CALL                             R8 0 1
     1824 SETTABLEKS                       R8 R4 K526 ["FFlagDebugAssistantEval"]
     1826 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1828 LOADK                            R9 K527 ["DebugAssistantMcpCaptureLogging"]
     1829 CALL                             R8 1 1
     1830 CALL                             R8 0 1
     1831 SETTABLEKS                       R8 R4 K528 ["FFlagDebugAssistantMcpCaptureLogging"]
     1833 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1835 LOADK                            R9 K529 ["DebugAssistantMultiPlayerAgentsLog"]
     1836 CALL                             R8 1 1
     1837 CALL                             R8 0 1
     1838 SETTABLEKS                       R8 R4 K530 ["FFlagDebugAssistantMultiPlayerAgentsLog"]
     1840 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1842 LOADK                            R9 K531 ["DebugEnableTestLLMAdapter"]
     1843 CALL                             R8 1 1
     1844 CALL                             R8 0 1
     1845 SETTABLEKS                       R8 R4 K532 ["FFlagDebugEnableTestLLMAdapter"]
     1847 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1849 LOADK                            R9 K533 ["DebugMockPrimitiveGenBackend"]
     1850 CALL                             R8 1 1
     1851 CALL                             R8 0 1
     1852 SETTABLEKS                       R8 R4 K534 ["FFlagDebugMockPrimitiveGenBackend"]
     1854 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1856 LOADK                            R9 K535 ["DisableMCPConnectionIndicator"]
     1857 CALL                             R8 1 1
     1858 CALL                             R8 0 1
     1859 SETTABLEKS                       R8 R4 K536 ["FFlagDisableMCPConnectionIndicator"]
     1861 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1863 LOADK                            R9 K537 ["FFlagDisableNavigationConfirmation"]
     1864 CALL                             R8 1 1
     1865 CALL                             R8 0 1
     1866 SETTABLEKS                       R8 R4 K537 ["FFlagDisableNavigationConfirmation"]
     1868 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1870 LOADK                            R9 K538 ["DisableNewSmartSize"]
     1871 CALL                             R8 1 1
     1872 CALL                             R8 0 1
     1873 SETTABLEKS                       R8 R4 K539 ["FFlagDisableNewSmartSize"]
     1875 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1877 LOADK                            R9 K540 ["DisableOldSmartSize"]
     1878 CALL                             R8 1 1
     1879 CALL                             R8 0 1
     1880 SETTABLEKS                       R8 R4 K541 ["FFlagDisableOldSmartSize"]
     1882 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1884 LOADK                            R9 K542 ["FFlagDisableStartStopPlayConfirmation"]
     1885 CALL                             R8 1 1
     1886 CALL                             R8 0 1
     1887 SETTABLEKS                       R8 R4 K542 ["FFlagDisableStartStopPlayConfirmation"]
     1889 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1891 LOADK                            R9 K543 ["FFlagDisableUserInputConfirmation"]
     1892 CALL                             R8 1 1
     1893 CALL                             R8 0 1
     1894 SETTABLEKS                       R8 R4 K543 ["FFlagDisableUserInputConfirmation"]
     1896 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1898 LOADK                            R9 K544 ["EnableAssistantImageUpload"]
     1899 CALL                             R8 1 1
     1900 CALL                             R8 0 1
     1901 SETTABLEKS                       R8 R4 K545 ["FFlagEnableAssistantImageUpload"]
     1903 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1905 LOADK                            R9 K546 ["EnablePlaytestSubagent"]
     1906 CALL                             R8 1 1
     1907 CALL                             R8 0 1
     1908 SETTABLEKS                       R8 R4 K547 ["FFlagEnablePlaytestSubagent"]
     1910 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1912 LOADK                            R9 K548 ["MarkdownTagFallbacks"]
     1913 CALL                             R8 1 1
     1914 CALL                             R8 0 1
     1915 SETTABLEKS                       R8 R4 K549 ["FFlagMarkdownTagFallbacks"]
     1917 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1919 LOADK                            R9 K550 ["MCPAssistantAzureOpenAI"]
     1920 CALL                             R8 1 1
     1921 CALL                             R8 0 1
     1922 SETTABLEKS                       R8 R4 K551 ["FFlagMCPAssistantAzureOpenAI"]
     1924 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1926 LOADK                            R9 K552 ["MCPAssistantManagementMenu5"]
     1927 CALL                             R8 1 1
     1928 CALL                             R8 0 1
     1929 SETTABLEKS                       R8 R4 K553 ["FFlagMCPAssistantManagementMenu"]
     1931 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1933 LOADK                            R9 K554 ["MCPAssistantOpenAIPreserveThinking"]
     1934 CALL                             R8 1 1
     1935 CALL                             R8 0 1
     1936 SETTABLEKS                       R8 R4 K555 ["FFlagMCPAssistantOpenAIPreserveThinking"]
     1938 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1940 LOADK                            R9 K556 ["MCPAssistantOpenAIThinkingEnabled"]
     1941 CALL                             R8 1 1
     1942 CALL                             R8 0 1
     1943 SETTABLEKS                       R8 R4 K557 ["FFlagMCPAssistantOpenAIThinkingEnabled"]
     1945 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1947 LOADK                            R9 K558 ["MCPClientCountAsASetting"]
     1948 CALL                             R8 1 1
     1949 CALL                             R8 0 1
     1950 SETTABLEKS                       R8 R4 K559 ["FFlagMCPClientCountAsASetting"]
     1952 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1954 LOADK                            R9 K560 ["MCPConnectionIndicatorTooltip"]
     1955 CALL                             R8 1 1
     1956 CALL                             R8 0 1
     1957 SETTABLEKS                       R8 R4 K561 ["FFlagMCPConnectionIndicatorTooltip"]
     1959 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1961 LOADK                            R9 K562 ["MCPContentNormalization"]
     1962 CALL                             R8 1 1
     1963 CALL                             R8 0 1
     1964 SETTABLEKS                       R8 R4 K563 ["FFlagMCPContentNormalization"]
     1966 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1968 LOADK                            R9 K564 ["MCPEnableToolDisabling"]
     1969 CALL                             R8 1 1
     1970 CALL                             R8 0 1
     1971 SETTABLEKS                       R8 R4 K565 ["FFlagMCPEnableToolDisabling"]
     1973 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1975 LOADK                            R9 K566 ["PlaytestVision"]
     1976 CALL                             R8 1 1
     1977 CALL                             R8 0 1
     1978 SETTABLEKS                       R8 R4 K567 ["FFlagPlaytestVision"]
     1980 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1982 LOADK                            R9 K568 ["PrimGenBetterErrorType"]
     1983 CALL                             R8 1 1
     1984 CALL                             R8 0 1
     1985 SETTABLEKS                       R8 R4 K569 ["FFlagPrimGenBetterErrorType"]
     1987 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1989 LOADK                            R9 K570 ["PrimGenImageGenPromptTemplateEnabled"]
     1990 CALL                             R8 1 1
     1991 CALL                             R8 0 1
     1992 SETTABLEKS                       R8 R4 K571 ["FFlagPrimGenImageGenPromptTemplateEnabled"]
     1994 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1996 LOADK                            R9 K572 ["PrimGenVerboseDmIsUnReachableMsg"]
     1997 CALL                             R8 1 1
     1998 CALL                             R8 0 1
     1999 SETTABLEKS                       R8 R4 K573 ["FFlagPrimGenVerboseDmIsUnReachableMsg"]
     2001 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2003 LOADK                            R9 K574 ["PrimGenVersionMismatchError"]
     2004 CALL                             R8 1 1
     2005 CALL                             R8 0 1
     2006 SETTABLEKS                       R8 R4 K575 ["FFlagPrimGenVersionMismatchError"]
     2008 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2010 LOADK                            R9 K576 ["PropertiesExposeContentView"]
     2011 CALL                             R8 1 1
     2012 CALL                             R8 0 1
     2013 SETTABLEKS                       R8 R4 K577 ["FFlagPropertiesExposeContentView"]
     2015 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2017 LOADK                            R9 K578 ["ScreenCaptureCamera"]
     2018 CALL                             R8 1 1
     2019 CALL                             R8 0 1
     2020 SETTABLEKS                       R8 R4 K579 ["FFlagScreenCaptureCamera"]
     2022 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2024 LOADK                            R9 K580 ["ScriptDebuggerServiceEnabled2"]
     2025 CALL                             R8 1 1
     2026 CALL                             R8 0 1
     2027 SETTABLEKS                       R8 R4 K581 ["FFlagScriptDebuggerServiceEnabled"]
     2029 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2031 LOADK                            R9 K582 ["StudioAssistantPermissionSaveCancelFrame"]
     2032 CALL                             R8 1 1
     2033 CALL                             R8 0 1
     2034 SETTABLEKS                       R8 R4 K583 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
     2036 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2038 LOADK                            R9 K584 ["StudioAssistantPermissionsFilter"]
     2039 CALL                             R8 1 1
     2040 CALL                             R8 0 1
     2041 SETTABLEKS                       R8 R4 K585 ["FFlagStudioAssistantPermissionsFilter"]
     2043 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2045 LOADK                            R9 K586 ["StudioAssistantPermissionsFilterInput"]
     2046 CALL                             R8 1 1
     2047 CALL                             R8 0 1
     2048 SETTABLEKS                       R8 R4 K587 ["FFlagStudioAssistantPermissionsFilterInput"]
     2050 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2052 LOADK                            R9 K588 ["StudioAssistantPermissionsFirstCategorySpacing"]
     2053 LOADB                            R10 0
     2054 CALL                             R8 2 1
     2055 CALL                             R8 0 1
     2056 SETTABLEKS                       R8 R4 K589 ["FFlagStudioAssistantPermissionsFirstCategorySpacing"]
     2058 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2060 LOADK                            R9 K590 ["StudioAssistantPermissionsHideAccountScopes"]
     2061 CALL                             R8 1 1
     2062 CALL                             R8 0 1
     2063 SETTABLEKS                       R8 R4 K591 ["FFlagStudioAssistantPermissionsHideAccountScopes"]
     2065 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2067 LOADK                            R9 K592 ["StudioAssistantPermissionsHideNetwork"]
     2068 CALL                             R8 1 1
     2069 CALL                             R8 0 1
     2070 SETTABLEKS                       R8 R4 K593 ["FFlagStudioAssistantPermissionsHideNetwork"]
     2072 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2074 LOADK                            R9 K594 ["StudioAssistantPermissionsLoadingSpinner"]
     2075 CALL                             R8 1 1
     2076 CALL                             R8 0 1
     2077 SETTABLEKS                       R8 R4 K595 ["FFlagStudioAssistantPermissionsLoadingSpinner"]
     2079 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2081 LOADK                            R9 K596 ["StudioAssistantPermissionsXSmallControls"]
     2082 LOADB                            R10 0
     2083 CALL                             R8 2 1
     2084 CALL                             R8 0 1
     2085 SETTABLEKS                       R8 R4 K597 ["FFlagStudioAssistantPermissionsXSmallControls"]
     2087 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2089 LOADK                            R9 K598 ["StudioAssistantPermissionsWildcardScopeBanner"]
     2090 CALL                             R8 1 1
     2091 CALL                             R8 0 1
     2092 SETTABLEKS                       R8 R4 K599 ["FFlagStudioAssistantPermissionsWildcardScopeBanner"]
     2094 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2096 LOADK                            R9 K600 ["StudioMCPListStudiosFanOut"]
     2097 CALL                             R8 1 1
     2098 CALL                             R8 0 1
     2099 SETTABLEKS                       R8 R4 K601 ["FFlagStudioMCPListStudiosFanOut"]
     2101 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2103 LOADK                            R9 K602 ["StudioMCPServerInstructions"]
     2104 CALL                             R8 1 1
     2105 CALL                             R8 0 1
     2106 SETTABLEKS                       R8 R4 K603 ["FFlagStudioMCPServerInstructions"]
     2108 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2110 LOADK                            R9 K604 ["SubagentScriptEditAutoConfirmation"]
     2111 CALL                             R8 1 1
     2112 CALL                             R8 0 1
     2113 SETTABLEKS                       R8 R4 K605 ["FFlagSubagentScriptEditAutoConfirmation"]
     2115 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     2117 LOADK                            R9 K606 ["Texture2ModelSupportBetaFeature"]
     2118 CALL                             R8 1 1
     2119 CALL                             R8 0 1
     2120 SETTABLEKS                       R8 R4 K607 ["FFlagTexture2ModelSupportBetaFeature"]
     2122 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2124 LOADK                            R9 K609 ["AmrAssetDependencyGrantEventTimeout"]
     2125 LOADN                            R10 40
     2126 CALL                             R8 2 1
     2127 CALL                             R8 0 1
     2128 SETTABLEKS                       R8 R4 K610 ["FIntAmrAssetDependencyGrantEventTimeout"]
     2130 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2132 LOADK                            R9 K611 ["AssistantAnimationGenLocalBendMaxFlexDegrees"]
     2133 LOADN                            R10 120
     2134 CALL                             R8 2 1
     2135 CALL                             R8 0 1
     2136 SETTABLEKS                       R8 R4 K612 ["FIntAssistantAnimationGenLocalBendMaxFlexDegrees"]
     2138 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2140 LOADK                            R9 K613 ["AssistantAnimationGenPluginMinDurationSeconds"]
     2141 LOADN                            R10 1
     2142 CALL                             R8 2 1
     2143 CALL                             R8 0 1
     2144 SETTABLEKS                       R8 R4 K614 ["FIntAssistantAnimationGenPluginMinDurationSeconds"]
     2146 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2148 LOADK                            R9 K615 ["AssistantAnimationGenPluginMaxDurationSeconds"]
     2149 LOADN                            R10 30
     2150 CALL                             R8 2 1
     2151 CALL                             R8 0 1
     2152 SETTABLEKS                       R8 R4 K616 ["FIntAssistantAnimationGenPluginMaxDurationSeconds"]
     2154 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2156 LOADK                            R9 K617 ["AssistantAnimationGenSolveRetargetedPoseMaxIterations"]
     2157 LOADN                            R10 5
     2158 CALL                             R8 2 1
     2159 CALL                             R8 0 1
     2160 SETTABLEKS                       R8 R4 K618 ["FIntAssistantAnimationGenSolveRetargetedPoseMaxIterations"]
     2162 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2164 LOADK                            R9 K619 ["AssistantAutoSaveInterval"]
     2165 LOADN                            R10 60
     2166 CALL                             R8 2 1
     2167 CALL                             R8 0 1
     2168 SETTABLEKS                       R8 R4 K620 ["FIntAssistantAutoSaveInterval"]
     2170 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2172 LOADK                            R9 K621 ["AssistantBestPracticesMaxCards"]
     2173 LOADN                            R10 15
     2174 CALL                             R8 2 1
     2175 CALL                             R8 0 1
     2176 SETTABLEKS                       R8 R4 K622 ["FIntAssistantBestPracticesMaxCards"]
     2178 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2180 LOADK                            R9 K623 ["AssistantCapturePluginGuiDelayFrames"]
     2181 LOADN                            R10 10
     2182 CALL                             R8 2 1
     2183 CALL                             R8 0 1
     2184 SETTABLEKS                       R8 R4 K624 ["FIntAssistantCapturePluginGuiDelayFrames"]
     2186 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2188 LOADK                            R9 K625 ["AssistantDebugToolMaxOutput"]
     2189 LOADN                            R10 20000
     2190 CALL                             R8 2 1
     2191 CALL                             R8 0 1
     2192 SETTABLEKS                       R8 R4 K626 ["FIntAssistantDebugToolMaxOutput"]
     2194 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2196 LOADK                            R9 K627 ["AssistantExecLuauMaxTimeoutSeconds"]
     2197 LOADN                            R10 900
     2198 CALL                             R8 2 1
     2199 CALL                             R8 0 1
     2200 SETTABLEKS                       R8 R4 K628 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
     2202 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2204 LOADK                            R9 K629 ["AssistantJobWaitDefaultTimeout"]
     2205 LOADN                            R10 600
     2206 CALL                             R8 2 1
     2207 CALL                             R8 0 1
     2208 SETTABLEKS                       R8 R4 K630 ["FIntAssistantJobWaitDefaultTimeout"]
     2210 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2212 LOADK                            R9 K631 ["AssistantJobWaitExternalMaxTimeout"]
     2213 LOADN                            R10 45
     2214 CALL                             R8 2 1
     2215 CALL                             R8 0 1
     2216 SETTABLEKS                       R8 R4 K632 ["FIntAssistantJobWaitExternalMaxTimeout"]
     2218 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2220 LOADK                            R9 K633 ["AssistantMaxDisplayTextChars"]
     2221 LOADK                            R10 K634 [100000]
     2222 CALL                             R8 2 1
     2223 CALL                             R8 0 1
     2224 SETTABLEKS                       R8 R4 K635 ["FIntAssistantMaxDisplayTextChars"]
     2226 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2228 LOADK                            R9 K636 ["AssistantMaxToolInputStringLen"]
     2229 LOADN                            R10 2000
     2230 CALL                             R8 2 1
     2231 CALL                             R8 0 1
     2232 SETTABLEKS                       R8 R4 K637 ["FIntAssistantMaxToolInputStringLen"]
     2234 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2236 LOADK                            R9 K638 ["AssistantMeshGenMaxTrianglesDefault"]
     2237 LOADN                            R10 10000
     2238 CALL                             R8 2 1
     2239 CALL                             R8 0 1
     2240 SETTABLEKS                       R8 R4 K639 ["FIntAssistantMeshGenMaxTrianglesDefault"]
     2242 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2244 LOADK                            R9 K640 ["AssistantMinPopoverHeight"]
     2245 LOADN                            R10 150
     2246 CALL                             R8 2 1
     2247 CALL                             R8 0 1
     2248 SETTABLEKS                       R8 R4 K641 ["FIntAssistantMinPopoverHeight"]
     2250 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2252 LOADK                            R9 K642 ["AssistantOpenCloudInvokeMaxFileSize"]
     2253 LOADK                            R10 K643 [20971520]
     2254 CALL                             R8 2 1
     2255 CALL                             R8 0 1
     2256 SETTABLEKS                       R8 R4 K644 ["FIntAssistantOpenCloudInvokeMaxFileSize"]
     2258 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2260 LOADK                            R9 K645 ["AssistantPersistenceMessageLoadLimit"]
     2261 LOADN                            R10 5
     2262 CALL                             R8 2 1
     2263 CALL                             R8 0 1
     2264 SETTABLEKS                       R8 R4 K646 ["FIntAssistantPersistenceMessageLoadLimit"]
     2266 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2268 LOADK                            R9 K647 ["AssistantPersistenceThreadLoadLimit"]
     2269 LOADN                            R10 5
     2270 CALL                             R8 2 1
     2271 CALL                             R8 0 1
     2272 SETTABLEKS                       R8 R4 K648 ["FIntAssistantPersistenceThreadLoadLimit"]
     2274 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2276 LOADK                            R9 K649 ["AssistantPostTurnRefreshDelaySeconds"]
     2277 LOADN                            R10 2
     2278 CALL                             R8 2 1
     2279 CALL                             R8 0 1
     2280 SETTABLEKS                       R8 R4 K650 ["FIntAssistantPostTurnRefreshDelaySeconds"]
     2282 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2284 LOADK                            R9 K651 ["AssistantPrimitiveGenMaxConcurrentJobs"]
     2285 LOADN                            R10 999
     2286 CALL                             R8 2 1
     2287 CALL                             R8 0 1
     2288 SETTABLEKS                       R8 R4 K652 ["FIntAssistantPrimitiveGenMaxConcurrentJobs"]
     2290 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2292 LOADK                            R9 K653 ["AssistantPrimitiveGenPollIntervalMs"]
     2293 LOADN                            R10 2000
     2294 CALL                             R8 2 1
     2295 CALL                             R8 0 1
     2296 SETTABLEKS                       R8 R4 K654 ["FIntAssistantPrimitiveGenPollIntervalMs"]
     2298 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2300 LOADK                            R9 K655 ["AssistantProcessEventTimeoutMS"]
     2301 LOADK                            R10 K656 [60000]
     2302 CALL                             R8 2 1
     2303 CALL                             R8 0 1
     2304 SETTABLEKS                       R8 R4 K657 ["FIntAssistantProcessEventTimeoutMS"]
     2306 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2308 LOADK                            R9 K658 ["AssistantRemoteACPTurnSilenceTimeoutSeconds"]
     2309 LOADN                            R10 30
     2310 CALL                             R8 2 1
     2311 CALL                             R8 0 1
     2312 SETTABLEKS                       R8 R4 K659 ["FIntAssistantRemoteACPTurnSilenceTimeoutSeconds"]
     2314 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2316 LOADK                            R9 K660 ["AssistantScreenCaptureTimeoutMs"]
     2317 LOADN                            R10 15000
     2318 CALL                             R8 2 1
     2319 CALL                             R8 0 1
     2320 SETTABLEKS                       R8 R4 K661 ["FIntAssistantScreenCaptureTimeoutMs"]
     2322 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2324 LOADK                            R9 K662 ["AssistantSegmentMeshMaxUserParts"]
     2325 LOADN                            R10 16
     2326 CALL                             R8 2 1
     2327 CALL                             R8 0 1
     2328 SETTABLEKS                       R8 R4 K663 ["FIntAssistantSegmentMeshMaxUserParts"]
     2330 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2332 LOADK                            R9 K664 ["AssistantSelectionContextMaxInstances"]
     2333 LOADN                            R10 20
     2334 CALL                             R8 2 1
     2335 CALL                             R8 0 1
     2336 SETTABLEKS                       R8 R4 K665 ["FIntAssistantSelectionContextMaxInstances"]
     2338 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2340 LOADK                            R9 K666 ["ConvAIMaxHistoryCount"]
     2341 LOADN                            R10 6
     2342 CALL                             R8 2 1
     2343 CALL                             R8 0 1
     2344 SETTABLEKS                       R8 R4 K667 ["FIntConvAIMaxHistoryCount"]
     2346 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2348 LOADK                            R9 K668 ["ExecuteLuauMaxJsonLength"]
     2349 LOADK                            R10 K634 [100000]
     2350 CALL                             R8 2 1
     2351 CALL                             R8 0 1
     2352 SETTABLEKS                       R8 R4 K669 ["FIntExecuteLuauMaxJsonLength"]
     2354 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2356 LOADK                            R9 K670 ["ExecuteLuauMaxStringLength"]
     2357 LOADK                            R10 K634 [100000]
     2358 CALL                             R8 2 1
     2359 CALL                             R8 0 1
     2360 SETTABLEKS                       R8 R4 K671 ["FIntExecuteLuauMaxStringLength"]
     2362 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2364 LOADK                            R9 K672 ["FromHistoryMaxResultChars"]
     2365 LOADK                            R10 K673 [200000]
     2366 CALL                             R8 2 1
     2367 CALL                             R8 0 1
     2368 SETTABLEKS                       R8 R4 K674 ["FIntFromHistoryMaxResultChars"]
     2370 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2372 LOADK                            R9 K675 ["GameTreeDefaultHeadLimit"]
     2373 LOADN                            R10 200
     2374 CALL                             R8 2 1
     2375 CALL                             R8 0 1
     2376 SETTABLEKS                       R8 R4 K676 ["FIntGameTreeDefaultHeadLimit"]
     2378 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2380 LOADK                            R9 K677 ["GameTreeDefaultMaxDepth"]
     2381 LOADN                            R10 3
     2382 CALL                             R8 2 1
     2383 CALL                             R8 0 1
     2384 SETTABLEKS                       R8 R4 K678 ["FIntGameTreeDefaultMaxDepth"]
     2386 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2388 LOADK                            R9 K679 ["GameTreeMaxAbsoluteDepth"]
     2389 LOADN                            R10 10
     2390 CALL                             R8 2 1
     2391 CALL                             R8 0 1
     2392 SETTABLEKS                       R8 R4 K680 ["FIntGameTreeMaxAbsoluteDepth"]
     2394 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2396 LOADK                            R9 K681 ["GameTreeYieldCheckInterval"]
     2397 LOADN                            R10 100
     2398 CALL                             R8 2 1
     2399 CALL                             R8 0 1
     2400 SETTABLEKS                       R8 R4 K682 ["FIntGameTreeYieldCheckInterval"]
     2402 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2404 LOADK                            R9 K683 ["GameTreeYieldFps"]
     2405 LOADN                            R10 60
     2406 CALL                             R8 2 1
     2407 CALL                             R8 0 1
     2408 SETTABLEKS                       R8 R4 K684 ["FIntGameTreeYieldFps"]
     2410 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2412 LOADK                            R9 K685 ["InspectInstanceMaxJsonLength"]
     2413 LOADN                            R10 500
     2414 CALL                             R8 2 1
     2415 CALL                             R8 0 1
     2416 SETTABLEKS                       R8 R4 K686 ["FIntInspectInstanceMaxJsonLength"]
     2418 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2420 LOADK                            R9 K687 ["InspectInstanceMaxMatches"]
     2421 LOADN                            R10 20
     2422 CALL                             R8 2 1
     2423 CALL                             R8 0 1
     2424 SETTABLEKS                       R8 R4 K688 ["FIntInspectInstanceMaxMatches"]
     2426 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2428 LOADK                            R9 K689 ["InspectInstanceMaxStringLength"]
     2429 LOADN                            R10 1000
     2430 CALL                             R8 2 1
     2431 CALL                             R8 0 1
     2432 SETTABLEKS                       R8 R4 K690 ["FIntInspectInstanceMaxStringLength"]
     2434 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2436 LOADK                            R9 K691 ["MCPAssistantGenerationIndicatorWarningTime"]
     2437 LOADN                            R10 10
     2438 CALL                             R8 2 1
     2439 CALL                             R8 0 1
     2440 SETTABLEKS                       R8 R4 K692 ["FIntMCPAssistantGenerationIndicatorWarningTime"]
     2442 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2444 LOADK                            R9 K693 ["MCPAssistantInputAreaCharLimit"]
     2445 LOADN                            R10 4000
     2446 CALL                             R8 2 1
     2447 CALL                             R8 0 1
     2448 SETTABLEKS                       R8 R4 K694 ["FIntMCPAssistantInputAreaCharLimit"]
     2450 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2452 LOADK                            R9 K695 ["MCPAssistantMaxPromptHistory"]
     2453 LOADN                            R10 20
     2454 CALL                             R8 2 1
     2455 CALL                             R8 0 1
     2456 SETTABLEKS                       R8 R4 K696 ["FIntMCPAssistantMaxPromptHistory"]
     2458 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2460 LOADK                            R9 K697 ["MCPAssistantMaxToolCalls"]
     2461 LOADN                            R10 20
     2462 CALL                             R8 2 1
     2463 CALL                             R8 0 1
     2464 SETTABLEKS                       R8 R4 K698 ["FIntMCPAssistantMaxToolCalls"]
     2466 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2468 LOADK                            R9 K699 ["MinimumAssistantFreeTrialRemaining"]
     2469 LOADN                            R10 1
     2470 CALL                             R8 2 1
     2471 CALL                             R8 0 1
     2472 SETTABLEKS                       R8 R4 K700 ["FIntMinimumAssistantFreeTrialRemaining"]
     2474 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2476 LOADK                            R9 K701 ["MinimumAssistantRobuxBalance"]
     2477 LOADN                            R10 100
     2478 CALL                             R8 2 1
     2479 CALL                             R8 0 1
     2480 SETTABLEKS                       R8 R4 K702 ["FIntMinimumAssistantRobuxBalance"]
     2482 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2484 LOADK                            R9 K703 ["PlaytestLookBudget"]
     2485 LOADN                            R10 7
     2486 CALL                             R8 2 1
     2487 CALL                             R8 0 1
     2488 SETTABLEKS                       R8 R4 K704 ["FIntPlaytestLookBudget"]
     2490 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2492 LOADK                            R9 K705 ["PlaytestLookTimeoutMs"]
     2493 LOADK                            R10 K656 [60000]
     2494 CALL                             R8 2 1
     2495 CALL                             R8 0 1
     2496 SETTABLEKS                       R8 R4 K706 ["FIntPlaytestLookTimeoutMs"]
     2498 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2500 LOADK                            R9 K707 ["PlaytestMaxToolCalls"]
     2501 LOADN                            R10 50
     2502 CALL                             R8 2 1
     2503 CALL                             R8 0 1
     2504 SETTABLEKS                       R8 R4 K708 ["FIntPlaytestMaxToolCalls"]
     2506 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2508 LOADK                            R9 K709 ["PrimGenLongRunThresholdSec"]
     2509 LOADN                            R10 120
     2510 CALL                             R8 2 1
     2511 CALL                             R8 0 1
     2512 SETTABLEKS                       R8 R4 K710 ["FIntPrimGenLongRunThresholdSec"]
     2514 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2516 LOADK                            R9 K711 ["PrimGenTextMaxLength"]
     2517 LOADN                            R10 80
     2518 CALL                             R8 2 1
     2519 CALL                             R8 0 1
     2520 SETTABLEKS                       R8 R4 K712 ["FIntPrimGenTextMaxLength"]
     2522 GETTABLEKS                       R8 R3 K608 ["createGetFInt"]
     2524 LOADK                            R9 K713 ["UnitTestSubagentMaxToolCalls"]
     2525 LOADN                            R10 100
     2526 CALL                             R8 2 1
     2527 CALL                             R8 0 1
     2528 SETTABLEKS                       R8 R4 K714 ["FIntUnitTestSubagentMaxToolCalls"]
     2530 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2532 LOADK                            R9 K716 ["AssistantBestPracticesDescription"]
     2533 LOADK                            R10 K717 [""]
     2534 CALL                             R8 2 1
     2535 CALL                             R8 0 1
     2536 SETTABLEKS                       R8 R4 K718 ["FStringAssistantBestPracticesDescription"]
     2538 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2540 LOADK                            R9 K719 ["AssistantBestPracticesReplyHint"]
     2541 LOADK                            R10 K717 [""]
     2542 CALL                             R8 2 1
     2543 CALL                             R8 0 1
     2544 SETTABLEKS                       R8 R4 K720 ["FStringAssistantBestPracticesReplyHint"]
     2546 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2548 LOADK                            R9 K721 ["AssistantBestPracticesUrl"]
     2549 LOADK                            R10 K722 ["https://create.roblox.com/docs/best-practices.json"]
     2550 CALL                             R8 2 1
     2551 CALL                             R8 0 1
     2552 SETTABLEKS                       R8 R4 K723 ["FStringAssistantBestPracticesUrl"]
     2554 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2556 LOADK                            R9 K724 ["AssistantDebugCreditMeteringBlockReason"]
     2557 LOADK                            R10 K717 [""]
     2558 CALL                             R8 2 1
     2559 CALL                             R8 0 1
     2560 SETTABLEKS                       R8 R4 K725 ["FStringAssistantDebugCreditMeteringBlockReason"]
     2562 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2564 LOADK                            R9 K726 ["AssistantDisabledSubagents"]
     2565 LOADK                            R10 K717 [""]
     2566 CALL                             R8 2 1
     2567 CALL                             R8 0 1
     2568 SETTABLEKS                       R8 R4 K727 ["FStringAssistantDisabledSubagents"]
     2570 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2572 LOADK                            R9 K728 ["AssistantGen3dDefaultModel"]
     2573 LOADK                            R10 K729 ["Assistant/glm51-h200"]
     2574 CALL                             R8 2 1
     2575 CALL                             R8 0 1
     2576 SETTABLEKS                       R8 R4 K730 ["FStringAssistantGen3dDefaultModel"]
     2578 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2580 LOADK                            R9 K731 ["AssistantJobRunTools"]
     2581 LOADK                            R10 K732 ["generate_procedural_model,generate_mesh,generate_material,generate_avatar,generate_scene,generate_texture"]
     2582 CALL                             R8 2 1
     2583 CALL                             R8 0 1
     2584 SETTABLEKS                       R8 R4 K733 ["FStringAssistantJobRunTools"]
     2586 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2588 LOADK                            R9 K734 ["AssistantMcpFeedbackFocusFeatures"]
     2589 LOADK                            R10 K717 [""]
     2590 CALL                             R8 2 1
     2591 CALL                             R8 0 1
     2592 SETTABLEKS                       R8 R4 K735 ["FStringAssistantMcpFeedbackFocusFeatures"]
     2594 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2596 LOADK                            R9 K736 ["AssistantMeshGenImageGenModelOverride"]
     2597 LOADK                            R10 K737 ["gemini"]
     2598 CALL                             R8 2 1
     2599 CALL                             R8 0 1
     2600 SETTABLEKS                       R8 R4 K738 ["FStringAssistantMeshGenImageGenModelOverride"]
     2602 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2604 LOADK                            R9 K739 ["AssistantMeshGenImageGenPromptTemplate"]
     2605 LOADK                            R10 K717 [""]
     2606 CALL                             R8 2 1
     2607 CALL                             R8 0 1
     2608 SETTABLEKS                       R8 R4 K740 ["FStringAssistantMeshGenImageGenPromptTemplate"]
     2610 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2612 LOADK                            R9 K741 ["AssistantMeshGenInferenceServiceOverride"]
     2613 LOADK                            R10 K742 ["stage-diff-mesh-gen"]
     2614 CALL                             R8 2 1
     2615 CALL                             R8 0 1
     2616 SETTABLEKS                       R8 R4 K743 ["FStringAssistantMeshGenInferenceServiceOverride"]
     2618 GETIMPORT                        R8 K5 [require]
     2620 GETTABLEKS                       R9 R0 K744 ["FlagUtils"]
     2622 GETTABLEKS                       R9 R9 K745 ["createGetFStringAssistantMeshGenSchemaData"]
     2624 CALL                             R8 1 1
     2625 CALL                             R8 0 1
     2626 SETTABLEKS                       R8 R4 K746 ["FStringAssistantMeshGenSchemaData"]
     2628 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2630 LOADK                            R9 K747 ["AssistantModerateErrorMsg"]
     2631 LOADK                            R10 K748 ["prompt violates Roblox safety policy"]
     2632 CALL                             R8 2 1
     2633 CALL                             R8 0 1
     2634 SETTABLEKS                       R8 R4 K749 ["FStringAssistantModerateErrorMsg"]
     2636 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2638 LOADK                            R9 K750 ["AssistantSkillsAllowlist"]
     2639 LOADK                            R10 K751 ["docs-search: true, scene-analysis: true, device-simulator: true, perf-profiling: true, create-skill: true, unit-test: true, convert-to-streaming: false, import-asset: true"]
     2640 CALL                             R8 2 1
     2641 CALL                             R8 0 1
     2642 SETTABLEKS                       R8 R4 K752 ["FStringAssistantSkillsAllowlist"]
     2644 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2646 LOADK                            R9 K753 ["AssistantTestLLMReasoningEffort"]
     2647 LOADK                            R10 K754 ["high"]
     2648 CALL                             R8 2 1
     2649 CALL                             R8 0 1
     2650 SETTABLEKS                       R8 R4 K755 ["FStringAssistantTestLLMReasoningEffort"]
     2652 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2654 LOADK                            R9 K756 ["AssistantToolsExcludedDirectories"]
     2655 LOADK                            R10 K757 ["CoreGui,PlayerGui,LoadedCode"]
     2656 CALL                             R8 2 1
     2657 CALL                             R8 0 1
     2658 SETTABLEKS                       R8 R4 K758 ["FStringAssistantToolsExcludedDirectories"]
     2660 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2662 LOADK                            R9 K759 ["AssistantToolWidgetMappings"]
     2663 LOADK                            R10 K717 [""]
     2664 CALL                             R8 2 1
     2665 CALL                             R8 0 1
     2666 SETTABLEKS                       R8 R4 K760 ["FStringAssistantToolWidgetMappings"]
     2668 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2670 LOADK                            R9 K761 ["AssistantUnitTestSubagentModel"]
     2671 LOADK                            R10 K762 ["Assistant/glm5"]
     2672 CALL                             R8 2 1
     2673 CALL                             R8 0 1
     2674 SETTABLEKS                       R8 R4 K763 ["FStringAssistantUnitTestSubagentModel"]
     2676 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2678 LOADK                            R9 K764 ["AssistantUntitledChatPlaceholderText"]
     2679 LOADK                            R10 K765 ["Untitled Chat"]
     2680 CALL                             R8 2 1
     2681 CALL                             R8 0 1
     2682 SETTABLEKS                       R8 R4 K766 ["FStringAssistantUntitledChatPlaceholder"]
     2684 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2686 LOADK                            R9 K767 ["MCPAssistantAnthropicModels"]
     2687 LOADK                            R10 K768 ["claude-sonnet-4-6,claude-opus-4-6,claude-sonnet-4-5,claude-haiku-4-5"]
     2688 CALL                             R8 2 1
     2689 CALL                             R8 0 1
     2690 SETTABLEKS                       R8 R4 K769 ["FStringMCPAssistantAnthropicModels"]
     2692 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2694 LOADK                            R9 K770 ["MCPAssistantClaudeAPIKey"]
     2695 LOADK                            R10 K717 [""]
     2696 CALL                             R8 2 1
     2697 CALL                             R8 0 1
     2698 SETTABLEKS                       R8 R4 K771 ["FStringMCPAssistantClaudeAPIKey"]
     2700 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2702 LOADK                            R9 K772 ["MCPAssistantCustomModelName"]
     2703 LOADK                            R10 K717 [""]
     2704 CALL                             R8 2 1
     2705 CALL                             R8 0 1
     2706 SETTABLEKS                       R8 R4 K773 ["FStringMCPAssistantCustomModelName"]
     2708 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2710 LOADK                            R9 K774 ["MCPAssistantGeminiAPIKey"]
     2711 LOADK                            R10 K717 [""]
     2712 CALL                             R8 2 1
     2713 CALL                             R8 0 1
     2714 SETTABLEKS                       R8 R4 K775 ["FStringMCPAssistantGeminiAPIKey"]
     2716 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2718 LOADK                            R9 K776 ["MCPAssistantGeminiModels"]
     2719 LOADK                            R10 K777 ["gemini-3-pro-preview,gemini-3-flash-preview,gemini-2.5-pro"]
     2720 CALL                             R8 2 1
     2721 CALL                             R8 0 1
     2722 SETTABLEKS                       R8 R4 K778 ["FStringMCPAssistantGeminiModels"]
     2724 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2726 LOADK                            R9 K779 ["MCPAssistantOpenAIAPIKey"]
     2727 LOADK                            R10 K717 [""]
     2728 CALL                             R8 2 1
     2729 CALL                             R8 0 1
     2730 SETTABLEKS                       R8 R4 K780 ["FStringMCPAssistantOpenAIAPIKey"]
     2732 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2734 LOADK                            R9 K781 ["MCPAssistantOpenAIModels"]
     2735 LOADK                            R10 K782 ["gpt-5.2,gpt-5,gpt-5-mini,gpt-4.1"]
     2736 CALL                             R8 2 1
     2737 CALL                             R8 0 1
     2738 SETTABLEKS                       R8 R4 K783 ["FStringMCPAssistantOpenAIModels"]
     2740 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2742 LOADK                            R9 K784 ["MCPAssistantOpenAIReasoningEffort"]
     2743 LOADK                            R10 K717 [""]
     2744 CALL                             R8 2 1
     2745 CALL                             R8 0 1
     2746 SETTABLEKS                       R8 R4 K785 ["FStringMCPAssistantOpenAIReasoningEffort"]
     2748 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2750 LOADK                            R9 K786 ["MCPAssistantPrimitiveGenServerURL"]
     2751 LOADK                            R10 K717 [""]
     2752 CALL                             R8 2 1
     2753 CALL                             R8 0 1
     2754 SETTABLEKS                       R8 R4 K787 ["FStringMCPAssistantPrimitiveGenServerURL"]
     2756 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2758 LOADK                            R9 K788 ["MCPAssistantTestLLMAPIKey"]
     2759 LOADK                            R10 K717 [""]
     2760 CALL                             R8 2 1
     2761 CALL                             R8 0 1
     2762 SETTABLEKS                       R8 R4 K789 ["FStringMCPAssistantTestLLMAPIKey"]
     2764 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2766 LOADK                            R9 K790 ["MCPAssistantURLOverride"]
     2767 LOADK                            R10 K717 [""]
     2768 CALL                             R8 2 1
     2769 CALL                             R8 0 1
     2770 SETTABLEKS                       R8 R4 K791 ["FStringMCPAssistantURLOverride"]
     2772 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2774 LOADK                            R9 K792 ["MCPDocsUrl"]
     2775 LOADK                            R10 K793 ["https://create.roblox.com/docs/studio/mcp/"]
     2776 CALL                             R8 2 1
     2777 CALL                             R8 0 1
     2778 SETTABLEKS                       R8 R4 K794 ["FStringMCPDocsUrl"]
     2780 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2782 LOADK                            R9 K795 ["PlaytestConversationURL"]
     2783 LOADK                            R10 K796 ["https://apis.roblox.com/studio-npc-playtest/v1/conversation"]
     2784 CALL                             R8 2 1
     2785 CALL                             R8 0 1
     2786 SETTABLEKS                       R8 R4 K797 ["FStringPlaytestConversationURL"]
     2788 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2790 LOADK                            R9 K798 ["PlaytestModelName"]
     2791 LOADK                            R10 K799 ["Qwen/Qwen35-35B-A3B"]
     2792 CALL                             R8 2 1
     2793 CALL                             R8 0 1
     2794 SETTABLEKS                       R8 R4 K800 ["FStringPlaytestModelName"]
     2796 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2798 LOADK                            R9 K801 ["PrimGenImageGenPromptTemplate"]
     2799 LOADK                            R10 K717 [""]
     2800 CALL                             R8 2 1
     2801 CALL                             R8 0 1
     2802 SETTABLEKS                       R8 R4 K802 ["FStringPrimGenImageGenPromptTemplate"]
     2804 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2806 LOADK                            R9 K803 ["ProceduralScriptCapabilities"]
     2807 LOADK                            R10 K804 ["Basic,CreateInstances,CSG,Logging,Material,RunClientScript,RunServerScript,UI"]
     2808 CALL                             R8 2 1
     2809 CALL                             R8 0 1
     2810 SETTABLEKS                       R8 R4 K805 ["FStringProceduralScriptCapabilities"]
     2812 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2814 LOADK                            R9 K806 ["ScreenCaptureFormat"]
     2815 LOADK                            R10 K717 [""]
     2816 CALL                             R8 2 1
     2817 CALL                             R8 0 1
     2818 SETTABLEKS                       R8 R4 K807 ["FStringScreenCaptureFormat"]
     2820 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2822 LOADK                            R9 K808 ["ScreenCaptureSize"]
     2823 LOADK                            R10 K717 [""]
     2824 CALL                             R8 2 1
     2825 CALL                             R8 0 1
     2826 SETTABLEKS                       R8 R4 K809 ["FStringScreenCaptureSize"]
     2828 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2830 LOADK                            R9 K810 ["ScreenCaptureSubagentModelName"]
     2831 LOADK                            R10 K717 [""]
     2832 CALL                             R8 2 1
     2833 CALL                             R8 0 1
     2834 SETTABLEKS                       R8 R4 K811 ["FStringScreenCaptureSubagentModelName"]
     2836 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2838 LOADK                            R9 K812 ["StudioMCPServerInstructionsText"]
     2839 LOADK                            R10 K717 [""]
     2840 CALL                             R8 2 1
     2841 CALL                             R8 0 1
     2842 SETTABLEKS                       R8 R4 K813 ["FStringStudioMCPServerInstructionsText"]
     2844 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2846 LOADK                            R9 K814 ["StudioMCPServerInstructionsTextCodex"]
     2847 LOADK                            R10 K717 [""]
     2848 CALL                             R8 2 1
     2849 CALL                             R8 0 1
     2850 SETTABLEKS                       R8 R4 K815 ["FStringStudioMCPServerInstructionsTextCodex"]
     2852 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2854 LOADK                            R9 K816 ["StudioAssistantPermissionsDenyListIds2"]
     2855 LOADK                            R10 K717 [""]
     2856 CALL                             R8 2 1
     2857 CALL                             R8 0 1
     2858 SETTABLEKS                       R8 R4 K817 ["FStringStudioAssistantPermissionsDenyListIds2"]
     2860 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2862 LOADK                            R9 K818 ["SubagentExploreModelName"]
     2863 LOADK                            R10 K819 ["Assistant/glm5-b200-server-1"]
     2864 CALL                             R8 2 1
     2865 CALL                             R8 0 1
     2866 SETTABLEKS                       R8 R4 K820 ["FStringSubagentExploreModelName"]
     2868 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2870 LOADK                            R9 K821 ["SubagentURLOverride"]
     2871 LOADK                            R10 K717 [""]
     2872 CALL                             R8 2 1
     2873 CALL                             R8 0 1
     2874 SETTABLEKS                       R8 R4 K822 ["FStringSubagentURLOverride"]
     2876 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2878 LOADK                            R9 K823 ["TestLLMURLOverride"]
     2879 LOADK                            R10 K717 [""]
     2880 CALL                             R8 2 1
     2881 CALL                             R8 0 1
     2882 SETTABLEKS                       R8 R4 K824 ["FStringTestLLMURLOverride"]
     2884 GETTABLEKS                       R8 R3 K715 ["createGetFString"]
     2886 LOADK                            R9 K825 ["TestSubagentURLOverride"]
     2887 LOADK                            R10 K717 [""]
     2888 CALL                             R8 2 1
     2889 CALL                             R8 0 1
     2890 SETTABLEKS                       R8 R4 K826 ["FStringTestSubagentURLOverride"]
     2892 DUPTABLE                         R10 K828 [{"__index", "__newindex"}]
     2893 SETTABLEKS                       R2 R10 K827 ["__index"]
     2895 SETTABLEKS                       R2 R10 K11 ["__newindex"]
     2897 FASTCALL2                        SETMETATABLE R4 R10 ; [+4]
     2899 MOVE                             R9 R4
     2900 GETIMPORT                        R8 K15 [setmetatable]
     2902 CALL                             R8 2 1
     2903 RETURN                           R8 1
