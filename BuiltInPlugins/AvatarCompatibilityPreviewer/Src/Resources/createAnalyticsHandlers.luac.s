PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+3]
        3 NEWTABLE                         R1 0 0
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K0 ["PipelineStageSelect"]
        8 DUPTABLE                         R2 K6 [{"pipelineMode", "enableCaging", "enableR15Split", "enableFACSShim", "enableImproveFacialCaging"}]
        9 JUMPIFEQKNIL                     R1 ; [+3]
       11 LOADK                            R3 K7 ["ChooseStages"]
       12 JUMP                             ; [+1]
       13 LOADK                            R3 K8 ["FullSetup"]
       14 SETTABLEKS                       R3 R2 K1 ["pipelineMode"]
       16 JUMPIFEQKNIL                     R1 ; [+4]
       18 GETTABLEKS                       R3 R1 K9 ["EnableCaging"]
       20 JUMP                             ; [+1]
       21 LOADNIL                          R3
       22 SETTABLEKS                       R3 R2 K2 ["enableCaging"]
       24 JUMPIFEQKNIL                     R1 ; [+4]
       26 GETTABLEKS                       R3 R1 K10 ["EnableR15Split"]
       28 JUMP                             ; [+1]
       29 LOADNIL                          R3
       30 SETTABLEKS                       R3 R2 K3 ["enableR15Split"]
       32 JUMPIFEQKNIL                     R1 ; [+4]
       34 GETTABLEKS                       R3 R1 K11 ["EnableFACSShim"]
       36 JUMP                             ; [+1]
       37 LOADNIL                          R3
       38 SETTABLEKS                       R3 R2 K4 ["enableFACSShim"]
       40 JUMPIFEQKNIL                     R1 ; [+4]
       42 GETTABLEKS                       R3 R1 K12 ["EnableImproveFacialCaging"]
       44 JUMP                             ; [+1]
       45 LOADNIL                          R3
       46 SETTABLEKS                       R3 R2 K5 ["enableImproveFacialCaging"]
       48 RETURN                           R2 1

PROTO_1:
        0 DUPTABLE                         R1 K3 [{"paletteKey", "source", "serializedValue"}]
        1 GETTABLEKS                       R2 R0 K4 ["palette"]
        3 GETTABLEKS                       R2 R2 K5 ["Key"]
        5 SETTABLEKS                       R2 R1 K0 ["paletteKey"]
        7 GETTABLEKS                       R2 R0 K6 ["item"]
        9 GETTABLEKS                       R2 R2 K1 ["source"]
       11 SETTABLEKS                       R2 R1 K1 ["source"]
       13 GETTABLEKS                       R3 R0 K6 ["item"]
       15 GETTABLEKS                       R3 R3 K1 ["source"]
       17 JUMPIFNOTEQKS                    R3 K7 ["builtin"] ; [+31]
       19 GETTABLEKS                       R3 R0 K4 ["palette"]
       21 GETTABLEKS                       R3 R3 K8 ["Serializer"]
       23 JUMPIFNOT                        R3 ; [+16]
       24 GETTABLEKS                       R3 R0 K4 ["palette"]
       26 GETTABLEKS                       R3 R3 K8 ["Serializer"]
       28 GETTABLEKS                       R3 R3 K9 ["serialize"]
       30 GETTABLEKS                       R4 R0 K6 ["item"]
       32 GETTABLEKS                       R4 R4 K10 ["builtinItem"]
       34 CALL                             R3 1 -1
       35 FASTCALL                         TOSTRING ; [+2]
       36 GETIMPORT                        R2 K12 [tostring]
       38 CALL                             R2 -1 1
       39 JUMP                             ; [+10]
       40 GETTABLEKS                       R3 R0 K6 ["item"]
       42 GETTABLEKS                       R3 R3 K10 ["builtinItem"]
       44 FASTCALL1                        TOSTRING R3 ; [+2]
       45 GETIMPORT                        R2 K12 [tostring]
       47 CALL                             R2 1 1
       48 JUMP                             ; [+1]
       49 LOADNIL                          R2
       50 SETTABLEKS                       R2 R1 K2 ["serializedValue"]
       52 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["join"]
        3 DUPTABLE                         R3 K4 [{"studioSid", "clientId", "placeId"}]
        4 GETUPVAL                         R4 1
        5 NAMECALL                         R4 R4 K5 ["GetSessionId"]
        7 CALL                             R4 1 1
        8 SETTABLEKS                       R4 R3 K1 ["studioSid"]
       10 GETUPVAL                         R4 1
       11 NAMECALL                         R4 R4 K6 ["GetClientId"]
       13 CALL                             R4 1 1
       14 SETTABLEKS                       R4 R3 K2 ["clientId"]
       16 GETIMPORT                        R4 K8 [game]
       18 GETTABLEKS                       R4 R4 K9 ["PlaceId"]
       20 SETTABLEKS                       R4 R3 K3 ["placeId"]
       22 MOVE                             R4 R1
       23 CALL                             R2 2 1
       24 GETUPVAL                         R3 1
       25 LOADK                            R5 K10 ["studio"]
       26 LOADK                            R6 K11 ["AvatarCompatibilityPreviewer"]
       27 MOVE                             R7 R0
       28 MOVE                             R8 R2
       29 NAMECALL                         R3 R3 K12 ["SendEventDeferred"]
       31 CALL                             R3 5 0
       32 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["ReportCounter"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["ReportStats"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 GETUPVAL                         R6 1
        4 NAMECALL                         R2 R2 K0 ["ReportInfluxSeries"]
        6 CALL                             R2 4 0
        7 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 LOADK                            R4 K0 ["AddUserItems"]
        2 DUPTABLE                         R5 K3 [{"itemsSelected", "itemsSucceeded"}]
        3 SETTABLEKS                       R1 R5 K1 ["itemsSelected"]
        5 SETTABLEKS                       R2 R5 K2 ["itemsSucceeded"]
        7 CALL                             R3 2 0
        8 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R4 0
        1 LOADK                            R5 K0 ["AutoSetupFailure"]
        2 DUPTABLE                         R6 K4 [{"assetUrl", "assetHash", "timeToComplete"}]
        3 SETTABLEKS                       R2 R6 K1 ["assetUrl"]
        5 SETTABLEKS                       R3 R6 K2 ["assetHash"]
        7 SETTABLEKS                       R1 R6 K3 ["timeToComplete"]
        9 CALL                             R4 2 0
       10 GETUPVAL                         R4 1
       11 GETUPVAL                         R6 2
       12 NAMECALL                         R4 R4 K5 ["LogCounter"]
       14 CALL                             R4 2 0
       15 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R3 0
        1 LOADK                            R4 K0 ["AutoSetupJobInitialized"]
        2 DUPTABLE                         R5 K3 [{"clientJobId", "jobId"}]
        3 SETTABLEKS                       R1 R5 K1 ["clientJobId"]
        5 SETTABLEKS                       R2 R5 K2 ["jobId"]
        7 CALL                             R3 2 0
        8 RETURN                           R0 0

PROTO_9:
        0 JUMPIFEQKNIL                     R1 ; [+34]
        2 GETUPVAL                         R4 0
        3 LOADK                            R5 K0 ["AutoSetupRequested"]
        4 DUPTABLE                         R6 K9 [{"clientJobId", "assetHash", "bodyCount", "layeredCount", "eyeLayeredCount", "rigidCount", "avatarCount", "unselectedCount"}]
        5 SETTABLEKS                       R2 R6 K1 ["clientJobId"]
        7 SETTABLEKS                       R3 R6 K2 ["assetHash"]
        9 GETTABLEKS                       R7 R1 K3 ["bodyCount"]
       11 SETTABLEKS                       R7 R6 K3 ["bodyCount"]
       13 GETTABLEKS                       R7 R1 K4 ["layeredCount"]
       15 SETTABLEKS                       R7 R6 K4 ["layeredCount"]
       17 GETTABLEKS                       R7 R1 K5 ["eyeLayeredCount"]
       19 SETTABLEKS                       R7 R6 K5 ["eyeLayeredCount"]
       21 GETTABLEKS                       R7 R1 K6 ["rigidCount"]
       23 SETTABLEKS                       R7 R6 K6 ["rigidCount"]
       25 GETTABLEKS                       R7 R1 K7 ["avatarCount"]
       27 SETTABLEKS                       R7 R6 K7 ["avatarCount"]
       29 GETTABLEKS                       R7 R1 K8 ["unselectedCount"]
       31 SETTABLEKS                       R7 R6 K8 ["unselectedCount"]
       33 CALL                             R4 2 0
       34 RETURN                           R0 0
       35 GETUPVAL                         R4 0
       36 LOADK                            R5 K0 ["AutoSetupRequested"]
       37 NEWTABLE                         R6 0 0
       39 CALL                             R4 2 0
       40 RETURN                           R0 0

PROTO_10:
        0 DUPTABLE                         R3 K8 [{"clientJobId", "setupType", "decimationOptions", "r15Plus", "alignFrontAngle", "enableAdditionalHeadProcessing", "decalToDynamicHead", "nonHumanoidRigging"}]
        1 SETTABLEKS                       R2 R3 K0 ["clientJobId"]
        3 GETTABLEKS                       R4 R1 K9 ["SetupType"]
        5 SETTABLEKS                       R4 R3 K1 ["setupType"]
        7 GETTABLEKS                       R4 R1 K10 ["DecimationOptions"]
        9 SETTABLEKS                       R4 R3 K2 ["decimationOptions"]
       11 GETTABLEKS                       R4 R1 K11 ["CustomHumanoid"]
       13 SETTABLEKS                       R4 R3 K3 ["r15Plus"]
       15 GETTABLEKS                       R4 R1 K12 ["AlignFrontAngle"]
       17 SETTABLEKS                       R4 R3 K4 ["alignFrontAngle"]
       19 GETTABLEKS                       R4 R1 K13 ["EnableAdditionalHeadProcessing"]
       21 SETTABLEKS                       R4 R3 K5 ["enableAdditionalHeadProcessing"]
       23 GETTABLEKS                       R4 R1 K14 ["DecalToDynamicHead"]
       25 SETTABLEKS                       R4 R3 K6 ["decalToDynamicHead"]
       27 GETUPVAL                         R5 0
       28 CALL                             R5 0 1
       29 JUMPIFNOT                        R5 ; [+3]
       30 GETTABLEKS                       R4 R1 K15 ["NonHumanoidRigging"]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R4
       34 SETTABLEKS                       R4 R3 K7 ["nonHumanoidRigging"]
       36 GETUPVAL                         R4 1
       37 LOADK                            R5 K16 ["AutoSetupOptions"]
       38 GETUPVAL                         R6 2
       39 GETTABLEKS                       R6 R6 K17 ["join"]
       41 MOVE                             R7 R3
       42 GETUPVAL                         R8 3
       43 MOVE                             R9 R1
       44 CALL                             R8 1 1
       45 CALL                             R6 2 -1
       46 CALL                             R4 -1 0
       47 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R5 0
        1 LOADK                            R6 K0 ["AutoSetupCancelled"]
        2 DUPTABLE                         R7 K5 [{"assetUrl", "assetHash", "timeToComplete", "cancelReason"}]
        3 SETTABLEKS                       R2 R7 K1 ["assetUrl"]
        5 SETTABLEKS                       R3 R7 K2 ["assetHash"]
        7 SETTABLEKS                       R1 R7 K3 ["timeToComplete"]
        9 SETTABLEKS                       R4 R7 K4 ["cancelReason"]
       11 CALL                             R5 2 0
       12 GETUPVAL                         R5 1
       13 GETUPVAL                         R7 2
       14 NAMECALL                         R5 R5 K6 ["LogCounter"]
       16 CALL                             R5 2 0
       17 RETURN                           R0 0

PROTO_12:
        0 DUPTABLE                         R3 K8 [{"clientJobId", "setupType", "decimationOptions", "r15Plus", "alignFrontAngle", "enableAdditionalHeadProcessing", "decalToDynamicHead", "nonHumanoidRigging"}]
        1 SETTABLEKS                       R2 R3 K0 ["clientJobId"]
        3 GETTABLEKS                       R4 R1 K9 ["SetupType"]
        5 SETTABLEKS                       R4 R3 K1 ["setupType"]
        7 GETTABLEKS                       R4 R1 K10 ["DecimationOptions"]
        9 SETTABLEKS                       R4 R3 K2 ["decimationOptions"]
       11 GETTABLEKS                       R4 R1 K11 ["CustomHumanoid"]
       13 SETTABLEKS                       R4 R3 K3 ["r15Plus"]
       15 GETTABLEKS                       R4 R1 K12 ["AlignFrontAngle"]
       17 SETTABLEKS                       R4 R3 K4 ["alignFrontAngle"]
       19 GETTABLEKS                       R4 R1 K13 ["EnableAdditionalHeadProcessing"]
       21 SETTABLEKS                       R4 R3 K5 ["enableAdditionalHeadProcessing"]
       23 GETTABLEKS                       R4 R1 K14 ["DecalToDynamicHead"]
       25 SETTABLEKS                       R4 R3 K6 ["decalToDynamicHead"]
       27 GETUPVAL                         R5 0
       28 CALL                             R5 0 1
       29 JUMPIFNOT                        R5 ; [+3]
       30 GETTABLEKS                       R4 R1 K15 ["NonHumanoidRigging"]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R4
       34 SETTABLEKS                       R4 R3 K7 ["nonHumanoidRigging"]
       36 GETUPVAL                         R4 1
       37 LOADK                            R5 K16 ["AutoSetupClothingOnlyFinish"]
       38 GETUPVAL                         R6 2
       39 GETTABLEKS                       R6 R6 K17 ["join"]
       41 MOVE                             R7 R3
       42 GETUPVAL                         R8 3
       43 MOVE                             R9 R1
       44 CALL                             R8 1 1
       45 CALL                             R6 2 -1
       46 CALL                             R4 -1 0
       47 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R4 0
        1 LOADK                            R5 K0 ["AutoSetupFinish"]
        2 DUPTABLE                         R6 K4 [{"assetUrl", "assetHash", "timeToComplete"}]
        3 SETTABLEKS                       R2 R6 K1 ["assetUrl"]
        5 SETTABLEKS                       R3 R6 K2 ["assetHash"]
        7 SETTABLEKS                       R1 R6 K3 ["timeToComplete"]
        9 CALL                             R4 2 0
       10 GETUPVAL                         R4 1
       11 GETUPVAL                         R6 2
       12 NAMECALL                         R4 R4 K5 ["LogCounter"]
       14 CALL                             R4 2 0
       15 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R4 0
        1 LOADK                            R5 K0 ["AutoSetupAssetsGenerated"]
        2 DUPTABLE                         R6 K4 [{"inputAssetId", "outputAssetIds", "jobId"}]
        3 SETTABLEKS                       R1 R6 K1 ["inputAssetId"]
        5 GETIMPORT                        R7 K7 [table.concat]
        7 MOVE                             R8 R2
        8 LOADK                            R9 K8 [","]
        9 CALL                             R7 2 1
       10 SETTABLEKS                       R7 R6 K2 ["outputAssetIds"]
       12 GETUPVAL                         R8 1
       13 CALL                             R8 0 1
       14 JUMPIFNOT                        R8 ; [+2]
       15 ORK                              R7 R3 K9 [""]
       16 JUMP                             ; [+1]
       17 LOADNIL                          R7
       18 SETTABLEKS                       R7 R6 K3 ["jobId"]
       20 CALL                             R4 2 0
       21 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["BundlesMetadataError"]
        2 DUPTABLE                         R4 K2 [{"problem"}]
        3 SETTABLEKS                       R1 R4 K1 ["problem"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["ChangedLayers"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["EquipItem"]
        2 GETUPVAL                         R4 1
        3 MOVE                             R5 R1
        4 CALL                             R4 1 1
        5 CALL                             R2 2 0
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R4 3
        8 NAMECALL                         R2 R2 K1 ["LogCounter"]
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["AutoSetupScreenOpen"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["AutoSetupOptionsOpen"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["EditingToolOpen"]
        2 DUPTABLE                         R4 K2 [{"editingTool"}]
        3 SETTABLEKS                       R1 R4 K1 ["editingTool"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["PaletteOpen"]
        2 DUPTABLE                         R4 K2 [{"paletteKey"}]
        3 SETTABLEKS                       R1 R4 K1 ["paletteKey"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["PluginOpen"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["TabOpen"]
        2 DUPTABLE                         R4 K2 [{"tabKey"}]
        3 SETTABLEKS                       R1 R4 K1 ["tabKey"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["Publish"]
        2 DUPTABLE                         R4 K2 [{"isAutoSetupped"}]
        3 SETTABLEKS                       R1 R4 K1 ["isAutoSetupped"]
        5 CALL                             R2 2 0
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R4 2
        8 NAMECALL                         R2 R2 K3 ["LogCounter"]
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["SelectionChanged"]
        2 DUPTABLE                         R4 K4 [{"isSelected", "avatar", "autoSetupTarget"}]
        3 MOVE                             R5 R1
        4 JUMPIFNOT                        R5 ; [+2]
        5 GETTABLEKS                       R5 R1 K1 ["isSelected"]
        7 SETTABLEKS                       R5 R4 K1 ["isSelected"]
        9 MOVE                             R5 R1
       10 JUMPIFNOT                        R5 ; [+6]
       11 GETTABLEKS                       R6 R1 K2 ["avatar"]
       13 JUMPIFNOTEQKNIL                  R6 ; [+2]
       15 LOADB                            R5 0 +1
       16 LOADB                            R5 1
       17 SETTABLEKS                       R5 R4 K2 ["avatar"]
       19 MOVE                             R5 R1
       20 JUMPIFNOT                        R5 ; [+6]
       21 GETTABLEKS                       R6 R1 K3 ["autoSetupTarget"]
       23 JUMPIFNOTEQKNIL                  R6 ; [+2]
       25 LOADB                            R5 0 +1
       26 LOADB                            R5 1
       27 SETTABLEKS                       R5 R4 K3 ["autoSetupTarget"]
       29 CALL                             R2 2 0
       30 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["SelectScreenChoice"]
        2 DUPTABLE                         R4 K2 [{"choice"}]
        3 SETTABLEKS                       R1 R4 K1 ["choice"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R4 0
        1 LOADK                            R5 K0 ["AutoSetupSurvey"]
        2 DUPTABLE                         R6 K7 [{"userId", "rating", "message", "problems", "inputAssetId", "outputAssetIds"}]
        3 GETUPVAL                         R7 1
        4 NAMECALL                         R7 R7 K8 ["GetUserId"]
        6 CALL                             R7 1 1
        7 SETTABLEKS                       R7 R6 K1 ["userId"]
        9 GETTABLEKS                       R7 R1 K2 ["rating"]
       11 SETTABLEKS                       R7 R6 K2 ["rating"]
       13 GETTABLEKS                       R7 R1 K3 ["message"]
       15 SETTABLEKS                       R7 R6 K3 ["message"]
       17 GETIMPORT                        R7 K11 [table.concat]
       19 GETUPVAL                         R8 2
       20 GETTABLEKS                       R8 R8 K12 ["keys"]
       22 GETTABLEKS                       R9 R1 K4 ["problems"]
       24 CALL                             R8 1 1
       25 LOADK                            R9 K13 [","]
       26 CALL                             R7 2 1
       27 SETTABLEKS                       R7 R6 K4 ["problems"]
       29 SETTABLEKS                       R3 R6 K5 ["inputAssetId"]
       31 GETIMPORT                        R7 K11 [table.concat]
       33 MOVE                             R8 R2
       34 LOADK                            R9 K13 [","]
       35 CALL                             R7 2 1
       36 SETTABLEKS                       R7 R6 K6 ["outputAssetIds"]
       38 CALL                             R4 2 0
       39 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R4 0
        1 LOADK                            R5 K0 ["AvatarCreationUserFeedback"]
        2 DUPTABLE                         R6 K6 [{"user_id", "job_id", "prompt", "rating", "feedback"}]
        3 GETUPVAL                         R8 1
        4 NAMECALL                         R8 R8 K7 ["GetUserId"]
        6 CALL                             R8 1 -1
        7 FASTCALL                         TOSTRING ; [+2]
        8 GETIMPORT                        R7 K9 [tostring]
       10 CALL                             R7 -1 1
       11 SETTABLEKS                       R7 R6 K1 ["user_id"]
       13 SETTABLEKS                       R2 R6 K2 ["job_id"]
       15 SETTABLEKS                       R3 R6 K3 ["prompt"]
       17 GETTABLEKS                       R7 R1 K4 ["rating"]
       19 SETTABLEKS                       R7 R6 K4 ["rating"]
       21 GETTABLEKS                       R7 R1 K10 ["message"]
       23 SETTABLEKS                       R7 R6 K5 ["feedback"]
       25 CALL                             R4 2 0
       26 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R3 0
        1 LOADK                            R4 K0 ["AvatarCreationFailure"]
        2 DUPTABLE                         R5 K4 [{"user_id", "stage", "error_code"}]
        3 GETUPVAL                         R7 1
        4 NAMECALL                         R7 R7 K5 ["GetUserId"]
        6 CALL                             R7 1 -1
        7 FASTCALL                         TOSTRING ; [+2]
        8 GETIMPORT                        R6 K7 [tostring]
       10 CALL                             R6 -1 1
       11 SETTABLEKS                       R6 R5 K1 ["user_id"]
       13 SETTABLEKS                       R1 R5 K2 ["stage"]
       15 SETTABLEKS                       R2 R5 K3 ["error_code"]
       17 CALL                             R3 2 0
       18 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R5 0
        1 LOADK                            R6 K0 ["AvatarCreationUsage"]
        2 DUPTABLE                         R7 K9 [{"user_id", "job_id", "place_id", "universe_id", "output_asset_ids", "reference_image_asset_ids", "job_config", "request_source"}]
        3 GETUPVAL                         R9 1
        4 NAMECALL                         R9 R9 K10 ["GetUserId"]
        6 CALL                             R9 1 -1
        7 FASTCALL                         TOSTRING ; [+2]
        8 GETIMPORT                        R8 K12 [tostring]
       10 CALL                             R8 -1 1
       11 SETTABLEKS                       R8 R7 K1 ["user_id"]
       13 SETTABLEKS                       R1 R7 K2 ["job_id"]
       15 GETIMPORT                        R9 K14 [game]
       17 GETTABLEKS                       R9 R9 K15 ["PlaceId"]
       19 FASTCALL1                        TOSTRING R9 ; [+2]
       20 GETIMPORT                        R8 K12 [tostring]
       22 CALL                             R8 1 1
       23 SETTABLEKS                       R8 R7 K3 ["place_id"]
       25 GETIMPORT                        R9 K14 [game]
       27 GETTABLEKS                       R9 R9 K16 ["GameId"]
       29 FASTCALL1                        TOSTRING R9 ; [+2]
       30 GETIMPORT                        R8 K12 [tostring]
       32 CALL                             R8 1 1
       33 SETTABLEKS                       R8 R7 K4 ["universe_id"]
       35 GETIMPORT                        R8 K19 [table.concat]
       37 MOVE                             R9 R2
       38 LOADK                            R10 K20 [","]
       39 CALL                             R8 2 1
       40 SETTABLEKS                       R8 R7 K5 ["output_asset_ids"]
       42 GETUPVAL                         R9 2
       43 CALL                             R9 0 1
       44 JUMPIFNOT                        R9 ; [+6]
       45 GETIMPORT                        R8 K19 [table.concat]
       47 MOVE                             R9 R4
       48 LOADK                            R10 K20 [","]
       49 CALL                             R8 2 1
       50 JUMP                             ; [+1]
       51 LOADNIL                          R8
       52 SETTABLEKS                       R8 R7 K6 ["reference_image_asset_ids"]
       54 GETUPVAL                         R8 3
       55 MOVE                             R10 R3
       56 NAMECALL                         R8 R8 K21 ["JSONEncode"]
       58 CALL                             R8 2 1
       59 SETTABLEKS                       R8 R7 K7 ["job_config"]
       61 GETUPVAL                         R9 4
       62 CALL                             R9 0 1
       63 JUMPIFNOT                        R9 ; [+2]
       64 LOADK                            R8 K22 ["AvatarCompatibilityPreviewer"]
       65 JUMP                             ; [+1]
       66 LOADNIL                          R8
       67 SETTABLEKS                       R8 R7 K8 ["request_source"]
       69 CALL                             R5 2 0
       70 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["SetStage"]
        2 DUPTABLE                         R4 K2 [{"stageKey"}]
        3 SETTABLEKS                       R1 R4 K1 ["stageKey"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["TestInExperience"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["UnequipItem"]
        2 GETUPVAL                         R4 1
        3 MOVE                             R5 R1
        4 CALL                             R4 1 1
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AutoSetupPassedValidation"]
        2 LOADNIL                          R3
        3 NAMECALL                         R0 R0 K1 ["ReportCounter"]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AutoSetupFailedValidation"]
        2 LOADNIL                          R3
        3 NAMECALL                         R0 R0 K1 ["ReportCounter"]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["AutoSetupValidationDuration"]
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K1 ["ReportStats"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["AutoSetupValidationErrorCount"]
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K1 ["ReportStats"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_38:
        0 DUPTABLE                         R3 K2 [{"inputAssetId", "errorText"}]
        1 SETTABLEKS                       R1 R3 K0 ["inputAssetId"]
        3 SETTABLEKS                       R2 R3 K1 ["errorText"]
        5 GETUPVAL                         R4 0
        6 LOADK                            R6 K3 ["AutoSetupValidationError"]
        7 MOVE                             R7 R3
        8 GETUPVAL                         R8 1
        9 NAMECALL                         R4 R4 K4 ["ReportInfluxSeries"]
       11 CALL                             R4 4 0
       12 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LogCounter"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_50:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 NEWCLOSURE                       R2 P1
        4 CAPTURE                          VAL R0
        5 NEWCLOSURE                       R3 P2
        6 CAPTURE                          VAL R0
        7 NEWCLOSURE                       R4 P3
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U1
       10 NEWTABLE                         R5 64 0
       12 NEWCLOSURE                       R6 P4
       13 CAPTURE                          VAL R1
       14 SETTABLEKS                       R6 R5 K0 ["addUserItems"]
       16 NEWCLOSURE                       R6 P5
       17 CAPTURE                          VAL R1
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          UPVAL U3
       20 SETTABLEKS                       R6 R5 K1 ["autoSetupFailure"]
       22 NEWCLOSURE                       R6 P6
       23 CAPTURE                          VAL R1
       24 SETTABLEKS                       R6 R5 K2 ["autoSetupJobInitialized"]
       26 NEWCLOSURE                       R6 P7
       27 CAPTURE                          VAL R1
       28 SETTABLEKS                       R6 R5 K3 ["autoSetupRequested"]
       30 NEWCLOSURE                       R6 P8
       31 CAPTURE                          UPVAL U4
       32 CAPTURE                          VAL R1
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          UPVAL U5
       35 SETTABLEKS                       R6 R5 K4 ["autoSetupOptions"]
       37 NEWCLOSURE                       R6 P9
       38 CAPTURE                          VAL R1
       39 CAPTURE                          UPVAL U2
       40 CAPTURE                          UPVAL U6
       41 SETTABLEKS                       R6 R5 K5 ["autoSetupCancelled"]
       43 NEWCLOSURE                       R6 P10
       44 CAPTURE                          UPVAL U4
       45 CAPTURE                          VAL R1
       46 CAPTURE                          UPVAL U0
       47 CAPTURE                          UPVAL U5
       48 SETTABLEKS                       R6 R5 K6 ["autoSetupClothingOnlyFinish"]
       50 NEWCLOSURE                       R6 P11
       51 CAPTURE                          VAL R1
       52 CAPTURE                          UPVAL U2
       53 CAPTURE                          UPVAL U7
       54 SETTABLEKS                       R6 R5 K7 ["autoSetupFinish"]
       56 NEWCLOSURE                       R6 P12
       57 CAPTURE                          VAL R1
       58 CAPTURE                          UPVAL U8
       59 SETTABLEKS                       R6 R5 K8 ["autoSetupAssetsGenerated"]
       61 NEWCLOSURE                       R6 P13
       62 CAPTURE                          VAL R1
       63 SETTABLEKS                       R6 R5 K9 ["bundlesMetadataError"]
       65 NEWCLOSURE                       R6 P14
       66 CAPTURE                          VAL R1
       67 SETTABLEKS                       R6 R5 K10 ["changedLayers"]
       69 NEWCLOSURE                       R6 P15
       70 CAPTURE                          VAL R1
       71 CAPTURE                          UPVAL U9
       72 CAPTURE                          UPVAL U2
       73 CAPTURE                          UPVAL U10
       74 SETTABLEKS                       R6 R5 K11 ["equipItem"]
       76 NEWCLOSURE                       R6 P16
       77 CAPTURE                          VAL R1
       78 SETTABLEKS                       R6 R5 K12 ["openAutoSetupScreen"]
       80 NEWCLOSURE                       R6 P17
       81 CAPTURE                          VAL R1
       82 SETTABLEKS                       R6 R5 K13 ["openAutoSetupOptions"]
       84 NEWCLOSURE                       R6 P18
       85 CAPTURE                          VAL R1
       86 SETTABLEKS                       R6 R5 K14 ["openEditingTool"]
       88 NEWCLOSURE                       R6 P19
       89 CAPTURE                          VAL R1
       90 SETTABLEKS                       R6 R5 K15 ["openPalette"]
       92 NEWCLOSURE                       R6 P20
       93 CAPTURE                          VAL R1
       94 SETTABLEKS                       R6 R5 K16 ["openPlugin"]
       96 NEWCLOSURE                       R6 P21
       97 CAPTURE                          VAL R1
       98 SETTABLEKS                       R6 R5 K17 ["openTab"]
      100 NEWCLOSURE                       R6 P22
      101 CAPTURE                          VAL R1
      102 CAPTURE                          UPVAL U2
      103 CAPTURE                          UPVAL U11
      104 SETTABLEKS                       R6 R5 K18 ["publish"]
      106 NEWCLOSURE                       R6 P23
      107 CAPTURE                          VAL R1
      108 SETTABLEKS                       R6 R5 K19 ["selectionChanged"]
      110 NEWCLOSURE                       R6 P24
      111 CAPTURE                          VAL R1
      112 SETTABLEKS                       R6 R5 K20 ["selectScreenChoice"]
      114 NEWCLOSURE                       R6 P25
      115 CAPTURE                          VAL R1
      116 CAPTURE                          UPVAL U12
      117 CAPTURE                          UPVAL U0
      118 SETTABLEKS                       R6 R5 K21 ["sendAutoSetupSurvey"]
      120 NEWCLOSURE                       R6 P26
      121 CAPTURE                          VAL R1
      122 CAPTURE                          UPVAL U12
      123 SETTABLEKS                       R6 R5 K22 ["sendAvatarCreationFeedback"]
      125 NEWCLOSURE                       R6 P27
      126 CAPTURE                          VAL R1
      127 CAPTURE                          UPVAL U12
      128 SETTABLEKS                       R6 R5 K23 ["sendAvatarCreationFailure"]
      130 NEWCLOSURE                       R6 P28
      131 CAPTURE                          VAL R1
      132 CAPTURE                          UPVAL U12
      133 CAPTURE                          UPVAL U13
      134 CAPTURE                          UPVAL U14
      135 CAPTURE                          UPVAL U15
      136 SETTABLEKS                       R6 R5 K24 ["sendAvatarCreationUsage"]
      138 NEWCLOSURE                       R6 P29
      139 CAPTURE                          VAL R1
      140 SETTABLEKS                       R6 R5 K25 ["setStage"]
      142 NEWCLOSURE                       R6 P30
      143 CAPTURE                          VAL R1
      144 SETTABLEKS                       R6 R5 K26 ["testInExperience"]
      146 NEWCLOSURE                       R6 P31
      147 CAPTURE                          VAL R1
      148 CAPTURE                          UPVAL U9
      149 SETTABLEKS                       R6 R5 K27 ["unequipItem"]
      151 NEWCLOSURE                       R6 P32
      152 CAPTURE                          VAL R0
      153 SETTABLEKS                       R6 R5 K28 ["autoSetupPassedValidation"]
      155 NEWCLOSURE                       R6 P33
      156 CAPTURE                          VAL R0
      157 SETTABLEKS                       R6 R5 K29 ["autoSetupFailedValidation"]
      159 NEWCLOSURE                       R6 P34
      160 CAPTURE                          VAL R0
      161 SETTABLEKS                       R6 R5 K30 ["autoSetupValidationDuration"]
      163 NEWCLOSURE                       R6 P35
      164 CAPTURE                          VAL R0
      165 SETTABLEKS                       R6 R5 K31 ["autoSetupValidationErrorCount"]
      167 NEWCLOSURE                       R6 P36
      168 CAPTURE                          VAL R0
      169 CAPTURE                          UPVAL U1
      170 SETTABLEKS                       R6 R5 K32 ["autoSetupValidationError"]
      172 DUPCLOSURE                       R6 K33 [PROTO_39]
      173 CAPTURE                          UPVAL U2
      174 CAPTURE                          UPVAL U16
      175 SETTABLEKS                       R6 R5 K34 ["marketplaceGetItemsError"]
      177 DUPCLOSURE                       R6 K35 [PROTO_40]
      178 CAPTURE                          UPVAL U2
      179 CAPTURE                          UPVAL U17
      180 SETTABLEKS                       R6 R5 K36 ["marketplaceItemsAddedToPlugin"]
      182 DUPCLOSURE                       R6 K37 [PROTO_41]
      183 CAPTURE                          UPVAL U2
      184 CAPTURE                          UPVAL U18
      185 SETTABLEKS                       R6 R5 K38 ["marketplaceLookAccessFailure"]
      187 DUPCLOSURE                       R6 K39 [PROTO_42]
      188 CAPTURE                          UPVAL U2
      189 CAPTURE                          UPVAL U19
      190 SETTABLEKS                       R6 R5 K40 ["marketplaceManageableGroupsFailure"]
      192 DUPCLOSURE                       R6 K41 [PROTO_43]
      193 CAPTURE                          UPVAL U2
      194 CAPTURE                          UPVAL U20
      195 SETTABLEKS                       R6 R5 K42 ["marketplaceLookPreviewSuccess"]
      197 DUPCLOSURE                       R6 K43 [PROTO_44]
      198 CAPTURE                          UPVAL U2
      199 CAPTURE                          UPVAL U21
      200 SETTABLEKS                       R6 R5 K44 ["marketplaceLookValidationSuccess"]
      202 DUPCLOSURE                       R6 K45 [PROTO_45]
      203 CAPTURE                          UPVAL U2
      204 CAPTURE                          UPVAL U22
      205 SETTABLEKS                       R6 R5 K46 ["marketplaceLookCreationSuccess"]
      207 DUPCLOSURE                       R6 K47 [PROTO_46]
      208 CAPTURE                          UPVAL U2
      209 CAPTURE                          UPVAL U23
      210 SETTABLEKS                       R6 R5 K48 ["marketplaceLookPreviewError"]
      212 DUPCLOSURE                       R6 K49 [PROTO_47]
      213 CAPTURE                          UPVAL U2
      214 CAPTURE                          UPVAL U24
      215 SETTABLEKS                       R6 R5 K50 ["marketplaceLookValidationError"]
      217 DUPCLOSURE                       R6 K51 [PROTO_48]
      218 CAPTURE                          UPVAL U2
      219 CAPTURE                          UPVAL U25
      220 SETTABLEKS                       R6 R5 K52 ["marketplaceLookCreationError"]
      222 DUPCLOSURE                       R6 K53 [PROTO_49]
      223 CAPTURE                          UPVAL U2
      224 CAPTURE                          UPVAL U26
      225 SETTABLEKS                       R6 R5 K54 ["marketplaceLookCreatorHubLink"]
      227 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [game]
       11 LOADK                            R3 K5 ["HttpService"]
       12 NAMECALL                         R1 R1 K6 ["GetService"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K4 [game]
       17 LOADK                            R4 K7 ["StudioService"]
       18 NAMECALL                         R2 R2 K6 ["GetService"]
       20 CALL                             R2 2 1
       21 GETIMPORT                        R3 K4 [game]
       23 LOADK                            R5 K8 ["TelemetryService"]
       24 NAMECALL                         R3 R3 K6 ["GetService"]
       26 CALL                             R3 2 1
       27 GETIMPORT                        R4 K10 [require]
       29 GETTABLEKS                       R5 R0 K11 ["Packages"]
       31 GETTABLEKS                       R5 R5 K12 ["Dash"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K10 [require]
       36 GETTABLEKS                       R6 R0 K13 ["Src"]
       38 GETTABLEKS                       R6 R6 K14 ["Types"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K4 [game]
       43 LOADK                            R8 K15 ["AvatarPreviewerInfluxSeriesThrottlingPercentage"]
       44 LOADN                            R9 0
       45 NAMECALL                         R6 R6 K16 ["DefineFastInt"]
       47 CALL                             R6 3 1
       48 GETIMPORT                        R7 K10 [require]
       50 GETTABLEKS                       R8 R0 K13 ["Src"]
       52 GETTABLEKS                       R8 R8 K17 ["Flags"]
       54 GETTABLEKS                       R8 R8 K18 ["getEngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K10 [require]
       59 GETTABLEKS                       R9 R0 K13 ["Src"]
       61 GETTABLEKS                       R9 R9 K17 ["Flags"]
       63 GETTABLEKS                       R9 R9 K19 ["getFFlagAvatarAutosetupJobIdTelemetry"]
       65 CALL                             R8 1 1
       66 GETIMPORT                        R9 K10 [require]
       68 GETTABLEKS                       R10 R0 K13 ["Src"]
       70 GETTABLEKS                       R10 R10 K17 ["Flags"]
       72 GETTABLEKS                       R10 R10 K20 ["getFFlagAvatarPreviewerAvatarCreationReferenceImage"]
       74 CALL                             R9 1 1
       75 GETIMPORT                        R10 K10 [require]
       77 GETTABLEKS                       R11 R0 K13 ["Src"]
       79 GETTABLEKS                       R11 R11 K17 ["Flags"]
       81 GETTABLEKS                       R11 R11 K21 ["getFFlagAvatarPreviewerAvatarCreationUsageRequestSource"]
       83 CALL                             R10 1 1
       84 GETIMPORT                        R11 K10 [require]
       86 GETTABLEKS                       R12 R0 K13 ["Src"]
       88 GETTABLEKS                       R12 R12 K17 ["Flags"]
       90 GETTABLEKS                       R12 R12 K22 ["getFFlagAvatarPreviewerModularAutoSetup"]
       92 CALL                             R11 1 1
       93 DUPCLOSURE                       R12 K23 [PROTO_0]
       94 CAPTURE                          VAL R11
       95 DUPTABLE                         R13 K32 [{["eventName"] = "SBT_AvatarAutoSetupSucceeded", ["lastUpdated"], ["description"] = "Avatar auto setup succeeded.", ["links"] = "https://grafana.rbx.com/d/ae0dljzicfs3kb?from=now-10d", ["backends"]}]
       96 NEWTABLE                         R14 0 3
       98 LOADN                            R15 2024
       99 LOADN                            R16 11
      100 LOADN                            R17 21
      101 SETLIST                          R14 R15 3 [1]
      103 SETTABLEKS                       R14 R13 K26 ["lastUpdated"]
      105 NEWTABLE                         R14 0 1
      107 LOADK                            R15 K33 ["RobloxTelemetryCounter"]
      108 SETLIST                          R14 R15 1 [1]
      110 SETTABLEKS                       R14 R13 K31 ["backends"]
      112 DUPTABLE                         R14 K36 [{["eventName"] = "SBT_AvatarAutoSetupFailed", ["lastUpdated"], ["description"] = "Avatar auto setup failed.", ["links"] = "https://grafana.rbx.com/d/ae0dljzicfs3kb?from=now-10d", ["backends"]}]
      113 NEWTABLE                         R15 0 3
      115 LOADN                            R16 2025
      116 LOADN                            R17 2
      117 LOADN                            R18 13
      118 SETLIST                          R15 R16 3 [1]
      120 SETTABLEKS                       R15 R14 K26 ["lastUpdated"]
      122 NEWTABLE                         R15 0 1
      124 LOADK                            R16 K33 ["RobloxTelemetryCounter"]
      125 SETLIST                          R15 R16 1 [1]
      127 SETTABLEKS                       R15 R14 K31 ["backends"]
      129 DUPTABLE                         R15 K39 [{["eventName"] = "SBT_AvatarAutoSetupCanceled", ["lastUpdated"], ["description"] = "Avatar auto setup canceled.", ["links"] = "https://grafana.rbx.com/d/ae0dljzicfs3kb?from=now-10d", ["backends"]}]
      130 NEWTABLE                         R16 0 3
      132 LOADN                            R17 2025
      133 LOADN                            R18 2
      134 LOADN                            R19 13
      135 SETLIST                          R16 R17 3 [1]
      137 SETTABLEKS                       R16 R15 K26 ["lastUpdated"]
      139 NEWTABLE                         R16 0 1
      141 LOADK                            R17 K33 ["RobloxTelemetryCounter"]
      142 SETLIST                          R16 R17 1 [1]
      144 SETTABLEKS                       R16 R15 K31 ["backends"]
      146 DUPTABLE                         R16 K42 [{["eventName"] = "SBT_AvatarPreviewerItemEquipped", ["lastUpdated"], ["description"] = "Avatar previewer equipped an avatar item for testing.", ["links"] = "https://grafana.rbx.com/d/ae0dljzicfs3kb?from=now-10d", ["backends"]}]
      147 NEWTABLE                         R17 0 3
      149 LOADN                            R18 2024
      150 LOADN                            R19 11
      151 LOADN                            R20 21
      152 SETLIST                          R17 R18 3 [1]
      154 SETTABLEKS                       R17 R16 K26 ["lastUpdated"]
      156 NEWTABLE                         R17 0 1
      158 LOADK                            R18 K33 ["RobloxTelemetryCounter"]
      159 SETLIST                          R17 R18 1 [1]
      161 SETTABLEKS                       R17 R16 K31 ["backends"]
      163 DUPTABLE                         R17 K45 [{["eventName"] = "SBT_AvatarPreviewerPublished", ["lastUpdated"], ["description"] = "Avatar previewer published an asset to the marketplace.", ["links"] = "https://grafana.rbx.com/d/ae0dljzicfs3kb?from=now-10d", ["backends"]}]
      164 NEWTABLE                         R18 0 3
      166 LOADN                            R19 2024
      167 LOADN                            R20 11
      168 LOADN                            R21 21
      169 SETLIST                          R18 R19 3 [1]
      171 SETTABLEKS                       R18 R17 K26 ["lastUpdated"]
      173 NEWTABLE                         R18 0 1
      175 LOADK                            R19 K33 ["RobloxTelemetryCounter"]
      176 SETLIST                          R18 R19 1 [1]
      178 SETTABLEKS                       R18 R17 K31 ["backends"]
      180 DUPTABLE                         R18 K49 [{["eventName"] = "MKTUJ_LookComposerGetItemsError", ["lastUpdated"], ["description"] = "getMarketplaceItems returned >= 1 error.", ["links"] = "", ["backends"]}]
      181 NEWTABLE                         R19 0 3
      183 LOADN                            R20 2026
      184 LOADN                            R21 3
      185 LOADN                            R22 10
      186 SETLIST                          R19 R20 3 [1]
      188 SETTABLEKS                       R19 R18 K26 ["lastUpdated"]
      190 NEWTABLE                         R19 0 1
      192 LOADK                            R20 K33 ["RobloxTelemetryCounter"]
      193 SETLIST                          R19 R20 1 [1]
      195 SETTABLEKS                       R19 R18 K31 ["backends"]
      197 DUPTABLE                         R19 K52 [{["eventName"] = "MKTUJ_LookComposerItemsAddedToPlugin", ["lastUpdated"], ["description"] = "Marketplace items imported into auto setup plugin.", ["links"] = "", ["backends"]}]
      198 NEWTABLE                         R20 0 3
      200 LOADN                            R21 2026
      201 LOADN                            R22 3
      202 LOADN                            R23 10
      203 SETLIST                          R20 R21 3 [1]
      205 SETTABLEKS                       R20 R19 K26 ["lastUpdated"]
      207 NEWTABLE                         R20 0 1
      209 LOADK                            R21 K33 ["RobloxTelemetryCounter"]
      210 SETLIST                          R20 R21 1 [1]
      212 SETTABLEKS                       R20 R19 K31 ["backends"]
      214 DUPTABLE                         R20 K55 [{["eventName"] = "MKTUJ_LookComposerFeatureAccessFailure", ["lastUpdated"], ["description"] = "Marketplace look feature access failure.", ["links"] = "", ["backends"]}]
      215 NEWTABLE                         R21 0 3
      217 LOADN                            R22 2026
      218 LOADN                            R23 3
      219 LOADN                            R24 10
      220 SETLIST                          R21 R22 3 [1]
      222 SETTABLEKS                       R21 R20 K26 ["lastUpdated"]
      224 NEWTABLE                         R21 0 1
      226 LOADK                            R22 K33 ["RobloxTelemetryCounter"]
      227 SETLIST                          R21 R22 1 [1]
      229 SETTABLEKS                       R21 R20 K31 ["backends"]
      231 DUPTABLE                         R21 K58 [{["eventName"] = "MKTUJ_LookComposerManageableGroupsFailure", ["lastUpdated"], ["description"] = "Marketplace manageable groups failure.", ["links"] = "", ["backends"]}]
      232 NEWTABLE                         R22 0 3
      234 LOADN                            R23 2026
      235 LOADN                            R24 3
      236 LOADN                            R25 10
      237 SETLIST                          R22 R23 3 [1]
      239 SETTABLEKS                       R22 R21 K26 ["lastUpdated"]
      241 NEWTABLE                         R22 0 1
      243 LOADK                            R23 K33 ["RobloxTelemetryCounter"]
      244 SETLIST                          R22 R23 1 [1]
      246 SETTABLEKS                       R22 R21 K31 ["backends"]
      248 DUPTABLE                         R22 K61 [{["eventName"] = "MKTUJ_LookComposerPreviewSuccess", ["lastUpdated"], ["description"] = "Marketplace look composer dialog preview success.", ["links"] = "", ["backends"]}]
      249 NEWTABLE                         R23 0 3
      251 LOADN                            R24 2026
      252 LOADN                            R25 3
      253 LOADN                            R26 10
      254 SETLIST                          R23 R24 3 [1]
      256 SETTABLEKS                       R23 R22 K26 ["lastUpdated"]
      258 NEWTABLE                         R23 0 1
      260 LOADK                            R24 K33 ["RobloxTelemetryCounter"]
      261 SETLIST                          R23 R24 1 [1]
      263 SETTABLEKS                       R23 R22 K31 ["backends"]
      265 DUPTABLE                         R23 K64 [{["eventName"] = "MKTUJ_LookComposerValidationSuccess", ["lastUpdated"], ["description"] = "Marketplace look composer dialog validation success.", ["links"] = "", ["backends"]}]
      266 NEWTABLE                         R24 0 3
      268 LOADN                            R25 2026
      269 LOADN                            R26 3
      270 LOADN                            R27 10
      271 SETLIST                          R24 R25 3 [1]
      273 SETTABLEKS                       R24 R23 K26 ["lastUpdated"]
      275 NEWTABLE                         R24 0 1
      277 LOADK                            R25 K33 ["RobloxTelemetryCounter"]
      278 SETLIST                          R24 R25 1 [1]
      280 SETTABLEKS                       R24 R23 K31 ["backends"]
      282 DUPTABLE                         R24 K67 [{["eventName"] = "MKTUJ_LookComposerCreationSuccess", ["lastUpdated"], ["description"] = "Marketplace look composer dialog creation success.", ["links"] = "", ["backends"]}]
      283 NEWTABLE                         R25 0 3
      285 LOADN                            R26 2026
      286 LOADN                            R27 3
      287 LOADN                            R28 10
      288 SETLIST                          R25 R26 3 [1]
      290 SETTABLEKS                       R25 R24 K26 ["lastUpdated"]
      292 NEWTABLE                         R25 0 1
      294 LOADK                            R26 K33 ["RobloxTelemetryCounter"]
      295 SETLIST                          R25 R26 1 [1]
      297 SETTABLEKS                       R25 R24 K31 ["backends"]
      299 DUPTABLE                         R25 K70 [{["eventName"] = "MKTUJ_LookComposerPreviewError", ["lastUpdated"], ["description"] = "Marketplace look composer dialog preview error.", ["links"] = "", ["backends"]}]
      300 NEWTABLE                         R26 0 3
      302 LOADN                            R27 2026
      303 LOADN                            R28 3
      304 LOADN                            R29 10
      305 SETLIST                          R26 R27 3 [1]
      307 SETTABLEKS                       R26 R25 K26 ["lastUpdated"]
      309 NEWTABLE                         R26 0 1
      311 LOADK                            R27 K33 ["RobloxTelemetryCounter"]
      312 SETLIST                          R26 R27 1 [1]
      314 SETTABLEKS                       R26 R25 K31 ["backends"]
      316 DUPTABLE                         R26 K73 [{["eventName"] = "MKTUJ_LookComposerValidationError", ["lastUpdated"], ["description"] = "Marketplace look composer dialog validation error.", ["links"] = "", ["backends"]}]
      317 NEWTABLE                         R27 0 3
      319 LOADN                            R28 2026
      320 LOADN                            R29 3
      321 LOADN                            R30 10
      322 SETLIST                          R27 R28 3 [1]
      324 SETTABLEKS                       R27 R26 K26 ["lastUpdated"]
      326 NEWTABLE                         R27 0 1
      328 LOADK                            R28 K33 ["RobloxTelemetryCounter"]
      329 SETLIST                          R27 R28 1 [1]
      331 SETTABLEKS                       R27 R26 K31 ["backends"]
      333 DUPTABLE                         R27 K76 [{["eventName"] = "MKTUJ_LookComposerCreationError", ["lastUpdated"], ["description"] = "Marketplace look composer dialog creation error.", ["links"] = "", ["backends"]}]
      334 NEWTABLE                         R28 0 3
      336 LOADN                            R29 2026
      337 LOADN                            R30 3
      338 LOADN                            R31 10
      339 SETLIST                          R28 R29 3 [1]
      341 SETTABLEKS                       R28 R27 K26 ["lastUpdated"]
      343 NEWTABLE                         R28 0 1
      345 LOADK                            R29 K33 ["RobloxTelemetryCounter"]
      346 SETLIST                          R28 R29 1 [1]
      348 SETTABLEKS                       R28 R27 K31 ["backends"]
      350 DUPTABLE                         R28 K79 [{["eventName"] = "MKTUJ_LookComposerCreatorHubLink", ["lastUpdated"], ["description"] = "Marketplace look creator hub link opened.", ["links"] = "", ["backends"]}]
      351 NEWTABLE                         R29 0 3
      353 LOADN                            R30 2026
      354 LOADN                            R31 3
      355 LOADN                            R32 10
      356 SETLIST                          R29 R30 3 [1]
      358 SETTABLEKS                       R29 R28 K26 ["lastUpdated"]
      360 NEWTABLE                         R29 0 1
      362 LOADK                            R30 K33 ["RobloxTelemetryCounter"]
      363 SETLIST                          R29 R30 1 [1]
      365 SETTABLEKS                       R29 R28 K31 ["backends"]
      367 DUPCLOSURE                       R29 K80 [PROTO_1]
      368 DUPCLOSURE                       R30 K81 [PROTO_50]
      369 CAPTURE                          VAL R4
      370 CAPTURE                          VAL R6
      371 CAPTURE                          VAL R3
      372 CAPTURE                          VAL R14
      373 CAPTURE                          VAL R7
      374 CAPTURE                          VAL R12
      375 CAPTURE                          VAL R15
      376 CAPTURE                          VAL R13
      377 CAPTURE                          VAL R8
      378 CAPTURE                          VAL R29
      379 CAPTURE                          VAL R16
      380 CAPTURE                          VAL R17
      381 CAPTURE                          VAL R2
      382 CAPTURE                          VAL R9
      383 CAPTURE                          VAL R1
      384 CAPTURE                          VAL R10
      385 CAPTURE                          VAL R18
      386 CAPTURE                          VAL R19
      387 CAPTURE                          VAL R20
      388 CAPTURE                          VAL R21
      389 CAPTURE                          VAL R22
      390 CAPTURE                          VAL R23
      391 CAPTURE                          VAL R24
      392 CAPTURE                          VAL R25
      393 CAPTURE                          VAL R26
      394 CAPTURE                          VAL R27
      395 CAPTURE                          VAL R28
      396 RETURN                           R30 1
