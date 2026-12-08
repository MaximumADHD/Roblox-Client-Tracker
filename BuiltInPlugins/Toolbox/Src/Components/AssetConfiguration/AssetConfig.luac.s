PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"thumbnailCameraPreset"}]
        2 SETTABLEKS                       R0 R3 K0 ["thumbnailCameraPreset"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"thumbnailSkinColor"}]
        2 SETTABLEKS                       R0 R3 K0 ["thumbnailSkinColor"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K1 [{"thumbnailSkinColor"}]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K2 ["None"]
        5 SETTABLEKS                       R3 R2 K0 ["thumbnailSkinColor"]
        7 NAMECALL                         R0 R0 K3 ["setState"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tryPublish"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["confirmationDialogKey"]
        6 CALL                             R0 1 0
        7 DUPTABLE                         R0 K5 [{["confirmationDialogKey"] = "", ["isConfirmationDialogEnabled"] = False}]
        8 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETUPVAL                         R1 0
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          VAL R0
        7 NAMECALL                         R1 R1 K1 ["setState"]
        9 CALL                             R1 2 0
       10 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R0 K4 [{[1] = "", ["isConfirmationDialogEnabled"] = False}]
        1 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_5]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_7:
        0 DUPTABLE                         R0 K2 [{[1] = False}]
        1 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_7]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K2 ["tryMakeAssetsPublic"]
        8 CALL                             R0 0 0
        9 RETURN                           R0 0

PROTO_9:
        0 DUPTABLE                         R0 K2 [{[1] = False}]
        1 RETURN                           R0 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_9]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["state"]
        6 GETIMPORT                        R2 K3 [pairs]
        8 GETTABLEKS                       R3 R1 K4 ["descendantIds"]
       10 CALL                             R2 1 3
       11 FORGPREP_NEXT                    R2
       12 GETTABLEKS                       R7 R0 K5 ["dispatchPatchMakeAssetPublicRequest"]
       14 GETTABLEKS                       R8 R0 K6 ["Network"]
       16 GETTABLEKS                       R8 R8 K7 ["networkInterface"]
       18 MOVE                             R9 R6
       19 CALL                             R7 2 0
       20 FORGLOOP                         R2 2 ; [-9]
       22 GETUPVAL                         R2 0
       23 GETTABLEKS                       R2 R2 K8 ["tryPublish"]
       25 LOADNIL                          R3
       26 CALL                             R2 1 0
       27 RETURN                           R0 0

PROTO_12:
        0 DUPTABLE                         R0 K2 [{[1] = True}]
        1 RETURN                           R0 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Action"]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["getPublishConfirmationAction"]
        9 MOVE                             R4 R1
       10 MOVE                             R5 R0
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K3 ["getPublishInfo"]
       14 CALL                             R6 0 -1
       15 CALL                             R3 -1 1
       16 GETTABLEKS                       R4 R2 K4 ["ConfirmPublicSharing"]
       18 JUMPIFNOTEQ                      R3 R4 ; [+7]
       20 DUPTABLE                         R4 K8 [{["confirmationDialogKey"], ["isConfirmationDialogEnabled"] = True}]
       21 GETUPVAL                         R6 2
       22 ORK                              R5 R6 K9 [""]
       23 SETTABLEKS                       R5 R4 K5 ["confirmationDialogKey"]
       25 RETURN                           R4 1
       26 GETTABLEKS                       R4 R2 K10 ["PromptMakeDescendantsPublic"]
       28 JUMPIFNOTEQ                      R3 R4 ; [+7]
       30 GETUPVAL                         R4 0
       31 DUPCLOSURE                       R6 K11 [PROTO_12]
       32 NAMECALL                         R4 R4 K12 ["setState"]
       34 CALL                             R4 2 0
       35 RETURN                           R0 0
       36 GETTABLEKS                       R4 R2 K13 ["PublishWithoutImportId"]
       38 JUMPIFNOTEQ                      R3 R4 ; [+7]
       40 GETUPVAL                         R4 0
       41 GETTABLEKS                       R4 R4 K14 ["tryPublish"]
       43 LOADNIL                          R5
       44 CALL                             R4 1 0
       45 RETURN                           R0 0
       46 GETTABLEKS                       R4 R2 K15 ["CheckAvatarAssetPrivacy"]
       48 JUMPIFNOTEQ                      R3 R4 ; [+31]
       50 GETTABLEKS                       R4 R1 K16 ["dispatchCheckAvatarAssetPrivacy"]
       52 GETTABLEKS                       R5 R1 K17 ["Network"]
       54 GETTABLEKS                       R5 R5 K18 ["networkInterface"]
       56 GETTABLEKS                       R7 R1 K19 ["instances"]
       58 GETTABLEN                        R6 R7 1
       59 DUPTABLE                         R7 K23 [{"publishService", "pluginGuiService", "contentProvider"}]
       60 GETTABLEKS                       R8 R1 K24 ["PublishService"]
       62 GETTABLEKS                       R8 R8 K20 ["publishService"]
       64 SETTABLEKS                       R8 R7 K20 ["publishService"]
       66 GETTABLEKS                       R8 R1 K25 ["PluginGuiService"]
       68 GETTABLEKS                       R8 R8 K21 ["pluginGuiService"]
       70 SETTABLEKS                       R8 R7 K21 ["pluginGuiService"]
       72 GETTABLEKS                       R8 R1 K26 ["ContentProvider"]
       74 GETTABLEKS                       R8 R8 K22 ["contentProvider"]
       76 SETTABLEKS                       R8 R7 K22 ["contentProvider"]
       78 CALL                             R4 3 0
       79 RETURN                           R0 0
       80 GETUPVAL                         R4 0
       81 GETTABLEKS                       R4 R4 K14 ["tryPublish"]
       83 GETUPVAL                         R5 2
       84 CALL                             R4 1 0
       85 RETURN                           R0 0

PROTO_14:
        0 DUPTABLE                         R0 K2 [{[1] = True}]
        1 RETURN                           R0 1

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R3 R1 K1 ["assetTypeEnum"]
        5 GETIMPORT                        R4 K5 [Enum.AssetType.Audio]
        7 JUMPIFEQ                         R3 R4 ; [+2]
        9 LOADB                            R2 0 +1
       10 LOADB                            R2 1
       11 GETTABLEKS                       R4 R1 K1 ["assetTypeEnum"]
       13 GETIMPORT                        R5 K7 [Enum.AssetType.Video]
       15 JUMPIFEQ                         R4 R5 ; [+2]
       17 LOADB                            R3 0 +1
       18 LOADB                            R3 1
       19 GETTABLEKS                       R5 R1 K1 ["assetTypeEnum"]
       21 GETIMPORT                        R6 K9 [Enum.AssetType.Model]
       23 JUMPIFEQ                         R5 R6 ; [+2]
       25 LOADB                            R4 0 +1
       26 LOADB                            R4 1
       27 GETUPVAL                         R5 1
       28 GETTABLEKS                       R5 R5 K10 ["isCatalogAsset"]
       30 GETTABLEKS                       R6 R1 K1 ["assetTypeEnum"]
       32 CALL                             R5 1 1
       33 GETUPVAL                         R6 1
       34 GETTABLEKS                       R6 R6 K11 ["isUGCBundleType"]
       36 GETTABLEKS                       R7 R1 K1 ["assetTypeEnum"]
       38 CALL                             R6 1 1
       39 GETTABLEKS                       R8 R1 K13 ["uploadFee"]
       41 ORK                              R7 R8 K12 [0]
       42 JUMPIF                           R2 ; [+3]
       43 GETUPVAL                         R8 2
       44 JUMPIFNOT                        R8 ; [+20]
       45 JUMPIFNOT                        R3 ; [+19]
       46 GETTABLEKS                       R8 R0 K14 ["isAssetPublicOriginalValue"]
       48 JUMPIFEQKB                       R8 TRUE ; [+16]
       50 GETTABLEKS                       R8 R0 K15 ["isAssetPublic"]
       52 GETUPVAL                         R9 3
       53 GETTABLEKS                       R9 R9 K16 ["SHARING_KEYS"]
       55 GETTABLEKS                       R9 R9 K17 ["Public"]
       57 JUMPIFNOTEQ                      R8 R9 ; [+7]
       59 DUPTABLE                         R8 K21 [{["confirmationDialogKey"], ["isConfirmationDialogEnabled"] = True}]
       60 GETUPVAL                         R10 4
       61 ORK                              R9 R10 K22 [""]
       62 SETTABLEKS                       R9 R8 K18 ["confirmationDialogKey"]
       64 RETURN                           R8 1
       65 JUMPIFNOT                        R4 ; [+48]
       66 GETTABLEKS                       R8 R0 K15 ["isAssetPublic"]
       68 GETUPVAL                         R9 3
       69 GETTABLEKS                       R9 R9 K16 ["SHARING_KEYS"]
       71 GETTABLEKS                       R9 R9 K17 ["Public"]
       73 JUMPIFNOTEQ                      R8 R9 ; [+40]
       75 GETUPVAL                         R8 3
       76 GETTABLEKS                       R8 R8 K23 ["FLOW_TYPE"]
       78 GETTABLEKS                       R8 R8 K24 ["UPLOAD_FLOW"]
       80 GETTABLEKS                       R9 R1 K25 ["screenFlowType"]
       82 JUMPIFNOTEQ                      R8 R9 ; [+31]
       84 LOADB                            R8 0
       85 GETIMPORT                        R9 K27 [pairs]
       87 GETTABLEKS                       R10 R1 K28 ["descendantPermissions"]
       89 CALL                             R9 1 3
       90 FORGPREP_NEXT                    R9
       91 GETUPVAL                         R14 5
       92 GETTABLEKS                       R14 R14 K15 ["isAssetPublic"]
       94 MOVE                             R15 R13
       95 CALL                             R14 1 1
       96 JUMPIF                           R14 ; [+2]
       97 LOADB                            R8 1
       98 JUMP                             ; [+2]
       99 FORGLOOP                         R9 2 ; [-9]
      101 JUMPIFNOT                        R8 ; [+6]
      102 GETUPVAL                         R9 0
      103 DUPCLOSURE                       R11 K29 [PROTO_14]
      104 NAMECALL                         R9 R9 K30 ["setState"]
      106 CALL                             R9 2 0
      107 RETURN                           R0 0
      108 GETUPVAL                         R9 0
      109 GETTABLEKS                       R9 R9 K31 ["tryPublish"]
      111 LOADNIL                          R10
      112 CALL                             R9 1 0
      113 RETURN                           R0 0
      114 LOADNIL                          R8
      115 GETUPVAL                         R9 6
      116 CALL                             R9 0 1
      117 JUMPIFNOT                        R9 ; [+20]
      118 GETUPVAL                         R9 1
      119 GETTABLEKS                       R9 R9 K32 ["getPublishOnApprovalFee"]
      121 GETUPVAL                         R10 0
      122 GETTABLEKS                       R10 R10 K33 ["getPublishInfo"]
      124 CALL                             R10 0 -1
      125 CALL                             R9 -1 1
      126 GETUPVAL                         R10 1
      127 GETTABLEKS                       R10 R10 K34 ["getSubmitTotal"]
      129 MOVE                             R11 R7
      130 MOVE                             R12 R9
      131 CALL                             R10 2 1
      132 LOADN                            R11 0
      133 JUMPIFLT                         R11 R10 ; [+2]
      135 LOADB                            R8 0 +1
      136 LOADB                            R8 1
      137 JUMP                             ; [+9]
      138 LOADB                            R9 0
      139 JUMPIFEQKNIL                     R7 ; [+6]
      141 LOADN                            R10 0
      142 JUMPIFLT                         R10 R7 ; [+2]
      144 LOADB                            R9 0 +1
      145 LOADB                            R9 1
      146 MOVE                             R8 R9
      147 JUMPIF                           R5 ; [+1]
      148 JUMPIFNOT                        R6 ; [+31]
      149 JUMPIFNOT                        R8 ; [+30]
      150 GETTABLEKS                       R9 R1 K35 ["dispatchCheckAvatarAssetPrivacy"]
      152 GETTABLEKS                       R10 R1 K36 ["Network"]
      154 GETTABLEKS                       R10 R10 K37 ["networkInterface"]
      156 GETTABLEKS                       R12 R1 K38 ["instances"]
      158 GETTABLEN                        R11 R12 1
      159 DUPTABLE                         R12 K42 [{"publishService", "pluginGuiService", "contentProvider"}]
      160 GETTABLEKS                       R13 R1 K43 ["PublishService"]
      162 GETTABLEKS                       R13 R13 K39 ["publishService"]
      164 SETTABLEKS                       R13 R12 K39 ["publishService"]
      166 GETTABLEKS                       R13 R1 K44 ["PluginGuiService"]
      168 GETTABLEKS                       R13 R13 K40 ["pluginGuiService"]
      170 SETTABLEKS                       R13 R12 K40 ["pluginGuiService"]
      172 GETTABLEKS                       R13 R1 K45 ["ContentProvider"]
      174 GETTABLEKS                       R13 R13 K41 ["contentProvider"]
      176 SETTABLEKS                       R13 R12 K41 ["contentProvider"]
      178 CALL                             R9 3 0
      179 RETURN                           R0 0
      180 GETUPVAL                         R9 0
      181 GETTABLEKS                       R9 R9 K31 ["tryPublish"]
      183 GETUPVAL                         R10 4
      184 CALL                             R9 1 0
      185 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+9]
        3 GETUPVAL                         R1 1
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R0
        8 NAMECALL                         R1 R1 K0 ["setState"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 1
       13 NEWCLOSURE                       R3 P1
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 CAPTURE                          UPVAL U5
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U6
       20 CAPTURE                          UPVAL U7
       21 NAMECALL                         R1 R1 K0 ["setState"]
       23 CALL                             R1 2 0
       24 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Localization"]
        3 LOADK                            R3 K1 ["AssetConfig"]
        4 LOADK                            R4 K2 ["RestoredFromVersion"]
        5 DUPTABLE                         R5 K4 [{"versionNumber"}]
        6 FASTCALL1                        TOSTRING R0 ; [+3]
        7 MOVE                             R7 R0
        8 GETIMPORT                        R6 K6 [tostring]
       10 CALL                             R6 1 1
       11 SETTABLEKS                       R6 R5 K3 ["versionNumber"]
       13 NAMECALL                         R1 R1 K7 ["getText"]
       15 CALL                             R1 4 -1
       16 RETURN                           R1 -1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+61]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["props"]
        6 GETTABLEKS                       R1 R1 K1 ["assetConfigData"]
        8 GETTABLEKS                       R1 R1 K2 ["Id"]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K0 ["props"]
       13 GETTABLEKS                       R2 R2 K3 ["Network"]
       15 GETTABLEKS                       R2 R2 K4 ["networkInterface"]
       17 GETUPVAL                         R3 2
       18 GETTABLEKS                       R3 R3 K5 ["getVersionPublishPlan"]
       20 MOVE                             R4 R1
       21 GETUPVAL                         R5 1
       22 GETTABLEKS                       R5 R5 K0 ["props"]
       24 GETTABLEKS                       R5 R5 K6 ["assetTypeEnum"]
       26 MOVE                             R6 R0
       27 NEWCLOSURE                       R7 P0
       28 CAPTURE                          UPVAL U3
       29 CALL                             R3 4 1
       30 GETTABLEKS                       R4 R3 K7 ["revertVersionNumber"]
       32 JUMPIFNOT                        R4 ; [+12]
       33 GETUPVAL                         R4 1
       34 GETTABLEKS                       R4 R4 K0 ["props"]
       36 GETTABLEKS                       R4 R4 K8 ["postRevertVersion"]
       38 MOVE                             R5 R2
       39 MOVE                             R6 R1
       40 GETTABLEKS                       R7 R3 K7 ["revertVersionNumber"]
       42 GETTABLEKS                       R8 R3 K9 ["revertAssetTypeEnum"]
       44 CALL                             R4 4 0
       45 GETIMPORT                        R4 K11 [pairs]
       47 GETTABLEKS                       R5 R3 K12 ["descriptionsToPost"]
       49 CALL                             R4 1 3
       50 FORGPREP_NEXT                    R4
       51 GETUPVAL                         R9 1
       52 GETTABLEKS                       R9 R9 K0 ["props"]
       54 GETTABLEKS                       R9 R9 K13 ["postVersionDescription"]
       56 MOVE                             R10 R2
       57 MOVE                             R11 R1
       58 MOVE                             R12 R7
       59 MOVE                             R13 R8
       60 CALL                             R9 4 0
       61 FORGLOOP                         R4 2 ; [-11]
       63 RETURN                           R0 0
       64 GETUPVAL                         R1 1
       65 GETTABLEKS                       R1 R1 K0 ["props"]
       67 GETTABLEKS                       R1 R1 K1 ["assetConfigData"]
       69 GETTABLEKS                       R2 R1 K2 ["Id"]
       71 GETTABLEKS                       R3 R0 K14 ["VersionItemSelect"]
       73 JUMPIFNOT                        R3 ; [+3]
       74 GETTABLEKS                       R4 R0 K14 ["VersionItemSelect"]
       76 GETTABLEN                        R3 R4 1
       77 GETTABLEKS                       R5 R0 K15 ["VersionDescriptionSave"]
       79 JUMPIFNOT                        R5 ; [+3]
       80 GETTABLEKS                       R4 R0 K15 ["VersionDescriptionSave"]
       82 JUMP                             ; [+2]
       83 NEWTABLE                         R4 0 0
       85 GETUPVAL                         R5 1
       86 GETTABLEKS                       R5 R5 K0 ["props"]
       88 GETTABLEKS                       R5 R5 K3 ["Network"]
       90 GETTABLEKS                       R5 R5 K4 ["networkInterface"]
       92 JUMPIFNOT                        R2 ; [+36]
       93 JUMPIFNOT                        R3 ; [+35]
       94 GETUPVAL                         R6 1
       95 GETTABLEKS                       R6 R6 K0 ["props"]
       97 GETTABLEKS                       R6 R6 K8 ["postRevertVersion"]
       99 MOVE                             R7 R5
      100 MOVE                             R8 R2
      101 MOVE                             R9 R3
      102 GETUPVAL                         R10 1
      103 GETTABLEKS                       R10 R10 K0 ["props"]
      105 GETTABLEKS                       R10 R10 K6 ["assetTypeEnum"]
      107 CALL                             R6 4 0
      108 GETTABLEKS                       R8 R0 K14 ["VersionItemSelect"]
      110 GETTABLEN                        R7 R8 2
      111 ADDK                             R6 R7 K16 [1]
      112 GETUPVAL                         R7 3
      113 GETTABLEKS                       R7 R7 K17 ["Localization"]
      115 LOADK                            R9 K18 ["AssetConfig"]
      116 LOADK                            R10 K19 ["RestoredFromVersion"]
      117 DUPTABLE                         R11 K21 [{"versionNumber"}]
      118 FASTCALL1                        TOSTRING R3 ; [+3]
      119 MOVE                             R13 R3
      120 GETIMPORT                        R12 K23 [tostring]
      122 CALL                             R12 1 1
      123 SETTABLEKS                       R12 R11 K20 ["versionNumber"]
      125 NAMECALL                         R7 R7 K24 ["getText"]
      127 CALL                             R7 4 1
      128 SETTABLE                         R7 R4 R6
      129 GETUPVAL                         R6 4
      130 CALL                             R6 0 1
      131 JUMPIFNOT                        R6 ; [+10]
      132 GETUPVAL                         R6 1
      133 GETTABLEKS                       R6 R6 K0 ["props"]
      135 GETTABLEKS                       R6 R6 K6 ["assetTypeEnum"]
      137 GETIMPORT                        R7 K28 [Enum.AssetType.Model]
      139 JUMPIFEQ                         R6 R7 ; [+2]
      141 RETURN                           R0 0
      142 GETIMPORT                        R6 K11 [pairs]
      144 MOVE                             R7 R4
      145 CALL                             R6 1 3
      146 FORGPREP_NEXT                    R6
      147 JUMPIFNOT                        R10 ; [+10]
      148 GETUPVAL                         R11 1
      149 GETTABLEKS                       R11 R11 K0 ["props"]
      151 GETTABLEKS                       R11 R11 K13 ["postVersionDescription"]
      153 MOVE                             R12 R5
      154 MOVE                             R13 R2
      155 MOVE                             R14 R9
      156 MOVE                             R15 R10
      157 CALL                             R11 4 0
      158 FORGLOOP                         R6 2 ; [-12]
      160 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["assetConfigData"]
        5 GETTABLEKS                       R2 R1 K2 ["Id"]
        7 GETTABLEKS                       R3 R0 K3 ["VersionItemSelect"]
        9 JUMPIFNOT                        R3 ; [+3]
       10 GETTABLEKS                       R4 R0 K3 ["VersionItemSelect"]
       12 GETTABLEN                        R3 R4 1
       13 JUMPIFNOT                        R2 ; [+20]
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K0 ["props"]
       17 GETTABLEKS                       R4 R4 K4 ["dispatchPutPackagePermissionsRequest"]
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K0 ["props"]
       22 GETTABLEKS                       R5 R5 K5 ["Network"]
       24 GETTABLEKS                       R5 R5 K6 ["networkInterface"]
       26 MOVE                             R6 R2
       27 MOVE                             R7 R3
       28 GETUPVAL                         R8 0
       29 GETTABLEKS                       R8 R8 K0 ["props"]
       31 GETTABLEKS                       R8 R8 K7 ["Localization"]
       33 CALL                             R4 4 0
       34 RETURN                           R0 0

PROTO_20:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          UPVAL U1
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K0 ["props"]
       11 GETTABLEKS                       R3 R3 K1 ["changeTable"]
       13 MOVE                             R4 R3
       14 JUMPIFNOT                        R4 ; [+8]
       15 GETIMPORT                        R5 K3 [next]
       17 MOVE                             R6 R3
       18 CALL                             R5 1 1
       19 JUMPIFNOTEQKNIL                  R5 ; [+2]
       21 LOADB                            R4 0 +1
       22 LOADB                            R4 1
       23 GETUPVAL                         R5 1
       24 GETTABLEKS                       R5 R5 K0 ["props"]
       26 GETTABLEKS                       R5 R5 K4 ["resetUploadResult"]
       28 CALL                             R5 0 0
       29 GETUPVAL                         R5 0
       30 CALL                             R5 0 1
       31 JUMPIFNOT                        R5 ; [+142]
       32 GETUPVAL                         R5 1
       33 GETTABLEKS                       R5 R5 K5 ["state"]
       35 GETUPVAL                         R6 5
       36 GETTABLEKS                       R6 R6 K6 ["FLOW_TYPE"]
       38 GETTABLEKS                       R6 R6 K7 ["DOWNLOAD_FLOW"]
       40 GETUPVAL                         R7 1
       41 GETTABLEKS                       R7 R7 K0 ["props"]
       43 GETTABLEKS                       R7 R7 K8 ["screenFlowType"]
       45 JUMPIFNOTEQ                      R6 R7 ; [+16]
       47 GETUPVAL                         R6 1
       48 GETTABLEKS                       R6 R6 K0 ["props"]
       50 GETTABLEKS                       R6 R6 K9 ["dispatchDownloadFlow"]
       52 MOVE                             R7 R0
       53 GETTABLEKS                       R8 R5 K10 ["overrideAssetId"]
       55 GETUPVAL                         R9 1
       56 GETTABLEKS                       R9 R9 K0 ["props"]
       58 GETTABLEKS                       R9 R9 K11 ["onClose"]
       60 CALL                             R6 3 0
       61 JUMP                             ; [+67]
       62 GETUPVAL                         R6 5
       63 GETTABLEKS                       R6 R6 K6 ["FLOW_TYPE"]
       65 GETTABLEKS                       R6 R6 K12 ["EDIT_FLOW"]
       67 GETUPVAL                         R7 1
       68 GETTABLEKS                       R7 R7 K0 ["props"]
       70 GETTABLEKS                       R7 R7 K8 ["screenFlowType"]
       72 JUMPIFNOTEQ                      R6 R7 ; [+16]
       74 GETUPVAL                         R6 1
       75 GETTABLEKS                       R6 R6 K0 ["props"]
       77 GETTABLEKS                       R6 R6 K13 ["dispatchEditFlow"]
       79 GETUPVAL                         R7 2
       80 GETTABLEKS                       R7 R7 K14 ["getEditFlowParams"]
       82 GETUPVAL                         R8 1
       83 GETTABLEKS                       R8 R8 K0 ["props"]
       85 MOVE                             R9 R5
       86 CALL                             R7 2 -1
       87 CALL                             R6 -1 0
       88 JUMP                             ; [+40]
       89 GETUPVAL                         R6 5
       90 GETTABLEKS                       R6 R6 K6 ["FLOW_TYPE"]
       92 GETTABLEKS                       R6 R6 K15 ["UPLOAD_FLOW"]
       94 GETUPVAL                         R7 1
       95 GETTABLEKS                       R7 R7 K0 ["props"]
       97 GETTABLEKS                       R7 R7 K8 ["screenFlowType"]
       99 JUMPIFNOTEQ                      R6 R7 ; [+29]
      101 GETUPVAL                         R6 6
      102 GETUPVAL                         R8 1
      103 GETTABLEKS                       R8 R8 K0 ["props"]
      105 GETTABLEKS                       R8 R8 K16 ["assetTypeEnum"]
      107 GETTABLEKS                       R9 R5 K17 ["dataSharingEnabled"]
      109 GETTABLEKS                       R10 R5 K18 ["dataSharingToggled"]
      111 NAMECALL                         R6 R6 K19 ["getDataSharingLicenseTypes"]
      113 CALL                             R6 4 1
      114 GETUPVAL                         R7 1
      115 GETTABLEKS                       R7 R7 K0 ["props"]
      117 GETTABLEKS                       R7 R7 K20 ["dispatchUploadFlow"]
      119 GETUPVAL                         R8 2
      120 GETTABLEKS                       R8 R8 K21 ["getUploadFlowParams"]
      122 GETUPVAL                         R9 1
      123 GETTABLEKS                       R9 R9 K0 ["props"]
      125 MOVE                             R10 R5
      126 MOVE                             R11 R6
      127 CALL                             R8 3 -1
      128 CALL                             R7 -1 0
      129 JUMPIFNOT                        R4 ; [+43]
      130 MOVE                             R6 R1
      131 MOVE                             R7 R3
      132 CALL                             R6 1 0
      133 GETUPVAL                         R6 1
      134 GETTABLEKS                       R6 R6 K0 ["props"]
      136 GETTABLEKS                       R6 R6 K22 ["isPackageAsset"]
      138 JUMPIFNOT                        R6 ; [+34]
      139 GETUPVAL                         R6 1
      140 GETTABLEKS                       R6 R6 K0 ["props"]
      142 GETTABLEKS                       R6 R6 K23 ["assetConfigData"]
      144 GETTABLEKS                       R7 R6 K24 ["Id"]
      146 GETTABLEKS                       R8 R3 K25 ["VersionItemSelect"]
      148 JUMPIFNOT                        R8 ; [+3]
      149 GETTABLEKS                       R9 R3 K25 ["VersionItemSelect"]
      151 GETTABLEN                        R8 R9 1
      152 JUMPIFNOT                        R7 ; [+20]
      153 GETUPVAL                         R9 1
      154 GETTABLEKS                       R9 R9 K0 ["props"]
      156 GETTABLEKS                       R9 R9 K26 ["dispatchPutPackagePermissionsRequest"]
      158 GETUPVAL                         R10 1
      159 GETTABLEKS                       R10 R10 K0 ["props"]
      161 GETTABLEKS                       R10 R10 K27 ["Network"]
      163 GETTABLEKS                       R10 R10 K28 ["networkInterface"]
      165 MOVE                             R11 R7
      166 MOVE                             R12 R8
      167 GETUPVAL                         R13 1
      168 GETTABLEKS                       R13 R13 K0 ["props"]
      170 GETTABLEKS                       R13 R13 K29 ["Localization"]
      172 CALL                             R9 4 0
      173 RETURN                           R0 0
      174 GETUPVAL                         R5 1
      175 GETTABLEKS                       R5 R5 K5 ["state"]
      177 GETUPVAL                         R6 5
      178 GETTABLEKS                       R6 R6 K6 ["FLOW_TYPE"]
      180 GETTABLEKS                       R6 R6 K7 ["DOWNLOAD_FLOW"]
      182 GETUPVAL                         R7 1
      183 GETTABLEKS                       R7 R7 K0 ["props"]
      185 GETTABLEKS                       R7 R7 K8 ["screenFlowType"]
      187 JUMPIFNOTEQ                      R6 R7 ; [+16]
      189 GETUPVAL                         R6 1
      190 GETTABLEKS                       R6 R6 K0 ["props"]
      192 GETTABLEKS                       R6 R6 K9 ["dispatchDownloadFlow"]
      194 MOVE                             R7 R0
      195 GETTABLEKS                       R8 R5 K10 ["overrideAssetId"]
      197 GETUPVAL                         R9 1
      198 GETTABLEKS                       R9 R9 K0 ["props"]
      200 GETTABLEKS                       R9 R9 K11 ["onClose"]
      202 CALL                             R6 3 0
      203 JUMP                             ; [+274]
      204 GETUPVAL                         R6 5
      205 GETTABLEKS                       R6 R6 K6 ["FLOW_TYPE"]
      207 GETTABLEKS                       R6 R6 K12 ["EDIT_FLOW"]
      209 GETUPVAL                         R7 1
      210 GETTABLEKS                       R7 R7 K0 ["props"]
      212 GETTABLEKS                       R7 R7 K8 ["screenFlowType"]
      214 JUMPIFNOTEQ                      R6 R7 ; [+76]
      216 GETUPVAL                         R6 1
      217 GETTABLEKS                       R6 R6 K0 ["props"]
      219 GETTABLEKS                       R6 R6 K13 ["dispatchEditFlow"]
      221 DUPTABLE                         R7 K43 [{"networkInterface", "ixp", "assetId", "stateAssetId", "name", "description", "price", "status", "copyOn", "copyChanged", "commentOn", "isAssetPublic", "iconFile", "assetMediaUpdateData"}]
      222 GETUPVAL                         R8 1
      223 GETTABLEKS                       R8 R8 K0 ["props"]
      225 GETTABLEKS                       R8 R8 K27 ["Network"]
      227 GETTABLEKS                       R8 R8 K28 ["networkInterface"]
      229 SETTABLEKS                       R8 R7 K28 ["networkInterface"]
      231 GETUPVAL                         R8 1
      232 GETTABLEKS                       R8 R8 K0 ["props"]
      234 GETTABLEKS                       R8 R8 K44 ["IXP"]
      236 SETTABLEKS                       R8 R7 K30 ["ixp"]
      238 GETUPVAL                         R8 1
      239 GETTABLEKS                       R8 R8 K0 ["props"]
      241 GETTABLEKS                       R8 R8 K31 ["assetId"]
      243 SETTABLEKS                       R8 R7 K31 ["assetId"]
      245 GETTABLEKS                       R8 R5 K31 ["assetId"]
      247 SETTABLEKS                       R8 R7 K32 ["stateAssetId"]
      249 GETTABLEKS                       R8 R5 K33 ["name"]
      251 SETTABLEKS                       R8 R7 K33 ["name"]
      253 GETTABLEKS                       R8 R5 K34 ["description"]
      255 SETTABLEKS                       R8 R7 K34 ["description"]
      257 GETTABLEKS                       R8 R5 K35 ["price"]
      259 SETTABLEKS                       R8 R7 K35 ["price"]
      261 GETTABLEKS                       R8 R5 K36 ["status"]
      263 SETTABLEKS                       R8 R7 K36 ["status"]
      265 GETTABLEKS                       R8 R5 K37 ["copyOn"]
      267 SETTABLEKS                       R8 R7 K37 ["copyOn"]
      269 GETTABLEKS                       R8 R5 K38 ["copyChanged"]
      271 SETTABLEKS                       R8 R7 K38 ["copyChanged"]
      273 GETTABLEKS                       R8 R5 K39 ["commentOn"]
      275 SETTABLEKS                       R8 R7 K39 ["commentOn"]
      277 GETTABLEKS                       R8 R5 K40 ["isAssetPublic"]
      279 SETTABLEKS                       R8 R7 K40 ["isAssetPublic"]
      281 GETTABLEKS                       R8 R5 K41 ["iconFile"]
      283 SETTABLEKS                       R8 R7 K41 ["iconFile"]
      285 GETTABLEKS                       R8 R5 K42 ["assetMediaUpdateData"]
      287 SETTABLEKS                       R8 R7 K42 ["assetMediaUpdateData"]
      289 CALL                             R6 1 0
      290 JUMP                             ; [+187]
      291 GETUPVAL                         R6 5
      292 GETTABLEKS                       R6 R6 K6 ["FLOW_TYPE"]
      294 GETTABLEKS                       R6 R6 K15 ["UPLOAD_FLOW"]
      296 GETUPVAL                         R7 1
      297 GETTABLEKS                       R7 R7 K0 ["props"]
      299 GETTABLEKS                       R7 R7 K8 ["screenFlowType"]
      301 JUMPIFNOTEQ                      R6 R7 ; [+176]
      303 GETUPVAL                         R6 6
      304 GETUPVAL                         R8 1
      305 GETTABLEKS                       R8 R8 K0 ["props"]
      307 GETTABLEKS                       R8 R8 K16 ["assetTypeEnum"]
      309 GETTABLEKS                       R9 R5 K17 ["dataSharingEnabled"]
      311 GETTABLEKS                       R10 R5 K18 ["dataSharingToggled"]
      313 NAMECALL                         R6 R6 K19 ["getDataSharingLicenseTypes"]
      315 CALL                             R6 4 1
      316 GETUPVAL                         R7 1
      317 GETTABLEKS                       R7 R7 K0 ["props"]
      319 GETTABLEKS                       R7 R7 K20 ["dispatchUploadFlow"]
      321 DUPTABLE                         R8 K53 [{"networkInterface", "localization", "publishService", "ixp", "assetId", "groupId", "name", "description", "overrideAssetId", "copyOn", "commentOn", "status", "price", "iconFile", "selectedColor", "thumbnailCameraPreset", "thumbnailSkinColor", "assetMediaUpdateData", "dataSharingLicenseTypes", "dataSharingEnabled", "dataSharingToggled", "publishOnApprovalCreationContext"}]
      322 GETUPVAL                         R9 1
      323 GETTABLEKS                       R9 R9 K0 ["props"]
      325 GETTABLEKS                       R9 R9 K27 ["Network"]
      327 GETTABLEKS                       R9 R9 K28 ["networkInterface"]
      329 SETTABLEKS                       R9 R8 K28 ["networkInterface"]
      331 GETUPVAL                         R9 1
      332 GETTABLEKS                       R9 R9 K0 ["props"]
      334 GETTABLEKS                       R9 R9 K29 ["Localization"]
      336 SETTABLEKS                       R9 R8 K45 ["localization"]
      338 GETUPVAL                         R9 1
      339 GETTABLEKS                       R9 R9 K0 ["props"]
      341 GETTABLEKS                       R9 R9 K54 ["PublishService"]
      343 GETTABLEKS                       R9 R9 K46 ["publishService"]
      345 SETTABLEKS                       R9 R8 K46 ["publishService"]
      347 GETUPVAL                         R9 1
      348 GETTABLEKS                       R9 R9 K0 ["props"]
      350 GETTABLEKS                       R9 R9 K44 ["IXP"]
      352 SETTABLEKS                       R9 R8 K30 ["ixp"]
      354 GETUPVAL                         R9 1
      355 GETTABLEKS                       R9 R9 K0 ["props"]
      357 GETTABLEKS                       R9 R9 K31 ["assetId"]
      359 SETTABLEKS                       R9 R8 K31 ["assetId"]
      361 GETUPVAL                         R10 1
      362 GETTABLEKS                       R10 R10 K0 ["props"]
      364 GETTABLEKS                       R10 R10 K47 ["groupId"]
      366 JUMPIFNOT                        R10 ; [+16]
      367 GETUPVAL                         R10 1
      368 GETTABLEKS                       R10 R10 K0 ["props"]
      370 GETTABLEKS                       R10 R10 K47 ["groupId"]
      372 GETUPVAL                         R11 7
      373 GETTABLEKS                       R11 R11 K55 ["None"]
      375 JUMPIFEQ                         R10 R11 ; [+7]
      377 GETUPVAL                         R9 1
      378 GETTABLEKS                       R9 R9 K0 ["props"]
      380 GETTABLEKS                       R9 R9 K47 ["groupId"]
      382 JUMP                             ; [+1]
      383 LOADNIL                          R9
      384 SETTABLEKS                       R9 R8 K47 ["groupId"]
      386 GETTABLEKS                       R9 R5 K33 ["name"]
      388 SETTABLEKS                       R9 R8 K33 ["name"]
      390 GETTABLEKS                       R9 R5 K34 ["description"]
      392 SETTABLEKS                       R9 R8 K34 ["description"]
      394 GETTABLEKS                       R9 R5 K10 ["overrideAssetId"]
      396 SETTABLEKS                       R9 R8 K10 ["overrideAssetId"]
      398 GETTABLEKS                       R9 R5 K37 ["copyOn"]
      400 SETTABLEKS                       R9 R8 K37 ["copyOn"]
      402 GETTABLEKS                       R9 R5 K39 ["commentOn"]
      404 SETTABLEKS                       R9 R8 K39 ["commentOn"]
      406 GETTABLEKS                       R9 R5 K36 ["status"]
      408 SETTABLEKS                       R9 R8 K36 ["status"]
      410 GETTABLEKS                       R9 R5 K35 ["price"]
      412 SETTABLEKS                       R9 R8 K35 ["price"]
      414 GETTABLEKS                       R9 R5 K41 ["iconFile"]
      416 SETTABLEKS                       R9 R8 K41 ["iconFile"]
      418 GETTABLEKS                       R9 R5 K48 ["selectedColor"]
      420 SETTABLEKS                       R9 R8 K48 ["selectedColor"]
      422 GETUPVAL                         R10 8
      423 CALL                             R10 0 1
      424 JUMPIFNOT                        R10 ; [+3]
      425 GETTABLEKS                       R9 R5 K49 ["thumbnailCameraPreset"]
      427 JUMP                             ; [+1]
      428 LOADNIL                          R9
      429 SETTABLEKS                       R9 R8 K49 ["thumbnailCameraPreset"]
      431 GETUPVAL                         R10 9
      432 CALL                             R10 0 1
      433 JUMPIFNOT                        R10 ; [+3]
      434 GETTABLEKS                       R9 R5 K50 ["thumbnailSkinColor"]
      436 JUMP                             ; [+1]
      437 LOADNIL                          R9
      438 SETTABLEKS                       R9 R8 K50 ["thumbnailSkinColor"]
      440 GETTABLEKS                       R9 R5 K42 ["assetMediaUpdateData"]
      442 SETTABLEKS                       R9 R8 K42 ["assetMediaUpdateData"]
      444 SETTABLEKS                       R6 R8 K51 ["dataSharingLicenseTypes"]
      446 GETTABLEKS                       R9 R5 K17 ["dataSharingEnabled"]
      448 SETTABLEKS                       R9 R8 K17 ["dataSharingEnabled"]
      450 GETTABLEKS                       R9 R5 K18 ["dataSharingToggled"]
      452 SETTABLEKS                       R9 R8 K18 ["dataSharingToggled"]
      454 GETUPVAL                         R9 10
      455 GETTABLEKS                       R9 R9 K56 ["getPublishOnApprovalCreationContext"]
      457 GETTABLEKS                       R10 R5 K57 ["publishOnApprovalToggled"]
      459 GETUPVAL                         R11 1
      460 GETTABLEKS                       R11 R11 K0 ["props"]
      462 GETTABLEKS                       R11 R11 K58 ["hasPublishingPreferences"]
      464 GETUPVAL                         R12 1
      465 GETTABLEKS                       R12 R12 K0 ["props"]
      467 GETTABLEKS                       R12 R12 K59 ["hasPublishingFeePreview"]
      469 GETUPVAL                         R13 1
      470 GETTABLEKS                       R13 R13 K0 ["props"]
      472 GETTABLEKS                       R13 R13 K60 ["publishingFeePreview"]
      474 CALL                             R9 4 1
      475 SETTABLEKS                       R9 R8 K52 ["publishOnApprovalCreationContext"]
      477 CALL                             R7 1 0
      478 JUMPIFNOT                        R4 ; [+43]
      479 MOVE                             R6 R1
      480 MOVE                             R7 R3
      481 CALL                             R6 1 0
      482 GETUPVAL                         R6 1
      483 GETTABLEKS                       R6 R6 K0 ["props"]
      485 GETTABLEKS                       R6 R6 K22 ["isPackageAsset"]
      487 JUMPIFNOT                        R6 ; [+34]
      488 GETUPVAL                         R6 1
      489 GETTABLEKS                       R6 R6 K0 ["props"]
      491 GETTABLEKS                       R6 R6 K23 ["assetConfigData"]
      493 GETTABLEKS                       R7 R6 K24 ["Id"]
      495 GETTABLEKS                       R8 R3 K25 ["VersionItemSelect"]
      497 JUMPIFNOT                        R8 ; [+3]
      498 GETTABLEKS                       R9 R3 K25 ["VersionItemSelect"]
      500 GETTABLEN                        R8 R9 1
      501 JUMPIFNOT                        R7 ; [+20]
      502 GETUPVAL                         R9 1
      503 GETTABLEKS                       R9 R9 K0 ["props"]
      505 GETTABLEKS                       R9 R9 K26 ["dispatchPutPackagePermissionsRequest"]
      507 GETUPVAL                         R10 1
      508 GETTABLEKS                       R10 R10 K0 ["props"]
      510 GETTABLEKS                       R10 R10 K27 ["Network"]
      512 GETTABLEKS                       R10 R10 K28 ["networkInterface"]
      514 MOVE                             R11 R7
      515 MOVE                             R12 R8
      516 GETUPVAL                         R13 1
      517 GETTABLEKS                       R13 R13 K0 ["props"]
      519 GETTABLEKS                       R13 R13 K29 ["Localization"]
      521 CALL                             R9 4 0
      522 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_22:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 CALL                             R2 0 1
        3 JUMPIFNOT                        R2 ; [+19]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["shouldConfirmDiscard"]
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K1 ["props"]
       10 GETTABLEKS                       R3 R3 K2 ["changeTable"]
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K3 ["assetTypeEnum"]
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K1 ["props"]
       18 GETTABLEKS                       R5 R5 K4 ["screenFlowType"]
       20 CALL                             R2 3 1
       21 MOVE                             R1 R2
       22 JUMP                             ; [+42]
       23 GETUPVAL                         R2 2
       24 GETTABLEKS                       R2 R2 K1 ["props"]
       26 GETTABLEKS                       R2 R2 K2 ["changeTable"]
       28 JUMPIF                           R2 ; [+2]
       29 NEWTABLE                         R2 0 0
       31 GETIMPORT                        R4 K6 [next]
       33 MOVE                             R5 R2
       34 CALL                             R4 1 1
       35 JUMPIFNOTEQKNIL                  R4 ; [+2]
       37 LOADB                            R3 0 +1
       38 LOADB                            R3 1
       39 LOADB                            R4 0
       40 GETUPVAL                         R5 3
       41 GETTABLEKS                       R5 R5 K3 ["assetTypeEnum"]
       43 GETIMPORT                        R6 K10 [Enum.AssetType.Animation]
       45 JUMPIFNOTEQ                      R5 R6 ; [+15]
       47 GETUPVAL                         R5 2
       48 GETTABLEKS                       R5 R5 K1 ["props"]
       50 GETTABLEKS                       R5 R5 K4 ["screenFlowType"]
       52 GETUPVAL                         R6 4
       53 GETTABLEKS                       R6 R6 K11 ["FLOW_TYPE"]
       55 GETTABLEKS                       R6 R6 K12 ["DOWNLOAD_FLOW"]
       57 JUMPIFEQ                         R5 R6 ; [+2]
       59 LOADB                            R4 0 +1
       60 LOADB                            R4 1
       61 MOVE                             R5 R3
       62 JUMPIFNOT                        R5 ; [+1]
       63 NOT                              R5 R4
       64 MOVE                             R1 R5
       65 JUMPIFNOT                        R1 ; [+14]
       66 NEWCLOSURE                       R2 P0
       67 CAPTURE                          UPVAL U2
       68 JUMPIFNOT                        R0 ; [+6]
       69 GETUPVAL                         R3 2
       70 DUPTABLE                         R5 K15 [{["isShowChangeDiscardMessageBox"] = True}]
       71 NAMECALL                         R3 R3 K16 ["setState"]
       73 CALL                             R3 2 0
       74 RETURN                           R0 0
       75 GETIMPORT                        R3 K18 [spawn]
       77 MOVE                             R4 R2
       78 CALL                             R3 1 0
       79 RETURN                           R0 0
       80 GETUPVAL                         R2 2
       81 GETTABLEKS                       R2 R2 K1 ["props"]
       83 GETTABLEKS                       R2 R2 K19 ["onClose"]
       85 CALL                             R2 0 0
       86 GETIMPORT                        R2 K21 [game]
       88 LOADK                            R4 K22 ["StudioAssetService"]
       89 NAMECALL                         R2 R2 K23 ["GetService"]
       91 CALL                             R2 2 1
       92 LOADB                            R4 0
       93 NAMECALL                         R2 R2 K24 ["FireOnUGCSubmitCompleted"]
       95 CALL                             R2 2 0
       96 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tryCancel"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tryCancel"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_26:
        0 JUMPIFNOTEQKS                    R1 K0 ["yes"] ; [+48]
        2 GETUPVAL                         R2 0
        3 JUMPIFNOT                        R2 ; [+23]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["props"]
        7 GETTABLEKS                       R2 R2 K2 ["changeTable"]
        9 JUMPIFNOT                        R2 ; [+17]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K1 ["props"]
       13 GETTABLEKS                       R2 R2 K2 ["changeTable"]
       15 GETTABLEKS                       R2 R2 K3 ["VersionDescriptionSave"]
       17 JUMPIFNOT                        R2 ; [+9]
       18 GETUPVAL                         R2 2
       19 GETTABLEKS                       R2 R2 K4 ["onPackageNoteCanceled"]
       21 GETUPVAL                         R3 1
       22 GETTABLEKS                       R3 R3 K1 ["props"]
       24 GETTABLEKS                       R3 R3 K5 ["assetId"]
       26 CALL                             R2 1 0
       27 GETUPVAL                         R2 1
       28 GETTABLEKS                       R2 R2 K1 ["props"]
       30 GETTABLEKS                       R2 R2 K6 ["Focus"]
       32 NAMECALL                         R2 R2 K7 ["get"]
       34 CALL                             R2 1 1
       35 LOADB                            R3 0
       36 SETTABLEKS                       R3 R2 K8 ["Enabled"]
       38 GETIMPORT                        R3 K10 [game]
       40 LOADK                            R5 K11 ["StudioAssetService"]
       41 NAMECALL                         R3 R3 K12 ["GetService"]
       43 CALL                             R3 2 1
       44 LOADB                            R5 1
       45 NAMECALL                         R3 R3 K13 ["FireOnUGCSubmitCompleted"]
       47 CALL                             R3 2 0
       48 RETURN                           R0 0
       49 GETUPVAL                         R2 1
       50 DUPTABLE                         R4 K16 [{["isShowChangeDiscardMessageBox"] = False}]
       51 NAMECALL                         R2 R2 K17 ["setState"]
       53 CALL                             R2 2 0
       54 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["props"]
        3 GETTABLEKS                       R3 R3 K1 ["assetConfigData"]
        5 JUMPIFNOT                        R3 ; [+7]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K0 ["props"]
        9 GETTABLEKS                       R3 R3 K1 ["assetConfigData"]
       11 GETTABLE                         R2 R3 R0
       12 JUMPIF                           R2 ; [+1]
       13 MOVE                             R2 R1
       14 RETURN                           R2 1

PROTO_28:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["makeChangeRequest"]
        5 LOADK                            R2 K2 ["AssetConfigName"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K0 ["props"]
        9 GETTABLEKS                       R4 R4 K3 ["assetConfigData"]
       11 JUMPIFNOT                        R4 ; [+8]
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K0 ["props"]
       15 GETTABLEKS                       R4 R4 K3 ["assetConfigData"]
       17 GETTABLEKS                       R3 R4 K4 ["Name"]
       19 JUMPIF                           R3 ; [+1]
       20 LOADK                            R3 K5 [""]
       21 MOVE                             R4 R0
       22 CALL                             R1 3 0
       23 GETUPVAL                         R1 0
       24 DUPTABLE                         R3 K9 [{["name"], ["showNameRequiredError"] = False}]
       25 SETTABLEKS                       R0 R3 K6 ["name"]
       27 NAMECALL                         R1 R1 K10 ["setState"]
       29 CALL                             R1 2 0
       30 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["makeChangeRequest"]
        5 LOADK                            R2 K2 ["AssetConfigDesc"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K0 ["props"]
        9 GETTABLEKS                       R4 R4 K3 ["assetConfigData"]
       11 JUMPIFNOT                        R4 ; [+8]
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K0 ["props"]
       15 GETTABLEKS                       R4 R4 K3 ["assetConfigData"]
       17 GETTABLEKS                       R3 R4 K4 ["Description"]
       19 JUMPIF                           R3 ; [+1]
       20 LOADK                            R3 K5 [""]
       21 MOVE                             R4 R0
       22 CALL                             R1 3 0
       23 GETUPVAL                         R1 0
       24 DUPTABLE                         R3 K9 [{["description"], ["showDescriptionRequiredError"] = False}]
       25 SETTABLEKS                       R0 R3 K6 ["description"]
       27 NAMECALL                         R1 R1 K10 ["setState"]
       29 CALL                             R1 2 0
       30 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["makeChangeRequest"]
        5 LOADK                            R2 K2 ["AssetConfigStatus"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K0 ["props"]
        9 GETTABLEKS                       R4 R4 K3 ["assetConfigData"]
       11 JUMPIFNOT                        R4 ; [+8]
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K0 ["props"]
       15 GETTABLEKS                       R4 R4 K3 ["assetConfigData"]
       17 GETTABLEKS                       R3 R4 K4 ["Status"]
       19 JUMPIF                           R3 ; [+1]
       20 LOADNIL                          R3
       21 MOVE                             R4 R0
       22 CALL                             R1 3 0
       23 GETUPVAL                         R1 0
       24 DUPTABLE                         R3 K6 [{"status"}]
       25 SETTABLEKS                       R0 R3 K5 ["status"]
       27 NAMECALL                         R1 R1 K7 ["setState"]
       29 CALL                             R1 2 0
       30 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["makeChangeRequest"]
        5 LOADK                            R2 K2 ["AssetConfigPrice"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K0 ["props"]
        9 GETTABLEKS                       R4 R4 K3 ["assetConfigData"]
       11 JUMPIFNOT                        R4 ; [+8]
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K0 ["props"]
       15 GETTABLEKS                       R4 R4 K3 ["assetConfigData"]
       17 GETTABLEKS                       R3 R4 K4 ["Price"]
       19 JUMPIF                           R3 ; [+1]
       20 LOADNIL                          R3
       21 MOVE                             R4 R0
       22 CALL                             R1 3 0
       23 GETUPVAL                         R1 0
       24 DUPTABLE                         R3 K6 [{"price"}]
       25 SETTABLEKS                       R0 R3 K5 ["price"]
       27 NAMECALL                         R1 R1 K7 ["setState"]
       29 CALL                             R1 2 0
       30 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 DUPTABLE                         R2 K2 [{[1] = False}]
        6 NAMECALL                         R0 R0 K3 ["setState"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+8]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["canOfferPublishOnApproval"]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["props"]
        9 CALL                             R0 1 -1
       10 RETURN                           R0 -1
       11 GETUPVAL                         R0 3
       12 CALL                             R0 0 1
       13 JUMPIF                           R0 ; [+2]
       14 LOADB                            R0 0
       15 RETURN                           R0 1
       16 LOADB                            R0 0
       17 GETUPVAL                         R1 4
       18 GETTABLEKS                       R1 R1 K2 ["FLOW_TYPE"]
       20 GETTABLEKS                       R1 R1 K3 ["UPLOAD_FLOW"]
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R2 R2 K1 ["props"]
       25 GETTABLEKS                       R2 R2 K4 ["screenFlowType"]
       27 JUMPIFNOTEQ                      R1 R2 ; [+32]
       29 GETUPVAL                         R0 5
       30 GETTABLEKS                       R0 R0 K5 ["canAutoPublishAvatarAssetType"]
       32 GETUPVAL                         R1 2
       33 GETTABLEKS                       R1 R1 K1 ["props"]
       35 GETTABLEKS                       R1 R1 K6 ["assetTypeEnum"]
       37 CALL                             R0 1 1
       38 JUMPIFNOT                        R0 ; [+21]
       39 LOADB                            R0 0
       40 GETUPVAL                         R1 6
       41 GETTABLEKS                       R1 R1 K7 ["isEmissiveFromAttributes"]
       43 GETUPVAL                         R2 2
       44 GETTABLEKS                       R2 R2 K1 ["props"]
       46 GETTABLEKS                       R2 R2 K8 ["specialAttributes"]
       48 CALL                             R1 1 1
       49 JUMPIFEQKB                       R1 TRUE ; [+10]
       51 GETUPVAL                         R1 2
       52 GETTABLEKS                       R1 R1 K1 ["props"]
       54 GETTABLEKS                       R1 R1 K9 ["isUploadFeeEnabled"]
       56 JUMPIFEQKB                       R1 TRUE ; [+2]
       58 LOADB                            R0 0 +1
       59 LOADB                            R0 1
       60 RETURN                           R0 1

PROTO_34:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+11]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["getPublishInfo"]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["props"]
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K2 ["state"]
       12 CALL                             R0 2 -1
       13 RETURN                           R0 -1
       14 GETUPVAL                         R0 3
       15 CALL                             R0 0 1
       16 JUMPIF                           R0 ; [+2]
       17 LOADNIL                          R0
       18 RETURN                           R0 1
       19 DUPTABLE                         R0 K8 [{"publishOnApprovalEnabled", "publishOnApprovalToggled", "hasPublishingPreferences", "hasPublishingFeePreview", "publishingFeePreview"}]
       20 GETUPVAL                         R1 2
       21 GETTABLEKS                       R1 R1 K9 ["canOfferPublishOnApproval"]
       23 CALL                             R1 0 1
       24 SETTABLEKS                       R1 R0 K3 ["publishOnApprovalEnabled"]
       26 GETUPVAL                         R1 2
       27 GETTABLEKS                       R1 R1 K2 ["state"]
       29 GETTABLEKS                       R1 R1 K4 ["publishOnApprovalToggled"]
       31 SETTABLEKS                       R1 R0 K4 ["publishOnApprovalToggled"]
       33 GETUPVAL                         R1 2
       34 GETTABLEKS                       R1 R1 K1 ["props"]
       36 GETTABLEKS                       R1 R1 K5 ["hasPublishingPreferences"]
       38 SETTABLEKS                       R1 R0 K5 ["hasPublishingPreferences"]
       40 GETUPVAL                         R1 2
       41 GETTABLEKS                       R1 R1 K1 ["props"]
       43 GETTABLEKS                       R1 R1 K6 ["hasPublishingFeePreview"]
       45 SETTABLEKS                       R1 R0 K6 ["hasPublishingFeePreview"]
       47 GETUPVAL                         R1 2
       48 GETTABLEKS                       R1 R1 K1 ["props"]
       50 GETTABLEKS                       R1 R1 K7 ["publishingFeePreview"]
       52 SETTABLEKS                       R1 R0 K7 ["publishingFeePreview"]
       54 RETURN                           R0 1

PROTO_35:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["publishingPreferencesGeneration"]
        4 JUMPIFEQ                         R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_36:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["canOfferPublishOnApproval"]
        7 CALL                             R1 0 1
        8 JUMPIF                           R1 ; [+1]
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R2 R1 K1 ["publishingPreferencesGeneration"]
       13 ADDK                             R2 R2 K2 [1]
       14 SETTABLEKS                       R2 R1 K1 ["publishingPreferencesGeneration"]
       16 GETUPVAL                         R1 1
       17 GETTABLEKS                       R1 R1 K1 ["publishingPreferencesGeneration"]
       19 GETUPVAL                         R2 1
       20 GETTABLEKS                       R2 R2 K3 ["props"]
       22 GETTABLEKS                       R2 R2 K4 ["clearPublishingPreferences"]
       24 CALL                             R2 0 0
       25 GETUPVAL                         R2 1
       26 GETTABLEKS                       R2 R2 K3 ["props"]
       28 GETTABLEKS                       R2 R2 K5 ["getPublishingPreferences"]
       30 GETUPVAL                         R3 1
       31 GETTABLEKS                       R3 R3 K3 ["props"]
       33 GETTABLEKS                       R3 R3 K6 ["Network"]
       35 GETTABLEKS                       R3 R3 K7 ["networkInterface"]
       37 MOVE                             R4 R0
       38 NEWCLOSURE                       R5 P0
       39 CAPTURE                          VAL R1
       40 CAPTURE                          UPVAL U1
       41 CALL                             R2 3 0
       42 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["assetTypeEnum"]
        5 GETUPVAL                         R2 1
        6 JUMPIFEQ                         R1 R2 ; [+2]
        8 LOADB                            R0 0 +1
        9 LOADB                            R0 1
       10 RETURN                           R0 1

PROTO_38:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["canOfferPublishOnApproval"]
        7 CALL                             R1 0 1
        8 JUMPIF                           R1 ; [+1]
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K1 ["props"]
       13 GETTABLEKS                       R1 R1 K2 ["clearPublishingFeePreview"]
       15 CALL                             R1 0 0
       16 GETUPVAL                         R1 1
       17 GETTABLEKS                       R1 R1 K1 ["props"]
       19 GETTABLEKS                       R1 R1 K3 ["getPublishingFeePreview"]
       21 GETUPVAL                         R2 1
       22 GETTABLEKS                       R2 R2 K1 ["props"]
       24 GETTABLEKS                       R2 R2 K4 ["Network"]
       26 GETTABLEKS                       R2 R2 K5 ["networkInterface"]
       28 MOVE                             R3 R0
       29 NEWCLOSURE                       R4 P0
       30 CAPTURE                          UPVAL U1
       31 CAPTURE                          VAL R0
       32 CALL                             R1 3 0
       33 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["assetConfigData"]
        5 GETTABLEKS                       R2 R2 K2 ["Creator"]
        7 JUMPIF                           R2 ; [+2]
        8 NEWTABLE                         R2 0 0
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K0 ["props"]
       13 GETTABLEKS                       R3 R3 K3 ["makeChangeRequest"]
       15 LOADK                            R4 K4 ["AssetConfigOwner"]
       16 GETTABLEKS                       R6 R2 K6 ["type"]
       18 ORK                              R5 R6 K5 [1]
       19 MOVE                             R6 R0
       20 CALL                             R3 3 0
       21 GETUPVAL                         R3 1
       22 GETTABLEKS                       R3 R3 K7 ["None"]
       24 LOADB                            R4 0
       25 GETTABLEKS                       R5 R1 K8 ["creatorType"]
       27 JUMPIFNOTEQKS                    R5 K9 ["Group"] ; [+4]
       29 GETTABLEKS                       R3 R1 K10 ["creatorId"]
       31 LOADB                            R4 1
       32 GETUPVAL                         R5 1
       33 GETTABLEKS                       R5 R5 K11 ["Dictionary"]
       35 GETTABLEKS                       R5 R5 K12 ["join"]
       37 GETUPVAL                         R6 0
       38 GETTABLEKS                       R6 R6 K13 ["state"]
       40 GETTABLEKS                       R6 R6 K14 ["owner"]
       42 JUMPIF                           R6 ; [+2]
       43 NEWTABLE                         R6 0 0
       45 DUPTABLE                         R7 K16 [{"typeId"}]
       46 SETTABLEKS                       R0 R7 K15 ["typeId"]
       48 CALL                             R5 2 1
       49 GETUPVAL                         R6 0
       50 GETTABLEKS                       R6 R6 K0 ["props"]
       52 GETTABLEKS                       R6 R6 K17 ["setOwner"]
       54 MOVE                             R7 R5
       55 MOVE                             R8 R3
       56 CALL                             R6 2 0
       57 GETUPVAL                         R6 0
       58 GETTABLEKS                       R6 R6 K18 ["clearPublishOnApprovalOptIn"]
       60 CALL                             R6 0 0
       61 GETUPVAL                         R6 0
       62 GETTABLEKS                       R6 R6 K19 ["fetchPublishingPreferences"]
       64 JUMPIFNOT                        R4 ; [+2]
       65 MOVE                             R7 R3
       66 JUMP                             ; [+1]
       67 LOADNIL                          R7
       68 CALL                             R6 1 0
       69 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["dispatchCheckAvatarItemDependencies"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["Network"]
        6 GETTABLEKS                       R1 R1 K2 ["networkInterface"]
        8 GETUPVAL                         R2 1
        9 GETUPVAL                         R3 2
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["instances"]
        5 JUMPIFNOT                        R1 ; [+3]
        6 GETTABLEKS                       R2 R0 K1 ["instances"]
        8 GETTABLEN                        R1 R2 1
        9 JUMPIF                           R1 ; [+1]
       10 RETURN                           R0 0
       11 DUPTABLE                         R2 K6 [{"publishService", "pluginGuiService", "contentProvider", "assetAccessController"}]
       12 GETTABLEKS                       R3 R0 K7 ["PublishService"]
       14 GETTABLEKS                       R3 R3 K2 ["publishService"]
       16 SETTABLEKS                       R3 R2 K2 ["publishService"]
       18 GETTABLEKS                       R3 R0 K8 ["PluginGuiService"]
       20 GETTABLEKS                       R3 R3 K3 ["pluginGuiService"]
       22 SETTABLEKS                       R3 R2 K3 ["pluginGuiService"]
       24 GETTABLEKS                       R3 R0 K9 ["ContentProvider"]
       26 GETTABLEKS                       R3 R3 K4 ["contentProvider"]
       28 SETTABLEKS                       R3 R2 K4 ["contentProvider"]
       30 GETUPVAL                         R3 1
       31 GETTABLEKS                       R4 R0 K10 ["Plugin"]
       33 NAMECALL                         R4 R4 K11 ["get"]
       35 CALL                             R4 1 -1
       36 CALL                             R3 -1 1
       37 SETTABLEKS                       R3 R2 K5 ["assetAccessController"]
       39 GETIMPORT                        R3 K14 [task.spawn]
       41 NEWCLOSURE                       R4 P0
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R1
       44 CAPTURE                          VAL R2
       45 CALL                             R3 1 0
       46 RETURN                           R0 0

PROTO_42:
        0 DUPTABLE                         R1 K1 [{"dataSharingToggled"}]
        1 GETTABLEKS                       R3 R0 K0 ["dataSharingToggled"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["dataSharingToggled"]
        6 RETURN                           R1 1

PROTO_43:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_42]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_44:
        0 DUPTABLE                         R1 K1 [{"publishOnApprovalToggled"}]
        1 GETTABLEKS                       R3 R0 K0 ["publishOnApprovalToggled"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["publishOnApprovalToggled"]
        6 RETURN                           R1 1

PROTO_45:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 DUPCLOSURE                       R2 K0 [PROTO_44]
        6 NAMECALL                         R0 R0 K1 ["setState"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_46:
        0 JUMPIFNOTEQKNIL                  R1 ; [+2]
        2 LOADB                            R1 1
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K0 ["state"]
        6 GETTABLEKS                       R2 R2 K1 ["status"]
        8 GETUPVAL                         R3 0
        9 DUPTABLE                         R5 K4 [{"copyChanged", "copyOn", "status"}]
       10 SETTABLEKS                       R1 R5 K2 ["copyChanged"]
       12 SETTABLEKS                       R0 R5 K3 ["copyOn"]
       14 SETTABLEKS                       R2 R5 K1 ["status"]
       16 NAMECALL                         R3 R3 K5 ["setState"]
       18 CALL                             R3 2 0
       19 LOADNIL                          R3
       20 GETUPVAL                         R4 1
       21 CALL                             R4 0 1
       22 JUMPIFNOT                        R4 ; [+9]
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K6 ["getOriginalCopyingAllowed"]
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K7 ["props"]
       29 CALL                             R4 1 1
       30 MOVE                             R3 R4
       31 JUMP                             ; [+21]
       32 GETUPVAL                         R4 0
       33 GETTABLEKS                       R4 R4 K7 ["props"]
       35 GETTABLEKS                       R4 R4 K9 ["assetConfigData"]
       37 GETTABLEKS                       R4 R4 K10 ["IsCopyingAllowed"]
       39 ORK                              R3 R4 K8 [False]
       40 GETUPVAL                         R4 0
       41 GETTABLEKS                       R4 R4 K7 ["props"]
       43 GETTABLEKS                       R4 R4 K11 ["fiatProduct"]
       45 JUMPIFNOT                        R4 ; [+7]
       46 GETUPVAL                         R4 0
       47 GETTABLEKS                       R4 R4 K7 ["props"]
       49 GETTABLEKS                       R4 R4 K11 ["fiatProduct"]
       51 GETTABLEKS                       R3 R4 K12 ["purchasable"]
       53 GETUPVAL                         R4 0
       54 GETTABLEKS                       R4 R4 K7 ["props"]
       56 GETTABLEKS                       R4 R4 K13 ["makeChangeRequest"]
       58 LOADK                            R5 K14 ["AssetConfigCopy"]
       59 MOVE                             R6 R3
       60 MOVE                             R7 R0
       61 CALL                             R4 3 0
       62 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"commentOn"}]
        2 SETTABLEKS                       R0 R3 K0 ["commentOn"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K3 ["props"]
       10 GETTABLEKS                       R1 R1 K4 ["makeChangeRequest"]
       12 LOADK                            R2 K5 ["AssetConfigComment"]
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K3 ["props"]
       16 GETTABLEKS                       R4 R4 K7 ["assetConfigData"]
       18 GETTABLEKS                       R4 R4 K8 ["EnableComments"]
       20 ORK                              R3 R4 K6 [False]
       21 MOVE                             R4 R0
       22 CALL                             R1 3 0
       23 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["updateStore"]
        5 DUPTABLE                         R2 K3 [{"deleteLocal"}]
        6 SETTABLEKS                       R0 R2 K2 ["deleteLocal"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["props"]
        3 GETTABLEKS                       R4 R4 K1 ["updateStore"]
        5 DUPTABLE                         R5 K6 [{"animationPackType", "animationPackSubName", "animationPackWeight", "animationPackParentModelName"}]
        6 MOVE                             R6 R0
        7 JUMPIF                           R6 ; [+3]
        8 GETUPVAL                         R6 1
        9 GETTABLEKS                       R6 R6 K7 ["None"]
       11 SETTABLEKS                       R6 R5 K2 ["animationPackType"]
       13 MOVE                             R6 R1
       14 JUMPIF                           R6 ; [+3]
       15 GETUPVAL                         R6 1
       16 GETTABLEKS                       R6 R6 K7 ["None"]
       18 SETTABLEKS                       R6 R5 K3 ["animationPackSubName"]
       20 MOVE                             R6 R2
       21 JUMPIF                           R6 ; [+3]
       22 GETUPVAL                         R6 1
       23 GETTABLEKS                       R6 R6 K7 ["None"]
       25 SETTABLEKS                       R6 R5 K4 ["animationPackWeight"]
       27 MOVE                             R6 R3
       28 JUMPIF                           R6 ; [+3]
       29 GETUPVAL                         R6 1
       30 GETTABLEKS                       R6 R6 K7 ["None"]
       32 SETTABLEKS                       R6 R5 K5 ["animationPackParentModelName"]
       34 CALL                             R4 1 0
       35 RETURN                           R0 0

PROTO_50:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["updateStore"]
        5 DUPTABLE                         R2 K3 [{"animationSectionValid"}]
        6 SETTABLEKS                       R0 R2 K2 ["animationSectionValid"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K3 [{[1], ["showColorPickerRequiredError"] = False}]
        2 SETTABLEKS                       R0 R3 K0 ["selectedColor"]
        4 NAMECALL                         R1 R1 K4 ["setState"]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K5 ["setThumbnailSkinColor"]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K6 ["props"]
       13 GETTABLEKS                       R2 R2 K7 ["Plugin"]
       15 NAMECALL                         R2 R2 K8 ["get"]
       17 CALL                             R2 1 1
       18 MOVE                             R3 R0
       19 CALL                             R1 2 0
       20 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+64]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["state"]
        6 GETTABLEKS                       R3 R3 K1 ["versionsOpenInputKey"]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K0 ["state"]
       11 GETTABLEKS                       R4 R4 K2 ["versionsRootItems"]
       13 GETUPVAL                         R5 2
       14 GETTABLEKS                       R5 R5 K3 ["getOpenInputKey"]
       16 MOVE                             R6 R3
       17 MOVE                             R7 R0
       18 CALL                             R5 2 1
       19 GETUPVAL                         R6 3
       20 JUMPIFNOT                        R6 ; [+20]
       21 GETUPVAL                         R6 2
       22 GETTABLEKS                       R6 R6 K4 ["shouldTrackDiscard"]
       24 MOVE                             R7 R4
       25 MOVE                             R8 R3
       26 MOVE                             R9 R1
       27 MOVE                             R10 R2
       28 CALL                             R6 4 1
       29 JUMPIFNOT                        R6 ; [+11]
       30 GETUPVAL                         R6 4
       31 GETTABLEKS                       R6 R6 K5 ["onPackageNoteDiscarded"]
       33 GETUPVAL                         R7 1
       34 GETTABLEKS                       R7 R7 K6 ["props"]
       36 GETTABLEKS                       R7 R7 K7 ["assetId"]
       38 MOVE                             R8 R3
       39 MOVE                             R9 R1
       40 CALL                             R6 3 0
       41 GETUPVAL                         R6 2
       42 GETTABLEKS                       R6 R6 K8 ["shouldSaveDescription"]
       44 MOVE                             R7 R4
       45 MOVE                             R8 R3
       46 MOVE                             R9 R1
       47 MOVE                             R10 R2
       48 CALL                             R6 4 1
       49 JUMPIFNOT                        R6 ; [+8]
       50 GETUPVAL                         R6 1
       51 GETTABLEKS                       R6 R6 K9 ["versionsSaveInput"]
       53 MOVE                             R7 R1
       54 MOVE                             R8 R3
       55 MOVE                             R9 R5
       56 CALL                             R6 3 0
       57 RETURN                           R0 0
       58 JUMPIFNOT                        R5 ; [+7]
       59 GETUPVAL                         R6 1
       60 DUPTABLE                         R8 K10 [{"versionsOpenInputKey"}]
       61 SETTABLEKS                       R5 R8 K1 ["versionsOpenInputKey"]
       63 NAMECALL                         R6 R6 K11 ["setState"]
       65 CALL                             R6 2 0
       66 RETURN                           R0 0
       67 GETUPVAL                         R3 1
       68 GETTABLEKS                       R3 R3 K0 ["state"]
       70 GETTABLEKS                       R3 R3 K1 ["versionsOpenInputKey"]
       72 LOADNIL                          R4
       73 JUMPIFEQKNIL                     R0 ; [+3]
       75 JUMPIFNOTEQ                      R3 R0 ; [+3]
       77 JUMPIFNOTEQKNIL                  R3 ; [+2]
       79 MOVE                             R4 R0
       80 GETUPVAL                         R5 3
       81 JUMPIFNOT                        R5 ; [+46]
       82 JUMPIFNOT                        R2 ; [+45]
       83 GETUPVAL                         R5 1
       84 GETTABLEKS                       R5 R5 K0 ["state"]
       86 GETTABLEKS                       R5 R5 K2 ["versionsRootItems"]
       88 JUMPIFNOT                        R5 ; [+39]
       89 GETUPVAL                         R6 1
       90 GETTABLEKS                       R6 R6 K0 ["state"]
       92 GETTABLEKS                       R6 R6 K2 ["versionsRootItems"]
       94 GETTABLE                         R5 R6 R3
       95 JUMPIFNOT                        R5 ; [+32]
       96 GETUPVAL                         R6 1
       97 GETTABLEKS                       R6 R6 K0 ["state"]
       99 GETTABLEKS                       R6 R6 K2 ["versionsRootItems"]
      101 GETTABLE                         R5 R6 R3
      102 GETTABLEKS                       R5 R5 K12 ["descriptionColumn"]
      104 JUMPIFNOT                        R5 ; [+23]
      105 GETUPVAL                         R6 1
      106 GETTABLEKS                       R6 R6 K0 ["state"]
      108 GETTABLEKS                       R6 R6 K2 ["versionsRootItems"]
      110 GETTABLE                         R5 R6 R3
      111 GETTABLEKS                       R5 R5 K12 ["descriptionColumn"]
      113 GETTABLEKS                       R5 R5 K13 ["versionDescription"]
      115 JUMPIFEQ                         R1 R5 ; [+12]
      117 GETUPVAL                         R5 4
      118 GETTABLEKS                       R5 R5 K5 ["onPackageNoteDiscarded"]
      120 GETUPVAL                         R6 1
      121 GETTABLEKS                       R6 R6 K6 ["props"]
      123 GETTABLEKS                       R6 R6 K7 ["assetId"]
      125 MOVE                             R7 R3
      126 MOVE                             R8 R1
      127 CALL                             R5 3 0
      128 JUMPIF                           R2 ; [+27]
      129 GETUPVAL                         R6 1
      130 GETTABLEKS                       R6 R6 K0 ["state"]
      132 GETTABLEKS                       R6 R6 K2 ["versionsRootItems"]
      134 GETTABLE                         R5 R6 R3
      135 JUMPIFNOT                        R5 ; [+20]
      136 GETUPVAL                         R6 1
      137 GETTABLEKS                       R6 R6 K0 ["state"]
      139 GETTABLEKS                       R6 R6 K2 ["versionsRootItems"]
      141 GETTABLE                         R5 R6 R3
      142 GETTABLEKS                       R5 R5 K12 ["descriptionColumn"]
      144 GETTABLEKS                       R5 R5 K13 ["versionDescription"]
      146 JUMPIFEQ                         R1 R5 ; [+9]
      148 GETUPVAL                         R5 1
      149 GETTABLEKS                       R5 R5 K9 ["versionsSaveInput"]
      151 MOVE                             R6 R1
      152 MOVE                             R7 R3
      153 MOVE                             R8 R4
      154 CALL                             R5 3 0
      155 RETURN                           R0 0
      156 JUMPIFNOT                        R4 ; [+7]
      157 GETUPVAL                         R5 1
      158 DUPTABLE                         R7 K10 [{"versionsOpenInputKey"}]
      159 SETTABLEKS                       R4 R7 K1 ["versionsOpenInputKey"]
      161 NAMECALL                         R5 R5 K11 ["setState"]
      163 CALL                             R5 2 0
      164 RETURN                           R0 0

PROTO_53:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["state"]
        3 GETTABLEKS                       R5 R5 K1 ["versionsRootItems"]
        5 GETUPVAL                         R6 1
        6 CALL                             R6 0 1
        7 JUMPIFNOT                        R6 ; [+43]
        8 GETTABLE                         R6 R5 R1
        9 JUMPIFNOT                        R6 ; [+32]
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K2 ["props"]
       13 GETTABLEKS                       R6 R6 K3 ["changeTable"]
       15 GETTABLEKS                       R6 R6 K4 ["VersionDescriptionSave"]
       17 JUMPIF                           R6 ; [+2]
       18 NEWTABLE                         R6 0 0
       20 GETUPVAL                         R7 2
       21 GETTABLEKS                       R7 R7 K5 ["withDescription"]
       23 MOVE                             R8 R6
       24 MOVE                             R9 R1
       25 MOVE                             R10 R0
       26 CALL                             R7 3 1
       27 GETUPVAL                         R8 0
       28 GETTABLEKS                       R8 R8 K2 ["props"]
       30 GETTABLEKS                       R8 R8 K6 ["makeChangeRequest"]
       32 LOADK                            R9 K4 ["VersionDescriptionSave"]
       33 MOVE                             R10 R6
       34 MOVE                             R11 R7
       35 GETUPVAL                         R12 3
       36 CALL                             R8 4 0
       37 GETTABLE                         R8 R5 R1
       38 GETTABLEKS                       R8 R8 K7 ["descriptionColumn"]
       40 SETTABLEKS                       R0 R8 K8 ["versionDescription"]
       42 GETUPVAL                         R6 0
       43 GETTABLEKS                       R6 R6 K9 ["versionsSetStates"]
       45 MOVE                             R7 R5
       46 MOVE                             R8 R2
       47 MOVE                             R9 R3
       48 MOVE                             R10 R4
       49 CALL                             R6 4 0
       50 RETURN                           R0 0
       51 GETTABLE                         R6 R5 R1
       52 JUMPIFNOT                        R6 ; [+37]
       53 GETUPVAL                         R7 0
       54 GETTABLEKS                       R7 R7 K2 ["props"]
       56 GETTABLEKS                       R7 R7 K3 ["changeTable"]
       58 GETTABLEKS                       R7 R7 K4 ["VersionDescriptionSave"]
       60 JUMPIFNOT                        R7 ; [+8]
       61 GETUPVAL                         R6 0
       62 GETTABLEKS                       R6 R6 K2 ["props"]
       64 GETTABLEKS                       R6 R6 K3 ["changeTable"]
       66 GETTABLEKS                       R6 R6 K4 ["VersionDescriptionSave"]
       68 JUMP                             ; [+2]
       69 NEWTABLE                         R6 0 0
       71 GETUPVAL                         R7 4
       72 MOVE                             R8 R6
       73 CALL                             R7 1 1
       74 SETTABLE                         R0 R7 R1
       75 GETUPVAL                         R8 0
       76 GETTABLEKS                       R8 R8 K2 ["props"]
       78 GETTABLEKS                       R8 R8 K6 ["makeChangeRequest"]
       80 LOADK                            R9 K4 ["VersionDescriptionSave"]
       81 MOVE                             R10 R6
       82 MOVE                             R11 R7
       83 GETUPVAL                         R12 3
       84 CALL                             R8 4 0
       85 GETTABLE                         R8 R5 R1
       86 GETTABLEKS                       R8 R8 K7 ["descriptionColumn"]
       88 SETTABLEKS                       R0 R8 K8 ["versionDescription"]
       90 GETUPVAL                         R6 0
       91 GETTABLEKS                       R6 R6 K9 ["versionsSetStates"]
       93 MOVE                             R7 R5
       94 MOVE                             R8 R2
       95 MOVE                             R9 R3
       96 MOVE                             R10 R4
       97 CALL                             R6 4 0
       98 RETURN                           R0 0

PROTO_54:
        0 GETUPVAL                         R4 0
        1 CALL                             R4 0 1
        2 JUMPIFNOT                        R4 ; [+18]
        3 GETUPVAL                         R4 1
        4 GETUPVAL                         R6 2
        5 GETTABLEKS                       R6 R6 K0 ["getStatePatch"]
        7 MOVE                             R7 R0
        8 MOVE                             R8 R1
        9 MOVE                             R9 R2
       10 MOVE                             R10 R3
       11 GETUPVAL                         R11 1
       12 GETTABLEKS                       R11 R11 K1 ["state"]
       14 GETTABLEKS                       R11 R11 K2 ["versionsPageIndex"]
       16 CALL                             R6 5 -1
       17 NAMECALL                         R4 R4 K3 ["setState"]
       19 CALL                             R4 -1 0
       20 RETURN                           R0 0
       21 DUPTABLE                         R4 K6 [{"versionsPageRootItems", "versionsRootItems"}]
       22 GETUPVAL                         R5 1
       23 JUMPIFNOT                        R2 ; [+2]
       24 MOVE                             R7 R2
       25 JUMP                             ; [+5]
       26 GETUPVAL                         R7 1
       27 GETTABLEKS                       R7 R7 K1 ["state"]
       29 GETTABLEKS                       R7 R7 K2 ["versionsPageIndex"]
       31 JUMPIFNOT                        R3 ; [+2]
       32 MOVE                             R8 R3
       33 JUMP                             ; [+3]
       34 GETUPVAL                         R8 3
       35 GETTABLEKS                       R8 R8 K7 ["VERSIONS_ROWS_PER_PAGE"]
       37 NAMECALL                         R5 R5 K8 ["versionsGetPageRootItems"]
       39 CALL                             R5 3 1
       40 SETTABLEKS                       R5 R4 K4 ["versionsPageRootItems"]
       42 SETTABLEKS                       R0 R4 K5 ["versionsRootItems"]
       44 JUMPIFNOT                        R1 ; [+2]
       45 SETTABLEKS                       R1 R4 K9 ["versionsOpenInputKey"]
       47 JUMPIFNOT                        R2 ; [+2]
       48 SETTABLEKS                       R2 R4 K2 ["versionsPageIndex"]
       50 GETUPVAL                         R5 1
       51 MOVE                             R7 R4
       52 NAMECALL                         R5 R5 K3 ["setState"]
       54 CALL                             R5 2 0
       55 RETURN                           R0 0

PROTO_55:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["versionsOpenInputKey"]
        5 JUMPIFEQKN                       R1 K2 [-1] ; [+12]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K3 ["versionsOnDescClicked"]
       10 LOADN                            R2 -1
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K0 ["state"]
       14 GETTABLEKS                       R3 R3 K4 ["versionsPreviousInput"]
       16 MOVE                             R4 R0
       17 CALL                             R1 3 0
       18 RETURN                           R0 0

PROTO_56:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["state"]
        3 GETTABLEKS                       R2 R2 K1 ["versionDescriptionErrors"]
        5 SETTABLE                         R1 R2 R0
        6 GETUPVAL                         R3 0
        7 DUPTABLE                         R5 K2 [{"versionDescriptionErrors"}]
        8 SETTABLEKS                       R2 R5 K1 ["versionDescriptionErrors"]
       10 NAMECALL                         R3 R3 K3 ["setState"]
       12 CALL                             R3 2 0
       13 RETURN                           R0 0

PROTO_57:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"versionsPreviousInput"}]
        2 SETTABLEKS                       R0 R3 K0 ["versionsPreviousInput"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_58:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["versionsSaveInput"]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["state"]
        6 GETTABLEKS                       R3 R3 K2 ["versionsPreviousInput"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K1 ["state"]
       11 GETTABLEKS                       R4 R4 K3 ["versionsOpenInputKey"]
       13 LOADN                            R5 -1
       14 MOVE                             R6 R0
       15 MOVE                             R7 R1
       16 CALL                             R2 5 0
       17 RETURN                           R0 0

PROTO_59:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["state"]
        3 GETTABLEKS                       R2 R2 K1 ["versionsOpenInputKey"]
        5 JUMPIFEQKN                       R2 K2 [1] ; [+12]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K3 ["versionsOnDescClicked"]
       10 LOADN                            R3 -1
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K0 ["state"]
       14 GETTABLEKS                       R4 R4 K4 ["versionsPreviousInput"]
       16 LOADB                            R5 0
       17 CALL                             R2 3 0
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R2 R2 K5 ["setTab"]
       21 MOVE                             R3 R1
       22 CALL                             R2 1 0
       23 RETURN                           R0 0

PROTO_60:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"overrideAssetId"}]
        2 SETTABLEKS                       R0 R3 K0 ["overrideAssetId"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_61:
        0 GETUPVAL                         R0 1
        1 GETTABLEKS                       R0 R0 K0 ["promptImagePicker"]
        3 CALL                             R0 0 1
        4 SETUPVAL                         R0 0
        5 RETURN                           R0 0

PROTO_62:
        0 LOADNIL                          R0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R0
        3 CAPTURE                          UPVAL U0
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K1 [pcall]
        7 CALL                             R1 1 2
        8 JUMPIFNOT                        R1 ; [+27]
        9 JUMPIFNOT                        R0 ; [+26]
       10 GETUPVAL                         R3 1
       11 DUPTABLE                         R5 K3 [{"iconFile"}]
       12 SETTABLEKS                       R0 R5 K2 ["iconFile"]
       14 NAMECALL                         R3 R3 K4 ["setState"]
       16 CALL                             R3 2 0
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K5 ["props"]
       20 GETTABLEKS                       R3 R3 K6 ["makeChangeRequest"]
       22 LOADK                            R4 K7 ["AssetConfigIconSelect"]
       23 LOADK                            R5 K8 [""]
       24 GETTABLEKS                       R6 R0 K9 ["Name"]
       26 CALL                             R3 3 0
       27 GETUPVAL                         R3 1
       28 GETTABLEKS                       R3 R3 K5 ["props"]
       30 GETTABLEKS                       R3 R3 K10 ["updateStore"]
       32 DUPTABLE                         R4 K3 [{"iconFile"}]
       33 SETTABLEKS                       R0 R4 K2 ["iconFile"]
       35 CALL                             R3 1 0
       36 CLOSEUPVALS                      R0
       37 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"isAssetPublic"}]
        2 SETTABLEKS                       R0 R3 K0 ["isAssetPublic"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K3 ["props"]
       10 GETTABLEKS                       R1 R1 K4 ["makeChangeRequest"]
       12 LOADK                            R2 K5 ["SharingEnabled"]
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K3 ["props"]
       16 GETTABLEKS                       R4 R4 K7 ["assetConfigData"]
       18 GETTABLEKS                       R4 R4 K5 ["SharingEnabled"]
       20 ORK                              R3 R4 K6 [False]
       21 MOVE                             R4 R0
       22 CALL                             R1 3 0
       23 JUMPIF                           R0 ; [+17]
       24 GETUPVAL                         R1 0
       25 GETTABLEKS                       R1 R1 K8 ["state"]
       27 GETTABLEKS                       R3 R1 K9 ["copyOnOriginalValue"]
       29 GETTABLEKS                       R4 R1 K10 ["copyOn"]
       31 JUMPIFNOTEQ                      R3 R4 ; [+2]
       33 LOADB                            R2 0 +1
       34 LOADB                            R2 1
       35 GETUPVAL                         R3 0
       36 GETTABLEKS                       R3 R3 K11 ["toggleCopy"]
       38 LOADB                            R4 0
       39 MOVE                             R5 R2
       40 CALL                             R3 2 0
       41 RETURN                           R0 0

PROTO_64:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+21]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["props"]
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K1 ["supportsAssetMedia"]
        9 MOVE                             R3 R0
       10 GETTABLEKS                       R4 R1 K2 ["assetTypeEnum"]
       12 CALL                             R2 2 1
       13 JUMPIFNOT                        R2 ; [+9]
       14 GETTABLEKS                       R2 R1 K3 ["dispatchGetAssetMediaMetadataArray"]
       16 GETTABLEKS                       R3 R1 K4 ["Network"]
       18 GETTABLEKS                       R3 R3 K5 ["networkInterface"]
       20 GETTABLEKS                       R4 R1 K6 ["assetId"]
       22 CALL                             R2 2 0
       23 RETURN                           R0 0
       24 GETUPVAL                         R1 1
       25 GETTABLEKS                       R1 R1 K0 ["props"]
       27 MOVE                             R2 R0
       28 JUMPIFNOT                        R2 ; [+7]
       29 GETTABLEKS                       R2 R0 K7 ["verification"]
       31 JUMPIFNOT                        R2 ; [+4]
       32 GETTABLEKS                       R2 R0 K7 ["verification"]
       34 GETTABLEKS                       R2 R2 K8 ["isVerified"]
       36 GETTABLEKS                       R4 R1 K2 ["assetTypeEnum"]
       38 GETIMPORT                        R5 K12 [Enum.AssetType.Plugin]
       40 JUMPIFEQ                         R4 R5 ; [+2]
       42 LOADB                            R3 0 +1
       43 LOADB                            R3 1
       44 AND                              R4 R2 R3
       45 JUMPIFNOT                        R4 ; [+9]
       46 GETTABLEKS                       R5 R1 K3 ["dispatchGetAssetMediaMetadataArray"]
       48 GETTABLEKS                       R6 R1 K4 ["Network"]
       50 GETTABLEKS                       R6 R6 K5 ["networkInterface"]
       52 GETTABLEKS                       R7 R1 K6 ["assetId"]
       54 CALL                             R5 2 0
       55 RETURN                           R0 0

PROTO_65:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getPublishingRequirements"]
        3 CALL                             R0 0 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U2
        8 NAMECALL                         R0 R0 K1 ["andThen"]
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_66:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["Network"]
        5 GETTABLEKS                       R1 R1 K2 ["networkInterface"]
        7 GETTABLEKS                       R2 R0 K3 ["assetId"]
        9 GETTABLEKS                       R3 R0 K4 ["assetTypeEnum"]
       11 GETTABLEKS                       R4 R0 K5 ["isPackageAsset"]
       13 JUMPIFEQKNIL                     R3 ; [+3]
       15 JUMPIFNOTEQKNIL                  R2 ; [+2]
       17 RETURN                           R0 0
       18 LOADNIL                          R5
       19 GETUPVAL                         R6 1
       20 CALL                             R6 0 1
       21 JUMPIFNOT                        R6 ; [+7]
       22 GETUPVAL                         R6 2
       23 GETTABLEKS                       R6 R6 K6 ["getPublishingRequirementsSubTypes"]
       25 MOVE                             R7 R4
       26 CALL                             R6 1 1
       27 MOVE                             R5 R6
       28 JUMP                             ; [+9]
       29 JUMPIFNOT                        R4 ; [+8]
       30 NEWTABLE                         R6 0 1
       32 GETUPVAL                         R7 3
       33 GETTABLEKS                       R7 R7 K7 ["Package"]
       35 SETLIST                          R6 R7 1 [1]
       37 MOVE                             R5 R6
       38 GETTABLEKS                       R6 R0 K8 ["dispatchGetPublishingRequirements"]
       40 MOVE                             R7 R1
       41 MOVE                             R8 R2
       42 MOVE                             R9 R3
       43 MOVE                             R10 R5
       44 CALL                             R6 4 -1
       45 RETURN                           R6 -1

PROTO_67:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["makeChangeRequest"]
        5 LOADK                            R2 K2 ["assetMediaUpdateData"]
        6 LOADNIL                          R3
        7 MOVE                             R4 R0
        8 CALL                             R1 3 0
        9 GETUPVAL                         R1 0
       10 DUPTABLE                         R3 K3 [{"assetMediaUpdateData"}]
       11 SETTABLEKS                       R0 R3 K2 ["assetMediaUpdateData"]
       13 NAMECALL                         R1 R1 K4 ["setState"]
       15 CALL                             R1 2 0
       16 RETURN                           R0 0

PROTO_68:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+8]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["isValidCatalogAsset"]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["props"]
        9 CALL                             R0 1 -1
       10 RETURN                           R0 -1
       11 GETUPVAL                         R1 3
       12 GETTABLEKS                       R1 R1 K2 ["isCatalogAsset"]
       14 GETUPVAL                         R2 2
       15 GETTABLEKS                       R2 R2 K1 ["props"]
       17 GETTABLEKS                       R2 R2 K3 ["assetTypeEnum"]
       19 CALL                             R1 1 1
       20 JUMPIF                           R1 ; [+10]
       21 GETUPVAL                         R0 3
       22 GETTABLEKS                       R0 R0 K4 ["isUGCBundleType"]
       24 GETUPVAL                         R1 2
       25 GETTABLEKS                       R1 R1 K1 ["props"]
       27 GETTABLEKS                       R1 R1 K3 ["assetTypeEnum"]
       29 CALL                             R0 1 1
       30 JUMPIFNOT                        R0 ; [+5]
       31 GETUPVAL                         R0 2
       32 GETTABLEKS                       R0 R0 K1 ["props"]
       34 GETTABLEKS                       R0 R0 K5 ["assetTypeValidationSucceeded"]
       36 RETURN                           R0 1

PROTO_69:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+10]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["hasNoErrors"]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["state"]
        9 GETTABLEKS                       R1 R1 K2 ["versionDescriptionErrors"]
       11 CALL                             R0 1 -1
       12 RETURN                           R0 -1
       13 GETIMPORT                        R0 K4 [pairs]
       15 GETUPVAL                         R1 2
       16 GETTABLEKS                       R1 R1 K1 ["state"]
       18 GETTABLEKS                       R1 R1 K2 ["versionDescriptionErrors"]
       20 CALL                             R0 1 3
       21 FORGPREP_NEXT                    R0
       22 JUMPIFNOT                        R4 ; [+2]
       23 LOADB                            R5 0
       24 RETURN                           R5 1
       25 FORGLOOP                         R0 2 ; [-4]
       27 LOADB                            R0 1
       28 RETURN                           R0 1

PROTO_70:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+17]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["getMessageBoxProps"]
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K1 ["props"]
        9 GETTABLEKS                       R2 R2 K2 ["Localization"]
       11 MOVE                             R3 R0
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K3 ["tryCloseAssetConfig"]
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K4 ["onMessageBoxClosed"]
       18 CALL                             R1 4 -1
       19 RETURN                           R1 -1
       20 GETUPVAL                         R1 2
       21 GETTABLEKS                       R1 R1 K1 ["props"]
       23 DUPTABLE                         R2 K10 [{"TextSize", "Font", "Icon", "onButtonClicked", "onClose"}]
       24 GETUPVAL                         R3 3
       25 GETTABLEKS                       R3 R3 K11 ["FONT_SIZE_MEDIUM"]
       27 SETTABLEKS                       R3 R2 K5 ["TextSize"]
       29 GETUPVAL                         R3 3
       30 GETTABLEKS                       R3 R3 K12 ["FONT"]
       32 SETTABLEKS                       R3 R2 K6 ["Font"]
       34 GETUPVAL                         R3 4
       35 GETTABLEKS                       R3 R3 K13 ["INFO_ICON"]
       37 SETTABLEKS                       R3 R2 K7 ["Icon"]
       39 GETUPVAL                         R3 2
       40 GETTABLEKS                       R3 R3 K3 ["tryCloseAssetConfig"]
       42 SETTABLEKS                       R3 R2 K8 ["onButtonClicked"]
       44 GETUPVAL                         R3 2
       45 GETTABLEKS                       R3 R3 K4 ["onMessageBoxClosed"]
       47 SETTABLEKS                       R3 R2 K9 ["onClose"]
       49 JUMPIFNOT                        R0 ; [+45]
       50 GETTABLEKS                       R3 R1 K2 ["Localization"]
       52 LOADK                            R5 K14 ["AssetConfig"]
       53 LOADK                            R6 K15 ["Error"]
       54 NAMECALL                         R3 R3 K16 ["getText"]
       56 CALL                             R3 3 1
       57 SETTABLEKS                       R3 R2 K17 ["Title"]
       59 GETTABLEKS                       R3 R1 K2 ["Localization"]
       61 LOADK                            R5 K14 ["AssetConfig"]
       62 LOADK                            R6 K18 ["GetAssetFailed"]
       63 NAMECALL                         R3 R3 K16 ["getText"]
       65 CALL                             R3 3 1
       66 SETTABLEKS                       R3 R2 K19 ["Text"]
       68 NEWTABLE                         R3 0 1
       70 DUPTABLE                         R4 K22 [{["Text"], ["Font"], ["TextSize"], ["action"] = "yes"}]
       71 GETTABLEKS                       R5 R1 K2 ["Localization"]
       73 LOADK                            R7 K23 ["Common"]
       74 LOADK                            R8 K24 ["Close"]
       75 NAMECALL                         R5 R5 K16 ["getText"]
       77 CALL                             R5 3 1
       78 SETTABLEKS                       R5 R4 K19 ["Text"]
       80 GETUPVAL                         R5 3
       81 GETTABLEKS                       R5 R5 K12 ["FONT"]
       83 SETTABLEKS                       R5 R4 K6 ["Font"]
       85 GETUPVAL                         R5 3
       86 GETTABLEKS                       R5 R5 K11 ["FONT_SIZE_MEDIUM"]
       88 SETTABLEKS                       R5 R4 K5 ["TextSize"]
       90 SETLIST                          R3 R4 1 [1]
       92 SETTABLEKS                       R3 R2 K25 ["buttons"]
       94 RETURN                           R2 1
       95 GETTABLEKS                       R3 R1 K2 ["Localization"]
       97 LOADK                            R5 K26 ["General"]
       98 LOADK                            R6 K27 ["Discard"]
       99 NAMECALL                         R3 R3 K16 ["getText"]
      101 CALL                             R3 3 1
      102 SETTABLEKS                       R3 R2 K17 ["Title"]
      104 GETTABLEKS                       R3 R1 K2 ["Localization"]
      106 LOADK                            R5 K26 ["General"]
      107 LOADK                            R6 K28 ["DiscardMessage"]
      108 NAMECALL                         R3 R3 K16 ["getText"]
      110 CALL                             R3 3 1
      111 SETTABLEKS                       R3 R2 K19 ["Text"]
      113 NEWTABLE                         R3 0 2
      115 DUPTABLE                         R4 K30 [{["Text"], ["Font"], ["TextSize"], ["action"] = "no"}]
      116 GETTABLEKS                       R5 R1 K2 ["Localization"]
      118 LOADK                            R7 K26 ["General"]
      119 LOADK                            R8 K31 ["SearchOptionsCancel"]
      120 NAMECALL                         R5 R5 K16 ["getText"]
      122 CALL                             R5 3 1
      123 SETTABLEKS                       R5 R4 K19 ["Text"]
      125 GETUPVAL                         R5 3
      126 GETTABLEKS                       R5 R5 K12 ["FONT"]
      128 SETTABLEKS                       R5 R4 K6 ["Font"]
      130 GETUPVAL                         R5 3
      131 GETTABLEKS                       R5 R5 K11 ["FONT_SIZE_MEDIUM"]
      133 SETTABLEKS                       R5 R4 K5 ["TextSize"]
      135 DUPTABLE                         R5 K22 [{["Text"], ["Font"], ["TextSize"], ["action"] = "yes"}]
      136 GETTABLEKS                       R6 R1 K2 ["Localization"]
      138 LOADK                            R8 K26 ["General"]
      139 LOADK                            R9 K27 ["Discard"]
      140 NAMECALL                         R6 R6 K16 ["getText"]
      142 CALL                             R6 3 1
      143 SETTABLEKS                       R6 R5 K19 ["Text"]
      145 GETUPVAL                         R6 3
      146 GETTABLEKS                       R6 R6 K12 ["FONT"]
      148 SETTABLEKS                       R6 R5 K6 ["Font"]
      150 GETUPVAL                         R6 3
      151 GETTABLEKS                       R6 R6 K11 ["FONT_SIZE_MEDIUM"]
      153 SETTABLEKS                       R6 R5 K5 ["TextSize"]
      155 SETLIST                          R3 R4 2 [1]
      157 SETTABLEKS                       R3 R2 K25 ["buttons"]
      159 RETURN                           R2 1

PROTO_71:
        0 NEWTABLE                         R2 64 0
        2 LOADNIL                          R3
        3 SETTABLEKS                       R3 R2 K0 ["assetId"]
        5 LOADNIL                          R3
        6 SETTABLEKS                       R3 R2 K1 ["name"]
        8 LOADNIL                          R3
        9 SETTABLEKS                       R3 R2 K2 ["description"]
       11 LOADNIL                          R3
       12 SETTABLEKS                       R3 R2 K3 ["owner"]
       14 LOADB                            R3 1
       15 SETTABLEKS                       R3 R2 K4 ["allowCopy"]
       17 LOADB                            R3 0
       18 SETTABLEKS                       R3 R2 K5 ["copyOn"]
       20 LOADB                            R3 0
       21 SETTABLEKS                       R3 R2 K6 ["copyChanged"]
       23 LOADB                            R3 1
       24 SETTABLEKS                       R3 R2 K7 ["allowComment"]
       26 LOADNIL                          R3
       27 SETTABLEKS                       R3 R2 K8 ["commentOn"]
       29 LOADNIL                          R3
       30 SETTABLEKS                       R3 R2 K9 ["canBePackage"]
       32 LOADNIL                          R3
       33 SETTABLEKS                       R3 R2 K10 ["isPackageAsset"]
       35 LOADNIL                          R3
       36 SETTABLEKS                       R3 R2 K11 ["price"]
       38 LOADNIL                          R3
       39 SETTABLEKS                       R3 R2 K12 ["status"]
       41 LOADB                            R3 0
       42 SETTABLEKS                       R3 R2 K13 ["isAssetPublic"]
       44 LOADNIL                          R3
       45 SETTABLEKS                       R3 R2 K14 ["assetMediaUpdateData"]
       47 LOADB                            R3 0
       48 SETTABLEKS                       R3 R2 K15 ["isShowChangeDiscardMessageBox"]
       50 LOADB                            R3 0
       51 SETTABLEKS                       R3 R2 K16 ["isPublishAssetsDialogEnabled"]
       53 LOADB                            R3 0
       54 SETTABLEKS                       R3 R2 K17 ["isAssetTypeSelectionAllowed"]
       56 NEWTABLE                         R3 0 0
       58 SETTABLEKS                       R3 R2 K18 ["descendantIds"]
       60 LOADNIL                          R3
       61 SETTABLEKS                       R3 R2 K19 ["overrideAssetId"]
       63 LOADNIL                          R3
       64 SETTABLEKS                       R3 R2 K20 ["groupId"]
       66 LOADNIL                          R3
       67 SETTABLEKS                       R3 R2 K21 ["iconFile"]
       69 LOADB                            R3 0
       70 SETTABLEKS                       R3 R2 K22 ["dispatchGetFunction"]
       72 LOADB                            R3 0
       73 SETTABLEKS                       R3 R2 K23 ["isConfirmationDialogEnabled"]
       75 LOADB                            R3 0
       76 SETTABLEKS                       R3 R2 K24 ["confirmationDialogKey"]
       78 NEWTABLE                         R3 0 0
       80 SETTABLEKS                       R3 R2 K25 ["versionsCurrentItem"]
       82 NEWTABLE                         R3 0 0
       84 SETTABLEKS                       R3 R2 K26 ["versionsRootItems"]
       86 LOADN                            R3 -1
       87 SETTABLEKS                       R3 R2 K27 ["versionsOpenInputKey"]
       89 LOADK                            R3 K28 [""]
       90 SETTABLEKS                       R3 R2 K29 ["versionsPreviousInput"]
       92 LOADN                            R3 1
       93 SETTABLEKS                       R3 R2 K30 ["versionsPageIndex"]
       95 LOADN                            R5 1
       96 GETUPVAL                         R6 0
       97 GETTABLEKS                       R6 R6 K31 ["VERSIONS_ROWS_PER_PAGE"]
       99 NAMECALL                         R3 R0 K32 ["versionsGetPageRootItems"]
      101 CALL                             R3 3 1
      102 SETTABLEKS                       R3 R2 K33 ["versionsPageRootItems"]
      104 NEWTABLE                         R3 0 0
      106 SETTABLEKS                       R3 R2 K34 ["versionDescriptionErrors"]
      108 LOADB                            R3 0
      109 SETTABLEKS                       R3 R2 K35 ["dataSharingEnabled"]
      111 LOADB                            R3 0
      112 SETTABLEKS                       R3 R2 K36 ["dataSharingToggled"]
      114 LOADB                            R3 0
      115 SETTABLEKS                       R3 R2 K37 ["publishOnApprovalToggled"]
      117 GETUPVAL                         R3 1
      118 GETTABLEKS                       R3 R3 K38 ["getThumbnailSkinColor"]
      120 GETTABLEKS                       R4 R0 K39 ["props"]
      122 GETTABLEKS                       R4 R4 K40 ["Plugin"]
      124 NAMECALL                         R4 R4 K41 ["get"]
      126 CALL                             R4 1 -1
      127 CALL                             R3 -1 1
      128 SETTABLEKS                       R3 R2 K42 ["selectedColor"]
      130 GETUPVAL                         R4 2
      131 CALL                             R4 0 1
      132 JUMPIFNOT                        R4 ; [+10]
      133 GETTABLEKS                       R3 R0 K39 ["props"]
      135 GETTABLEKS                       R3 R3 K43 ["storedThumbnailCameraPreset"]
      137 JUMPIF                           R3 ; [+6]
      138 GETUPVAL                         R3 3
      139 GETTABLEKS                       R3 R3 K44 ["getDefaultIndex"]
      141 CALL                             R3 0 1
      142 JUMP                             ; [+1]
      143 LOADNIL                          R3
      144 SETTABLEKS                       R3 R2 K45 ["thumbnailCameraPreset"]
      146 GETUPVAL                         R4 4
      147 CALL                             R4 0 1
      148 JUMPIFNOT                        R4 ; [+5]
      149 GETTABLEKS                       R3 R0 K39 ["props"]
      151 GETTABLEKS                       R3 R3 K46 ["storedThumbnailSkinColor"]
      153 JUMP                             ; [+1]
      154 LOADNIL                          R3
      155 SETTABLEKS                       R3 R2 K47 ["thumbnailSkinColor"]
      157 LOADB                            R3 0
      158 SETTABLEKS                       R3 R2 K48 ["showColorPickerRequiredError"]
      160 LOADB                            R3 0
      161 SETTABLEKS                       R3 R2 K49 ["showNameRequiredError"]
      163 LOADB                            R3 0
      164 SETTABLEKS                       R3 R2 K50 ["showDescriptionRequiredError"]
      166 SETTABLEKS                       R2 R0 K51 ["state"]
      168 GETUPVAL                         R2 1
      169 GETTABLEKS                       R2 R2 K52 ["isBuyableMarketplaceAsset"]
      171 GETTABLEKS                       R3 R0 K39 ["props"]
      173 GETTABLEKS                       R3 R3 K53 ["assetTypeEnum"]
      175 CALL                             R2 1 1
      176 JUMPIF                           R2 ; [+11]
      177 GETUPVAL                         R2 5
      178 CALL                             R2 0 1
      179 JUMPIFNOT                        R2 ; [+8]
      180 GETUPVAL                         R2 1
      181 GETTABLEKS                       R2 R2 K54 ["isTextDocumentAsset"]
      183 GETTABLEKS                       R3 R0 K39 ["props"]
      185 GETTABLEKS                       R3 R3 K53 ["assetTypeEnum"]
      187 CALL                             R2 1 1
      188 GETTABLEKS                       R3 R0 K51 ["state"]
      190 GETUPVAL                         R4 1
      191 GETTABLEKS                       R4 R4 K55 ["hasAllowedAssetTypesForRelease"]
      193 GETTABLEKS                       R5 R0 K39 ["props"]
      195 GETTABLEKS                       R5 R5 K56 ["allowedAssetTypesForRelease"]
      197 CALL                             R4 1 1
      198 JUMPIFNOT                        R4 ; [+1]
      199 NOT                              R4 R2
      200 SETTABLEKS                       R4 R3 K17 ["isAssetTypeSelectionAllowed"]
      202 GETUPVAL                         R3 1
      203 GETTABLEKS                       R3 R3 K57 ["isMarketplaceAsset"]
      205 GETTABLEKS                       R4 R1 K53 ["assetTypeEnum"]
      207 CALL                             R3 1 1
      208 JUMPIFNOT                        R3 ; [+9]
      209 GETTABLEKS                       R3 R0 K51 ["state"]
      211 GETUPVAL                         R4 6
      212 GETTABLEKS                       R4 R4 K58 ["ASSET_STATUS"]
      214 GETTABLEKS                       R4 R4 K59 ["OffSale"]
      216 SETTABLEKS                       R4 R3 K12 ["status"]
      218 LOADNIL                          R3
      219 SETTABLEKS                       R3 R0 K60 ["nameString"]
      221 LOADNIL                          R3
      222 SETTABLEKS                       R3 R0 K61 ["descriptionString"]
      224 LOADB                            R3 0
      225 SETTABLEKS                       R3 R0 K62 ["init"]
      227 GETUPVAL                         R3 2
      228 CALL                             R3 0 1
      229 JUMPIFNOT                        R3 ; [+4]
      230 NEWCLOSURE                       R3 P0
      231 CAPTURE                          VAL R0
      232 SETTABLEKS                       R3 R0 K63 ["onThumbnailCameraPresetSelected"]
      234 GETUPVAL                         R3 4
      235 CALL                             R3 0 1
      236 JUMPIFNOT                        R3 ; [+9]
      237 NEWCLOSURE                       R3 P1
      238 CAPTURE                          VAL R0
      239 SETTABLEKS                       R3 R0 K64 ["onThumbnailSkinColorChanged"]
      241 NEWCLOSURE                       R3 P2
      242 CAPTURE                          VAL R0
      243 CAPTURE                          UPVAL U7
      244 SETTABLEKS                       R3 R0 K65 ["onThumbnailSkinColorReset"]
      246 NEWCLOSURE                       R3 P3
      247 CAPTURE                          VAL R0
      248 SETTABLEKS                       R3 R0 K66 ["onDialogAccepted"]
      250 NEWCLOSURE                       R3 P4
      251 CAPTURE                          VAL R0
      252 SETTABLEKS                       R3 R0 K67 ["onDialogCanceled"]
      254 NEWCLOSURE                       R3 P5
      255 CAPTURE                          VAL R0
      256 SETTABLEKS                       R3 R0 K68 ["onAssetPublishDialogAccepted"]
      258 NEWCLOSURE                       R3 P6
      259 CAPTURE                          VAL R0
      260 SETTABLEKS                       R3 R0 K69 ["onAssetPublishDialogCanceled"]
      262 NEWCLOSURE                       R3 P7
      263 CAPTURE                          VAL R0
      264 SETTABLEKS                       R3 R0 K70 ["tryMakeAssetsPublic"]
      266 NEWCLOSURE                       R3 P8
      267 CAPTURE                          UPVAL U8
      268 CAPTURE                          VAL R0
      269 CAPTURE                          UPVAL U9
      270 CAPTURE                          UPVAL U1
      271 CAPTURE                          UPVAL U10
      272 CAPTURE                          UPVAL U6
      273 CAPTURE                          UPVAL U11
      274 CAPTURE                          UPVAL U12
      275 SETTABLEKS                       R3 R0 K71 ["tryPublishWithConfirmDialog"]
      277 NEWCLOSURE                       R3 P9
      278 CAPTURE                          UPVAL U8
      279 CAPTURE                          VAL R0
      280 CAPTURE                          UPVAL U9
      281 CAPTURE                          VAL R1
      282 CAPTURE                          UPVAL U13
      283 CAPTURE                          UPVAL U6
      284 CAPTURE                          UPVAL U14
      285 CAPTURE                          UPVAL U15
      286 CAPTURE                          UPVAL U2
      287 CAPTURE                          UPVAL U4
      288 CAPTURE                          UPVAL U1
      289 SETTABLEKS                       R3 R0 K72 ["tryPublish"]
      291 NEWCLOSURE                       R3 P10
      292 CAPTURE                          UPVAL U8
      293 CAPTURE                          UPVAL U9
      294 CAPTURE                          VAL R0
      295 CAPTURE                          VAL R1
      296 CAPTURE                          UPVAL U6
      297 SETTABLEKS                       R3 R0 K73 ["tryCancel"]
      299 NEWCLOSURE                       R3 P11
      300 CAPTURE                          VAL R0
      301 SETTABLEKS                       R3 R0 K74 ["tryCancelNoYield"]
      303 NEWCLOSURE                       R3 P12
      304 CAPTURE                          VAL R0
      305 SETTABLEKS                       R3 R0 K75 ["tryCancelWithYield"]
      307 NEWCLOSURE                       R3 P13
      308 CAPTURE                          VAL R0
      309 SETTABLEKS                       R3 R0 K76 ["onMessageBoxClosed"]
      311 NEWCLOSURE                       R3 P14
      312 CAPTURE                          UPVAL U16
      313 CAPTURE                          VAL R0
      314 CAPTURE                          UPVAL U17
      315 SETTABLEKS                       R3 R0 K77 ["tryCloseAssetConfig"]
      317 NEWCLOSURE                       R3 P15
      318 CAPTURE                          VAL R0
      319 NEWCLOSURE                       R4 P16
      320 CAPTURE                          VAL R0
      321 SETTABLEKS                       R4 R0 K78 ["onNameChange"]
      323 NEWCLOSURE                       R4 P17
      324 CAPTURE                          VAL R0
      325 SETTABLEKS                       R4 R0 K79 ["onDescChange"]
      327 NEWCLOSURE                       R4 P18
      328 CAPTURE                          VAL R0
      329 SETTABLEKS                       R4 R0 K80 ["onStatusChange"]
      331 NEWCLOSURE                       R4 P19
      332 CAPTURE                          VAL R0
      333 SETTABLEKS                       R4 R0 K81 ["onPriceChange"]
      335 LOADN                            R4 0
      336 SETTABLEKS                       R4 R0 K82 ["publishingPreferencesGeneration"]
      338 NEWCLOSURE                       R4 P20
      339 CAPTURE                          UPVAL U12
      340 CAPTURE                          VAL R0
      341 SETTABLEKS                       R4 R0 K83 ["clearPublishOnApprovalOptIn"]
      343 NEWCLOSURE                       R4 P21
      344 CAPTURE                          UPVAL U8
      345 CAPTURE                          UPVAL U9
      346 CAPTURE                          VAL R0
      347 CAPTURE                          UPVAL U12
      348 CAPTURE                          UPVAL U6
      349 CAPTURE                          UPVAL U1
      350 CAPTURE                          UPVAL U18
      351 SETTABLEKS                       R4 R0 K84 ["canOfferPublishOnApproval"]
      353 NEWCLOSURE                       R4 P22
      354 CAPTURE                          UPVAL U8
      355 CAPTURE                          UPVAL U9
      356 CAPTURE                          VAL R0
      357 CAPTURE                          UPVAL U12
      358 SETTABLEKS                       R4 R0 K85 ["getPublishInfo"]
      360 NEWCLOSURE                       R4 P23
      361 CAPTURE                          UPVAL U12
      362 CAPTURE                          VAL R0
      363 SETTABLEKS                       R4 R0 K86 ["fetchPublishingPreferences"]
      365 NEWCLOSURE                       R4 P24
      366 CAPTURE                          UPVAL U12
      367 CAPTURE                          VAL R0
      368 SETTABLEKS                       R4 R0 K87 ["fetchPublishingFeePreview"]
      370 NEWCLOSURE                       R4 P25
      371 CAPTURE                          VAL R0
      372 CAPTURE                          UPVAL U15
      373 SETTABLEKS                       R4 R0 K88 ["onAccessChange"]
      375 NEWCLOSURE                       R4 P26
      376 CAPTURE                          VAL R0
      377 CAPTURE                          UPVAL U19
      378 SETTABLEKS                       R4 R0 K89 ["checkAvatarItemDependencies"]
      380 NEWCLOSURE                       R4 P27
      381 CAPTURE                          VAL R0
      382 SETTABLEKS                       R4 R0 K90 ["onDataConsentToggleClick"]
      384 NEWCLOSURE                       R4 P28
      385 CAPTURE                          UPVAL U12
      386 CAPTURE                          VAL R0
      387 SETTABLEKS                       R4 R0 K91 ["onPublishToMarketplaceToggleClick"]
      389 NEWCLOSURE                       R4 P29
      390 CAPTURE                          VAL R0
      391 CAPTURE                          UPVAL U8
      392 CAPTURE                          UPVAL U9
      393 SETTABLEKS                       R4 R0 K92 ["toggleCopy"]
      395 NEWCLOSURE                       R4 P30
      396 CAPTURE                          VAL R0
      397 SETTABLEKS                       R4 R0 K93 ["toggleComment"]
      399 NEWCLOSURE                       R4 P31
      400 CAPTURE                          VAL R0
      401 SETTABLEKS                       R4 R0 K94 ["toggleDeleteLocal"]
      403 NEWCLOSURE                       R4 P32
      404 CAPTURE                          VAL R0
      405 CAPTURE                          UPVAL U15
      406 SETTABLEKS                       R4 R0 K95 ["onAnimationSelectionChanged"]
      408 NEWCLOSURE                       R4 P33
      409 CAPTURE                          VAL R0
      410 SETTABLEKS                       R4 R0 K96 ["onanimationSectionValidityChanged"]
      412 NEWCLOSURE                       R4 P34
      413 CAPTURE                          VAL R0
      414 CAPTURE                          UPVAL U1
      415 SETTABLEKS                       R4 R0 K97 ["onSelectedColorChange"]
      417 NEWCLOSURE                       R4 P35
      418 CAPTURE                          UPVAL U8
      419 CAPTURE                          VAL R0
      420 CAPTURE                          UPVAL U20
      421 CAPTURE                          UPVAL U16
      422 CAPTURE                          UPVAL U17
      423 SETTABLEKS                       R4 R0 K98 ["versionsOnDescClicked"]
      425 NEWCLOSURE                       R4 P36
      426 CAPTURE                          VAL R0
      427 CAPTURE                          UPVAL U8
      428 CAPTURE                          UPVAL U20
      429 CAPTURE                          UPVAL U21
      430 CAPTURE                          UPVAL U22
      431 SETTABLEKS                       R4 R0 K99 ["versionsSaveInput"]
      433 NEWCLOSURE                       R4 P37
      434 CAPTURE                          UPVAL U8
      435 CAPTURE                          VAL R0
      436 CAPTURE                          UPVAL U20
      437 CAPTURE                          UPVAL U0
      438 SETTABLEKS                       R4 R0 K100 ["versionsSetStates"]
      440 NEWCLOSURE                       R4 P38
      441 CAPTURE                          VAL R0
      442 SETTABLEKS                       R4 R0 K101 ["versionsCloseInput"]
      444 NEWCLOSURE                       R4 P39
      445 CAPTURE                          VAL R0
      446 SETTABLEKS                       R4 R0 K102 ["setVersionError"]
      448 NEWCLOSURE                       R4 P40
      449 CAPTURE                          VAL R0
      450 SETTABLEKS                       R4 R0 K103 ["versionsSetPreviousInput"]
      452 NEWCLOSURE                       R4 P41
      453 CAPTURE                          VAL R0
      454 SETTABLEKS                       R4 R0 K104 ["versionsOnPageChange"]
      456 NEWCLOSURE                       R4 P42
      457 CAPTURE                          VAL R0
      458 CAPTURE                          VAL R1
      459 SETTABLEKS                       R4 R0 K105 ["onTabSelect"]
      461 NEWCLOSURE                       R4 P43
      462 CAPTURE                          VAL R0
      463 SETTABLEKS                       R4 R0 K106 ["onOverrideAssetSelected"]
      465 NEWCLOSURE                       R4 P44
      466 CAPTURE                          UPVAL U1
      467 CAPTURE                          VAL R0
      468 SETTABLEKS                       R4 R0 K107 ["chooseThumbnail"]
      470 NEWCLOSURE                       R4 P45
      471 CAPTURE                          VAL R0
      472 SETTABLEKS                       R4 R0 K108 ["onSharingChanged"]
      474 NEWCLOSURE                       R4 P46
      475 CAPTURE                          VAL R0
      476 CAPTURE                          UPVAL U8
      477 CAPTURE                          UPVAL U9
      478 SETTABLEKS                       R4 R0 K109 ["getPublishingRequirementsAndAssetMediaMetadataArray"]
      480 NEWCLOSURE                       R4 P47
      481 CAPTURE                          VAL R0
      482 CAPTURE                          UPVAL U8
      483 CAPTURE                          UPVAL U9
      484 CAPTURE                          UPVAL U23
      485 SETTABLEKS                       R4 R0 K110 ["getPublishingRequirements"]
      487 NEWCLOSURE                       R4 P48
      488 CAPTURE                          VAL R0
      489 SETTABLEKS                       R4 R0 K111 ["onAdditionalImagesChanged"]
      491 NEWCLOSURE                       R4 P49
      492 CAPTURE                          UPVAL U8
      493 CAPTURE                          UPVAL U9
      494 CAPTURE                          VAL R0
      495 CAPTURE                          UPVAL U1
      496 SETTABLEKS                       R4 R0 K112 ["isValidCatalogAsset"]
      498 NEWCLOSURE                       R4 P50
      499 CAPTURE                          UPVAL U8
      500 CAPTURE                          UPVAL U20
      501 CAPTURE                          VAL R0
      502 SETTABLEKS                       R4 R0 K113 ["validVersionDescriptions"]
      504 NEWCLOSURE                       R4 P51
      505 CAPTURE                          UPVAL U8
      506 CAPTURE                          UPVAL U24
      507 CAPTURE                          VAL R0
      508 CAPTURE                          UPVAL U0
      509 CAPTURE                          UPVAL U25
      510 SETTABLEKS                       R4 R0 K114 ["getMessageBoxProps"]
      512 RETURN                           R0 0

PROTO_72:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["pluginGui"]
        4 JUMPIFNOT                        R1 ; [+9]
        5 GETTABLEKS                       R1 R0 K0 ["props"]
        7 GETTABLEKS                       R1 R1 K1 ["pluginGui"]
        9 GETTABLEKS                       R3 R0 K2 ["tryCancelNoYield"]
       11 NAMECALL                         R1 R1 K3 ["BindToClose"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_73:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["pluginGui"]
        4 JUMPIFNOT                        R1 ; [+8]
        5 GETTABLEKS                       R1 R0 K0 ["props"]
        7 GETTABLEKS                       R1 R1 K1 ["pluginGui"]
        9 LOADNIL                          R3
       10 NAMECALL                         R1 R1 K2 ["BindToClose"]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_74:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["screenFlowType"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K2 ["FLOW_TYPE"]
        8 GETTABLEKS                       R3 R3 K3 ["EDIT_FLOW"]
       10 JUMPIFNOTEQ                      R2 R3 ; [+6]
       12 GETTABLEKS                       R2 R0 K4 ["state"]
       14 GETTABLEKS                       R2 R2 K5 ["assetId"]
       16 NOT                              R1 R2
       17 RETURN                           R1 1

PROTO_75:
        0 GETTABLEN                        R1 R0 1
        1 JUMPIF                           R1 ; [+2]
        2 NEWTABLE                         R1 0 0
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["Dictionary"]
        7 GETTABLEKS                       R2 R2 K1 ["join"]
        9 NEWTABLE                         R3 0 0
       11 MOVE                             R4 R1
       12 CALL                             R2 2 -1
       13 RETURN                           R2 -1

PROTO_76:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_77:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+19]
        3 GETTABLEKS                       R3 R0 K0 ["props"]
        5 GETTABLEKS                       R3 R3 K1 ["networkErrorAction"]
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K2 ["GET_ASSET_DETAIL_FAILURE_ACTION"]
       10 JUMPIFNOTEQ                      R3 R4 ; [+11]
       12 GETTABLEKS                       R3 R0 K3 ["state"]
       14 GETTABLEKS                       R3 R3 K4 ["showGetAssetFailed"]
       16 JUMPIF                           R3 ; [+5]
       17 GETIMPORT                        R3 K7 [task.defer]
       19 NEWCLOSURE                       R4 P0
       20 CAPTURE                          VAL R0
       21 CALL                             R3 1 0
       22 GETTABLEKS                       R3 R1 K8 ["isPackageAsset"]
       24 JUMPIFEQKNIL                     R3 ; [+12]
       26 GETTABLEKS                       R3 R1 K8 ["isPackageAsset"]
       28 GETTABLEKS                       R4 R0 K0 ["props"]
       30 GETTABLEKS                       R4 R4 K8 ["isPackageAsset"]
       32 JUMPIFEQ                         R3 R4 ; [+4]
       34 GETTABLEKS                       R3 R0 K9 ["getPublishingRequirements"]
       36 CALL                             R3 0 0
       37 GETTABLEKS                       R3 R0 K0 ["props"]
       39 GETTABLEKS                       R3 R3 K10 ["screenFlowType"]
       41 GETUPVAL                         R4 2
       42 GETTABLEKS                       R4 R4 K11 ["FLOW_TYPE"]
       44 GETTABLEKS                       R4 R4 K12 ["EDIT_FLOW"]
       46 JUMPIFNOTEQ                      R3 R4 ; [+247]
       48 GETTABLEKS                       R3 R0 K0 ["props"]
       50 GETTABLEKS                       R3 R3 K13 ["assetConfigData"]
       52 GETIMPORT                        R4 K15 [next]
       54 MOVE                             R5 R3
       55 CALL                             R4 1 1
       56 JUMPIF                           R4 ; [+1]
       57 RETURN                           R0 0
       58 GETTABLEKS                       R4 R0 K3 ["state"]
       60 GETTABLEKS                       R4 R4 K16 ["dispatchGetFunction"]
       62 JUMPIF                           R4 ; [+111]
       63 GETTABLEKS                       R4 R3 K17 ["Creator"]
       65 JUMPIF                           R4 ; [+2]
       66 NEWTABLE                         R4 0 0
       68 GETTABLEKS                       R6 R0 K3 ["state"]
       70 GETTABLEKS                       R6 R6 K18 ["groupMetadata"]
       72 NOT                              R5 R6
       73 JUMPIF                           R5 ; [+11]
       74 GETIMPORT                        R6 K15 [next]
       76 GETTABLEKS                       R7 R0 K3 ["state"]
       78 GETTABLEKS                       R7 R7 K18 ["groupMetadata"]
       80 CALL                             R6 1 1
       81 JUMPIFEQKNIL                     R6 ; [+2]
       83 LOADB                            R5 0 +1
       84 LOADB                            R5 1
       85 GETTABLEKS                       R6 R4 K19 ["typeId"]
       87 GETUPVAL                         R7 1
       88 GETTABLEKS                       R7 R7 K20 ["OWNER_TYPES"]
       90 GETTABLEKS                       R7 R7 K21 ["User"]
       92 JUMPIFNOTEQ                      R6 R7 ; [+16]
       94 GETTABLEKS                       R6 R4 K22 ["username"]
       96 JUMPIF                           R6 ; [+12]
       97 GETTABLEKS                       R6 R0 K0 ["props"]
       99 GETTABLEKS                       R6 R6 K23 ["dispatchGetUsername"]
      101 GETTABLEKS                       R7 R4 K24 ["targetId"]
      103 CALL                             R6 1 0
      104 DUPTABLE                         R8 K26 [{["dispatchGetFunction"] = True}]
      105 NAMECALL                         R6 R0 K27 ["setState"]
      107 CALL                             R6 2 0
      108 JUMP                             ; [+65]
      109 GETTABLEKS                       R6 R4 K19 ["typeId"]
      111 GETUPVAL                         R7 1
      112 GETTABLEKS                       R7 R7 K20 ["OWNER_TYPES"]
      114 GETTABLEKS                       R7 R7 K28 ["Group"]
      116 JUMPIFNOTEQ                      R6 R7 ; [+27]
      118 JUMPIFNOT                        R5 ; [+25]
      119 GETTABLEKS                       R6 R0 K0 ["props"]
      121 GETTABLEKS                       R6 R6 K29 ["dispatchGetGroupMetadata"]
      123 GETTABLEKS                       R7 R4 K24 ["targetId"]
      125 CALL                             R6 1 0
      126 GETTABLEKS                       R6 R0 K0 ["props"]
      128 GETTABLEKS                       R6 R6 K30 ["dispatchGetGroupRoleInfo"]
      130 GETTABLEKS                       R7 R0 K0 ["props"]
      132 GETTABLEKS                       R7 R7 K31 ["Network"]
      134 GETTABLEKS                       R7 R7 K32 ["networkInterface"]
      136 GETTABLEKS                       R8 R4 K24 ["targetId"]
      138 CALL                             R6 2 0
      139 DUPTABLE                         R8 K26 [{["dispatchGetFunction"] = True}]
      140 NAMECALL                         R6 R0 K27 ["setState"]
      142 CALL                             R6 2 0
      143 JUMP                             ; [+30]
      144 GETUPVAL                         R6 3
      145 CALL                             R6 0 1
      146 JUMPIFNOT                        R6 ; [+27]
      147 GETTABLEKS                       R6 R4 K19 ["typeId"]
      149 GETUPVAL                         R7 1
      150 GETTABLEKS                       R7 R7 K33 ["EXPERIENCE_OWNER_TYPE_ID"]
      152 JUMPIFNOTEQ                      R6 R7 ; [+21]
      154 GETTABLEKS                       R6 R4 K34 ["name"]
      156 JUMPIF                           R6 ; [+17]
      157 GETTABLEKS                       R6 R0 K0 ["props"]
      159 GETTABLEKS                       R6 R6 K35 ["dispatchGetExperienceName"]
      161 GETTABLEKS                       R7 R0 K0 ["props"]
      163 GETTABLEKS                       R7 R7 K31 ["Network"]
      165 GETTABLEKS                       R7 R7 K32 ["networkInterface"]
      167 GETTABLEKS                       R8 R4 K24 ["targetId"]
      169 CALL                             R6 2 0
      170 DUPTABLE                         R8 K26 [{["dispatchGetFunction"] = True}]
      171 NAMECALL                         R6 R0 K27 ["setState"]
      173 CALL                             R6 2 0
      174 GETTABLEKS                       R4 R0 K36 ["init"]
      176 JUMPIF                           R4 ; [+242]
      177 LOADNIL                          R4
      178 GETTABLEKS                       R5 R3 K37 ["AssetPermissions"]
      180 JUMPIFNOT                        R5 ; [+7]
      181 GETUPVAL                         R5 4
      182 GETTABLEKS                       R5 R5 K38 ["isAssetPublic"]
      184 GETTABLEKS                       R6 R3 K37 ["AssetPermissions"]
      186 CALL                             R5 1 1
      187 MOVE                             R4 R5
      188 GETTABLEKS                       R5 R3 K39 ["Status"]
      190 GETTABLEKS                       R6 R3 K40 ["IsCopyingAllowed"]
      192 JUMPIF                           R6 ; [+5]
      193 GETUPVAL                         R6 5
      194 GETTABLEKS                       R6 R6 K41 ["isOnSale"]
      196 MOVE                             R7 R5
      197 CALL                             R6 1 1
      198 GETTABLEKS                       R7 R0 K0 ["props"]
      200 GETTABLEKS                       R7 R7 K42 ["fiatProduct"]
      202 JUMPIFNOT                        R7 ; [+6]
      203 GETTABLEKS                       R7 R0 K0 ["props"]
      205 GETTABLEKS                       R7 R7 K42 ["fiatProduct"]
      207 GETTABLEKS                       R6 R7 K43 ["purchasable"]
      209 LOADNIL                          R7
      210 GETUPVAL                         R8 6
      211 JUMPIFNOT                        R8 ; [+14]
      212 GETTABLEKS                       R8 R0 K0 ["props"]
      214 GETTABLEKS                       R7 R8 K44 ["isPublishingAllowed"]
      216 GETTABLEKS                       R8 R0 K0 ["props"]
      218 GETTABLEKS                       R8 R8 K8 ["isPackageAsset"]
      220 JUMPIFNOT                        R8 ; [+5]
      221 GETTABLEKS                       R8 R0 K0 ["props"]
      223 GETTABLEKS                       R8 R8 K46 ["isPackageMarketplacePublishAllowed"]
      225 ORK                              R7 R8 K45 [False]
      226 GETUPVAL                         R8 7
      227 GETTABLEKS                       R8 R8 K47 ["getRestrictionThatAppliesToAsset"]
      229 GETTABLEKS                       R9 R0 K0 ["props"]
      231 GETTABLEKS                       R9 R9 K48 ["publishingRestrictions"]
      233 CALL                             R8 1 1
      234 DUPTABLE                         R11 K61 [{["assetId"], ["name"], ["description"], ["owner"], ["allowCopy"], ["copyOn"], ["copyOnOriginalValue"], ["commentOn"], ["price"] = , ["status"], ["isAssetPublic"], ["isAssetPublicOriginalValue"], ["publishingRestriction"]}]
      235 GETUPVAL                         R13 5
      236 GETTABLEKS                       R13 R13 K62 ["isEditedAsMarketplaceAsset"]
      238 GETTABLEKS                       R14 R0 K0 ["props"]
      240 GETTABLEKS                       R14 R14 K63 ["assetTypeEnum"]
      242 CALL                             R13 1 1
      243 JUMPIFNOT                        R13 ; [+3]
      244 GETTABLEKS                       R12 R3 K64 ["Id"]
      246 JUMP                             ; [+2]
      247 GETTABLEKS                       R12 R3 K65 ["AssetId"]
      249 SETTABLEKS                       R12 R11 K49 ["assetId"]
      251 GETTABLEKS                       R12 R3 K66 ["Name"]
      253 SETTABLEKS                       R12 R11 K34 ["name"]
      255 GETTABLEKS                       R12 R3 K67 ["Description"]
      257 SETTABLEKS                       R12 R11 K50 ["description"]
      259 GETTABLEKS                       R12 R3 K17 ["Creator"]
      261 SETTABLEKS                       R12 R11 K51 ["owner"]
      263 GETUPVAL                         R13 6
      264 JUMPIFNOT                        R13 ; [+2]
      265 OR                               R12 R6 R7
      266 JUMP                             ; [+2]
      267 GETTABLEKS                       R12 R3 K68 ["IsPublicDomainEnabled"]
      269 SETTABLEKS                       R12 R11 K52 ["allowCopy"]
      271 SETTABLEKS                       R6 R11 K53 ["copyOn"]
      273 SETTABLEKS                       R6 R11 K54 ["copyOnOriginalValue"]
      275 GETTABLEKS                       R12 R3 K69 ["EnableComments"]
      277 SETTABLEKS                       R12 R11 K55 ["commentOn"]
      279 SETTABLEKS                       R5 R11 K58 ["status"]
      281 SETTABLEKS                       R4 R11 K38 ["isAssetPublic"]
      283 SETTABLEKS                       R4 R11 K59 ["isAssetPublicOriginalValue"]
      285 SETTABLEKS                       R8 R11 K60 ["publishingRestriction"]
      287 NAMECALL                         R9 R0 K27 ["setState"]
      289 CALL                             R9 2 0
      290 LOADB                            R9 1
      291 SETTABLEKS                       R9 R0 K36 ["init"]
      293 JUMP                             ; [+125]
      294 GETTABLEKS                       R3 R0 K0 ["props"]
      296 GETTABLEKS                       R3 R3 K70 ["isVerifiedCreator"]
      298 JUMPIFEQKNIL                     R3 ; [+21]
      300 GETTABLEKS                       R3 R0 K3 ["state"]
      302 GETTABLEKS                       R3 R3 K52 ["allowCopy"]
      304 GETTABLEKS                       R4 R0 K0 ["props"]
      306 GETTABLEKS                       R4 R4 K70 ["isVerifiedCreator"]
      308 JUMPIFEQ                         R3 R4 ; [+11]
      310 DUPTABLE                         R5 K71 [{"allowCopy"}]
      311 GETTABLEKS                       R6 R0 K0 ["props"]
      313 GETTABLEKS                       R6 R6 K70 ["isVerifiedCreator"]
      315 SETTABLEKS                       R6 R5 K52 ["allowCopy"]
      317 NAMECALL                         R3 R0 K27 ["setState"]
      319 CALL                             R3 2 0
      320 GETUPVAL                         R3 8
      321 GETTABLEKS                       R3 R3 K72 ["isEmissiveFromAttributes"]
      323 GETTABLEKS                       R4 R0 K0 ["props"]
      325 GETTABLEKS                       R4 R4 K73 ["specialAttributes"]
      327 CALL                             R3 1 1
      328 JUMPIFNOTEQKB                    R3 TRUE ; [+12]
      330 GETUPVAL                         R3 8
      331 GETTABLEKS                       R3 R3 K72 ["isEmissiveFromAttributes"]
      333 GETTABLEKS                       R4 R1 K73 ["specialAttributes"]
      335 CALL                             R3 1 1
      336 JUMPIFEQKB                       R3 TRUE ; [+4]
      338 GETTABLEKS                       R3 R0 K74 ["clearPublishOnApprovalOptIn"]
      340 CALL                             R3 0 0
      341 GETTABLEKS                       R3 R0 K0 ["props"]
      343 GETTABLEKS                       R3 R3 K10 ["screenFlowType"]
      345 GETUPVAL                         R4 2
      346 GETTABLEKS                       R4 R4 K11 ["FLOW_TYPE"]
      348 GETTABLEKS                       R4 R4 K75 ["UPLOAD_FLOW"]
      350 JUMPIFNOTEQ                      R3 R4 ; [+43]
      352 GETTABLEKS                       R3 R1 K76 ["isUploadFeeEnabled"]
      354 GETTABLEKS                       R4 R0 K0 ["props"]
      356 GETTABLEKS                       R4 R4 K76 ["isUploadFeeEnabled"]
      358 JUMPIFEQ                         R3 R4 ; [+35]
      360 GETTABLEKS                       R3 R0 K77 ["canOfferPublishOnApproval"]
      362 CALL                             R3 0 1
      363 JUMPIFNOT                        R3 ; [+30]
      364 GETTABLEKS                       R3 R0 K78 ["fetchPublishingPreferences"]
      366 GETTABLEKS                       R5 R0 K0 ["props"]
      368 GETTABLEKS                       R5 R5 K79 ["groupId"]
      370 JUMPIFNOT                        R5 ; [+14]
      371 GETTABLEKS                       R5 R0 K0 ["props"]
      373 GETTABLEKS                       R5 R5 K79 ["groupId"]
      375 GETUPVAL                         R6 9
      376 GETTABLEKS                       R6 R6 K80 ["None"]
      378 JUMPIFEQ                         R5 R6 ; [+6]
      380 GETTABLEKS                       R4 R0 K0 ["props"]
      382 GETTABLEKS                       R4 R4 K79 ["groupId"]
      384 JUMP                             ; [+1]
      385 LOADNIL                          R4
      386 CALL                             R3 1 0
      387 GETTABLEKS                       R3 R0 K81 ["fetchPublishingFeePreview"]
      389 GETTABLEKS                       R4 R0 K0 ["props"]
      391 GETTABLEKS                       R4 R4 K63 ["assetTypeEnum"]
      393 CALL                             R3 1 0
      394 GETTABLEKS                       R3 R0 K0 ["props"]
      396 GETTABLEKS                       R3 R3 K10 ["screenFlowType"]
      398 GETUPVAL                         R4 2
      399 GETTABLEKS                       R4 R4 K11 ["FLOW_TYPE"]
      401 GETTABLEKS                       R4 R4 K75 ["UPLOAD_FLOW"]
      403 JUMPIFNOTEQ                      R3 R4 ; [+15]
      405 GETTABLEKS                       R3 R1 K63 ["assetTypeEnum"]
      407 GETTABLEKS                       R4 R0 K0 ["props"]
      409 GETTABLEKS                       R4 R4 K63 ["assetTypeEnum"]
      411 JUMPIFEQ                         R3 R4 ; [+7]
      413 GETTABLEKS                       R3 R0 K74 ["clearPublishOnApprovalOptIn"]
      415 CALL                             R3 0 0
      416 NAMECALL                         R3 R0 K82 ["getAssetInformation"]
      418 CALL                             R3 1 0
      419 GETTABLEKS                       R3 R2 K83 ["versionsCurrentItem"]
      421 GETUPVAL                         R4 10
      422 CALL                             R4 0 1
      423 JUMPIFNOT                        R4 ; [+61]
      424 GETUPVAL                         R4 11
      425 GETTABLEKS                       R4 R4 K84 ["selectVersionHistory"]
      427 GETTABLEKS                       R5 R0 K0 ["props"]
      429 CALL                             R4 1 1
      430 GETUPVAL                         R5 11
      431 GETTABLEKS                       R5 R5 K84 ["selectVersionHistory"]
      433 MOVE                             R6 R1
      434 CALL                             R5 1 1
      435 GETUPVAL                         R6 11
      436 GETTABLEKS                       R6 R6 K85 ["getRebuildDecision"]
      438 MOVE                             R7 R3
      439 MOVE                             R8 R4
      440 MOVE                             R9 R5
      441 CALL                             R6 3 1
      442 GETTABLEKS                       R7 R6 K86 ["shouldRebuild"]
      444 JUMPIFNOT                        R7 ; [+39]
      445 GETUPVAL                         R7 11
      446 GETTABLEKS                       R7 R7 K87 ["buildRootItems"]
      448 MOVE                             R8 R4
      449 CALL                             R7 1 1
      450 DUPTABLE                         R10 K91 [{"versionsCurrentItem", "versionsRootItems", "versionsPageRootItems", "versionsPageIndex"}]
      451 GETUPVAL                         R11 12
      452 MOVE                             R12 R4
      453 CALL                             R11 1 1
      454 SETTABLEKS                       R11 R10 K83 ["versionsCurrentItem"]
      456 SETTABLEKS                       R7 R10 K88 ["versionsRootItems"]
      458 LOADN                            R13 1
      459 GETUPVAL                         R14 13
      460 GETTABLEKS                       R14 R14 K92 ["VERSIONS_ROWS_PER_PAGE"]
      462 GETUPVAL                         R16 14
      463 CALL                             R16 0 1
      464 JUMPIFNOT                        R16 ; [+2]
      465 MOVE                             R15 R7
      466 JUMP                             ; [+1]
      467 LOADNIL                          R15
      468 NAMECALL                         R11 R0 K93 ["versionsGetPageRootItems"]
      470 CALL                             R11 4 1
      471 SETTABLEKS                       R11 R10 K89 ["versionsPageRootItems"]
      473 GETTABLEKS                       R12 R6 K94 ["isRefreshed"]
      475 JUMPIFNOT                        R12 ; [+2]
      476 LOADN                            R11 1
      477 JUMP                             ; [+1]
      478 LOADNIL                          R11
      479 SETTABLEKS                       R11 R10 K90 ["versionsPageIndex"]
      481 NAMECALL                         R8 R0 K27 ["setState"]
      483 CALL                             R8 2 0
      484 RETURN                           R0 0
      485 GETUPVAL                         R5 15
      486 CALL                             R5 0 1
      487 JUMPIFNOT                        R5 ; [+5]
      488 GETTABLEKS                       R4 R0 K0 ["props"]
      490 GETTABLEKS                       R4 R4 K95 ["versionHistoryWithDescriptions"]
      492 JUMP                             ; [+4]
      493 GETTABLEKS                       R4 R0 K0 ["props"]
      495 GETTABLEKS                       R4 R4 K96 ["versionHistory"]
      497 GETUPVAL                         R6 15
      498 CALL                             R6 0 1
      499 JUMPIFNOT                        R6 ; [+3]
      500 GETTABLEKS                       R5 R1 K95 ["versionHistoryWithDescriptions"]
      502 JUMP                             ; [+2]
      503 GETTABLEKS                       R5 R1 K96 ["versionHistory"]
      505 GETUPVAL                         R6 14
      506 CALL                             R6 0 1
      507 JUMPIFNOT                        R6 ; [+14]
      508 LOADB                            R6 0
      509 GETIMPORT                        R7 K15 [next]
      511 MOVE                             R8 R3
      512 CALL                             R7 1 1
      513 JUMPIFEQKNIL                     R7 ; [+8]
      515 LOADB                            R6 0
      516 JUMPIFEQKNIL                     R4 ; [+5]
      518 JUMPIFNOTEQ                      R4 R5 ; [+2]
      520 LOADB                            R6 0 +1
      521 LOADB                            R6 1
      522 GETIMPORT                        R7 K15 [next]
      524 MOVE                             R8 R3
      525 CALL                             R7 1 1
      526 JUMPIF                           R7 ; [+1]
      527 JUMPIF                           R4 ; [+1]
      528 JUMPIFNOT                        R6 ; [+92]
      529 NEWTABLE                         R7 0 0
      531 GETIMPORT                        R8 K98 [ipairs]
      533 MOVE                             R9 R4
      534 CALL                             R8 1 3
      535 FORGPREP_INEXT                   R8
      536 GETUPVAL                         R14 15
      537 CALL                             R14 0 1
      538 JUMPIFNOT                        R14 ; [+4]
      539 GETTABLEKS                       R14 R12 K100 ["versionDescription"]
      541 ORK                              R13 R14 K99 [""]
      542 JUMP                             ; [+2]
      543 GETTABLEKS                       R13 R12 K100 ["versionDescription"]
      545 GETTABLEKS                       R14 R12 K101 ["creatorTargetId"]
      547 GETTABLEKS                       R15 R12 K102 ["creatorType"]
      549 GETTABLEKS                       R16 R12 K103 ["assetVersionNumber"]
      551 DUPTABLE                         R17 K107 [{"versionColumn", "descriptionColumn", "restoreColumn"}]
      552 GETTABLEKS                       R18 R12 K103 ["assetVersionNumber"]
      554 SETTABLEKS                       R18 R17 K104 ["versionColumn"]
      556 DUPTABLE                         R18 K111 [{"versionDescription", "created", "assetVersionNumber", "creatorId", "creatorType", "moderationState"}]
      557 SETTABLEKS                       R13 R18 K100 ["versionDescription"]
      559 GETTABLEKS                       R19 R12 K108 ["created"]
      561 SETTABLEKS                       R19 R18 K108 ["created"]
      563 GETTABLEKS                       R19 R12 K103 ["assetVersionNumber"]
      565 SETTABLEKS                       R19 R18 K103 ["assetVersionNumber"]
      567 SETTABLEKS                       R14 R18 K109 ["creatorId"]
      569 SETTABLEKS                       R15 R18 K102 ["creatorType"]
      571 GETUPVAL                         R20 14
      572 CALL                             R20 0 1
      573 JUMPIFNOT                        R20 ; [+3]
      574 GETTABLEKS                       R19 R12 K110 ["moderationState"]
      576 JUMP                             ; [+1]
      577 LOADNIL                          R19
      578 SETTABLEKS                       R19 R18 K110 ["moderationState"]
      580 SETTABLEKS                       R18 R17 K105 ["descriptionColumn"]
      582 GETTABLEKS                       R18 R12 K103 ["assetVersionNumber"]
      584 SETTABLEKS                       R18 R17 K106 ["restoreColumn"]
      586 SETTABLE                         R17 R7 R16
      587 FORGLOOP                         R8 2 [inext] ; [-52]
      589 DUPTABLE                         R10 K91 [{"versionsCurrentItem", "versionsRootItems", "versionsPageRootItems", "versionsPageIndex"}]
      590 GETUPVAL                         R11 12
      591 MOVE                             R12 R4
      592 CALL                             R11 1 1
      593 SETTABLEKS                       R11 R10 K83 ["versionsCurrentItem"]
      595 SETTABLEKS                       R7 R10 K88 ["versionsRootItems"]
      597 LOADN                            R13 1
      598 GETUPVAL                         R14 13
      599 GETTABLEKS                       R14 R14 K92 ["VERSIONS_ROWS_PER_PAGE"]
      601 GETUPVAL                         R16 14
      602 CALL                             R16 0 1
      603 JUMPIFNOT                        R16 ; [+2]
      604 MOVE                             R15 R7
      605 JUMP                             ; [+1]
      606 LOADNIL                          R15
      607 NAMECALL                         R11 R0 K93 ["versionsGetPageRootItems"]
      609 CALL                             R11 4 1
      610 SETTABLEKS                       R11 R10 K89 ["versionsPageRootItems"]
      612 JUMPIFNOT                        R6 ; [+2]
      613 LOADN                            R11 1
      614 JUMP                             ; [+1]
      615 LOADNIL                          R11
      616 SETTABLEKS                       R11 R10 K90 ["versionsPageIndex"]
      618 NAMECALL                         R8 R0 K27 ["setState"]
      620 CALL                             R8 2 0
      621 RETURN                           R0 0

PROTO_78:
        0 MOVE                             R4 R3
        1 JUMPIF                           R4 ; [+4]
        2 GETTABLEKS                       R4 R0 K0 ["state"]
        4 GETTABLEKS                       R4 R4 K1 ["versionsRootItems"]
        6 GETUPVAL                         R5 0
        7 CALL                             R5 0 1
        8 JUMPIFNOT                        R5 ; [+8]
        9 GETUPVAL                         R5 1
       10 GETTABLEKS                       R5 R5 K2 ["getPageRootItems"]
       12 MOVE                             R6 R4
       13 MOVE                             R7 R1
       14 MOVE                             R8 R2
       15 CALL                             R5 3 -1
       16 RETURN                           R5 -1
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 NEWTABLE                         R7 0 0
       21 JUMPIFNOT                        R4 ; [+17]
       22 SUBK                             R9 R1 K3 [1]
       23 MUL                              R8 R9 R2
       24 ADDK                             R5 R8 K3 [1]
       25 ADD                              R8 R5 R2
       26 SUBK                             R6 R8 K3 [1]
       27 LENGTH                           R10 R4
       28 LOADN                            R8 1
       29 LOADN                            R9 -1
       30 FORNPREP                         R8
       31 GETTABLE                         R13 R4 R10
       32 FASTCALL2                        TABLE_INSERT R7 R13 ; [+4]
       34 MOVE                             R12 R7
       35 GETIMPORT                        R11 K6 [table.insert]
       37 CALL                             R11 2 0
       38 FORNLOOP                         R8
       39 MOVE                             R8 R4
       40 JUMPIFNOT                        R8 ; [+5]
       41 GETUPVAL                         R8 2
       42 MOVE                             R9 R7
       43 MOVE                             R10 R5
       44 MOVE                             R11 R6
       45 CALL                             R8 3 1
       46 JUMPIFNOT                        R4 ; [+2]
       47 MOVE                             R9 R8
       48 RETURN                           R9 1
       49 NEWTABLE                         R9 0 0
       51 RETURN                           R9 1

PROTO_79:
        0 DUPTABLE                         R0 K2 [{"dataSharingEnabled", "dataSharingToggled"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K3 ["isEligible"]
        4 SETTABLEKS                       R1 R0 K0 ["dataSharingEnabled"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K3 ["isEligible"]
        9 JUMPIFNOT                        R1 ; [+7]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K4 ["configurations"]
       13 GETTABLEN                        R2 R3 1
       14 GETTABLEKS                       R2 R2 K5 ["isOptOut"]
       16 NOT                              R1 R2
       17 SETTABLEKS                       R1 R0 K1 ["dataSharingToggled"]
       19 RETURN                           R0 1

PROTO_80:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R4 P0
        2 CAPTURE                          VAL R1
        3 NAMECALL                         R2 R2 K0 ["setState"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_81:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["Network"]
        5 GETTABLEKS                       R2 R2 K2 ["networkInterface"]
        7 CALL                             R1 1 1
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          VAL R0
       10 NAMECALL                         R1 R1 K3 ["andThen"]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_82:
        0 DUPTABLE                         R0 K1 [{"status"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K2 ["ASSET_STATUS"]
        4 GETTABLEKS                       R1 R1 K3 ["OffSale"]
        6 SETTABLEKS                       R1 R0 K0 ["status"]
        8 RETURN                           R0 1

PROTO_83:
        0 DUPTABLE                         R0 K2 [{[1] = }]
        1 RETURN                           R0 1

PROTO_84:
        0 DUPTABLE                         R0 K1 [{"name"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K2 ["AssetConfigName"]
        4 SETTABLEKS                       R1 R0 K0 ["name"]
        6 RETURN                           R0 1

PROTO_85:
        0 DUPTABLE                         R0 K1 [{"name"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEN                        R1 R2 1
        3 GETTABLEKS                       R1 R1 K2 ["Name"]
        5 SETTABLEKS                       R1 R0 K0 ["name"]
        7 RETURN                           R0 1

PROTO_86:
        0 DUPTABLE                         R0 K1 [{"description"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K2 ["AssetConfigDesc"]
        4 SETTABLEKS                       R1 R0 K0 ["description"]
        6 RETURN                           R0 1

PROTO_87:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["assetId"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["instances"]
        8 GETTABLEKS                       R3 R0 K3 ["state"]
       10 GETTABLEKS                       R4 R0 K0 ["props"]
       12 GETTABLEKS                       R4 R4 K4 ["changeTable"]
       14 MOVE                             R5 R4
       15 JUMPIFNOT                        R5 ; [+8]
       16 GETIMPORT                        R6 K6 [next]
       18 MOVE                             R7 R4
       19 CALL                             R6 1 1
       20 JUMPIFNOTEQKNIL                  R6 ; [+2]
       22 LOADB                            R5 0 +1
       23 LOADB                            R5 1
       24 GETUPVAL                         R6 0
       25 GETTABLEKS                       R6 R6 K7 ["FLOW_TYPE"]
       27 GETTABLEKS                       R6 R6 K8 ["EDIT_FLOW"]
       29 GETTABLEKS                       R7 R0 K0 ["props"]
       31 GETTABLEKS                       R7 R7 K9 ["screenFlowType"]
       33 JUMPIFNOTEQ                      R6 R7 ; [+92]
       35 JUMPIFNOT                        R1 ; [+341]
       36 GETUPVAL                         R6 1
       37 GETTABLEKS                       R6 R6 K10 ["isCatalogAsset"]
       39 GETTABLEKS                       R7 R0 K0 ["props"]
       41 GETTABLEKS                       R7 R7 K11 ["assetTypeEnum"]
       43 CALL                             R6 1 1
       44 JUMPIFNOT                        R6 ; [+14]
       45 GETTABLEKS                       R6 R0 K0 ["props"]
       47 GETTABLEKS                       R6 R6 K12 ["getAssetDetails"]
       49 GETTABLEKS                       R7 R0 K0 ["props"]
       51 GETTABLEKS                       R7 R7 K13 ["Network"]
       53 GETTABLEKS                       R7 R7 K14 ["networkInterface"]
       55 MOVE                             R8 R1
       56 LOADB                            R9 0
       57 CALL                             R6 3 0
       58 RETURN                           R0 0
       59 GETTABLEKS                       R6 R0 K15 ["getPublishingRequirementsAndAssetMediaMetadataArray"]
       61 CALL                             R6 0 0
       62 GETTABLEKS                       R6 R0 K0 ["props"]
       64 GETTABLEKS                       R6 R6 K16 ["dispatchGetMarketplaceInfo"]
       66 GETTABLEKS                       R7 R0 K0 ["props"]
       68 GETTABLEKS                       R7 R7 K13 ["Network"]
       70 GETTABLEKS                       R7 R7 K14 ["networkInterface"]
       72 MOVE                             R8 R1
       73 CALL                             R6 2 0
       74 GETTABLEKS                       R6 R0 K0 ["props"]
       76 GETTABLEKS                       R6 R6 K17 ["isPackageAsset"]
       78 JUMPIFNOTEQKNIL                  R6 ; [+13]
       80 GETTABLEKS                       R6 R0 K0 ["props"]
       82 GETTABLEKS                       R6 R6 K18 ["dispatchPostPackageMetadataRequest"]
       84 GETTABLEKS                       R7 R0 K0 ["props"]
       86 GETTABLEKS                       R7 R7 K13 ["Network"]
       88 GETTABLEKS                       R7 R7 K14 ["networkInterface"]
       90 MOVE                             R8 R1
       91 CALL                             R6 2 0
       92 GETTABLEKS                       R6 R0 K0 ["props"]
       94 GETTABLEKS                       R6 R6 K19 ["dispatchGetPackageCollaboratorsRequest"]
       96 GETTABLEKS                       R7 R0 K0 ["props"]
       98 GETTABLEKS                       R7 R7 K13 ["Network"]
      100 GETTABLEKS                       R7 R7 K14 ["networkInterface"]
      102 MOVE                             R8 R1
      103 CALL                             R6 2 0
      104 GETTABLEKS                       R6 R0 K0 ["props"]
      106 GETTABLEKS                       R6 R6 K20 ["hasPackagePermission"]
      108 JUMPIF                           R6 ; [+268]
      109 GETTABLEKS                       R6 R0 K0 ["props"]
      111 GETTABLEKS                       R6 R6 K21 ["dispatchPostAssetCheckPermissions"]
      113 GETTABLEKS                       R7 R0 K0 ["props"]
      115 GETTABLEKS                       R7 R7 K13 ["Network"]
      117 GETTABLEKS                       R7 R7 K14 ["networkInterface"]
      119 NEWTABLE                         R8 0 1
      121 MOVE                             R9 R1
      122 SETLIST                          R8 R9 1 [1]
      124 CALL                             R6 2 0
      125 RETURN                           R0 0
      126 GETTABLEKS                       R6 R0 K0 ["props"]
      128 GETTABLEKS                       R6 R6 K9 ["screenFlowType"]
      130 GETUPVAL                         R7 0
      131 GETTABLEKS                       R7 R7 K7 ["FLOW_TYPE"]
      133 GETTABLEKS                       R7 R7 K22 ["UPLOAD_FLOW"]
      135 JUMPIFNOTEQ                      R6 R7 ; [+20]
      137 GETUPVAL                         R6 1
      138 GETTABLEKS                       R6 R6 K23 ["isMarketplaceAsset"]
      140 GETTABLEKS                       R7 R0 K0 ["props"]
      142 GETTABLEKS                       R7 R7 K11 ["assetTypeEnum"]
      144 CALL                             R6 1 1
      145 JUMPIFNOT                        R6 ; [+6]
      146 DUPCLOSURE                       R8 K24 [PROTO_82]
      147 CAPTURE                          UPVAL U0
      148 NAMECALL                         R6 R0 K25 ["setState"]
      150 CALL                             R6 2 0
      151 JUMP                             ; [+4]
      152 DUPCLOSURE                       R8 K26 [PROTO_83]
      153 NAMECALL                         R6 R0 K25 ["setState"]
      155 CALL                             R6 2 0
      156 GETTABLEKS                       R6 R3 K27 ["name"]
      158 JUMPIFEQKNIL                     R6 ; [+5]
      160 GETTABLEKS                       R6 R3 K27 ["name"]
      162 JUMPIFNOTEQKS                    R6 K28 [""] ; [+21]
      164 JUMPIFNOT                        R2 ; [+19]
      165 LENGTH                           R6 R2
      166 LOADN                            R7 0
      167 JUMPIFNOTLT                      R7 R6 ; [+16]
      169 JUMPIFNOT                        R5 ; [+9]
      170 GETTABLEKS                       R6 R4 K29 ["AssetConfigName"]
      172 JUMPIFNOT                        R6 ; [+11]
      173 NEWCLOSURE                       R8 P2
      174 CAPTURE                          VAL R4
      175 NAMECALL                         R6 R0 K25 ["setState"]
      177 CALL                             R6 2 0
      178 JUMP                             ; [+5]
      179 NEWCLOSURE                       R8 P3
      180 CAPTURE                          VAL R2
      181 NAMECALL                         R6 R0 K25 ["setState"]
      183 CALL                             R6 2 0
      184 GETTABLEKS                       R6 R3 K30 ["description"]
      186 JUMPIFEQKNIL                     R6 ; [+5]
      188 GETTABLEKS                       R6 R3 K30 ["description"]
      190 JUMPIFNOTEQKS                    R6 K28 [""] ; [+10]
      192 JUMPIFNOT                        R5 ; [+8]
      193 GETTABLEKS                       R6 R4 K31 ["AssetConfigDesc"]
      195 JUMPIFNOT                        R6 ; [+5]
      196 NEWCLOSURE                       R8 P4
      197 CAPTURE                          VAL R4
      198 NAMECALL                         R6 R0 K25 ["setState"]
      200 CALL                             R6 2 0
      201 GETTABLEKS                       R6 R0 K0 ["props"]
      203 GETTABLEKS                       R6 R6 K32 ["getIsVerifiedCreator"]
      205 GETTABLEKS                       R7 R0 K0 ["props"]
      207 GETTABLEKS                       R7 R7 K13 ["Network"]
      209 GETTABLEKS                       R7 R7 K14 ["networkInterface"]
      211 CALL                             R6 1 0
      212 GETUPVAL                         R6 1
      213 GETTABLEKS                       R6 R6 K10 ["isCatalogAsset"]
      215 GETTABLEKS                       R7 R0 K0 ["props"]
      217 GETTABLEKS                       R7 R7 K11 ["assetTypeEnum"]
      219 CALL                             R6 1 1
      220 JUMPIFNOT                        R6 ; [+55]
      221 GETTABLEKS                       R6 R0 K33 ["canOfferPublishOnApproval"]
      223 CALL                             R6 0 1
      224 JUMPIFNOT                        R6 ; [+30]
      225 GETTABLEKS                       R6 R0 K34 ["fetchPublishingPreferences"]
      227 GETTABLEKS                       R8 R0 K0 ["props"]
      229 GETTABLEKS                       R8 R8 K35 ["groupId"]
      231 JUMPIFNOT                        R8 ; [+14]
      232 GETTABLEKS                       R8 R0 K0 ["props"]
      234 GETTABLEKS                       R8 R8 K35 ["groupId"]
      236 GETUPVAL                         R9 2
      237 GETTABLEKS                       R9 R9 K36 ["None"]
      239 JUMPIFEQ                         R8 R9 ; [+6]
      241 GETTABLEKS                       R7 R0 K0 ["props"]
      243 GETTABLEKS                       R7 R7 K35 ["groupId"]
      245 JUMP                             ; [+1]
      246 LOADNIL                          R7
      247 CALL                             R6 1 0
      248 GETTABLEKS                       R6 R0 K37 ["fetchPublishingFeePreview"]
      250 GETTABLEKS                       R7 R0 K0 ["props"]
      252 GETTABLEKS                       R7 R7 K11 ["assetTypeEnum"]
      254 CALL                             R6 1 0
      255 GETTABLEKS                       R6 R0 K0 ["props"]
      257 GETTABLEKS                       R6 R6 K38 ["dispatchFetchUploadFeeWithMetadata"]
      259 GETTABLEKS                       R7 R0 K0 ["props"]
      261 GETTABLEKS                       R7 R7 K13 ["Network"]
      263 GETTABLEKS                       R7 R7 K14 ["networkInterface"]
      265 GETTABLEKS                       R8 R0 K0 ["props"]
      267 GETTABLEKS                       R8 R8 K11 ["assetTypeEnum"]
      269 LOADB                            R9 0
      270 GETTABLEKS                       R10 R0 K0 ["props"]
      272 GETTABLEKS                       R10 R10 K2 ["instances"]
      274 CALL                             R6 4 0
      275 JUMP                             ; [+33]
      276 GETUPVAL                         R6 1
      277 GETTABLEKS                       R6 R6 K39 ["isUGCBundleType"]
      279 GETTABLEKS                       R7 R0 K0 ["props"]
      281 GETTABLEKS                       R7 R7 K11 ["assetTypeEnum"]
      283 CALL                             R6 1 1
      284 JUMPIFNOT                        R6 ; [+21]
      285 GETTABLEKS                       R6 R0 K0 ["props"]
      287 GETTABLEKS                       R6 R6 K38 ["dispatchFetchUploadFeeWithMetadata"]
      289 GETTABLEKS                       R7 R0 K0 ["props"]
      291 GETTABLEKS                       R7 R7 K13 ["Network"]
      293 GETTABLEKS                       R7 R7 K14 ["networkInterface"]
      295 GETTABLEKS                       R8 R0 K0 ["props"]
      297 GETTABLEKS                       R8 R8 K11 ["assetTypeEnum"]
      299 LOADB                            R9 1
      300 GETTABLEKS                       R10 R0 K0 ["props"]
      302 GETTABLEKS                       R10 R10 K2 ["instances"]
      304 CALL                             R6 4 0
      305 JUMP                             ; [+3]
      306 GETTABLEKS                       R6 R0 K40 ["getPublishingRequirements"]
      308 CALL                             R6 0 0
      309 GETTABLEKS                       R6 R0 K0 ["props"]
      311 GETTABLEKS                       R6 R6 K41 ["dispatchSetDescendantPermissions"]
      313 NEWTABLE                         R7 0 0
      315 CALL                             R6 1 0
      316 DUPTABLE                         R8 K43 [{"descendantIds"}]
      317 NEWTABLE                         R9 0 0
      319 SETTABLEKS                       R9 R8 K42 ["descendantIds"]
      321 NAMECALL                         R6 R0 K25 ["setState"]
      323 CALL                             R6 2 0
      324 NEWTABLE                         R6 0 0
      326 JUMPIFNOT                        R2 ; [+50]
      327 GETTABLEKS                       R7 R0 K0 ["props"]
      329 GETTABLEKS                       R7 R7 K11 ["assetTypeEnum"]
      331 GETIMPORT                        R8 K47 [Enum.AssetType.Model]
      333 JUMPIFNOTEQ                      R7 R8 ; [+43]
      335 GETIMPORT                        R7 K49 [pairs]
      337 MOVE                             R8 R2
      338 CALL                             R7 1 3
      339 FORGPREP_NEXT                    R7
      340 NAMECALL                         R12 R11 K50 ["GetDescendants"]
      342 CALL                             R12 1 1
      343 GETIMPORT                        R13 K49 [pairs]
      345 MOVE                             R14 R12
      346 CALL                             R13 1 3
      347 FORGPREP_NEXT                    R13
      348 LOADK                            R20 K51 ["Sound"]
      349 NAMECALL                         R18 R17 K52 ["IsA"]
      351 CALL                             R18 2 1
      352 JUMPIFNOT                        R18 ; [+14]
      353 GETIMPORT                        R18 K55 [string.gsub]
      355 GETTABLEKS                       R19 R17 K56 ["SoundId"]
      357 LOADK                            R20 K57 ["rbxassetid://"]
      358 LOADK                            R21 K28 [""]
      359 CALL                             R18 3 1
      360 FASTCALL2                        TABLE_INSERT R6 R18 ; [+5]
      362 MOVE                             R20 R6
      363 MOVE                             R21 R18
      364 GETIMPORT                        R19 K60 [table.insert]
      366 CALL                             R19 2 0
      367 FORGLOOP                         R13 2 ; [-20]
      369 FORGLOOP                         R7 2 ; [-30]
      371 DUPTABLE                         R9 K43 [{"descendantIds"}]
      372 SETTABLEKS                       R6 R9 K42 ["descendantIds"]
      374 NAMECALL                         R7 R0 K25 ["setState"]
      376 CALL                             R7 2 0
      377 RETURN                           R0 0

PROTO_88:
        0 DUPTABLE                         R0 K1 [{"isAssetTypeSelectionAllowed"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["isAssetTypeSelectionAllowed"]
        4 RETURN                           R0 1

PROTO_89:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["JSONDecode"]
        3 GETUPVAL                         R3 0
        4 MOVE                             R4 R0
        5 FASTPCALL                        pcall 3 ; [+2]
        6 GETIMPORT                        R1 K2 [pcall]
        8 CALL                             R1 3 2
        9 JUMPIFNOT                        R1 ; [+7]
       10 FASTCALL1                        TYPE R2 ; [+3]
       11 MOVE                             R4 R2
       12 GETIMPORT                        R3 K4 [type]
       14 CALL                             R3 1 1
       15 JUMPIFEQKS                       R3 K5 ["table"] ; [+2]
       17 RETURN                           R0 0
       18 GETTABLEKS                       R4 R2 K6 ["Source"]
       20 JUMPIFNOTEQKS                    R4 K7 ["Import"] ; [+4]
       22 GETTABLEKS                       R3 R2 K8 ["AssetIds"]
       24 JUMP                             ; [+1]
       25 MOVE                             R3 R2
       26 FASTCALL1                        TYPE R3 ; [+3]
       27 MOVE                             R5 R3
       28 GETIMPORT                        R4 K4 [type]
       30 CALL                             R4 1 1
       31 JUMPIFEQKS                       R4 K5 ["table"] ; [+2]
       33 RETURN                           R0 0
       34 MOVE                             R4 R3
       35 LOADNIL                          R5
       36 LOADNIL                          R6
       37 FORGPREP                         R4
       38 FASTCALL1                        TONUMBER R8 ; [+3]
       39 MOVE                             R10 R8
       40 GETIMPORT                        R9 K10 [tonumber]
       42 CALL                             R9 1 1
       43 GETUPVAL                         R11 1
       44 FASTCALL1                        TONUMBER R11 ; [+2]
       45 GETIMPORT                        R10 K10 [tonumber]
       47 CALL                             R10 1 1
       48 JUMPIFNOTEQ                      R9 R10 ; [+21]
       50 GETUPVAL                         R9 2
       51 GETTABLEKS                       R9 R9 K11 ["props"]
       53 GETTABLEKS                       R9 R9 K12 ["getVersionHistory"]
       55 GETUPVAL                         R10 2
       56 GETTABLEKS                       R10 R10 K11 ["props"]
       58 GETTABLEKS                       R10 R10 K13 ["Network"]
       60 GETTABLEKS                       R10 R10 K14 ["networkInterface"]
       62 GETUPVAL                         R11 1
       63 GETUPVAL                         R12 2
       64 GETTABLEKS                       R12 R12 K11 ["props"]
       66 GETTABLEKS                       R12 R12 K15 ["assetTypeEnum"]
       68 CALL                             R9 3 0
       69 RETURN                           R0 0
       70 FORGLOOP                         R4 2 ; [-33]
       72 RETURN                           R0 0

PROTO_90:
        0 NAMECALL                         R1 R0 K0 ["attachXButtonCallback"]
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["hasAllowedAssetTypesForRelease"]
        6 GETTABLEKS                       R2 R0 K2 ["props"]
        8 GETTABLEKS                       R2 R2 K3 ["allowedAssetTypesForRelease"]
       10 CALL                             R1 1 1
       11 JUMPIFNOT                        R1 ; [+22]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K4 ["isBuyableMarketplaceAsset"]
       15 GETTABLEKS                       R3 R0 K2 ["props"]
       17 GETTABLEKS                       R3 R3 K5 ["assetTypeEnum"]
       19 CALL                             R2 1 1
       20 NOT                              R1 R2
       21 JUMPIFNOT                        R1 ; [+12]
       22 GETUPVAL                         R2 1
       23 CALL                             R2 0 1
       24 JUMPIFNOT                        R2 ; [+8]
       25 GETUPVAL                         R2 0
       26 GETTABLEKS                       R2 R2 K6 ["isTextDocumentAsset"]
       28 GETTABLEKS                       R3 R0 K2 ["props"]
       30 GETTABLEKS                       R3 R3 K5 ["assetTypeEnum"]
       32 CALL                             R2 1 1
       33 NOT                              R1 R2
       34 NEWCLOSURE                       R4 P0
       35 CAPTURE                          VAL R1
       36 NAMECALL                         R2 R0 K7 ["setState"]
       38 CALL                             R2 2 0
       39 NAMECALL                         R2 R0 K8 ["getAssetInformation"]
       41 CALL                             R2 1 0
       42 GETTABLEKS                       R2 R0 K2 ["props"]
       44 GETTABLEKS                       R2 R2 K9 ["assetId"]
       46 JUMPIFNOT                        R2 ; [+16]
       47 GETTABLEKS                       R3 R0 K2 ["props"]
       49 GETTABLEKS                       R3 R3 K10 ["getVersionHistory"]
       51 GETTABLEKS                       R4 R0 K2 ["props"]
       53 GETTABLEKS                       R4 R4 K11 ["Network"]
       55 GETTABLEKS                       R4 R4 K12 ["networkInterface"]
       57 MOVE                             R5 R2
       58 GETTABLEKS                       R6 R0 K2 ["props"]
       60 GETTABLEKS                       R6 R6 K5 ["assetTypeEnum"]
       62 CALL                             R3 3 0
       63 GETUPVAL                         R3 2
       64 CALL                             R3 0 1
       65 JUMPIFNOT                        R3 ; [+12]
       66 JUMPIFNOT                        R2 ; [+11]
       67 GETUPVAL                         R3 3
       68 LOADK                            R5 K13 ["AssetsUploaded"]
       69 NEWCLOSURE                       R6 P1
       70 CAPTURE                          UPVAL U4
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R0
       73 NAMECALL                         R3 R3 K14 ["Bind"]
       75 CALL                             R3 3 1
       76 SETTABLEKS                       R3 R0 K15 ["assetsUploadedConnection"]
       78 NAMECALL                         R3 R0 K16 ["getDefaultBundleDataSharing"]
       80 CALL                             R3 1 0
       81 GETTABLEKS                       R3 R0 K2 ["props"]
       83 GETTABLEKS                       R3 R3 K5 ["assetTypeEnum"]
       85 JUMPIFNOT                        R2 ; [+59]
       86 JUMPIFNOT                        R3 ; [+58]
       87 GETUPVAL                         R4 0
       88 GETTABLEKS                       R4 R4 K17 ["isMarketplaceAsset"]
       90 MOVE                             R5 R3
       91 CALL                             R4 1 1
       92 JUMPIFNOT                        R4 ; [+52]
       93 GETIMPORT                        R4 K21 [Enum.AssetType.Animation]
       95 JUMPIFEQ                         R3 R4 ; [+49]
       97 GETUPVAL                         R4 2
       98 CALL                             R4 0 1
       99 JUMPIFNOT                        R4 ; [+8]
      100 GETIMPORT                        R4 K23 [Enum.AssetType.Image]
      102 JUMPIFEQ                         R3 R4 ; [+42]
      104 GETIMPORT                        R4 K25 [Enum.AssetType.Mesh]
      106 JUMPIFEQ                         R3 R4 ; [+38]
      108 GETTABLEKS                       R4 R0 K2 ["props"]
      110 GETTABLEKS                       R4 R4 K26 ["dispatchGetFiatProduct"]
      112 GETTABLEKS                       R5 R0 K2 ["props"]
      114 GETTABLEKS                       R5 R5 K11 ["Network"]
      116 GETTABLEKS                       R5 R5 K12 ["networkInterface"]
      118 MOVE                             R6 R2
      119 MOVE                             R7 R3
      120 CALL                             R4 3 0
      121 GETUPVAL                         R4 5
      122 CALL                             R4 0 1
      123 JUMPIFNOT                        R4 ; [+21]
      124 JUMPIFNOT                        R3 ; [+7]
      125 GETUPVAL                         R5 6
      126 GETTABLEKS                       R5 R5 K27 ["MONETIZABLE_ASSET_TYPES"]
      128 GETTABLEKS                       R6 R3 K28 ["Name"]
      130 GETTABLE                         R4 R5 R6
      131 JUMP                             ; [+1]
      132 LOADB                            R4 0
      133 JUMPIFNOT                        R4 ; [+11]
      134 GETTABLEKS                       R5 R0 K2 ["props"]
      136 GETTABLEKS                       R5 R5 K29 ["dispatchGetSellerStatus"]
      138 GETTABLEKS                       R6 R0 K2 ["props"]
      140 GETTABLEKS                       R6 R6 K11 ["Network"]
      142 GETTABLEKS                       R6 R6 K12 ["networkInterface"]
      144 CALL                             R5 1 0
      145 RETURN                           R0 0

PROTO_91:
        0 NAMECALL                         R1 R0 K0 ["detachXButtonCallback"]
        2 CALL                             R1 1 0
        3 GETTABLEKS                       R1 R0 K1 ["assetsUploadedConnection"]
        5 JUMPIFNOT                        R1 ; [+8]
        6 GETTABLEKS                       R1 R0 K1 ["assetsUploadedConnection"]
        8 NAMECALL                         R1 R1 K2 ["Disconnect"]
       10 CALL                             R1 1 0
       11 LOADNIL                          R1
       12 SETTABLEKS                       R1 R0 K1 ["assetsUploadedConnection"]
       14 RETURN                           R0 0

PROTO_92:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tryPublish"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_93:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K3 [{"showColorPickerRequiredError", "showNameRequiredError", "showDescriptionRequiredError"}]
        2 GETUPVAL                         R5 1
        3 JUMPIFNOT                        R5 ; [+2]
        4 MOVE                             R4 R0
        5 JUMP                             ; [+1]
        6 LOADB                            R4 0
        7 SETTABLEKS                       R4 R3 K0 ["showColorPickerRequiredError"]
        9 MOVE                             R4 R0
       10 JUMPIFNOT                        R4 ; [+10]
       11 GETUPVAL                         R7 2
       12 ORK                              R6 R7 K4 [""]
       13 FASTCALL1                        TOSTRING R6 ; [+2]
       14 GETIMPORT                        R5 K6 [tostring]
       16 CALL                             R5 1 1
       17 JUMPIFEQKS                       R5 K4 [""] ; [+2]
       19 LOADB                            R4 0 +1
       20 LOADB                            R4 1
       21 SETTABLEKS                       R4 R3 K1 ["showNameRequiredError"]
       23 MOVE                             R4 R0
       24 JUMPIFNOT                        R4 ; [+20]
       25 LOADB                            R4 0
       26 GETUPVAL                         R7 3
       27 ORK                              R6 R7 K4 [""]
       28 FASTCALL1                        TOSTRING R6 ; [+2]
       29 GETIMPORT                        R5 K6 [tostring]
       31 CALL                             R5 1 1
       32 JUMPIFNOTEQKS                    R5 K4 [""] ; [+12]
       34 GETUPVAL                         R4 4
       35 GETTABLEKS                       R4 R4 K7 ["isCatalogAsset"]
       37 GETUPVAL                         R5 5
       38 CALL                             R4 1 1
       39 JUMPIF                           R4 ; [+5]
       40 GETUPVAL                         R4 4
       41 GETTABLEKS                       R4 R4 K8 ["isUGCBundleType"]
       43 GETUPVAL                         R5 5
       44 CALL                             R4 1 1
       45 SETTABLEKS                       R4 R3 K2 ["showDescriptionRequiredError"]
       47 NAMECALL                         R1 R1 K9 ["setState"]
       49 CALL                             R1 2 0
       50 RETURN                           R0 0

PROTO_94:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R1 K3 ["Size"]
        8 GETTABLEKS                       R5 R2 K4 ["isAssetPublicOriginalValue"]
       10 GETTABLEKS                       R6 R1 K5 ["currentTab"]
       12 GETTABLEKS                       R7 R2 K6 ["assetId"]
       14 JUMPIF                           R7 ; [+2]
       15 GETTABLEKS                       R7 R1 K6 ["assetId"]
       17 GETTABLEKS                       R9 R2 K8 ["name"]
       19 ORK                              R8 R9 K7 [""]
       20 GETTABLEKS                       R10 R2 K9 ["description"]
       22 ORK                              R9 R10 K7 [""]
       23 GETTABLEKS                       R11 R1 K10 ["screenFlowType"]
       25 GETUPVAL                         R12 0
       26 GETTABLEKS                       R12 R12 K11 ["FLOW_TYPE"]
       28 GETTABLEKS                       R12 R12 K12 ["UPLOAD_FLOW"]
       30 JUMPIFNOTEQ                      R11 R12 ; [+4]
       32 GETTABLEKS                       R10 R1 K13 ["owner"]
       34 JUMP                             ; [+2]
       35 GETTABLEKS                       R10 R2 K13 ["owner"]
       37 GETTABLEKS                       R11 R2 K14 ["allowCopy"]
       39 GETTABLEKS                       R12 R2 K15 ["copyOn"]
       41 GETTABLEKS                       R13 R2 K16 ["allowComment"]
       43 GETTABLEKS                       R14 R2 K17 ["commentOn"]
       45 GETTABLEKS                       R15 R1 K18 ["deleteLocal"]
       47 GETTABLEKS                       R16 R2 K19 ["status"]
       49 GETTABLEKS                       R17 R2 K20 ["isAssetPublic"]
       51 GETTABLEKS                       R18 R2 K21 ["publishingRestriction"]
       53 GETUPVAL                         R20 1
       54 CALL                             R20 0 1
       55 JUMPIFNOT                        R20 ; [+3]
       56 GETTABLEKS                       R19 R2 K22 ["showGetAssetFailed"]
       58 JUMP                             ; [+9]
       59 GETTABLEKS                       R20 R1 K23 ["networkErrorAction"]
       61 GETUPVAL                         R21 2
       62 GETTABLEKS                       R21 R21 K24 ["GET_ASSET_DETAIL_FAILURE_ACTION"]
       64 JUMPIFEQ                         R20 R21 ; [+2]
       66 LOADB                            R19 0 +1
       67 LOADB                            R19 1
       68 GETTABLEKS                       R21 R2 K25 ["isShowChangeDiscardMessageBox"]
       70 OR                               R20 R21 R19
       71 GETTABLEKS                       R21 R2 K26 ["iconFile"]
       73 GETTABLEKS                       R22 R2 K27 ["assetMediaUpdateData"]
       75 GETTABLEKS                       R23 R1 K28 ["assetTypeEnum"]
       77 GETTABLEKS                       R24 R1 K10 ["screenFlowType"]
       79 GETTABLEKS                       R25 R1 K29 ["changeTable"]
       81 JUMPIF                           R25 ; [+2]
       82 NEWTABLE                         R25 0 0
       84 GETTABLEKS                       R26 R1 K30 ["allowedAssetTypesForRelease"]
       86 GETTABLEKS                       R27 R1 K31 ["allowedAssetTypesForFree"]
       88 GETTABLEKS                       R28 R1 K32 ["allowedBundleTypeSettings"]
       90 MOVE                             R29 R16
       91 JUMPIF                           R29 ; [+5]
       92 GETUPVAL                         R29 0
       93 GETTABLEKS                       R29 R29 K33 ["ASSET_STATUS"]
       95 GETTABLEKS                       R29 R29 K34 ["Unknown"]
       97 GETTABLEKS                       R30 R2 K35 ["price"]
       99 GETUPVAL                         R32 3
      100 GETTABLEKS                       R32 R32 K36 ["isUGCBundleType"]
      102 MOVE                             R33 R23
      103 CALL                             R32 1 1
      104 JUMPIFNOT                        R32 ; [+3]
      105 GETTABLEKS                       R31 R1 K37 ["groupBundlesUploadEnabledForUser"]
      107 JUMP                             ; [+11]
      108 GETUPVAL                         R31 4
      109 GETTABLEKS                       R31 R31 K38 ["queryParam"]
      111 MOVE                             R32 R24
      112 MOVE                             R33 R23
      113 GETUPVAL                         R34 4
      114 GETTABLEKS                       R34 R34 K39 ["keys"]
      116 GETTABLEKS                       R34 R34 K40 ["SHOW_OWNERSHIP"]
      118 CALL                             R31 3 1
      119 GETUPVAL                         R32 4
      120 GETTABLEKS                       R32 R32 K38 ["queryParam"]
      122 MOVE                             R33 R24
      123 MOVE                             R34 R23
      124 GETUPVAL                         R35 4
      125 GETTABLEKS                       R35 R35 K39 ["keys"]
      127 GETTABLEKS                       R35 R35 K41 ["SHOW_COPY"]
      129 CALL                             R32 3 1
      130 GETTABLEKS                       R33 R1 K42 ["isPackageAsset"]
      132 JUMPIFNOT                        R33 ; [+1]
      133 LOADB                            R32 0
      134 GETTABLEKS                       R33 R0 K1 ["state"]
      136 GETTABLEKS                       R33 R33 K43 ["isAssetTypeSelectionAllowed"]
      138 JUMPIFNOT                        R33 ; [+13]
      139 GETTABLEKS                       R34 R0 K0 ["props"]
      141 GETTABLEKS                       R34 R34 K10 ["screenFlowType"]
      143 GETUPVAL                         R35 0
      144 GETTABLEKS                       R35 R35 K11 ["FLOW_TYPE"]
      146 GETTABLEKS                       R35 R35 K12 ["UPLOAD_FLOW"]
      148 JUMPIFEQ                         R34 R35 ; [+2]
      150 LOADB                            R33 0 +1
      151 LOADB                            R33 1
      152 GETUPVAL                         R34 4
      153 GETTABLEKS                       R34 R34 K38 ["queryParam"]
      155 MOVE                             R35 R24
      156 MOVE                             R36 R23
      157 GETUPVAL                         R37 4
      158 GETTABLEKS                       R37 R37 K39 ["keys"]
      160 GETTABLEKS                       R37 R37 K44 ["SHOW_COMMENT"]
      162 CALL                             R34 3 1
      163 GETUPVAL                         R35 4
      164 GETTABLEKS                       R35 R35 K38 ["queryParam"]
      166 MOVE                             R36 R24
      167 MOVE                             R37 R23
      168 GETUPVAL                         R38 4
      169 GETTABLEKS                       R38 R38 K39 ["keys"]
      171 GETTABLEKS                       R38 R38 K45 ["SHOW_ASSET_TYPE"]
      173 CALL                             R35 3 1
      174 GETUPVAL                         R36 3
      175 GETTABLEKS                       R36 R36 K46 ["getPreviewType"]
      177 MOVE                             R37 R23
      178 GETTABLEKS                       R38 R1 K47 ["instances"]
      180 CALL                             R36 2 1
      181 GETTABLEKS                       R38 R1 K48 ["animationPackType"]
      183 JUMPIFEQKNIL                     R38 ; [+8]
      185 GETUPVAL                         R37 5
      186 GETTABLEKS                       R37 R37 K49 ["getAvatarAnimationPartThumbnailUri"]
      188 GETTABLEKS                       R38 R1 K48 ["animationPackType"]
      190 CALL                             R37 1 1
      191 JUMP                             ; [+1]
      192 LOADNIL                          R37
      193 GETUPVAL                         R38 2
      194 MOVE                             R40 R24
      195 MOVE                             R41 R23
      196 GETTABLEKS                       R42 R0 K0 ["props"]
      198 GETTABLEKS                       R42 R42 K42 ["isPackageAsset"]
      200 MOVE                             R43 R10
      201 NAMECALL                         R38 R38 K50 ["getAssetconfigContent"]
      203 CALL                             R38 5 1
      204 LOADNIL                          R39
      205 GETUPVAL                         R40 6
      206 CALL                             R40 0 1
      207 JUMPIFNOT                        R40 ; [+52]
      208 GETUPVAL                         R41 0
      209 GETTABLEKS                       R41 R41 K11 ["FLOW_TYPE"]
      211 GETTABLEKS                       R41 R41 K51 ["EDIT_FLOW"]
      213 JUMPIFEQ                         R24 R41 ; [+2]
      215 LOADB                            R40 0 +1
      216 LOADB                            R40 1
      217 JUMPIFNOT                        R40 ; [+25]
      218 GETUPVAL                         R41 2
      219 GETTABLEKS                       R43 R1 K52 ["assetConfigData"]
      221 GETTABLEKS                       R43 R43 K53 ["Creator"]
      223 NAMECALL                         R41 R41 K54 ["isUnsupportedOwner"]
      225 CALL                             R41 2 1
      226 JUMPIFNOT                        R41 ; [+16]
      227 NEWTABLE                         R41 0 1
      229 GETUPVAL                         R42 2
      230 NAMECALL                         R42 R42 K55 ["getGeneralTab"]
      232 CALL                             R42 1 -1
      233 SETLIST                          R41 R42 -1 [1]
      235 MOVE                             R38 R41
      236 GETUPVAL                         R41 2
      237 NAMECALL                         R41 R41 K55 ["getGeneralTab"]
      239 CALL                             R41 1 1
      240 MOVE                             R6 R41
      241 LOADB                            R39 1
      242 JUMP                             ; [+17]
      243 JUMPIFNOT                        R40 ; [+16]
      244 GETIMPORT                        R41 K57 [next]
      246 GETTABLEKS                       R42 R1 K52 ["assetConfigData"]
      248 CALL                             R41 1 1
      249 JUMPIFNOTEQKNIL                  R41 ; [+10]
      251 NEWTABLE                         R41 0 1
      253 GETUPVAL                         R42 2
      254 NAMECALL                         R42 R42 K55 ["getGeneralTab"]
      256 CALL                             R42 1 -1
      257 SETLIST                          R41 R42 -1 [1]
      259 MOVE                             R38 R41
      260 NAMECALL                         R40 R0 K58 ["isLoading"]
      262 CALL                             R40 1 1
      263 GETUPVAL                         R41 7
      264 GETTABLEKS                       R41 R41 K59 ["checkCanSave"]
      266 MOVE                             R42 R25
      267 MOVE                             R43 R8
      268 MOVE                             R44 R9
      269 MOVE                             R45 R6
      270 MOVE                             R46 R24
      271 MOVE                             R47 R23
      272 MOVE                             R48 R22
      273 GETTABLEKS                       R49 R0 K60 ["isValidCatalogAsset"]
      275 CALL                             R49 0 1
      276 GETTABLEKS                       R50 R0 K61 ["validVersionDescriptions"]
      278 CALL                             R50 0 -1
      279 CALL                             R41 -1 1
      280 JUMPIFNOT                        R41 ; [+1]
      281 NOT                              R41 R40
      282 MOVE                             R42 R41
      283 JUMPIFNOT                        R42 ; [+3]
      284 GETTABLEKS                       R43 R1 K62 ["isAvatarItemDialogFlowEnabled"]
      286 NOT                              R42 R43
      287 MOVE                             R41 R42
      288 GETUPVAL                         R42 3
      289 GETTABLEKS                       R42 R42 K63 ["isMakeupAsset"]
      291 MOVE                             R43 R23
      292 CALL                             R42 1 1
      293 JUMPIFNOT                        R42 ; [+5]
      294 GETTABLEKS                       R42 R2 K64 ["selectedColor"]
      296 JUMPIFNOTEQKNIL                  R42 ; [+2]
      298 LOADB                            R41 0
      299 GETUPVAL                         R42 8
      300 CALL                             R42 0 1
      301 JUMPIFNOT                        R42 ; [+12]
      302 JUMPIFNOT                        R33 ; [+11]
      303 GETUPVAL                         R42 9
      304 GETTABLEKS                       R42 R42 K65 ["isMissing"]
      306 MOVE                             R43 R23
      307 GETTABLEKS                       R44 R1 K47 ["instances"]
      309 GETTABLEKS                       R45 R2 K66 ["thumbnailSkinColor"]
      311 CALL                             R42 3 1
      312 JUMPIFNOT                        R42 ; [+1]
      313 LOADB                            R41 0
      314 GETIMPORT                        R42 K70 [Enum.AssetType.Animation]
      316 JUMPIFNOTEQ                      R23 R42 ; [+6]
      318 GETTABLEKS                       R42 R1 K71 ["animationSectionValid"]
      320 JUMPIFNOTEQKB                    R42 FALSE ; [+2]
      322 LOADB                            R41 0
      323 GETUPVAL                         R43 10
      324 GETTABLEKS                       R43 R43 K73 ["SCROLLBAR_PADDING"]
      326 SUBRK                            R42 K72 [-240] R43
      327 GETTABLEKS                       R44 R1 K28 ["assetTypeEnum"]
      329 GETIMPORT                        R45 K75 [Enum.AssetType.Audio]
      331 JUMPIFEQ                         R44 R45 ; [+2]
      333 LOADB                            R43 0 +1
      334 LOADB                            R43 1
      335 GETTABLEKS                       R45 R1 K28 ["assetTypeEnum"]
      337 GETIMPORT                        R46 K77 [Enum.AssetType.Video]
      339 JUMPIFEQ                         R45 R46 ; [+2]
      341 LOADB                            R44 0 +1
      342 LOADB                            R44 1
      343 GETTABLEKS                       R46 R1 K28 ["assetTypeEnum"]
      345 GETIMPORT                        R47 K79 [Enum.AssetType.Model]
      347 JUMPIFEQ                         R46 R47 ; [+2]
      349 LOADB                            R45 0 +1
      350 LOADB                            R45 1
      351 GETTABLEKS                       R47 R1 K28 ["assetTypeEnum"]
      353 GETIMPORT                        R48 K81 [Enum.AssetType.Plugin]
      355 JUMPIFEQ                         R47 R48 ; [+2]
      357 LOADB                            R46 0 +1
      358 LOADB                            R46 1
      359 LOADNIL                          R47
      360 LOADB                            R48 0
      361 GETTABLEKS                       R49 R1 K82 ["Localization"]
      363 LOADK                            R52 K83 ["General"]
      364 LOADK                            R53 K84 ["Proceed"]
      365 NAMECALL                         R50 R49 K85 ["getText"]
      367 CALL                             R50 3 1
      368 LOADK                            R53 K83 ["General"]
      369 LOADK                            R54 K86 ["GoBack"]
      370 NAMECALL                         R51 R49 K85 ["getText"]
      372 CALL                             R51 3 1
      373 LOADK                            R54 K87 ["AssetConfigSharing"]
      374 LOADK                            R55 K88 ["PublicConfirmationHeading"]
      375 NAMECALL                         R52 R49 K85 ["getText"]
      377 CALL                             R52 3 1
      378 LOADK                            R55 K87 ["AssetConfigSharing"]
      379 LOADK                            R56 K89 ["PublicConfirmationMessage"]
      380 NAMECALL                         R53 R49 K85 ["getText"]
      382 CALL                             R53 3 1
      383 LOADK                            R56 K87 ["AssetConfigSharing"]
      384 LOADK                            R57 K90 ["PublicConfirmationTitle"]
      385 NAMECALL                         R54 R49 K85 ["getText"]
      387 CALL                             R54 3 1
      388 GETTABLEKS                       R55 R2 K91 ["isConfirmationDialogEnabled"]
      390 GETTABLEKS                       R56 R2 K92 ["confirmationDialogKey"]
      392 LOADK                            R59 K93 ["AssetConfig"]
      393 LOADK                            R60 K94 ["PublishAssetDialogPublish"]
      394 NAMECALL                         R57 R49 K85 ["getText"]
      396 CALL                             R57 3 1
      397 LOADK                            R60 K83 ["General"]
      398 LOADK                            R61 K95 ["Cancel"]
      399 NAMECALL                         R58 R49 K85 ["getText"]
      401 CALL                             R58 3 1
      402 LOADK                            R61 K93 ["AssetConfig"]
      403 LOADK                            R62 K96 ["PublishAssetDialogDescription"]
      404 NAMECALL                         R59 R49 K85 ["getText"]
      406 CALL                             R59 3 1
      407 LOADK                            R62 K93 ["AssetConfig"]
      408 LOADK                            R63 K97 ["PublishAssetDialogHeading"]
      409 NAMECALL                         R60 R49 K85 ["getText"]
      411 CALL                             R60 3 1
      412 LOADK                            R63 K83 ["General"]
      413 LOADK                            R64 K98 ["RobloxStudio"]
      414 NAMECALL                         R61 R49 K85 ["getText"]
      416 CALL                             R61 3 1
      417 GETUPVAL                         R63 11
      418 CALL                             R63 0 1
      419 JUMPIFNOT                        R63 ; [+8]
      420 GETUPVAL                         R62 3
      421 GETTABLEKS                       R62 R62 K99 ["getPublishOnApprovalFee"]
      423 GETTABLEKS                       R63 R0 K100 ["getPublishInfo"]
      425 CALL                             R63 0 -1
      426 CALL                             R62 -1 1
      427 JUMP                             ; [+1]
      428 LOADN                            R62 0
      429 GETTABLEKS                       R63 R2 K101 ["isPublishAssetsDialogEnabled"]
      431 JUMPIF                           R43 ; [+3]
      432 GETUPVAL                         R64 12
      433 JUMPIFNOT                        R64 ; [+3]
      434 JUMPIFNOT                        R44 ; [+2]
      435 NOT                              R47 R5
      436 JUMP                             ; [+2]
      437 JUMPIFNOT                        R45 ; [+1]
      438 LOADB                            R47 1
      439 JUMPIF                           R43 ; [+3]
      440 GETUPVAL                         R64 12
      441 JUMPIFNOT                        R64 ; [+2]
      442 JUMPIFNOT                        R44 ; [+1]
      443 LOADB                            R48 1
      444 JUMPIF                           R43 ; [+3]
      445 GETUPVAL                         R64 12
      446 JUMPIFNOT                        R64 ; [+2]
      447 JUMPIFNOT                        R44 ; [+1]
      448 MOVE                             R11 R17
      449 GETUPVAL                         R64 3
      450 GETTABLEKS                       R64 R64 K63 ["isMakeupAsset"]
      452 MOVE                             R65 R23
      453 CALL                             R64 1 1
      454 MOVE                             R65 R64
      455 JUMPIFNOT                        R65 ; [+6]
      456 GETTABLEKS                       R66 R2 K64 ["selectedColor"]
      458 JUMPIFEQKNIL                     R66 ; [+2]
      460 LOADB                            R65 0 +1
      461 LOADB                            R65 1
      462 GETUPVAL                         R66 13
      463 GETTABLEKS                       R66 R66 K102 ["createElement"]
      465 LOADK                            R67 K103 ["Frame"]
      466 DUPTABLE                         R68 K108 [{["Size"], ["BackgroundTransparency"] = 0, ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      467 SETTABLEKS                       R4 R68 K3 ["Size"]
      469 GETTABLEKS                       R69 R3 K109 ["assetConfig"]
      471 GETTABLEKS                       R69 R69 K110 ["backgroundColor"]
      473 SETTABLEKS                       R69 R68 K106 ["BackgroundColor3"]
      475 DUPTABLE                         R69 K117 [{"UIListLayout", "AssetConfigMessageBox", "AvatarItemMessageBox", "AssetConfigMakeAssetPublicMessageBox", "MainPage", "Footer"}]
      476 GETUPVAL                         R70 13
      477 GETTABLEKS                       R70 R70 K102 ["createElement"]
      479 LOADK                            R71 K111 ["UIListLayout"]
      480 DUPTABLE                         R72 K123 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
      481 GETIMPORT                        R73 K125 [Enum.FillDirection.Vertical]
      483 SETTABLEKS                       R73 R72 K118 ["FillDirection"]
      485 GETIMPORT                        R73 K127 [Enum.HorizontalAlignment.Left]
      487 SETTABLEKS                       R73 R72 K119 ["HorizontalAlignment"]
      489 GETIMPORT                        R73 K129 [Enum.VerticalAlignment.Bottom]
      491 SETTABLEKS                       R73 R72 K120 ["VerticalAlignment"]
      493 GETIMPORT                        R73 K131 [Enum.SortOrder.LayoutOrder]
      495 SETTABLEKS                       R73 R72 K121 ["SortOrder"]
      497 GETIMPORT                        R73 K134 [UDim.new]
      499 LOADN                            R74 0
      500 LOADN                            R75 0
      501 CALL                             R73 2 1
      502 SETTABLEKS                       R73 R72 K122 ["Padding"]
      504 CALL                             R70 2 1
      505 SETTABLEKS                       R70 R69 K111 ["UIListLayout"]
      507 MOVE                             R70 R20
      508 JUMPIFNOT                        R70 ; [+9]
      509 GETUPVAL                         R70 13
      510 GETTABLEKS                       R70 R70 K102 ["createElement"]
      512 GETUPVAL                         R71 14
      513 GETTABLEKS                       R72 R0 K135 ["getMessageBoxProps"]
      515 MOVE                             R73 R19
      516 CALL                             R72 1 -1
      517 CALL                             R70 -1 1
      518 SETTABLEKS                       R70 R69 K112 ["AssetConfigMessageBox"]
      520 GETTABLEKS                       R70 R1 K62 ["isAvatarItemDialogFlowEnabled"]
      522 JUMPIFNOT                        R70 ; [+33]
      523 GETUPVAL                         R70 13
      524 GETTABLEKS                       R70 R70 K102 ["createElement"]
      526 GETUPVAL                         R72 15
      527 CALL                             R72 0 1
      528 JUMPIFNOT                        R72 ; [+2]
      529 GETUPVAL                         R71 16
      530 JUMP                             ; [+1]
      531 GETUPVAL                         R71 17
      532 DUPTABLE                         R72 K140 [{"OnUploadConfirmed", "UploadFee", "ItemName", "PublishingFee"}]
      533 NEWCLOSURE                       R73 P0
      534 CAPTURE                          VAL R0
      535 SETTABLEKS                       R73 R72 K136 ["OnUploadConfirmed"]
      537 GETTABLEKS                       R74 R1 K141 ["uploadFee"]
      539 ORK                              R73 R74 K7 [""]
      540 SETTABLEKS                       R73 R72 K137 ["UploadFee"]
      542 GETTABLEKS                       R74 R2 K8 ["name"]
      544 ORK                              R73 R74 K7 [""]
      545 SETTABLEKS                       R73 R72 K138 ["ItemName"]
      547 GETUPVAL                         R74 11
      548 CALL                             R74 0 1
      549 JUMPIFNOT                        R74 ; [+2]
      550 MOVE                             R73 R62
      551 JUMP                             ; [+1]
      552 LOADNIL                          R73
      553 SETTABLEKS                       R73 R72 K139 ["PublishingFee"]
      555 CALL                             R70 2 1
      556 SETTABLEKS                       R70 R69 K113 ["AvatarItemMessageBox"]
      558 JUMPIFNOT                        R63 ; [+27]
      559 GETUPVAL                         R70 13
      560 GETTABLEKS                       R70 R70 K102 ["createElement"]
      562 GETUPVAL                         R71 18
      563 DUPTABLE                         R72 K152 [{["AcceptText"], ["CancelText"], ["ConfirmationKey"] = , ["Description"], ["Enabled"], ["Heading"], ["OnAccepted"], ["OnCanceled"], ["Title"]}]
      564 SETTABLEKS                       R57 R72 K142 ["AcceptText"]
      566 SETTABLEKS                       R58 R72 K143 ["CancelText"]
      568 SETTABLEKS                       R59 R72 K146 ["Description"]
      570 SETTABLEKS                       R63 R72 K147 ["Enabled"]
      572 SETTABLEKS                       R60 R72 K148 ["Heading"]
      574 GETTABLEKS                       R73 R0 K153 ["onAssetPublishDialogAccepted"]
      576 SETTABLEKS                       R73 R72 K149 ["OnAccepted"]
      578 GETTABLEKS                       R73 R0 K154 ["onAssetPublishDialogCanceled"]
      580 SETTABLEKS                       R73 R72 K150 ["OnCanceled"]
      582 SETTABLEKS                       R61 R72 K151 ["Title"]
      584 CALL                             R70 2 1
      585 JUMP                             ; [+1]
      586 LOADNIL                          R70
      587 SETTABLEKS                       R70 R69 K114 ["AssetConfigMakeAssetPublicMessageBox"]
      589 GETUPVAL                         R70 13
      590 GETTABLEKS                       R70 R70 K102 ["createElement"]
      592 LOADK                            R71 K103 ["Frame"]
      593 DUPTABLE                         R72 K156 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      594 GETIMPORT                        R73 K158 [UDim2.new]
      596 LOADN                            R74 1
      597 LOADN                            R75 0
      598 LOADN                            R76 1
      599 LOADN                            R77 -62
      600 CALL                             R73 4 1
      601 SETTABLEKS                       R73 R72 K3 ["Size"]
      603 DUPTABLE                         R73 K168 [{"UIListLayout", "SharingConfirmationDialog", "Preview", "VerticalLine", "LoadingIndicatorWrapper", "PublishAsset", "Versions", "Sales", "OverrideAsset", "PackagePermissions"}]
      604 GETUPVAL                         R74 13
      605 GETTABLEKS                       R74 R74 K102 ["createElement"]
      607 LOADK                            R75 K111 ["UIListLayout"]
      608 DUPTABLE                         R76 K123 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
      609 GETIMPORT                        R77 K170 [Enum.FillDirection.Horizontal]
      611 SETTABLEKS                       R77 R76 K118 ["FillDirection"]
      613 GETIMPORT                        R77 K127 [Enum.HorizontalAlignment.Left]
      615 SETTABLEKS                       R77 R76 K119 ["HorizontalAlignment"]
      617 GETIMPORT                        R77 K172 [Enum.VerticalAlignment.Top]
      619 SETTABLEKS                       R77 R76 K120 ["VerticalAlignment"]
      621 GETIMPORT                        R77 K131 [Enum.SortOrder.LayoutOrder]
      623 SETTABLEKS                       R77 R76 K121 ["SortOrder"]
      625 GETIMPORT                        R77 K134 [UDim.new]
      627 LOADN                            R78 0
      628 LOADN                            R79 0
      629 CALL                             R77 2 1
      630 SETTABLEKS                       R77 R76 K122 ["Padding"]
      632 CALL                             R74 2 1
      633 SETTABLEKS                       R74 R73 K111 ["UIListLayout"]
      635 GETUPVAL                         R74 13
      636 GETTABLEKS                       R74 R74 K102 ["createElement"]
      638 GETUPVAL                         R75 18
      639 DUPTABLE                         R76 K173 [{"AcceptText", "CancelText", "ConfirmationKey", "Description", "Enabled", "Heading", "OnAccepted", "OnCanceled", "Title"}]
      640 SETTABLEKS                       R50 R76 K142 ["AcceptText"]
      642 SETTABLEKS                       R51 R76 K143 ["CancelText"]
      644 SETTABLEKS                       R56 R76 K144 ["ConfirmationKey"]
      646 SETTABLEKS                       R53 R76 K146 ["Description"]
      648 SETTABLEKS                       R55 R76 K147 ["Enabled"]
      650 SETTABLEKS                       R52 R76 K148 ["Heading"]
      652 GETTABLEKS                       R77 R0 K174 ["onDialogAccepted"]
      654 SETTABLEKS                       R77 R76 K149 ["OnAccepted"]
      656 GETTABLEKS                       R77 R0 K175 ["onDialogCanceled"]
      658 SETTABLEKS                       R77 R76 K150 ["OnCanceled"]
      660 SETTABLEKS                       R54 R76 K151 ["Title"]
      662 CALL                             R74 2 1
      663 SETTABLEKS                       R74 R73 K159 ["SharingConfirmationDialog"]
      665 GETUPVAL                         R74 13
      666 GETTABLEKS                       R74 R74 K102 ["createElement"]
      668 GETUPVAL                         R75 19
      669 DUPTABLE                         R76 K191 [{["TotalWidth"] = 240, ["TabItems"], ["CurrentTab"], ["PreviewType"], ["ScreenFlowType"], ["AssetStatus"], ["AssetId"], ["IconFile"], ["AssetTypeEnum"], ["AllowedBundleTypeSettings"], ["OnTabSelect"], ["ChooseThumbnail"], ["LayoutOrder"] = 1, ["assetTypeEnum"], ["selectedColor"], ["thumbnailCameraPreset"], ["thumbnailSkinColor"], ["animationTypeThumbnailUri"]}]
      670 SETTABLEKS                       R38 R76 K178 ["TabItems"]
      672 SETTABLEKS                       R6 R76 K179 ["CurrentTab"]
      674 SETTABLEKS                       R36 R76 K180 ["PreviewType"]
      676 SETTABLEKS                       R24 R76 K181 ["ScreenFlowType"]
      678 SETTABLEKS                       R16 R76 K182 ["AssetStatus"]
      680 SETTABLEKS                       R7 R76 K183 ["AssetId"]
      682 SETTABLEKS                       R21 R76 K184 ["IconFile"]
      684 SETTABLEKS                       R23 R76 K185 ["AssetTypeEnum"]
      686 SETTABLEKS                       R28 R76 K186 ["AllowedBundleTypeSettings"]
      688 GETTABLEKS                       R77 R0 K192 ["onTabSelect"]
      690 SETTABLEKS                       R77 R76 K187 ["OnTabSelect"]
      692 GETTABLEKS                       R77 R0 K193 ["chooseThumbnail"]
      694 SETTABLEKS                       R77 R76 K188 ["ChooseThumbnail"]
      696 SETTABLEKS                       R23 R76 K28 ["assetTypeEnum"]
      698 JUMPIFNOT                        R64 ; [+3]
      699 GETTABLEKS                       R77 R2 K64 ["selectedColor"]
      701 JUMP                             ; [+1]
      702 LOADNIL                          R77
      703 SETTABLEKS                       R77 R76 K64 ["selectedColor"]
      705 GETUPVAL                         R78 20
      706 CALL                             R78 0 1
      707 JUMPIFNOT                        R78 ; [+3]
      708 GETTABLEKS                       R77 R2 K189 ["thumbnailCameraPreset"]
      710 JUMP                             ; [+1]
      711 LOADNIL                          R77
      712 SETTABLEKS                       R77 R76 K189 ["thumbnailCameraPreset"]
      714 GETUPVAL                         R78 8
      715 CALL                             R78 0 1
      716 JUMPIFNOT                        R78 ; [+3]
      717 GETTABLEKS                       R77 R2 K66 ["thumbnailSkinColor"]
      719 JUMP                             ; [+1]
      720 LOADNIL                          R77
      721 SETTABLEKS                       R77 R76 K66 ["thumbnailSkinColor"]
      723 SETTABLEKS                       R37 R76 K190 ["animationTypeThumbnailUri"]
      725 CALL                             R74 2 1
      726 SETTABLEKS                       R74 R73 K160 ["Preview"]
      728 GETUPVAL                         R74 21
      729 GETTABLEKS                       R74 R74 K102 ["createElement"]
      731 GETUPVAL                         R75 22
      732 GETTABLEKS                       R75 R75 K194 ["Divider"]
      734 DUPTABLE                         R76 K197 [{["orientation"], ["LayoutOrder"] = 2}]
      735 GETUPVAL                         R77 22
      736 GETTABLEKS                       R77 R77 K198 ["Enums"]
      738 GETTABLEKS                       R77 R77 K199 ["DividerOrientation"]
      740 GETTABLEKS                       R77 R77 K124 ["Vertical"]
      742 SETTABLEKS                       R77 R76 K195 ["orientation"]
      744 CALL                             R74 2 1
      745 SETTABLEKS                       R74 R73 K161 ["VerticalLine"]
      747 MOVE                             R74 R40
      748 JUMPIFNOT                        R74 ; [+45]
      749 GETUPVAL                         R74 13
      750 GETTABLEKS                       R74 R74 K102 ["createElement"]
      752 GETUPVAL                         R75 23
      753 DUPTABLE                         R76 K201 [{["LayoutOrder"] = 3, ["Size"]}]
      754 GETIMPORT                        R77 K158 [UDim2.new]
      756 LOADN                            R78 1
      757 LOADN                            R79 -240
      758 LOADN                            R80 1
      759 LOADN                            R81 0
      760 CALL                             R77 4 1
      761 SETTABLEKS                       R77 R76 K3 ["Size"]
      763 DUPTABLE                         R77 K203 [{"LoadingIndicator"}]
      764 GETUPVAL                         R78 13
      765 GETTABLEKS                       R78 R78 K102 ["createElement"]
      767 GETUPVAL                         R79 24
      768 DUPTABLE                         R80 K206 [{"Size", "AnchorPoint", "Position"}]
      769 GETIMPORT                        R81 K208 [UDim2.fromOffset]
      771 LOADN                            R82 100
      772 LOADN                            R83 100
      773 CALL                             R81 2 1
      774 SETTABLEKS                       R81 R80 K3 ["Size"]
      776 GETIMPORT                        R81 K210 [Vector2.new]
      778 LOADK                            R82 K211 [0.5]
      779 LOADK                            R83 K211 [0.5]
      780 CALL                             R81 2 1
      781 SETTABLEKS                       R81 R80 K204 ["AnchorPoint"]
      783 GETIMPORT                        R81 K213 [UDim2.fromScale]
      785 LOADK                            R82 K211 [0.5]
      786 LOADK                            R83 K211 [0.5]
      787 CALL                             R81 2 1
      788 SETTABLEKS                       R81 R80 K205 ["Position"]
      790 CALL                             R78 2 1
      791 SETTABLEKS                       R78 R77 K202 ["LoadingIndicator"]
      793 CALL                             R74 3 1
      794 SETTABLEKS                       R74 R73 K162 ["LoadingIndicatorWrapper"]
      796 NOT                              R74 R40
      797 JUMPIFNOT                        R74 ; [+295]
      798 GETUPVAL                         R74 2
      799 MOVE                             R76 R6
      800 NAMECALL                         R74 R74 K214 ["isGeneral"]
      802 CALL                             R74 2 1
      803 JUMPIFNOT                        R74 ; [+289]
      804 GETUPVAL                         R74 13
      805 GETTABLEKS                       R74 R74 K102 ["createElement"]
      807 GETUPVAL                         R75 25
      808 NEWTABLE                         R76 128 0
      810 GETIMPORT                        R77 K158 [UDim2.new]
      812 LOADN                            R78 1
      813 LOADN                            R79 -240
      814 LOADN                            R80 1
      815 LOADN                            R81 0
      816 CALL                             R77 4 1
      817 SETTABLEKS                       R77 R76 K3 ["Size"]
      819 SETTABLEKS                       R47 R76 K215 ["allowSelectPrivate"]
      821 SETTABLEKS                       R7 R76 K6 ["assetId"]
      823 SETTABLEKS                       R8 R76 K8 ["name"]
      825 SETTABLEKS                       R9 R76 K9 ["description"]
      827 SETTABLEKS                       R10 R76 K13 ["owner"]
      829 SETTABLEKS                       R11 R76 K14 ["allowCopy"]
      831 SETTABLEKS                       R12 R76 K15 ["copyOn"]
      833 SETTABLEKS                       R13 R76 K16 ["allowComment"]
      835 SETTABLEKS                       R14 R76 K17 ["commentOn"]
      837 SETTABLEKS                       R15 R76 K18 ["deleteLocal"]
      839 SETTABLEKS                       R17 R76 K20 ["isAssetPublic"]
      841 SETTABLEKS                       R18 R76 K21 ["publishingRestriction"]
      843 SETTABLEKS                       R23 R76 K28 ["assetTypeEnum"]
      845 GETUPVAL                         R78 20
      846 CALL                             R78 0 1
      847 JUMPIFNOT                        R78 ; [+3]
      848 GETTABLEKS                       R77 R2 K189 ["thumbnailCameraPreset"]
      850 JUMP                             ; [+1]
      851 LOADNIL                          R77
      852 SETTABLEKS                       R77 R76 K189 ["thumbnailCameraPreset"]
      854 GETUPVAL                         R78 20
      855 CALL                             R78 0 1
      856 JUMPIFNOT                        R78 ; [+3]
      857 GETTABLEKS                       R77 R0 K216 ["onThumbnailCameraPresetSelected"]
      859 JUMP                             ; [+1]
      860 LOADNIL                          R77
      861 SETTABLEKS                       R77 R76 K216 ["onThumbnailCameraPresetSelected"]
      863 GETUPVAL                         R78 8
      864 CALL                             R78 0 1
      865 JUMPIFNOT                        R78 ; [+3]
      866 GETTABLEKS                       R77 R2 K66 ["thumbnailSkinColor"]
      868 JUMP                             ; [+1]
      869 LOADNIL                          R77
      870 SETTABLEKS                       R77 R76 K66 ["thumbnailSkinColor"]
      872 GETUPVAL                         R78 8
      873 CALL                             R78 0 1
      874 JUMPIFNOT                        R78 ; [+3]
      875 GETTABLEKS                       R77 R0 K217 ["onThumbnailSkinColorChanged"]
      877 JUMP                             ; [+1]
      878 LOADNIL                          R77
      879 SETTABLEKS                       R77 R76 K217 ["onThumbnailSkinColorChanged"]
      881 GETUPVAL                         R78 8
      882 CALL                             R78 0 1
      883 JUMPIFNOT                        R78 ; [+3]
      884 GETTABLEKS                       R77 R0 K218 ["onThumbnailSkinColorReset"]
      886 JUMP                             ; [+1]
      887 LOADNIL                          R77
      888 SETTABLEKS                       R77 R76 K218 ["onThumbnailSkinColorReset"]
      890 GETTABLEKS                       R77 R0 K219 ["onNameChange"]
      892 SETTABLEKS                       R77 R76 K219 ["onNameChange"]
      894 GETTABLEKS                       R77 R0 K220 ["onDescChange"]
      896 SETTABLEKS                       R77 R76 K220 ["onDescChange"]
      898 GETTABLEKS                       R77 R1 K221 ["groupId"]
      900 SETTABLEKS                       R77 R76 K222 ["preselectedGroupId"]
      902 GETTABLEKS                       R77 R0 K223 ["onAccessChange"]
      904 SETTABLEKS                       R77 R76 K224 ["onOwnerSelected"]
      906 GETTABLEKS                       R77 R0 K225 ["onSharingChanged"]
      908 SETTABLEKS                       R77 R76 K225 ["onSharingChanged"]
      910 GETTABLEKS                       R77 R0 K226 ["onAdditionalImagesChanged"]
      912 SETTABLEKS                       R77 R76 K226 ["onAdditionalImagesChanged"]
      914 GETTABLEKS                       R77 R0 K227 ["toggleCopy"]
      916 SETTABLEKS                       R77 R76 K227 ["toggleCopy"]
      918 GETTABLEKS                       R77 R0 K228 ["toggleComment"]
      920 SETTABLEKS                       R77 R76 K228 ["toggleComment"]
      922 GETTABLEKS                       R77 R0 K229 ["toggleDeleteLocal"]
      924 SETTABLEKS                       R77 R76 K229 ["toggleDeleteLocal"]
      926 GETTABLEKS                       R77 R0 K230 ["onAnimationSelectionChanged"]
      928 SETTABLEKS                       R77 R76 K230 ["onAnimationSelectionChanged"]
      930 GETTABLEKS                       R77 R0 K231 ["onanimationSectionValidityChanged"]
      932 SETTABLEKS                       R77 R76 K231 ["onanimationSectionValidityChanged"]
      934 GETTABLEKS                       R77 R2 K232 ["dataSharingEnabled"]
      936 SETTABLEKS                       R77 R76 K232 ["dataSharingEnabled"]
      938 GETTABLEKS                       R77 R2 K233 ["dataSharingToggled"]
      940 SETTABLEKS                       R77 R76 K233 ["dataSharingToggled"]
      942 GETTABLEKS                       R77 R0 K234 ["onDataConsentToggleClick"]
      944 SETTABLEKS                       R77 R76 K234 ["onDataConsentToggleClick"]
      946 GETUPVAL                         R78 15
      947 CALL                             R78 0 1
      948 JUMPIFNOT                        R78 ; [+3]
      949 GETTABLEKS                       R77 R0 K235 ["checkAvatarItemDependencies"]
      951 JUMP                             ; [+1]
      952 LOADNIL                          R77
      953 SETTABLEKS                       R77 R76 K236 ["onAvatarItemCategorySelected"]
      955 GETTABLEKS                       R77 R0 K237 ["canOfferPublishOnApproval"]
      957 CALL                             R77 0 1
      958 SETTABLEKS                       R77 R76 K238 ["publishOnApprovalEnabled"]
      960 GETTABLEKS                       R77 R1 K239 ["hasPublishingPreferences"]
      962 SETTABLEKS                       R77 R76 K239 ["hasPublishingPreferences"]
      964 GETTABLEKS                       R77 R1 K240 ["hasPublishingFeePreview"]
      966 SETTABLEKS                       R77 R76 K240 ["hasPublishingFeePreview"]
      968 GETTABLEKS                       R77 R1 K241 ["publishingFeePreview"]
      970 SETTABLEKS                       R77 R76 K241 ["publishingFeePreview"]
      972 GETTABLEKS                       R77 R2 K242 ["publishOnApprovalToggled"]
      974 SETTABLEKS                       R77 R76 K242 ["publishOnApprovalToggled"]
      976 GETTABLEKS                       R77 R0 K243 ["onPublishToMarketplaceToggleClick"]
      978 SETTABLEKS                       R77 R76 K243 ["onPublishToMarketplaceToggleClick"]
      980 GETTABLEKS                       R77 R1 K244 ["specialAttributes"]
      982 SETTABLEKS                       R77 R76 K244 ["specialAttributes"]
      984 GETTABLEKS                       R77 R1 K245 ["hasMetadataPermission"]
      986 SETTABLEKS                       R77 R76 K245 ["hasMetadataPermission"]
      988 SETTABLEKS                       R31 R76 K246 ["displayOwnership"]
      990 SETTABLEKS                       R32 R76 K247 ["displayCopy"]
      992 SETTABLEKS                       R34 R76 K248 ["displayComment"]
      994 SETTABLEKS                       R35 R76 K249 ["displayAssetType"]
      996 SETTABLEKS                       R48 R76 K250 ["displaySharing"]
      998 SETTABLEKS                       R33 R76 K251 ["displayAssetTypeSelection"]
     1000 SETTABLEKS                       R39 R76 K252 ["hideCreatorStoreConfiguration"]
     1002 JUMPIFNOT                        R46 ; [+2]
     1003 MOVE                             R77 R26
     1004 JUMP                             ; [+1]
     1005 LOADNIL                          R77
     1006 SETTABLEKS                       R77 R76 K30 ["allowedAssetTypesForRelease"]
     1008 SETTABLEKS                       R27 R76 K31 ["allowedAssetTypesForFree"]
     1010 JUMPIFNOT                        R46 ; [+2]
     1011 MOVE                             R77 R16
     1012 JUMP                             ; [+1]
     1013 LOADNIL                          R77
     1014 SETTABLEKS                       R77 R76 K253 ["newAssetStatus"]
     1016 JUMPIFNOT                        R46 ; [+2]
     1017 MOVE                             R77 R29
     1018 JUMP                             ; [+1]
     1019 LOADNIL                          R77
     1020 SETTABLEKS                       R77 R76 K254 ["currentAssetStatus"]
     1022 JUMPIFNOT                        R46 ; [+3]
     1023 GETTABLEKS                       R77 R0 K255 ["onStatusChange"]
     1025 JUMP                             ; [+1]
     1026 LOADNIL                          R77
     1027 SETTABLEKS                       R77 R76 K255 ["onStatusChange"]
     1029 JUMPIFNOT                        R46 ; [+3]
     1030 GETTABLEKS                       R77 R0 K256 ["onPriceChange"]
     1032 JUMP                             ; [+1]
     1033 LOADNIL                          R77
     1034 SETTABLEKS                       R77 R76 K256 ["onPriceChange"]
     1036 JUMPIFNOT                        R46 ; [+2]
     1037 MOVE                             R77 R30
     1038 JUMP                             ; [+1]
     1039 LOADNIL                          R77
     1040 SETTABLEKS                       R77 R76 K35 ["price"]
     1042 LOADNIL                          R77
     1043 SETTABLEKS                       R77 R76 K257 ["minPrice"]
     1045 LOADNIL                          R77
     1046 SETTABLEKS                       R77 R76 K258 ["maxPrice"]
     1048 LOADNIL                          R77
     1049 SETTABLEKS                       R77 R76 K259 ["feeRate"]
     1051 LOADNIL                          R77
     1052 SETTABLEKS                       R77 R76 K260 ["isPriceValid"]
     1054 LOADN                            R77 3
     1055 SETTABLEKS                       R77 R76 K130 ["LayoutOrder"]
     1057 GETTABLEKS                       R77 R1 K47 ["instances"]
     1059 SETTABLEKS                       R77 R76 K47 ["instances"]
     1061 SETTABLEKS                       R64 R76 K261 ["showColorPicker"]
     1063 JUMPIFNOT                        R64 ; [+3]
     1064 GETTABLEKS                       R77 R2 K262 ["showColorPickerRequiredError"]
     1066 JUMP                             ; [+1]
     1067 LOADNIL                          R77
     1068 SETTABLEKS                       R77 R76 K262 ["showColorPickerRequiredError"]
     1070 GETTABLEKS                       R77 R2 K263 ["showNameRequiredError"]
     1072 SETTABLEKS                       R77 R76 K263 ["showNameRequiredError"]
     1074 GETTABLEKS                       R77 R2 K264 ["showDescriptionRequiredError"]
     1076 SETTABLEKS                       R77 R76 K264 ["showDescriptionRequiredError"]
     1078 JUMPIFNOT                        R64 ; [+3]
     1079 GETTABLEKS                       R77 R2 K64 ["selectedColor"]
     1081 JUMP                             ; [+1]
     1082 LOADNIL                          R77
     1083 SETTABLEKS                       R77 R76 K64 ["selectedColor"]
     1085 JUMPIFNOT                        R64 ; [+3]
     1086 GETTABLEKS                       R77 R0 K265 ["onSelectedColorChange"]
     1088 JUMP                             ; [+1]
     1089 LOADNIL                          R77
     1090 SETTABLEKS                       R77 R76 K266 ["setSelectedColor"]
     1092 CALL                             R74 2 1
     1093 SETTABLEKS                       R74 R73 K163 ["PublishAsset"]
     1095 GETUPVAL                         R74 2
     1096 MOVE                             R76 R6
     1097 NAMECALL                         R74 R74 K267 ["isVersions"]
     1099 CALL                             R74 2 1
     1100 JUMPIFNOT                        R74 ; [+77]
     1101 GETUPVAL                         R74 13
     1102 GETTABLEKS                       R74 R74 K102 ["createElement"]
     1104 GETUPVAL                         R75 26
     1105 DUPTABLE                         R76 K281 [{["Size"], ["assetId"], ["assetTypeEnum"], ["LayoutOrder"] = 3, ["currentItem"], ["rootItems"], ["openInputKey"], ["previousInput"], ["pageIndex"], ["pageRootItems"], ["versionHistory"], ["onDescClicked"], ["closeInput"], ["setVersionError"], ["setPreviousInput"], ["onPageChange"], ["setStates"]}]
     1106 GETIMPORT                        R77 K158 [UDim2.new]
     1108 LOADN                            R78 1
     1109 LOADN                            R79 -240
     1110 LOADN                            R80 1
     1111 LOADN                            R81 -20
     1112 CALL                             R77 4 1
     1113 SETTABLEKS                       R77 R76 K3 ["Size"]
     1115 SETTABLEKS                       R7 R76 K6 ["assetId"]
     1117 SETTABLEKS                       R23 R76 K28 ["assetTypeEnum"]
     1119 GETTABLEKS                       R77 R2 K282 ["versionsCurrentItem"]
     1121 SETTABLEKS                       R77 R76 K268 ["currentItem"]
     1123 GETTABLEKS                       R77 R2 K283 ["versionsRootItems"]
     1125 SETTABLEKS                       R77 R76 K269 ["rootItems"]
     1127 GETTABLEKS                       R77 R2 K284 ["versionsOpenInputKey"]
     1129 SETTABLEKS                       R77 R76 K270 ["openInputKey"]
     1131 GETTABLEKS                       R77 R2 K285 ["versionsPreviousInput"]
     1133 SETTABLEKS                       R77 R76 K271 ["previousInput"]
     1135 GETTABLEKS                       R77 R2 K286 ["versionsPageIndex"]
     1137 SETTABLEKS                       R77 R76 K272 ["pageIndex"]
     1139 GETTABLEKS                       R77 R2 K287 ["versionsPageRootItems"]
     1141 SETTABLEKS                       R77 R76 K273 ["pageRootItems"]
     1143 GETUPVAL                         R78 27
     1144 CALL                             R78 0 1
     1145 JUMPIFNOT                        R78 ; [+3]
     1146 GETTABLEKS                       R77 R1 K288 ["versionHistoryWithDescriptions"]
     1148 JUMP                             ; [+2]
     1149 GETTABLEKS                       R77 R1 K274 ["versionHistory"]
     1151 SETTABLEKS                       R77 R76 K274 ["versionHistory"]
     1153 GETTABLEKS                       R77 R0 K289 ["versionsOnDescClicked"]
     1155 SETTABLEKS                       R77 R76 K275 ["onDescClicked"]
     1157 GETTABLEKS                       R77 R0 K290 ["versionsCloseInput"]
     1159 SETTABLEKS                       R77 R76 K276 ["closeInput"]
     1161 GETTABLEKS                       R77 R0 K277 ["setVersionError"]
     1163 SETTABLEKS                       R77 R76 K277 ["setVersionError"]
     1165 GETTABLEKS                       R77 R0 K291 ["versionsSetPreviousInput"]
     1167 SETTABLEKS                       R77 R76 K278 ["setPreviousInput"]
     1169 GETTABLEKS                       R77 R0 K292 ["versionsOnPageChange"]
     1171 SETTABLEKS                       R77 R76 K279 ["onPageChange"]
     1173 GETTABLEKS                       R77 R0 K293 ["versionsSetStates"]
     1175 SETTABLEKS                       R77 R76 K280 ["setStates"]
     1177 CALL                             R74 2 1
     1178 SETTABLEKS                       R74 R73 K164 ["Versions"]
     1180 GETUPVAL                         R75 2
     1181 MOVE                             R77 R6
     1182 NAMECALL                         R75 R75 K294 ["isSales"]
     1184 CALL                             R75 2 1
     1185 JUMPIFNOT                        R75 ; [+18]
     1186 GETUPVAL                         R74 13
     1187 GETTABLEKS                       R74 R74 K102 ["createElement"]
     1189 GETUPVAL                         R75 28
     1190 DUPTABLE                         R76 K297 [{["size"], ["assetId"], ["layoutOrder"] = 3}]
     1191 GETIMPORT                        R77 K158 [UDim2.new]
     1193 LOADN                            R78 1
     1194 LOADN                            R79 -240
     1195 LOADN                            R80 1
     1196 LOADN                            R81 0
     1197 CALL                             R77 4 1
     1198 SETTABLEKS                       R77 R76 K295 ["size"]
     1200 SETTABLEKS                       R7 R76 K6 ["assetId"]
     1202 CALL                             R74 2 1
     1203 JUMP                             ; [+1]
     1204 LOADNIL                          R74
     1205 SETTABLEKS                       R74 R73 K165 ["Sales"]
     1207 GETUPVAL                         R74 2
     1208 MOVE                             R76 R6
     1209 NAMECALL                         R74 R74 K298 ["isOverride"]
     1211 CALL                             R74 2 1
     1212 JUMPIFNOT                        R74 ; [+56]
     1213 GETUPVAL                         R75 29
     1214 CALL                             R75 0 1
     1215 JUMPIFNOT                        R75 ; [+28]
     1216 GETUPVAL                         R75 3
     1217 GETTABLEKS                       R75 R75 K299 ["isAvatarItemUpdateSupported"]
     1219 MOVE                             R76 R23
     1220 CALL                             R75 1 1
     1221 JUMPIFNOT                        R75 ; [+22]
     1222 GETUPVAL                         R74 21
     1223 GETTABLEKS                       R74 R74 K102 ["createElement"]
     1225 GETUPVAL                         R75 30
     1226 DUPTABLE                         R76 K301 [{["Size"], ["assetTypeEnum"], ["onOverrideAssetSelected"], ["LayoutOrder"] = 3}]
     1227 GETIMPORT                        R77 K158 [UDim2.new]
     1229 LOADN                            R78 1
     1230 LOADN                            R79 -240
     1231 LOADN                            R80 1
     1232 LOADN                            R81 0
     1233 CALL                             R77 4 1
     1234 SETTABLEKS                       R77 R76 K3 ["Size"]
     1236 SETTABLEKS                       R23 R76 K28 ["assetTypeEnum"]
     1238 GETTABLEKS                       R77 R0 K300 ["onOverrideAssetSelected"]
     1240 SETTABLEKS                       R77 R76 K300 ["onOverrideAssetSelected"]
     1242 CALL                             R74 2 1
     1243 JUMP                             ; [+25]
     1244 GETUPVAL                         R74 13
     1245 GETTABLEKS                       R74 R74 K102 ["createElement"]
     1247 GETUPVAL                         R75 31
     1248 DUPTABLE                         R76 K302 [{["Size"], ["assetTypeEnum"], ["instances"], ["onOverrideAssetSelected"], ["LayoutOrder"] = 3}]
     1249 GETIMPORT                        R77 K158 [UDim2.new]
     1251 LOADN                            R78 1
     1252 LOADN                            R79 -240
     1253 LOADN                            R80 1
     1254 LOADN                            R81 0
     1255 CALL                             R77 4 1
     1256 SETTABLEKS                       R77 R76 K3 ["Size"]
     1258 SETTABLEKS                       R23 R76 K28 ["assetTypeEnum"]
     1260 GETTABLEKS                       R77 R1 K47 ["instances"]
     1262 SETTABLEKS                       R77 R76 K47 ["instances"]
     1264 GETTABLEKS                       R77 R0 K300 ["onOverrideAssetSelected"]
     1266 SETTABLEKS                       R77 R76 K300 ["onOverrideAssetSelected"]
     1268 CALL                             R74 2 1
     1269 SETTABLEKS                       R74 R73 K166 ["OverrideAsset"]
     1271 GETUPVAL                         R74 2
     1272 MOVE                             R76 R6
     1273 NAMECALL                         R74 R74 K303 ["isPermissions"]
     1275 CALL                             R74 2 1
     1276 JUMPIFNOT                        R74 ; [+30]
     1277 GETUPVAL                         R74 13
     1278 GETTABLEKS                       R74 R74 K102 ["createElement"]
     1280 GETUPVAL                         R75 32
     1281 GETTABLEKS                       R75 R75 K304 ["AsyncCache"]
     1283 NEWTABLE                         R76 0 0
     1285 NEWTABLE                         R77 0 1
     1287 GETUPVAL                         R78 13
     1288 GETTABLEKS                       R78 R78 K102 ["createElement"]
     1290 GETUPVAL                         R79 33
     1291 DUPTABLE                         R80 K305 [{["Size"], ["AssetId"], ["LayoutOrder"] = 3}]
     1292 GETIMPORT                        R81 K158 [UDim2.new]
     1294 LOADN                            R82 1
     1295 MOVE                             R83 R42
     1296 LOADN                            R84 1
     1297 LOADN                            R85 0
     1298 CALL                             R81 4 1
     1299 SETTABLEKS                       R81 R80 K3 ["Size"]
     1301 SETTABLEKS                       R7 R80 K183 ["AssetId"]
     1303 CALL                             R78 2 -1
     1304 SETLIST                          R77 R78 -1 [1]
     1306 CALL                             R74 3 1
     1307 SETTABLEKS                       R74 R73 K167 ["PackagePermissions"]
     1309 CALL                             R70 3 1
     1310 SETTABLEKS                       R70 R69 K115 ["MainPage"]
     1312 GETUPVAL                         R70 13
     1313 GETTABLEKS                       R70 R70 K102 ["createElement"]
     1315 GETUPVAL                         R71 34
     1316 DUPTABLE                         R72 K311 [{["AssetId"], ["CanSave"], ["publishOnApprovalFee"], ["LayoutOrder"] = 2, ["Size"], ["TryCancel"], ["TryPublish"], ["OnPublishButtonHover"]}]
     1317 GETTABLEKS                       R73 R2 K312 ["overrideAssetId"]
     1319 SETTABLEKS                       R73 R72 K183 ["AssetId"]
     1321 SETTABLEKS                       R41 R72 K306 ["CanSave"]
     1323 GETUPVAL                         R74 11
     1324 CALL                             R74 0 1
     1325 JUMPIFNOT                        R74 ; [+2]
     1326 MOVE                             R73 R62
     1327 JUMP                             ; [+1]
     1328 LOADNIL                          R73
     1329 SETTABLEKS                       R73 R72 K307 ["publishOnApprovalFee"]
     1331 GETIMPORT                        R73 K158 [UDim2.new]
     1333 LOADN                            R74 1
     1334 LOADN                            R75 0
     1335 LOADN                            R76 0
     1336 LOADN                            R77 62
     1337 CALL                             R73 4 1
     1338 SETTABLEKS                       R73 R72 K3 ["Size"]
     1340 GETTABLEKS                       R73 R0 K313 ["tryCancelWithYield"]
     1342 SETTABLEKS                       R73 R72 K308 ["TryCancel"]
     1344 GETTABLEKS                       R73 R0 K314 ["tryPublishWithConfirmDialog"]
     1346 SETTABLEKS                       R73 R72 K309 ["TryPublish"]
     1348 JUMPIF                           R41 ; [+8]
     1349 NEWCLOSURE                       R73 P1
     1350 CAPTURE                          VAL R0
     1351 CAPTURE                          VAL R65
     1352 CAPTURE                          VAL R8
     1353 CAPTURE                          VAL R9
     1354 CAPTURE                          UPVAL U3
     1355 CAPTURE                          VAL R23
     1356 JUMP                             ; [+1]
     1357 LOADNIL                          R73
     1358 SETTABLEKS                       R73 R72 K310 ["OnPublishButtonHover"]
     1360 CALL                             R70 2 1
     1361 SETTABLEKS                       R70 R69 K116 ["Footer"]
     1363 CALL                             R66 3 -1
     1364 RETURN                           R66 -1

PROTO_95:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 GETTABLEKS                       R2 R0 K0 ["idToFiatProductMap"]
        7 JUMPIF                           R2 ; [+2]
        8 NEWTABLE                         R2 0 0
       10 GETTABLEKS                       R3 R0 K1 ["assetConfigData"]
       12 JUMPIF                           R3 ; [+2]
       13 NEWTABLE                         R3 0 0
       15 GETTABLEKS                       R4 R0 K2 ["changed"]
       17 GETTABLEKS                       R5 R0 K3 ["publishingRequirements"]
       19 JUMPIF                           R5 ; [+2]
       20 NEWTABLE                         R5 0 0
       22 GETTABLEKS                       R6 R5 K4 ["verification"]
       24 JUMPIF                           R6 ; [+2]
       25 NEWTABLE                         R6 0 0
       27 GETTABLEKS                       R7 R5 K5 ["publishing"]
       29 JUMPIF                           R7 ; [+2]
       30 NEWTABLE                         R7 0 0
       32 GETTABLEKS                       R8 R7 K6 ["restrictions"]
       34 JUMPIF                           R8 ; [+2]
       35 NEWTABLE                         R8 0 0
       37 NEWTABLE                         R9 0 0
       39 GETUPVAL                         R10 0
       40 GETTABLEKS                       R10 R10 K7 ["contains"]
       42 MOVE                             R11 R9
       43 GETUPVAL                         R12 0
       44 GETTABLEKS                       R12 R12 K8 ["Package"]
       46 CALL                             R10 2 1
       47 GETTABLEKS                       R11 R0 K9 ["isVerifiedCreator"]
       49 GETTABLEKS                       R12 R0 K10 ["versionHistory"]
       51 GETUPVAL                         R14 1
       52 CALL                             R14 0 1
       53 JUMPIFNOT                        R14 ; [+3]
       54 GETTABLEKS                       R13 R0 K11 ["versionHistoryWithDescriptions"]
       56 JUMP                             ; [+1]
       57 LOADNIL                          R13
       58 GETTABLEKS                       R14 R0 K12 ["collaborators"]
       60 JUMPIF                           R14 ; [+2]
       61 NEWTABLE                         R14 0 0
       63 NEWTABLE                         R15 64 0
       65 SETTABLEKS                       R3 R15 K1 ["assetConfigData"]
       67 GETTABLEKS                       R16 R0 K13 ["assetTypeEnum"]
       69 SETTABLEKS                       R16 R15 K13 ["assetTypeEnum"]
       71 GETTABLEKS                       R16 R0 K14 ["assetTypeValidationSucceeded"]
       73 SETTABLEKS                       R16 R15 K14 ["assetTypeValidationSucceeded"]
       75 GETTABLEKS                       R16 R0 K15 ["categoryType"]
       77 SETTABLEKS                       R16 R15 K15 ["categoryType"]
       79 GETTABLEKS                       R16 R0 K16 ["currentScreen"]
       81 SETTABLEKS                       R16 R15 K16 ["currentScreen"]
       83 SETTABLEKS                       R4 R15 K17 ["changeTable"]
       85 GETTABLEKS                       R16 R0 K18 ["screenFlowType"]
       87 SETTABLEKS                       R16 R15 K18 ["screenFlowType"]
       89 GETTABLEKS                       R16 R0 K19 ["instances"]
       91 SETTABLEKS                       R16 R15 K19 ["instances"]
       93 GETUPVAL                         R17 2
       94 JUMPIF                           R17 ; [+2]
       95 GETUPVAL                         R17 3
       96 JUMPIFNOT                        R17 ; [+3]
       97 GETTABLEKS                       R16 R0 K20 ["sourceInstances"]
       99 JUMP                             ; [+1]
      100 LOADNIL                          R16
      101 SETTABLEKS                       R16 R15 K20 ["sourceInstances"]
      103 GETTABLEKS                       R16 R0 K21 ["allowedAssetTypesForRelease"]
      105 SETTABLEKS                       R16 R15 K21 ["allowedAssetTypesForRelease"]
      107 GETTABLEKS                       R16 R0 K22 ["allowedAssetTypesForUpload"]
      109 SETTABLEKS                       R16 R15 K22 ["allowedAssetTypesForUpload"]
      111 GETTABLEKS                       R16 R0 K23 ["allowedAssetTypesForFree"]
      113 SETTABLEKS                       R16 R15 K23 ["allowedAssetTypesForFree"]
      115 GETTABLEKS                       R16 R0 K24 ["allowedBundleTypeSettings"]
      117 SETTABLEKS                       R16 R15 K24 ["allowedBundleTypeSettings"]
      119 GETTABLEKS                       R16 R0 K25 ["currentTab"]
      121 SETTABLEKS                       R16 R15 K25 ["currentTab"]
      123 SETTABLEKS                       R11 R15 K9 ["isVerifiedCreator"]
      125 GETUPVAL                         R17 4
      126 JUMPIFNOT                        R17 ; [+4]
      127 GETTABLEKS                       R17 R7 K27 ["isAllowed"]
      129 ORK                              R16 R17 K26 [False]
      130 JUMP                             ; [+1]
      131 LOADB                            R16 0
      132 SETTABLEKS                       R16 R15 K28 ["isPublishingAllowed"]
      134 SETTABLEKS                       R10 R15 K29 ["isPackageMarketplacePublishAllowed"]
      136 GETTABLEKS                       R16 R0 K30 ["networkError"]
      138 SETTABLEKS                       R16 R15 K30 ["networkError"]
      140 GETTABLEKS                       R16 R0 K31 ["networkErrorAction"]
      142 JUMPIF                           R16 ; [+2]
      143 NEWTABLE                         R16 0 0
      145 SETTABLEKS                       R16 R15 K31 ["networkErrorAction"]
      147 GETTABLEKS                       R16 R0 K32 ["isPackageAsset"]
      149 SETTABLEKS                       R16 R15 K32 ["isPackageAsset"]
      151 GETTABLEKS                       R16 R1 K33 ["assetId"]
      153 JUMPIFNOT                        R16 ; [+9]
      154 GETTABLEKS                       R18 R0 K34 ["packagePermissions"]
      156 GETTABLEKS                       R19 R1 K33 ["assetId"]
      158 GETTABLE                         R17 R18 R19
      159 JUMPIFNOTEQKNIL                  R17 ; [+2]
      161 LOADB                            R16 0 +1
      162 LOADB                            R16 1
      163 SETTABLEKS                       R16 R15 K35 ["hasPackagePermission"]
      165 GETTABLEKS                       R16 R0 K36 ["isUploadFeeEnabled"]
      167 SETTABLEKS                       R16 R15 K36 ["isUploadFeeEnabled"]
      169 GETTABLEKS                       R16 R0 K37 ["descendantPermissions"]
      171 SETTABLEKS                       R16 R15 K37 ["descendantPermissions"]
      173 GETTABLEKS                       R16 R0 K38 ["uploadFee"]
      175 SETTABLEKS                       R16 R15 K38 ["uploadFee"]
      177 GETUPVAL                         R17 5
      178 CALL                             R17 0 1
      179 JUMPIFNOT                        R17 ; [+3]
      180 GETTABLEKS                       R16 R0 K39 ["hasPublishingPreferences"]
      182 JUMP                             ; [+1]
      183 LOADNIL                          R16
      184 SETTABLEKS                       R16 R15 K39 ["hasPublishingPreferences"]
      186 GETUPVAL                         R17 5
      187 CALL                             R17 0 1
      188 JUMPIFNOT                        R17 ; [+3]
      189 GETTABLEKS                       R16 R0 K40 ["hasPublishingFeePreview"]
      191 JUMP                             ; [+1]
      192 LOADNIL                          R16
      193 SETTABLEKS                       R16 R15 K40 ["hasPublishingFeePreview"]
      195 GETUPVAL                         R17 5
      196 CALL                             R17 0 1
      197 JUMPIFNOT                        R17 ; [+3]
      198 GETTABLEKS                       R16 R0 K41 ["publishingFeePreview"]
      200 JUMP                             ; [+1]
      201 LOADNIL                          R16
      202 SETTABLEKS                       R16 R15 K41 ["publishingFeePreview"]
      204 GETTABLEKS                       R16 R0 K42 ["specialAttributes"]
      206 SETTABLEKS                       R16 R15 K42 ["specialAttributes"]
      208 GETTABLEKS                       R16 R0 K43 ["hasMetadataPermission"]
      210 SETTABLEKS                       R16 R15 K43 ["hasMetadataPermission"]
      212 GETTABLEKS                       R16 R0 K44 ["deleteLocal"]
      214 SETTABLEKS                       R16 R15 K44 ["deleteLocal"]
      216 SETTABLEKS                       R12 R15 K10 ["versionHistory"]
      218 SETTABLEKS                       R13 R15 K11 ["versionHistoryWithDescriptions"]
      220 SETTABLEKS                       R14 R15 K45 ["permissions"]
      222 SETTABLEKS                       R8 R15 K46 ["publishingRestrictions"]
      224 GETTABLEKS                       R18 R1 K33 ["assetId"]
      226 GETTABLE                         R17 R2 R18
      227 JUMPIFNOT                        R17 ; [+4]
      228 GETTABLEKS                       R17 R1 K33 ["assetId"]
      230 GETTABLE                         R16 R2 R17
      231 JUMP                             ; [+4]
      232 GETUPVAL                         R16 6
      233 GETTABLEKS                       R16 R16 K47 ["getDefaultFiatProduct"]
      235 CALL                             R16 0 1
      236 SETTABLEKS                       R16 R15 K48 ["fiatProduct"]
      238 GETTABLEKS                       R16 R0 K49 ["groupBundlesUploadEnabledForUser"]
      240 SETTABLEKS                       R16 R15 K49 ["groupBundlesUploadEnabledForUser"]
      242 GETTABLEKS                       R16 R0 K50 ["animationPackType"]
      244 SETTABLEKS                       R16 R15 K50 ["animationPackType"]
      246 GETTABLEKS                       R16 R0 K51 ["animationPackSubName"]
      248 SETTABLEKS                       R16 R15 K51 ["animationPackSubName"]
      250 GETTABLEKS                       R16 R0 K52 ["animationPackWeight"]
      252 SETTABLEKS                       R16 R15 K52 ["animationPackWeight"]
      254 GETTABLEKS                       R16 R0 K53 ["animationPackParentModelName"]
      256 SETTABLEKS                       R16 R15 K53 ["animationPackParentModelName"]
      258 GETTABLEKS                       R16 R0 K54 ["animationSectionValid"]
      260 SETTABLEKS                       R16 R15 K54 ["animationSectionValid"]
      262 GETTABLEKS                       R16 R0 K55 ["isAvatarItemDialogFlowEnabled"]
      264 SETTABLEKS                       R16 R15 K55 ["isAvatarItemDialogFlowEnabled"]
      266 GETUPVAL                         R17 7
      267 CALL                             R17 0 1
      268 JUMPIFNOT                        R17 ; [+3]
      269 GETTABLEKS                       R16 R0 K56 ["thumbnailCameraPreset"]
      271 JUMP                             ; [+1]
      272 LOADNIL                          R16
      273 SETTABLEKS                       R16 R15 K57 ["storedThumbnailCameraPreset"]
      275 GETUPVAL                         R17 8
      276 CALL                             R17 0 1
      277 JUMPIFNOT                        R17 ; [+3]
      278 GETTABLEKS                       R16 R0 K58 ["thumbnailSkinColor"]
      280 JUMP                             ; [+1]
      281 LOADNIL                          R16
      282 SETTABLEKS                       R16 R15 K59 ["storedThumbnailSkinColor"]
      284 RETURN                           R15 1

PROTO_96:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_97:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_98:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_99:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 0
        8 RETURN                           R0 0

PROTO_100:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["None"]
        5 CALL                             R1 1 -1
        6 CALL                             R0 -1 0
        7 RETURN                           R0 0

PROTO_101:
        0 GETUPVAL                         R4 0
        1 CALL                             R4 0 1
        2 JUMPIFNOT                        R4 ; [+9]
        3 GETUPVAL                         R4 1
        4 GETUPVAL                         R5 2
        5 MOVE                             R6 R0
        6 MOVE                             R7 R1
        7 MOVE                             R8 R2
        8 MOVE                             R9 R3
        9 CALL                             R5 4 -1
       10 CALL                             R4 -1 0
       11 RETURN                           R0 0
       12 GETUPVAL                         R4 1
       13 GETUPVAL                         R5 3
       14 MOVE                             R6 R0
       15 MOVE                             R7 R1
       16 MOVE                             R8 R2
       17 CALL                             R5 3 -1
       18 CALL                             R4 -1 0
       19 RETURN                           R0 0

PROTO_102:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 0
        8 RETURN                           R0 0

PROTO_103:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 GETUPVAL                         R1 0
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R3 3
        8 GETTABLEKS                       R3 R3 K0 ["OVERRIDE_ASSET_ID"]
       10 CALL                             R2 1 -1
       11 CALL                             R1 -1 0
       12 RETURN                           R0 0

PROTO_104:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_105:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_106:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADB                            R2 0
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 0
        5 RETURN                           R0 0

PROTO_107:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_108:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADB                            R2 0
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 0
        5 RETURN                           R0 0

PROTO_109:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 0
        8 RETURN                           R0 0

PROTO_110:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_111:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_112:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_113:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 LOADNIL                          R8
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 0
        8 RETURN                           R0 0

PROTO_114:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_115:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_116:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_117:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_118:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_119:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_120:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_121:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_122:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 -1
        8 RETURN                           R4 -1

PROTO_123:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_124:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_125:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_126:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_127:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_128:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_129:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_130:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_131:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_132:
        0 NEWTABLE                         R1 64 0
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U0
        5 SETTABLEKS                       R2 R1 K0 ["getAssetDetails"]
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U1
       10 SETTABLEKS                       R2 R1 K1 ["dispatchGetMarketplaceInfo"]
       12 NEWCLOSURE                       R2 P2
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U2
       15 SETTABLEKS                       R2 R1 K2 ["getVersionHistory"]
       17 NEWCLOSURE                       R2 P3
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U3
       20 SETTABLEKS                       R2 R1 K3 ["makeChangeRequest"]
       22 NEWCLOSURE                       R2 P4
       23 CAPTURE                          VAL R0
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          UPVAL U5
       26 SETTABLEKS                       R2 R1 K4 ["resetUploadResult"]
       28 NEWCLOSURE                       R2 P5
       29 CAPTURE                          UPVAL U6
       30 CAPTURE                          VAL R0
       31 CAPTURE                          UPVAL U7
       32 CAPTURE                          UPVAL U8
       33 SETTABLEKS                       R2 R1 K5 ["postRevertVersion"]
       35 NEWCLOSURE                       R2 P6
       36 CAPTURE                          VAL R0
       37 CAPTURE                          UPVAL U9
       38 SETTABLEKS                       R2 R1 K6 ["postVersionDescription"]
       40 NEWCLOSURE                       R2 P7
       41 CAPTURE                          VAL R0
       42 CAPTURE                          UPVAL U10
       43 CAPTURE                          UPVAL U11
       44 CAPTURE                          UPVAL U12
       45 SETTABLEKS                       R2 R1 K7 ["setTab"]
       47 NEWCLOSURE                       R2 P8
       48 CAPTURE                          VAL R0
       49 CAPTURE                          UPVAL U13
       50 SETTABLEKS                       R2 R1 K8 ["getIsVerifiedCreator"]
       52 GETUPVAL                         R3 14
       53 CALL                             R3 0 1
       54 JUMPIFNOT                        R3 ; [+4]
       55 NEWCLOSURE                       R2 P9
       56 CAPTURE                          VAL R0
       57 CAPTURE                          UPVAL U15
       58 JUMP                             ; [+1]
       59 LOADNIL                          R2
       60 SETTABLEKS                       R2 R1 K9 ["getPublishingPreferences"]
       62 GETUPVAL                         R3 14
       63 CALL                             R3 0 1
       64 JUMPIFNOT                        R3 ; [+4]
       65 NEWCLOSURE                       R2 P10
       66 CAPTURE                          VAL R0
       67 CAPTURE                          UPVAL U16
       68 JUMP                             ; [+1]
       69 LOADNIL                          R2
       70 SETTABLEKS                       R2 R1 K10 ["clearPublishingPreferences"]
       72 GETUPVAL                         R3 14
       73 CALL                             R3 0 1
       74 JUMPIFNOT                        R3 ; [+4]
       75 NEWCLOSURE                       R2 P11
       76 CAPTURE                          VAL R0
       77 CAPTURE                          UPVAL U17
       78 JUMP                             ; [+1]
       79 LOADNIL                          R2
       80 SETTABLEKS                       R2 R1 K11 ["getPublishingFeePreview"]
       82 GETUPVAL                         R3 14
       83 CALL                             R3 0 1
       84 JUMPIFNOT                        R3 ; [+4]
       85 NEWCLOSURE                       R2 P12
       86 CAPTURE                          VAL R0
       87 CAPTURE                          UPVAL U18
       88 JUMP                             ; [+1]
       89 LOADNIL                          R2
       90 SETTABLEKS                       R2 R1 K12 ["clearPublishingFeePreview"]
       92 NEWCLOSURE                       R2 P13
       93 CAPTURE                          VAL R0
       94 CAPTURE                          UPVAL U19
       95 SETTABLEKS                       R2 R1 K13 ["dispatchFetchUploadFeeWithMetadata"]
       97 NEWCLOSURE                       R2 P14
       98 CAPTURE                          VAL R0
       99 CAPTURE                          UPVAL U20
      100 SETTABLEKS                       R2 R1 K14 ["dispatchPostPackageMetadataRequest"]
      102 NEWCLOSURE                       R2 P15
      103 CAPTURE                          VAL R0
      104 CAPTURE                          UPVAL U21
      105 SETTABLEKS                       R2 R1 K15 ["updateStore"]
      107 NEWCLOSURE                       R2 P16
      108 CAPTURE                          VAL R0
      109 CAPTURE                          UPVAL U22
      110 SETTABLEKS                       R2 R1 K16 ["dispatchGetPackageCollaboratorsRequest"]
      112 NEWCLOSURE                       R2 P17
      113 CAPTURE                          VAL R0
      114 CAPTURE                          UPVAL U23
      115 SETTABLEKS                       R2 R1 K17 ["dispatchPutPackagePermissionsRequest"]
      117 NEWCLOSURE                       R2 P18
      118 CAPTURE                          VAL R0
      119 CAPTURE                          UPVAL U24
      120 SETTABLEKS                       R2 R1 K18 ["dispatchPostAssetCheckPermissions"]
      122 NEWCLOSURE                       R2 P19
      123 CAPTURE                          VAL R0
      124 CAPTURE                          UPVAL U25
      125 SETTABLEKS                       R2 R1 K19 ["dispatchGetGroupMetadata"]
      127 NEWCLOSURE                       R2 P20
      128 CAPTURE                          VAL R0
      129 CAPTURE                          UPVAL U26
      130 SETTABLEKS                       R2 R1 K20 ["dispatchGetGroupRoleInfo"]
      132 NEWCLOSURE                       R2 P21
      133 CAPTURE                          VAL R0
      134 CAPTURE                          UPVAL U27
      135 SETTABLEKS                       R2 R1 K21 ["dispatchGetUsername"]
      137 NEWCLOSURE                       R2 P22
      138 CAPTURE                          VAL R0
      139 CAPTURE                          UPVAL U28
      140 SETTABLEKS                       R2 R1 K22 ["dispatchGetExperienceName"]
      142 NEWCLOSURE                       R2 P23
      143 CAPTURE                          VAL R0
      144 CAPTURE                          UPVAL U29
      145 SETTABLEKS                       R2 R1 K23 ["dispatchPatchMakeAssetPublicRequest"]
      147 NEWCLOSURE                       R2 P24
      148 CAPTURE                          VAL R0
      149 CAPTURE                          UPVAL U30
      150 SETTABLEKS                       R2 R1 K24 ["dispatchGetAssetPermissionsRequest"]
      152 NEWCLOSURE                       R2 P25
      153 CAPTURE                          VAL R0
      154 CAPTURE                          UPVAL U31
      155 SETTABLEKS                       R2 R1 K25 ["dispatchSetDescendantPermissions"]
      157 NEWCLOSURE                       R2 P26
      158 CAPTURE                          VAL R0
      159 CAPTURE                          UPVAL U32
      160 SETTABLEKS                       R2 R1 K26 ["dispatchGetPublishingRequirements"]
      162 NEWCLOSURE                       R2 P27
      163 CAPTURE                          VAL R0
      164 CAPTURE                          UPVAL U33
      165 SETTABLEKS                       R2 R1 K27 ["dispatchGetAssetMediaMetadataArray"]
      167 NEWCLOSURE                       R2 P28
      168 CAPTURE                          VAL R0
      169 CAPTURE                          UPVAL U34
      170 SETTABLEKS                       R2 R1 K28 ["dispatchGetFiatProduct"]
      172 GETUPVAL                         R3 35
      173 CALL                             R3 0 1
      174 JUMPIFNOT                        R3 ; [+4]
      175 NEWCLOSURE                       R2 P29
      176 CAPTURE                          VAL R0
      177 CAPTURE                          UPVAL U36
      178 JUMP                             ; [+1]
      179 LOADNIL                          R2
      180 SETTABLEKS                       R2 R1 K29 ["dispatchGetSellerStatus"]
      182 NEWCLOSURE                       R2 P30
      183 CAPTURE                          VAL R0
      184 CAPTURE                          UPVAL U37
      185 SETTABLEKS                       R2 R1 K30 ["dispatchValidateAnimationResult"]
      187 NEWCLOSURE                       R2 P31
      188 CAPTURE                          VAL R0
      189 CAPTURE                          UPVAL U38
      190 SETTABLEKS                       R2 R1 K31 ["dispatchCheckAvatarAssetPrivacy"]
      192 GETUPVAL                         R3 39
      193 CALL                             R3 0 1
      194 JUMPIFNOT                        R3 ; [+4]
      195 NEWCLOSURE                       R2 P32
      196 CAPTURE                          VAL R0
      197 CAPTURE                          UPVAL U40
      198 JUMP                             ; [+1]
      199 LOADNIL                          R2
      200 SETTABLEKS                       R2 R1 K32 ["dispatchCheckAvatarItemDependencies"]
      202 NEWCLOSURE                       R2 P33
      203 CAPTURE                          VAL R0
      204 CAPTURE                          UPVAL U41
      205 SETTABLEKS                       R2 R1 K33 ["dispatchDownloadFlow"]
      207 NEWCLOSURE                       R2 P34
      208 CAPTURE                          VAL R0
      209 CAPTURE                          UPVAL U42
      210 SETTABLEKS                       R2 R1 K34 ["dispatchEditFlow"]
      212 NEWCLOSURE                       R2 P35
      213 CAPTURE                          VAL R0
      214 CAPTURE                          UPVAL U43
      215 SETTABLEKS                       R2 R1 K35 ["dispatchUploadFlow"]
      217 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StarterPack"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R1 R1 K6 ["Parent"]
       13 GETTABLEKS                       R1 R1 K6 ["Parent"]
       15 GETTABLEKS                       R1 R1 K6 ["Parent"]
       17 GETTABLEKS                       R2 R1 K7 ["Src"]
       19 GETTABLEKS                       R2 R2 K8 ["Util"]
       21 GETIMPORT                        R3 K1 [game]
       23 LOADK                            R5 K9 ["ToolboxEditDialogUseMPRS2"]
       24 NAMECALL                         R3 R3 K10 ["GetFastFlag"]
       26 CALL                             R3 2 1
       27 GETIMPORT                        R4 K1 [game]
       29 LOADK                            R6 K11 ["ToolboxSetMarketplaceModelsAsPackagesForAll"]
       30 NAMECALL                         R4 R4 K10 ["GetFastFlag"]
       32 CALL                             R4 2 1
       33 GETIMPORT                        R5 K1 [game]
       35 LOADK                            R7 K12 ["ToolboxSetMarketplaceModelsAsPackagesForIXP3"]
       36 NAMECALL                         R5 R5 K10 ["GetFastFlag"]
       38 CALL                             R5 2 1
       39 GETIMPORT                        R6 K1 [game]
       41 LOADK                            R8 K13 ["ToolboxVideoConfigSharing2"]
       42 NAMECALL                         R6 R6 K10 ["GetFastFlag"]
       44 CALL                             R6 2 1
       45 GETIMPORT                        R7 K15 [require]
       47 GETTABLEKS                       R8 R1 K7 ["Src"]
       49 GETTABLEKS                       R8 R8 K8 ["Util"]
       51 GETTABLEKS                       R8 R8 K16 ["SharedFlags"]
       53 GETTABLEKS                       R8 R8 K17 ["getFFlagToolboxAssetConfigOnboardingLink"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K1 [game]
       58 LOADK                            R10 K18 ["ToolboxSendPackageVersionNoteTelemetry"]
       59 NAMECALL                         R8 R8 K10 ["GetFastFlag"]
       61 CALL                             R8 2 1
       62 GETIMPORT                        R9 K1 [game]
       64 LOADK                            R11 K19 ["HttpService"]
       65 NAMECALL                         R9 R9 K3 ["GetService"]
       67 CALL                             R9 2 1
       68 GETIMPORT                        R10 K1 [game]
       70 LOADK                            R12 K20 ["MemStorageService"]
       71 NAMECALL                         R10 R10 K3 ["GetService"]
       73 CALL                             R10 2 1
       74 GETTABLEKS                       R11 R1 K21 ["Packages"]
       76 GETIMPORT                        R12 K15 [require]
       78 GETTABLEKS                       R13 R11 K22 ["React"]
       80 CALL                             R12 1 1
       81 GETIMPORT                        R13 K15 [require]
       83 GETTABLEKS                       R14 R11 K23 ["Roact"]
       85 CALL                             R13 1 1
       86 GETIMPORT                        R14 K15 [require]
       88 GETTABLEKS                       R15 R11 K24 ["RoactRodux"]
       90 CALL                             R14 1 1
       91 GETIMPORT                        R15 K15 [require]
       93 GETTABLEKS                       R16 R11 K25 ["Foundation"]
       95 CALL                             R15 1 1
       96 GETIMPORT                        R16 K15 [require]
       98 GETTABLEKS                       R17 R11 K26 ["Cryo"]
      100 CALL                             R16 1 1
      101 GETIMPORT                        R17 K15 [require]
      103 GETTABLEKS                       R18 R2 K27 ["Analytics"]
      105 GETTABLEKS                       R18 R18 K27 ["Analytics"]
      107 CALL                             R17 1 1
      108 GETTABLEKS                       R18 R1 K7 ["Src"]
      110 GETTABLEKS                       R18 R18 K28 ["Components"]
      112 GETTABLEKS                       R19 R18 K29 ["AssetConfiguration"]
      114 GETIMPORT                        R20 K15 [require]
      116 GETTABLEKS                       R21 R19 K30 ["PreviewArea"]
      118 CALL                             R20 1 1
      119 GETIMPORT                        R21 K15 [require]
      121 GETTABLEKS                       R22 R19 K31 ["PublishAsset"]
      123 CALL                             R21 1 1
      124 GETIMPORT                        R22 K15 [require]
      126 GETTABLEKS                       R23 R19 K32 ["AssetConfigFooter"]
      128 CALL                             R22 1 1
      129 GETIMPORT                        R23 K15 [require]
      131 GETTABLEKS                       R24 R19 K33 ["Versions"]
      133 CALL                             R23 1 1
      134 GETIMPORT                        R24 K15 [require]
      136 GETTABLEKS                       R25 R19 K34 ["DataSharing"]
      138 CALL                             R24 1 1
      139 GETIMPORT                        R25 K15 [require]
      141 GETTABLEKS                       R26 R19 K35 ["CreatorDashboardLinkContent"]
      143 CALL                             R25 1 1
      144 GETIMPORT                        R26 K15 [require]
      146 GETTABLEKS                       R27 R19 K36 ["Permissions"]
      148 GETTABLEKS                       R27 R27 K37 ["PermissionsPage"]
      150 CALL                             R26 1 1
      151 GETIMPORT                        R27 K15 [require]
      153 GETTABLEKS                       R28 R19 K36 ["Permissions"]
      155 GETTABLEKS                       R28 R28 K38 ["CollaboratorInfo"]
      157 CALL                             R27 1 1
      158 GETIMPORT                        R28 K15 [require]
      160 GETTABLEKS                       R29 R19 K39 ["WarningDialog"]
      162 CALL                             R28 1 1
      163 GETIMPORT                        R29 K15 [require]
      165 GETTABLEKS                       R30 R19 K40 ["AvatarItemDialogContainer"]
      167 CALL                             R29 1 1
      168 GETIMPORT                        R30 K15 [require]
      170 GETTABLEKS                       R31 R19 K41 ["AvatarItemDependencyDialogContainer"]
      172 CALL                             R30 1 1
      173 GETIMPORT                        R31 K15 [require]
      175 GETTABLEKS                       R32 R19 K42 ["OverrideAsset"]
      177 CALL                             R31 1 1
      178 GETIMPORT                        R32 K15 [require]
      180 GETTABLEKS                       R33 R19 K43 ["AvatarItemOverride"]
      182 CALL                             R32 1 1
      183 GETIMPORT                        R33 K15 [require]
      185 GETTABLEKS                       R34 R18 K44 ["MessageBox"]
      187 GETTABLEKS                       R34 R34 K44 ["MessageBox"]
      189 CALL                             R33 1 1
      190 GETIMPORT                        R34 K15 [require]
      192 GETTABLEKS                       R35 R2 K45 ["AssetPermissionUtil"]
      194 CALL                             R34 1 1
      195 GETIMPORT                        R35 K15 [require]
      197 GETTABLEKS                       R36 R2 K46 ["AvatarAnimationStudioToolboxTextures"]
      199 CALL                             R35 1 1
      200 GETIMPORT                        R36 K15 [require]
      202 GETTABLEKS                       R37 R2 K47 ["Images"]
      204 CALL                             R36 1 1
      205 GETIMPORT                        R37 K15 [require]
      207 GETTABLEKS                       R38 R2 K48 ["AssetConfigConstants"]
      209 CALL                             R37 1 1
      210 GETIMPORT                        R38 K15 [require]
      212 GETTABLEKS                       R39 R2 K49 ["Constants"]
      214 CALL                             R38 1 1
      215 GETIMPORT                        R39 K15 [require]
      217 GETTABLEKS                       R40 R2 K50 ["ScreenSetup"]
      219 CALL                             R39 1 1
      220 GETIMPORT                        R40 K15 [require]
      222 GETTABLEKS                       R41 R2 K51 ["AssetConfigUtil"]
      224 CALL                             R40 1 1
      225 GETIMPORT                        R41 K15 [require]
      227 GETTABLEKS                       R42 R2 K52 ["ThumbnailCameraPresets"]
      229 CALL                             R41 1 1
      230 GETIMPORT                        R42 K15 [require]
      232 GETTABLEKS                       R43 R2 K53 ["ThumbnailSkinColor"]
      234 CALL                             R42 1 1
      235 GETIMPORT                        R43 K15 [require]
      237 GETTABLEKS                       R44 R2 K54 ["PublishUtil"]
      239 CALL                             R43 1 1
      240 GETIMPORT                        R44 K15 [require]
      242 GETTABLEKS                       R45 R2 K55 ["getAllowedAssetTypeEnums"]
      244 CALL                             R44 1 1
      245 GETIMPORT                        R45 K15 [require]
      247 GETTABLEKS                       R46 R2 K56 ["FiatUtil"]
      249 CALL                             R45 1 1
      250 GETIMPORT                        R46 K15 [require]
      252 GETTABLEKS                       R47 R2 K57 ["MetadataType"]
      254 CALL                             R46 1 1
      255 GETIMPORT                        R47 K15 [require]
      257 GETTABLEKS                       R48 R11 K58 ["Framework"]
      259 CALL                             R47 1 1
      260 GETTABLEKS                       R48 R47 K8 ["Util"]
      262 GETTABLEKS                       R48 R48 K59 ["deepCopy"]
      264 GETTABLEKS                       R49 R47 K8 ["Util"]
      266 GETTABLEKS                       R49 R49 K60 ["deepEqual"]
      268 GETTABLEKS                       R50 R47 K61 ["Dash"]
      270 GETTABLEKS                       R51 R50 K62 ["slice"]
      272 GETIMPORT                        R52 K15 [require]
      274 GETTABLEKS                       R53 R1 K7 ["Src"]
      276 GETTABLEKS                       R53 R53 K63 ["Networking"]
      278 GETTABLEKS                       R53 R53 K64 ["Requests"]
      280 GETTABLEKS                       R53 R53 K65 ["MakeChangeRequest"]
      282 CALL                             R52 1 1
      283 GETTABLEKS                       R53 R1 K7 ["Src"]
      285 GETTABLEKS                       R53 R53 K66 ["Types"]
      287 GETIMPORT                        R54 K15 [require]
      289 GETTABLEKS                       R55 R53 K67 ["AssetMediaTypes"]
      291 CALL                             R54 1 1
      292 GETIMPORT                        R55 K15 [require]
      294 GETTABLEKS                       R56 R53 K68 ["AssetSubTypes"]
      296 CALL                             R55 1 1
      297 GETIMPORT                        R56 K15 [require]
      299 GETTABLEKS                       R57 R53 K69 ["ConfigTypes"]
      301 CALL                             R56 1 1
      302 GETTABLEKS                       R57 R1 K7 ["Src"]
      304 GETTABLEKS                       R57 R57 K63 ["Networking"]
      306 GETTABLEKS                       R57 R57 K64 ["Requests"]
      308 GETIMPORT                        R58 K15 [require]
      310 GETTABLEKS                       R59 R57 K70 ["GetAssetDetailsRequest"]
      312 CALL                             R58 1 1
      313 GETIMPORT                        R59 K15 [require]
      315 GETTABLEKS                       R60 R57 K71 ["PostRevertVersionRequest"]
      317 CALL                             R59 1 1
      318 GETIMPORT                        R60 K15 [require]
      320 GETTABLEKS                       R61 R57 K72 ["PostRollbackVersionOpenCloudRequest"]
      322 CALL                             R60 1 1
      323 GETIMPORT                        R61 K15 [require]
      325 GETTABLEKS                       R62 R57 K73 ["PostVersionDescriptionRequest"]
      327 CALL                             R61 1 1
      328 GETIMPORT                        R62 K15 [require]
      330 GETTABLEKS                       R63 R57 K74 ["GetIsVerifiedCreatorRequest"]
      332 CALL                             R62 1 1
      333 GETIMPORT                        R63 K15 [require]
      335 GETTABLEKS                       R64 R57 K75 ["PostPackageMetadataRequest"]
      337 CALL                             R63 1 1
      338 GETIMPORT                        R64 K15 [require]
      340 GETTABLEKS                       R65 R57 K76 ["GetPackageCollaboratorsRequest"]
      342 CALL                             R64 1 1
      343 GETIMPORT                        R65 K15 [require]
      345 GETTABLEKS                       R66 R57 K77 ["PutPackagePermissionsRequest"]
      347 CALL                             R65 1 1
      348 GETIMPORT                        R66 K15 [require]
      350 GETTABLEKS                       R67 R57 K78 ["PostAssetCheckPermissions"]
      352 CALL                             R66 1 1
      353 GETIMPORT                        R67 K15 [require]
      355 GETTABLEKS                       R68 R57 K79 ["GetMarketplaceInfoRequest"]
      357 CALL                             R67 1 1
      358 GETIMPORT                        R68 K15 [require]
      360 GETTABLEKS                       R69 R57 K80 ["GetPublishingPreferencesRequest"]
      362 CALL                             R68 1 1
      363 GETIMPORT                        R69 K15 [require]
      365 GETTABLEKS                       R70 R57 K81 ["GetPublishingFeePreviewRequest"]
      367 CALL                             R69 1 1
      368 GETIMPORT                        R70 K15 [require]
      370 GETTABLEKS                       R71 R57 K82 ["PatchMakeAssetPublicRequest"]
      372 CALL                             R70 1 1
      373 GETIMPORT                        R71 K15 [require]
      375 GETTABLEKS                       R72 R57 K83 ["GetAssetPermissionsRequest"]
      377 CALL                             R71 1 1
      378 GETIMPORT                        R72 K15 [require]
      380 GETTABLEKS                       R73 R57 K84 ["GetPublishingRequirementsRequest"]
      382 CALL                             R72 1 1
      383 GETIMPORT                        R73 K15 [require]
      385 GETTABLEKS                       R74 R57 K85 ["GetAssetMediaMetadataArrayRequest"]
      387 CALL                             R73 1 1
      388 GETIMPORT                        R74 K15 [require]
      390 GETTABLEKS                       R75 R57 K86 ["GetVersionHistoryRequest"]
      392 CALL                             R74 1 1
      393 GETIMPORT                        R75 K15 [require]
      395 GETTABLEKS                       R76 R57 K87 ["GetFiatProductRequest"]
      397 CALL                             R75 1 1
      398 GETIMPORT                        R76 K15 [require]
      400 GETTABLEKS                       R77 R57 K88 ["GetSellerStatusRequest"]
      402 CALL                             R76 1 1
      403 GETIMPORT                        R77 K15 [require]
      405 GETTABLEKS                       R78 R57 K89 ["GetDefaultBundleDataSharingRequest"]
      407 CALL                             R77 1 1
      408 GETIMPORT                        R78 K15 [require]
      410 GETTABLEKS                       R79 R1 K7 ["Src"]
      412 GETTABLEKS                       R79 R79 K90 ["Actions"]
      414 GETTABLEKS                       R79 R79 K91 ["ClearChange"]
      416 CALL                             R78 1 1
      417 GETIMPORT                        R79 K15 [require]
      419 GETTABLEKS                       R80 R1 K7 ["Src"]
      421 GETTABLEKS                       R80 R80 K90 ["Actions"]
      423 GETTABLEKS                       R80 R80 K92 ["SetAssetConfigTab"]
      425 CALL                             R79 1 1
      426 GETIMPORT                        R80 K15 [require]
      428 GETTABLEKS                       R81 R1 K7 ["Src"]
      430 GETTABLEKS                       R81 R81 K90 ["Actions"]
      432 GETTABLEKS                       R81 R81 K93 ["UpdateAssetConfigStore"]
      434 CALL                             R80 1 1
      435 GETIMPORT                        R81 K15 [require]
      437 GETTABLEKS                       R82 R1 K7 ["Src"]
      439 GETTABLEKS                       R82 R82 K90 ["Actions"]
      441 GETTABLEKS                       R82 R82 K94 ["PublishingPreferencesReceived"]
      443 CALL                             R81 1 1
      444 GETIMPORT                        R82 K15 [require]
      446 GETTABLEKS                       R83 R1 K7 ["Src"]
      448 GETTABLEKS                       R83 R83 K90 ["Actions"]
      450 GETTABLEKS                       R83 R83 K95 ["PublishingFeePreviewReceived"]
      452 CALL                             R82 1 1
      453 GETIMPORT                        R83 K15 [require]
      455 GETTABLEKS                       R84 R1 K7 ["Src"]
      457 GETTABLEKS                       R84 R84 K90 ["Actions"]
      459 GETTABLEKS                       R84 R84 K96 ["SetDescendantPermissions"]
      461 CALL                             R83 1 1
      462 GETIMPORT                        R84 K15 [require]
      464 GETTABLEKS                       R85 R1 K7 ["Src"]
      466 GETTABLEKS                       R85 R85 K90 ["Actions"]
      468 GETTABLEKS                       R85 R85 K97 ["UploadResult"]
      470 CALL                             R84 1 1
      471 GETIMPORT                        R85 K15 [require]
      473 GETTABLEKS                       R86 R1 K7 ["Src"]
      475 GETTABLEKS                       R86 R86 K90 ["Actions"]
      477 GETTABLEKS                       R86 R86 K98 ["ValidateAnimationResult"]
      479 CALL                             R85 1 1
      480 GETIMPORT                        R86 K15 [require]
      482 GETTABLEKS                       R87 R1 K7 ["Src"]
      484 GETTABLEKS                       R87 R87 K99 ["Thunks"]
      486 GETTABLEKS                       R87 R87 K100 ["GetGroupMetadata"]
      488 CALL                             R86 1 1
      489 GETIMPORT                        R87 K15 [require]
      491 GETTABLEKS                       R88 R1 K7 ["Src"]
      493 GETTABLEKS                       R88 R88 K99 ["Thunks"]
      495 GETTABLEKS                       R88 R88 K101 ["GetGroupRoleInfo"]
      497 CALL                             R87 1 1
      498 GETIMPORT                        R88 K15 [require]
      500 GETTABLEKS                       R89 R1 K7 ["Src"]
      502 GETTABLEKS                       R89 R89 K99 ["Thunks"]
      504 GETTABLEKS                       R89 R89 K102 ["GetUsername"]
      506 CALL                             R88 1 1
      507 GETIMPORT                        R89 K15 [require]
      509 GETTABLEKS                       R90 R1 K7 ["Src"]
      511 GETTABLEKS                       R90 R90 K63 ["Networking"]
      513 GETTABLEKS                       R90 R90 K64 ["Requests"]
      515 GETTABLEKS                       R90 R90 K103 ["GetExperienceNameRequest"]
      517 CALL                             R89 1 1
      518 GETIMPORT                        R90 K15 [require]
      520 GETTABLEKS                       R91 R1 K7 ["Src"]
      522 GETTABLEKS                       R91 R91 K99 ["Thunks"]
      524 GETTABLEKS                       R91 R91 K104 ["CheckAvatarAssetPrivacy"]
      526 CALL                             R90 1 1
      527 GETIMPORT                        R91 K15 [require]
      529 GETTABLEKS                       R92 R1 K7 ["Src"]
      531 GETTABLEKS                       R92 R92 K99 ["Thunks"]
      533 GETTABLEKS                       R92 R92 K105 ["CheckAvatarItemDependencies"]
      535 CALL                             R91 1 1
      536 GETIMPORT                        R92 K15 [require]
      538 GETTABLEKS                       R93 R1 K7 ["Src"]
      540 GETTABLEKS                       R93 R93 K8 ["Util"]
      542 GETTABLEKS                       R93 R93 K106 ["Publishing"]
      544 GETTABLEKS                       R93 R93 K107 ["getAssetAccessController"]
      546 CALL                             R92 1 1
      547 GETIMPORT                        R93 K15 [require]
      549 GETTABLEKS                       R94 R1 K7 ["Src"]
      551 GETTABLEKS                       R94 R94 K99 ["Thunks"]
      553 GETTABLEKS                       R94 R94 K29 ["AssetConfiguration"]
      555 GETTABLEKS                       R94 R94 K108 ["DownloadFlowRequest"]
      557 CALL                             R93 1 1
      558 GETIMPORT                        R94 K15 [require]
      560 GETTABLEKS                       R95 R1 K7 ["Src"]
      562 GETTABLEKS                       R95 R95 K99 ["Thunks"]
      564 GETTABLEKS                       R95 R95 K29 ["AssetConfiguration"]
      566 GETTABLEKS                       R95 R95 K109 ["EditFlowRequest"]
      568 CALL                             R94 1 1
      569 GETIMPORT                        R95 K15 [require]
      571 GETTABLEKS                       R96 R1 K7 ["Src"]
      573 GETTABLEKS                       R96 R96 K99 ["Thunks"]
      575 GETTABLEKS                       R96 R96 K29 ["AssetConfiguration"]
      577 GETTABLEKS                       R96 R96 K110 ["UploadFlowRequest"]
      579 CALL                             R95 1 1
      580 GETIMPORT                        R96 K15 [require]
      582 GETTABLEKS                       R97 R1 K7 ["Src"]
      584 GETTABLEKS                       R97 R97 K99 ["Thunks"]
      586 GETTABLEKS                       R97 R97 K29 ["AssetConfiguration"]
      588 GETTABLEKS                       R97 R97 K111 ["FetchUploadFeeWithMetadataRequest"]
      590 CALL                             R96 1 1
      591 GETIMPORT                        R97 K15 [require]
      593 GETTABLEKS                       R98 R1 K7 ["Src"]
      595 GETTABLEKS                       R98 R98 K112 ["ContextServices"]
      597 GETTABLEKS                       R98 R98 K113 ["IXPContext"]
      599 CALL                             R97 1 1
      600 GETIMPORT                        R98 K15 [require]
      602 GETTABLEKS                       R99 R1 K7 ["Src"]
      604 GETTABLEKS                       R99 R99 K112 ["ContextServices"]
      606 GETTABLEKS                       R99 R99 K114 ["NetworkContext"]
      608 CALL                             R98 1 1
      609 GETIMPORT                        R99 K15 [require]
      611 GETTABLEKS                       R100 R1 K7 ["Src"]
      613 GETTABLEKS                       R100 R100 K112 ["ContextServices"]
      615 GETTABLEKS                       R100 R100 K115 ["PublishServiceContext"]
      617 CALL                             R99 1 1
      618 GETIMPORT                        R100 K15 [require]
      620 GETTABLEKS                       R101 R1 K7 ["Src"]
      622 GETTABLEKS                       R101 R101 K112 ["ContextServices"]
      624 GETTABLEKS                       R101 R101 K116 ["PluginGuiServiceContext"]
      626 CALL                             R100 1 1
      627 GETIMPORT                        R101 K15 [require]
      629 GETTABLEKS                       R102 R1 K7 ["Src"]
      631 GETTABLEKS                       R102 R102 K112 ["ContextServices"]
      633 GETTABLEKS                       R102 R102 K117 ["ContentProviderContext"]
      635 CALL                             R101 1 1
      636 GETIMPORT                        R102 K15 [require]
      638 GETTABLEKS                       R103 R11 K58 ["Framework"]
      640 CALL                             R102 1 1
      641 GETTABLEKS                       R103 R102 K112 ["ContextServices"]
      643 GETTABLEKS                       R104 R103 K118 ["withContext"]
      645 GETTABLEKS                       R105 R102 K119 ["UI"]
      647 GETTABLEKS                       R105 R105 K120 ["LoadingIndicator"]
      649 GETTABLEKS                       R106 R102 K119 ["UI"]
      651 GETTABLEKS                       R106 R106 K121 ["Container"]
      653 GETTABLEKS                       R107 R13 K122 ["PureComponent"]
      655 LOADK                            R109 K123 ["AssetConfig"]
      656 NAMECALL                         R107 R107 K124 ["extend"]
      658 CALL                             R107 2 1
      659 GETIMPORT                        R108 K15 [require]
      661 GETTABLEKS                       R109 R1 K7 ["Src"]
      663 GETTABLEKS                       R109 R109 K125 ["Flags"]
      665 GETTABLEKS                       R109 R109 K126 ["getFFlagEnableUpdateAvatarItem"]
      667 CALL                             R108 1 1
      668 GETIMPORT                        R109 K15 [require]
      670 GETTABLEKS                       R110 R1 K7 ["Src"]
      672 GETTABLEKS                       R110 R110 K125 ["Flags"]
      674 GETTABLEKS                       R110 R110 K127 ["getFFlagFetchFullVersionHistoryWithVersionNotesV2"]
      676 CALL                             R109 1 1
      677 GETIMPORT                        R110 K15 [require]
      679 GETTABLEKS                       R111 R1 K7 ["Src"]
      681 GETTABLEKS                       R111 R111 K125 ["Flags"]
      683 GETTABLEKS                       R111 R111 K128 ["getFFlagToolboxAssetConfigDeferFailureDialog"]
      685 CALL                             R110 1 1
      686 GETIMPORT                        R111 K15 [require]
      688 GETTABLEKS                       R112 R1 K7 ["Src"]
      690 GETTABLEKS                       R112 R112 K125 ["Flags"]
      692 GETTABLEKS                       R112 R112 K129 ["getEngineFeatureStudioTextDocumentUploadAsset"]
      694 CALL                             R111 1 1
      695 GETIMPORT                        R112 K15 [require]
      697 GETTABLEKS                       R113 R1 K7 ["Src"]
      699 GETTABLEKS                       R113 R113 K125 ["Flags"]
      701 GETTABLEKS                       R113 R113 K130 ["getFFlagToolboxExperienceCreatorTypeMarketplaceAssetConfig"]
      703 CALL                             R112 1 1
      704 GETIMPORT                        R113 K15 [require]
      706 GETTABLEKS                       R114 R1 K7 ["Src"]
      708 GETTABLEKS                       R114 R114 K125 ["Flags"]
      710 GETTABLEKS                       R114 R114 K131 ["getFFlagToolboxPublishOnApproval"]
      712 CALL                             R113 1 1
      713 GETIMPORT                        R114 K15 [require]
      715 GETTABLEKS                       R115 R1 K7 ["Src"]
      717 GETTABLEKS                       R115 R115 K125 ["Flags"]
      719 GETTABLEKS                       R115 R115 K132 ["getFFlagToolboxThumbnailCameraPresets"]
      721 CALL                             R114 1 1
      722 GETIMPORT                        R115 K15 [require]
      724 GETTABLEKS                       R116 R1 K7 ["Src"]
      726 GETTABLEKS                       R116 R116 K125 ["Flags"]
      728 GETTABLEKS                       R116 R116 K133 ["getFFlagToolboxThumbnailSkinColor"]
      730 CALL                             R115 1 1
      731 GETIMPORT                        R116 K15 [require]
      733 GETTABLEKS                       R117 R1 K7 ["Src"]
      735 GETTABLEKS                       R117 R117 K125 ["Flags"]
      737 GETTABLEKS                       R117 R117 K134 ["getFFlagToolboxAvatarItemPublishDraftDependencies"]
      739 CALL                             R116 1 1
      740 GETIMPORT                        R117 K15 [require]
      742 GETTABLEKS                       R118 R1 K7 ["Src"]
      744 GETTABLEKS                       R118 R118 K125 ["Flags"]
      746 GETTABLEKS                       R118 R118 K135 ["getFFlagToolboxEnableExtendedVersioning"]
      748 CALL                             R117 1 1
      749 GETIMPORT                        R118 K15 [require]
      751 GETTABLEKS                       R119 R1 K7 ["Src"]
      753 GETTABLEKS                       R119 R119 K125 ["Flags"]
      755 GETTABLEKS                       R119 R119 K136 ["getFFlagToolboxExtractAssetConfigLogic"]
      757 CALL                             R118 1 1
      758 GETIMPORT                        R119 K15 [require]
      760 GETTABLEKS                       R120 R2 K137 ["AssetConfigPublishLogic"]
      762 CALL                             R119 1 1
      763 GETIMPORT                        R120 K15 [require]
      765 GETTABLEKS                       R121 R2 K138 ["AssetConfigVersionHistoryUtil"]
      767 CALL                             R120 1 1
      768 GETIMPORT                        R121 K15 [require]
      770 GETTABLEKS                       R122 R2 K139 ["AssetConfigDialogUtil"]
      772 CALL                             R121 1 1
      773 DUPCLOSURE                       R122 K140 [PROTO_71]
      774 CAPTURE                          VAL R38
      775 CAPTURE                          VAL R40
      776 CAPTURE                          VAL R114
      777 CAPTURE                          VAL R41
      778 CAPTURE                          VAL R115
      779 CAPTURE                          VAL R111
      780 CAPTURE                          VAL R37
      781 CAPTURE                          VAL R13
      782 CAPTURE                          VAL R118
      783 CAPTURE                          VAL R119
      784 CAPTURE                          VAL R6
      785 CAPTURE                          VAL R34
      786 CAPTURE                          VAL R113
      787 CAPTURE                          VAL R117
      788 CAPTURE                          VAL R24
      789 CAPTURE                          VAL R16
      790 CAPTURE                          VAL R8
      791 CAPTURE                          VAL R17
      792 CAPTURE                          VAL R46
      793 CAPTURE                          VAL R92
      794 CAPTURE                          VAL R120
      795 CAPTURE                          VAL R49
      796 CAPTURE                          VAL R48
      797 CAPTURE                          VAL R55
      798 CAPTURE                          VAL R121
      799 CAPTURE                          VAL R36
      800 SETTABLEKS                       R122 R107 K141 ["init"]
      802 DUPCLOSURE                       R122 K142 [PROTO_72]
      803 SETTABLEKS                       R122 R107 K143 ["attachXButtonCallback"]
      805 DUPCLOSURE                       R122 K144 [PROTO_73]
      806 SETTABLEKS                       R122 R107 K145 ["detachXButtonCallback"]
      808 DUPCLOSURE                       R122 K146 [PROTO_74]
      809 CAPTURE                          VAL R37
      810 SETTABLEKS                       R122 R107 K147 ["isLoading"]
      812 DUPCLOSURE                       R122 K148 [PROTO_75]
      813 CAPTURE                          VAL R16
      814 DUPCLOSURE                       R123 K149 [PROTO_77]
      815 CAPTURE                          VAL R110
      816 CAPTURE                          VAL R56
      817 CAPTURE                          VAL R37
      818 CAPTURE                          VAL R112
      819 CAPTURE                          VAL R34
      820 CAPTURE                          VAL R40
      821 CAPTURE                          VAL R3
      822 CAPTURE                          VAL R43
      823 CAPTURE                          VAL R46
      824 CAPTURE                          VAL R16
      825 CAPTURE                          VAL R118
      826 CAPTURE                          VAL R120
      827 CAPTURE                          VAL R122
      828 CAPTURE                          VAL R38
      829 CAPTURE                          VAL R117
      830 CAPTURE                          VAL R109
      831 SETTABLEKS                       R123 R107 K150 ["didUpdate"]
      833 DUPCLOSURE                       R123 K151 [PROTO_78]
      834 CAPTURE                          VAL R118
      835 CAPTURE                          VAL R120
      836 CAPTURE                          VAL R51
      837 SETTABLEKS                       R123 R107 K152 ["versionsGetPageRootItems"]
      839 DUPCLOSURE                       R123 K153 [PROTO_81]
      840 CAPTURE                          VAL R77
      841 SETTABLEKS                       R123 R107 K154 ["getDefaultBundleDataSharing"]
      843 DUPCLOSURE                       R123 K155 [PROTO_87]
      844 CAPTURE                          VAL R37
      845 CAPTURE                          VAL R40
      846 CAPTURE                          VAL R16
      847 SETTABLEKS                       R123 R107 K156 ["getAssetInformation"]
      849 DUPCLOSURE                       R123 K157 [PROTO_90]
      850 CAPTURE                          VAL R40
      851 CAPTURE                          VAL R111
      852 CAPTURE                          VAL R117
      853 CAPTURE                          VAL R10
      854 CAPTURE                          VAL R9
      855 CAPTURE                          VAL R7
      856 CAPTURE                          VAL R45
      857 SETTABLEKS                       R123 R107 K158 ["didMount"]
      859 DUPCLOSURE                       R123 K159 [PROTO_91]
      860 SETTABLEKS                       R123 R107 K160 ["willUnmount"]
      862 DUPCLOSURE                       R123 K161 [PROTO_94]
      863 CAPTURE                          VAL R37
      864 CAPTURE                          VAL R110
      865 CAPTURE                          VAL R56
      866 CAPTURE                          VAL R40
      867 CAPTURE                          VAL R39
      868 CAPTURE                          VAL R35
      869 CAPTURE                          VAL R112
      870 CAPTURE                          VAL R43
      871 CAPTURE                          VAL R115
      872 CAPTURE                          VAL R42
      873 CAPTURE                          VAL R38
      874 CAPTURE                          VAL R113
      875 CAPTURE                          VAL R6
      876 CAPTURE                          VAL R13
      877 CAPTURE                          VAL R33
      878 CAPTURE                          VAL R116
      879 CAPTURE                          VAL R30
      880 CAPTURE                          VAL R29
      881 CAPTURE                          VAL R28
      882 CAPTURE                          VAL R20
      883 CAPTURE                          VAL R114
      884 CAPTURE                          VAL R12
      885 CAPTURE                          VAL R15
      886 CAPTURE                          VAL R106
      887 CAPTURE                          VAL R105
      888 CAPTURE                          VAL R21
      889 CAPTURE                          VAL R23
      890 CAPTURE                          VAL R109
      891 CAPTURE                          VAL R25
      892 CAPTURE                          VAL R108
      893 CAPTURE                          VAL R32
      894 CAPTURE                          VAL R31
      895 CAPTURE                          VAL R27
      896 CAPTURE                          VAL R26
      897 CAPTURE                          VAL R22
      898 SETTABLEKS                       R123 R107 K162 ["render"]
      900 MOVE                             R123 R104
      901 DUPTABLE                         R124 K172 [{"Focus", "IXP", "Localization", "Stylizer", "Plugin", "Network", "PublishService", "PluginGuiService", "ContentProvider"}]
      902 GETTABLEKS                       R125 R103 K163 ["Focus"]
      904 SETTABLEKS                       R125 R124 K163 ["Focus"]
      906 JUMPIFNOT                        R5 ; [+2]
      907 MOVE                             R125 R97
      908 JUMP                             ; [+1]
      909 LOADNIL                          R125
      910 SETTABLEKS                       R125 R124 K164 ["IXP"]
      912 GETTABLEKS                       R125 R103 K165 ["Localization"]
      914 SETTABLEKS                       R125 R124 K165 ["Localization"]
      916 GETTABLEKS                       R125 R103 K166 ["Stylizer"]
      918 SETTABLEKS                       R125 R124 K166 ["Stylizer"]
      920 GETTABLEKS                       R125 R103 K167 ["Plugin"]
      922 SETTABLEKS                       R125 R124 K167 ["Plugin"]
      924 SETTABLEKS                       R98 R124 K168 ["Network"]
      926 SETTABLEKS                       R99 R124 K169 ["PublishService"]
      928 SETTABLEKS                       R100 R124 K170 ["PluginGuiService"]
      930 SETTABLEKS                       R101 R124 K171 ["ContentProvider"]
      932 CALL                             R123 1 1
      933 MOVE                             R124 R107
      934 CALL                             R123 1 1
      935 MOVE                             R107 R123
      936 DUPCLOSURE                       R123 K173 [PROTO_95]
      937 CAPTURE                          VAL R55
      938 CAPTURE                          VAL R109
      939 CAPTURE                          VAL R4
      940 CAPTURE                          VAL R5
      941 CAPTURE                          VAL R3
      942 CAPTURE                          VAL R113
      943 CAPTURE                          VAL R45
      944 CAPTURE                          VAL R114
      945 CAPTURE                          VAL R115
      946 DUPCLOSURE                       R124 K174 [PROTO_132]
      947 CAPTURE                          VAL R58
      948 CAPTURE                          VAL R67
      949 CAPTURE                          VAL R74
      950 CAPTURE                          VAL R52
      951 CAPTURE                          VAL R84
      952 CAPTURE                          VAL R16
      953 CAPTURE                          VAL R117
      954 CAPTURE                          VAL R60
      955 CAPTURE                          VAL R59
      956 CAPTURE                          VAL R61
      957 CAPTURE                          VAL R79
      958 CAPTURE                          VAL R78
      959 CAPTURE                          VAL R37
      960 CAPTURE                          VAL R62
      961 CAPTURE                          VAL R113
      962 CAPTURE                          VAL R68
      963 CAPTURE                          VAL R81
      964 CAPTURE                          VAL R69
      965 CAPTURE                          VAL R82
      966 CAPTURE                          VAL R96
      967 CAPTURE                          VAL R63
      968 CAPTURE                          VAL R80
      969 CAPTURE                          VAL R64
      970 CAPTURE                          VAL R65
      971 CAPTURE                          VAL R66
      972 CAPTURE                          VAL R86
      973 CAPTURE                          VAL R87
      974 CAPTURE                          VAL R88
      975 CAPTURE                          VAL R89
      976 CAPTURE                          VAL R70
      977 CAPTURE                          VAL R71
      978 CAPTURE                          VAL R83
      979 CAPTURE                          VAL R72
      980 CAPTURE                          VAL R73
      981 CAPTURE                          VAL R75
      982 CAPTURE                          VAL R7
      983 CAPTURE                          VAL R76
      984 CAPTURE                          VAL R85
      985 CAPTURE                          VAL R90
      986 CAPTURE                          VAL R116
      987 CAPTURE                          VAL R91
      988 CAPTURE                          VAL R93
      989 CAPTURE                          VAL R94
      990 CAPTURE                          VAL R95
      991 GETTABLEKS                       R125 R14 K175 ["connect"]
      993 MOVE                             R126 R123
      994 MOVE                             R127 R124
      995 CALL                             R125 2 1
      996 MOVE                             R126 R107
      997 CALL                             R125 1 -1
      998 RETURN                           R125 -1
