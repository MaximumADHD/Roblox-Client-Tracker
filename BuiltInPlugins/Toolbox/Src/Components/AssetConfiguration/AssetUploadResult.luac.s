PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["clearChange"]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["OVERRIDE_ASSET_ID"]
        8 CALL                             R1 1 0
        9 GETTABLEKS                       R1 R0 K3 ["goToNextScreen"]
       11 CALL                             R1 0 0
       12 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["onClose"]
        5 CALL                             R1 0 0
        6 GETIMPORT                        R1 K3 [game]
        8 LOADK                            R3 K4 ["StudioAssetService"]
        9 NAMECALL                         R1 R1 K5 ["GetService"]
       11 CALL                             R1 2 1
       12 LOADB                            R3 0
       13 NAMECALL                         R1 R1 K6 ["FireOnUGCSubmitCompleted"]
       15 CALL                             R1 2 0
       16 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+6]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["constructCreatorDashboardConfigAvatarAssetUrl"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 JUMP                             ; [+1]
        8 LOADNIL                          R1
        9 JUMPIFNOT                        R1 ; [+7]
       10 JUMPIFEQKS                       R1 K1 [""] ; [+6]
       12 GETUPVAL                         R2 1
       13 MOVE                             R4 R1
       14 NAMECALL                         R2 R2 K2 ["OpenBrowserWindow"]
       16 CALL                             R2 2 0
       17 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["constructCreatorDashboardAvatarAssetUrl"]
        5 CALL                             R0 0 1
        6 JUMP                             ; [+1]
        7 LOADNIL                          R0
        8 JUMPIFNOT                        R0 ; [+7]
        9 JUMPIFEQKS                       R0 K1 [""] ; [+6]
       11 GETUPVAL                         R1 1
       12 MOVE                             R3 R0
       13 NAMECALL                         R1 R1 K2 ["OpenBrowserWindow"]
       15 CALL                             R1 2 0
       16 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["constructCreatorDashboardCreationsPageUrl"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+7]
        5 JUMPIFEQKS                       R0 K1 [""] ; [+6]
        7 GETUPVAL                         R1 1
        8 MOVE                             R3 R0
        9 NAMECALL                         R1 R1 K2 ["OpenBrowserWindow"]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+6]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["constructCreatorDashboardBundleConfigureUrl"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 JUMP                             ; [+1]
        8 LOADNIL                          R1
        9 JUMPIFNOT                        R1 ; [+7]
       10 JUMPIFEQKS                       R1 K1 [""] ; [+6]
       12 GETUPVAL                         R2 1
       13 MOVE                             R4 R1
       14 NAMECALL                         R2 R2 K2 ["OpenBrowserWindow"]
       16 CALL                             R2 2 0
       17 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_7:
        0 DUPTABLE                         R2 K3 [{[1] = True, ["showWarning"]}]
        1 GETUPVAL                         R4 0
        2 CALL                             R4 0 1
        3 JUMPIFNOT                        R4 ; [+2]
        4 LOADB                            R3 0
        5 JUMP                             ; [+1]
        6 LOADNIL                          R3
        7 SETTABLEKS                       R3 R2 K2 ["showWarning"]
        9 SETTABLEKS                       R2 R0 K4 ["state"]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U1
       14 SETTABLEKS                       R2 R0 K5 ["goToNextScreen"]
       16 NEWCLOSURE                       R2 P1
       17 CAPTURE                          VAL R0
       18 SETTABLEKS                       R2 R0 K6 ["onClose"]
       20 GETUPVAL                         R2 2
       21 JUMPIFNOT                        R2 ; [+6]
       22 DUPCLOSURE                       R2 K7 [PROTO_2]
       23 CAPTURE                          UPVAL U3
       24 CAPTURE                          UPVAL U4
       25 SETTABLEKS                       R2 R0 K8 ["openCreatorDashboard"]
       27 JUMP                             ; [+5]
       28 DUPCLOSURE                       R2 K9 [PROTO_3]
       29 CAPTURE                          UPVAL U3
       30 CAPTURE                          UPVAL U4
       31 SETTABLEKS                       R2 R0 K8 ["openCreatorDashboard"]
       33 DUPCLOSURE                       R2 K10 [PROTO_4]
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          UPVAL U4
       36 SETTABLEKS                       R2 R0 K11 ["openCreatorDashboardCreationsPage"]
       38 GETUPVAL                         R2 5
       39 JUMPIFNOT                        R2 ; [+5]
       40 DUPCLOSURE                       R2 K12 [PROTO_5]
       41 CAPTURE                          UPVAL U3
       42 CAPTURE                          UPVAL U4
       43 SETTABLEKS                       R2 R0 K13 ["openCreatorDashboardBundle"]
       45 GETUPVAL                         R2 0
       46 CALL                             R2 0 1
       47 JUMPIFNOT                        R2 ; [+4]
       48 NEWCLOSURE                       R2 P6
       49 CAPTURE                          VAL R0
       50 SETTABLEKS                       R2 R0 K14 ["onWarningDialogClose"]
       52 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+18]
        3 GETTABLEKS                       R1 R0 K0 ["props"]
        5 GETTABLEKS                       R1 R1 K1 ["uploadSucceeded"]
        7 JUMPIFNOT                        R1 ; [+13]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K2 ["hasNonEmptyDependencyIssues"]
       11 GETTABLEKS                       R2 R0 K0 ["props"]
       13 GETTABLEKS                       R2 R2 K3 ["nonBlockingDependencyIssues"]
       15 CALL                             R1 1 1
       16 JUMPIFNOT                        R1 ; [+4]
       17 DUPTABLE                         R3 K6 [{["showWarning"] = True}]
       18 NAMECALL                         R1 R0 K7 ["setState"]
       20 CALL                             R1 2 0
       21 GETTABLEKS                       R1 R0 K0 ["props"]
       23 GETTABLEKS                       R1 R1 K1 ["uploadSucceeded"]
       25 JUMPIFNOT                        R1 ; [+40]
       26 GETTABLEKS                       R1 R0 K0 ["props"]
       28 GETTABLEKS                       R2 R1 K8 ["animationPackType"]
       30 JUMPIFNOT                        R2 ; [+35]
       31 GETTABLEKS                       R3 R1 K9 ["assetId"]
       33 JUMPIFNOT                        R3 ; [+32]
       34 GETTABLEKS                       R3 R1 K10 ["animationSectionValid"]
       36 JUMPIFEQKB                       R3 FALSE ; [+29]
       38 JUMPIFNOTEQKS                    R2 K11 ["EmoteAnimation"] ; [+11]
       40 GETUPVAL                         R3 2
       41 GETTABLEKS                       R3 R3 K12 ["createEmoteAnimationInstanceInWorkspace"]
       43 GETTABLEKS                       R5 R1 K13 ["assetName"]
       45 OR                               R4 R5 R2
       46 GETTABLEKS                       R5 R1 K9 ["assetId"]
       48 CALL                             R3 2 0
       49 RETURN                           R0 0
       50 GETTABLEKS                       R3 R1 K14 ["animationPackSubName"]
       52 JUMPIFNOT                        R3 ; [+13]
       53 GETUPVAL                         R3 2
       54 GETTABLEKS                       R3 R3 K15 ["createAnimationInstanceInWorkspace"]
       56 MOVE                             R4 R2
       57 GETTABLEKS                       R5 R1 K14 ["animationPackSubName"]
       59 GETTABLEKS                       R6 R1 K9 ["assetId"]
       61 GETTABLEKS                       R7 R1 K16 ["animationPackWeight"]
       63 GETTABLEKS                       R8 R1 K17 ["animationPackParentModelName"]
       65 CALL                             R3 5 0
       66 RETURN                           R0 0

PROTO_9:
        0 LOADNIL                          R3
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K0 ["FLOW_TYPE"]
        4 GETTABLEKS                       R4 R4 K1 ["UPLOAD_FLOW"]
        6 JUMPIFNOTEQ                      R0 R4 ; [+46]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K2 ["isCatalogAsset"]
       11 MOVE                             R5 R2
       12 CALL                             R4 1 1
       13 JUMPIFNOT                        R4 ; [+7]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K3 ["BaseUrl"]
       17 LOADK                            R5 K4 ["catalog/"]
       18 MOVE                             R6 R1
       19 CONCAT                           R3 R4 R6
       20 RETURN                           R3 1
       21 GETUPVAL                         R4 3
       22 GETTABLEKS                       R4 R4 K5 ["constructCreatorStoreUrl"]
       24 CALL                             R4 0 1
       25 JUMPIFNOT                        R4 ; [+12]
       26 GETIMPORT                        R5 K8 [string.format]
       28 LOADK                            R6 K9 ["%sasset/%s"]
       29 MOVE                             R7 R4
       30 GETUPVAL                         R8 4
       31 MOVE                             R10 R1
       32 NAMECALL                         R8 R8 K10 ["urlEncode"]
       34 CALL                             R8 2 -1
       35 CALL                             R5 -1 1
       36 MOVE                             R3 R5
       37 RETURN                           R3 1
       38 GETUPVAL                         R5 2
       39 GETTABLEKS                       R5 R5 K3 ["BaseUrl"]
       41 GETIMPORT                        R6 K8 [string.format]
       43 LOADK                            R7 K11 ["%slibrary/%s/"]
       44 MOVE                             R8 R5
       45 GETUPVAL                         R9 4
       46 MOVE                             R11 R1
       47 NAMECALL                         R9 R9 K10 ["urlEncode"]
       49 CALL                             R9 2 -1
       50 CALL                             R6 -1 1
       51 MOVE                             R3 R6
       52 RETURN                           R3 1
       53 GETUPVAL                         R4 1
       54 GETTABLEKS                       R4 R4 K2 ["isCatalogAsset"]
       56 MOVE                             R5 R2
       57 CALL                             R4 1 1
       58 JUMPIFNOT                        R4 ; [+7]
       59 GETUPVAL                         R4 2
       60 GETTABLEKS                       R4 R4 K3 ["BaseUrl"]
       62 LOADK                            R5 K4 ["catalog/"]
       63 MOVE                             R6 R1
       64 CONCAT                           R3 R4 R6
       65 RETURN                           R3 1
       66 GETUPVAL                         R4 3
       67 GETTABLEKS                       R4 R4 K5 ["constructCreatorStoreUrl"]
       69 CALL                             R4 0 1
       70 JUMPIFNOT                        R4 ; [+12]
       71 GETIMPORT                        R5 K8 [string.format]
       73 LOADK                            R6 K9 ["%sasset/%s"]
       74 MOVE                             R7 R4
       75 GETUPVAL                         R8 4
       76 MOVE                             R10 R1
       77 NAMECALL                         R8 R8 K10 ["urlEncode"]
       79 CALL                             R8 2 -1
       80 CALL                             R5 -1 1
       81 MOVE                             R3 R5
       82 RETURN                           R3 1
       83 GETUPVAL                         R5 2
       84 GETTABLEKS                       R5 R5 K3 ["BaseUrl"]
       86 GETIMPORT                        R6 K8 [string.format]
       88 LOADK                            R7 K11 ["%slibrary/%s/"]
       89 MOVE                             R8 R5
       90 GETUPVAL                         R9 4
       91 MOVE                             R11 R1
       92 NAMECALL                         R9 R9 K10 ["urlEncode"]
       94 CALL                             R9 2 -1
       95 CALL                             R6 -1 1
       96 MOVE                             R3 R6
       97 RETURN                           R3 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["openCreatorDashboardBundle"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["assetId"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["openCreatorDashboard"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["networkError"]
        6 GETTABLEKS                       R5 R1 K3 ["screenFlowType"]
        8 GETUPVAL                         R6 0
        9 GETTABLEKS                       R6 R6 K4 ["FLOW_TYPE"]
       11 GETTABLEKS                       R6 R6 K5 ["UPLOAD_FLOW"]
       13 JUMPIFEQ                         R5 R6 ; [+2]
       15 LOADB                            R4 0 +1
       16 LOADB                            R4 1
       17 MOVE                             R5 R4
       18 JUMPIFNOT                        R5 ; [+6]
       19 GETUPVAL                         R5 1
       20 GETTABLEKS                       R5 R5 K6 ["isCatalogAsset"]
       22 GETTABLEKS                       R6 R1 K7 ["assetTypeEnum"]
       24 CALL                             R5 1 1
       25 GETUPVAL                         R6 2
       26 CALL                             R6 0 1
       27 JUMPIFNOT                        R6 ; [+13]
       28 GETUPVAL                         R6 3
       29 GETTABLEKS                       R8 R1 K8 ["currentTab"]
       31 NAMECALL                         R6 R6 K9 ["isOverride"]
       33 CALL                             R6 2 1
       34 JUMPIFNOT                        R6 ; [+6]
       35 GETUPVAL                         R6 1
       36 GETTABLEKS                       R6 R6 K10 ["isAvatarItemUpdateSupported"]
       38 GETTABLEKS                       R7 R1 K7 ["assetTypeEnum"]
       40 CALL                             R6 1 1
       41 GETUPVAL                         R7 1
       42 GETTABLEKS                       R7 R7 K11 ["getPreviewType"]
       44 GETTABLEKS                       R8 R1 K7 ["assetTypeEnum"]
       46 GETTABLEKS                       R9 R1 K12 ["instances"]
       48 CALL                             R7 2 1
       49 GETTABLEKS                       R9 R1 K13 ["animationPackType"]
       51 JUMPIFEQKNIL                     R9 ; [+8]
       53 GETUPVAL                         R8 4
       54 GETTABLEKS                       R8 R8 K14 ["getAvatarAnimationPartThumbnailUri"]
       56 GETTABLEKS                       R9 R1 K13 ["animationPackType"]
       58 CALL                             R8 1 1
       59 JUMP                             ; [+1]
       60 LOADNIL                          R8
       61 LOADB                            R9 0
       62 GETUPVAL                         R10 5
       63 GETTABLEKS                       R10 R10 K15 ["ModelPreview"]
       65 JUMPIFNOTEQ                      R7 R10 ; [+5]
       67 JUMPIFEQKNIL                     R8 ; [+2]
       69 LOADB                            R9 0 +1
       70 LOADB                            R9 1
       71 LOADB                            R10 1
       72 GETUPVAL                         R11 5
       73 GETTABLEKS                       R11 R11 K16 ["Thumbnail"]
       75 JUMPIFEQ                         R7 R11 ; [+11]
       77 LOADB                            R10 1
       78 GETUPVAL                         R11 5
       79 GETTABLEKS                       R11 R11 K17 ["ImagePicker"]
       81 JUMPIFEQ                         R7 R11 ; [+5]
       83 JUMPIFNOTEQKNIL                  R8 ; [+2]
       85 LOADB                            R10 0 +1
       86 LOADB                            R10 1
       87 GETTABLEKS                       R11 R1 K18 ["uploadSucceeded"]
       89 NOT                              R12 R11
       90 GETUPVAL                         R13 1
       91 GETTABLEKS                       R13 R13 K6 ["isCatalogAsset"]
       93 GETTABLEKS                       R14 R1 K7 ["assetTypeEnum"]
       95 CALL                             R13 1 1
       96 AND                              R14 R11 R13
       97 JUMPIF                           R11 ; [+2]
       98 MOVE                             R15 R13
       99 JUMPIF                           R15 ; [+1]
      100 NOT                              R15 R13
      101 LOADB                            R16 1
      102 LOADNIL                          R17
      103 GETTABLEKS                       R18 R1 K19 ["hasSubsequent"]
      105 JUMPIFNOT                        R18 ; [+4]
      106 LOADB                            R14 0
      107 LOADB                            R16 0
      108 LOADB                            R15 0
      109 LOADB                            R17 1
      110 GETUPVAL                         R18 1
      111 GETTABLEKS                       R18 R18 K6 ["isCatalogAsset"]
      113 GETTABLEKS                       R19 R1 K7 ["assetTypeEnum"]
      115 CALL                             R18 1 1
      116 JUMPIF                           R18 ; [+6]
      117 GETUPVAL                         R18 1
      118 GETTABLEKS                       R18 R18 K20 ["isUGCBundleType"]
      120 GETTABLEKS                       R19 R1 K7 ["assetTypeEnum"]
      122 CALL                             R18 1 1
      123 LOADNIL                          R19
      124 JUMPIF                           R18 ; [+13]
      125 GETTABLEKS                       R20 R1 K18 ["uploadSucceeded"]
      127 JUMPIFNOT                        R20 ; [+10]
      128 GETUPVAL                         R20 6
      129 GETTABLEKS                       R21 R1 K3 ["screenFlowType"]
      131 GETTABLEKS                       R23 R1 K22 ["assetId"]
      133 ORK                              R22 R23 K21 [0]
      134 GETTABLEKS                       R23 R1 K7 ["assetTypeEnum"]
      136 CALL                             R20 3 1
      137 MOVE                             R19 R20
      138 GETUPVAL                         R20 7
      139 GETTABLEKS                       R20 R20 K23 ["constructCreatorStoreConfigurationUrl"]
      141 GETTABLEKS                       R22 R1 K22 ["assetId"]
      143 ORK                              R21 R22 K21 [0]
      144 CALL                             R20 1 1
      145 GETUPVAL                         R21 1
      146 GETTABLEKS                       R21 R21 K24 ["isCreatorStoreAssetNotIncludingAnimation"]
      148 GETTABLEKS                       R22 R1 K7 ["assetTypeEnum"]
      150 CALL                             R21 1 1
      151 JUMPIFNOT                        R21 ; [+1]
      152 NOT                              R21 R18
      153 GETTABLEKS                       R23 R1 K7 ["assetTypeEnum"]
      155 GETIMPORT                        R24 K28 [Enum.AssetType.EmoteAnimation]
      157 JUMPIFNOTEQ                      R23 R24 ; [+3]
      159 LOADN                            R22 150
      160 JUMP                             ; [+1]
      161 LOADN                            R22 186
      162 GETTABLEKS                       R23 R1 K29 ["updateOriginalAssetId"]
      164 MOVE                             R24 R6
      165 JUMPIFNOT                        R24 ; [+9]
      166 MOVE                             R24 R11
      167 JUMPIFNOT                        R24 ; [+7]
      168 LOADB                            R24 0
      169 JUMPIFEQKNIL                     R23 ; [+5]
      171 JUMPIFNOTEQKN                    R23 K21 [0] ; [+2]
      173 LOADB                            R24 0 +1
      174 LOADB                            R24 1
      175 JUMPIFNOT                        R24 ; [+2]
      176 MOVE                             R25 R23
      177 JUMP                             ; [+2]
      178 GETTABLEKS                       R25 R1 K22 ["assetId"]
      180 GETUPVAL                         R26 8
      181 GETTABLEKS                       R26 R26 K30 ["createElement"]
      183 LOADK                            R27 K31 ["Frame"]
      184 DUPTABLE                         R28 K37 [{["AutomaticSize"], ["BackgroundColor3"], ["BackgroundTransparency"] = 0, ["BorderSizePixel"] = 0, ["Size"]}]
      185 GETIMPORT                        R29 K39 [Enum.AutomaticSize.Y]
      187 SETTABLEKS                       R29 R28 K32 ["AutomaticSize"]
      189 GETTABLEKS                       R29 R2 K40 ["uploadResult"]
      191 GETTABLEKS                       R29 R29 K41 ["background"]
      193 SETTABLEKS                       R29 R28 K33 ["BackgroundColor3"]
      195 GETTABLEKS                       R29 R1 K36 ["Size"]
      197 SETTABLEKS                       R29 R28 K36 ["Size"]
      199 DUPTABLE                         R29 K50 [{"ModelPreview", "ThumbnailPreview", "CopyID", "OriginalCopyID", "NewCopyID", "LoadingResultSuccess", "LoadingResultFailure", "DependencyWarningDialog", "Footer"}]
      200 MOVE                             R30 R9
      201 JUMPIFNOT                        R30 ; [+46]
      202 GETUPVAL                         R30 8
      203 GETTABLEKS                       R30 R30 K30 ["createElement"]
      205 GETUPVAL                         R31 9
      206 DUPTABLE                         R32 K59 [{["title"], ["titleHeight"] = 24, ["titlePadding"] = 12, ["Position"], ["Size"], ["AssetType"], ["UploadSucceeded"], ["CameraPreset"]}]
      207 GETTABLEKS                       R34 R1 K61 ["assetName"]
      209 ORK                              R33 R34 K60 []
      210 SETTABLEKS                       R33 R32 K51 ["title"]
      212 GETIMPORT                        R33 K64 [UDim2.new]
      214 LOADK                            R34 K65 [0.5]
      215 LOADN                            R35 -75
      216 LOADN                            R36 0
      217 LOADN                            R37 48
      218 CALL                             R33 4 1
      219 SETTABLEKS                       R33 R32 K56 ["Position"]
      221 GETIMPORT                        R33 K64 [UDim2.new]
      223 LOADN                            R34 0
      224 LOADN                            R35 150
      225 LOADN                            R36 0
      226 MOVE                             R37 R22
      227 CALL                             R33 4 1
      228 SETTABLEKS                       R33 R32 K36 ["Size"]
      230 GETTABLEKS                       R33 R1 K7 ["assetTypeEnum"]
      232 SETTABLEKS                       R33 R32 K26 ["AssetType"]
      234 GETTABLEKS                       R33 R1 K18 ["uploadSucceeded"]
      236 SETTABLEKS                       R33 R32 K57 ["UploadSucceeded"]
      238 GETUPVAL                         R34 10
      239 CALL                             R34 0 1
      240 JUMPIFNOT                        R34 ; [+3]
      241 GETTABLEKS                       R33 R1 K66 ["thumbnailCameraPreset"]
      243 JUMP                             ; [+1]
      244 LOADNIL                          R33
      245 SETTABLEKS                       R33 R32 K58 ["CameraPreset"]
      247 CALL                             R30 2 1
      248 SETTABLEKS                       R30 R29 K15 ["ModelPreview"]
      250 MOVE                             R30 R10
      251 JUMPIFNOT                        R30 ; [+44]
      252 GETUPVAL                         R30 8
      253 GETTABLEKS                       R30 R30 K30 ["createElement"]
      255 LOADK                            R31 K67 ["ImageLabel"]
      256 DUPTABLE                         R32 K71 [{["Position"], ["Size"], ["Image"], ["ScaleType"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      257 GETIMPORT                        R33 K64 [UDim2.new]
      259 LOADK                            R34 K65 [0.5]
      260 LOADN                            R35 -75
      261 LOADN                            R36 0
      262 LOADN                            R37 48
      263 CALL                             R33 4 1
      264 SETTABLEKS                       R33 R32 K56 ["Position"]
      266 GETIMPORT                        R33 K64 [UDim2.new]
      268 LOADN                            R34 0
      269 LOADN                            R35 150
      270 LOADN                            R36 0
      271 LOADN                            R37 150
      272 CALL                             R33 4 1
      273 SETTABLEKS                       R33 R32 K36 ["Size"]
      275 MOVE                             R33 R8
      276 JUMPIF                           R33 ; [+8]
      277 GETUPVAL                         R33 1
      278 GETTABLEKS                       R33 R33 K72 ["getResultThumbnail"]
      280 GETTABLEKS                       R34 R1 K22 ["assetId"]
      282 GETTABLEKS                       R35 R1 K73 ["iconFile"]
      284 CALL                             R33 2 1
      285 SETTABLEKS                       R33 R32 K68 ["Image"]
      287 JUMPIFEQKNIL                     R8 ; [+4]
      289 GETIMPORT                        R33 K75 [Enum.ScaleType.Fit]
      291 JUMP                             ; [+1]
      292 LOADNIL                          R33
      293 SETTABLEKS                       R33 R32 K69 ["ScaleType"]
      295 CALL                             R30 2 1
      296 SETTABLEKS                       R30 R29 K42 ["ThumbnailPreview"]
      298 MOVE                             R30 R11
      299 JUMPIFNOT                        R30 ; [+12]
      300 NOT                              R30 R24
      301 JUMPIFNOT                        R30 ; [+10]
      302 GETUPVAL                         R30 8
      303 GETTABLEKS                       R30 R30 K30 ["createElement"]
      305 GETUPVAL                         R31 11
      306 DUPTABLE                         R32 K79 [{["YPos"] = 240, ["AssetId"]}]
      307 GETTABLEKS                       R33 R1 K22 ["assetId"]
      309 SETTABLEKS                       R33 R32 K78 ["AssetId"]
      311 CALL                             R30 2 1
      312 SETTABLEKS                       R30 R29 K43 ["CopyID"]
      314 MOVE                             R30 R24
      315 JUMPIFNOT                        R30 ; [+17]
      316 GETUPVAL                         R30 8
      317 GETTABLEKS                       R30 R30 K30 ["createElement"]
      319 GETUPVAL                         R31 11
      320 DUPTABLE                         R32 K81 [{["YPos"] = 240, ["AssetId"], ["Label"]}]
      321 SETTABLEKS                       R23 R32 K78 ["AssetId"]
      323 GETTABLEKS                       R33 R1 K82 ["Localization"]
      325 LOADK                            R35 K83 ["AssetUploadResult"]
      326 LOADK                            R36 K84 ["UpdateOriginalIdLabel"]
      327 NAMECALL                         R33 R33 K85 ["getText"]
      329 CALL                             R33 3 1
      330 SETTABLEKS                       R33 R32 K80 ["Label"]
      332 CALL                             R30 2 1
      333 SETTABLEKS                       R30 R29 K44 ["OriginalCopyID"]
      335 MOVE                             R30 R24
      336 JUMPIFNOT                        R30 ; [+19]
      337 GETUPVAL                         R30 8
      338 GETTABLEKS                       R30 R30 K30 ["createElement"]
      340 GETUPVAL                         R31 11
      341 DUPTABLE                         R32 K87 [{["YPos"] = 268, ["AssetId"], ["Label"]}]
      342 GETTABLEKS                       R33 R1 K22 ["assetId"]
      344 SETTABLEKS                       R33 R32 K78 ["AssetId"]
      346 GETTABLEKS                       R33 R1 K82 ["Localization"]
      348 LOADK                            R35 K83 ["AssetUploadResult"]
      349 LOADK                            R36 K88 ["UpdateRefIdLabel"]
      350 NAMECALL                         R33 R33 K85 ["getText"]
      352 CALL                             R33 3 1
      353 SETTABLEKS                       R33 R32 K80 ["Label"]
      355 CALL                             R30 2 1
      356 SETTABLEKS                       R30 R29 K45 ["NewCopyID"]
      358 MOVE                             R30 R11
      359 JUMPIFNOT                        R30 ; [+71]
      360 GETUPVAL                         R30 12
      361 GETTABLEKS                       R30 R30 K30 ["createElement"]
      363 GETUPVAL                         R31 13
      364 DUPTABLE                         R32 K98 [{"displayCreatorDashboardMessage", "onDashboardLinkClicked", "Text", "showCreatorStoreConfigurationLink", "showModeration", "moderationMessageOverride", "creatorStoreConfigurationUrl", "url", "resultYPos", "Localization", "Stylizer"}]
      365 SETTABLEKS                       R18 R32 K89 ["displayCreatorDashboardMessage"]
      367 GETUPVAL                         R34 1
      368 GETTABLEKS                       R34 R34 K20 ["isUGCBundleType"]
      370 GETTABLEKS                       R35 R1 K7 ["assetTypeEnum"]
      372 CALL                             R34 1 1
      373 JUMPIFNOT                        R34 ; [+4]
      374 NEWCLOSURE                       R33 P0
      375 CAPTURE                          VAL R0
      376 CAPTURE                          VAL R1
      377 JUMP                             ; [+3]
      378 NEWCLOSURE                       R33 P1
      379 CAPTURE                          VAL R0
      380 CAPTURE                          VAL R25
      381 SETTABLEKS                       R33 R32 K90 ["onDashboardLinkClicked"]
      383 GETTABLEKS                       R33 R1 K82 ["Localization"]
      385 LOADK                            R35 K83 ["AssetUploadResult"]
      386 LOADK                            R36 K99 ["CreatorDashboardMessage"]
      387 DUPTABLE                         R37 K101 [{"creatorDashboardLink"}]
      388 GETUPVAL                         R38 14
      389 GETTABLEKS                       R38 R38 K102 ["CREATOR_DASHBOARD_LINK_PLACEHOLDER"]
      391 SETTABLEKS                       R38 R37 K100 ["creatorDashboardLink"]
      393 NAMECALL                         R33 R33 K85 ["getText"]
      395 CALL                             R33 4 1
      396 SETTABLEKS                       R33 R32 K91 ["Text"]
      398 SETTABLEKS                       R21 R32 K92 ["showCreatorStoreConfigurationLink"]
      400 SETTABLEKS                       R5 R32 K93 ["showModeration"]
      402 JUMPIFNOT                        R6 ; [+8]
      403 GETTABLEKS                       R33 R1 K82 ["Localization"]
      405 LOADK                            R35 K83 ["AssetUploadResult"]
      406 LOADK                            R36 K103 ["UpdateSubmittedMessage"]
      407 NAMECALL                         R33 R33 K85 ["getText"]
      409 CALL                             R33 3 1
      410 JUMPIF                           R33 ; [+1]
      411 LOADNIL                          R33
      412 SETTABLEKS                       R33 R32 K94 ["moderationMessageOverride"]
      414 SETTABLEKS                       R20 R32 K95 ["creatorStoreConfigurationUrl"]
      416 SETTABLEKS                       R19 R32 K96 ["url"]
      418 JUMPIFNOT                        R24 ; [+2]
      419 LOADN                            R33 300
      420 JUMP                             ; [+1]
      421 LOADNIL                          R33
      422 SETTABLEKS                       R33 R32 K97 ["resultYPos"]
      424 GETTABLEKS                       R33 R1 K82 ["Localization"]
      426 SETTABLEKS                       R33 R32 K82 ["Localization"]
      428 SETTABLEKS                       R2 R32 K1 ["Stylizer"]
      430 CALL                             R30 2 1
      431 SETTABLEKS                       R30 R29 K46 ["LoadingResultSuccess"]
      433 MOVE                             R30 R12
      434 JUMPIFNOT                        R30 ; [+18]
      435 GETUPVAL                         R30 12
      436 GETTABLEKS                       R30 R30 K30 ["createElement"]
      438 GETUPVAL                         R31 15
      439 DUPTABLE                         R32 K104 [{"Localization", "Stylizer", "networkError", "onDashboardLinkClicked"}]
      440 GETTABLEKS                       R33 R1 K82 ["Localization"]
      442 SETTABLEKS                       R33 R32 K82 ["Localization"]
      444 SETTABLEKS                       R2 R32 K1 ["Stylizer"]
      446 SETTABLEKS                       R3 R32 K2 ["networkError"]
      448 GETTABLEKS                       R33 R0 K105 ["openCreatorDashboardCreationsPage"]
      450 SETTABLEKS                       R33 R32 K90 ["onDashboardLinkClicked"]
      452 CALL                             R30 2 1
      453 SETTABLEKS                       R30 R29 K47 ["LoadingResultFailure"]
      455 GETUPVAL                         R31 16
      456 CALL                             R31 0 1
      457 JUMPIFNOT                        R31 ; [+20]
      458 GETTABLEKS                       R31 R0 K106 ["state"]
      460 GETTABLEKS                       R31 R31 K107 ["showWarning"]
      462 JUMPIFNOT                        R31 ; [+15]
      463 GETUPVAL                         R30 8
      464 GETTABLEKS                       R30 R30 K30 ["createElement"]
      466 GETUPVAL                         R31 17
      467 DUPTABLE                         R32 K110 [{"NonBlockingDependencyIssues", "OnClose"}]
      468 GETTABLEKS                       R33 R1 K111 ["nonBlockingDependencyIssues"]
      470 SETTABLEKS                       R33 R32 K108 ["NonBlockingDependencyIssues"]
      472 GETTABLEKS                       R33 R0 K112 ["onWarningDialogClose"]
      474 SETTABLEKS                       R33 R32 K109 ["OnClose"]
      476 CALL                             R30 2 1
      477 JUMP                             ; [+1]
      478 LOADNIL                          R30
      479 SETTABLEKS                       R30 R29 K48 ["DependencyWarningDialog"]
      481 GETUPVAL                         R30 12
      482 GETTABLEKS                       R30 R30 K30 ["createElement"]
      484 GETUPVAL                         R31 18
      485 DUPTABLE                         R32 K119 [{"Localization", "primaryButtonText", "onPrimaryButtonActivated", "showCloseLink", "showBackLink", "onGoToNextScreen", "onClose"}]
      486 GETTABLEKS                       R33 R1 K82 ["Localization"]
      488 SETTABLEKS                       R33 R32 K82 ["Localization"]
      490 JUMPIFNOT                        R14 ; [+8]
      491 GETTABLEKS                       R33 R1 K82 ["Localization"]
      493 LOADK                            R35 K83 ["AssetUploadResult"]
      494 LOADK                            R36 K120 ["SubmitAsDevelopmentItem"]
      495 NAMECALL                         R33 R33 K85 ["getText"]
      497 CALL                             R33 3 1
      498 JUMP                             ; [+19]
      499 JUMPIFNOT                        R17 ; [+8]
      500 GETTABLEKS                       R33 R1 K82 ["Localization"]
      502 LOADK                            R35 K83 ["AssetUploadResult"]
      503 LOADK                            R36 K121 ["NextSubmit"]
      504 NAMECALL                         R33 R33 K85 ["getText"]
      506 CALL                             R33 3 1
      507 JUMP                             ; [+10]
      508 JUMPIFNOT                        R15 ; [+8]
      509 GETTABLEKS                       R33 R1 K82 ["Localization"]
      511 LOADK                            R35 K83 ["AssetUploadResult"]
      512 LOADK                            R36 K122 ["Close"]
      513 NAMECALL                         R33 R33 K85 ["getText"]
      515 CALL                             R33 3 1
      516 JUMP                             ; [+1]
      517 LOADNIL                          R33
      518 SETTABLEKS                       R33 R32 K113 ["primaryButtonText"]
      520 JUMPIFNOT                        R14 ; [+3]
      521 GETTABLEKS                       R33 R0 K123 ["goToNextScreen"]
      523 JUMP                             ; [+2]
      524 GETTABLEKS                       R33 R0 K118 ["onClose"]
      526 SETTABLEKS                       R33 R32 K114 ["onPrimaryButtonActivated"]
      528 SETTABLEKS                       R14 R32 K115 ["showCloseLink"]
      530 SETTABLEKS                       R16 R32 K116 ["showBackLink"]
      532 GETTABLEKS                       R33 R0 K123 ["goToNextScreen"]
      534 SETTABLEKS                       R33 R32 K117 ["onGoToNextScreen"]
      536 GETTABLEKS                       R33 R0 K118 ["onClose"]
      538 SETTABLEKS                       R33 R32 K118 ["onClose"]
      540 CALL                             R30 2 1
      541 SETTABLEKS                       R30 R29 K49 ["Footer"]
      543 CALL                             R26 3 -1
      544 RETURN                           R26 -1

PROTO_13:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 DUPTABLE                         R2 K21 [{"assetId", "assetName", "uploadSucceeded", "instances", "networkError", "screenFlowType", "assetConfigData", "assetTypeEnum", "currentTab", "updateOriginalAssetId", "thumbnailStatus", "networkTable", "iconFile", "thumbnailCameraPreset", "hasSubsequent", "animationPackType", "animationPackSubName", "animationPackWeight", "animationPackParentModelName", "animationSectionValid", "nonBlockingDependencyIssues"}]
        6 GETTABLEKS                       R3 R0 K0 ["assetId"]
        8 SETTABLEKS                       R3 R2 K0 ["assetId"]
       10 GETTABLEKS                       R4 R0 K22 ["changed"]
       12 JUMPIFNOT                        R4 ; [+5]
       13 GETTABLEKS                       R3 R0 K22 ["changed"]
       15 GETTABLEKS                       R3 R3 K23 ["AssetConfigName"]
       17 JUMPIF                           R3 ; [+2]
       18 GETTABLEKS                       R3 R0 K1 ["assetName"]
       20 SETTABLEKS                       R3 R2 K1 ["assetName"]
       22 GETTABLEKS                       R3 R0 K2 ["uploadSucceeded"]
       24 SETTABLEKS                       R3 R2 K2 ["uploadSucceeded"]
       26 GETTABLEKS                       R3 R0 K3 ["instances"]
       28 SETTABLEKS                       R3 R2 K3 ["instances"]
       30 GETTABLEKS                       R3 R0 K4 ["networkError"]
       32 SETTABLEKS                       R3 R2 K4 ["networkError"]
       34 GETTABLEKS                       R3 R0 K5 ["screenFlowType"]
       36 SETTABLEKS                       R3 R2 K5 ["screenFlowType"]
       38 GETTABLEKS                       R3 R0 K6 ["assetConfigData"]
       40 SETTABLEKS                       R3 R2 K6 ["assetConfigData"]
       42 GETTABLEKS                       R3 R0 K7 ["assetTypeEnum"]
       44 SETTABLEKS                       R3 R2 K7 ["assetTypeEnum"]
       46 GETUPVAL                         R4 0
       47 CALL                             R4 0 1
       48 JUMPIFNOT                        R4 ; [+3]
       49 GETTABLEKS                       R3 R0 K8 ["currentTab"]
       51 JUMP                             ; [+1]
       52 LOADNIL                          R3
       53 SETTABLEKS                       R3 R2 K8 ["currentTab"]
       55 GETUPVAL                         R4 0
       56 CALL                             R4 0 1
       57 JUMPIFNOT                        R4 ; [+3]
       58 GETTABLEKS                       R3 R0 K9 ["updateOriginalAssetId"]
       60 JUMP                             ; [+1]
       61 LOADNIL                          R3
       62 SETTABLEKS                       R3 R2 K9 ["updateOriginalAssetId"]
       64 GETTABLEKS                       R3 R0 K10 ["thumbnailStatus"]
       66 SETTABLEKS                       R3 R2 K10 ["thumbnailStatus"]
       68 GETTABLEKS                       R3 R0 K11 ["networkTable"]
       70 JUMPIF                           R3 ; [+2]
       71 NEWTABLE                         R3 0 0
       73 SETTABLEKS                       R3 R2 K11 ["networkTable"]
       75 GETTABLEKS                       R3 R0 K12 ["iconFile"]
       77 SETTABLEKS                       R3 R2 K12 ["iconFile"]
       79 GETUPVAL                         R4 1
       80 CALL                             R4 0 1
       81 JUMPIFNOT                        R4 ; [+3]
       82 GETTABLEKS                       R3 R0 K13 ["thumbnailCameraPreset"]
       84 JUMP                             ; [+1]
       85 LOADNIL                          R3
       86 SETTABLEKS                       R3 R2 K13 ["thumbnailCameraPreset"]
       88 GETTABLEKS                       R3 R0 K14 ["hasSubsequent"]
       90 SETTABLEKS                       R3 R2 K14 ["hasSubsequent"]
       92 GETTABLEKS                       R3 R0 K15 ["animationPackType"]
       94 SETTABLEKS                       R3 R2 K15 ["animationPackType"]
       96 GETTABLEKS                       R3 R0 K16 ["animationPackSubName"]
       98 SETTABLEKS                       R3 R2 K16 ["animationPackSubName"]
      100 GETTABLEKS                       R3 R0 K17 ["animationPackWeight"]
      102 SETTABLEKS                       R3 R2 K17 ["animationPackWeight"]
      104 GETTABLEKS                       R3 R0 K18 ["animationPackParentModelName"]
      106 SETTABLEKS                       R3 R2 K18 ["animationPackParentModelName"]
      108 GETTABLEKS                       R3 R0 K19 ["animationSectionValid"]
      110 SETTABLEKS                       R3 R2 K19 ["animationSectionValid"]
      112 GETUPVAL                         R4 2
      113 CALL                             R4 0 1
      114 JUMPIFNOT                        R4 ; [+3]
      115 GETTABLEKS                       R3 R0 K20 ["nonBlockingDependencyIssues"]
      117 JUMP                             ; [+1]
      118 LOADNIL                          R3
      119 SETTABLEKS                       R3 R2 K20 ["nonBlockingDependencyIssues"]
      121 RETURN                           R2 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["SCREENS"]
        5 GETTABLEKS                       R2 R2 K1 ["CONFIGURE_ASSET"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_16:
        0 DUPTABLE                         R1 K2 [{"clearChange", "goToNextScreen"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["clearChange"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 SETTABLEKS                       R2 R1 K1 ["goToNextScreen"]
       12 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ContentProvider"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["GuiService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["HttpService"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K6 ["UpdateAssetUploadResultBundleConfigureLink2"]
       22 NAMECALL                         R3 R3 K7 ["GetFastFlag"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K1 [game]
       27 LOADK                            R6 K8 ["ChangeAvatarAssetCreatorDashboardLink"]
       28 NAMECALL                         R4 R4 K7 ["GetFastFlag"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K1 [game]
       33 LOADK                            R7 K9 ["ToolboxFixSubmitDevelopmentItemWidth"]
       34 LOADB                            R8 0
       35 NAMECALL                         R5 R5 K10 ["DefineFastFlag"]
       37 CALL                             R5 3 0
       38 GETIMPORT                        R5 K12 [script]
       40 GETTABLEKS                       R5 R5 K13 ["Parent"]
       42 GETTABLEKS                       R5 R5 K13 ["Parent"]
       44 GETTABLEKS                       R5 R5 K13 ["Parent"]
       46 GETTABLEKS                       R5 R5 K13 ["Parent"]
       48 GETTABLEKS                       R6 R5 K14 ["Packages"]
       50 GETIMPORT                        R7 K16 [require]
       52 GETTABLEKS                       R8 R6 K17 ["Roact"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K16 [require]
       57 GETTABLEKS                       R9 R6 K18 ["React"]
       59 CALL                             R8 1 1
       60 GETIMPORT                        R9 K16 [require]
       62 GETTABLEKS                       R10 R6 K19 ["RoactRodux"]
       64 CALL                             R9 1 1
       65 GETTABLEKS                       R10 R5 K20 ["Src"]
       67 GETTABLEKS                       R10 R10 K21 ["Util"]
       69 GETIMPORT                        R11 K16 [require]
       71 GETTABLEKS                       R12 R10 K22 ["Constants"]
       73 CALL                             R11 1 1
       74 GETIMPORT                        R12 K16 [require]
       76 GETTABLEKS                       R13 R10 K23 ["AssetConfigConstants"]
       78 CALL                             R12 1 1
       79 GETTABLEKS                       R13 R12 K24 ["PreviewTypes"]
       81 GETIMPORT                        R14 K16 [require]
       83 GETTABLEKS                       R15 R10 K25 ["AssetConfigUtil"]
       85 CALL                             R14 1 1
       86 GETIMPORT                        R15 K16 [require]
       88 GETTABLEKS                       R16 R10 K26 ["AssetUploadUtil"]
       90 CALL                             R15 1 1
       91 GETIMPORT                        R16 K16 [require]
       93 GETTABLEKS                       R17 R10 K27 ["AnimationConfigUtil"]
       95 CALL                             R16 1 1
       96 GETIMPORT                        R17 K16 [require]
       98 GETTABLEKS                       R18 R5 K20 ["Src"]
      100 GETTABLEKS                       R18 R18 K28 ["Types"]
      102 GETTABLEKS                       R18 R18 K29 ["ConfigTypes"]
      104 CALL                             R17 1 1
      105 GETIMPORT                        R18 K16 [require]
      107 GETTABLEKS                       R19 R10 K30 ["Urls"]
      109 CALL                             R18 1 1
      110 GETIMPORT                        R19 K16 [require]
      112 GETTABLEKS                       R20 R6 K31 ["Framework"]
      114 CALL                             R19 1 1
      115 GETTABLEKS                       R19 R19 K32 ["ContextServices"]
      117 GETTABLEKS                       R20 R19 K33 ["withContext"]
      119 GETTABLEKS                       R21 R5 K20 ["Src"]
      121 GETTABLEKS                       R21 R21 K34 ["Components"]
      123 GETTABLEKS                       R22 R21 K35 ["AssetConfiguration"]
      125 GETIMPORT                        R23 K16 [require]
      127 GETTABLEKS                       R24 R22 K36 ["AssetThumbnailPreview"]
      129 CALL                             R23 1 1
      130 GETIMPORT                        R24 K16 [require]
      132 GETTABLEKS                       R25 R22 K37 ["CopyID"]
      134 CALL                             R24 1 1
      135 GETIMPORT                        R25 K16 [require]
      137 GETTABLEKS                       R26 R22 K38 ["ModelUploadWarningDialog"]
      139 CALL                             R25 1 1
      140 GETIMPORT                        R26 K16 [require]
      142 GETTABLEKS                       R27 R22 K39 ["LoadingResultSuccess"]
      144 CALL                             R26 1 1
      145 GETIMPORT                        R27 K16 [require]
      147 GETTABLEKS                       R28 R22 K40 ["LoadingResultFailure"]
      149 CALL                             R27 1 1
      150 GETIMPORT                        R28 K16 [require]
      152 GETTABLEKS                       R29 R22 K41 ["AssetUploadResultFooter"]
      154 CALL                             R28 1 1
      155 GETTABLEKS                       R29 R5 K20 ["Src"]
      157 GETTABLEKS                       R29 R29 K42 ["Actions"]
      159 GETIMPORT                        R30 K16 [require]
      161 GETTABLEKS                       R31 R29 K43 ["SetCurrentScreen"]
      163 CALL                             R30 1 1
      164 GETIMPORT                        R31 K16 [require]
      166 GETTABLEKS                       R32 R29 K44 ["ClearChange"]
      168 CALL                             R31 1 1
      169 GETIMPORT                        R32 K16 [require]
      171 GETTABLEKS                       R33 R10 K45 ["AvatarAnimationStudioToolboxTextures"]
      173 CALL                             R32 1 1
      174 GETIMPORT                        R33 K16 [require]
      176 GETTABLEKS                       R34 R5 K20 ["Src"]
      178 GETTABLEKS                       R34 R34 K21 ["Util"]
      180 GETTABLEKS                       R34 R34 K46 ["SharedFlags"]
      182 GETTABLEKS                       R34 R34 K47 ["getFFlagToolboxModelCreationWarningWindow"]
      184 CALL                             R33 1 1
      185 GETIMPORT                        R34 K16 [require]
      187 GETTABLEKS                       R35 R5 K20 ["Src"]
      189 GETTABLEKS                       R35 R35 K48 ["Flags"]
      191 GETTABLEKS                       R35 R35 K49 ["getFFlagEnableUpdateAvatarItem"]
      193 CALL                             R34 1 1
      194 GETIMPORT                        R35 K16 [require]
      196 GETTABLEKS                       R36 R5 K20 ["Src"]
      198 GETTABLEKS                       R36 R36 K48 ["Flags"]
      200 GETTABLEKS                       R36 R36 K50 ["getFFlagToolboxThumbnailCameraPresets"]
      202 CALL                             R35 1 1
      203 GETTABLEKS                       R36 R7 K51 ["PureComponent"]
      205 LOADK                            R38 K52 ["AssetUploadResult"]
      206 NAMECALL                         R36 R36 K53 ["extend"]
      208 CALL                             R36 2 1
      209 DUPCLOSURE                       R37 K54 [PROTO_7]
      210 CAPTURE                          VAL R33
      211 CAPTURE                          VAL R12
      212 CAPTURE                          VAL R4
      213 CAPTURE                          VAL R18
      214 CAPTURE                          VAL R1
      215 CAPTURE                          VAL R3
      216 SETTABLEKS                       R37 R36 K55 ["init"]
      218 DUPCLOSURE                       R37 K56 [PROTO_8]
      219 CAPTURE                          VAL R33
      220 CAPTURE                          VAL R15
      221 CAPTURE                          VAL R16
      222 SETTABLEKS                       R37 R36 K57 ["didMount"]
      224 DUPCLOSURE                       R37 K58 [PROTO_9]
      225 CAPTURE                          VAL R12
      226 CAPTURE                          VAL R14
      227 CAPTURE                          VAL R0
      228 CAPTURE                          VAL R18
      229 CAPTURE                          VAL R2
      230 DUPCLOSURE                       R38 K59 [PROTO_12]
      231 CAPTURE                          VAL R12
      232 CAPTURE                          VAL R14
      233 CAPTURE                          VAL R34
      234 CAPTURE                          VAL R17
      235 CAPTURE                          VAL R32
      236 CAPTURE                          VAL R13
      237 CAPTURE                          VAL R37
      238 CAPTURE                          VAL R18
      239 CAPTURE                          VAL R7
      240 CAPTURE                          VAL R23
      241 CAPTURE                          VAL R35
      242 CAPTURE                          VAL R24
      243 CAPTURE                          VAL R8
      244 CAPTURE                          VAL R26
      245 CAPTURE                          VAL R11
      246 CAPTURE                          VAL R27
      247 CAPTURE                          VAL R33
      248 CAPTURE                          VAL R25
      249 CAPTURE                          VAL R28
      250 SETTABLEKS                       R38 R36 K60 ["render"]
      252 DUPCLOSURE                       R38 K61 [PROTO_13]
      253 CAPTURE                          VAL R34
      254 CAPTURE                          VAL R35
      255 CAPTURE                          VAL R33
      256 DUPCLOSURE                       R39 K62 [PROTO_16]
      257 CAPTURE                          VAL R31
      258 CAPTURE                          VAL R30
      259 CAPTURE                          VAL R12
      260 MOVE                             R40 R20
      261 DUPTABLE                         R41 K65 [{"Stylizer", "Localization"}]
      262 GETTABLEKS                       R42 R19 K63 ["Stylizer"]
      264 SETTABLEKS                       R42 R41 K63 ["Stylizer"]
      266 GETTABLEKS                       R42 R19 K64 ["Localization"]
      268 SETTABLEKS                       R42 R41 K64 ["Localization"]
      270 CALL                             R40 1 1
      271 MOVE                             R41 R36
      272 CALL                             R40 1 1
      273 MOVE                             R36 R40
      274 GETTABLEKS                       R40 R9 K66 ["connect"]
      276 MOVE                             R41 R38
      277 MOVE                             R42 R39
      278 CALL                             R40 2 1
      279 MOVE                             R41 R36
      280 CALL                             R40 1 -1
      281 RETURN                           R40 -1
