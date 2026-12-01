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
       78 LOADK                            R9 K32 ["AssistantGen3dImagePreview"]
       79 CALL                             R8 1 1
       80 CALL                             R8 0 1
       81 SETTABLEKS                       R8 R4 K33 ["EngineFeatureAssistantGen3dImagePreview"]
       83 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
       85 LOADK                            R9 K34 ["AssistantMCPProxyTokenEnabled"]
       86 CALL                             R8 1 1
       87 CALL                             R8 0 1
       88 SETTABLEKS                       R8 R4 K35 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
       90 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
       92 LOADK                            R9 K36 ["AssistantMcpActivityReportingEnabled"]
       93 CALL                             R8 1 1
       94 CALL                             R8 0 1
       95 SETTABLEKS                       R8 R4 K37 ["EngineFeatureAssistantMcpActivityReportingEnabled"]
       97 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
       99 LOADK                            R9 K38 ["AssistantMcpCaptureHook"]
      100 CALL                             R8 1 1
      101 CALL                             R8 0 1
      102 SETTABLEKS                       R8 R4 K39 ["EngineFeatureAssistantMcpCaptureHook"]
      104 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      106 LOADK                            R9 K40 ["StudioAssistantMcpOriginated"]
      107 CALL                             R8 1 1
      108 CALL                             R8 0 1
      109 SETTABLEKS                       R8 R4 K41 ["EngineFeatureStudioAssistantMcpOriginated"]
      111 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      113 LOADK                            R9 K42 ["StudioPanelsResolveFullPluginGuiId"]
      114 CALL                             R8 1 1
      115 CALL                             R8 0 1
      116 SETTABLEKS                       R8 R4 K43 ["EngineFeatureStudioPanelsResolveFullPluginGuiId"]
      118 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      120 LOADK                            R9 K44 ["StudioPlaceSaver"]
      121 CALL                             R8 1 1
      122 CALL                             R8 0 1
      123 SETTABLEKS                       R8 R4 K45 ["EngineFeatureStudioPlaceSaver"]
      125 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      127 LOADK                            R9 K46 ["StudioPluginCaptureFromOwnWindow"]
      128 CALL                             R8 1 1
      129 CALL                             R8 0 1
      130 SETTABLEKS                       R8 R4 K47 ["EngineFeatureStudioPluginCaptureFromOwnWindow"]
      132 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      134 LOADK                            R9 K48 ["AllowThreadSuspendOverride"]
      135 CALL                             R8 1 1
      136 CALL                             R8 0 1
      137 SETTABLEKS                       R8 R4 K49 ["FFlagAllowThreadSuspendOverride"]
      139 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      141 LOADK                            R9 K50 ["AnimationGenOpenACE2"]
      142 CALL                             R8 1 1
      143 CALL                             R8 0 1
      144 SETTABLEKS                       R8 R4 K51 ["FFlagAnimationGenOpenACE"]
      146 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      148 LOADK                            R9 K52 ["AssistantACPBatchHistoryReplay"]
      149 CALL                             R8 1 1
      150 CALL                             R8 0 1
      151 SETTABLEKS                       R8 R4 K53 ["FFlagAssistantACPBatchHistoryReplay"]
      153 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      155 LOADK                            R9 K54 ["AssistantACPFixPendingToolCall2"]
      156 CALL                             R8 1 1
      157 CALL                             R8 0 1
      158 SETTABLEKS                       R8 R4 K55 ["FFlagAssistantACPFixPendingToolCall"]
      160 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      162 LOADK                            R9 K56 ["AssistantActivatePluginTool"]
      163 CALL                             R8 1 1
      164 CALL                             R8 0 1
      165 SETTABLEKS                       R8 R4 K57 ["FFlagAssistantActivatePluginTool"]
      167 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      169 LOADK                            R9 K58 ["AssistantAnimationGenPluginGate"]
      170 CALL                             R8 1 1
      171 CALL                             R8 0 1
      172 SETTABLEKS                       R8 R4 K59 ["FFlagAssistantAnimationGenPluginGate"]
      174 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      176 LOADK                            R9 K60 ["AssistantAnimationGenCombinedDragger"]
      177 CALL                             R8 1 1
      178 CALL                             R8 0 1
      179 SETTABLEKS                       R8 R4 K61 ["FFlagAssistantAnimationGenCombinedDragger"]
      181 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      183 LOADK                            R9 K62 ["AssistantAnimationGenClipPreviewLoadingSpinner"]
      184 CALL                             R8 1 1
      185 CALL                             R8 0 1
      186 SETTABLEKS                       R8 R4 K63 ["FFlagAssistantAnimationGenClipPreviewLoadingSpinner"]
      188 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      190 LOADK                            R9 K64 ["AssistantAnimationGenDisablePreviewSelectionFollowing"]
      191 CALL                             R8 1 1
      192 CALL                             R8 0 1
      193 SETTABLEKS                       R8 R4 K65 ["FFlagAssistantAnimationGenDisablePreviewSelectionFollowing"]
      195 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      197 LOADK                            R9 K66 ["AssistantAnimationGenEditModeOnly"]
      198 CALL                             R8 1 1
      199 CALL                             R8 0 1
      200 SETTABLEKS                       R8 R4 K67 ["FFlagAssistantAnimationGenEditModeOnly"]
      202 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      204 LOADK                            R9 K68 ["AssistantAnimationGenEnablePublishForMCP"]
      205 CALL                             R8 1 1
      206 CALL                             R8 0 1
      207 SETTABLEKS                       R8 R4 K69 ["FFlagAssistantAnimationGenEnablePublishForMCP"]
      209 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      211 LOADK                            R9 K70 ["AssistantAnimationGenExternalHeadless"]
      212 CALL                             R8 1 1
      213 CALL                             R8 0 1
      214 SETTABLEKS                       R8 R4 K71 ["FFlagAssistantAnimationGenExternalHeadless"]
      216 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      218 LOADK                            R9 K72 ["AssistantAnimationGenFixPoseSelect"]
      219 CALL                             R8 1 1
      220 CALL                             R8 0 1
      221 SETTABLEKS                       R8 R4 K73 ["FFlagAssistantAnimationGenFixPoseSelect"]
      223 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      225 LOADK                            R9 K74 ["AssistantAnimationGenAlwaysShowFades"]
      226 CALL                             R8 1 1
      227 CALL                             R8 0 1
      228 SETTABLEKS                       R8 R4 K75 ["FFlagAssistantAnimationGenAlwaysShowFades"]
      230 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      232 LOADK                            R9 K76 ["AssistantAnimationGenForwardPromptVerbatim"]
      233 CALL                             R8 1 1
      234 CALL                             R8 0 1
      235 SETTABLEKS                       R8 R4 K77 ["FFlagAssistantAnimationGenForwardPromptVerbatim"]
      237 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      239 LOADK                            R9 K78 ["AssistantAnimationGenMoveKeyframeKeepRoot"]
      240 CALL                             R8 1 1
      241 CALL                             R8 0 1
      242 SETTABLEKS                       R8 R4 K79 ["FFlagAssistantAnimationGenMoveKeyframeKeepRoot"]
      244 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      246 LOADK                            R9 K80 ["AssistantAnimationGenPausePlaybackOnCollapse"]
      247 CALL                             R8 1 1
      248 CALL                             R8 0 1
      249 SETTABLEKS                       R8 R4 K81 ["FFlagAssistantAnimationGenPausePlaybackOnCollapse"]
      251 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      253 LOADK                            R9 K82 ["AssistantAnimationGenPausePlaybackOnUnmount"]
      254 CALL                             R8 1 1
      255 CALL                             R8 0 1
      256 SETTABLEKS                       R8 R4 K83 ["FFlagAssistantAnimationGenPausePlaybackOnUnmount"]
      258 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      260 LOADK                            R9 K84 ["AssistantAnimationGenSkipUpscaleSubmitConfirmation"]
      261 CALL                             R8 1 1
      262 CALL                             R8 0 1
      263 SETTABLEKS                       R8 R4 K85 ["FFlagAssistantAnimationGenSkipUpscaleSubmitConfirmation"]
      265 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      267 LOADK                            R9 K86 ["AssistantAnimationGenRotationIntentV3"]
      268 CALL                             R8 1 1
      269 CALL                             R8 0 1
      270 SETTABLEKS                       R8 R4 K87 ["FFlagAssistantAnimationGenRotationIntentV3"]
      272 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      274 LOADK                            R9 K88 ["AssistantAnimationGenShowPublishButton"]
      275 CALL                             R8 1 1
      276 CALL                             R8 0 1
      277 SETTABLEKS                       R8 R4 K89 ["FFlagAssistantAnimationGenShowPublishButton"]
      279 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      281 LOADK                            R9 K90 ["AssistantAnimationGenTelemetry"]
      282 CALL                             R8 1 1
      283 CALL                             R8 0 1
      284 SETTABLEKS                       R8 R4 K91 ["FFlagAssistantAnimationGenTelemetry"]
      286 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      288 LOADK                            R9 K92 ["AssistantAnimationGenTrackMcpPublish"]
      289 CALL                             R8 1 1
      290 CALL                             R8 0 1
      291 SETTABLEKS                       R8 R4 K93 ["FFlagAssistantAnimationGenTrackMcpPublish"]
      293 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      295 LOADK                            R9 K94 ["AssistantAnimationGenFixGeneratedClipGuid"]
      296 CALL                             R8 1 1
      297 CALL                             R8 0 1
      298 SETTABLEKS                       R8 R4 K95 ["FFlagAssistantAnimationGenFixGeneratedClipGuid"]
      300 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      302 LOADK                            R9 K96 ["AssistantAnimationGenLogResolvedMode"]
      303 CALL                             R8 1 1
      304 CALL                             R8 0 1
      305 SETTABLEKS                       R8 R4 K97 ["FFlagAssistantAnimationGenLogResolvedMode"]
      307 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      309 LOADK                            R9 K98 ["AssistantAnimationGenLocalizeStrings"]
      310 CALL                             R8 1 1
      311 CALL                             R8 0 1
      312 SETTABLEKS                       R8 R4 K99 ["FFlagAssistantAnimationGenLocalizeStrings"]
      314 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      316 LOADK                            R9 K100 ["AssistantAnimationGenSnapToEditedPoses"]
      317 CALL                             R8 1 1
      318 CALL                             R8 0 1
      319 SETTABLEKS                       R8 R4 K101 ["FFlagAssistantAnimationGenSnapToEditedPoses"]
      321 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      323 LOADK                            R9 K102 ["AssistantAnimationGenSolveRetargetedPoses"]
      324 CALL                             R8 1 1
      325 CALL                             R8 0 1
      326 SETTABLEKS                       R8 R4 K103 ["FFlagAssistantAnimationGenSolveRetargetedPoses"]
      328 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      330 LOADK                            R9 K104 ["AssistantAnimationGenCustomRigPosing"]
      331 CALL                             R8 1 1
      332 CALL                             R8 0 1
      333 SETTABLEKS                       R8 R4 K105 ["FFlagAssistantAnimationGenCustomRigPosing"]
      335 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      337 LOADK                            R9 K106 ["AssistantAnimationGenUndoRedo"]
      338 CALL                             R8 1 1
      339 CALL                             R8 0 1
      340 SETTABLEKS                       R8 R4 K107 ["FFlagAssistantAnimationGenUndoRedo"]
      342 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      344 LOADK                            R9 K108 ["AssistantAnimationGenSolveLimbRoots"]
      345 CALL                             R8 1 1
      346 CALL                             R8 0 1
      347 SETTABLEKS                       R8 R4 K109 ["FFlagAssistantAnimationGenSolveLimbRoots"]
      349 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      351 LOADK                            R9 K110 ["AssistantAnimationGenTurnOffRetargetingForR15Plus"]
      352 CALL                             R8 1 1
      353 CALL                             R8 0 1
      354 SETTABLEKS                       R8 R4 K111 ["FFlagAssistantAnimationGenTurnOffRetargetingForR15Plus"]
      356 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      358 LOADK                            R9 K112 ["AssistantAnimationGenPoseR15PlusJoints"]
      359 CALL                             R8 1 1
      360 CALL                             R8 0 1
      361 SETTABLEKS                       R8 R4 K113 ["FFlagAssistantAnimationGenPoseR15PlusJoints"]
      363 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      365 LOADK                            R9 K114 ["AssistantAnimationGenNewPosing"]
      366 CALL                             R8 1 1
      367 CALL                             R8 0 1
      368 SETTABLEKS                       R8 R4 K115 ["FFlagAssistantAnimationGenNewPosing"]
      370 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      372 LOADK                            R9 K116 ["AssistantAnimationGenDrawUnposeableBones"]
      373 CALL                             R8 1 1
      374 CALL                             R8 0 1
      375 SETTABLEKS                       R8 R4 K117 ["FFlagAssistantAnimationGenDrawUnposeableBones"]
      377 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      379 LOADK                            R9 K118 ["AssistantAnimationGenTool"]
      380 CALL                             R8 1 1
      381 CALL                             R8 0 1
      382 SETTABLEKS                       R8 R4 K119 ["FFlagAssistantAnimationGenTool"]
      384 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      386 LOADK                            R9 K120 ["AssistantAnimationGenRemoveEditFormPrompt"]
      387 CALL                             R8 1 1
      388 CALL                             R8 0 1
      389 SETTABLEKS                       R8 R4 K121 ["FFlagAssistantAnimationGenRemoveEditFormPrompt"]
      391 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      393 LOADK                            R9 K122 ["AssistantAnimationGenShowThoughts"]
      394 CALL                             R8 1 1
      395 CALL                             R8 0 1
      396 SETTABLEKS                       R8 R4 K123 ["FFlagAssistantAnimationGenShowThoughts"]
      398 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      400 LOADK                            R9 K124 ["AssistantAnimationGenSkill"]
      401 CALL                             R8 1 1
      402 CALL                             R8 0 1
      403 SETTABLEKS                       R8 R4 K125 ["FFlagAssistantAnimationGenSkill"]
      405 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      407 LOADK                            R9 K126 ["AssistantAnimationGenSkillToolDescription"]
      408 CALL                             R8 1 1
      409 CALL                             R8 0 1
      410 SETTABLEKS                       R8 R4 K127 ["FFlagAssistantAnimationGenSkillToolDescription"]
      412 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      414 LOADK                            R9 K128 ["AssistantAskInputExpandableRows"]
      415 CALL                             R8 1 1
      416 CALL                             R8 0 1
      417 SETTABLEKS                       R8 R4 K129 ["FFlagAssistantAskInputExpandableRows"]
      419 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      421 LOADK                            R9 K130 ["AssistantAskInputFooterResolver"]
      422 CALL                             R8 1 1
      423 CALL                             R8 0 1
      424 SETTABLEKS                       R8 R4 K131 ["FFlagAssistantAskInputFooterResolver"]
      426 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      428 LOADK                            R9 K132 ["AssistantAskInputRequiredMarkers"]
      429 CALL                             R8 1 1
      430 CALL                             R8 0 1
      431 SETTABLEKS                       R8 R4 K133 ["FFlagAssistantAskInputRequiredMarkers"]
      433 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      435 LOADK                            R9 K134 ["AssistantAskInputToolLLM2"]
      436 CALL                             R8 1 1
      437 CALL                             R8 0 1
      438 SETTABLEKS                       R8 R4 K135 ["FFlagAssistantAskInputToolLLM"]
      440 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      442 LOADK                            R9 K136 ["AssistantAssetQualityTool"]
      443 CALL                             R8 1 1
      444 CALL                             R8 0 1
      445 SETTABLEKS                       R8 R4 K137 ["FFlagAssistantAssetQualityTool"]
      447 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      449 LOADK                            R9 K138 ["AssistantAssetSearchCreatorStoreUtm"]
      450 CALL                             R8 1 1
      451 CALL                             R8 0 1
      452 SETTABLEKS                       R8 R4 K139 ["FFlagAssistantAssetSearchCreatorStoreUtm"]
      454 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      456 LOADK                            R9 K140 ["AssistantAssetSearchDirectInsert"]
      457 CALL                             R8 1 1
      458 CALL                             R8 0 1
      459 SETTABLEKS                       R8 R4 K141 ["FFlagAssistantAssetSearchDirectInsert"]
      461 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      463 LOADK                            R9 K142 ["AssistantAssetTileNamePreview"]
      464 CALL                             R8 1 1
      465 CALL                             R8 0 1
      466 SETTABLEKS                       R8 R4 K143 ["FFlagAssistantAssetTileNamePreview"]
      468 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      470 LOADK                            R9 K144 ["AssistantAvatarAutoSetupTool5"]
      471 CALL                             R8 1 1
      472 CALL                             R8 0 1
      473 SETTABLEKS                       R8 R4 K145 ["FFlagAssistantAvatarAutoSetupTool"]
      475 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      477 LOADK                            R9 K146 ["AssistantAvatarGenAccessoriesAfterParent"]
      478 CALL                             R8 1 1
      479 CALL                             R8 0 1
      480 SETTABLEKS                       R8 R4 K147 ["FFlagAssistantAvatarGenAccessoriesAfterParent"]
      482 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      484 LOADK                            R9 K148 ["AssistantAvatarGenAccessoriesFromMeshParts"]
      485 CALL                             R8 1 1
      486 CALL                             R8 0 1
      487 SETTABLEKS                       R8 R4 K149 ["FFlagAssistantAvatarGenAccessoriesFromMeshParts"]
      489 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      491 LOADK                            R9 K150 ["AssistantAvatarGenCompactName2"]
      492 CALL                             R8 1 1
      493 CALL                             R8 0 1
      494 SETTABLEKS                       R8 R4 K151 ["FFlagAssistantAvatarGenCompactName"]
      496 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      498 LOADK                            R9 K152 ["AssistantAvatarGenHumanoidRigDescription"]
      499 CALL                             R8 1 1
      500 CALL                             R8 0 1
      501 SETTABLEKS                       R8 R4 K153 ["FFlagAssistantAvatarGenHumanoidRigDescription"]
      503 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      505 LOADK                            R9 K154 ["AssistantAvatarGenPlaceWithoutRotation"]
      506 CALL                             R8 1 1
      507 CALL                             R8 0 1
      508 SETTABLEKS                       R8 R4 K155 ["FFlagAssistantAvatarGenPlaceWithoutRotation"]
      510 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      512 LOADK                            R9 K156 ["AssistantAvatarGenSlashCommand"]
      513 CALL                             R8 1 1
      514 CALL                             R8 0 1
      515 SETTABLEKS                       R8 R4 K157 ["FFlagAssistantAvatarGenSlashCommand"]
      517 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      519 LOADK                            R9 K158 ["AssistantAvatarGenTool"]
      520 CALL                             R8 1 1
      521 CALL                             R8 0 1
      522 SETTABLEKS                       R8 R4 K159 ["FFlagAssistantAvatarGenTool"]
      524 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      526 LOADK                            R9 K160 ["AssistantAvatarGenUsageTelemetry"]
      527 CALL                             R8 1 1
      528 CALL                             R8 0 1
      529 SETTABLEKS                       R8 R4 K161 ["FFlagAssistantAvatarGenUsageTelemetry"]
      531 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      533 LOADK                            R9 K162 ["AssistantBetaFeatureSkills"]
      534 CALL                             R8 1 1
      535 CALL                             R8 0 1
      536 SETTABLEKS                       R8 R4 K163 ["FFlagAssistantBetaFeatureSkills"]
      538 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      540 LOADK                            R9 K164 ["AssistantBuildParityFreshChat"]
      541 CALL                             R8 1 1
      542 CALL                             R8 0 1
      543 SETTABLEKS                       R8 R4 K165 ["FFlagAssistantBuildParityFreshChat"]
      545 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      547 LOADK                            R9 K166 ["AssistantBuildParityRetryAfterTransientError"]
      548 CALL                             R8 1 1
      549 CALL                             R8 0 1
      550 SETTABLEKS                       R8 R4 K167 ["FFlagAssistantBuildParityRetryAfterTransientError"]
      552 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      554 LOADK                            R9 K168 ["AssistantBuildParityUX"]
      555 CALL                             R8 1 1
      556 CALL                             R8 0 1
      557 SETTABLEKS                       R8 R4 K169 ["FFlagAssistantBuildParityUX"]
      559 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      561 LOADK                            R9 K170 ["AssistantBuildParityUXExp"]
      562 CALL                             R8 1 1
      563 CALL                             R8 0 1
      564 SETTABLEKS                       R8 R4 K171 ["FFlagAssistantBuildParityUXExp"]
      566 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      568 LOADK                            R9 K172 ["AssistantCapturePluginGuiFocusPanel"]
      569 CALL                             R8 1 1
      570 CALL                             R8 0 1
      571 SETTABLEKS                       R8 R4 K173 ["FFlagAssistantCapturePluginGuiFocusPanel"]
      573 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      575 LOADK                            R9 K174 ["AssistantCapturePluginGuiTool"]
      576 CALL                             R8 1 1
      577 CALL                             R8 0 1
      578 SETTABLEKS                       R8 R4 K175 ["FFlagAssistantCapturePluginGuiTool"]
      580 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      582 LOADK                            R9 K176 ["AssistantChatFollowBottomThreshold"]
      583 CALL                             R8 1 1
      584 CALL                             R8 0 1
      585 SETTABLEKS                       R8 R4 K177 ["FFlagAssistantChatFollowBottomThreshold"]
      587 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      589 LOADK                            R9 K178 ["AssistantCloseDropdownsOnWidgetHidden"]
      590 CALL                             R8 1 1
      591 CALL                             R8 0 1
      592 SETTABLEKS                       R8 R4 K179 ["FFlagAssistantCloseDropdownsOnWidgetHidden"]
      594 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      596 LOADK                            R9 K180 ["AssistantConsoleOutputTailFromEnd2"]
      597 CALL                             R8 1 1
      598 CALL                             R8 0 1
      599 SETTABLEKS                       R8 R4 K181 ["FFlagAssistantConsoleOutputTailFromEnd"]
      601 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      603 LOADK                            R9 K182 ["AssistantContentRowHideNewButton"]
      604 CALL                             R8 1 1
      605 CALL                             R8 0 1
      606 SETTABLEKS                       R8 R4 K183 ["FFlagAssistantContentRowHideNewButton"]
      608 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      610 LOADK                            R9 K184 ["AssistantCreditMetering3"]
      611 CALL                             R8 1 1
      612 CALL                             R8 0 1
      613 SETTABLEKS                       R8 R4 K185 ["FFlagAssistantCreditMetering"]
      615 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      617 LOADK                            R9 K186 ["AssistantCreditMeteringAdditionalUsage"]
      618 LOADB                            R10 1
      619 CALL                             R8 2 1
      620 CALL                             R8 0 1
      621 SETTABLEKS                       R8 R4 K187 ["FFlagAssistantCreditMeteringAdditionalUsage"]
      623 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      625 LOADK                            R9 K188 ["AssistantCreditMeteringInferBlockReason"]
      626 CALL                             R8 1 1
      627 CALL                             R8 0 1
      628 SETTABLEKS                       R8 R4 K189 ["FFlagAssistantCreditMeteringInferBlockReason"]
      630 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      632 LOADK                            R9 K190 ["AssistantCreditMeteringLocalBackend"]
      633 CALL                             R8 1 1
      634 CALL                             R8 0 1
      635 SETTABLEKS                       R8 R4 K191 ["FFlagAssistantCreditMeteringLocalBackend"]
      637 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      639 LOADK                            R9 K192 ["AssistantCreditMeteringLocalBackendExp"]
      640 CALL                             R8 1 1
      641 CALL                             R8 0 1
      642 SETTABLEKS                       R8 R4 K193 ["FFlagAssistantCreditMeteringLocalBackendExp"]
      644 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      646 LOADK                            R9 K194 ["AssistantCreditMeteringResetPeriod"]
      647 CALL                             R8 1 1
      648 CALL                             R8 0 1
      649 SETTABLEKS                       R8 R4 K195 ["FFlagAssistantCreditMeteringResetPeriod"]
      651 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      653 LOADK                            R9 K196 ["AssistantDestroySessionMonitorsOnClose"]
      654 CALL                             R8 1 1
      655 CALL                             R8 0 1
      656 SETTABLEKS                       R8 R4 K197 ["FFlagAssistantDestroySessionMonitorsOnClose"]
      658 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      660 LOADK                            R9 K198 ["AssistantDisableACPResetGenerationWarningTimer"]
      661 CALL                             R8 1 1
      662 CALL                             R8 0 1
      663 SETTABLEKS                       R8 R4 K199 ["FFlagAssistantDisableACPResetGenerationWarningTimer"]
      665 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      667 LOADK                            R9 K200 ["AssistantDisableApplyEditDataModelAvailability"]
      668 CALL                             R8 1 1
      669 CALL                             R8 0 1
      670 SETTABLEKS                       R8 R4 K201 ["FFlagAssistantDisableApplyEditDataModelAvailability"]
      672 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      674 LOADK                            R9 K202 ["AssistantDisableAssetInsertAutoGrantPermissions"]
      675 CALL                             R8 1 1
      676 CALL                             R8 0 1
      677 SETTABLEKS                       R8 R4 K203 ["FFlagAssistantDisableAssetInsertAutoGrantPermissions"]
      679 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      681 LOADK                            R9 K204 ["AssistantDisableBranching"]
      682 CALL                             R8 1 1
      683 CALL                             R8 0 1
      684 SETTABLEKS                       R8 R4 K205 ["FFlagAssistantDisableBranching"]
      686 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      688 LOADK                            R9 K206 ["AssistantDisableGenerationIndicatorStillWorkingText"]
      689 CALL                             R8 1 1
      690 CALL                             R8 0 1
      691 SETTABLEKS                       R8 R4 K207 ["FFlagAssistantDisableGenerationIndicatorStillWorkingText"]
      693 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      695 LOADK                            R9 K208 ["AssistantDisableSessionFilter"]
      696 CALL                             R8 1 1
      697 CALL                             R8 0 1
      698 SETTABLEKS                       R8 R4 K209 ["FFlagAssistantDisableSessionFilter"]
      700 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      702 LOADK                            R9 K210 ["AssistantDisableVersionTag"]
      703 CALL                             R8 1 1
      704 CALL                             R8 0 1
      705 SETTABLEKS                       R8 R4 K211 ["FFlagAssistantDisableVersionTag"]
      707 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      709 LOADK                            R9 K212 ["AssistantDMNetworkingLongUnreachableTimeout"]
      710 CALL                             R8 1 1
      711 CALL                             R8 0 1
      712 SETTABLEKS                       R8 R4 K213 ["FFlagAssistantDMNetworkingLongUnreachableTimeout"]
      714 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      716 LOADK                            R9 K214 ["AssistantEnableRestoreMostRecentThreadForBuildParityUX"]
      717 CALL                             R8 1 1
      718 CALL                             R8 0 1
      719 SETTABLEKS                       R8 R4 K215 ["FFlagAssistantEnableRestoreMostRecentThreadForBuildParityUX"]
      721 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      723 LOADK                            R9 K216 ["AssistantExecLuauYieldHint2"]
      724 CALL                             R8 1 1
      725 CALL                             R8 0 1
      726 SETTABLEKS                       R8 R4 K217 ["FFlagAssistantExecLuauYieldHint"]
      728 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      730 LOADK                            R9 K218 ["AssistantExecLuauYieldHintInternal"]
      731 CALL                             R8 1 1
      732 CALL                             R8 0 1
      733 SETTABLEKS                       R8 R4 K219 ["FFlagAssistantExecLuauYieldHintInternal"]
      735 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      737 LOADK                            R9 K220 ["AssistantExternalMCPPluginSettingRedundancy"]
      738 CALL                             R8 1 1
      739 CALL                             R8 0 1
      740 SETTABLEKS                       R8 R4 K221 ["FFlagAssistantExternalMCPPluginSettingRedundancy"]
      742 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      744 LOADK                            R9 K222 ["AssistantFeedbackView"]
      745 CALL                             R8 1 1
      746 CALL                             R8 0 1
      747 SETTABLEKS                       R8 R4 K223 ["FFlagAssistantFeedbackView"]
      749 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      751 LOADK                            R9 K224 ["AssistantFixStartPlayHang"]
      752 CALL                             R8 1 1
      753 CALL                             R8 0 1
      754 SETTABLEKS                       R8 R4 K225 ["FFlagAssistantFixStartPlayHang"]
      756 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      758 LOADK                            R9 K226 ["AssistantForceBuildParityUXForInternal"]
      759 CALL                             R8 1 1
      760 CALL                             R8 0 1
      761 SETTABLEKS                       R8 R4 K227 ["FFlagAssistantForceBuildParityUXForInternal"]
      763 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      765 LOADK                            R9 K228 ["AssistantForceRemoteServiceForInternal"]
      766 CALL                             R8 1 1
      767 CALL                             R8 0 1
      768 SETTABLEKS                       R8 R4 K229 ["FFlagAssistantForceRemoteServiceForInternal"]
      770 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      772 LOADK                            R9 K230 ["AssistantGameTreeYield"]
      773 CALL                             R8 1 1
      774 CALL                             R8 0 1
      775 SETTABLEKS                       R8 R4 K231 ["FFlagAssistantGameTreeYield"]
      777 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      779 LOADK                            R9 K232 ["AssistantGen3DAssetPublishTracking"]
      780 CALL                             R8 1 1
      781 CALL                             R8 0 1
      782 SETTABLEKS                       R8 R4 K233 ["FFlagAssistantGen3DAssetPublishTracking"]
      784 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      786 LOADK                            R9 K234 ["AssistantGen3dAutoSegmentation"]
      787 CALL                             R8 1 1
      788 CALL                             R8 0 1
      789 SETTABLEKS                       R8 R4 K235 ["FFlagAssistantGen3dAutoSegmentation"]
      791 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      793 LOADK                            R9 K236 ["AssistantGen3dCancelCompletionTelemetry"]
      794 CALL                             R8 1 1
      795 CALL                             R8 0 1
      796 SETTABLEKS                       R8 R4 K237 ["FFlagAssistantGen3dCancelCompletionTelemetry"]
      798 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      800 LOADK                            R9 K238 ["AssistantGen3dMcpArgsParity"]
      801 CALL                             R8 1 1
      802 CALL                             R8 0 1
      803 SETTABLEKS                       R8 R4 K239 ["FFlagAssistantGen3dMcpArgsParity"]
      805 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      807 LOADK                            R9 K240 ["AssistantGen3DImagePreviewTelemetry"]
      808 CALL                             R8 1 1
      809 CALL                             R8 0 1
      810 SETTABLEKS                       R8 R4 K241 ["FFlagAssistantGen3DImagePreviewTelemetry"]
      812 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      814 LOADK                            R9 K242 ["AssistantGen3DTelemetryV2"]
      815 CALL                             R8 1 1
      816 CALL                             R8 0 1
      817 SETTABLEKS                       R8 R4 K243 ["FFlagAssistantGen3DTelemetryV2"]
      819 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      821 LOADK                            R9 K244 ["AssistantGenerateLayoutCalloutCancel"]
      822 CALL                             R8 1 1
      823 CALL                             R8 0 1
      824 SETTABLEKS                       R8 R4 K245 ["FFlagAssistantGenerateLayoutCalloutCancel"]
      826 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      828 LOADK                            R9 K246 ["AssistantGenerateLayoutTool"]
      829 CALL                             R8 1 1
      830 CALL                             R8 0 1
      831 SETTABLEKS                       R8 R4 K247 ["FFlagAssistantGenerateLayoutTool"]
      833 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      835 LOADK                            R9 K248 ["AssistantGenerateSceneInputValidation"]
      836 CALL                             R8 1 1
      837 CALL                             R8 0 1
      838 SETTABLEKS                       R8 R4 K249 ["FFlagAssistantGenerateSceneInputValidation"]
      840 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      842 LOADK                            R9 K250 ["AssistantGenerateSceneMeshGenToggle"]
      843 CALL                             R8 1 1
      844 CALL                             R8 0 1
      845 SETTABLEKS                       R8 R4 K251 ["FFlagAssistantGenerateSceneMeshGenToggle"]
      847 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      849 LOADK                            R9 K252 ["AssistantGenerateSceneQuality"]
      850 CALL                             R8 1 1
      851 CALL                             R8 0 1
      852 SETTABLEKS                       R8 R4 K253 ["FFlagAssistantGenerateSceneQuality"]
      854 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      856 LOADK                            R9 K254 ["AssistantGrepSearchKeepEmptyLines"]
      857 CALL                             R8 1 1
      858 CALL                             R8 0 1
      859 SETTABLEKS                       R8 R4 K255 ["FFlagAssistantGrepSearchKeepEmptyLines"]
      861 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      863 LOADK                            R9 K256 ["AssistantHideContent"]
      864 CALL                             R8 1 1
      865 CALL                             R8 0 1
      866 SETTABLEKS                       R8 R4 K257 ["FFlagAssistantHideContent"]
      868 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      870 LOADK                            R9 K258 ["AssistantAddPaddingToFillRow"]
      871 CALL                             R8 1 1
      872 CALL                             R8 0 1
      873 SETTABLEKS                       R8 R4 K259 ["FFlagAssistantAddPaddingToFillRow"]
      875 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      877 LOADK                            R9 K260 ["AssistantHidePinForBuild"]
      878 CALL                             R8 1 1
      879 CALL                             R8 0 1
      880 SETTABLEKS                       R8 R4 K261 ["FFlagAssistantHidePinForBuild"]
      882 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      884 LOADK                            R9 K262 ["AssistantHintMultiEditOverExecLuau"]
      885 CALL                             R8 1 1
      886 CALL                             R8 0 1
      887 SETTABLEKS                       R8 R4 K263 ["FFlagAssistantHintMultiEditOverExecLuau"]
      889 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      891 LOADK                            R9 K264 ["AssistantImageGenAbortPollOn4xx"]
      892 CALL                             R8 1 1
      893 CALL                             R8 0 1
      894 SETTABLEKS                       R8 R4 K265 ["FFlagAssistantImageGenAbortPollOn4xx"]
      896 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      898 LOADK                            R9 K266 ["AssistantImageSelectionWizardModeMeshGen"]
      899 CALL                             R8 1 1
      900 CALL                             R8 0 1
      901 SETTABLEKS                       R8 R4 K267 ["FFlagAssistantImageSelectionWizardModeMeshGen"]
      903 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      905 LOADK                            R9 K268 ["AssistantImageSelectionWizardModePrimitiveGen"]
      906 CALL                             R8 1 1
      907 CALL                             R8 0 1
      908 SETTABLEKS                       R8 R4 K269 ["FFlagAssistantImageSelectionWizardModePrimitiveGen"]
      910 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      912 LOADK                            R9 K270 ["AssistantImageSelectionWizardModeTextureGen"]
      913 CALL                             R8 1 1
      914 CALL                             R8 0 1
      915 SETTABLEKS                       R8 R4 K271 ["FFlagAssistantImageSelectionWizardModeTextureGen"]
      917 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      919 LOADK                            R9 K272 ["AssistantIncorrectAttachPrimGenImageToInput"]
      920 CALL                             R8 1 1
      921 CALL                             R8 0 1
      922 SETTABLEKS                       R8 R4 K273 ["FFlagAssistantIncorrectAttachPrimGenImageToInput"]
      924 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      926 LOADK                            R9 K274 ["AssistantInsertAssetSandboxProceduralModels"]
      927 CALL                             R8 1 1
      928 CALL                             R8 0 1
      929 SETTABLEKS                       R8 R4 K275 ["FFlagAssistantInsertAssetSandboxProceduralModels"]
      931 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      933 LOADK                            R9 K276 ["AssistantInsertAssetSandboxRemoveLoadOwnedAsset"]
      934 CALL                             R8 1 1
      935 CALL                             R8 0 1
      936 SETTABLEKS                       R8 R4 K277 ["FFlagAssistantInsertAssetSandboxRemoveLoadOwnedAsset"]
      938 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      940 LOADK                            R9 K278 ["AssistantInsertAssetSandboxScripts"]
      941 CALL                             R8 1 1
      942 CALL                             R8 0 1
      943 SETTABLEKS                       R8 R4 K279 ["FFlagAssistantInsertAssetSandboxScripts"]
      945 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      947 LOADK                            R9 K280 ["AssistantJobWaitExternalMcp"]
      948 CALL                             R8 1 1
      949 CALL                             R8 0 1
      950 SETTABLEKS                       R8 R4 K281 ["FFlagAssistantJobWaitExternalMcp"]
      952 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      954 LOADK                            R9 K282 ["AssistantListPluginGuisTool"]
      955 CALL                             R8 1 1
      956 CALL                             R8 0 1
      957 SETTABLEKS                       R8 R4 K283 ["FFlagAssistantListPluginGuisTool"]
      959 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      961 LOADK                            R9 K284 ["AssistantMarkdownStreaming"]
      962 CALL                             R8 1 1
      963 CALL                             R8 0 1
      964 SETTABLEKS                       R8 R4 K285 ["FFlagAssistantMarkdownStreaming"]
      966 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      968 LOADK                            R9 K286 ["AssistantMcpImageGenShortcut"]
      969 CALL                             R8 1 1
      970 CALL                             R8 0 1
      971 SETTABLEKS                       R8 R4 K287 ["FFlagAssistantMcpImageGenShortcut"]
      973 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      975 LOADK                            R9 K288 ["AssistantMcpListPlaceTool"]
      976 CALL                             R8 1 1
      977 CALL                             R8 0 1
      978 SETTABLEKS                       R8 R4 K289 ["FFlagAssistantMcpListPlaceTool"]
      980 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      982 LOADK                            R9 K290 ["AssistantMcpListSkillsTool"]
      983 CALL                             R8 1 1
      984 CALL                             R8 0 1
      985 SETTABLEKS                       R8 R4 K291 ["FFlagAssistantMcpListSkillsTool"]
      987 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      989 LOADK                            R9 K292 ["AssistantMcpListStudiosFullPath"]
      990 CALL                             R8 1 1
      991 CALL                             R8 0 1
      992 SETTABLEKS                       R8 R4 K293 ["FFlagAssistantMcpListStudiosFullPath"]
      994 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      996 LOADK                            R9 K294 ["AssistantMcpListStudiosTool"]
      997 CALL                             R8 1 1
      998 CALL                             R8 0 1
      999 SETTABLEKS                       R8 R4 K295 ["FFlagAssistantMcpListStudiosTool"]
     1001 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1003 LOADK                            R9 K296 ["AssistantMcpSubmitFeedbackTool"]
     1004 CALL                             R8 1 1
     1005 CALL                             R8 0 1
     1006 SETTABLEKS                       R8 R4 K297 ["FFlagAssistantMcpSubmitFeedbackTool"]
     1008 GETTABLEKS                       R9 R3 K16 ["createGetFFlag"]
     1010 LOADK                            R10 K298 ["AssistantMcpCapturePerTurn"]
     1011 CALL                             R9 1 1
     1012 CALL                             R9 0 1
     1013 AND                              R8 R9 R7
     1014 SETTABLEKS                       R8 R4 K299 ["FFlagAssistantMcpCapturePerTurn"]
     1016 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1018 LOADK                            R9 K300 ["MCPWebSocketRetryOnStartError"]
     1019 CALL                             R8 1 1
     1020 CALL                             R8 0 1
     1021 JUMPIFNOT                        R8 ; [+5]
     1022 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1024 LOADK                            R9 K301 ["AssistantMCPProxyAuthRejectedWarn"]
     1025 CALL                             R8 1 1
     1026 CALL                             R8 0 1
     1027 SETTABLEKS                       R8 R4 K302 ["FFlagAssistantMCPProxyAuthRejectedWarn"]
     1029 GETTABLEKS                       R9 R3 K16 ["createGetFFlag"]
     1031 LOADK                            R10 K303 ["AssistantMCPVideoCapture"]
     1032 CALL                             R9 1 1
     1033 CALL                             R9 0 1
     1034 AND                              R8 R9 R6
     1035 SETTABLEKS                       R8 R4 K304 ["FFlagAssistantMCPVideoCapture"]
     1037 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1039 LOADK                            R9 K305 ["AssistantMeshGenAutoExpandCollapse"]
     1040 CALL                             R8 1 1
     1041 CALL                             R8 0 1
     1042 SETTABLEKS                       R8 R4 K306 ["FFlagAssistantMeshGenAutoExpandCollapse"]
     1044 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1046 LOADK                            R9 K307 ["AssistantMeshGenHintImage"]
     1047 CALL                             R8 1 1
     1048 CALL                             R8 0 1
     1049 SETTABLEKS                       R8 R4 K308 ["FFlagAssistantMeshGenHintImage"]
     1051 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1053 LOADK                            R9 K309 ["AssistantMeshGenImageGenPromptTemplateEnabled"]
     1054 CALL                             R8 1 1
     1055 CALL                             R8 0 1
     1056 SETTABLEKS                       R8 R4 K310 ["FFlagAssistantMeshGenImageGenPromptTemplateEnabled"]
     1058 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1060 LOADK                            R9 K311 ["AssistantMeshGenRemoveAdminOptions"]
     1061 CALL                             R8 1 1
     1062 CALL                             R8 0 1
     1063 SETTABLEKS                       R8 R4 K312 ["FFlagAssistantMeshGenRemoveAdminOptions"]
     1065 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1067 LOADK                            R9 K313 ["AssistantMeshGenSharedPlacement"]
     1068 CALL                             R8 1 1
     1069 CALL                             R8 0 1
     1070 SETTABLEKS                       R8 R4 K314 ["FFlagAssistantMeshGenSharedPlacement"]
     1072 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1074 LOADK                            R9 K315 ["AssistantMultiEditExternalClient"]
     1075 CALL                             R8 1 1
     1076 CALL                             R8 0 1
     1077 SETTABLEKS                       R8 R4 K316 ["FFlagAssistantMultiEditExternalClient"]
     1079 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1081 LOADK                            R9 K317 ["AssistantNumberRowPartialInput"]
     1082 CALL                             R8 1 1
     1083 CALL                             R8 0 1
     1084 SETTABLEKS                       R8 R4 K318 ["FFlagAssistantNumberRowPartialInput"]
     1086 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1088 LOADK                            R9 K319 ["AssistantOmitSlashToolCallDroppedFields"]
     1089 CALL                             R8 1 1
     1090 CALL                             R8 0 1
     1091 SETTABLEKS                       R8 R4 K320 ["FFlagAssistantOmitSlashToolCallDroppedFields"]
     1093 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1095 LOADK                            R9 K321 ["AssistantOpenCloudInvokeTool2"]
     1096 CALL                             R8 1 1
     1097 CALL                             R8 0 1
     1098 SETTABLEKS                       R8 R4 K322 ["FFlagAssistantOpenCloudInvokeTool"]
     1100 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1102 LOADK                            R9 K323 ["AssistantPinForBuildUI"]
     1103 CALL                             R8 1 1
     1104 CALL                             R8 0 1
     1105 SETTABLEKS                       R8 R4 K324 ["FFlagAssistantPinForBuildUI"]
     1107 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1109 LOADK                            R9 K325 ["AssistantPlanRevisionList"]
     1110 CALL                             R8 1 1
     1111 CALL                             R8 0 1
     1112 SETTABLEKS                       R8 R4 K326 ["FFlagAssistantPlanRevisionList"]
     1114 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1116 LOADK                            R9 K327 ["AssistantPlaytestContext"]
     1117 CALL                             R8 1 1
     1118 CALL                             R8 0 1
     1119 SETTABLEKS                       R8 R4 K328 ["FFlagAssistantPlaytestContext"]
     1121 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1123 LOADK                            R9 K329 ["AssistantPlaytestKGEnabled"]
     1124 CALL                             R8 1 1
     1125 CALL                             R8 0 1
     1126 SETTABLEKS                       R8 R4 K330 ["FFlagAssistantPlaytestKGEnabled"]
     1128 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1130 LOADK                            R9 K331 ["AssistantPlaytestToolFix"]
     1131 CALL                             R8 1 1
     1132 CALL                             R8 0 1
     1133 SETTABLEKS                       R8 R4 K332 ["FFlagAssistantPlaytestToolFix"]
     1135 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1137 LOADK                            R9 K333 ["AssistantPromptHistoryFromConversation"]
     1138 CALL                             R8 1 1
     1139 CALL                             R8 0 1
     1140 SETTABLEKS                       R8 R4 K334 ["FFlagAssistantPromptHistoryFromConversation"]
     1142 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1144 LOADK                            R9 K335 ["AssistantPromptModeratedError"]
     1145 CALL                             R8 1 1
     1146 CALL                             R8 0 1
     1147 SETTABLEKS                       R8 R4 K336 ["FFlagAssistantPromptModeratedError"]
     1149 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1151 LOADK                            R9 K337 ["AssistantReadFileRejectRangeWithEntireFile"]
     1152 CALL                             R8 1 1
     1153 CALL                             R8 0 1
     1154 SETTABLEKS                       R8 R4 K338 ["FFlagAssistantReadFileRejectRangeWithEntireFile"]
     1156 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1158 LOADK                            R9 K339 ["AssistantRemoveWaitForPendingSavesOnDestroy"]
     1159 CALL                             R8 1 1
     1160 CALL                             R8 0 1
     1161 SETTABLEKS                       R8 R4 K340 ["FFlagAssistantRemoveWaitForPendingSavesOnDestroy"]
     1163 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1165 LOADK                            R9 K341 ["AssistantRestoreCameraStateInExec"]
     1166 CALL                             R8 1 1
     1167 CALL                             R8 0 1
     1168 SETTABLEKS                       R8 R4 K342 ["FFlagAssistantRestoreCameraStateInExec"]
     1170 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1172 LOADK                            R9 K343 ["AssistantRestoreCameraStateInExecWarn"]
     1173 CALL                             R8 1 1
     1174 CALL                             R8 0 1
     1175 SETTABLEKS                       R8 R4 K344 ["FFlagAssistantRestoreCameraStateInExecWarn"]
     1177 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1179 LOADK                            R9 K345 ["AssistantRestoreMostRecentThread"]
     1180 CALL                             R8 1 1
     1181 CALL                             R8 0 1
     1182 SETTABLEKS                       R8 R4 K346 ["FFlagAssistantRestoreMostRecentThread"]
     1184 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1186 LOADK                            R9 K347 ["AssistantSavePlaceTool"]
     1187 CALL                             R8 1 1
     1188 CALL                             R8 0 1
     1189 SETTABLEKS                       R8 R4 K348 ["FFlagAssistantSavePlaceTool"]
     1191 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1193 LOADK                            R9 K349 ["AssistantScreenCaptureSubagentPluginGuis"]
     1194 CALL                             R8 1 1
     1195 CALL                             R8 0 1
     1196 SETTABLEKS                       R8 R4 K350 ["FFlagAssistantScreenCaptureSubagentPluginGuis"]
     1198 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1200 LOADK                            R9 K351 ["AssistantScrollableAskInputForm"]
     1201 CALL                             R8 1 1
     1202 CALL                             R8 0 1
     1203 SETTABLEKS                       R8 R4 K352 ["FFlagAssistantScrollableAskInputForm"]
     1205 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1207 LOADK                            R9 K353 ["AssistantSegmentationBridge"]
     1208 CALL                             R8 1 1
     1209 CALL                             R8 0 1
     1210 SETTABLEKS                       R8 R4 K354 ["FFlagAssistantSegmentationBridge"]
     1212 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1214 LOADK                            R9 K355 ["AssistantSegmentationUIFixes"]
     1215 CALL                             R8 1 1
     1216 CALL                             R8 0 1
     1217 SETTABLEKS                       R8 R4 K356 ["FFlagAssistantSegmentationUIFixes"]
     1219 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1221 LOADK                            R9 K357 ["AssistantSegmentMeshCleanupWorldWrapper"]
     1222 CALL                             R8 1 1
     1223 CALL                             R8 0 1
     1224 SETTABLEKS                       R8 R4 K358 ["FFlagAssistantSegmentMeshCleanupWorldWrapper"]
     1226 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1228 LOADK                            R9 K359 ["AssistantSegmentMeshTool"]
     1229 CALL                             R8 1 1
     1230 CALL                             R8 0 1
     1231 SETTABLEKS                       R8 R4 K360 ["FFlagAssistantSegmentMeshTool"]
     1233 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1235 LOADK                            R9 K361 ["AssistantSegmentMeshUseSourceMeshCFrame"]
     1236 CALL                             R8 1 1
     1237 CALL                             R8 0 1
     1238 SETTABLEKS                       R8 R4 K362 ["FFlagAssistantSegmentMeshUseSourceMeshCFrame"]
     1240 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1242 LOADK                            R9 K363 ["AssistantSharedVector3Input"]
     1243 CALL                             R8 1 1
     1244 CALL                             R8 0 1
     1245 SETTABLEKS                       R8 R4 K364 ["FFlagAssistantSharedVector3Input"]
     1247 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1249 LOADK                            R9 K365 ["AssistantShorterCapturePluginGuiDescription"]
     1250 CALL                             R8 1 1
     1251 CALL                             R8 0 1
     1252 SETTABLEKS                       R8 R4 K366 ["FFlagAssistantShorterCapturePluginGuiDescription"]
     1254 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1256 LOADK                            R9 K367 ["AssistantSkillsShowDisabled"]
     1257 CALL                             R8 1 1
     1258 CALL                             R8 0 1
     1259 SETTABLEKS                       R8 R4 K368 ["FFlagAssistantSkillsShowDisabled"]
     1261 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1263 LOADK                            R9 K369 ["AssistantSkillToolNameReplace"]
     1264 CALL                             R8 1 1
     1265 CALL                             R8 0 1
     1266 SETTABLEKS                       R8 R4 K370 ["FFlagAssistantSkillToolNameReplace"]
     1268 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1270 LOADK                            R9 K371 ["AssistantSlashCommandStepBackNavigation"]
     1271 CALL                             R8 1 1
     1272 CALL                             R8 0 1
     1273 SETTABLEKS                       R8 R4 K372 ["FFlagAssistantSlashCommandStepBackNavigation"]
     1275 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1277 LOADK                            R9 K373 ["AssistantSlashToolNameAndError"]
     1278 CALL                             R8 1 1
     1279 CALL                             R8 0 1
     1280 SETTABLEKS                       R8 R4 K374 ["FFlagAssistantSlashToolNameAndError"]
     1282 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1284 LOADK                            R9 K375 ["AssistantStartStopPlayBusyCheck"]
     1285 CALL                             R8 1 1
     1286 CALL                             R8 0 1
     1287 SETTABLEKS                       R8 R4 K376 ["FFlagAssistantStartStopPlayBusyCheck"]
     1289 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1291 LOADK                            R9 K377 ["AssistantTestLLMPreserveThinking"]
     1292 LOADB                            R10 1
     1293 CALL                             R8 2 1
     1294 CALL                             R8 0 1
     1295 SETTABLEKS                       R8 R4 K378 ["FFlagAssistantTestLLMPreserveThinking"]
     1297 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1299 LOADK                            R9 K379 ["AssistantTestLLMThinkingEnabled"]
     1300 LOADB                            R10 1
     1301 CALL                             R8 2 1
     1302 CALL                             R8 0 1
     1303 SETTABLEKS                       R8 R4 K380 ["FFlagAssistantTestLLMThinkingEnabled"]
     1305 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1307 LOADK                            R9 K381 ["AssistantTextureGenAutoSelectView"]
     1308 CALL                             R8 1 1
     1309 CALL                             R8 0 1
     1310 SETTABLEKS                       R8 R4 K382 ["FFlagAssistantTextureGenAutoSelectView"]
     1312 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1314 LOADK                            R9 K383 ["AssistantTextureGenMcpPreviewReference"]
     1315 CALL                             R8 1 1
     1316 CALL                             R8 0 1
     1317 SETTABLEKS                       R8 R4 K384 ["FFlagAssistantTextureGenMcpPreviewReference"]
     1319 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1321 LOADK                            R9 K385 ["AssistantTextureGenMcpQualityAutoView"]
     1322 CALL                             R8 1 1
     1323 CALL                             R8 0 1
     1324 SETTABLEKS                       R8 R4 K386 ["FFlagAssistantTextureGenMcpQualityAutoView"]
     1326 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1328 LOADK                            R9 K387 ["AssistantTextureGenModelSelection"]
     1329 CALL                             R8 1 1
     1330 CALL                             R8 0 1
     1331 SETTABLEKS                       R8 R4 K388 ["FFlagAssistantTextureGenModelSelection"]
     1333 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1335 LOADK                            R9 K389 ["AssistantTextureGenTool"]
     1336 CALL                             R8 1 1
     1337 CALL                             R8 0 1
     1338 SETTABLEKS                       R8 R4 K390 ["FFlagAssistantTextureGenTool"]
     1340 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1342 LOADK                            R9 K391 ["AssistantTextureGenUseSourceMeshCFrame"]
     1343 CALL                             R8 1 1
     1344 CALL                             R8 0 1
     1345 SETTABLEKS                       R8 R4 K392 ["FFlagAssistantTextureGenUseSourceMeshCFrame"]
     1347 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1349 LOADK                            R9 K393 ["AssistantToolPermissionQuestion"]
     1350 CALL                             R8 1 1
     1351 CALL                             R8 0 1
     1352 SETTABLEKS                       R8 R4 K394 ["FFlagAssistantToolPermissionQuestion"]
     1354 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1356 LOADK                            R9 K395 ["AssistantToolSkillDescriptions"]
     1357 CALL                             R8 1 1
     1358 CALL                             R8 0 1
     1359 SETTABLEKS                       R8 R4 K396 ["FFlagAssistantToolSkillDescriptions"]
     1361 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1363 LOADK                            R9 K397 ["AssistantTruncatePrimGenHeader"]
     1364 CALL                             R8 1 1
     1365 CALL                             R8 0 1
     1366 SETTABLEKS                       R8 R4 K398 ["FFlagAssistantTruncatePrimGenHeader"]
     1368 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1370 LOADK                            R9 K399 ["AssistantUntitledChatPlaceholder"]
     1371 CALL                             R8 1 1
     1372 CALL                             R8 0 1
     1373 SETTABLEKS                       R8 R4 K400 ["FFlagAssistantUntitledChatPlaceholder"]
     1375 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1377 LOADK                            R9 K401 ["AssistantUseFoundationTextArea"]
     1378 CALL                             R8 1 1
     1379 CALL                             R8 0 1
     1380 SETTABLEKS                       R8 R4 K402 ["FFlagAssistantUseFoundationTextArea"]
     1382 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1384 LOADK                            R9 K403 ["AssistantUseNewTags"]
     1385 CALL                             R8 1 1
     1386 CALL                             R8 0 1
     1387 SETTABLEKS                       R8 R4 K404 ["FFlagAssistantUseNewTags"]
     1389 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1391 LOADK                            R9 K405 ["AssistantUseRemoteService2"]
     1392 CALL                             R8 1 1
     1393 CALL                             R8 0 1
     1394 SETTABLEKS                       R8 R4 K406 ["FFlagAssistantUseRemoteService"]
     1396 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1398 LOADK                            R9 K407 ["AssistantUseRemoteServiceExp"]
     1399 CALL                             R8 1 1
     1400 CALL                             R8 0 1
     1401 SETTABLEKS                       R8 R4 K408 ["FFlagAssistantUseRemoteServiceExp"]
     1403 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1405 LOADK                            R9 K409 ["AssistantUseVariantHttpTransport"]
     1406 CALL                             R8 1 1
     1407 CALL                             R8 0 1
     1408 SETTABLEKS                       R8 R4 K410 ["FFlagAssistantUseVariantHttpTransport"]
     1410 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1412 LOADK                            R9 K411 ["AssistantUserInputPluginGuiTarget"]
     1413 CALL                             R8 1 1
     1414 CALL                             R8 0 1
     1415 SETTABLEKS                       R8 R4 K412 ["FFlagAssistantUserInputPluginGuiTarget"]
     1417 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1419 LOADK                            R9 K413 ["AssistantVersionMismatchWarning"]
     1420 CALL                             R8 1 1
     1421 CALL                             R8 0 1
     1422 SETTABLEKS                       R8 R4 K414 ["FFlagAssistantVersionMismatchWarning"]
     1424 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1426 LOADK                            R9 K415 ["AssistantVideoCaptureTool"]
     1427 CALL                             R8 1 1
     1428 CALL                             R8 0 1
     1429 SETTABLEKS                       R8 R4 K416 ["FFlagAssistantVideoCaptureTool"]
     1431 GETTABLEKS                       R9 R3 K16 ["createGetFFlag"]
     1433 LOADK                            R10 K417 ["AssistantVirtualInputEnabled"]
     1434 CALL                             R9 1 1
     1435 CALL                             R9 0 1
     1436 AND                              R8 R9 R5
     1437 SETTABLEKS                       R8 R4 K418 ["FFlagAssistantVirtualInputEnabled"]
     1439 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1441 LOADK                            R9 K419 ["AvatarPreviewerAvatarCreationDefaultBodyOnly"]
     1442 CALL                             R8 1 1
     1443 CALL                             R8 0 1
     1444 SETTABLEKS                       R8 R4 K420 ["FFlagAvatarPreviewerAvatarCreationDefaultBodyOnly"]
     1446 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1448 LOADK                            R9 K421 ["AvatarPreviewerAvatarCreationDynamicHeadOff"]
     1449 CALL                             R8 1 1
     1450 CALL                             R8 0 1
     1451 SETTABLEKS                       R8 R4 K422 ["FFlagAvatarPreviewerAvatarCreationDynamicHeadOff"]
     1453 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1455 LOADK                            R9 K423 ["AvatarPreviewerAvatarCreationDynamicHeadOption"]
     1456 CALL                             R8 1 1
     1457 CALL                             R8 0 1
     1458 SETTABLEKS                       R8 R4 K424 ["FFlagAvatarPreviewerAvatarCreationDynamicHeadOption"]
     1460 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1462 LOADK                            R9 K425 ["AvatarPreviewerAvatarCreationR15PlusOn"]
     1463 CALL                             R8 1 1
     1464 CALL                             R8 0 1
     1465 SETTABLEKS                       R8 R4 K426 ["FFlagAvatarPreviewerAvatarCreationR15PlusOn"]
     1467 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1469 LOADK                            R9 K427 ["AvatarPreviewerAvatarCreationR15PlusOption"]
     1470 CALL                             R8 1 1
     1471 CALL                             R8 0 1
     1472 SETTABLEKS                       R8 R4 K428 ["FFlagAvatarPreviewerAvatarCreationR15PlusOption"]
     1474 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1476 LOADK                            R9 K429 ["DebugAssistantAgentSpecPicker"]
     1477 CALL                             R8 1 1
     1478 CALL                             R8 0 1
     1479 SETTABLEKS                       R8 R4 K430 ["FFlagDebugAssistantAgentSpecPicker"]
     1481 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1483 LOADK                            R9 K431 ["DebugAssistantEval"]
     1484 CALL                             R8 1 1
     1485 CALL                             R8 0 1
     1486 SETTABLEKS                       R8 R4 K432 ["FFlagDebugAssistantEval"]
     1488 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1490 LOADK                            R9 K433 ["DebugAssistantMcpCaptureLogging"]
     1491 CALL                             R8 1 1
     1492 CALL                             R8 0 1
     1493 SETTABLEKS                       R8 R4 K434 ["FFlagDebugAssistantMcpCaptureLogging"]
     1495 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1497 LOADK                            R9 K435 ["DebugAssistantMultiPlayerAgentsLog"]
     1498 CALL                             R8 1 1
     1499 CALL                             R8 0 1
     1500 SETTABLEKS                       R8 R4 K436 ["FFlagDebugAssistantMultiPlayerAgentsLog"]
     1502 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1504 LOADK                            R9 K437 ["DebugEnableTestLLMAdapter"]
     1505 CALL                             R8 1 1
     1506 CALL                             R8 0 1
     1507 SETTABLEKS                       R8 R4 K438 ["FFlagDebugEnableTestLLMAdapter"]
     1509 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1511 LOADK                            R9 K439 ["DebugMockPrimitiveGenBackend"]
     1512 CALL                             R8 1 1
     1513 CALL                             R8 0 1
     1514 SETTABLEKS                       R8 R4 K440 ["FFlagDebugMockPrimitiveGenBackend"]
     1516 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1518 LOADK                            R9 K441 ["DisableMCPConnectionIndicator"]
     1519 CALL                             R8 1 1
     1520 CALL                             R8 0 1
     1521 SETTABLEKS                       R8 R4 K442 ["FFlagDisableMCPConnectionIndicator"]
     1523 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1525 LOADK                            R9 K443 ["FFlagDisableNavigationConfirmation"]
     1526 CALL                             R8 1 1
     1527 CALL                             R8 0 1
     1528 SETTABLEKS                       R8 R4 K443 ["FFlagDisableNavigationConfirmation"]
     1530 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1532 LOADK                            R9 K444 ["DisableNewSmartSize"]
     1533 CALL                             R8 1 1
     1534 CALL                             R8 0 1
     1535 SETTABLEKS                       R8 R4 K445 ["FFlagDisableNewSmartSize"]
     1537 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1539 LOADK                            R9 K446 ["DisableOldSmartSize"]
     1540 CALL                             R8 1 1
     1541 CALL                             R8 0 1
     1542 SETTABLEKS                       R8 R4 K447 ["FFlagDisableOldSmartSize"]
     1544 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1546 LOADK                            R9 K448 ["FFlagDisableStartStopPlayConfirmation"]
     1547 CALL                             R8 1 1
     1548 CALL                             R8 0 1
     1549 SETTABLEKS                       R8 R4 K448 ["FFlagDisableStartStopPlayConfirmation"]
     1551 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1553 LOADK                            R9 K449 ["FFlagDisableUserInputConfirmation"]
     1554 CALL                             R8 1 1
     1555 CALL                             R8 0 1
     1556 SETTABLEKS                       R8 R4 K449 ["FFlagDisableUserInputConfirmation"]
     1558 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1560 LOADK                            R9 K450 ["EnableAssistantImageUpload"]
     1561 CALL                             R8 1 1
     1562 CALL                             R8 0 1
     1563 SETTABLEKS                       R8 R4 K451 ["FFlagEnableAssistantImageUpload"]
     1565 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1567 LOADK                            R9 K452 ["EnablePlaytestSubagent"]
     1568 CALL                             R8 1 1
     1569 CALL                             R8 0 1
     1570 SETTABLEKS                       R8 R4 K453 ["FFlagEnablePlaytestSubagent"]
     1572 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1574 LOADK                            R9 K454 ["MarkdownTagFallbacks"]
     1575 CALL                             R8 1 1
     1576 CALL                             R8 0 1
     1577 SETTABLEKS                       R8 R4 K455 ["FFlagMarkdownTagFallbacks"]
     1579 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1581 LOADK                            R9 K456 ["MCPAssistantAzureOpenAI"]
     1582 CALL                             R8 1 1
     1583 CALL                             R8 0 1
     1584 SETTABLEKS                       R8 R4 K457 ["FFlagMCPAssistantAzureOpenAI"]
     1586 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1588 LOADK                            R9 K458 ["MCPAssistantManagementMenu5"]
     1589 CALL                             R8 1 1
     1590 CALL                             R8 0 1
     1591 SETTABLEKS                       R8 R4 K459 ["FFlagMCPAssistantManagementMenu"]
     1593 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1595 LOADK                            R9 K460 ["MCPAssistantOpenAIPreserveThinking"]
     1596 CALL                             R8 1 1
     1597 CALL                             R8 0 1
     1598 SETTABLEKS                       R8 R4 K461 ["FFlagMCPAssistantOpenAIPreserveThinking"]
     1600 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1602 LOADK                            R9 K462 ["MCPAssistantOpenAIThinkingEnabled"]
     1603 CALL                             R8 1 1
     1604 CALL                             R8 0 1
     1605 SETTABLEKS                       R8 R4 K463 ["FFlagMCPAssistantOpenAIThinkingEnabled"]
     1607 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1609 LOADK                            R9 K464 ["MCPClientCountAsASetting"]
     1610 CALL                             R8 1 1
     1611 CALL                             R8 0 1
     1612 SETTABLEKS                       R8 R4 K465 ["FFlagMCPClientCountAsASetting"]
     1614 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1616 LOADK                            R9 K466 ["MCPConnectionIndicatorTooltip"]
     1617 CALL                             R8 1 1
     1618 CALL                             R8 0 1
     1619 SETTABLEKS                       R8 R4 K467 ["FFlagMCPConnectionIndicatorTooltip"]
     1621 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1623 LOADK                            R9 K468 ["MCPContentNormalization"]
     1624 CALL                             R8 1 1
     1625 CALL                             R8 0 1
     1626 SETTABLEKS                       R8 R4 K469 ["FFlagMCPContentNormalization"]
     1628 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1630 LOADK                            R9 K470 ["MCPEnableToolDisabling"]
     1631 CALL                             R8 1 1
     1632 CALL                             R8 0 1
     1633 SETTABLEKS                       R8 R4 K471 ["FFlagMCPEnableToolDisabling"]
     1635 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1637 LOADK                            R9 K472 ["PlaytestVision"]
     1638 CALL                             R8 1 1
     1639 CALL                             R8 0 1
     1640 SETTABLEKS                       R8 R4 K473 ["FFlagPlaytestVision"]
     1642 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1644 LOADK                            R9 K474 ["PrimGenBetterErrorType"]
     1645 CALL                             R8 1 1
     1646 CALL                             R8 0 1
     1647 SETTABLEKS                       R8 R4 K475 ["FFlagPrimGenBetterErrorType"]
     1649 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1651 LOADK                            R9 K476 ["PrimGenImageGenPromptTemplateEnabled"]
     1652 CALL                             R8 1 1
     1653 CALL                             R8 0 1
     1654 SETTABLEKS                       R8 R4 K477 ["FFlagPrimGenImageGenPromptTemplateEnabled"]
     1656 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1658 LOADK                            R9 K478 ["PrimGenVerboseDmIsUnReachableMsg"]
     1659 CALL                             R8 1 1
     1660 CALL                             R8 0 1
     1661 SETTABLEKS                       R8 R4 K479 ["FFlagPrimGenVerboseDmIsUnReachableMsg"]
     1663 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1665 LOADK                            R9 K480 ["PrimGenVersionMismatchError"]
     1666 CALL                             R8 1 1
     1667 CALL                             R8 0 1
     1668 SETTABLEKS                       R8 R4 K481 ["FFlagPrimGenVersionMismatchError"]
     1670 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1672 LOADK                            R9 K482 ["PropertiesExposeContentView"]
     1673 CALL                             R8 1 1
     1674 CALL                             R8 0 1
     1675 SETTABLEKS                       R8 R4 K483 ["FFlagPropertiesExposeContentView"]
     1677 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1679 LOADK                            R9 K484 ["ScreenCaptureCamera"]
     1680 CALL                             R8 1 1
     1681 CALL                             R8 0 1
     1682 SETTABLEKS                       R8 R4 K485 ["FFlagScreenCaptureCamera"]
     1684 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1686 LOADK                            R9 K486 ["ScriptDebuggerServiceEnabled2"]
     1687 CALL                             R8 1 1
     1688 CALL                             R8 0 1
     1689 SETTABLEKS                       R8 R4 K487 ["FFlagScriptDebuggerServiceEnabled"]
     1691 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1693 LOADK                            R9 K488 ["StudioAssistantPermissionSaveCancelFrame"]
     1694 CALL                             R8 1 1
     1695 CALL                             R8 0 1
     1696 SETTABLEKS                       R8 R4 K489 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
     1698 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1700 LOADK                            R9 K490 ["StudioAssistantPermissionsFilter"]
     1701 CALL                             R8 1 1
     1702 CALL                             R8 0 1
     1703 SETTABLEKS                       R8 R4 K491 ["FFlagStudioAssistantPermissionsFilter"]
     1705 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1707 LOADK                            R9 K492 ["StudioAssistantPermissionsHideNetwork"]
     1708 CALL                             R8 1 1
     1709 CALL                             R8 0 1
     1710 SETTABLEKS                       R8 R4 K493 ["FFlagStudioAssistantPermissionsHideNetwork"]
     1712 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1714 LOADK                            R9 K494 ["StudioMCPListStudiosFanOut"]
     1715 CALL                             R8 1 1
     1716 CALL                             R8 0 1
     1717 SETTABLEKS                       R8 R4 K495 ["FFlagStudioMCPListStudiosFanOut"]
     1719 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1721 LOADK                            R9 K496 ["SubagentScriptEditAutoConfirmation"]
     1722 CALL                             R8 1 1
     1723 CALL                             R8 0 1
     1724 SETTABLEKS                       R8 R4 K497 ["FFlagSubagentScriptEditAutoConfirmation"]
     1726 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1728 LOADK                            R9 K498 ["Texture2ModelSupportBetaFeature"]
     1729 CALL                             R8 1 1
     1730 CALL                             R8 0 1
     1731 SETTABLEKS                       R8 R4 K499 ["FFlagTexture2ModelSupportBetaFeature"]
     1733 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1735 LOADK                            R9 K501 ["AmrAssetDependencyGrantEventTimeout"]
     1736 LOADN                            R10 40
     1737 CALL                             R8 2 1
     1738 CALL                             R8 0 1
     1739 SETTABLEKS                       R8 R4 K502 ["FIntAmrAssetDependencyGrantEventTimeout"]
     1741 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1743 LOADK                            R9 K503 ["AssistantAnimationGenLocalBendMaxFlexDegrees"]
     1744 LOADN                            R10 120
     1745 CALL                             R8 2 1
     1746 CALL                             R8 0 1
     1747 SETTABLEKS                       R8 R4 K504 ["FIntAssistantAnimationGenLocalBendMaxFlexDegrees"]
     1749 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1751 LOADK                            R9 K505 ["AssistantAnimationGenPluginMinDurationSeconds"]
     1752 LOADN                            R10 1
     1753 CALL                             R8 2 1
     1754 CALL                             R8 0 1
     1755 SETTABLEKS                       R8 R4 K506 ["FIntAssistantAnimationGenPluginMinDurationSeconds"]
     1757 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1759 LOADK                            R9 K507 ["AssistantAnimationGenPluginMaxDurationSeconds"]
     1760 LOADN                            R10 30
     1761 CALL                             R8 2 1
     1762 CALL                             R8 0 1
     1763 SETTABLEKS                       R8 R4 K508 ["FIntAssistantAnimationGenPluginMaxDurationSeconds"]
     1765 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1767 LOADK                            R9 K509 ["AssistantAnimationGenSolveRetargetedPoseMaxIterations"]
     1768 LOADN                            R10 5
     1769 CALL                             R8 2 1
     1770 CALL                             R8 0 1
     1771 SETTABLEKS                       R8 R4 K510 ["FIntAssistantAnimationGenSolveRetargetedPoseMaxIterations"]
     1773 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1775 LOADK                            R9 K511 ["AssistantAutoSaveInterval"]
     1776 LOADN                            R10 60
     1777 CALL                             R8 2 1
     1778 CALL                             R8 0 1
     1779 SETTABLEKS                       R8 R4 K512 ["FIntAssistantAutoSaveInterval"]
     1781 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1783 LOADK                            R9 K513 ["AssistantCapturePluginGuiDelayFrames"]
     1784 LOADN                            R10 10
     1785 CALL                             R8 2 1
     1786 CALL                             R8 0 1
     1787 SETTABLEKS                       R8 R4 K514 ["FIntAssistantCapturePluginGuiDelayFrames"]
     1789 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1791 LOADK                            R9 K515 ["AssistantDebugToolMaxOutput"]
     1792 LOADN                            R10 20000
     1793 CALL                             R8 2 1
     1794 CALL                             R8 0 1
     1795 SETTABLEKS                       R8 R4 K516 ["FIntAssistantDebugToolMaxOutput"]
     1797 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1799 LOADK                            R9 K517 ["AssistantJobWaitDefaultTimeout"]
     1800 LOADN                            R10 600
     1801 CALL                             R8 2 1
     1802 CALL                             R8 0 1
     1803 SETTABLEKS                       R8 R4 K518 ["FIntAssistantJobWaitDefaultTimeout"]
     1805 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1807 LOADK                            R9 K519 ["AssistantJobWaitExternalMaxTimeout"]
     1808 LOADN                            R10 45
     1809 CALL                             R8 2 1
     1810 CALL                             R8 0 1
     1811 SETTABLEKS                       R8 R4 K520 ["FIntAssistantJobWaitExternalMaxTimeout"]
     1813 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1815 LOADK                            R9 K521 ["AssistantMaxDisplayTextChars"]
     1816 LOADK                            R10 K522 [100000]
     1817 CALL                             R8 2 1
     1818 CALL                             R8 0 1
     1819 SETTABLEKS                       R8 R4 K523 ["FIntAssistantMaxDisplayTextChars"]
     1821 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1823 LOADK                            R9 K524 ["AssistantMaxToolInputStringLen"]
     1824 LOADN                            R10 2000
     1825 CALL                             R8 2 1
     1826 CALL                             R8 0 1
     1827 SETTABLEKS                       R8 R4 K525 ["FIntAssistantMaxToolInputStringLen"]
     1829 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1831 LOADK                            R9 K526 ["AssistantMeshGenMaxTrianglesDefault"]
     1832 LOADN                            R10 10000
     1833 CALL                             R8 2 1
     1834 CALL                             R8 0 1
     1835 SETTABLEKS                       R8 R4 K527 ["FIntAssistantMeshGenMaxTrianglesDefault"]
     1837 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1839 LOADK                            R9 K528 ["AssistantMinPopoverHeight"]
     1840 LOADN                            R10 150
     1841 CALL                             R8 2 1
     1842 CALL                             R8 0 1
     1843 SETTABLEKS                       R8 R4 K529 ["FIntAssistantMinPopoverHeight"]
     1845 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1847 LOADK                            R9 K530 ["AssistantOpenCloudInvokeMaxFileSize"]
     1848 LOADK                            R10 K531 [20971520]
     1849 CALL                             R8 2 1
     1850 CALL                             R8 0 1
     1851 SETTABLEKS                       R8 R4 K532 ["FIntAssistantOpenCloudInvokeMaxFileSize"]
     1853 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1855 LOADK                            R9 K533 ["AssistantPersistenceMessageLoadLimit"]
     1856 LOADN                            R10 5
     1857 CALL                             R8 2 1
     1858 CALL                             R8 0 1
     1859 SETTABLEKS                       R8 R4 K534 ["FIntAssistantPersistenceMessageLoadLimit"]
     1861 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1863 LOADK                            R9 K535 ["AssistantPersistenceThreadLoadLimit"]
     1864 LOADN                            R10 5
     1865 CALL                             R8 2 1
     1866 CALL                             R8 0 1
     1867 SETTABLEKS                       R8 R4 K536 ["FIntAssistantPersistenceThreadLoadLimit"]
     1869 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1871 LOADK                            R9 K537 ["AssistantPostTurnRefreshDelaySeconds"]
     1872 LOADN                            R10 2
     1873 CALL                             R8 2 1
     1874 CALL                             R8 0 1
     1875 SETTABLEKS                       R8 R4 K538 ["FIntAssistantPostTurnRefreshDelaySeconds"]
     1877 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1879 LOADK                            R9 K539 ["AssistantPrimitiveGenMaxConcurrentJobs"]
     1880 LOADN                            R10 999
     1881 CALL                             R8 2 1
     1882 CALL                             R8 0 1
     1883 SETTABLEKS                       R8 R4 K540 ["FIntAssistantPrimitiveGenMaxConcurrentJobs"]
     1885 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1887 LOADK                            R9 K541 ["AssistantPrimitiveGenPollIntervalMs"]
     1888 LOADN                            R10 2000
     1889 CALL                             R8 2 1
     1890 CALL                             R8 0 1
     1891 SETTABLEKS                       R8 R4 K542 ["FIntAssistantPrimitiveGenPollIntervalMs"]
     1893 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1895 LOADK                            R9 K543 ["AssistantProcessEventTimeoutMS"]
     1896 LOADK                            R10 K544 [60000]
     1897 CALL                             R8 2 1
     1898 CALL                             R8 0 1
     1899 SETTABLEKS                       R8 R4 K545 ["FIntAssistantProcessEventTimeoutMS"]
     1901 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1903 LOADK                            R9 K546 ["AssistantSegmentMeshMaxUserParts"]
     1904 LOADN                            R10 16
     1905 CALL                             R8 2 1
     1906 CALL                             R8 0 1
     1907 SETTABLEKS                       R8 R4 K547 ["FIntAssistantSegmentMeshMaxUserParts"]
     1909 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1911 LOADK                            R9 K548 ["ConvAIMaxHistoryCount"]
     1912 LOADN                            R10 6
     1913 CALL                             R8 2 1
     1914 CALL                             R8 0 1
     1915 SETTABLEKS                       R8 R4 K549 ["FIntConvAIMaxHistoryCount"]
     1917 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1919 LOADK                            R9 K550 ["ExecuteLuauMaxJsonLength"]
     1920 LOADK                            R10 K522 [100000]
     1921 CALL                             R8 2 1
     1922 CALL                             R8 0 1
     1923 SETTABLEKS                       R8 R4 K551 ["FIntExecuteLuauMaxJsonLength"]
     1925 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1927 LOADK                            R9 K552 ["ExecuteLuauMaxStringLength"]
     1928 LOADK                            R10 K522 [100000]
     1929 CALL                             R8 2 1
     1930 CALL                             R8 0 1
     1931 SETTABLEKS                       R8 R4 K553 ["FIntExecuteLuauMaxStringLength"]
     1933 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1935 LOADK                            R9 K554 ["FromHistoryMaxResultChars"]
     1936 LOADK                            R10 K555 [200000]
     1937 CALL                             R8 2 1
     1938 CALL                             R8 0 1
     1939 SETTABLEKS                       R8 R4 K556 ["FIntFromHistoryMaxResultChars"]
     1941 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1943 LOADK                            R9 K557 ["GameTreeDefaultHeadLimit"]
     1944 LOADN                            R10 200
     1945 CALL                             R8 2 1
     1946 CALL                             R8 0 1
     1947 SETTABLEKS                       R8 R4 K558 ["FIntGameTreeDefaultHeadLimit"]
     1949 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1951 LOADK                            R9 K559 ["GameTreeDefaultMaxDepth"]
     1952 LOADN                            R10 3
     1953 CALL                             R8 2 1
     1954 CALL                             R8 0 1
     1955 SETTABLEKS                       R8 R4 K560 ["FIntGameTreeDefaultMaxDepth"]
     1957 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1959 LOADK                            R9 K561 ["GameTreeMaxAbsoluteDepth"]
     1960 LOADN                            R10 10
     1961 CALL                             R8 2 1
     1962 CALL                             R8 0 1
     1963 SETTABLEKS                       R8 R4 K562 ["FIntGameTreeMaxAbsoluteDepth"]
     1965 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1967 LOADK                            R9 K563 ["GameTreeYieldCheckInterval"]
     1968 LOADN                            R10 100
     1969 CALL                             R8 2 1
     1970 CALL                             R8 0 1
     1971 SETTABLEKS                       R8 R4 K564 ["FIntGameTreeYieldCheckInterval"]
     1973 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1975 LOADK                            R9 K565 ["GameTreeYieldFps"]
     1976 LOADN                            R10 60
     1977 CALL                             R8 2 1
     1978 CALL                             R8 0 1
     1979 SETTABLEKS                       R8 R4 K566 ["FIntGameTreeYieldFps"]
     1981 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1983 LOADK                            R9 K567 ["InspectInstanceMaxJsonLength"]
     1984 LOADN                            R10 500
     1985 CALL                             R8 2 1
     1986 CALL                             R8 0 1
     1987 SETTABLEKS                       R8 R4 K568 ["FIntInspectInstanceMaxJsonLength"]
     1989 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1991 LOADK                            R9 K569 ["InspectInstanceMaxMatches"]
     1992 LOADN                            R10 20
     1993 CALL                             R8 2 1
     1994 CALL                             R8 0 1
     1995 SETTABLEKS                       R8 R4 K570 ["FIntInspectInstanceMaxMatches"]
     1997 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     1999 LOADK                            R9 K571 ["InspectInstanceMaxStringLength"]
     2000 LOADN                            R10 1000
     2001 CALL                             R8 2 1
     2002 CALL                             R8 0 1
     2003 SETTABLEKS                       R8 R4 K572 ["FIntInspectInstanceMaxStringLength"]
     2005 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2007 LOADK                            R9 K573 ["MCPAssistantGenerationIndicatorWarningTime"]
     2008 LOADN                            R10 10
     2009 CALL                             R8 2 1
     2010 CALL                             R8 0 1
     2011 SETTABLEKS                       R8 R4 K574 ["FIntMCPAssistantGenerationIndicatorWarningTime"]
     2013 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2015 LOADK                            R9 K575 ["MCPAssistantInputAreaCharLimit"]
     2016 LOADN                            R10 4000
     2017 CALL                             R8 2 1
     2018 CALL                             R8 0 1
     2019 SETTABLEKS                       R8 R4 K576 ["FIntMCPAssistantInputAreaCharLimit"]
     2021 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2023 LOADK                            R9 K577 ["MCPAssistantMaxPromptHistory"]
     2024 LOADN                            R10 20
     2025 CALL                             R8 2 1
     2026 CALL                             R8 0 1
     2027 SETTABLEKS                       R8 R4 K578 ["FIntMCPAssistantMaxPromptHistory"]
     2029 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2031 LOADK                            R9 K579 ["MCPAssistantMaxToolCalls"]
     2032 LOADN                            R10 20
     2033 CALL                             R8 2 1
     2034 CALL                             R8 0 1
     2035 SETTABLEKS                       R8 R4 K580 ["FIntMCPAssistantMaxToolCalls"]
     2037 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2039 LOADK                            R9 K581 ["MinimumAssistantFreeTrialRemaining"]
     2040 LOADN                            R10 1
     2041 CALL                             R8 2 1
     2042 CALL                             R8 0 1
     2043 SETTABLEKS                       R8 R4 K582 ["FIntMinimumAssistantFreeTrialRemaining"]
     2045 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2047 LOADK                            R9 K583 ["MinimumAssistantRobuxBalance"]
     2048 LOADN                            R10 100
     2049 CALL                             R8 2 1
     2050 CALL                             R8 0 1
     2051 SETTABLEKS                       R8 R4 K584 ["FIntMinimumAssistantRobuxBalance"]
     2053 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2055 LOADK                            R9 K585 ["PlaytestLookBudget"]
     2056 LOADN                            R10 7
     2057 CALL                             R8 2 1
     2058 CALL                             R8 0 1
     2059 SETTABLEKS                       R8 R4 K586 ["FIntPlaytestLookBudget"]
     2061 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2063 LOADK                            R9 K587 ["PlaytestLookTimeoutMs"]
     2064 LOADK                            R10 K544 [60000]
     2065 CALL                             R8 2 1
     2066 CALL                             R8 0 1
     2067 SETTABLEKS                       R8 R4 K588 ["FIntPlaytestLookTimeoutMs"]
     2069 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2071 LOADK                            R9 K589 ["PlaytestMaxToolCalls"]
     2072 LOADN                            R10 50
     2073 CALL                             R8 2 1
     2074 CALL                             R8 0 1
     2075 SETTABLEKS                       R8 R4 K590 ["FIntPlaytestMaxToolCalls"]
     2077 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2079 LOADK                            R9 K591 ["PrimGenLongRunThresholdSec"]
     2080 LOADN                            R10 120
     2081 CALL                             R8 2 1
     2082 CALL                             R8 0 1
     2083 SETTABLEKS                       R8 R4 K592 ["FIntPrimGenLongRunThresholdSec"]
     2085 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2087 LOADK                            R9 K593 ["PrimGenTextMaxLength"]
     2088 LOADN                            R10 80
     2089 CALL                             R8 2 1
     2090 CALL                             R8 0 1
     2091 SETTABLEKS                       R8 R4 K594 ["FIntPrimGenTextMaxLength"]
     2093 GETTABLEKS                       R8 R3 K500 ["createGetFInt"]
     2095 LOADK                            R9 K595 ["UnitTestSubagentMaxToolCalls"]
     2096 LOADN                            R10 100
     2097 CALL                             R8 2 1
     2098 CALL                             R8 0 1
     2099 SETTABLEKS                       R8 R4 K596 ["FIntUnitTestSubagentMaxToolCalls"]
     2101 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2103 LOADK                            R9 K598 ["AssistantDebugCreditMeteringBlockReason"]
     2104 LOADK                            R10 K599 [""]
     2105 CALL                             R8 2 1
     2106 CALL                             R8 0 1
     2107 SETTABLEKS                       R8 R4 K600 ["FStringAssistantDebugCreditMeteringBlockReason"]
     2109 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2111 LOADK                            R9 K601 ["AssistantDisabledSubagents"]
     2112 LOADK                            R10 K599 [""]
     2113 CALL                             R8 2 1
     2114 CALL                             R8 0 1
     2115 SETTABLEKS                       R8 R4 K602 ["FStringAssistantDisabledSubagents"]
     2117 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2119 LOADK                            R9 K603 ["AssistantGen3dDefaultModel"]
     2120 LOADK                            R10 K604 ["Assistant/glm51-h200"]
     2121 CALL                             R8 2 1
     2122 CALL                             R8 0 1
     2123 SETTABLEKS                       R8 R4 K605 ["FStringAssistantGen3dDefaultModel"]
     2125 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2127 LOADK                            R9 K606 ["AssistantJobRunTools"]
     2128 LOADK                            R10 K607 ["generate_procedural_model,generate_mesh,generate_material,generate_avatar,generate_scene"]
     2129 CALL                             R8 2 1
     2130 CALL                             R8 0 1
     2131 SETTABLEKS                       R8 R4 K608 ["FStringAssistantJobRunTools"]
     2133 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2135 LOADK                            R9 K609 ["AssistantMeshGenImageGenModelOverride"]
     2136 LOADK                            R10 K610 ["gemini"]
     2137 CALL                             R8 2 1
     2138 CALL                             R8 0 1
     2139 SETTABLEKS                       R8 R4 K611 ["FStringAssistantMeshGenImageGenModelOverride"]
     2141 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2143 LOADK                            R9 K612 ["AssistantMeshGenImageGenPromptTemplate"]
     2144 LOADK                            R10 K599 [""]
     2145 CALL                             R8 2 1
     2146 CALL                             R8 0 1
     2147 SETTABLEKS                       R8 R4 K613 ["FStringAssistantMeshGenImageGenPromptTemplate"]
     2149 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2151 LOADK                            R9 K614 ["AssistantMeshGenInferenceServiceOverride"]
     2152 LOADK                            R10 K615 ["stage-diff-mesh-gen"]
     2153 CALL                             R8 2 1
     2154 CALL                             R8 0 1
     2155 SETTABLEKS                       R8 R4 K616 ["FStringAssistantMeshGenInferenceServiceOverride"]
     2157 GETIMPORT                        R8 K5 [require]
     2159 GETTABLEKS                       R9 R0 K617 ["FlagUtils"]
     2161 GETTABLEKS                       R9 R9 K618 ["createGetFStringAssistantMeshGenSchemaData"]
     2163 CALL                             R8 1 1
     2164 CALL                             R8 0 1
     2165 SETTABLEKS                       R8 R4 K619 ["FStringAssistantMeshGenSchemaData"]
     2167 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2169 LOADK                            R9 K620 ["AssistantModerateErrorMsg"]
     2170 LOADK                            R10 K621 ["prompt violates Roblox safety policy"]
     2171 CALL                             R8 2 1
     2172 CALL                             R8 0 1
     2173 SETTABLEKS                       R8 R4 K622 ["FStringAssistantModerateErrorMsg"]
     2175 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2177 LOADK                            R9 K623 ["AssistantSkillsAllowlist"]
     2178 LOADK                            R10 K624 ["docs-search: true, scene-analysis: true, device-simulator: true, perf-profiling: true, create-skill: true, unit-test: true, convert-to-streaming: false, import-asset: true"]
     2179 CALL                             R8 2 1
     2180 CALL                             R8 0 1
     2181 SETTABLEKS                       R8 R4 K625 ["FStringAssistantSkillsAllowlist"]
     2183 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2185 LOADK                            R9 K626 ["AssistantTestLLMReasoningEffort"]
     2186 LOADK                            R10 K627 ["high"]
     2187 CALL                             R8 2 1
     2188 CALL                             R8 0 1
     2189 SETTABLEKS                       R8 R4 K628 ["FStringAssistantTestLLMReasoningEffort"]
     2191 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2193 LOADK                            R9 K629 ["AssistantToolsExcludedDirectories"]
     2194 LOADK                            R10 K630 ["CoreGui,PlayerGui,LoadedCode"]
     2195 CALL                             R8 2 1
     2196 CALL                             R8 0 1
     2197 SETTABLEKS                       R8 R4 K631 ["FStringAssistantToolsExcludedDirectories"]
     2199 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2201 LOADK                            R9 K632 ["AssistantToolWidgetMappings"]
     2202 LOADK                            R10 K599 [""]
     2203 CALL                             R8 2 1
     2204 CALL                             R8 0 1
     2205 SETTABLEKS                       R8 R4 K633 ["FStringAssistantToolWidgetMappings"]
     2207 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2209 LOADK                            R9 K634 ["AssistantUnitTestSubagentModel"]
     2210 LOADK                            R10 K635 ["Assistant/glm5"]
     2211 CALL                             R8 2 1
     2212 CALL                             R8 0 1
     2213 SETTABLEKS                       R8 R4 K636 ["FStringAssistantUnitTestSubagentModel"]
     2215 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2217 LOADK                            R9 K637 ["AssistantUntitledChatPlaceholderText"]
     2218 LOADK                            R10 K638 ["Untitled Chat"]
     2219 CALL                             R8 2 1
     2220 CALL                             R8 0 1
     2221 SETTABLEKS                       R8 R4 K639 ["FStringAssistantUntitledChatPlaceholder"]
     2223 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2225 LOADK                            R9 K640 ["MCPAssistantAnthropicModels"]
     2226 LOADK                            R10 K641 ["claude-sonnet-4-6,claude-opus-4-6,claude-sonnet-4-5,claude-haiku-4-5"]
     2227 CALL                             R8 2 1
     2228 CALL                             R8 0 1
     2229 SETTABLEKS                       R8 R4 K642 ["FStringMCPAssistantAnthropicModels"]
     2231 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2233 LOADK                            R9 K643 ["MCPAssistantClaudeAPIKey"]
     2234 LOADK                            R10 K599 [""]
     2235 CALL                             R8 2 1
     2236 CALL                             R8 0 1
     2237 SETTABLEKS                       R8 R4 K644 ["FStringMCPAssistantClaudeAPIKey"]
     2239 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2241 LOADK                            R9 K645 ["MCPAssistantCustomModelName"]
     2242 LOADK                            R10 K599 [""]
     2243 CALL                             R8 2 1
     2244 CALL                             R8 0 1
     2245 SETTABLEKS                       R8 R4 K646 ["FStringMCPAssistantCustomModelName"]
     2247 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2249 LOADK                            R9 K647 ["MCPAssistantGeminiAPIKey"]
     2250 LOADK                            R10 K599 [""]
     2251 CALL                             R8 2 1
     2252 CALL                             R8 0 1
     2253 SETTABLEKS                       R8 R4 K648 ["FStringMCPAssistantGeminiAPIKey"]
     2255 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2257 LOADK                            R9 K649 ["MCPAssistantGeminiModels"]
     2258 LOADK                            R10 K650 ["gemini-3-pro-preview,gemini-3-flash-preview,gemini-2.5-pro"]
     2259 CALL                             R8 2 1
     2260 CALL                             R8 0 1
     2261 SETTABLEKS                       R8 R4 K651 ["FStringMCPAssistantGeminiModels"]
     2263 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2265 LOADK                            R9 K652 ["MCPAssistantOpenAIAPIKey"]
     2266 LOADK                            R10 K599 [""]
     2267 CALL                             R8 2 1
     2268 CALL                             R8 0 1
     2269 SETTABLEKS                       R8 R4 K653 ["FStringMCPAssistantOpenAIAPIKey"]
     2271 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2273 LOADK                            R9 K654 ["MCPAssistantOpenAIModels"]
     2274 LOADK                            R10 K655 ["gpt-5.2,gpt-5,gpt-5-mini,gpt-4.1"]
     2275 CALL                             R8 2 1
     2276 CALL                             R8 0 1
     2277 SETTABLEKS                       R8 R4 K656 ["FStringMCPAssistantOpenAIModels"]
     2279 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2281 LOADK                            R9 K657 ["MCPAssistantOpenAIReasoningEffort"]
     2282 LOADK                            R10 K599 [""]
     2283 CALL                             R8 2 1
     2284 CALL                             R8 0 1
     2285 SETTABLEKS                       R8 R4 K658 ["FStringMCPAssistantOpenAIReasoningEffort"]
     2287 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2289 LOADK                            R9 K659 ["MCPAssistantPrimitiveGenServerURL"]
     2290 LOADK                            R10 K599 [""]
     2291 CALL                             R8 2 1
     2292 CALL                             R8 0 1
     2293 SETTABLEKS                       R8 R4 K660 ["FStringMCPAssistantPrimitiveGenServerURL"]
     2295 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2297 LOADK                            R9 K661 ["MCPAssistantTestLLMAPIKey"]
     2298 LOADK                            R10 K599 [""]
     2299 CALL                             R8 2 1
     2300 CALL                             R8 0 1
     2301 SETTABLEKS                       R8 R4 K662 ["FStringMCPAssistantTestLLMAPIKey"]
     2303 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2305 LOADK                            R9 K663 ["MCPAssistantURLOverride"]
     2306 LOADK                            R10 K599 [""]
     2307 CALL                             R8 2 1
     2308 CALL                             R8 0 1
     2309 SETTABLEKS                       R8 R4 K664 ["FStringMCPAssistantURLOverride"]
     2311 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2313 LOADK                            R9 K665 ["MCPDocsUrl"]
     2314 LOADK                            R10 K666 ["https://create.roblox.com/docs/studio/mcp/"]
     2315 CALL                             R8 2 1
     2316 CALL                             R8 0 1
     2317 SETTABLEKS                       R8 R4 K667 ["FStringMCPDocsUrl"]
     2319 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2321 LOADK                            R9 K668 ["PlaytestConversationURL"]
     2322 LOADK                            R10 K669 ["https://apis.roblox.com/studio-npc-playtest/v1/conversation"]
     2323 CALL                             R8 2 1
     2324 CALL                             R8 0 1
     2325 SETTABLEKS                       R8 R4 K670 ["FStringPlaytestConversationURL"]
     2327 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2329 LOADK                            R9 K671 ["PlaytestModelName"]
     2330 LOADK                            R10 K672 ["Qwen/Qwen35-35B-A3B"]
     2331 CALL                             R8 2 1
     2332 CALL                             R8 0 1
     2333 SETTABLEKS                       R8 R4 K673 ["FStringPlaytestModelName"]
     2335 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2337 LOADK                            R9 K674 ["PrimGenImageGenPromptTemplate"]
     2338 LOADK                            R10 K599 [""]
     2339 CALL                             R8 2 1
     2340 CALL                             R8 0 1
     2341 SETTABLEKS                       R8 R4 K675 ["FStringPrimGenImageGenPromptTemplate"]
     2343 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2345 LOADK                            R9 K676 ["ProceduralScriptCapabilities"]
     2346 LOADK                            R10 K677 ["Basic,CreateInstances,CSG,Logging,Material,RunClientScript,RunServerScript,UI"]
     2347 CALL                             R8 2 1
     2348 CALL                             R8 0 1
     2349 SETTABLEKS                       R8 R4 K678 ["FStringProceduralScriptCapabilities"]
     2351 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2353 LOADK                            R9 K679 ["ScreenCaptureFormat"]
     2354 LOADK                            R10 K599 [""]
     2355 CALL                             R8 2 1
     2356 CALL                             R8 0 1
     2357 SETTABLEKS                       R8 R4 K680 ["FStringScreenCaptureFormat"]
     2359 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2361 LOADK                            R9 K681 ["ScreenCaptureSize"]
     2362 LOADK                            R10 K599 [""]
     2363 CALL                             R8 2 1
     2364 CALL                             R8 0 1
     2365 SETTABLEKS                       R8 R4 K682 ["FStringScreenCaptureSize"]
     2367 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2369 LOADK                            R9 K683 ["ScreenCaptureSubagentModelName"]
     2370 LOADK                            R10 K599 [""]
     2371 CALL                             R8 2 1
     2372 CALL                             R8 0 1
     2373 SETTABLEKS                       R8 R4 K684 ["FStringScreenCaptureSubagentModelName"]
     2375 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2377 LOADK                            R9 K685 ["SubagentExploreModelName"]
     2378 LOADK                            R10 K686 ["Assistant/glm5-b200-server-1"]
     2379 CALL                             R8 2 1
     2380 CALL                             R8 0 1
     2381 SETTABLEKS                       R8 R4 K687 ["FStringSubagentExploreModelName"]
     2383 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2385 LOADK                            R9 K688 ["SubagentURLOverride"]
     2386 LOADK                            R10 K599 [""]
     2387 CALL                             R8 2 1
     2388 CALL                             R8 0 1
     2389 SETTABLEKS                       R8 R4 K689 ["FStringSubagentURLOverride"]
     2391 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2393 LOADK                            R9 K690 ["TestLLMURLOverride"]
     2394 LOADK                            R10 K599 [""]
     2395 CALL                             R8 2 1
     2396 CALL                             R8 0 1
     2397 SETTABLEKS                       R8 R4 K691 ["FStringTestLLMURLOverride"]
     2399 GETTABLEKS                       R8 R3 K597 ["createGetFString"]
     2401 LOADK                            R9 K692 ["TestSubagentURLOverride"]
     2402 LOADK                            R10 K599 [""]
     2403 CALL                             R8 2 1
     2404 CALL                             R8 0 1
     2405 SETTABLEKS                       R8 R4 K693 ["FStringTestSubagentURLOverride"]
     2407 DUPTABLE                         R10 K695 [{"__index", "__newindex"}]
     2408 SETTABLEKS                       R2 R10 K694 ["__index"]
     2410 SETTABLEKS                       R2 R10 K11 ["__newindex"]
     2412 FASTCALL2                        SETMETATABLE R4 R10 ; [+4]
     2414 MOVE                             R9 R4
     2415 GETIMPORT                        R8 K15 [setmetatable]
     2417 CALL                             R8 2 1
     2418 RETURN                           R8 1
