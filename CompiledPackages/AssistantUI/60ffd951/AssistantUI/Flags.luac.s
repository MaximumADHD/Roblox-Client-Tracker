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
      113 LOADK                            R9 K42 ["StudioAssistantPermissionsWildcardScopes"]
      114 CALL                             R8 1 1
      115 CALL                             R8 0 1
      116 SETTABLEKS                       R8 R4 K43 ["EngineFeatureStudioAssistantPermissionsWildcardScopes"]
      118 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      120 LOADK                            R9 K44 ["StudioPanelsResolveFullPluginGuiId"]
      121 CALL                             R8 1 1
      122 CALL                             R8 0 1
      123 SETTABLEKS                       R8 R4 K45 ["EngineFeatureStudioPanelsResolveFullPluginGuiId"]
      125 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      127 LOADK                            R9 K46 ["StudioPlaceSaver"]
      128 CALL                             R8 1 1
      129 CALL                             R8 0 1
      130 SETTABLEKS                       R8 R4 K47 ["EngineFeatureStudioPlaceSaver"]
      132 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      134 LOADK                            R9 K48 ["StudioPluginCaptureFromOwnWindow"]
      135 CALL                             R8 1 1
      136 CALL                             R8 0 1
      137 SETTABLEKS                       R8 R4 K49 ["EngineFeatureStudioPluginCaptureFromOwnWindow"]
      139 GETTABLEKS                       R8 R3 K25 ["createGetEngineFeature"]
      141 LOADK                            R9 K50 ["StudioStandaloneTeamTestSessionsEnabled"]
      142 CALL                             R8 1 1
      143 CALL                             R8 0 1
      144 SETTABLEKS                       R8 R4 K51 ["EngineFeatureStudioStandaloneTeamTestSessionsEnabled"]
      146 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      148 LOADK                            R9 K52 ["AllowThreadSuspendOverride"]
      149 CALL                             R8 1 1
      150 CALL                             R8 0 1
      151 SETTABLEKS                       R8 R4 K53 ["FFlagAllowThreadSuspendOverride"]
      153 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      155 LOADK                            R9 K54 ["AnimationGenOpenACE2"]
      156 CALL                             R8 1 1
      157 CALL                             R8 0 1
      158 SETTABLEKS                       R8 R4 K55 ["FFlagAnimationGenOpenACE"]
      160 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      162 LOADK                            R9 K56 ["AssistantACPBatchHistoryReplay"]
      163 CALL                             R8 1 1
      164 CALL                             R8 0 1
      165 SETTABLEKS                       R8 R4 K57 ["FFlagAssistantACPBatchHistoryReplay"]
      167 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      169 LOADK                            R9 K58 ["AssistantACPFixPendingToolCall2"]
      170 CALL                             R8 1 1
      171 CALL                             R8 0 1
      172 SETTABLEKS                       R8 R4 K59 ["FFlagAssistantACPFixPendingToolCall"]
      174 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      176 LOADK                            R9 K60 ["AssistantActivatePluginTool"]
      177 CALL                             R8 1 1
      178 CALL                             R8 0 1
      179 SETTABLEKS                       R8 R4 K61 ["FFlagAssistantActivatePluginTool"]
      181 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      183 LOADK                            R9 K62 ["AssistantAnimationGenPluginGate"]
      184 CALL                             R8 1 1
      185 CALL                             R8 0 1
      186 SETTABLEKS                       R8 R4 K63 ["FFlagAssistantAnimationGenPluginGate"]
      188 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      190 LOADK                            R9 K64 ["AssistantAnimationGenCombinedDragger"]
      191 CALL                             R8 1 1
      192 CALL                             R8 0 1
      193 SETTABLEKS                       R8 R4 K65 ["FFlagAssistantAnimationGenCombinedDragger"]
      195 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      197 LOADK                            R9 K66 ["AssistantAnimationGenClipPreviewLoadingSpinner"]
      198 CALL                             R8 1 1
      199 CALL                             R8 0 1
      200 SETTABLEKS                       R8 R4 K67 ["FFlagAssistantAnimationGenClipPreviewLoadingSpinner"]
      202 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      204 LOADK                            R9 K68 ["AssistantAnimationGenDisablePreviewSelectionFollowing"]
      205 CALL                             R8 1 1
      206 CALL                             R8 0 1
      207 SETTABLEKS                       R8 R4 K69 ["FFlagAssistantAnimationGenDisablePreviewSelectionFollowing"]
      209 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      211 LOADK                            R9 K70 ["AssistantAnimationGenEditModeOnly"]
      212 CALL                             R8 1 1
      213 CALL                             R8 0 1
      214 SETTABLEKS                       R8 R4 K71 ["FFlagAssistantAnimationGenEditModeOnly"]
      216 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      218 LOADK                            R9 K72 ["AssistantAnimationGenEnablePublishForMCP"]
      219 CALL                             R8 1 1
      220 CALL                             R8 0 1
      221 SETTABLEKS                       R8 R4 K73 ["FFlagAssistantAnimationGenEnablePublishForMCP"]
      223 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      225 LOADK                            R9 K74 ["AssistantAnimationGenExternalHeadless"]
      226 CALL                             R8 1 1
      227 CALL                             R8 0 1
      228 SETTABLEKS                       R8 R4 K75 ["FFlagAssistantAnimationGenExternalHeadless"]
      230 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      232 LOADK                            R9 K76 ["AssistantAnimationGenFixPoseSelect"]
      233 CALL                             R8 1 1
      234 CALL                             R8 0 1
      235 SETTABLEKS                       R8 R4 K77 ["FFlagAssistantAnimationGenFixPoseSelect"]
      237 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      239 LOADK                            R9 K78 ["AssistantAnimationGenAlwaysShowFades"]
      240 CALL                             R8 1 1
      241 CALL                             R8 0 1
      242 SETTABLEKS                       R8 R4 K79 ["FFlagAssistantAnimationGenAlwaysShowFades"]
      244 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      246 LOADK                            R9 K80 ["AssistantAnimationGenForwardPromptVerbatim"]
      247 CALL                             R8 1 1
      248 CALL                             R8 0 1
      249 SETTABLEKS                       R8 R4 K81 ["FFlagAssistantAnimationGenForwardPromptVerbatim"]
      251 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      253 LOADK                            R9 K82 ["AssistantAnimationGenMissingRigFallback"]
      254 CALL                             R8 1 1
      255 CALL                             R8 0 1
      256 SETTABLEKS                       R8 R4 K83 ["FFlagAssistantAnimationGenMissingRigFallback"]
      258 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      260 LOADK                            R9 K84 ["AssistantAnimationGenMoveKeyframeKeepRoot"]
      261 CALL                             R8 1 1
      262 CALL                             R8 0 1
      263 SETTABLEKS                       R8 R4 K85 ["FFlagAssistantAnimationGenMoveKeyframeKeepRoot"]
      265 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      267 LOADK                            R9 K86 ["AssistantAnimationGenPausePlaybackOnCollapse"]
      268 CALL                             R8 1 1
      269 CALL                             R8 0 1
      270 SETTABLEKS                       R8 R4 K87 ["FFlagAssistantAnimationGenPausePlaybackOnCollapse"]
      272 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      274 LOADK                            R9 K88 ["AssistantAnimationGenPausePlaybackOnUnmount"]
      275 CALL                             R8 1 1
      276 CALL                             R8 0 1
      277 SETTABLEKS                       R8 R4 K89 ["FFlagAssistantAnimationGenPausePlaybackOnUnmount"]
      279 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      281 LOADK                            R9 K90 ["AssistantAnimationGenSkipUpscaleSubmitConfirmation"]
      282 CALL                             R8 1 1
      283 CALL                             R8 0 1
      284 SETTABLEKS                       R8 R4 K91 ["FFlagAssistantAnimationGenSkipUpscaleSubmitConfirmation"]
      286 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      288 LOADK                            R9 K92 ["AssistantAnimationGenRigInsertFallback"]
      289 CALL                             R8 1 1
      290 CALL                             R8 0 1
      291 SETTABLEKS                       R8 R4 K93 ["FFlagAssistantAnimationGenRigInsertFallback"]
      293 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      295 LOADK                            R9 K94 ["AssistantAnimationGenRotationIntentV3"]
      296 CALL                             R8 1 1
      297 CALL                             R8 0 1
      298 SETTABLEKS                       R8 R4 K95 ["FFlagAssistantAnimationGenRotationIntentV3"]
      300 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      302 LOADK                            R9 K96 ["AssistantAnimationGenShowPublishButton"]
      303 CALL                             R8 1 1
      304 CALL                             R8 0 1
      305 SETTABLEKS                       R8 R4 K97 ["FFlagAssistantAnimationGenShowPublishButton"]
      307 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      309 LOADK                            R9 K98 ["AssistantAnimationGenTelemetry"]
      310 CALL                             R8 1 1
      311 CALL                             R8 0 1
      312 SETTABLEKS                       R8 R4 K99 ["FFlagAssistantAnimationGenTelemetry"]
      314 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      316 LOADK                            R9 K100 ["AssistantAnimationGenTrackMcpPublish"]
      317 CALL                             R8 1 1
      318 CALL                             R8 0 1
      319 SETTABLEKS                       R8 R4 K101 ["FFlagAssistantAnimationGenTrackMcpPublish"]
      321 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      323 LOADK                            R9 K102 ["AssistantAnimationGenFixGeneratedClipGuid"]
      324 CALL                             R8 1 1
      325 CALL                             R8 0 1
      326 SETTABLEKS                       R8 R4 K103 ["FFlagAssistantAnimationGenFixGeneratedClipGuid"]
      328 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      330 LOADK                            R9 K104 ["AssistantAnimationGenLogResolvedMode"]
      331 CALL                             R8 1 1
      332 CALL                             R8 0 1
      333 SETTABLEKS                       R8 R4 K105 ["FFlagAssistantAnimationGenLogResolvedMode"]
      335 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      337 LOADK                            R9 K106 ["AssistantAnimationGenLocalizeStrings"]
      338 CALL                             R8 1 1
      339 CALL                             R8 0 1
      340 SETTABLEKS                       R8 R4 K107 ["FFlagAssistantAnimationGenLocalizeStrings"]
      342 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      344 LOADK                            R9 K108 ["AssistantAnimationGenSnapToEditedPoses"]
      345 CALL                             R8 1 1
      346 CALL                             R8 0 1
      347 SETTABLEKS                       R8 R4 K109 ["FFlagAssistantAnimationGenSnapToEditedPoses"]
      349 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      351 LOADK                            R9 K110 ["AssistantAnimationGenSolveRetargetedPoses"]
      352 CALL                             R8 1 1
      353 CALL                             R8 0 1
      354 SETTABLEKS                       R8 R4 K111 ["FFlagAssistantAnimationGenSolveRetargetedPoses"]
      356 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      358 LOADK                            R9 K112 ["AssistantAnimationGenCustomRigPosing"]
      359 CALL                             R8 1 1
      360 CALL                             R8 0 1
      361 SETTABLEKS                       R8 R4 K113 ["FFlagAssistantAnimationGenCustomRigPosing"]
      363 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      365 LOADK                            R9 K114 ["AssistantAnimationGenUndoRedo"]
      366 CALL                             R8 1 1
      367 CALL                             R8 0 1
      368 SETTABLEKS                       R8 R4 K115 ["FFlagAssistantAnimationGenUndoRedo"]
      370 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      372 LOADK                            R9 K116 ["AssistantAnimationGenSolveLimbRoots"]
      373 CALL                             R8 1 1
      374 CALL                             R8 0 1
      375 SETTABLEKS                       R8 R4 K117 ["FFlagAssistantAnimationGenSolveLimbRoots"]
      377 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      379 LOADK                            R9 K118 ["AssistantAnimationGenTurnOffRetargetingForR15Plus"]
      380 CALL                             R8 1 1
      381 CALL                             R8 0 1
      382 SETTABLEKS                       R8 R4 K119 ["FFlagAssistantAnimationGenTurnOffRetargetingForR15Plus"]
      384 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      386 LOADK                            R9 K120 ["AssistantAnimationGenPoseR15PlusJoints"]
      387 CALL                             R8 1 1
      388 CALL                             R8 0 1
      389 SETTABLEKS                       R8 R4 K121 ["FFlagAssistantAnimationGenPoseR15PlusJoints"]
      391 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      393 LOADK                            R9 K122 ["AssistantAnimationGenNewPosing"]
      394 CALL                             R8 1 1
      395 CALL                             R8 0 1
      396 SETTABLEKS                       R8 R4 K123 ["FFlagAssistantAnimationGenNewPosing"]
      398 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      400 LOADK                            R9 K124 ["AssistantAnimationGenDrawUnposeableBones"]
      401 CALL                             R8 1 1
      402 CALL                             R8 0 1
      403 SETTABLEKS                       R8 R4 K125 ["FFlagAssistantAnimationGenDrawUnposeableBones"]
      405 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      407 LOADK                            R9 K126 ["AssistantAnimationGenTool"]
      408 CALL                             R8 1 1
      409 CALL                             R8 0 1
      410 SETTABLEKS                       R8 R4 K127 ["FFlagAssistantAnimationGenTool"]
      412 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      414 LOADK                            R9 K128 ["AssistantAnimationGenRemoveEditFormPrompt"]
      415 CALL                             R8 1 1
      416 CALL                             R8 0 1
      417 SETTABLEKS                       R8 R4 K129 ["FFlagAssistantAnimationGenRemoveEditFormPrompt"]
      419 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      421 LOADK                            R9 K130 ["AssistantAnimationGenShowThoughts"]
      422 CALL                             R8 1 1
      423 CALL                             R8 0 1
      424 SETTABLEKS                       R8 R4 K131 ["FFlagAssistantAnimationGenShowThoughts"]
      426 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      428 LOADK                            R9 K132 ["AssistantAnimationGenSkill"]
      429 CALL                             R8 1 1
      430 CALL                             R8 0 1
      431 SETTABLEKS                       R8 R4 K133 ["FFlagAssistantAnimationGenSkill"]
      433 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      435 LOADK                            R9 K134 ["AssistantAnimationGenSkillToolDescription"]
      436 CALL                             R8 1 1
      437 CALL                             R8 0 1
      438 SETTABLEKS                       R8 R4 K135 ["FFlagAssistantAnimationGenSkillToolDescription"]
      440 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      442 LOADK                            R9 K136 ["AssistantAskInputExpandableRows"]
      443 CALL                             R8 1 1
      444 CALL                             R8 0 1
      445 SETTABLEKS                       R8 R4 K137 ["FFlagAssistantAskInputExpandableRows"]
      447 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      449 LOADK                            R9 K138 ["AssistantAskInputFooterResolver"]
      450 CALL                             R8 1 1
      451 CALL                             R8 0 1
      452 SETTABLEKS                       R8 R4 K139 ["FFlagAssistantAskInputFooterResolver"]
      454 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      456 LOADK                            R9 K140 ["AssistantAskInputRequiredMarkers"]
      457 CALL                             R8 1 1
      458 CALL                             R8 0 1
      459 SETTABLEKS                       R8 R4 K141 ["FFlagAssistantAskInputRequiredMarkers"]
      461 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      463 LOADK                            R9 K142 ["AssistantAskInputToolLLM2"]
      464 CALL                             R8 1 1
      465 CALL                             R8 0 1
      466 SETTABLEKS                       R8 R4 K143 ["FFlagAssistantAskInputToolLLM"]
      468 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      470 LOADK                            R9 K144 ["AssistantAssetSearchCreatorStoreUtm"]
      471 CALL                             R8 1 1
      472 CALL                             R8 0 1
      473 SETTABLEKS                       R8 R4 K145 ["FFlagAssistantAssetSearchCreatorStoreUtm"]
      475 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      477 LOADK                            R9 K146 ["AssistantAssetSearchDirectInsert"]
      478 CALL                             R8 1 1
      479 CALL                             R8 0 1
      480 SETTABLEKS                       R8 R4 K147 ["FFlagAssistantAssetSearchDirectInsert"]
      482 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      484 LOADK                            R9 K148 ["AssistantAssetTileNamePreview"]
      485 CALL                             R8 1 1
      486 CALL                             R8 0 1
      487 SETTABLEKS                       R8 R4 K149 ["FFlagAssistantAssetTileNamePreview"]
      489 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      491 LOADK                            R9 K150 ["AssistantAvatarAutoSetupTool5"]
      492 CALL                             R8 1 1
      493 CALL                             R8 0 1
      494 SETTABLEKS                       R8 R4 K151 ["FFlagAssistantAvatarAutoSetupTool"]
      496 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      498 LOADK                            R9 K152 ["AssistantAvatarGenAccessoriesAfterParent"]
      499 CALL                             R8 1 1
      500 CALL                             R8 0 1
      501 SETTABLEKS                       R8 R4 K153 ["FFlagAssistantAvatarGenAccessoriesAfterParent"]
      503 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      505 LOADK                            R9 K154 ["AssistantAvatarGenAccessoriesFromMeshParts"]
      506 CALL                             R8 1 1
      507 CALL                             R8 0 1
      508 SETTABLEKS                       R8 R4 K155 ["FFlagAssistantAvatarGenAccessoriesFromMeshParts"]
      510 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      512 LOADK                            R9 K156 ["AssistantAvatarGenCompactName2"]
      513 CALL                             R8 1 1
      514 CALL                             R8 0 1
      515 SETTABLEKS                       R8 R4 K157 ["FFlagAssistantAvatarGenCompactName"]
      517 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      519 LOADK                            R9 K158 ["AssistantAvatarGenHumanoidRigDescription"]
      520 CALL                             R8 1 1
      521 CALL                             R8 0 1
      522 SETTABLEKS                       R8 R4 K159 ["FFlagAssistantAvatarGenHumanoidRigDescription"]
      524 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      526 LOADK                            R9 K160 ["AssistantAvatarGenPlaceWithoutRotation"]
      527 CALL                             R8 1 1
      528 CALL                             R8 0 1
      529 SETTABLEKS                       R8 R4 K161 ["FFlagAssistantAvatarGenPlaceWithoutRotation"]
      531 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      533 LOADK                            R9 K162 ["AssistantAvatarGenReferenceImage"]
      534 CALL                             R8 1 1
      535 CALL                             R8 0 1
      536 SETTABLEKS                       R8 R4 K163 ["FFlagAssistantAvatarGenReferenceImage"]
      538 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      540 LOADK                            R9 K164 ["AssistantAvatarGenSlashCommand"]
      541 CALL                             R8 1 1
      542 CALL                             R8 0 1
      543 SETTABLEKS                       R8 R4 K165 ["FFlagAssistantAvatarGenSlashCommand"]
      545 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      547 LOADK                            R9 K166 ["AssistantAvatarGenTool"]
      548 CALL                             R8 1 1
      549 CALL                             R8 0 1
      550 SETTABLEKS                       R8 R4 K167 ["FFlagAssistantAvatarGenTool"]
      552 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      554 LOADK                            R9 K168 ["AssistantAvatarGenUsageTelemetry"]
      555 CALL                             R8 1 1
      556 CALL                             R8 0 1
      557 SETTABLEKS                       R8 R4 K169 ["FFlagAssistantAvatarGenUsageTelemetry"]
      559 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      561 LOADK                            R9 K170 ["AssistantBestPracticesCodeNotes"]
      562 CALL                             R8 1 1
      563 CALL                             R8 0 1
      564 SETTABLEKS                       R8 R4 K171 ["FFlagAssistantBestPracticesCodeNotes"]
      566 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      568 LOADK                            R9 K172 ["AssistantBestPracticesTool"]
      569 CALL                             R8 1 1
      570 CALL                             R8 0 1
      571 SETTABLEKS                       R8 R4 K173 ["FFlagAssistantBestPracticesTool"]
      573 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      575 LOADK                            R9 K174 ["AssistantBestPracticesToolInternal"]
      576 CALL                             R8 1 1
      577 CALL                             R8 0 1
      578 SETTABLEKS                       R8 R4 K175 ["FFlagAssistantBestPracticesToolInternal"]
      580 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      582 LOADK                            R9 K176 ["AssistantBetaFeatureSkills"]
      583 CALL                             R8 1 1
      584 CALL                             R8 0 1
      585 SETTABLEKS                       R8 R4 K177 ["FFlagAssistantBetaFeatureSkills"]
      587 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      589 LOADK                            R9 K178 ["AssistantBuildParityFreshChat"]
      590 CALL                             R8 1 1
      591 CALL                             R8 0 1
      592 SETTABLEKS                       R8 R4 K179 ["FFlagAssistantBuildParityFreshChat"]
      594 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      596 LOADK                            R9 K180 ["AssistantBuildParityRetryAfterTransientError"]
      597 CALL                             R8 1 1
      598 CALL                             R8 0 1
      599 SETTABLEKS                       R8 R4 K181 ["FFlagAssistantBuildParityRetryAfterTransientError"]
      601 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      603 LOADK                            R9 K182 ["AssistantBuildParityUX"]
      604 CALL                             R8 1 1
      605 CALL                             R8 0 1
      606 SETTABLEKS                       R8 R4 K183 ["FFlagAssistantBuildParityUX"]
      608 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      610 LOADK                            R9 K184 ["AssistantBuildParityUXExp"]
      611 CALL                             R8 1 1
      612 CALL                             R8 0 1
      613 SETTABLEKS                       R8 R4 K185 ["FFlagAssistantBuildParityUXExp"]
      615 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      617 LOADK                            R9 K186 ["AssistantCapturePluginGuiFocusPanel"]
      618 CALL                             R8 1 1
      619 CALL                             R8 0 1
      620 SETTABLEKS                       R8 R4 K187 ["FFlagAssistantCapturePluginGuiFocusPanel"]
      622 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      624 LOADK                            R9 K188 ["AssistantCapturePluginGuiTool"]
      625 CALL                             R8 1 1
      626 CALL                             R8 0 1
      627 SETTABLEKS                       R8 R4 K189 ["FFlagAssistantCapturePluginGuiTool"]
      629 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      631 LOADK                            R9 K190 ["AssistantChatFollowBottomThreshold"]
      632 CALL                             R8 1 1
      633 CALL                             R8 0 1
      634 SETTABLEKS                       R8 R4 K191 ["FFlagAssistantChatFollowBottomThreshold"]
      636 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      638 LOADK                            R9 K192 ["AssistantCloseDropdownsOnWidgetHidden"]
      639 CALL                             R8 1 1
      640 CALL                             R8 0 1
      641 SETTABLEKS                       R8 R4 K193 ["FFlagAssistantCloseDropdownsOnWidgetHidden"]
      643 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      645 LOADK                            R9 K194 ["AssistantConsoleOutputTailFromEnd2"]
      646 CALL                             R8 1 1
      647 CALL                             R8 0 1
      648 SETTABLEKS                       R8 R4 K195 ["FFlagAssistantConsoleOutputTailFromEnd"]
      650 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      652 LOADK                            R9 K196 ["AssistantContentRowHideNewButton"]
      653 CALL                             R8 1 1
      654 CALL                             R8 0 1
      655 SETTABLEKS                       R8 R4 K197 ["FFlagAssistantContentRowHideNewButton"]
      657 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      659 LOADK                            R9 K198 ["AssistantCreditMetering3"]
      660 CALL                             R8 1 1
      661 CALL                             R8 0 1
      662 SETTABLEKS                       R8 R4 K199 ["FFlagAssistantCreditMetering"]
      664 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      666 LOADK                            R9 K200 ["AssistantCreditMeteringAdditionalUsage"]
      667 LOADB                            R10 1
      668 CALL                             R8 2 1
      669 CALL                             R8 0 1
      670 SETTABLEKS                       R8 R4 K201 ["FFlagAssistantCreditMeteringAdditionalUsage"]
      672 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      674 LOADK                            R9 K202 ["AssistantCreditMeteringInferBlockReason"]
      675 CALL                             R8 1 1
      676 CALL                             R8 0 1
      677 SETTABLEKS                       R8 R4 K203 ["FFlagAssistantCreditMeteringInferBlockReason"]
      679 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      681 LOADK                            R9 K204 ["AssistantCreditMeteringLocalBackend"]
      682 CALL                             R8 1 1
      683 CALL                             R8 0 1
      684 SETTABLEKS                       R8 R4 K205 ["FFlagAssistantCreditMeteringLocalBackend"]
      686 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      688 LOADK                            R9 K206 ["AssistantCreditMeteringLocalBackendExp"]
      689 CALL                             R8 1 1
      690 CALL                             R8 0 1
      691 SETTABLEKS                       R8 R4 K207 ["FFlagAssistantCreditMeteringLocalBackendExp"]
      693 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      695 LOADK                            R9 K208 ["AssistantCreditMeteringResetPeriod"]
      696 CALL                             R8 1 1
      697 CALL                             R8 0 1
      698 SETTABLEKS                       R8 R4 K209 ["FFlagAssistantCreditMeteringResetPeriod"]
      700 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      702 LOADK                            R9 K210 ["AssistantDestroySessionMonitorsOnClose"]
      703 CALL                             R8 1 1
      704 CALL                             R8 0 1
      705 SETTABLEKS                       R8 R4 K211 ["FFlagAssistantDestroySessionMonitorsOnClose"]
      707 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      709 LOADK                            R9 K212 ["AssistantDisableACPResetGenerationWarningTimer"]
      710 CALL                             R8 1 1
      711 CALL                             R8 0 1
      712 SETTABLEKS                       R8 R4 K213 ["FFlagAssistantDisableACPResetGenerationWarningTimer"]
      714 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      716 LOADK                            R9 K214 ["AssistantDisableApplyEditDataModelAvailability"]
      717 CALL                             R8 1 1
      718 CALL                             R8 0 1
      719 SETTABLEKS                       R8 R4 K215 ["FFlagAssistantDisableApplyEditDataModelAvailability"]
      721 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      723 LOADK                            R9 K216 ["AssistantDisableAssetInsertAutoGrantPermissions"]
      724 CALL                             R8 1 1
      725 CALL                             R8 0 1
      726 SETTABLEKS                       R8 R4 K217 ["FFlagAssistantDisableAssetInsertAutoGrantPermissions"]
      728 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      730 LOADK                            R9 K218 ["AssistantDisableBranching"]
      731 CALL                             R8 1 1
      732 CALL                             R8 0 1
      733 SETTABLEKS                       R8 R4 K219 ["FFlagAssistantDisableBranching"]
      735 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      737 LOADK                            R9 K220 ["AssistantDisableGenerationIndicatorStillWorkingText"]
      738 CALL                             R8 1 1
      739 CALL                             R8 0 1
      740 SETTABLEKS                       R8 R4 K221 ["FFlagAssistantDisableGenerationIndicatorStillWorkingText"]
      742 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      744 LOADK                            R9 K222 ["AssistantDisablePersistExternalJobsViaMcp"]
      745 CALL                             R8 1 1
      746 CALL                             R8 0 1
      747 SETTABLEKS                       R8 R4 K223 ["FFlagAssistantDisablePersistExternalJobsViaMcp"]
      749 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      751 LOADK                            R9 K224 ["AssistantDisableReplyToUnknownClientTool"]
      752 CALL                             R8 1 1
      753 CALL                             R8 0 1
      754 SETTABLEKS                       R8 R4 K225 ["FFlagAssistantDisableReplyToUnknownClientTool"]
      756 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      758 LOADK                            R9 K226 ["AssistantDisableSessionFilter"]
      759 CALL                             R8 1 1
      760 CALL                             R8 0 1
      761 SETTABLEKS                       R8 R4 K227 ["FFlagAssistantDisableSessionFilter"]
      763 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      765 LOADK                            R9 K228 ["AssistantDisableVersionTag"]
      766 CALL                             R8 1 1
      767 CALL                             R8 0 1
      768 SETTABLEKS                       R8 R4 K229 ["FFlagAssistantDisableVersionTag"]
      770 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      772 LOADK                            R9 K230 ["AssistantDMNetworkingLongUnreachableTimeout"]
      773 CALL                             R8 1 1
      774 CALL                             R8 0 1
      775 SETTABLEKS                       R8 R4 K231 ["FFlagAssistantDMNetworkingLongUnreachableTimeout"]
      777 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      779 LOADK                            R9 K232 ["AssistantEnableRestoreMostRecentThreadForBuildParityUX"]
      780 CALL                             R8 1 1
      781 CALL                             R8 0 1
      782 SETTABLEKS                       R8 R4 K233 ["FFlagAssistantEnableRestoreMostRecentThreadForBuildParityUX"]
      784 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      786 LOADK                            R9 K234 ["AssistantExecLuauYieldHint2"]
      787 CALL                             R8 1 1
      788 CALL                             R8 0 1
      789 SETTABLEKS                       R8 R4 K235 ["FFlagAssistantExecLuauYieldHint"]
      791 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      793 LOADK                            R9 K236 ["AssistantExecLuauYieldHintInternal"]
      794 CALL                             R8 1 1
      795 CALL                             R8 0 1
      796 SETTABLEKS                       R8 R4 K237 ["FFlagAssistantExecLuauYieldHintInternal"]
      798 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      800 LOADK                            R9 K238 ["AssistantExternalMCPPluginSettingRedundancy"]
      801 CALL                             R8 1 1
      802 CALL                             R8 0 1
      803 SETTABLEKS                       R8 R4 K239 ["FFlagAssistantExternalMCPPluginSettingRedundancy"]
      805 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      807 LOADK                            R9 K240 ["AssistantFeedbackView"]
      808 CALL                             R8 1 1
      809 CALL                             R8 0 1
      810 SETTABLEKS                       R8 R4 K241 ["FFlagAssistantFeedbackView"]
      812 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      814 LOADK                            R9 K242 ["AssistantFixStartPlayHang"]
      815 CALL                             R8 1 1
      816 CALL                             R8 0 1
      817 SETTABLEKS                       R8 R4 K243 ["FFlagAssistantFixStartPlayHang"]
      819 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      821 LOADK                            R9 K244 ["AssistantForceBuildParityUXForInternal"]
      822 CALL                             R8 1 1
      823 CALL                             R8 0 1
      824 SETTABLEKS                       R8 R4 K245 ["FFlagAssistantForceBuildParityUXForInternal"]
      826 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      828 LOADK                            R9 K246 ["AssistantForceRemoteServiceForInternal"]
      829 CALL                             R8 1 1
      830 CALL                             R8 0 1
      831 SETTABLEKS                       R8 R4 K247 ["FFlagAssistantForceRemoteServiceForInternal"]
      833 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      835 LOADK                            R9 K248 ["AssistantGameTreeYield"]
      836 CALL                             R8 1 1
      837 CALL                             R8 0 1
      838 SETTABLEKS                       R8 R4 K249 ["FFlagAssistantGameTreeYield"]
      840 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      842 LOADK                            R9 K250 ["AssistantGen3DAssetPublishTracking"]
      843 CALL                             R8 1 1
      844 CALL                             R8 0 1
      845 SETTABLEKS                       R8 R4 K251 ["FFlagAssistantGen3DAssetPublishTracking"]
      847 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      849 LOADK                            R9 K252 ["AssistantGen3dAutoSegmentation"]
      850 CALL                             R8 1 1
      851 CALL                             R8 0 1
      852 SETTABLEKS                       R8 R4 K253 ["FFlagAssistantGen3dAutoSegmentation"]
      854 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      856 LOADK                            R9 K254 ["AssistantGen3dCancelCompletionTelemetry"]
      857 CALL                             R8 1 1
      858 CALL                             R8 0 1
      859 SETTABLEKS                       R8 R4 K255 ["FFlagAssistantGen3dCancelCompletionTelemetry"]
      861 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      863 LOADK                            R9 K256 ["AssistantGen3dMcpArgsParity"]
      864 CALL                             R8 1 1
      865 CALL                             R8 0 1
      866 SETTABLEKS                       R8 R4 K257 ["FFlagAssistantGen3dMcpArgsParity"]
      868 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      870 LOADK                            R9 K258 ["AssistantGen3DImagePreviewTelemetry"]
      871 CALL                             R8 1 1
      872 CALL                             R8 0 1
      873 SETTABLEKS                       R8 R4 K259 ["FFlagAssistantGen3DImagePreviewTelemetry"]
      875 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      877 LOADK                            R9 K260 ["AssistantGen3DTelemetryV2"]
      878 CALL                             R8 1 1
      879 CALL                             R8 0 1
      880 SETTABLEKS                       R8 R4 K261 ["FFlagAssistantGen3DTelemetryV2"]
      882 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      884 LOADK                            R9 K262 ["AssistantGenerateLayoutCalloutCancel"]
      885 CALL                             R8 1 1
      886 CALL                             R8 0 1
      887 SETTABLEKS                       R8 R4 K263 ["FFlagAssistantGenerateLayoutCalloutCancel"]
      889 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      891 LOADK                            R9 K264 ["AssistantGenerateLayoutTool"]
      892 CALL                             R8 1 1
      893 CALL                             R8 0 1
      894 SETTABLEKS                       R8 R4 K265 ["FFlagAssistantGenerateLayoutTool"]
      896 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      898 LOADK                            R9 K266 ["AssistantGenerateSceneInputValidation"]
      899 CALL                             R8 1 1
      900 CALL                             R8 0 1
      901 SETTABLEKS                       R8 R4 K267 ["FFlagAssistantGenerateSceneInputValidation"]
      903 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      905 LOADK                            R9 K268 ["AssistantGenerateSceneMeshGenToggle"]
      906 CALL                             R8 1 1
      907 CALL                             R8 0 1
      908 SETTABLEKS                       R8 R4 K269 ["FFlagAssistantGenerateSceneMeshGenToggle"]
      910 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      912 LOADK                            R9 K270 ["AssistantGenerateSceneQuality"]
      913 CALL                             R8 1 1
      914 CALL                             R8 0 1
      915 SETTABLEKS                       R8 R4 K271 ["FFlagAssistantGenerateSceneQuality"]
      917 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      919 LOADK                            R9 K272 ["AssistantGrepSearchKeepEmptyLines"]
      920 CALL                             R8 1 1
      921 CALL                             R8 0 1
      922 SETTABLEKS                       R8 R4 K273 ["FFlagAssistantGrepSearchKeepEmptyLines"]
      924 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      926 LOADK                            R9 K274 ["AssistantHideContent"]
      927 CALL                             R8 1 1
      928 CALL                             R8 0 1
      929 SETTABLEKS                       R8 R4 K275 ["FFlagAssistantHideContent"]
      931 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      933 LOADK                            R9 K276 ["AssistantAddPaddingToFillRow"]
      934 CALL                             R8 1 1
      935 CALL                             R8 0 1
      936 SETTABLEKS                       R8 R4 K277 ["FFlagAssistantAddPaddingToFillRow"]
      938 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      940 LOADK                            R9 K278 ["AssistantHidePinForBuild"]
      941 CALL                             R8 1 1
      942 CALL                             R8 0 1
      943 SETTABLEKS                       R8 R4 K279 ["FFlagAssistantHidePinForBuild"]
      945 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      947 LOADK                            R9 K280 ["AssistantHintMultiEditOverExecLuau"]
      948 CALL                             R8 1 1
      949 CALL                             R8 0 1
      950 SETTABLEKS                       R8 R4 K281 ["FFlagAssistantHintMultiEditOverExecLuau"]
      952 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      954 LOADK                            R9 K282 ["AssistantHttpGetAnyTermQuery"]
      955 CALL                             R8 1 1
      956 CALL                             R8 0 1
      957 SETTABLEKS                       R8 R4 K283 ["FFlagAssistantHttpGetAnyTermQuery"]
      959 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      961 LOADK                            R9 K284 ["AssistantImageGenAbortPollOn4xx"]
      962 CALL                             R8 1 1
      963 CALL                             R8 0 1
      964 SETTABLEKS                       R8 R4 K285 ["FFlagAssistantImageGenAbortPollOn4xx"]
      966 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      968 LOADK                            R9 K286 ["AssistantImageSelectionWizardModeMeshGen"]
      969 CALL                             R8 1 1
      970 CALL                             R8 0 1
      971 SETTABLEKS                       R8 R4 K287 ["FFlagAssistantImageSelectionWizardModeMeshGen"]
      973 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      975 LOADK                            R9 K288 ["AssistantImageSelectionWizardModePrimitiveGen"]
      976 CALL                             R8 1 1
      977 CALL                             R8 0 1
      978 SETTABLEKS                       R8 R4 K289 ["FFlagAssistantImageSelectionWizardModePrimitiveGen"]
      980 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      982 LOADK                            R9 K290 ["AssistantImageSelectionWizardModeTextureGen"]
      983 CALL                             R8 1 1
      984 CALL                             R8 0 1
      985 SETTABLEKS                       R8 R4 K291 ["FFlagAssistantImageSelectionWizardModeTextureGen"]
      987 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      989 LOADK                            R9 K292 ["AssistantIncorrectAttachPrimGenImageToInput"]
      990 CALL                             R8 1 1
      991 CALL                             R8 0 1
      992 SETTABLEKS                       R8 R4 K293 ["FFlagAssistantIncorrectAttachPrimGenImageToInput"]
      994 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
      996 LOADK                            R9 K294 ["AssistantInsertAssetSandboxProceduralModels"]
      997 CALL                             R8 1 1
      998 CALL                             R8 0 1
      999 SETTABLEKS                       R8 R4 K295 ["FFlagAssistantInsertAssetSandboxProceduralModels"]
     1001 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1003 LOADK                            R9 K296 ["AssistantInsertAssetSandboxRemoveLoadOwnedAsset"]
     1004 CALL                             R8 1 1
     1005 CALL                             R8 0 1
     1006 SETTABLEKS                       R8 R4 K297 ["FFlagAssistantInsertAssetSandboxRemoveLoadOwnedAsset"]
     1008 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1010 LOADK                            R9 K298 ["AssistantInsertAssetSandboxScripts"]
     1011 CALL                             R8 1 1
     1012 CALL                             R8 0 1
     1013 SETTABLEKS                       R8 R4 K299 ["FFlagAssistantInsertAssetSandboxScripts"]
     1015 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1017 LOADK                            R9 K300 ["AssistantJobWaitExternalMcp"]
     1018 CALL                             R8 1 1
     1019 CALL                             R8 0 1
     1020 SETTABLEKS                       R8 R4 K301 ["FFlagAssistantJobWaitExternalMcp"]
     1022 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1024 LOADK                            R9 K302 ["AssistantListPluginGuisTool"]
     1025 CALL                             R8 1 1
     1026 CALL                             R8 0 1
     1027 SETTABLEKS                       R8 R4 K303 ["FFlagAssistantListPluginGuisTool"]
     1029 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1031 LOADK                            R9 K304 ["AssistantMarkdownStreaming"]
     1032 CALL                             R8 1 1
     1033 CALL                             R8 0 1
     1034 SETTABLEKS                       R8 R4 K305 ["FFlagAssistantMarkdownStreaming"]
     1036 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1038 LOADK                            R9 K306 ["AssistantMcpClosePlaceDiscardUnsaved"]
     1039 CALL                             R8 1 1
     1040 CALL                             R8 0 1
     1041 SETTABLEKS                       R8 R4 K307 ["FFlagAssistantMcpClosePlaceDiscardUnsaved"]
     1043 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1045 LOADK                            R9 K308 ["AssistantMcpImageGenShortcut"]
     1046 CALL                             R8 1 1
     1047 CALL                             R8 0 1
     1048 SETTABLEKS                       R8 R4 K309 ["FFlagAssistantMcpImageGenShortcut"]
     1050 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1052 LOADK                            R9 K310 ["AssistantMcpListPlaceTool"]
     1053 CALL                             R8 1 1
     1054 CALL                             R8 0 1
     1055 SETTABLEKS                       R8 R4 K311 ["FFlagAssistantMcpListPlaceTool"]
     1057 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1059 LOADK                            R9 K312 ["AssistantMcpListSkillsTool"]
     1060 CALL                             R8 1 1
     1061 CALL                             R8 0 1
     1062 SETTABLEKS                       R8 R4 K313 ["FFlagAssistantMcpListSkillsTool"]
     1064 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1066 LOADK                            R9 K314 ["AssistantMcpListStudiosFullPath"]
     1067 CALL                             R8 1 1
     1068 CALL                             R8 0 1
     1069 SETTABLEKS                       R8 R4 K315 ["FFlagAssistantMcpListStudiosFullPath"]
     1071 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1073 LOADK                            R9 K316 ["AssistantMcpListStudiosTool"]
     1074 CALL                             R8 1 1
     1075 CALL                             R8 0 1
     1076 SETTABLEKS                       R8 R4 K317 ["FFlagAssistantMcpListStudiosTool"]
     1078 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1080 LOADK                            R9 K318 ["AssistantMcpRobloxSkillToolNames"]
     1081 CALL                             R8 1 1
     1082 CALL                             R8 0 1
     1083 SETTABLEKS                       R8 R4 K319 ["FFlagAssistantMcpRobloxSkillToolNames"]
     1085 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1087 LOADK                            R9 K320 ["AssistantMcpSubmitFeedbackTool"]
     1088 CALL                             R8 1 1
     1089 CALL                             R8 0 1
     1090 SETTABLEKS                       R8 R4 K321 ["FFlagAssistantMcpSubmitFeedbackTool"]
     1092 GETTABLEKS                       R9 R3 K16 ["createGetFFlag"]
     1094 LOADK                            R10 K322 ["AssistantMcpCapturePerTurn"]
     1095 CALL                             R9 1 1
     1096 CALL                             R9 0 1
     1097 AND                              R8 R9 R7
     1098 SETTABLEKS                       R8 R4 K323 ["FFlagAssistantMcpCapturePerTurn"]
     1100 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1102 LOADK                            R9 K324 ["MCPWebSocketRetryOnStartError"]
     1103 CALL                             R8 1 1
     1104 CALL                             R8 0 1
     1105 JUMPIFNOT                        R8 ; [+5]
     1106 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1108 LOADK                            R9 K325 ["AssistantMCPProxyAuthRejectedWarn"]
     1109 CALL                             R8 1 1
     1110 CALL                             R8 0 1
     1111 SETTABLEKS                       R8 R4 K326 ["FFlagAssistantMCPProxyAuthRejectedWarn"]
     1113 GETTABLEKS                       R9 R3 K16 ["createGetFFlag"]
     1115 LOADK                            R10 K327 ["AssistantMCPVideoCapture"]
     1116 CALL                             R9 1 1
     1117 CALL                             R9 0 1
     1118 AND                              R8 R9 R6
     1119 SETTABLEKS                       R8 R4 K328 ["FFlagAssistantMCPVideoCapture"]
     1121 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1123 LOADK                            R9 K329 ["AssistantMeshGenAutoExpandCollapse"]
     1124 CALL                             R8 1 1
     1125 CALL                             R8 0 1
     1126 SETTABLEKS                       R8 R4 K330 ["FFlagAssistantMeshGenAutoExpandCollapse"]
     1128 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1130 LOADK                            R9 K331 ["AssistantMeshGenHintImage"]
     1131 CALL                             R8 1 1
     1132 CALL                             R8 0 1
     1133 SETTABLEKS                       R8 R4 K332 ["FFlagAssistantMeshGenHintImage"]
     1135 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1137 LOADK                            R9 K333 ["AssistantMeshGenImageGenPromptTemplateEnabled"]
     1138 CALL                             R8 1 1
     1139 CALL                             R8 0 1
     1140 SETTABLEKS                       R8 R4 K334 ["FFlagAssistantMeshGenImageGenPromptTemplateEnabled"]
     1142 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1144 LOADK                            R9 K335 ["AssistantMeshGenRemoveAdminOptions"]
     1145 CALL                             R8 1 1
     1146 CALL                             R8 0 1
     1147 SETTABLEKS                       R8 R4 K336 ["FFlagAssistantMeshGenRemoveAdminOptions"]
     1149 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1151 LOADK                            R9 K337 ["AssistantMeshGenSharedPlacement"]
     1152 CALL                             R8 1 1
     1153 CALL                             R8 0 1
     1154 SETTABLEKS                       R8 R4 K338 ["FFlagAssistantMeshGenSharedPlacement"]
     1156 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1158 LOADK                            R9 K339 ["AssistantMultiEditExternalClient"]
     1159 CALL                             R8 1 1
     1160 CALL                             R8 0 1
     1161 SETTABLEKS                       R8 R4 K340 ["FFlagAssistantMultiEditExternalClient"]
     1163 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1165 LOADK                            R9 K341 ["AssistantNumberRowPartialInput"]
     1166 CALL                             R8 1 1
     1167 CALL                             R8 0 1
     1168 SETTABLEKS                       R8 R4 K342 ["FFlagAssistantNumberRowPartialInput"]
     1170 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1172 LOADK                            R9 K343 ["AssistantOmitSlashToolCallDroppedFields"]
     1173 CALL                             R8 1 1
     1174 CALL                             R8 0 1
     1175 SETTABLEKS                       R8 R4 K344 ["FFlagAssistantOmitSlashToolCallDroppedFields"]
     1177 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1179 LOADK                            R9 K345 ["AssistantOpenCloudInvokeFormFieldsAndBlocks"]
     1180 CALL                             R8 1 1
     1181 CALL                             R8 0 1
     1182 SETTABLEKS                       R8 R4 K346 ["FFlagAssistantOpenCloudInvokeFormFieldsAndBlocks"]
     1184 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1186 LOADK                            R9 K347 ["AssistantOpenCloudInvokeTool2"]
     1187 CALL                             R8 1 1
     1188 CALL                             R8 0 1
     1189 SETTABLEKS                       R8 R4 K348 ["FFlagAssistantOpenCloudInvokeTool"]
     1191 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1193 LOADK                            R9 K349 ["AssistantPinForBuildUI"]
     1194 CALL                             R8 1 1
     1195 CALL                             R8 0 1
     1196 SETTABLEKS                       R8 R4 K350 ["FFlagAssistantPinForBuildUI"]
     1198 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1200 LOADK                            R9 K351 ["AssistantPlanRevisionList"]
     1201 CALL                             R8 1 1
     1202 CALL                             R8 0 1
     1203 SETTABLEKS                       R8 R4 K352 ["FFlagAssistantPlanRevisionList"]
     1205 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1207 LOADK                            R9 K353 ["AssistantPlaytestContext"]
     1208 CALL                             R8 1 1
     1209 CALL                             R8 0 1
     1210 SETTABLEKS                       R8 R4 K354 ["FFlagAssistantPlaytestContext"]
     1212 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1214 LOADK                            R9 K355 ["AssistantPlaytestKGEnabled"]
     1215 CALL                             R8 1 1
     1216 CALL                             R8 0 1
     1217 SETTABLEKS                       R8 R4 K356 ["FFlagAssistantPlaytestKGEnabled"]
     1219 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1221 LOADK                            R9 K357 ["AssistantPlaytestToolFix"]
     1222 CALL                             R8 1 1
     1223 CALL                             R8 0 1
     1224 SETTABLEKS                       R8 R4 K358 ["FFlagAssistantPlaytestToolFix"]
     1226 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1228 LOADK                            R9 K359 ["AssistantPromptHistoryFromConversation"]
     1229 CALL                             R8 1 1
     1230 CALL                             R8 0 1
     1231 SETTABLEKS                       R8 R4 K360 ["FFlagAssistantPromptHistoryFromConversation"]
     1233 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1235 LOADK                            R9 K361 ["AssistantPromptModeratedError"]
     1236 CALL                             R8 1 1
     1237 CALL                             R8 0 1
     1238 SETTABLEKS                       R8 R4 K362 ["FFlagAssistantPromptModeratedError"]
     1240 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1242 LOADK                            R9 K363 ["AssistantReadFileRejectRangeWithEntireFile"]
     1243 CALL                             R8 1 1
     1244 CALL                             R8 0 1
     1245 SETTABLEKS                       R8 R4 K364 ["FFlagAssistantReadFileRejectRangeWithEntireFile"]
     1247 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1249 LOADK                            R9 K365 ["AssistantRemoveWaitForPendingSavesOnDestroy"]
     1250 CALL                             R8 1 1
     1251 CALL                             R8 0 1
     1252 SETTABLEKS                       R8 R4 K366 ["FFlagAssistantRemoveWaitForPendingSavesOnDestroy"]
     1254 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1256 LOADK                            R9 K367 ["AssistantRestoreCameraStateInExec"]
     1257 CALL                             R8 1 1
     1258 CALL                             R8 0 1
     1259 SETTABLEKS                       R8 R4 K368 ["FFlagAssistantRestoreCameraStateInExec"]
     1261 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1263 LOADK                            R9 K369 ["AssistantRestoreCameraStateInExecWarn"]
     1264 CALL                             R8 1 1
     1265 CALL                             R8 0 1
     1266 SETTABLEKS                       R8 R4 K370 ["FFlagAssistantRestoreCameraStateInExecWarn"]
     1268 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1270 LOADK                            R9 K371 ["AssistantRestoreMostRecentThread"]
     1271 CALL                             R8 1 1
     1272 CALL                             R8 0 1
     1273 SETTABLEKS                       R8 R4 K372 ["FFlagAssistantRestoreMostRecentThread"]
     1275 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1277 LOADK                            R9 K373 ["AssistantSavePlaceTool"]
     1278 CALL                             R8 1 1
     1279 CALL                             R8 0 1
     1280 SETTABLEKS                       R8 R4 K374 ["FFlagAssistantSavePlaceTool"]
     1282 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1284 LOADK                            R9 K375 ["AssistantMcpOpenPlaceTool"]
     1285 CALL                             R8 1 1
     1286 CALL                             R8 0 1
     1287 JUMPIFNOT                        R8 ; [+5]
     1288 GETTABLEKS                       R8 R4 K317 ["FFlagAssistantMcpListStudiosTool"]
     1290 JUMPIFNOT                        R8 ; [+2]
     1291 GETTABLEKS                       R8 R4 K374 ["FFlagAssistantSavePlaceTool"]
     1293 SETTABLEKS                       R8 R4 K376 ["FFlagAssistantMcpOpenPlaceTool"]
     1295 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1297 LOADK                            R9 K377 ["AssistantScreenCaptureFailFast"]
     1298 CALL                             R8 1 1
     1299 CALL                             R8 0 1
     1300 SETTABLEKS                       R8 R4 K378 ["FFlagAssistantScreenCaptureFailFast"]
     1302 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1304 LOADK                            R9 K379 ["AssistantScreenCaptureSubagentPluginGuis"]
     1305 CALL                             R8 1 1
     1306 CALL                             R8 0 1
     1307 SETTABLEKS                       R8 R4 K380 ["FFlagAssistantScreenCaptureSubagentPluginGuis"]
     1309 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1311 LOADK                            R9 K381 ["AssistantScrollableAskInputForm"]
     1312 CALL                             R8 1 1
     1313 CALL                             R8 0 1
     1314 SETTABLEKS                       R8 R4 K382 ["FFlagAssistantScrollableAskInputForm"]
     1316 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1318 LOADK                            R9 K383 ["AssistantSegmentationBridge"]
     1319 CALL                             R8 1 1
     1320 CALL                             R8 0 1
     1321 SETTABLEKS                       R8 R4 K384 ["FFlagAssistantSegmentationBridge"]
     1323 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1325 LOADK                            R9 K385 ["AssistantSegmentationUIFixes"]
     1326 CALL                             R8 1 1
     1327 CALL                             R8 0 1
     1328 SETTABLEKS                       R8 R4 K386 ["FFlagAssistantSegmentationUIFixes"]
     1330 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1332 LOADK                            R9 K387 ["AssistantSegmentMeshCleanupWorldWrapper"]
     1333 CALL                             R8 1 1
     1334 CALL                             R8 0 1
     1335 SETTABLEKS                       R8 R4 K388 ["FFlagAssistantSegmentMeshCleanupWorldWrapper"]
     1337 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1339 LOADK                            R9 K389 ["AssistantSegmentMeshTool"]
     1340 CALL                             R8 1 1
     1341 CALL                             R8 0 1
     1342 SETTABLEKS                       R8 R4 K390 ["FFlagAssistantSegmentMeshTool"]
     1344 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1346 LOADK                            R9 K391 ["AssistantSegmentMeshUseSourceMeshCFrame"]
     1347 CALL                             R8 1 1
     1348 CALL                             R8 0 1
     1349 SETTABLEKS                       R8 R4 K392 ["FFlagAssistantSegmentMeshUseSourceMeshCFrame"]
     1351 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1353 LOADK                            R9 K393 ["AssistantSelectionContext"]
     1354 CALL                             R8 1 1
     1355 CALL                             R8 0 1
     1356 SETTABLEKS                       R8 R4 K394 ["FFlagAssistantSelectionContext"]
     1358 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1360 LOADK                            R9 K395 ["AssistantSharedVector3Input"]
     1361 CALL                             R8 1 1
     1362 CALL                             R8 0 1
     1363 SETTABLEKS                       R8 R4 K396 ["FFlagAssistantSharedVector3Input"]
     1365 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1367 LOADK                            R9 K397 ["AssistantShorterCapturePluginGuiDescription"]
     1368 CALL                             R8 1 1
     1369 CALL                             R8 0 1
     1370 SETTABLEKS                       R8 R4 K398 ["FFlagAssistantShorterCapturePluginGuiDescription"]
     1372 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1374 LOADK                            R9 K399 ["AssistantSkillsShowDisabled"]
     1375 CALL                             R8 1 1
     1376 CALL                             R8 0 1
     1377 SETTABLEKS                       R8 R4 K400 ["FFlagAssistantSkillsShowDisabled"]
     1379 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1381 LOADK                            R9 K401 ["AssistantSkillToolNameReplace"]
     1382 CALL                             R8 1 1
     1383 CALL                             R8 0 1
     1384 SETTABLEKS                       R8 R4 K402 ["FFlagAssistantSkillToolNameReplace"]
     1386 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1388 LOADK                            R9 K403 ["AssistantSlashCommandStepBackNavigation"]
     1389 CALL                             R8 1 1
     1390 CALL                             R8 0 1
     1391 SETTABLEKS                       R8 R4 K404 ["FFlagAssistantSlashCommandStepBackNavigation"]
     1393 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1395 LOADK                            R9 K405 ["AssistantSlashToolNameAndError"]
     1396 CALL                             R8 1 1
     1397 CALL                             R8 0 1
     1398 SETTABLEKS                       R8 R4 K406 ["FFlagAssistantSlashToolNameAndError"]
     1400 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1402 LOADK                            R9 K407 ["AssistantStartStopPlayBusyCheck"]
     1403 CALL                             R8 1 1
     1404 CALL                             R8 0 1
     1405 SETTABLEKS                       R8 R4 K408 ["FFlagAssistantStartStopPlayBusyCheck"]
     1407 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1409 LOADK                            R9 K409 ["AssistantStartStopPlayTeamTest"]
     1410 CALL                             R8 1 1
     1411 CALL                             R8 0 1
     1412 SETTABLEKS                       R8 R4 K410 ["FFlagAssistantStartStopPlayTeamTest"]
     1414 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1416 LOADK                            R9 K411 ["AssistantTestLLMPreserveThinking"]
     1417 LOADB                            R10 1
     1418 CALL                             R8 2 1
     1419 CALL                             R8 0 1
     1420 SETTABLEKS                       R8 R4 K412 ["FFlagAssistantTestLLMPreserveThinking"]
     1422 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1424 LOADK                            R9 K413 ["AssistantTestLLMThinkingEnabled"]
     1425 LOADB                            R10 1
     1426 CALL                             R8 2 1
     1427 CALL                             R8 0 1
     1428 SETTABLEKS                       R8 R4 K414 ["FFlagAssistantTestLLMThinkingEnabled"]
     1430 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1432 LOADK                            R9 K415 ["AssistantTextureGenAutoSelectView"]
     1433 CALL                             R8 1 1
     1434 CALL                             R8 0 1
     1435 SETTABLEKS                       R8 R4 K416 ["FFlagAssistantTextureGenAutoSelectView"]
     1437 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1439 LOADK                            R9 K417 ["AssistantTextureGenHintImageAssetUpload"]
     1440 CALL                             R8 1 1
     1441 CALL                             R8 0 1
     1442 SETTABLEKS                       R8 R4 K418 ["FFlagAssistantTextureGenHintImageAssetUpload"]
     1444 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1446 LOADK                            R9 K419 ["AssistantTextureGenMcpPreviewReference"]
     1447 CALL                             R8 1 1
     1448 CALL                             R8 0 1
     1449 SETTABLEKS                       R8 R4 K420 ["FFlagAssistantTextureGenMcpPreviewReference"]
     1451 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1453 LOADK                            R9 K421 ["AssistantTextureGenMcpQualityAutoView"]
     1454 CALL                             R8 1 1
     1455 CALL                             R8 0 1
     1456 SETTABLEKS                       R8 R4 K422 ["FFlagAssistantTextureGenMcpQualityAutoView"]
     1458 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1460 LOADK                            R9 K423 ["AssistantTextureGenModelSelection"]
     1461 CALL                             R8 1 1
     1462 CALL                             R8 0 1
     1463 SETTABLEKS                       R8 R4 K424 ["FFlagAssistantTextureGenModelSelection"]
     1465 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1467 LOADK                            R9 K425 ["AssistantTextureGenTool"]
     1468 CALL                             R8 1 1
     1469 CALL                             R8 0 1
     1470 SETTABLEKS                       R8 R4 K426 ["FFlagAssistantTextureGenTool"]
     1472 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1474 LOADK                            R9 K427 ["AssistantTextureGenUseSourceMeshCFrame"]
     1475 CALL                             R8 1 1
     1476 CALL                             R8 0 1
     1477 SETTABLEKS                       R8 R4 K428 ["FFlagAssistantTextureGenUseSourceMeshCFrame"]
     1479 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1481 LOADK                            R9 K429 ["AssistantToolPermissionQuestion"]
     1482 CALL                             R8 1 1
     1483 CALL                             R8 0 1
     1484 SETTABLEKS                       R8 R4 K430 ["FFlagAssistantToolPermissionQuestion"]
     1486 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1488 LOADK                            R9 K431 ["AssistantToolSkillDescriptions"]
     1489 CALL                             R8 1 1
     1490 CALL                             R8 0 1
     1491 SETTABLEKS                       R8 R4 K432 ["FFlagAssistantToolSkillDescriptions"]
     1493 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1495 LOADK                            R9 K433 ["AssistantTruncatePrimGenHeader"]
     1496 CALL                             R8 1 1
     1497 CALL                             R8 0 1
     1498 SETTABLEKS                       R8 R4 K434 ["FFlagAssistantTruncatePrimGenHeader"]
     1500 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1502 LOADK                            R9 K435 ["AssistantUntitledChatPlaceholder"]
     1503 CALL                             R8 1 1
     1504 CALL                             R8 0 1
     1505 SETTABLEKS                       R8 R4 K436 ["FFlagAssistantUntitledChatPlaceholder"]
     1507 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1509 LOADK                            R9 K437 ["AssistantUseFoundationTextArea"]
     1510 CALL                             R8 1 1
     1511 CALL                             R8 0 1
     1512 SETTABLEKS                       R8 R4 K438 ["FFlagAssistantUseFoundationTextArea"]
     1514 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1516 LOADK                            R9 K439 ["AssistantUseNewTags"]
     1517 CALL                             R8 1 1
     1518 CALL                             R8 0 1
     1519 SETTABLEKS                       R8 R4 K440 ["FFlagAssistantUseNewTags"]
     1521 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1523 LOADK                            R9 K441 ["AssistantUseRemoteService2"]
     1524 CALL                             R8 1 1
     1525 CALL                             R8 0 1
     1526 SETTABLEKS                       R8 R4 K442 ["FFlagAssistantUseRemoteService"]
     1528 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1530 LOADK                            R9 K443 ["AssistantUseRemoteServiceExp"]
     1531 CALL                             R8 1 1
     1532 CALL                             R8 0 1
     1533 SETTABLEKS                       R8 R4 K444 ["FFlagAssistantUseRemoteServiceExp"]
     1535 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1537 LOADK                            R9 K445 ["AssistantUseVariantHttpTransport"]
     1538 CALL                             R8 1 1
     1539 CALL                             R8 0 1
     1540 SETTABLEKS                       R8 R4 K446 ["FFlagAssistantUseVariantHttpTransport"]
     1542 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1544 LOADK                            R9 K447 ["AssistantUserInputPluginGuiTarget"]
     1545 CALL                             R8 1 1
     1546 CALL                             R8 0 1
     1547 SETTABLEKS                       R8 R4 K448 ["FFlagAssistantUserInputPluginGuiTarget"]
     1549 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1551 LOADK                            R9 K449 ["AssistantVersionMismatchWarning"]
     1552 CALL                             R8 1 1
     1553 CALL                             R8 0 1
     1554 SETTABLEKS                       R8 R4 K450 ["FFlagAssistantVersionMismatchWarning"]
     1556 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1558 LOADK                            R9 K451 ["AssistantVideoCaptureTool"]
     1559 CALL                             R8 1 1
     1560 CALL                             R8 0 1
     1561 SETTABLEKS                       R8 R4 K452 ["FFlagAssistantVideoCaptureTool"]
     1563 GETTABLEKS                       R9 R3 K16 ["createGetFFlag"]
     1565 LOADK                            R10 K453 ["AssistantVirtualInputEnabled"]
     1566 CALL                             R9 1 1
     1567 CALL                             R9 0 1
     1568 AND                              R8 R9 R5
     1569 SETTABLEKS                       R8 R4 K454 ["FFlagAssistantVirtualInputEnabled"]
     1571 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1573 LOADK                            R9 K455 ["AvatarPreviewerAvatarCreationDefaultBodyOnly"]
     1574 CALL                             R8 1 1
     1575 CALL                             R8 0 1
     1576 SETTABLEKS                       R8 R4 K456 ["FFlagAvatarPreviewerAvatarCreationDefaultBodyOnly"]
     1578 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1580 LOADK                            R9 K457 ["AvatarPreviewerAvatarCreationDynamicHeadOff"]
     1581 CALL                             R8 1 1
     1582 CALL                             R8 0 1
     1583 SETTABLEKS                       R8 R4 K458 ["FFlagAvatarPreviewerAvatarCreationDynamicHeadOff"]
     1585 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1587 LOADK                            R9 K459 ["AvatarPreviewerAvatarCreationDynamicHeadOption"]
     1588 CALL                             R8 1 1
     1589 CALL                             R8 0 1
     1590 SETTABLEKS                       R8 R4 K460 ["FFlagAvatarPreviewerAvatarCreationDynamicHeadOption"]
     1592 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1594 LOADK                            R9 K461 ["AvatarPreviewerAvatarCreationR15PlusOn"]
     1595 CALL                             R8 1 1
     1596 CALL                             R8 0 1
     1597 SETTABLEKS                       R8 R4 K462 ["FFlagAvatarPreviewerAvatarCreationR15PlusOn"]
     1599 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1601 LOADK                            R9 K463 ["AvatarPreviewerAvatarCreationR15PlusOption"]
     1602 CALL                             R8 1 1
     1603 CALL                             R8 0 1
     1604 SETTABLEKS                       R8 R4 K464 ["FFlagAvatarPreviewerAvatarCreationR15PlusOption"]
     1606 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1608 LOADK                            R9 K465 ["DebugAssistantAgentSpecPicker"]
     1609 CALL                             R8 1 1
     1610 CALL                             R8 0 1
     1611 SETTABLEKS                       R8 R4 K466 ["FFlagDebugAssistantAgentSpecPicker"]
     1613 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1615 LOADK                            R9 K467 ["DebugAssistantEval"]
     1616 CALL                             R8 1 1
     1617 CALL                             R8 0 1
     1618 SETTABLEKS                       R8 R4 K468 ["FFlagDebugAssistantEval"]
     1620 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1622 LOADK                            R9 K469 ["DebugAssistantMcpCaptureLogging"]
     1623 CALL                             R8 1 1
     1624 CALL                             R8 0 1
     1625 SETTABLEKS                       R8 R4 K470 ["FFlagDebugAssistantMcpCaptureLogging"]
     1627 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1629 LOADK                            R9 K471 ["DebugAssistantMultiPlayerAgentsLog"]
     1630 CALL                             R8 1 1
     1631 CALL                             R8 0 1
     1632 SETTABLEKS                       R8 R4 K472 ["FFlagDebugAssistantMultiPlayerAgentsLog"]
     1634 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1636 LOADK                            R9 K473 ["DebugEnableTestLLMAdapter"]
     1637 CALL                             R8 1 1
     1638 CALL                             R8 0 1
     1639 SETTABLEKS                       R8 R4 K474 ["FFlagDebugEnableTestLLMAdapter"]
     1641 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1643 LOADK                            R9 K475 ["DebugMockPrimitiveGenBackend"]
     1644 CALL                             R8 1 1
     1645 CALL                             R8 0 1
     1646 SETTABLEKS                       R8 R4 K476 ["FFlagDebugMockPrimitiveGenBackend"]
     1648 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1650 LOADK                            R9 K477 ["DisableMCPConnectionIndicator"]
     1651 CALL                             R8 1 1
     1652 CALL                             R8 0 1
     1653 SETTABLEKS                       R8 R4 K478 ["FFlagDisableMCPConnectionIndicator"]
     1655 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1657 LOADK                            R9 K479 ["FFlagDisableNavigationConfirmation"]
     1658 CALL                             R8 1 1
     1659 CALL                             R8 0 1
     1660 SETTABLEKS                       R8 R4 K479 ["FFlagDisableNavigationConfirmation"]
     1662 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1664 LOADK                            R9 K480 ["DisableNewSmartSize"]
     1665 CALL                             R8 1 1
     1666 CALL                             R8 0 1
     1667 SETTABLEKS                       R8 R4 K481 ["FFlagDisableNewSmartSize"]
     1669 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1671 LOADK                            R9 K482 ["DisableOldSmartSize"]
     1672 CALL                             R8 1 1
     1673 CALL                             R8 0 1
     1674 SETTABLEKS                       R8 R4 K483 ["FFlagDisableOldSmartSize"]
     1676 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1678 LOADK                            R9 K484 ["FFlagDisableStartStopPlayConfirmation"]
     1679 CALL                             R8 1 1
     1680 CALL                             R8 0 1
     1681 SETTABLEKS                       R8 R4 K484 ["FFlagDisableStartStopPlayConfirmation"]
     1683 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1685 LOADK                            R9 K485 ["FFlagDisableUserInputConfirmation"]
     1686 CALL                             R8 1 1
     1687 CALL                             R8 0 1
     1688 SETTABLEKS                       R8 R4 K485 ["FFlagDisableUserInputConfirmation"]
     1690 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1692 LOADK                            R9 K486 ["EnableAssistantImageUpload"]
     1693 CALL                             R8 1 1
     1694 CALL                             R8 0 1
     1695 SETTABLEKS                       R8 R4 K487 ["FFlagEnableAssistantImageUpload"]
     1697 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1699 LOADK                            R9 K488 ["EnablePlaytestSubagent"]
     1700 CALL                             R8 1 1
     1701 CALL                             R8 0 1
     1702 SETTABLEKS                       R8 R4 K489 ["FFlagEnablePlaytestSubagent"]
     1704 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1706 LOADK                            R9 K490 ["MarkdownTagFallbacks"]
     1707 CALL                             R8 1 1
     1708 CALL                             R8 0 1
     1709 SETTABLEKS                       R8 R4 K491 ["FFlagMarkdownTagFallbacks"]
     1711 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1713 LOADK                            R9 K492 ["MCPAssistantAzureOpenAI"]
     1714 CALL                             R8 1 1
     1715 CALL                             R8 0 1
     1716 SETTABLEKS                       R8 R4 K493 ["FFlagMCPAssistantAzureOpenAI"]
     1718 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1720 LOADK                            R9 K494 ["MCPAssistantManagementMenu5"]
     1721 CALL                             R8 1 1
     1722 CALL                             R8 0 1
     1723 SETTABLEKS                       R8 R4 K495 ["FFlagMCPAssistantManagementMenu"]
     1725 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1727 LOADK                            R9 K496 ["MCPAssistantOpenAIPreserveThinking"]
     1728 CALL                             R8 1 1
     1729 CALL                             R8 0 1
     1730 SETTABLEKS                       R8 R4 K497 ["FFlagMCPAssistantOpenAIPreserveThinking"]
     1732 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1734 LOADK                            R9 K498 ["MCPAssistantOpenAIThinkingEnabled"]
     1735 CALL                             R8 1 1
     1736 CALL                             R8 0 1
     1737 SETTABLEKS                       R8 R4 K499 ["FFlagMCPAssistantOpenAIThinkingEnabled"]
     1739 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1741 LOADK                            R9 K500 ["MCPClientCountAsASetting"]
     1742 CALL                             R8 1 1
     1743 CALL                             R8 0 1
     1744 SETTABLEKS                       R8 R4 K501 ["FFlagMCPClientCountAsASetting"]
     1746 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1748 LOADK                            R9 K502 ["MCPConnectionIndicatorTooltip"]
     1749 CALL                             R8 1 1
     1750 CALL                             R8 0 1
     1751 SETTABLEKS                       R8 R4 K503 ["FFlagMCPConnectionIndicatorTooltip"]
     1753 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1755 LOADK                            R9 K504 ["MCPContentNormalization"]
     1756 CALL                             R8 1 1
     1757 CALL                             R8 0 1
     1758 SETTABLEKS                       R8 R4 K505 ["FFlagMCPContentNormalization"]
     1760 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1762 LOADK                            R9 K506 ["MCPEnableToolDisabling"]
     1763 CALL                             R8 1 1
     1764 CALL                             R8 0 1
     1765 SETTABLEKS                       R8 R4 K507 ["FFlagMCPEnableToolDisabling"]
     1767 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1769 LOADK                            R9 K508 ["PlaytestVision"]
     1770 CALL                             R8 1 1
     1771 CALL                             R8 0 1
     1772 SETTABLEKS                       R8 R4 K509 ["FFlagPlaytestVision"]
     1774 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1776 LOADK                            R9 K510 ["PrimGenBetterErrorType"]
     1777 CALL                             R8 1 1
     1778 CALL                             R8 0 1
     1779 SETTABLEKS                       R8 R4 K511 ["FFlagPrimGenBetterErrorType"]
     1781 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1783 LOADK                            R9 K512 ["PrimGenImageGenPromptTemplateEnabled"]
     1784 CALL                             R8 1 1
     1785 CALL                             R8 0 1
     1786 SETTABLEKS                       R8 R4 K513 ["FFlagPrimGenImageGenPromptTemplateEnabled"]
     1788 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1790 LOADK                            R9 K514 ["PrimGenVerboseDmIsUnReachableMsg"]
     1791 CALL                             R8 1 1
     1792 CALL                             R8 0 1
     1793 SETTABLEKS                       R8 R4 K515 ["FFlagPrimGenVerboseDmIsUnReachableMsg"]
     1795 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1797 LOADK                            R9 K516 ["PrimGenVersionMismatchError"]
     1798 CALL                             R8 1 1
     1799 CALL                             R8 0 1
     1800 SETTABLEKS                       R8 R4 K517 ["FFlagPrimGenVersionMismatchError"]
     1802 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1804 LOADK                            R9 K518 ["PropertiesExposeContentView"]
     1805 CALL                             R8 1 1
     1806 CALL                             R8 0 1
     1807 SETTABLEKS                       R8 R4 K519 ["FFlagPropertiesExposeContentView"]
     1809 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1811 LOADK                            R9 K520 ["ScreenCaptureCamera"]
     1812 CALL                             R8 1 1
     1813 CALL                             R8 0 1
     1814 SETTABLEKS                       R8 R4 K521 ["FFlagScreenCaptureCamera"]
     1816 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1818 LOADK                            R9 K522 ["ScriptDebuggerServiceEnabled2"]
     1819 CALL                             R8 1 1
     1820 CALL                             R8 0 1
     1821 SETTABLEKS                       R8 R4 K523 ["FFlagScriptDebuggerServiceEnabled"]
     1823 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1825 LOADK                            R9 K524 ["StudioAssistantPermissionSaveCancelFrame"]
     1826 CALL                             R8 1 1
     1827 CALL                             R8 0 1
     1828 SETTABLEKS                       R8 R4 K525 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
     1830 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1832 LOADK                            R9 K526 ["StudioAssistantPermissionsFilter"]
     1833 CALL                             R8 1 1
     1834 CALL                             R8 0 1
     1835 SETTABLEKS                       R8 R4 K527 ["FFlagStudioAssistantPermissionsFilter"]
     1837 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1839 LOADK                            R9 K528 ["StudioAssistantPermissionsFilterInput"]
     1840 CALL                             R8 1 1
     1841 CALL                             R8 0 1
     1842 SETTABLEKS                       R8 R4 K529 ["FFlagStudioAssistantPermissionsFilterInput"]
     1844 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1846 LOADK                            R9 K530 ["StudioAssistantPermissionsHideNetwork"]
     1847 CALL                             R8 1 1
     1848 CALL                             R8 0 1
     1849 SETTABLEKS                       R8 R4 K531 ["FFlagStudioAssistantPermissionsHideNetwork"]
     1851 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1853 LOADK                            R9 K532 ["StudioAssistantPermissionsWildcardScopeBanner"]
     1854 CALL                             R8 1 1
     1855 CALL                             R8 0 1
     1856 SETTABLEKS                       R8 R4 K533 ["FFlagStudioAssistantPermissionsWildcardScopeBanner"]
     1858 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1860 LOADK                            R9 K534 ["StudioMCPListStudiosFanOut"]
     1861 CALL                             R8 1 1
     1862 CALL                             R8 0 1
     1863 SETTABLEKS                       R8 R4 K535 ["FFlagStudioMCPListStudiosFanOut"]
     1865 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1867 LOADK                            R9 K536 ["StudioMCPServerInstructions"]
     1868 CALL                             R8 1 1
     1869 CALL                             R8 0 1
     1870 SETTABLEKS                       R8 R4 K537 ["FFlagStudioMCPServerInstructions"]
     1872 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1874 LOADK                            R9 K538 ["SubagentScriptEditAutoConfirmation"]
     1875 CALL                             R8 1 1
     1876 CALL                             R8 0 1
     1877 SETTABLEKS                       R8 R4 K539 ["FFlagSubagentScriptEditAutoConfirmation"]
     1879 GETTABLEKS                       R8 R3 K16 ["createGetFFlag"]
     1881 LOADK                            R9 K540 ["Texture2ModelSupportBetaFeature"]
     1882 CALL                             R8 1 1
     1883 CALL                             R8 0 1
     1884 SETTABLEKS                       R8 R4 K541 ["FFlagTexture2ModelSupportBetaFeature"]
     1886 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1888 LOADK                            R9 K543 ["AmrAssetDependencyGrantEventTimeout"]
     1889 LOADN                            R10 40
     1890 CALL                             R8 2 1
     1891 CALL                             R8 0 1
     1892 SETTABLEKS                       R8 R4 K544 ["FIntAmrAssetDependencyGrantEventTimeout"]
     1894 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1896 LOADK                            R9 K545 ["AssistantAnimationGenLocalBendMaxFlexDegrees"]
     1897 LOADN                            R10 120
     1898 CALL                             R8 2 1
     1899 CALL                             R8 0 1
     1900 SETTABLEKS                       R8 R4 K546 ["FIntAssistantAnimationGenLocalBendMaxFlexDegrees"]
     1902 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1904 LOADK                            R9 K547 ["AssistantAnimationGenPluginMinDurationSeconds"]
     1905 LOADN                            R10 1
     1906 CALL                             R8 2 1
     1907 CALL                             R8 0 1
     1908 SETTABLEKS                       R8 R4 K548 ["FIntAssistantAnimationGenPluginMinDurationSeconds"]
     1910 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1912 LOADK                            R9 K549 ["AssistantAnimationGenPluginMaxDurationSeconds"]
     1913 LOADN                            R10 30
     1914 CALL                             R8 2 1
     1915 CALL                             R8 0 1
     1916 SETTABLEKS                       R8 R4 K550 ["FIntAssistantAnimationGenPluginMaxDurationSeconds"]
     1918 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1920 LOADK                            R9 K551 ["AssistantAnimationGenSolveRetargetedPoseMaxIterations"]
     1921 LOADN                            R10 5
     1922 CALL                             R8 2 1
     1923 CALL                             R8 0 1
     1924 SETTABLEKS                       R8 R4 K552 ["FIntAssistantAnimationGenSolveRetargetedPoseMaxIterations"]
     1926 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1928 LOADK                            R9 K553 ["AssistantAutoSaveInterval"]
     1929 LOADN                            R10 60
     1930 CALL                             R8 2 1
     1931 CALL                             R8 0 1
     1932 SETTABLEKS                       R8 R4 K554 ["FIntAssistantAutoSaveInterval"]
     1934 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1936 LOADK                            R9 K555 ["AssistantBestPracticesMaxCards"]
     1937 LOADN                            R10 15
     1938 CALL                             R8 2 1
     1939 CALL                             R8 0 1
     1940 SETTABLEKS                       R8 R4 K556 ["FIntAssistantBestPracticesMaxCards"]
     1942 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1944 LOADK                            R9 K557 ["AssistantCapturePluginGuiDelayFrames"]
     1945 LOADN                            R10 10
     1946 CALL                             R8 2 1
     1947 CALL                             R8 0 1
     1948 SETTABLEKS                       R8 R4 K558 ["FIntAssistantCapturePluginGuiDelayFrames"]
     1950 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1952 LOADK                            R9 K559 ["AssistantDebugToolMaxOutput"]
     1953 LOADN                            R10 20000
     1954 CALL                             R8 2 1
     1955 CALL                             R8 0 1
     1956 SETTABLEKS                       R8 R4 K560 ["FIntAssistantDebugToolMaxOutput"]
     1958 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1960 LOADK                            R9 K561 ["AssistantJobWaitDefaultTimeout"]
     1961 LOADN                            R10 600
     1962 CALL                             R8 2 1
     1963 CALL                             R8 0 1
     1964 SETTABLEKS                       R8 R4 K562 ["FIntAssistantJobWaitDefaultTimeout"]
     1966 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1968 LOADK                            R9 K563 ["AssistantJobWaitExternalMaxTimeout"]
     1969 LOADN                            R10 45
     1970 CALL                             R8 2 1
     1971 CALL                             R8 0 1
     1972 SETTABLEKS                       R8 R4 K564 ["FIntAssistantJobWaitExternalMaxTimeout"]
     1974 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1976 LOADK                            R9 K565 ["AssistantMaxDisplayTextChars"]
     1977 LOADK                            R10 K566 [100000]
     1978 CALL                             R8 2 1
     1979 CALL                             R8 0 1
     1980 SETTABLEKS                       R8 R4 K567 ["FIntAssistantMaxDisplayTextChars"]
     1982 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1984 LOADK                            R9 K568 ["AssistantMaxToolInputStringLen"]
     1985 LOADN                            R10 2000
     1986 CALL                             R8 2 1
     1987 CALL                             R8 0 1
     1988 SETTABLEKS                       R8 R4 K569 ["FIntAssistantMaxToolInputStringLen"]
     1990 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     1992 LOADK                            R9 K570 ["AssistantMeshGenMaxTrianglesDefault"]
     1993 LOADN                            R10 10000
     1994 CALL                             R8 2 1
     1995 CALL                             R8 0 1
     1996 SETTABLEKS                       R8 R4 K571 ["FIntAssistantMeshGenMaxTrianglesDefault"]
     1998 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2000 LOADK                            R9 K572 ["AssistantMinPopoverHeight"]
     2001 LOADN                            R10 150
     2002 CALL                             R8 2 1
     2003 CALL                             R8 0 1
     2004 SETTABLEKS                       R8 R4 K573 ["FIntAssistantMinPopoverHeight"]
     2006 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2008 LOADK                            R9 K574 ["AssistantOpenCloudInvokeMaxFileSize"]
     2009 LOADK                            R10 K575 [20971520]
     2010 CALL                             R8 2 1
     2011 CALL                             R8 0 1
     2012 SETTABLEKS                       R8 R4 K576 ["FIntAssistantOpenCloudInvokeMaxFileSize"]
     2014 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2016 LOADK                            R9 K577 ["AssistantPersistenceMessageLoadLimit"]
     2017 LOADN                            R10 5
     2018 CALL                             R8 2 1
     2019 CALL                             R8 0 1
     2020 SETTABLEKS                       R8 R4 K578 ["FIntAssistantPersistenceMessageLoadLimit"]
     2022 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2024 LOADK                            R9 K579 ["AssistantPersistenceThreadLoadLimit"]
     2025 LOADN                            R10 5
     2026 CALL                             R8 2 1
     2027 CALL                             R8 0 1
     2028 SETTABLEKS                       R8 R4 K580 ["FIntAssistantPersistenceThreadLoadLimit"]
     2030 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2032 LOADK                            R9 K581 ["AssistantPostTurnRefreshDelaySeconds"]
     2033 LOADN                            R10 2
     2034 CALL                             R8 2 1
     2035 CALL                             R8 0 1
     2036 SETTABLEKS                       R8 R4 K582 ["FIntAssistantPostTurnRefreshDelaySeconds"]
     2038 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2040 LOADK                            R9 K583 ["AssistantPrimitiveGenMaxConcurrentJobs"]
     2041 LOADN                            R10 999
     2042 CALL                             R8 2 1
     2043 CALL                             R8 0 1
     2044 SETTABLEKS                       R8 R4 K584 ["FIntAssistantPrimitiveGenMaxConcurrentJobs"]
     2046 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2048 LOADK                            R9 K585 ["AssistantPrimitiveGenPollIntervalMs"]
     2049 LOADN                            R10 2000
     2050 CALL                             R8 2 1
     2051 CALL                             R8 0 1
     2052 SETTABLEKS                       R8 R4 K586 ["FIntAssistantPrimitiveGenPollIntervalMs"]
     2054 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2056 LOADK                            R9 K587 ["AssistantProcessEventTimeoutMS"]
     2057 LOADK                            R10 K588 [60000]
     2058 CALL                             R8 2 1
     2059 CALL                             R8 0 1
     2060 SETTABLEKS                       R8 R4 K589 ["FIntAssistantProcessEventTimeoutMS"]
     2062 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2064 LOADK                            R9 K590 ["AssistantScreenCaptureTimeoutMs"]
     2065 LOADN                            R10 15000
     2066 CALL                             R8 2 1
     2067 CALL                             R8 0 1
     2068 SETTABLEKS                       R8 R4 K591 ["FIntAssistantScreenCaptureTimeoutMs"]
     2070 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2072 LOADK                            R9 K592 ["AssistantSegmentMeshMaxUserParts"]
     2073 LOADN                            R10 16
     2074 CALL                             R8 2 1
     2075 CALL                             R8 0 1
     2076 SETTABLEKS                       R8 R4 K593 ["FIntAssistantSegmentMeshMaxUserParts"]
     2078 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2080 LOADK                            R9 K594 ["AssistantSelectionContextMaxInstances"]
     2081 LOADN                            R10 20
     2082 CALL                             R8 2 1
     2083 CALL                             R8 0 1
     2084 SETTABLEKS                       R8 R4 K595 ["FIntAssistantSelectionContextMaxInstances"]
     2086 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2088 LOADK                            R9 K596 ["ConvAIMaxHistoryCount"]
     2089 LOADN                            R10 6
     2090 CALL                             R8 2 1
     2091 CALL                             R8 0 1
     2092 SETTABLEKS                       R8 R4 K597 ["FIntConvAIMaxHistoryCount"]
     2094 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2096 LOADK                            R9 K598 ["ExecuteLuauMaxJsonLength"]
     2097 LOADK                            R10 K566 [100000]
     2098 CALL                             R8 2 1
     2099 CALL                             R8 0 1
     2100 SETTABLEKS                       R8 R4 K599 ["FIntExecuteLuauMaxJsonLength"]
     2102 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2104 LOADK                            R9 K600 ["ExecuteLuauMaxStringLength"]
     2105 LOADK                            R10 K566 [100000]
     2106 CALL                             R8 2 1
     2107 CALL                             R8 0 1
     2108 SETTABLEKS                       R8 R4 K601 ["FIntExecuteLuauMaxStringLength"]
     2110 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2112 LOADK                            R9 K602 ["FromHistoryMaxResultChars"]
     2113 LOADK                            R10 K603 [200000]
     2114 CALL                             R8 2 1
     2115 CALL                             R8 0 1
     2116 SETTABLEKS                       R8 R4 K604 ["FIntFromHistoryMaxResultChars"]
     2118 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2120 LOADK                            R9 K605 ["GameTreeDefaultHeadLimit"]
     2121 LOADN                            R10 200
     2122 CALL                             R8 2 1
     2123 CALL                             R8 0 1
     2124 SETTABLEKS                       R8 R4 K606 ["FIntGameTreeDefaultHeadLimit"]
     2126 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2128 LOADK                            R9 K607 ["GameTreeDefaultMaxDepth"]
     2129 LOADN                            R10 3
     2130 CALL                             R8 2 1
     2131 CALL                             R8 0 1
     2132 SETTABLEKS                       R8 R4 K608 ["FIntGameTreeDefaultMaxDepth"]
     2134 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2136 LOADK                            R9 K609 ["GameTreeMaxAbsoluteDepth"]
     2137 LOADN                            R10 10
     2138 CALL                             R8 2 1
     2139 CALL                             R8 0 1
     2140 SETTABLEKS                       R8 R4 K610 ["FIntGameTreeMaxAbsoluteDepth"]
     2142 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2144 LOADK                            R9 K611 ["GameTreeYieldCheckInterval"]
     2145 LOADN                            R10 100
     2146 CALL                             R8 2 1
     2147 CALL                             R8 0 1
     2148 SETTABLEKS                       R8 R4 K612 ["FIntGameTreeYieldCheckInterval"]
     2150 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2152 LOADK                            R9 K613 ["GameTreeYieldFps"]
     2153 LOADN                            R10 60
     2154 CALL                             R8 2 1
     2155 CALL                             R8 0 1
     2156 SETTABLEKS                       R8 R4 K614 ["FIntGameTreeYieldFps"]
     2158 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2160 LOADK                            R9 K615 ["InspectInstanceMaxJsonLength"]
     2161 LOADN                            R10 500
     2162 CALL                             R8 2 1
     2163 CALL                             R8 0 1
     2164 SETTABLEKS                       R8 R4 K616 ["FIntInspectInstanceMaxJsonLength"]
     2166 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2168 LOADK                            R9 K617 ["InspectInstanceMaxMatches"]
     2169 LOADN                            R10 20
     2170 CALL                             R8 2 1
     2171 CALL                             R8 0 1
     2172 SETTABLEKS                       R8 R4 K618 ["FIntInspectInstanceMaxMatches"]
     2174 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2176 LOADK                            R9 K619 ["InspectInstanceMaxStringLength"]
     2177 LOADN                            R10 1000
     2178 CALL                             R8 2 1
     2179 CALL                             R8 0 1
     2180 SETTABLEKS                       R8 R4 K620 ["FIntInspectInstanceMaxStringLength"]
     2182 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2184 LOADK                            R9 K621 ["MCPAssistantGenerationIndicatorWarningTime"]
     2185 LOADN                            R10 10
     2186 CALL                             R8 2 1
     2187 CALL                             R8 0 1
     2188 SETTABLEKS                       R8 R4 K622 ["FIntMCPAssistantGenerationIndicatorWarningTime"]
     2190 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2192 LOADK                            R9 K623 ["MCPAssistantInputAreaCharLimit"]
     2193 LOADN                            R10 4000
     2194 CALL                             R8 2 1
     2195 CALL                             R8 0 1
     2196 SETTABLEKS                       R8 R4 K624 ["FIntMCPAssistantInputAreaCharLimit"]
     2198 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2200 LOADK                            R9 K625 ["MCPAssistantMaxPromptHistory"]
     2201 LOADN                            R10 20
     2202 CALL                             R8 2 1
     2203 CALL                             R8 0 1
     2204 SETTABLEKS                       R8 R4 K626 ["FIntMCPAssistantMaxPromptHistory"]
     2206 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2208 LOADK                            R9 K627 ["MCPAssistantMaxToolCalls"]
     2209 LOADN                            R10 20
     2210 CALL                             R8 2 1
     2211 CALL                             R8 0 1
     2212 SETTABLEKS                       R8 R4 K628 ["FIntMCPAssistantMaxToolCalls"]
     2214 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2216 LOADK                            R9 K629 ["MinimumAssistantFreeTrialRemaining"]
     2217 LOADN                            R10 1
     2218 CALL                             R8 2 1
     2219 CALL                             R8 0 1
     2220 SETTABLEKS                       R8 R4 K630 ["FIntMinimumAssistantFreeTrialRemaining"]
     2222 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2224 LOADK                            R9 K631 ["MinimumAssistantRobuxBalance"]
     2225 LOADN                            R10 100
     2226 CALL                             R8 2 1
     2227 CALL                             R8 0 1
     2228 SETTABLEKS                       R8 R4 K632 ["FIntMinimumAssistantRobuxBalance"]
     2230 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2232 LOADK                            R9 K633 ["PlaytestLookBudget"]
     2233 LOADN                            R10 7
     2234 CALL                             R8 2 1
     2235 CALL                             R8 0 1
     2236 SETTABLEKS                       R8 R4 K634 ["FIntPlaytestLookBudget"]
     2238 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2240 LOADK                            R9 K635 ["PlaytestLookTimeoutMs"]
     2241 LOADK                            R10 K588 [60000]
     2242 CALL                             R8 2 1
     2243 CALL                             R8 0 1
     2244 SETTABLEKS                       R8 R4 K636 ["FIntPlaytestLookTimeoutMs"]
     2246 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2248 LOADK                            R9 K637 ["PlaytestMaxToolCalls"]
     2249 LOADN                            R10 50
     2250 CALL                             R8 2 1
     2251 CALL                             R8 0 1
     2252 SETTABLEKS                       R8 R4 K638 ["FIntPlaytestMaxToolCalls"]
     2254 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2256 LOADK                            R9 K639 ["PrimGenLongRunThresholdSec"]
     2257 LOADN                            R10 120
     2258 CALL                             R8 2 1
     2259 CALL                             R8 0 1
     2260 SETTABLEKS                       R8 R4 K640 ["FIntPrimGenLongRunThresholdSec"]
     2262 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2264 LOADK                            R9 K641 ["PrimGenTextMaxLength"]
     2265 LOADN                            R10 80
     2266 CALL                             R8 2 1
     2267 CALL                             R8 0 1
     2268 SETTABLEKS                       R8 R4 K642 ["FIntPrimGenTextMaxLength"]
     2270 GETTABLEKS                       R8 R3 K542 ["createGetFInt"]
     2272 LOADK                            R9 K643 ["UnitTestSubagentMaxToolCalls"]
     2273 LOADN                            R10 100
     2274 CALL                             R8 2 1
     2275 CALL                             R8 0 1
     2276 SETTABLEKS                       R8 R4 K644 ["FIntUnitTestSubagentMaxToolCalls"]
     2278 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2280 LOADK                            R9 K646 ["AssistantBestPracticesDescription"]
     2281 LOADK                            R10 K647 [""]
     2282 CALL                             R8 2 1
     2283 CALL                             R8 0 1
     2284 SETTABLEKS                       R8 R4 K648 ["FStringAssistantBestPracticesDescription"]
     2286 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2288 LOADK                            R9 K649 ["AssistantBestPracticesReplyHint"]
     2289 LOADK                            R10 K647 [""]
     2290 CALL                             R8 2 1
     2291 CALL                             R8 0 1
     2292 SETTABLEKS                       R8 R4 K650 ["FStringAssistantBestPracticesReplyHint"]
     2294 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2296 LOADK                            R9 K651 ["AssistantBestPracticesUrl"]
     2297 LOADK                            R10 K652 ["https://create.roblox.com/docs/best-practices.json"]
     2298 CALL                             R8 2 1
     2299 CALL                             R8 0 1
     2300 SETTABLEKS                       R8 R4 K653 ["FStringAssistantBestPracticesUrl"]
     2302 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2304 LOADK                            R9 K654 ["AssistantDebugCreditMeteringBlockReason"]
     2305 LOADK                            R10 K647 [""]
     2306 CALL                             R8 2 1
     2307 CALL                             R8 0 1
     2308 SETTABLEKS                       R8 R4 K655 ["FStringAssistantDebugCreditMeteringBlockReason"]
     2310 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2312 LOADK                            R9 K656 ["AssistantDisabledSubagents"]
     2313 LOADK                            R10 K647 [""]
     2314 CALL                             R8 2 1
     2315 CALL                             R8 0 1
     2316 SETTABLEKS                       R8 R4 K657 ["FStringAssistantDisabledSubagents"]
     2318 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2320 LOADK                            R9 K658 ["AssistantGen3dDefaultModel"]
     2321 LOADK                            R10 K659 ["Assistant/glm51-h200"]
     2322 CALL                             R8 2 1
     2323 CALL                             R8 0 1
     2324 SETTABLEKS                       R8 R4 K660 ["FStringAssistantGen3dDefaultModel"]
     2326 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2328 LOADK                            R9 K661 ["AssistantJobRunTools"]
     2329 LOADK                            R10 K662 ["generate_procedural_model,generate_mesh,generate_material,generate_avatar,generate_scene,generate_texture"]
     2330 CALL                             R8 2 1
     2331 CALL                             R8 0 1
     2332 SETTABLEKS                       R8 R4 K663 ["FStringAssistantJobRunTools"]
     2334 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2336 LOADK                            R9 K664 ["AssistantMeshGenImageGenModelOverride"]
     2337 LOADK                            R10 K665 ["gemini"]
     2338 CALL                             R8 2 1
     2339 CALL                             R8 0 1
     2340 SETTABLEKS                       R8 R4 K666 ["FStringAssistantMeshGenImageGenModelOverride"]
     2342 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2344 LOADK                            R9 K667 ["AssistantMeshGenImageGenPromptTemplate"]
     2345 LOADK                            R10 K647 [""]
     2346 CALL                             R8 2 1
     2347 CALL                             R8 0 1
     2348 SETTABLEKS                       R8 R4 K668 ["FStringAssistantMeshGenImageGenPromptTemplate"]
     2350 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2352 LOADK                            R9 K669 ["AssistantMeshGenInferenceServiceOverride"]
     2353 LOADK                            R10 K670 ["stage-diff-mesh-gen"]
     2354 CALL                             R8 2 1
     2355 CALL                             R8 0 1
     2356 SETTABLEKS                       R8 R4 K671 ["FStringAssistantMeshGenInferenceServiceOverride"]
     2358 GETIMPORT                        R8 K5 [require]
     2360 GETTABLEKS                       R9 R0 K672 ["FlagUtils"]
     2362 GETTABLEKS                       R9 R9 K673 ["createGetFStringAssistantMeshGenSchemaData"]
     2364 CALL                             R8 1 1
     2365 CALL                             R8 0 1
     2366 SETTABLEKS                       R8 R4 K674 ["FStringAssistantMeshGenSchemaData"]
     2368 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2370 LOADK                            R9 K675 ["AssistantModerateErrorMsg"]
     2371 LOADK                            R10 K676 ["prompt violates Roblox safety policy"]
     2372 CALL                             R8 2 1
     2373 CALL                             R8 0 1
     2374 SETTABLEKS                       R8 R4 K677 ["FStringAssistantModerateErrorMsg"]
     2376 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2378 LOADK                            R9 K678 ["AssistantSkillsAllowlist"]
     2379 LOADK                            R10 K679 ["docs-search: true, scene-analysis: true, device-simulator: true, perf-profiling: true, create-skill: true, unit-test: true, convert-to-streaming: false, import-asset: true"]
     2380 CALL                             R8 2 1
     2381 CALL                             R8 0 1
     2382 SETTABLEKS                       R8 R4 K680 ["FStringAssistantSkillsAllowlist"]
     2384 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2386 LOADK                            R9 K681 ["AssistantTestLLMReasoningEffort"]
     2387 LOADK                            R10 K682 ["high"]
     2388 CALL                             R8 2 1
     2389 CALL                             R8 0 1
     2390 SETTABLEKS                       R8 R4 K683 ["FStringAssistantTestLLMReasoningEffort"]
     2392 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2394 LOADK                            R9 K684 ["AssistantToolsExcludedDirectories"]
     2395 LOADK                            R10 K685 ["CoreGui,PlayerGui,LoadedCode"]
     2396 CALL                             R8 2 1
     2397 CALL                             R8 0 1
     2398 SETTABLEKS                       R8 R4 K686 ["FStringAssistantToolsExcludedDirectories"]
     2400 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2402 LOADK                            R9 K687 ["AssistantToolWidgetMappings"]
     2403 LOADK                            R10 K647 [""]
     2404 CALL                             R8 2 1
     2405 CALL                             R8 0 1
     2406 SETTABLEKS                       R8 R4 K688 ["FStringAssistantToolWidgetMappings"]
     2408 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2410 LOADK                            R9 K689 ["AssistantUnitTestSubagentModel"]
     2411 LOADK                            R10 K690 ["Assistant/glm5"]
     2412 CALL                             R8 2 1
     2413 CALL                             R8 0 1
     2414 SETTABLEKS                       R8 R4 K691 ["FStringAssistantUnitTestSubagentModel"]
     2416 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2418 LOADK                            R9 K692 ["AssistantUntitledChatPlaceholderText"]
     2419 LOADK                            R10 K693 ["Untitled Chat"]
     2420 CALL                             R8 2 1
     2421 CALL                             R8 0 1
     2422 SETTABLEKS                       R8 R4 K694 ["FStringAssistantUntitledChatPlaceholder"]
     2424 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2426 LOADK                            R9 K695 ["MCPAssistantAnthropicModels"]
     2427 LOADK                            R10 K696 ["claude-sonnet-4-6,claude-opus-4-6,claude-sonnet-4-5,claude-haiku-4-5"]
     2428 CALL                             R8 2 1
     2429 CALL                             R8 0 1
     2430 SETTABLEKS                       R8 R4 K697 ["FStringMCPAssistantAnthropicModels"]
     2432 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2434 LOADK                            R9 K698 ["MCPAssistantClaudeAPIKey"]
     2435 LOADK                            R10 K647 [""]
     2436 CALL                             R8 2 1
     2437 CALL                             R8 0 1
     2438 SETTABLEKS                       R8 R4 K699 ["FStringMCPAssistantClaudeAPIKey"]
     2440 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2442 LOADK                            R9 K700 ["MCPAssistantCustomModelName"]
     2443 LOADK                            R10 K647 [""]
     2444 CALL                             R8 2 1
     2445 CALL                             R8 0 1
     2446 SETTABLEKS                       R8 R4 K701 ["FStringMCPAssistantCustomModelName"]
     2448 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2450 LOADK                            R9 K702 ["MCPAssistantGeminiAPIKey"]
     2451 LOADK                            R10 K647 [""]
     2452 CALL                             R8 2 1
     2453 CALL                             R8 0 1
     2454 SETTABLEKS                       R8 R4 K703 ["FStringMCPAssistantGeminiAPIKey"]
     2456 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2458 LOADK                            R9 K704 ["MCPAssistantGeminiModels"]
     2459 LOADK                            R10 K705 ["gemini-3-pro-preview,gemini-3-flash-preview,gemini-2.5-pro"]
     2460 CALL                             R8 2 1
     2461 CALL                             R8 0 1
     2462 SETTABLEKS                       R8 R4 K706 ["FStringMCPAssistantGeminiModels"]
     2464 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2466 LOADK                            R9 K707 ["MCPAssistantOpenAIAPIKey"]
     2467 LOADK                            R10 K647 [""]
     2468 CALL                             R8 2 1
     2469 CALL                             R8 0 1
     2470 SETTABLEKS                       R8 R4 K708 ["FStringMCPAssistantOpenAIAPIKey"]
     2472 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2474 LOADK                            R9 K709 ["MCPAssistantOpenAIModels"]
     2475 LOADK                            R10 K710 ["gpt-5.2,gpt-5,gpt-5-mini,gpt-4.1"]
     2476 CALL                             R8 2 1
     2477 CALL                             R8 0 1
     2478 SETTABLEKS                       R8 R4 K711 ["FStringMCPAssistantOpenAIModels"]
     2480 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2482 LOADK                            R9 K712 ["MCPAssistantOpenAIReasoningEffort"]
     2483 LOADK                            R10 K647 [""]
     2484 CALL                             R8 2 1
     2485 CALL                             R8 0 1
     2486 SETTABLEKS                       R8 R4 K713 ["FStringMCPAssistantOpenAIReasoningEffort"]
     2488 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2490 LOADK                            R9 K714 ["MCPAssistantPrimitiveGenServerURL"]
     2491 LOADK                            R10 K647 [""]
     2492 CALL                             R8 2 1
     2493 CALL                             R8 0 1
     2494 SETTABLEKS                       R8 R4 K715 ["FStringMCPAssistantPrimitiveGenServerURL"]
     2496 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2498 LOADK                            R9 K716 ["MCPAssistantTestLLMAPIKey"]
     2499 LOADK                            R10 K647 [""]
     2500 CALL                             R8 2 1
     2501 CALL                             R8 0 1
     2502 SETTABLEKS                       R8 R4 K717 ["FStringMCPAssistantTestLLMAPIKey"]
     2504 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2506 LOADK                            R9 K718 ["MCPAssistantURLOverride"]
     2507 LOADK                            R10 K647 [""]
     2508 CALL                             R8 2 1
     2509 CALL                             R8 0 1
     2510 SETTABLEKS                       R8 R4 K719 ["FStringMCPAssistantURLOverride"]
     2512 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2514 LOADK                            R9 K720 ["MCPDocsUrl"]
     2515 LOADK                            R10 K721 ["https://create.roblox.com/docs/studio/mcp/"]
     2516 CALL                             R8 2 1
     2517 CALL                             R8 0 1
     2518 SETTABLEKS                       R8 R4 K722 ["FStringMCPDocsUrl"]
     2520 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2522 LOADK                            R9 K723 ["PlaytestConversationURL"]
     2523 LOADK                            R10 K724 ["https://apis.roblox.com/studio-npc-playtest/v1/conversation"]
     2524 CALL                             R8 2 1
     2525 CALL                             R8 0 1
     2526 SETTABLEKS                       R8 R4 K725 ["FStringPlaytestConversationURL"]
     2528 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2530 LOADK                            R9 K726 ["PlaytestModelName"]
     2531 LOADK                            R10 K727 ["Qwen/Qwen35-35B-A3B"]
     2532 CALL                             R8 2 1
     2533 CALL                             R8 0 1
     2534 SETTABLEKS                       R8 R4 K728 ["FStringPlaytestModelName"]
     2536 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2538 LOADK                            R9 K729 ["PrimGenImageGenPromptTemplate"]
     2539 LOADK                            R10 K647 [""]
     2540 CALL                             R8 2 1
     2541 CALL                             R8 0 1
     2542 SETTABLEKS                       R8 R4 K730 ["FStringPrimGenImageGenPromptTemplate"]
     2544 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2546 LOADK                            R9 K731 ["ProceduralScriptCapabilities"]
     2547 LOADK                            R10 K732 ["Basic,CreateInstances,CSG,Logging,Material,RunClientScript,RunServerScript,UI"]
     2548 CALL                             R8 2 1
     2549 CALL                             R8 0 1
     2550 SETTABLEKS                       R8 R4 K733 ["FStringProceduralScriptCapabilities"]
     2552 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2554 LOADK                            R9 K734 ["ScreenCaptureFormat"]
     2555 LOADK                            R10 K647 [""]
     2556 CALL                             R8 2 1
     2557 CALL                             R8 0 1
     2558 SETTABLEKS                       R8 R4 K735 ["FStringScreenCaptureFormat"]
     2560 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2562 LOADK                            R9 K736 ["ScreenCaptureSize"]
     2563 LOADK                            R10 K647 [""]
     2564 CALL                             R8 2 1
     2565 CALL                             R8 0 1
     2566 SETTABLEKS                       R8 R4 K737 ["FStringScreenCaptureSize"]
     2568 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2570 LOADK                            R9 K738 ["ScreenCaptureSubagentModelName"]
     2571 LOADK                            R10 K647 [""]
     2572 CALL                             R8 2 1
     2573 CALL                             R8 0 1
     2574 SETTABLEKS                       R8 R4 K739 ["FStringScreenCaptureSubagentModelName"]
     2576 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2578 LOADK                            R9 K740 ["StudioMCPServerInstructionsText"]
     2579 LOADK                            R10 K647 [""]
     2580 CALL                             R8 2 1
     2581 CALL                             R8 0 1
     2582 SETTABLEKS                       R8 R4 K741 ["FStringStudioMCPServerInstructionsText"]
     2584 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2586 LOADK                            R9 K742 ["StudioMCPServerInstructionsTextCodex"]
     2587 LOADK                            R10 K647 [""]
     2588 CALL                             R8 2 1
     2589 CALL                             R8 0 1
     2590 SETTABLEKS                       R8 R4 K743 ["FStringStudioMCPServerInstructionsTextCodex"]
     2592 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2594 LOADK                            R9 K744 ["SubagentExploreModelName"]
     2595 LOADK                            R10 K745 ["Assistant/glm5-b200-server-1"]
     2596 CALL                             R8 2 1
     2597 CALL                             R8 0 1
     2598 SETTABLEKS                       R8 R4 K746 ["FStringSubagentExploreModelName"]
     2600 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2602 LOADK                            R9 K747 ["SubagentURLOverride"]
     2603 LOADK                            R10 K647 [""]
     2604 CALL                             R8 2 1
     2605 CALL                             R8 0 1
     2606 SETTABLEKS                       R8 R4 K748 ["FStringSubagentURLOverride"]
     2608 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2610 LOADK                            R9 K749 ["TestLLMURLOverride"]
     2611 LOADK                            R10 K647 [""]
     2612 CALL                             R8 2 1
     2613 CALL                             R8 0 1
     2614 SETTABLEKS                       R8 R4 K750 ["FStringTestLLMURLOverride"]
     2616 GETTABLEKS                       R8 R3 K645 ["createGetFString"]
     2618 LOADK                            R9 K751 ["TestSubagentURLOverride"]
     2619 LOADK                            R10 K647 [""]
     2620 CALL                             R8 2 1
     2621 CALL                             R8 0 1
     2622 SETTABLEKS                       R8 R4 K752 ["FStringTestSubagentURLOverride"]
     2624 DUPTABLE                         R10 K754 [{"__index", "__newindex"}]
     2625 SETTABLEKS                       R2 R10 K753 ["__index"]
     2627 SETTABLEKS                       R2 R10 K11 ["__newindex"]
     2629 FASTCALL2                        SETMETATABLE R4 R10 ; [+4]
     2631 MOVE                             R9 R4
     2632 GETIMPORT                        R8 K15 [setmetatable]
     2634 CALL                             R8 2 1
     2635 RETURN                           R8 1
