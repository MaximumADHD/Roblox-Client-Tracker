PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"thumbnailCameraPreset"}]
        2 SETTABLEKS                       R0 R3 K0 ["thumbnailCameraPreset"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tryPublish"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["confirmationDialogKey"]
        6 CALL                             R0 1 0
        7 DUPTABLE                         R0 K5 [{["confirmationDialogKey"] = "", ["isConfirmationDialogEnabled"] = False}]
        8 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETUPVAL                         R1 0
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          VAL R0
        7 NAMECALL                         R1 R1 K1 ["setState"]
        9 CALL                             R1 2 0
       10 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R0 K4 [{[1] = "", ["isConfirmationDialogEnabled"] = False}]
        1 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_3]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R0 K2 [{[1] = False}]
        1 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_5]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K2 ["tryMakeAssetsPublic"]
        8 CALL                             R0 0 0
        9 RETURN                           R0 0

PROTO_7:
        0 DUPTABLE                         R0 K2 [{[1] = False}]
        1 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_7]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_9:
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

PROTO_10:
        0 DUPTABLE                         R0 K2 [{[1] = True}]
        1 RETURN                           R0 1

PROTO_11:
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
      103 DUPCLOSURE                       R11 K29 [PROTO_10]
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

PROTO_12:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          VAL R0
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 NAMECALL                         R1 R1 K0 ["setState"]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["assetConfigData"]
        5 GETTABLEKS                       R2 R1 K2 ["Id"]
        7 GETTABLEKS                       R3 R0 K3 ["VersionItemSelect"]
        9 JUMPIFNOT                        R3 ; [+3]
       10 GETTABLEKS                       R4 R0 K3 ["VersionItemSelect"]
       12 GETTABLEN                        R3 R4 1
       13 GETTABLEKS                       R5 R0 K4 ["VersionDescriptionSave"]
       15 JUMPIFNOT                        R5 ; [+3]
       16 GETTABLEKS                       R4 R0 K4 ["VersionDescriptionSave"]
       18 JUMP                             ; [+2]
       19 NEWTABLE                         R4 0 0
       21 GETUPVAL                         R5 0
       22 GETTABLEKS                       R5 R5 K0 ["props"]
       24 GETTABLEKS                       R5 R5 K5 ["Network"]
       26 GETTABLEKS                       R5 R5 K6 ["networkInterface"]
       28 JUMPIFNOT                        R2 ; [+36]
       29 JUMPIFNOT                        R3 ; [+35]
       30 GETUPVAL                         R6 0
       31 GETTABLEKS                       R6 R6 K0 ["props"]
       33 GETTABLEKS                       R6 R6 K7 ["postRevertVersion"]
       35 MOVE                             R7 R5
       36 MOVE                             R8 R2
       37 MOVE                             R9 R3
       38 GETUPVAL                         R10 0
       39 GETTABLEKS                       R10 R10 K0 ["props"]
       41 GETTABLEKS                       R10 R10 K8 ["assetTypeEnum"]
       43 CALL                             R6 4 0
       44 GETTABLEKS                       R8 R0 K3 ["VersionItemSelect"]
       46 GETTABLEN                        R7 R8 2
       47 ADDK                             R6 R7 K9 [1]
       48 GETUPVAL                         R7 1
       49 GETTABLEKS                       R7 R7 K10 ["Localization"]
       51 LOADK                            R9 K11 ["AssetConfig"]
       52 LOADK                            R10 K12 ["RestoredFromVersion"]
       53 DUPTABLE                         R11 K14 [{"versionNumber"}]
       54 FASTCALL1                        TOSTRING R3 ; [+3]
       55 MOVE                             R13 R3
       56 GETIMPORT                        R12 K16 [tostring]
       58 CALL                             R12 1 1
       59 SETTABLEKS                       R12 R11 K13 ["versionNumber"]
       61 NAMECALL                         R7 R7 K17 ["getText"]
       63 CALL                             R7 4 1
       64 SETTABLE                         R7 R4 R6
       65 GETUPVAL                         R6 2
       66 CALL                             R6 0 1
       67 JUMPIFNOT                        R6 ; [+10]
       68 GETUPVAL                         R6 0
       69 GETTABLEKS                       R6 R6 K0 ["props"]
       71 GETTABLEKS                       R6 R6 K8 ["assetTypeEnum"]
       73 GETIMPORT                        R7 K21 [Enum.AssetType.Model]
       75 JUMPIFEQ                         R6 R7 ; [+2]
       77 RETURN                           R0 0
       78 GETIMPORT                        R6 K23 [pairs]
       80 MOVE                             R7 R4
       81 CALL                             R6 1 3
       82 FORGPREP_NEXT                    R6
       83 JUMPIFNOT                        R10 ; [+10]
       84 GETUPVAL                         R11 0
       85 GETTABLEKS                       R11 R11 K0 ["props"]
       87 GETTABLEKS                       R11 R11 K24 ["postVersionDescription"]
       89 MOVE                             R12 R5
       90 MOVE                             R13 R2
       91 MOVE                             R14 R9
       92 MOVE                             R15 R10
       93 CALL                             R11 4 0
       94 FORGLOOP                         R6 2 ; [-12]
       96 RETURN                           R0 0

PROTO_14:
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

PROTO_15:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 NEWCLOSURE                       R2 P1
        5 CAPTURE                          UPVAL U0
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K0 ["props"]
        9 GETTABLEKS                       R3 R3 K1 ["changeTable"]
       11 MOVE                             R4 R3
       12 JUMPIFNOT                        R4 ; [+8]
       13 GETIMPORT                        R5 K3 [next]
       15 MOVE                             R6 R3
       16 CALL                             R5 1 1
       17 JUMPIFNOTEQKNIL                  R5 ; [+2]
       19 LOADB                            R4 0 +1
       20 LOADB                            R4 1
       21 GETUPVAL                         R5 0
       22 GETTABLEKS                       R5 R5 K0 ["props"]
       24 GETTABLEKS                       R5 R5 K4 ["resetUploadResult"]
       26 CALL                             R5 0 0
       27 GETUPVAL                         R5 0
       28 GETTABLEKS                       R5 R5 K5 ["state"]
       30 GETUPVAL                         R6 3
       31 GETTABLEKS                       R6 R6 K6 ["FLOW_TYPE"]
       33 GETTABLEKS                       R6 R6 K7 ["DOWNLOAD_FLOW"]
       35 GETUPVAL                         R7 0
       36 GETTABLEKS                       R7 R7 K0 ["props"]
       38 GETTABLEKS                       R7 R7 K8 ["screenFlowType"]
       40 JUMPIFNOTEQ                      R6 R7 ; [+16]
       42 GETUPVAL                         R6 0
       43 GETTABLEKS                       R6 R6 K0 ["props"]
       45 GETTABLEKS                       R6 R6 K9 ["dispatchDownloadFlow"]
       47 MOVE                             R7 R0
       48 GETTABLEKS                       R8 R5 K10 ["overrideAssetId"]
       50 GETUPVAL                         R9 0
       51 GETTABLEKS                       R9 R9 K0 ["props"]
       53 GETTABLEKS                       R9 R9 K11 ["onClose"]
       55 CALL                             R6 3 0
       56 JUMP                             ; [+265]
       57 GETUPVAL                         R6 3
       58 GETTABLEKS                       R6 R6 K6 ["FLOW_TYPE"]
       60 GETTABLEKS                       R6 R6 K12 ["EDIT_FLOW"]
       62 GETUPVAL                         R7 0
       63 GETTABLEKS                       R7 R7 K0 ["props"]
       65 GETTABLEKS                       R7 R7 K8 ["screenFlowType"]
       67 JUMPIFNOTEQ                      R6 R7 ; [+76]
       69 GETUPVAL                         R6 0
       70 GETTABLEKS                       R6 R6 K0 ["props"]
       72 GETTABLEKS                       R6 R6 K13 ["dispatchEditFlow"]
       74 DUPTABLE                         R7 K28 [{"networkInterface", "ixp", "assetId", "stateAssetId", "name", "description", "price", "status", "copyOn", "copyChanged", "commentOn", "isAssetPublic", "iconFile", "assetMediaUpdateData"}]
       75 GETUPVAL                         R8 0
       76 GETTABLEKS                       R8 R8 K0 ["props"]
       78 GETTABLEKS                       R8 R8 K29 ["Network"]
       80 GETTABLEKS                       R8 R8 K14 ["networkInterface"]
       82 SETTABLEKS                       R8 R7 K14 ["networkInterface"]
       84 GETUPVAL                         R8 0
       85 GETTABLEKS                       R8 R8 K0 ["props"]
       87 GETTABLEKS                       R8 R8 K30 ["IXP"]
       89 SETTABLEKS                       R8 R7 K15 ["ixp"]
       91 GETUPVAL                         R8 0
       92 GETTABLEKS                       R8 R8 K0 ["props"]
       94 GETTABLEKS                       R8 R8 K16 ["assetId"]
       96 SETTABLEKS                       R8 R7 K16 ["assetId"]
       98 GETTABLEKS                       R8 R5 K16 ["assetId"]
      100 SETTABLEKS                       R8 R7 K17 ["stateAssetId"]
      102 GETTABLEKS                       R8 R5 K18 ["name"]
      104 SETTABLEKS                       R8 R7 K18 ["name"]
      106 GETTABLEKS                       R8 R5 K19 ["description"]
      108 SETTABLEKS                       R8 R7 K19 ["description"]
      110 GETTABLEKS                       R8 R5 K20 ["price"]
      112 SETTABLEKS                       R8 R7 K20 ["price"]
      114 GETTABLEKS                       R8 R5 K21 ["status"]
      116 SETTABLEKS                       R8 R7 K21 ["status"]
      118 GETTABLEKS                       R8 R5 K22 ["copyOn"]
      120 SETTABLEKS                       R8 R7 K22 ["copyOn"]
      122 GETTABLEKS                       R8 R5 K23 ["copyChanged"]
      124 SETTABLEKS                       R8 R7 K23 ["copyChanged"]
      126 GETTABLEKS                       R8 R5 K24 ["commentOn"]
      128 SETTABLEKS                       R8 R7 K24 ["commentOn"]
      130 GETTABLEKS                       R8 R5 K25 ["isAssetPublic"]
      132 SETTABLEKS                       R8 R7 K25 ["isAssetPublic"]
      134 GETTABLEKS                       R8 R5 K26 ["iconFile"]
      136 SETTABLEKS                       R8 R7 K26 ["iconFile"]
      138 GETTABLEKS                       R8 R5 K27 ["assetMediaUpdateData"]
      140 SETTABLEKS                       R8 R7 K27 ["assetMediaUpdateData"]
      142 CALL                             R6 1 0
      143 JUMP                             ; [+178]
      144 GETUPVAL                         R6 3
      145 GETTABLEKS                       R6 R6 K6 ["FLOW_TYPE"]
      147 GETTABLEKS                       R6 R6 K31 ["UPLOAD_FLOW"]
      149 GETUPVAL                         R7 0
      150 GETTABLEKS                       R7 R7 K0 ["props"]
      152 GETTABLEKS                       R7 R7 K8 ["screenFlowType"]
      154 JUMPIFNOTEQ                      R6 R7 ; [+167]
      156 GETUPVAL                         R6 4
      157 GETUPVAL                         R8 0
      158 GETTABLEKS                       R8 R8 K0 ["props"]
      160 GETTABLEKS                       R8 R8 K32 ["assetTypeEnum"]
      162 GETTABLEKS                       R9 R5 K33 ["dataSharingEnabled"]
      164 GETTABLEKS                       R10 R5 K34 ["dataSharingToggled"]
      166 NAMECALL                         R6 R6 K35 ["getDataSharingLicenseTypes"]
      168 CALL                             R6 4 1
      169 GETUPVAL                         R7 0
      170 GETTABLEKS                       R7 R7 K0 ["props"]
      172 GETTABLEKS                       R7 R7 K36 ["dispatchUploadFlow"]
      174 DUPTABLE                         R8 K44 [{"networkInterface", "localization", "publishService", "ixp", "assetId", "groupId", "name", "description", "overrideAssetId", "copyOn", "commentOn", "status", "price", "iconFile", "selectedColor", "thumbnailCameraPreset", "assetMediaUpdateData", "dataSharingLicenseTypes", "dataSharingEnabled", "dataSharingToggled", "publishOnApprovalCreationContext"}]
      175 GETUPVAL                         R9 0
      176 GETTABLEKS                       R9 R9 K0 ["props"]
      178 GETTABLEKS                       R9 R9 K29 ["Network"]
      180 GETTABLEKS                       R9 R9 K14 ["networkInterface"]
      182 SETTABLEKS                       R9 R8 K14 ["networkInterface"]
      184 GETUPVAL                         R9 0
      185 GETTABLEKS                       R9 R9 K0 ["props"]
      187 GETTABLEKS                       R9 R9 K45 ["Localization"]
      189 SETTABLEKS                       R9 R8 K37 ["localization"]
      191 GETUPVAL                         R9 0
      192 GETTABLEKS                       R9 R9 K0 ["props"]
      194 GETTABLEKS                       R9 R9 K46 ["PublishService"]
      196 GETTABLEKS                       R9 R9 K38 ["publishService"]
      198 SETTABLEKS                       R9 R8 K38 ["publishService"]
      200 GETUPVAL                         R9 0
      201 GETTABLEKS                       R9 R9 K0 ["props"]
      203 GETTABLEKS                       R9 R9 K30 ["IXP"]
      205 SETTABLEKS                       R9 R8 K15 ["ixp"]
      207 GETUPVAL                         R9 0
      208 GETTABLEKS                       R9 R9 K0 ["props"]
      210 GETTABLEKS                       R9 R9 K16 ["assetId"]
      212 SETTABLEKS                       R9 R8 K16 ["assetId"]
      214 GETUPVAL                         R10 0
      215 GETTABLEKS                       R10 R10 K0 ["props"]
      217 GETTABLEKS                       R10 R10 K39 ["groupId"]
      219 JUMPIFNOT                        R10 ; [+16]
      220 GETUPVAL                         R10 0
      221 GETTABLEKS                       R10 R10 K0 ["props"]
      223 GETTABLEKS                       R10 R10 K39 ["groupId"]
      225 GETUPVAL                         R11 5
      226 GETTABLEKS                       R11 R11 K47 ["None"]
      228 JUMPIFEQ                         R10 R11 ; [+7]
      230 GETUPVAL                         R9 0
      231 GETTABLEKS                       R9 R9 K0 ["props"]
      233 GETTABLEKS                       R9 R9 K39 ["groupId"]
      235 JUMP                             ; [+1]
      236 LOADNIL                          R9
      237 SETTABLEKS                       R9 R8 K39 ["groupId"]
      239 GETTABLEKS                       R9 R5 K18 ["name"]
      241 SETTABLEKS                       R9 R8 K18 ["name"]
      243 GETTABLEKS                       R9 R5 K19 ["description"]
      245 SETTABLEKS                       R9 R8 K19 ["description"]
      247 GETTABLEKS                       R9 R5 K10 ["overrideAssetId"]
      249 SETTABLEKS                       R9 R8 K10 ["overrideAssetId"]
      251 GETTABLEKS                       R9 R5 K22 ["copyOn"]
      253 SETTABLEKS                       R9 R8 K22 ["copyOn"]
      255 GETTABLEKS                       R9 R5 K24 ["commentOn"]
      257 SETTABLEKS                       R9 R8 K24 ["commentOn"]
      259 GETTABLEKS                       R9 R5 K21 ["status"]
      261 SETTABLEKS                       R9 R8 K21 ["status"]
      263 GETTABLEKS                       R9 R5 K20 ["price"]
      265 SETTABLEKS                       R9 R8 K20 ["price"]
      267 GETTABLEKS                       R9 R5 K26 ["iconFile"]
      269 SETTABLEKS                       R9 R8 K26 ["iconFile"]
      271 GETTABLEKS                       R9 R5 K40 ["selectedColor"]
      273 SETTABLEKS                       R9 R8 K40 ["selectedColor"]
      275 GETUPVAL                         R10 6
      276 CALL                             R10 0 1
      277 JUMPIFNOT                        R10 ; [+3]
      278 GETTABLEKS                       R9 R5 K41 ["thumbnailCameraPreset"]
      280 JUMP                             ; [+1]
      281 LOADNIL                          R9
      282 SETTABLEKS                       R9 R8 K41 ["thumbnailCameraPreset"]
      284 GETTABLEKS                       R9 R5 K27 ["assetMediaUpdateData"]
      286 SETTABLEKS                       R9 R8 K27 ["assetMediaUpdateData"]
      288 SETTABLEKS                       R6 R8 K42 ["dataSharingLicenseTypes"]
      290 GETTABLEKS                       R9 R5 K33 ["dataSharingEnabled"]
      292 SETTABLEKS                       R9 R8 K33 ["dataSharingEnabled"]
      294 GETTABLEKS                       R9 R5 K34 ["dataSharingToggled"]
      296 SETTABLEKS                       R9 R8 K34 ["dataSharingToggled"]
      298 GETUPVAL                         R9 7
      299 GETTABLEKS                       R9 R9 K48 ["getPublishOnApprovalCreationContext"]
      301 GETTABLEKS                       R10 R5 K49 ["publishOnApprovalToggled"]
      303 GETUPVAL                         R11 0
      304 GETTABLEKS                       R11 R11 K0 ["props"]
      306 GETTABLEKS                       R11 R11 K50 ["hasPublishingPreferences"]
      308 GETUPVAL                         R12 0
      309 GETTABLEKS                       R12 R12 K0 ["props"]
      311 GETTABLEKS                       R12 R12 K51 ["hasPublishingFeePreview"]
      313 GETUPVAL                         R13 0
      314 GETTABLEKS                       R13 R13 K0 ["props"]
      316 GETTABLEKS                       R13 R13 K52 ["publishingFeePreview"]
      318 CALL                             R9 4 1
      319 SETTABLEKS                       R9 R8 K43 ["publishOnApprovalCreationContext"]
      321 CALL                             R7 1 0
      322 JUMPIFNOT                        R4 ; [+43]
      323 MOVE                             R6 R1
      324 MOVE                             R7 R3
      325 CALL                             R6 1 0
      326 GETUPVAL                         R6 0
      327 GETTABLEKS                       R6 R6 K0 ["props"]
      329 GETTABLEKS                       R6 R6 K53 ["isPackageAsset"]
      331 JUMPIFNOT                        R6 ; [+34]
      332 GETUPVAL                         R6 0
      333 GETTABLEKS                       R6 R6 K0 ["props"]
      335 GETTABLEKS                       R6 R6 K54 ["assetConfigData"]
      337 GETTABLEKS                       R7 R6 K55 ["Id"]
      339 GETTABLEKS                       R8 R3 K56 ["VersionItemSelect"]
      341 JUMPIFNOT                        R8 ; [+3]
      342 GETTABLEKS                       R9 R3 K56 ["VersionItemSelect"]
      344 GETTABLEN                        R8 R9 1
      345 JUMPIFNOT                        R7 ; [+20]
      346 GETUPVAL                         R9 0
      347 GETTABLEKS                       R9 R9 K0 ["props"]
      349 GETTABLEKS                       R9 R9 K57 ["dispatchPutPackagePermissionsRequest"]
      351 GETUPVAL                         R10 0
      352 GETTABLEKS                       R10 R10 K0 ["props"]
      354 GETTABLEKS                       R10 R10 K29 ["Network"]
      356 GETTABLEKS                       R10 R10 K14 ["networkInterface"]
      358 MOVE                             R11 R7
      359 MOVE                             R12 R8
      360 GETUPVAL                         R13 0
      361 GETTABLEKS                       R13 R13 K0 ["props"]
      363 GETTABLEKS                       R13 R13 K45 ["Localization"]
      365 CALL                             R9 4 0
      366 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["changeTable"]
        5 JUMPIF                           R1 ; [+2]
        6 NEWTABLE                         R1 0 0
        8 GETIMPORT                        R3 K3 [next]
       10 MOVE                             R4 R1
       11 CALL                             R3 1 1
       12 JUMPIFNOTEQKNIL                  R3 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 LOADB                            R3 0
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K4 ["assetTypeEnum"]
       20 GETIMPORT                        R5 K8 [Enum.AssetType.Animation]
       22 JUMPIFNOTEQ                      R4 R5 ; [+15]
       24 GETUPVAL                         R4 0
       25 GETTABLEKS                       R4 R4 K0 ["props"]
       27 GETTABLEKS                       R4 R4 K9 ["screenFlowType"]
       29 GETUPVAL                         R5 2
       30 GETTABLEKS                       R5 R5 K10 ["FLOW_TYPE"]
       32 GETTABLEKS                       R5 R5 K11 ["DOWNLOAD_FLOW"]
       34 JUMPIFEQ                         R4 R5 ; [+2]
       36 LOADB                            R3 0 +1
       37 LOADB                            R3 1
       38 MOVE                             R4 R2
       39 JUMPIFNOT                        R4 ; [+1]
       40 NOT                              R4 R3
       41 JUMPIFNOT                        R4 ; [+14]
       42 NEWCLOSURE                       R5 P0
       43 CAPTURE                          UPVAL U0
       44 JUMPIFNOT                        R0 ; [+6]
       45 GETUPVAL                         R6 0
       46 DUPTABLE                         R8 K14 [{["isShowChangeDiscardMessageBox"] = True}]
       47 NAMECALL                         R6 R6 K15 ["setState"]
       49 CALL                             R6 2 0
       50 RETURN                           R0 0
       51 GETIMPORT                        R6 K17 [spawn]
       53 MOVE                             R7 R5
       54 CALL                             R6 1 0
       55 RETURN                           R0 0
       56 GETUPVAL                         R5 0
       57 GETTABLEKS                       R5 R5 K0 ["props"]
       59 GETTABLEKS                       R5 R5 K18 ["onClose"]
       61 CALL                             R5 0 0
       62 GETIMPORT                        R5 K20 [game]
       64 LOADK                            R7 K21 ["StudioAssetService"]
       65 NAMECALL                         R5 R5 K22 ["GetService"]
       67 CALL                             R5 2 1
       68 LOADB                            R7 0
       69 NAMECALL                         R5 R5 K23 ["FireOnUGCSubmitCompleted"]
       71 CALL                             R5 2 0
       72 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tryCancel"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tryCancel"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_21:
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

PROTO_22:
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

PROTO_23:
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

PROTO_24:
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

PROTO_25:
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

PROTO_26:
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

PROTO_27:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 DUPTABLE                         R2 K2 [{[1] = False}]
        6 NAMECALL                         R0 R0 K3 ["setState"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADB                            R0 0
        4 RETURN                           R0 1
        5 LOADB                            R0 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K0 ["FLOW_TYPE"]
        9 GETTABLEKS                       R1 R1 K1 ["UPLOAD_FLOW"]
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K2 ["props"]
       14 GETTABLEKS                       R2 R2 K3 ["screenFlowType"]
       16 JUMPIFNOTEQ                      R1 R2 ; [+32]
       18 GETUPVAL                         R0 3
       19 GETTABLEKS                       R0 R0 K4 ["canAutoPublishAvatarAssetType"]
       21 GETUPVAL                         R1 2
       22 GETTABLEKS                       R1 R1 K2 ["props"]
       24 GETTABLEKS                       R1 R1 K5 ["assetTypeEnum"]
       26 CALL                             R0 1 1
       27 JUMPIFNOT                        R0 ; [+21]
       28 LOADB                            R0 0
       29 GETUPVAL                         R1 4
       30 GETTABLEKS                       R1 R1 K6 ["isEmissiveFromAttributes"]
       32 GETUPVAL                         R2 2
       33 GETTABLEKS                       R2 R2 K2 ["props"]
       35 GETTABLEKS                       R2 R2 K7 ["specialAttributes"]
       37 CALL                             R1 1 1
       38 JUMPIFEQKB                       R1 TRUE ; [+10]
       40 GETUPVAL                         R1 2
       41 GETTABLEKS                       R1 R1 K2 ["props"]
       43 GETTABLEKS                       R1 R1 K8 ["isUploadFeeEnabled"]
       45 JUMPIFEQKB                       R1 TRUE ; [+2]
       47 LOADB                            R0 0 +1
       48 LOADB                            R0 1
       49 RETURN                           R0 1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 DUPTABLE                         R0 K5 [{"publishOnApprovalEnabled", "publishOnApprovalToggled", "hasPublishingPreferences", "hasPublishingFeePreview", "publishingFeePreview"}]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K6 ["canOfferPublishOnApproval"]
        9 CALL                             R1 0 1
       10 SETTABLEKS                       R1 R0 K0 ["publishOnApprovalEnabled"]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K7 ["state"]
       15 GETTABLEKS                       R1 R1 K1 ["publishOnApprovalToggled"]
       17 SETTABLEKS                       R1 R0 K1 ["publishOnApprovalToggled"]
       19 GETUPVAL                         R1 1
       20 GETTABLEKS                       R1 R1 K8 ["props"]
       22 GETTABLEKS                       R1 R1 K2 ["hasPublishingPreferences"]
       24 SETTABLEKS                       R1 R0 K2 ["hasPublishingPreferences"]
       26 GETUPVAL                         R1 1
       27 GETTABLEKS                       R1 R1 K8 ["props"]
       29 GETTABLEKS                       R1 R1 K3 ["hasPublishingFeePreview"]
       31 SETTABLEKS                       R1 R0 K3 ["hasPublishingFeePreview"]
       33 GETUPVAL                         R1 1
       34 GETTABLEKS                       R1 R1 K8 ["props"]
       36 GETTABLEKS                       R1 R1 K4 ["publishingFeePreview"]
       38 SETTABLEKS                       R1 R0 K4 ["publishingFeePreview"]
       40 RETURN                           R0 1

PROTO_30:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["publishingPreferencesGeneration"]
        4 JUMPIFEQ                         R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_31:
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

PROTO_32:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["assetTypeEnum"]
        5 GETUPVAL                         R2 1
        6 JUMPIFEQ                         R1 R2 ; [+2]
        8 LOADB                            R0 0 +1
        9 LOADB                            R0 1
       10 RETURN                           R0 1

PROTO_33:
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

PROTO_34:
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

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["dispatchCheckAvatarItemDependencies"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["Network"]
        6 GETTABLEKS                       R1 R1 K2 ["networkInterface"]
        8 GETUPVAL                         R2 1
        9 GETUPVAL                         R3 2
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_36:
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

PROTO_37:
        0 DUPTABLE                         R1 K1 [{"dataSharingToggled"}]
        1 GETTABLEKS                       R3 R0 K0 ["dataSharingToggled"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["dataSharingToggled"]
        6 RETURN                           R1 1

PROTO_38:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_37]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_39:
        0 DUPTABLE                         R1 K1 [{"publishOnApprovalToggled"}]
        1 GETTABLEKS                       R3 R0 K0 ["publishOnApprovalToggled"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["publishOnApprovalToggled"]
        6 RETURN                           R1 1

PROTO_40:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 DUPCLOSURE                       R2 K0 [PROTO_39]
        6 NAMECALL                         R0 R0 K1 ["setState"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_41:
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
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K7 ["props"]
       22 GETTABLEKS                       R4 R4 K8 ["assetConfigData"]
       24 GETTABLEKS                       R4 R4 K9 ["IsCopyingAllowed"]
       26 ORK                              R3 R4 K6 [False]
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K7 ["props"]
       30 GETTABLEKS                       R4 R4 K10 ["fiatProduct"]
       32 JUMPIFNOT                        R4 ; [+7]
       33 GETUPVAL                         R4 0
       34 GETTABLEKS                       R4 R4 K7 ["props"]
       36 GETTABLEKS                       R4 R4 K10 ["fiatProduct"]
       38 GETTABLEKS                       R3 R4 K11 ["purchasable"]
       40 GETUPVAL                         R4 0
       41 GETTABLEKS                       R4 R4 K7 ["props"]
       43 GETTABLEKS                       R4 R4 K12 ["makeChangeRequest"]
       45 LOADK                            R5 K13 ["AssetConfigCopy"]
       46 MOVE                             R6 R3
       47 MOVE                             R7 R0
       48 CALL                             R4 3 0
       49 RETURN                           R0 0

PROTO_42:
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

PROTO_43:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["updateStore"]
        5 DUPTABLE                         R2 K3 [{"deleteLocal"}]
        6 SETTABLEKS                       R0 R2 K2 ["deleteLocal"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_44:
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

PROTO_45:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["updateStore"]
        5 DUPTABLE                         R2 K3 [{"animationSectionValid"}]
        6 SETTABLEKS                       R0 R2 K2 ["animationSectionValid"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_46:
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

PROTO_47:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["state"]
        3 GETTABLEKS                       R3 R3 K1 ["versionsOpenInputKey"]
        5 LOADNIL                          R4
        6 JUMPIFEQKNIL                     R0 ; [+3]
        8 JUMPIFNOTEQ                      R3 R0 ; [+3]
       10 JUMPIFNOTEQKNIL                  R3 ; [+2]
       12 MOVE                             R4 R0
       13 GETUPVAL                         R5 1
       14 JUMPIFNOT                        R5 ; [+46]
       15 JUMPIFNOT                        R2 ; [+45]
       16 GETUPVAL                         R5 0
       17 GETTABLEKS                       R5 R5 K0 ["state"]
       19 GETTABLEKS                       R5 R5 K2 ["versionsRootItems"]
       21 JUMPIFNOT                        R5 ; [+39]
       22 GETUPVAL                         R6 0
       23 GETTABLEKS                       R6 R6 K0 ["state"]
       25 GETTABLEKS                       R6 R6 K2 ["versionsRootItems"]
       27 GETTABLE                         R5 R6 R3
       28 JUMPIFNOT                        R5 ; [+32]
       29 GETUPVAL                         R6 0
       30 GETTABLEKS                       R6 R6 K0 ["state"]
       32 GETTABLEKS                       R6 R6 K2 ["versionsRootItems"]
       34 GETTABLE                         R5 R6 R3
       35 GETTABLEKS                       R5 R5 K3 ["descriptionColumn"]
       37 JUMPIFNOT                        R5 ; [+23]
       38 GETUPVAL                         R6 0
       39 GETTABLEKS                       R6 R6 K0 ["state"]
       41 GETTABLEKS                       R6 R6 K2 ["versionsRootItems"]
       43 GETTABLE                         R5 R6 R3
       44 GETTABLEKS                       R5 R5 K3 ["descriptionColumn"]
       46 GETTABLEKS                       R5 R5 K4 ["versionDescription"]
       48 JUMPIFEQ                         R1 R5 ; [+12]
       50 GETUPVAL                         R5 2
       51 GETTABLEKS                       R5 R5 K5 ["onPackageNoteDiscarded"]
       53 GETUPVAL                         R6 0
       54 GETTABLEKS                       R6 R6 K6 ["props"]
       56 GETTABLEKS                       R6 R6 K7 ["assetId"]
       58 MOVE                             R7 R3
       59 MOVE                             R8 R1
       60 CALL                             R5 3 0
       61 JUMPIF                           R2 ; [+27]
       62 GETUPVAL                         R6 0
       63 GETTABLEKS                       R6 R6 K0 ["state"]
       65 GETTABLEKS                       R6 R6 K2 ["versionsRootItems"]
       67 GETTABLE                         R5 R6 R3
       68 JUMPIFNOT                        R5 ; [+20]
       69 GETUPVAL                         R6 0
       70 GETTABLEKS                       R6 R6 K0 ["state"]
       72 GETTABLEKS                       R6 R6 K2 ["versionsRootItems"]
       74 GETTABLE                         R5 R6 R3
       75 GETTABLEKS                       R5 R5 K3 ["descriptionColumn"]
       77 GETTABLEKS                       R5 R5 K4 ["versionDescription"]
       79 JUMPIFEQ                         R1 R5 ; [+9]
       81 GETUPVAL                         R5 0
       82 GETTABLEKS                       R5 R5 K8 ["versionsSaveInput"]
       84 MOVE                             R6 R1
       85 MOVE                             R7 R3
       86 MOVE                             R8 R4
       87 CALL                             R5 3 0
       88 RETURN                           R0 0
       89 JUMPIFNOT                        R4 ; [+7]
       90 GETUPVAL                         R5 0
       91 DUPTABLE                         R7 K9 [{"versionsOpenInputKey"}]
       92 SETTABLEKS                       R4 R7 K1 ["versionsOpenInputKey"]
       94 NAMECALL                         R5 R5 K10 ["setState"]
       96 CALL                             R5 2 0
       97 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["state"]
        3 GETTABLEKS                       R5 R5 K1 ["versionsRootItems"]
        5 GETTABLE                         R6 R5 R1
        6 JUMPIFNOT                        R6 ; [+37]
        7 GETUPVAL                         R7 0
        8 GETTABLEKS                       R7 R7 K2 ["props"]
       10 GETTABLEKS                       R7 R7 K3 ["changeTable"]
       12 GETTABLEKS                       R7 R7 K4 ["VersionDescriptionSave"]
       14 JUMPIFNOT                        R7 ; [+8]
       15 GETUPVAL                         R6 0
       16 GETTABLEKS                       R6 R6 K2 ["props"]
       18 GETTABLEKS                       R6 R6 K3 ["changeTable"]
       20 GETTABLEKS                       R6 R6 K4 ["VersionDescriptionSave"]
       22 JUMP                             ; [+2]
       23 NEWTABLE                         R6 0 0
       25 GETUPVAL                         R7 1
       26 MOVE                             R8 R6
       27 CALL                             R7 1 1
       28 SETTABLE                         R0 R7 R1
       29 GETUPVAL                         R8 0
       30 GETTABLEKS                       R8 R8 K2 ["props"]
       32 GETTABLEKS                       R8 R8 K5 ["makeChangeRequest"]
       34 LOADK                            R9 K4 ["VersionDescriptionSave"]
       35 MOVE                             R10 R6
       36 MOVE                             R11 R7
       37 GETUPVAL                         R12 2
       38 CALL                             R8 4 0
       39 GETTABLE                         R8 R5 R1
       40 GETTABLEKS                       R8 R8 K6 ["descriptionColumn"]
       42 SETTABLEKS                       R0 R8 K7 ["versionDescription"]
       44 GETUPVAL                         R6 0
       45 GETTABLEKS                       R6 R6 K8 ["versionsSetStates"]
       47 MOVE                             R7 R5
       48 MOVE                             R8 R2
       49 MOVE                             R9 R3
       50 MOVE                             R10 R4
       51 CALL                             R6 4 0
       52 RETURN                           R0 0

PROTO_49:
        0 DUPTABLE                         R4 K2 [{"versionsPageRootItems", "versionsRootItems"}]
        1 GETUPVAL                         R5 0
        2 JUMPIFNOT                        R2 ; [+2]
        3 MOVE                             R7 R2
        4 JUMP                             ; [+5]
        5 GETUPVAL                         R7 0
        6 GETTABLEKS                       R7 R7 K3 ["state"]
        8 GETTABLEKS                       R7 R7 K4 ["versionsPageIndex"]
       10 JUMPIFNOT                        R3 ; [+2]
       11 MOVE                             R8 R3
       12 JUMP                             ; [+3]
       13 GETUPVAL                         R8 1
       14 GETTABLEKS                       R8 R8 K5 ["VERSIONS_ROWS_PER_PAGE"]
       16 NAMECALL                         R5 R5 K6 ["versionsGetPageRootItems"]
       18 CALL                             R5 3 1
       19 SETTABLEKS                       R5 R4 K0 ["versionsPageRootItems"]
       21 SETTABLEKS                       R0 R4 K1 ["versionsRootItems"]
       23 JUMPIFNOT                        R1 ; [+2]
       24 SETTABLEKS                       R1 R4 K7 ["versionsOpenInputKey"]
       26 JUMPIFNOT                        R2 ; [+2]
       27 SETTABLEKS                       R2 R4 K4 ["versionsPageIndex"]
       29 GETUPVAL                         R5 0
       30 MOVE                             R7 R4
       31 NAMECALL                         R5 R5 K8 ["setState"]
       33 CALL                             R5 2 0
       34 RETURN                           R0 0

PROTO_50:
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

PROTO_51:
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

PROTO_52:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"versionsPreviousInput"}]
        2 SETTABLEKS                       R0 R3 K0 ["versionsPreviousInput"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_53:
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

PROTO_54:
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

PROTO_55:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"overrideAssetId"}]
        2 SETTABLEKS                       R0 R3 K0 ["overrideAssetId"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_56:
        0 GETUPVAL                         R0 1
        1 GETTABLEKS                       R0 R0 K0 ["promptImagePicker"]
        3 CALL                             R0 0 1
        4 SETUPVAL                         R0 0
        5 RETURN                           R0 0

PROTO_57:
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

PROTO_58:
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

PROTO_59:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 MOVE                             R2 R0
        4 JUMPIFNOT                        R2 ; [+7]
        5 GETTABLEKS                       R2 R0 K1 ["verification"]
        7 JUMPIFNOT                        R2 ; [+4]
        8 GETTABLEKS                       R2 R0 K1 ["verification"]
       10 GETTABLEKS                       R2 R2 K2 ["isVerified"]
       12 GETTABLEKS                       R4 R1 K3 ["assetTypeEnum"]
       14 GETIMPORT                        R5 K7 [Enum.AssetType.Plugin]
       16 JUMPIFEQ                         R4 R5 ; [+2]
       18 LOADB                            R3 0 +1
       19 LOADB                            R3 1
       20 AND                              R4 R2 R3
       21 JUMPIFNOT                        R4 ; [+9]
       22 GETTABLEKS                       R5 R1 K8 ["dispatchGetAssetMediaMetadataArray"]
       24 GETTABLEKS                       R6 R1 K9 ["Network"]
       26 GETTABLEKS                       R6 R6 K10 ["networkInterface"]
       28 GETTABLEKS                       R7 R1 K11 ["assetId"]
       30 CALL                             R5 2 0
       31 RETURN                           R0 0

PROTO_60:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getPublishingRequirements"]
        3 CALL                             R0 0 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U0
        6 NAMECALL                         R0 R0 K1 ["andThen"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_61:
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
       19 JUMPIFNOT                        R4 ; [+8]
       20 NEWTABLE                         R6 0 1
       22 GETUPVAL                         R7 1
       23 GETTABLEKS                       R7 R7 K6 ["Package"]
       25 SETLIST                          R6 R7 1 [1]
       27 MOVE                             R5 R6
       28 GETTABLEKS                       R6 R0 K7 ["dispatchGetPublishingRequirements"]
       30 MOVE                             R7 R1
       31 MOVE                             R8 R2
       32 MOVE                             R9 R3
       33 MOVE                             R10 R5
       34 CALL                             R6 4 -1
       35 RETURN                           R6 -1

PROTO_62:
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

PROTO_63:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isCatalogAsset"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["assetTypeEnum"]
        8 CALL                             R1 1 1
        9 JUMPIF                           R1 ; [+10]
       10 GETUPVAL                         R0 0
       11 GETTABLEKS                       R0 R0 K3 ["isUGCBundleType"]
       13 GETUPVAL                         R1 1
       14 GETTABLEKS                       R1 R1 K1 ["props"]
       16 GETTABLEKS                       R1 R1 K2 ["assetTypeEnum"]
       18 CALL                             R0 1 1
       19 JUMPIFNOT                        R0 ; [+5]
       20 GETUPVAL                         R0 1
       21 GETTABLEKS                       R0 R0 K1 ["props"]
       23 GETTABLEKS                       R0 R0 K4 ["assetTypeValidationSucceeded"]
       25 RETURN                           R0 1

PROTO_64:
        0 GETIMPORT                        R0 K1 [pairs]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["state"]
        5 GETTABLEKS                       R1 R1 K3 ["versionDescriptionErrors"]
        7 CALL                             R0 1 3
        8 FORGPREP_NEXT                    R0
        9 JUMPIFNOT                        R4 ; [+2]
       10 LOADB                            R5 0
       11 RETURN                           R5 1
       12 FORGLOOP                         R0 2 ; [-4]
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_65:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 DUPTABLE                         R2 K6 [{"TextSize", "Font", "Icon", "onButtonClicked", "onClose"}]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K7 ["FONT_SIZE_MEDIUM"]
        7 SETTABLEKS                       R3 R2 K1 ["TextSize"]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K8 ["FONT"]
       12 SETTABLEKS                       R3 R2 K2 ["Font"]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K9 ["INFO_ICON"]
       17 SETTABLEKS                       R3 R2 K3 ["Icon"]
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K10 ["tryCloseAssetConfig"]
       22 SETTABLEKS                       R3 R2 K4 ["onButtonClicked"]
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K11 ["onMessageBoxClosed"]
       27 SETTABLEKS                       R3 R2 K5 ["onClose"]
       29 JUMPIFNOT                        R0 ; [+45]
       30 GETTABLEKS                       R3 R1 K12 ["Localization"]
       32 LOADK                            R5 K13 ["AssetConfig"]
       33 LOADK                            R6 K14 ["Error"]
       34 NAMECALL                         R3 R3 K15 ["getText"]
       36 CALL                             R3 3 1
       37 SETTABLEKS                       R3 R2 K16 ["Title"]
       39 GETTABLEKS                       R3 R1 K12 ["Localization"]
       41 LOADK                            R5 K13 ["AssetConfig"]
       42 LOADK                            R6 K17 ["GetAssetFailed"]
       43 NAMECALL                         R3 R3 K15 ["getText"]
       45 CALL                             R3 3 1
       46 SETTABLEKS                       R3 R2 K18 ["Text"]
       48 NEWTABLE                         R3 0 1
       50 DUPTABLE                         R4 K21 [{["Text"], ["Font"], ["TextSize"], ["action"] = "yes"}]
       51 GETTABLEKS                       R5 R1 K12 ["Localization"]
       53 LOADK                            R7 K22 ["Common"]
       54 LOADK                            R8 K23 ["Close"]
       55 NAMECALL                         R5 R5 K15 ["getText"]
       57 CALL                             R5 3 1
       58 SETTABLEKS                       R5 R4 K18 ["Text"]
       60 GETUPVAL                         R5 1
       61 GETTABLEKS                       R5 R5 K8 ["FONT"]
       63 SETTABLEKS                       R5 R4 K2 ["Font"]
       65 GETUPVAL                         R5 1
       66 GETTABLEKS                       R5 R5 K7 ["FONT_SIZE_MEDIUM"]
       68 SETTABLEKS                       R5 R4 K1 ["TextSize"]
       70 SETLIST                          R3 R4 1 [1]
       72 SETTABLEKS                       R3 R2 K24 ["buttons"]
       74 RETURN                           R2 1
       75 GETTABLEKS                       R3 R1 K12 ["Localization"]
       77 LOADK                            R5 K25 ["General"]
       78 LOADK                            R6 K26 ["Discard"]
       79 NAMECALL                         R3 R3 K15 ["getText"]
       81 CALL                             R3 3 1
       82 SETTABLEKS                       R3 R2 K16 ["Title"]
       84 GETTABLEKS                       R3 R1 K12 ["Localization"]
       86 LOADK                            R5 K25 ["General"]
       87 LOADK                            R6 K27 ["DiscardMessage"]
       88 NAMECALL                         R3 R3 K15 ["getText"]
       90 CALL                             R3 3 1
       91 SETTABLEKS                       R3 R2 K18 ["Text"]
       93 NEWTABLE                         R3 0 2
       95 DUPTABLE                         R4 K29 [{["Text"], ["Font"], ["TextSize"], ["action"] = "no"}]
       96 GETTABLEKS                       R5 R1 K12 ["Localization"]
       98 LOADK                            R7 K25 ["General"]
       99 LOADK                            R8 K30 ["SearchOptionsCancel"]
      100 NAMECALL                         R5 R5 K15 ["getText"]
      102 CALL                             R5 3 1
      103 SETTABLEKS                       R5 R4 K18 ["Text"]
      105 GETUPVAL                         R5 1
      106 GETTABLEKS                       R5 R5 K8 ["FONT"]
      108 SETTABLEKS                       R5 R4 K2 ["Font"]
      110 GETUPVAL                         R5 1
      111 GETTABLEKS                       R5 R5 K7 ["FONT_SIZE_MEDIUM"]
      113 SETTABLEKS                       R5 R4 K1 ["TextSize"]
      115 DUPTABLE                         R5 K21 [{["Text"], ["Font"], ["TextSize"], ["action"] = "yes"}]
      116 GETTABLEKS                       R6 R1 K12 ["Localization"]
      118 LOADK                            R8 K25 ["General"]
      119 LOADK                            R9 K26 ["Discard"]
      120 NAMECALL                         R6 R6 K15 ["getText"]
      122 CALL                             R6 3 1
      123 SETTABLEKS                       R6 R5 K18 ["Text"]
      125 GETUPVAL                         R6 1
      126 GETTABLEKS                       R6 R6 K8 ["FONT"]
      128 SETTABLEKS                       R6 R5 K2 ["Font"]
      130 GETUPVAL                         R6 1
      131 GETTABLEKS                       R6 R6 K7 ["FONT_SIZE_MEDIUM"]
      133 SETTABLEKS                       R6 R5 K1 ["TextSize"]
      135 SETLIST                          R3 R4 2 [1]
      137 SETTABLEKS                       R3 R2 K24 ["buttons"]
      139 RETURN                           R2 1

PROTO_66:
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
      146 LOADB                            R3 0
      147 SETTABLEKS                       R3 R2 K46 ["showColorPickerRequiredError"]
      149 LOADB                            R3 0
      150 SETTABLEKS                       R3 R2 K47 ["showNameRequiredError"]
      152 LOADB                            R3 0
      153 SETTABLEKS                       R3 R2 K48 ["showDescriptionRequiredError"]
      155 SETTABLEKS                       R2 R0 K49 ["state"]
      157 GETUPVAL                         R2 1
      158 GETTABLEKS                       R2 R2 K50 ["isBuyableMarketplaceAsset"]
      160 GETTABLEKS                       R3 R0 K39 ["props"]
      162 GETTABLEKS                       R3 R3 K51 ["assetTypeEnum"]
      164 CALL                             R2 1 1
      165 JUMPIF                           R2 ; [+11]
      166 GETUPVAL                         R2 4
      167 CALL                             R2 0 1
      168 JUMPIFNOT                        R2 ; [+8]
      169 GETUPVAL                         R2 1
      170 GETTABLEKS                       R2 R2 K52 ["isTextDocumentAsset"]
      172 GETTABLEKS                       R3 R0 K39 ["props"]
      174 GETTABLEKS                       R3 R3 K51 ["assetTypeEnum"]
      176 CALL                             R2 1 1
      177 GETTABLEKS                       R3 R0 K49 ["state"]
      179 GETUPVAL                         R4 1
      180 GETTABLEKS                       R4 R4 K53 ["hasAllowedAssetTypesForRelease"]
      182 GETTABLEKS                       R5 R0 K39 ["props"]
      184 GETTABLEKS                       R5 R5 K54 ["allowedAssetTypesForRelease"]
      186 CALL                             R4 1 1
      187 JUMPIFNOT                        R4 ; [+1]
      188 NOT                              R4 R2
      189 SETTABLEKS                       R4 R3 K17 ["isAssetTypeSelectionAllowed"]
      191 GETUPVAL                         R3 1
      192 GETTABLEKS                       R3 R3 K55 ["isMarketplaceAsset"]
      194 GETTABLEKS                       R4 R1 K51 ["assetTypeEnum"]
      196 CALL                             R3 1 1
      197 JUMPIFNOT                        R3 ; [+9]
      198 GETTABLEKS                       R3 R0 K49 ["state"]
      200 GETUPVAL                         R4 5
      201 GETTABLEKS                       R4 R4 K56 ["ASSET_STATUS"]
      203 GETTABLEKS                       R4 R4 K57 ["OffSale"]
      205 SETTABLEKS                       R4 R3 K12 ["status"]
      207 LOADNIL                          R3
      208 SETTABLEKS                       R3 R0 K58 ["nameString"]
      210 LOADNIL                          R3
      211 SETTABLEKS                       R3 R0 K59 ["descriptionString"]
      213 LOADB                            R3 0
      214 SETTABLEKS                       R3 R0 K60 ["init"]
      216 GETUPVAL                         R3 2
      217 CALL                             R3 0 1
      218 JUMPIFNOT                        R3 ; [+4]
      219 NEWCLOSURE                       R3 P0
      220 CAPTURE                          VAL R0
      221 SETTABLEKS                       R3 R0 K61 ["onThumbnailCameraPresetSelected"]
      223 NEWCLOSURE                       R3 P1
      224 CAPTURE                          VAL R0
      225 SETTABLEKS                       R3 R0 K62 ["onDialogAccepted"]
      227 NEWCLOSURE                       R3 P2
      228 CAPTURE                          VAL R0
      229 SETTABLEKS                       R3 R0 K63 ["onDialogCanceled"]
      231 NEWCLOSURE                       R3 P3
      232 CAPTURE                          VAL R0
      233 SETTABLEKS                       R3 R0 K64 ["onAssetPublishDialogAccepted"]
      235 NEWCLOSURE                       R3 P4
      236 CAPTURE                          VAL R0
      237 SETTABLEKS                       R3 R0 K65 ["onAssetPublishDialogCanceled"]
      239 NEWCLOSURE                       R3 P5
      240 CAPTURE                          VAL R0
      241 SETTABLEKS                       R3 R0 K66 ["tryMakeAssetsPublic"]
      243 NEWCLOSURE                       R3 P6
      244 CAPTURE                          VAL R0
      245 CAPTURE                          UPVAL U1
      246 CAPTURE                          UPVAL U6
      247 CAPTURE                          UPVAL U5
      248 CAPTURE                          UPVAL U7
      249 CAPTURE                          UPVAL U8
      250 SETTABLEKS                       R3 R0 K67 ["tryPublishWithConfirmDialog"]
      252 NEWCLOSURE                       R3 P7
      253 CAPTURE                          VAL R0
      254 CAPTURE                          VAL R1
      255 CAPTURE                          UPVAL U9
      256 CAPTURE                          UPVAL U5
      257 CAPTURE                          UPVAL U10
      258 CAPTURE                          UPVAL U11
      259 CAPTURE                          UPVAL U2
      260 CAPTURE                          UPVAL U1
      261 SETTABLEKS                       R3 R0 K68 ["tryPublish"]
      263 NEWCLOSURE                       R3 P8
      264 CAPTURE                          VAL R0
      265 CAPTURE                          VAL R1
      266 CAPTURE                          UPVAL U5
      267 SETTABLEKS                       R3 R0 K69 ["tryCancel"]
      269 NEWCLOSURE                       R3 P9
      270 CAPTURE                          VAL R0
      271 SETTABLEKS                       R3 R0 K70 ["tryCancelNoYield"]
      273 NEWCLOSURE                       R3 P10
      274 CAPTURE                          VAL R0
      275 SETTABLEKS                       R3 R0 K71 ["tryCancelWithYield"]
      277 NEWCLOSURE                       R3 P11
      278 CAPTURE                          VAL R0
      279 SETTABLEKS                       R3 R0 K72 ["onMessageBoxClosed"]
      281 NEWCLOSURE                       R3 P12
      282 CAPTURE                          UPVAL U12
      283 CAPTURE                          VAL R0
      284 CAPTURE                          UPVAL U13
      285 SETTABLEKS                       R3 R0 K73 ["tryCloseAssetConfig"]
      287 NEWCLOSURE                       R3 P13
      288 CAPTURE                          VAL R0
      289 NEWCLOSURE                       R4 P14
      290 CAPTURE                          VAL R0
      291 SETTABLEKS                       R4 R0 K74 ["onNameChange"]
      293 NEWCLOSURE                       R4 P15
      294 CAPTURE                          VAL R0
      295 SETTABLEKS                       R4 R0 K75 ["onDescChange"]
      297 NEWCLOSURE                       R4 P16
      298 CAPTURE                          VAL R0
      299 SETTABLEKS                       R4 R0 K76 ["onStatusChange"]
      301 NEWCLOSURE                       R4 P17
      302 CAPTURE                          VAL R0
      303 SETTABLEKS                       R4 R0 K77 ["onPriceChange"]
      305 LOADN                            R4 0
      306 SETTABLEKS                       R4 R0 K78 ["publishingPreferencesGeneration"]
      308 NEWCLOSURE                       R4 P18
      309 CAPTURE                          UPVAL U8
      310 CAPTURE                          VAL R0
      311 SETTABLEKS                       R4 R0 K79 ["clearPublishOnApprovalOptIn"]
      313 NEWCLOSURE                       R4 P19
      314 CAPTURE                          UPVAL U8
      315 CAPTURE                          UPVAL U5
      316 CAPTURE                          VAL R0
      317 CAPTURE                          UPVAL U1
      318 CAPTURE                          UPVAL U14
      319 SETTABLEKS                       R4 R0 K80 ["canOfferPublishOnApproval"]
      321 NEWCLOSURE                       R4 P20
      322 CAPTURE                          UPVAL U8
      323 CAPTURE                          VAL R0
      324 SETTABLEKS                       R4 R0 K81 ["getPublishInfo"]
      326 NEWCLOSURE                       R4 P21
      327 CAPTURE                          UPVAL U8
      328 CAPTURE                          VAL R0
      329 SETTABLEKS                       R4 R0 K82 ["fetchPublishingPreferences"]
      331 NEWCLOSURE                       R4 P22
      332 CAPTURE                          UPVAL U8
      333 CAPTURE                          VAL R0
      334 SETTABLEKS                       R4 R0 K83 ["fetchPublishingFeePreview"]
      336 NEWCLOSURE                       R4 P23
      337 CAPTURE                          VAL R0
      338 CAPTURE                          UPVAL U11
      339 SETTABLEKS                       R4 R0 K84 ["onAccessChange"]
      341 NEWCLOSURE                       R4 P24
      342 CAPTURE                          VAL R0
      343 CAPTURE                          UPVAL U15
      344 SETTABLEKS                       R4 R0 K85 ["checkAvatarItemDependencies"]
      346 NEWCLOSURE                       R4 P25
      347 CAPTURE                          VAL R0
      348 SETTABLEKS                       R4 R0 K86 ["onDataConsentToggleClick"]
      350 NEWCLOSURE                       R4 P26
      351 CAPTURE                          UPVAL U8
      352 CAPTURE                          VAL R0
      353 SETTABLEKS                       R4 R0 K87 ["onPublishToMarketplaceToggleClick"]
      355 NEWCLOSURE                       R4 P27
      356 CAPTURE                          VAL R0
      357 SETTABLEKS                       R4 R0 K88 ["toggleCopy"]
      359 NEWCLOSURE                       R4 P28
      360 CAPTURE                          VAL R0
      361 SETTABLEKS                       R4 R0 K89 ["toggleComment"]
      363 NEWCLOSURE                       R4 P29
      364 CAPTURE                          VAL R0
      365 SETTABLEKS                       R4 R0 K90 ["toggleDeleteLocal"]
      367 NEWCLOSURE                       R4 P30
      368 CAPTURE                          VAL R0
      369 CAPTURE                          UPVAL U11
      370 SETTABLEKS                       R4 R0 K91 ["onAnimationSelectionChanged"]
      372 NEWCLOSURE                       R4 P31
      373 CAPTURE                          VAL R0
      374 SETTABLEKS                       R4 R0 K92 ["onanimationSectionValidityChanged"]
      376 NEWCLOSURE                       R4 P32
      377 CAPTURE                          VAL R0
      378 CAPTURE                          UPVAL U1
      379 SETTABLEKS                       R4 R0 K93 ["onSelectedColorChange"]
      381 NEWCLOSURE                       R4 P33
      382 CAPTURE                          VAL R0
      383 CAPTURE                          UPVAL U12
      384 CAPTURE                          UPVAL U13
      385 SETTABLEKS                       R4 R0 K94 ["versionsOnDescClicked"]
      387 NEWCLOSURE                       R4 P34
      388 CAPTURE                          VAL R0
      389 CAPTURE                          UPVAL U16
      390 CAPTURE                          UPVAL U17
      391 SETTABLEKS                       R4 R0 K95 ["versionsSaveInput"]
      393 NEWCLOSURE                       R4 P35
      394 CAPTURE                          VAL R0
      395 CAPTURE                          UPVAL U0
      396 SETTABLEKS                       R4 R0 K96 ["versionsSetStates"]
      398 NEWCLOSURE                       R4 P36
      399 CAPTURE                          VAL R0
      400 SETTABLEKS                       R4 R0 K97 ["versionsCloseInput"]
      402 NEWCLOSURE                       R4 P37
      403 CAPTURE                          VAL R0
      404 SETTABLEKS                       R4 R0 K98 ["setVersionError"]
      406 NEWCLOSURE                       R4 P38
      407 CAPTURE                          VAL R0
      408 SETTABLEKS                       R4 R0 K99 ["versionsSetPreviousInput"]
      410 NEWCLOSURE                       R4 P39
      411 CAPTURE                          VAL R0
      412 SETTABLEKS                       R4 R0 K100 ["versionsOnPageChange"]
      414 NEWCLOSURE                       R4 P40
      415 CAPTURE                          VAL R0
      416 CAPTURE                          VAL R1
      417 SETTABLEKS                       R4 R0 K101 ["onTabSelect"]
      419 NEWCLOSURE                       R4 P41
      420 CAPTURE                          VAL R0
      421 SETTABLEKS                       R4 R0 K102 ["onOverrideAssetSelected"]
      423 NEWCLOSURE                       R4 P42
      424 CAPTURE                          UPVAL U1
      425 CAPTURE                          VAL R0
      426 SETTABLEKS                       R4 R0 K103 ["chooseThumbnail"]
      428 NEWCLOSURE                       R4 P43
      429 CAPTURE                          VAL R0
      430 SETTABLEKS                       R4 R0 K104 ["onSharingChanged"]
      432 NEWCLOSURE                       R4 P44
      433 CAPTURE                          VAL R0
      434 SETTABLEKS                       R4 R0 K105 ["getPublishingRequirementsAndAssetMediaMetadataArray"]
      436 NEWCLOSURE                       R4 P45
      437 CAPTURE                          VAL R0
      438 CAPTURE                          UPVAL U18
      439 SETTABLEKS                       R4 R0 K106 ["getPublishingRequirements"]
      441 NEWCLOSURE                       R4 P46
      442 CAPTURE                          VAL R0
      443 SETTABLEKS                       R4 R0 K107 ["onAdditionalImagesChanged"]
      445 NEWCLOSURE                       R4 P47
      446 CAPTURE                          UPVAL U1
      447 CAPTURE                          VAL R0
      448 SETTABLEKS                       R4 R0 K108 ["isValidCatalogAsset"]
      450 NEWCLOSURE                       R4 P48
      451 CAPTURE                          VAL R0
      452 SETTABLEKS                       R4 R0 K109 ["validVersionDescriptions"]
      454 NEWCLOSURE                       R4 P49
      455 CAPTURE                          VAL R0
      456 CAPTURE                          UPVAL U0
      457 CAPTURE                          UPVAL U19
      458 SETTABLEKS                       R4 R0 K110 ["getMessageBoxProps"]
      460 RETURN                           R0 0

PROTO_67:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["pluginGui"]
        4 JUMPIFNOT                        R1 ; [+9]
        5 GETTABLEKS                       R1 R0 K0 ["props"]
        7 GETTABLEKS                       R1 R1 K1 ["pluginGui"]
        9 GETTABLEKS                       R3 R0 K2 ["tryCancelNoYield"]
       11 NAMECALL                         R1 R1 K3 ["BindToClose"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_68:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["pluginGui"]
        4 JUMPIFNOT                        R1 ; [+8]
        5 GETTABLEKS                       R1 R0 K0 ["props"]
        7 GETTABLEKS                       R1 R1 K1 ["pluginGui"]
        9 LOADNIL                          R3
       10 NAMECALL                         R1 R1 K2 ["BindToClose"]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_69:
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

PROTO_70:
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

PROTO_71:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_72:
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
      421 GETUPVAL                         R5 10
      422 CALL                             R5 0 1
      423 JUMPIFNOT                        R5 ; [+5]
      424 GETTABLEKS                       R4 R0 K0 ["props"]
      426 GETTABLEKS                       R4 R4 K84 ["versionHistoryWithDescriptions"]
      428 JUMP                             ; [+4]
      429 GETTABLEKS                       R4 R0 K0 ["props"]
      431 GETTABLEKS                       R4 R4 K85 ["versionHistory"]
      433 GETUPVAL                         R6 10
      434 CALL                             R6 0 1
      435 JUMPIFNOT                        R6 ; [+3]
      436 GETTABLEKS                       R5 R1 K84 ["versionHistoryWithDescriptions"]
      438 JUMP                             ; [+2]
      439 GETTABLEKS                       R5 R1 K85 ["versionHistory"]
      441 GETUPVAL                         R6 11
      442 CALL                             R6 0 1
      443 JUMPIFNOT                        R6 ; [+14]
      444 LOADB                            R6 0
      445 GETIMPORT                        R7 K15 [next]
      447 MOVE                             R8 R3
      448 CALL                             R7 1 1
      449 JUMPIFEQKNIL                     R7 ; [+8]
      451 LOADB                            R6 0
      452 JUMPIFEQKNIL                     R4 ; [+5]
      454 JUMPIFNOTEQ                      R4 R5 ; [+2]
      456 LOADB                            R6 0 +1
      457 LOADB                            R6 1
      458 GETIMPORT                        R7 K15 [next]
      460 MOVE                             R8 R3
      461 CALL                             R7 1 1
      462 JUMPIF                           R7 ; [+1]
      463 JUMPIF                           R4 ; [+1]
      464 JUMPIFNOT                        R6 ; [+92]
      465 NEWTABLE                         R7 0 0
      467 GETIMPORT                        R8 K87 [ipairs]
      469 MOVE                             R9 R4
      470 CALL                             R8 1 3
      471 FORGPREP_INEXT                   R8
      472 GETUPVAL                         R14 10
      473 CALL                             R14 0 1
      474 JUMPIFNOT                        R14 ; [+4]
      475 GETTABLEKS                       R14 R12 K89 ["versionDescription"]
      477 ORK                              R13 R14 K88 [""]
      478 JUMP                             ; [+2]
      479 GETTABLEKS                       R13 R12 K89 ["versionDescription"]
      481 GETTABLEKS                       R14 R12 K90 ["creatorTargetId"]
      483 GETTABLEKS                       R15 R12 K91 ["creatorType"]
      485 GETTABLEKS                       R16 R12 K92 ["assetVersionNumber"]
      487 DUPTABLE                         R17 K96 [{"versionColumn", "descriptionColumn", "restoreColumn"}]
      488 GETTABLEKS                       R18 R12 K92 ["assetVersionNumber"]
      490 SETTABLEKS                       R18 R17 K93 ["versionColumn"]
      492 DUPTABLE                         R18 K100 [{"versionDescription", "created", "assetVersionNumber", "creatorId", "creatorType", "moderationState"}]
      493 SETTABLEKS                       R13 R18 K89 ["versionDescription"]
      495 GETTABLEKS                       R19 R12 K97 ["created"]
      497 SETTABLEKS                       R19 R18 K97 ["created"]
      499 GETTABLEKS                       R19 R12 K92 ["assetVersionNumber"]
      501 SETTABLEKS                       R19 R18 K92 ["assetVersionNumber"]
      503 SETTABLEKS                       R14 R18 K98 ["creatorId"]
      505 SETTABLEKS                       R15 R18 K91 ["creatorType"]
      507 GETUPVAL                         R20 11
      508 CALL                             R20 0 1
      509 JUMPIFNOT                        R20 ; [+3]
      510 GETTABLEKS                       R19 R12 K99 ["moderationState"]
      512 JUMP                             ; [+1]
      513 LOADNIL                          R19
      514 SETTABLEKS                       R19 R18 K99 ["moderationState"]
      516 SETTABLEKS                       R18 R17 K94 ["descriptionColumn"]
      518 GETTABLEKS                       R18 R12 K92 ["assetVersionNumber"]
      520 SETTABLEKS                       R18 R17 K95 ["restoreColumn"]
      522 SETTABLE                         R17 R7 R16
      523 FORGLOOP                         R8 2 [inext] ; [-52]
      525 DUPTABLE                         R10 K104 [{"versionsCurrentItem", "versionsRootItems", "versionsPageRootItems", "versionsPageIndex"}]
      526 GETUPVAL                         R11 12
      527 MOVE                             R12 R4
      528 CALL                             R11 1 1
      529 SETTABLEKS                       R11 R10 K83 ["versionsCurrentItem"]
      531 SETTABLEKS                       R7 R10 K101 ["versionsRootItems"]
      533 LOADN                            R13 1
      534 GETUPVAL                         R14 13
      535 GETTABLEKS                       R14 R14 K105 ["VERSIONS_ROWS_PER_PAGE"]
      537 GETUPVAL                         R16 11
      538 CALL                             R16 0 1
      539 JUMPIFNOT                        R16 ; [+2]
      540 MOVE                             R15 R7
      541 JUMP                             ; [+1]
      542 LOADNIL                          R15
      543 NAMECALL                         R11 R0 K106 ["versionsGetPageRootItems"]
      545 CALL                             R11 4 1
      546 SETTABLEKS                       R11 R10 K102 ["versionsPageRootItems"]
      548 JUMPIFNOT                        R6 ; [+2]
      549 LOADN                            R11 1
      550 JUMP                             ; [+1]
      551 LOADNIL                          R11
      552 SETTABLEKS                       R11 R10 K103 ["versionsPageIndex"]
      554 NAMECALL                         R8 R0 K27 ["setState"]
      556 CALL                             R8 2 0
      557 RETURN                           R0 0

PROTO_73:
        0 MOVE                             R4 R3
        1 JUMPIF                           R4 ; [+4]
        2 GETTABLEKS                       R4 R0 K0 ["state"]
        4 GETTABLEKS                       R4 R4 K1 ["versionsRootItems"]
        6 LOADNIL                          R5
        7 LOADNIL                          R6
        8 NEWTABLE                         R7 0 0
       10 JUMPIFNOT                        R4 ; [+17]
       11 SUBK                             R9 R1 K2 [1]
       12 MUL                              R8 R9 R2
       13 ADDK                             R5 R8 K2 [1]
       14 ADD                              R8 R5 R2
       15 SUBK                             R6 R8 K2 [1]
       16 LENGTH                           R10 R4
       17 LOADN                            R8 1
       18 LOADN                            R9 -1
       19 FORNPREP                         R8
       20 GETTABLE                         R13 R4 R10
       21 FASTCALL2                        TABLE_INSERT R7 R13 ; [+4]
       23 MOVE                             R12 R7
       24 GETIMPORT                        R11 K5 [table.insert]
       26 CALL                             R11 2 0
       27 FORNLOOP                         R8
       28 MOVE                             R8 R4
       29 JUMPIFNOT                        R8 ; [+5]
       30 GETUPVAL                         R8 0
       31 MOVE                             R9 R7
       32 MOVE                             R10 R5
       33 MOVE                             R11 R6
       34 CALL                             R8 3 1
       35 JUMPIFNOT                        R4 ; [+2]
       36 MOVE                             R9 R8
       37 RETURN                           R9 1
       38 NEWTABLE                         R9 0 0
       40 RETURN                           R9 1

PROTO_74:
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

PROTO_75:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R4 P0
        2 CAPTURE                          VAL R1
        3 NAMECALL                         R2 R2 K0 ["setState"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_76:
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

PROTO_77:
        0 DUPTABLE                         R0 K1 [{"status"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K2 ["ASSET_STATUS"]
        4 GETTABLEKS                       R1 R1 K3 ["OffSale"]
        6 SETTABLEKS                       R1 R0 K0 ["status"]
        8 RETURN                           R0 1

PROTO_78:
        0 DUPTABLE                         R0 K2 [{[1] = }]
        1 RETURN                           R0 1

PROTO_79:
        0 DUPTABLE                         R0 K1 [{"name"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K2 ["AssetConfigName"]
        4 SETTABLEKS                       R1 R0 K0 ["name"]
        6 RETURN                           R0 1

PROTO_80:
        0 DUPTABLE                         R0 K1 [{"name"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEN                        R1 R2 1
        3 GETTABLEKS                       R1 R1 K2 ["Name"]
        5 SETTABLEKS                       R1 R0 K0 ["name"]
        7 RETURN                           R0 1

PROTO_81:
        0 DUPTABLE                         R0 K1 [{"description"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K2 ["AssetConfigDesc"]
        4 SETTABLEKS                       R1 R0 K0 ["description"]
        6 RETURN                           R0 1

PROTO_82:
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
      146 DUPCLOSURE                       R8 K24 [PROTO_77]
      147 CAPTURE                          UPVAL U0
      148 NAMECALL                         R6 R0 K25 ["setState"]
      150 CALL                             R6 2 0
      151 JUMP                             ; [+4]
      152 DUPCLOSURE                       R8 K26 [PROTO_78]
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

PROTO_83:
        0 DUPTABLE                         R0 K1 [{"isAssetTypeSelectionAllowed"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["isAssetTypeSelectionAllowed"]
        4 RETURN                           R0 1

PROTO_84:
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

PROTO_85:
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

PROTO_86:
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

PROTO_87:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tryPublish"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_88:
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

PROTO_89:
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
      299 GETIMPORT                        R42 K68 [Enum.AssetType.Animation]
      301 JUMPIFNOTEQ                      R23 R42 ; [+6]
      303 GETTABLEKS                       R42 R1 K69 ["animationSectionValid"]
      305 JUMPIFNOTEQKB                    R42 FALSE ; [+2]
      307 LOADB                            R41 0
      308 GETUPVAL                         R43 8
      309 GETTABLEKS                       R43 R43 K71 ["SCROLLBAR_PADDING"]
      311 SUBRK                            R42 K70 [-240] R43
      312 GETTABLEKS                       R44 R1 K28 ["assetTypeEnum"]
      314 GETIMPORT                        R45 K73 [Enum.AssetType.Audio]
      316 JUMPIFEQ                         R44 R45 ; [+2]
      318 LOADB                            R43 0 +1
      319 LOADB                            R43 1
      320 GETTABLEKS                       R45 R1 K28 ["assetTypeEnum"]
      322 GETIMPORT                        R46 K75 [Enum.AssetType.Video]
      324 JUMPIFEQ                         R45 R46 ; [+2]
      326 LOADB                            R44 0 +1
      327 LOADB                            R44 1
      328 GETTABLEKS                       R46 R1 K28 ["assetTypeEnum"]
      330 GETIMPORT                        R47 K77 [Enum.AssetType.Model]
      332 JUMPIFEQ                         R46 R47 ; [+2]
      334 LOADB                            R45 0 +1
      335 LOADB                            R45 1
      336 GETTABLEKS                       R47 R1 K28 ["assetTypeEnum"]
      338 GETIMPORT                        R48 K79 [Enum.AssetType.Plugin]
      340 JUMPIFEQ                         R47 R48 ; [+2]
      342 LOADB                            R46 0 +1
      343 LOADB                            R46 1
      344 LOADNIL                          R47
      345 LOADB                            R48 0
      346 GETTABLEKS                       R49 R1 K80 ["Localization"]
      348 LOADK                            R52 K81 ["General"]
      349 LOADK                            R53 K82 ["Proceed"]
      350 NAMECALL                         R50 R49 K83 ["getText"]
      352 CALL                             R50 3 1
      353 LOADK                            R53 K81 ["General"]
      354 LOADK                            R54 K84 ["GoBack"]
      355 NAMECALL                         R51 R49 K83 ["getText"]
      357 CALL                             R51 3 1
      358 LOADK                            R54 K85 ["AssetConfigSharing"]
      359 LOADK                            R55 K86 ["PublicConfirmationHeading"]
      360 NAMECALL                         R52 R49 K83 ["getText"]
      362 CALL                             R52 3 1
      363 LOADK                            R55 K85 ["AssetConfigSharing"]
      364 LOADK                            R56 K87 ["PublicConfirmationMessage"]
      365 NAMECALL                         R53 R49 K83 ["getText"]
      367 CALL                             R53 3 1
      368 LOADK                            R56 K85 ["AssetConfigSharing"]
      369 LOADK                            R57 K88 ["PublicConfirmationTitle"]
      370 NAMECALL                         R54 R49 K83 ["getText"]
      372 CALL                             R54 3 1
      373 GETTABLEKS                       R55 R2 K89 ["isConfirmationDialogEnabled"]
      375 GETTABLEKS                       R56 R2 K90 ["confirmationDialogKey"]
      377 LOADK                            R59 K91 ["AssetConfig"]
      378 LOADK                            R60 K92 ["PublishAssetDialogPublish"]
      379 NAMECALL                         R57 R49 K83 ["getText"]
      381 CALL                             R57 3 1
      382 LOADK                            R60 K81 ["General"]
      383 LOADK                            R61 K93 ["Cancel"]
      384 NAMECALL                         R58 R49 K83 ["getText"]
      386 CALL                             R58 3 1
      387 LOADK                            R61 K91 ["AssetConfig"]
      388 LOADK                            R62 K94 ["PublishAssetDialogDescription"]
      389 NAMECALL                         R59 R49 K83 ["getText"]
      391 CALL                             R59 3 1
      392 LOADK                            R62 K91 ["AssetConfig"]
      393 LOADK                            R63 K95 ["PublishAssetDialogHeading"]
      394 NAMECALL                         R60 R49 K83 ["getText"]
      396 CALL                             R60 3 1
      397 LOADK                            R63 K81 ["General"]
      398 LOADK                            R64 K96 ["RobloxStudio"]
      399 NAMECALL                         R61 R49 K83 ["getText"]
      401 CALL                             R61 3 1
      402 GETUPVAL                         R63 9
      403 CALL                             R63 0 1
      404 JUMPIFNOT                        R63 ; [+8]
      405 GETUPVAL                         R62 3
      406 GETTABLEKS                       R62 R62 K97 ["getPublishOnApprovalFee"]
      408 GETTABLEKS                       R63 R0 K98 ["getPublishInfo"]
      410 CALL                             R63 0 -1
      411 CALL                             R62 -1 1
      412 JUMP                             ; [+1]
      413 LOADN                            R62 0
      414 GETTABLEKS                       R63 R2 K99 ["isPublishAssetsDialogEnabled"]
      416 JUMPIF                           R43 ; [+3]
      417 GETUPVAL                         R64 10
      418 JUMPIFNOT                        R64 ; [+3]
      419 JUMPIFNOT                        R44 ; [+2]
      420 NOT                              R47 R5
      421 JUMP                             ; [+2]
      422 JUMPIFNOT                        R45 ; [+1]
      423 LOADB                            R47 1
      424 JUMPIF                           R43 ; [+3]
      425 GETUPVAL                         R64 10
      426 JUMPIFNOT                        R64 ; [+2]
      427 JUMPIFNOT                        R44 ; [+1]
      428 LOADB                            R48 1
      429 JUMPIF                           R43 ; [+3]
      430 GETUPVAL                         R64 10
      431 JUMPIFNOT                        R64 ; [+2]
      432 JUMPIFNOT                        R44 ; [+1]
      433 MOVE                             R11 R17
      434 GETUPVAL                         R64 3
      435 GETTABLEKS                       R64 R64 K63 ["isMakeupAsset"]
      437 MOVE                             R65 R23
      438 CALL                             R64 1 1
      439 MOVE                             R65 R64
      440 JUMPIFNOT                        R65 ; [+6]
      441 GETTABLEKS                       R66 R2 K64 ["selectedColor"]
      443 JUMPIFEQKNIL                     R66 ; [+2]
      445 LOADB                            R65 0 +1
      446 LOADB                            R65 1
      447 GETUPVAL                         R66 11
      448 GETTABLEKS                       R66 R66 K100 ["createElement"]
      450 LOADK                            R67 K101 ["Frame"]
      451 DUPTABLE                         R68 K106 [{["Size"], ["BackgroundTransparency"] = 0, ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      452 SETTABLEKS                       R4 R68 K3 ["Size"]
      454 GETTABLEKS                       R69 R3 K107 ["assetConfig"]
      456 GETTABLEKS                       R69 R69 K108 ["backgroundColor"]
      458 SETTABLEKS                       R69 R68 K104 ["BackgroundColor3"]
      460 DUPTABLE                         R69 K115 [{"UIListLayout", "AssetConfigMessageBox", "AvatarItemMessageBox", "AssetConfigMakeAssetPublicMessageBox", "MainPage", "Footer"}]
      461 GETUPVAL                         R70 11
      462 GETTABLEKS                       R70 R70 K100 ["createElement"]
      464 LOADK                            R71 K109 ["UIListLayout"]
      465 DUPTABLE                         R72 K121 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
      466 GETIMPORT                        R73 K123 [Enum.FillDirection.Vertical]
      468 SETTABLEKS                       R73 R72 K116 ["FillDirection"]
      470 GETIMPORT                        R73 K125 [Enum.HorizontalAlignment.Left]
      472 SETTABLEKS                       R73 R72 K117 ["HorizontalAlignment"]
      474 GETIMPORT                        R73 K127 [Enum.VerticalAlignment.Bottom]
      476 SETTABLEKS                       R73 R72 K118 ["VerticalAlignment"]
      478 GETIMPORT                        R73 K129 [Enum.SortOrder.LayoutOrder]
      480 SETTABLEKS                       R73 R72 K119 ["SortOrder"]
      482 GETIMPORT                        R73 K132 [UDim.new]
      484 LOADN                            R74 0
      485 LOADN                            R75 0
      486 CALL                             R73 2 1
      487 SETTABLEKS                       R73 R72 K120 ["Padding"]
      489 CALL                             R70 2 1
      490 SETTABLEKS                       R70 R69 K109 ["UIListLayout"]
      492 MOVE                             R70 R20
      493 JUMPIFNOT                        R70 ; [+9]
      494 GETUPVAL                         R70 11
      495 GETTABLEKS                       R70 R70 K100 ["createElement"]
      497 GETUPVAL                         R71 12
      498 GETTABLEKS                       R72 R0 K133 ["getMessageBoxProps"]
      500 MOVE                             R73 R19
      501 CALL                             R72 1 -1
      502 CALL                             R70 -1 1
      503 SETTABLEKS                       R70 R69 K110 ["AssetConfigMessageBox"]
      505 GETTABLEKS                       R70 R1 K62 ["isAvatarItemDialogFlowEnabled"]
      507 JUMPIFNOT                        R70 ; [+33]
      508 GETUPVAL                         R70 11
      509 GETTABLEKS                       R70 R70 K100 ["createElement"]
      511 GETUPVAL                         R72 13
      512 CALL                             R72 0 1
      513 JUMPIFNOT                        R72 ; [+2]
      514 GETUPVAL                         R71 14
      515 JUMP                             ; [+1]
      516 GETUPVAL                         R71 15
      517 DUPTABLE                         R72 K138 [{"OnUploadConfirmed", "UploadFee", "ItemName", "PublishingFee"}]
      518 NEWCLOSURE                       R73 P0
      519 CAPTURE                          VAL R0
      520 SETTABLEKS                       R73 R72 K134 ["OnUploadConfirmed"]
      522 GETTABLEKS                       R74 R1 K139 ["uploadFee"]
      524 ORK                              R73 R74 K7 [""]
      525 SETTABLEKS                       R73 R72 K135 ["UploadFee"]
      527 GETTABLEKS                       R74 R2 K8 ["name"]
      529 ORK                              R73 R74 K7 [""]
      530 SETTABLEKS                       R73 R72 K136 ["ItemName"]
      532 GETUPVAL                         R74 9
      533 CALL                             R74 0 1
      534 JUMPIFNOT                        R74 ; [+2]
      535 MOVE                             R73 R62
      536 JUMP                             ; [+1]
      537 LOADNIL                          R73
      538 SETTABLEKS                       R73 R72 K137 ["PublishingFee"]
      540 CALL                             R70 2 1
      541 SETTABLEKS                       R70 R69 K111 ["AvatarItemMessageBox"]
      543 JUMPIFNOT                        R63 ; [+27]
      544 GETUPVAL                         R70 11
      545 GETTABLEKS                       R70 R70 K100 ["createElement"]
      547 GETUPVAL                         R71 16
      548 DUPTABLE                         R72 K150 [{["AcceptText"], ["CancelText"], ["ConfirmationKey"] = , ["Description"], ["Enabled"], ["Heading"], ["OnAccepted"], ["OnCanceled"], ["Title"]}]
      549 SETTABLEKS                       R57 R72 K140 ["AcceptText"]
      551 SETTABLEKS                       R58 R72 K141 ["CancelText"]
      553 SETTABLEKS                       R59 R72 K144 ["Description"]
      555 SETTABLEKS                       R63 R72 K145 ["Enabled"]
      557 SETTABLEKS                       R60 R72 K146 ["Heading"]
      559 GETTABLEKS                       R73 R0 K151 ["onAssetPublishDialogAccepted"]
      561 SETTABLEKS                       R73 R72 K147 ["OnAccepted"]
      563 GETTABLEKS                       R73 R0 K152 ["onAssetPublishDialogCanceled"]
      565 SETTABLEKS                       R73 R72 K148 ["OnCanceled"]
      567 SETTABLEKS                       R61 R72 K149 ["Title"]
      569 CALL                             R70 2 1
      570 JUMP                             ; [+1]
      571 LOADNIL                          R70
      572 SETTABLEKS                       R70 R69 K112 ["AssetConfigMakeAssetPublicMessageBox"]
      574 GETUPVAL                         R70 11
      575 GETTABLEKS                       R70 R70 K100 ["createElement"]
      577 LOADK                            R71 K101 ["Frame"]
      578 DUPTABLE                         R72 K154 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      579 GETIMPORT                        R73 K156 [UDim2.new]
      581 LOADN                            R74 1
      582 LOADN                            R75 0
      583 LOADN                            R76 1
      584 LOADN                            R77 -62
      585 CALL                             R73 4 1
      586 SETTABLEKS                       R73 R72 K3 ["Size"]
      588 DUPTABLE                         R73 K166 [{"UIListLayout", "SharingConfirmationDialog", "Preview", "VerticalLine", "LoadingIndicatorWrapper", "PublishAsset", "Versions", "Sales", "OverrideAsset", "PackagePermissions"}]
      589 GETUPVAL                         R74 11
      590 GETTABLEKS                       R74 R74 K100 ["createElement"]
      592 LOADK                            R75 K109 ["UIListLayout"]
      593 DUPTABLE                         R76 K121 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
      594 GETIMPORT                        R77 K168 [Enum.FillDirection.Horizontal]
      596 SETTABLEKS                       R77 R76 K116 ["FillDirection"]
      598 GETIMPORT                        R77 K125 [Enum.HorizontalAlignment.Left]
      600 SETTABLEKS                       R77 R76 K117 ["HorizontalAlignment"]
      602 GETIMPORT                        R77 K170 [Enum.VerticalAlignment.Top]
      604 SETTABLEKS                       R77 R76 K118 ["VerticalAlignment"]
      606 GETIMPORT                        R77 K129 [Enum.SortOrder.LayoutOrder]
      608 SETTABLEKS                       R77 R76 K119 ["SortOrder"]
      610 GETIMPORT                        R77 K132 [UDim.new]
      612 LOADN                            R78 0
      613 LOADN                            R79 0
      614 CALL                             R77 2 1
      615 SETTABLEKS                       R77 R76 K120 ["Padding"]
      617 CALL                             R74 2 1
      618 SETTABLEKS                       R74 R73 K109 ["UIListLayout"]
      620 GETUPVAL                         R74 11
      621 GETTABLEKS                       R74 R74 K100 ["createElement"]
      623 GETUPVAL                         R75 16
      624 DUPTABLE                         R76 K171 [{"AcceptText", "CancelText", "ConfirmationKey", "Description", "Enabled", "Heading", "OnAccepted", "OnCanceled", "Title"}]
      625 SETTABLEKS                       R50 R76 K140 ["AcceptText"]
      627 SETTABLEKS                       R51 R76 K141 ["CancelText"]
      629 SETTABLEKS                       R56 R76 K142 ["ConfirmationKey"]
      631 SETTABLEKS                       R53 R76 K144 ["Description"]
      633 SETTABLEKS                       R55 R76 K145 ["Enabled"]
      635 SETTABLEKS                       R52 R76 K146 ["Heading"]
      637 GETTABLEKS                       R77 R0 K172 ["onDialogAccepted"]
      639 SETTABLEKS                       R77 R76 K147 ["OnAccepted"]
      641 GETTABLEKS                       R77 R0 K173 ["onDialogCanceled"]
      643 SETTABLEKS                       R77 R76 K148 ["OnCanceled"]
      645 SETTABLEKS                       R54 R76 K149 ["Title"]
      647 CALL                             R74 2 1
      648 SETTABLEKS                       R74 R73 K157 ["SharingConfirmationDialog"]
      650 GETUPVAL                         R74 11
      651 GETTABLEKS                       R74 R74 K100 ["createElement"]
      653 GETUPVAL                         R75 17
      654 DUPTABLE                         R76 K189 [{["TotalWidth"] = 240, ["TabItems"], ["CurrentTab"], ["PreviewType"], ["ScreenFlowType"], ["AssetStatus"], ["AssetId"], ["IconFile"], ["AssetTypeEnum"], ["AllowedBundleTypeSettings"], ["OnTabSelect"], ["ChooseThumbnail"], ["LayoutOrder"] = 1, ["assetTypeEnum"], ["selectedColor"], ["thumbnailCameraPreset"], ["animationTypeThumbnailUri"]}]
      655 SETTABLEKS                       R38 R76 K176 ["TabItems"]
      657 SETTABLEKS                       R6 R76 K177 ["CurrentTab"]
      659 SETTABLEKS                       R36 R76 K178 ["PreviewType"]
      661 SETTABLEKS                       R24 R76 K179 ["ScreenFlowType"]
      663 SETTABLEKS                       R16 R76 K180 ["AssetStatus"]
      665 SETTABLEKS                       R7 R76 K181 ["AssetId"]
      667 SETTABLEKS                       R21 R76 K182 ["IconFile"]
      669 SETTABLEKS                       R23 R76 K183 ["AssetTypeEnum"]
      671 SETTABLEKS                       R28 R76 K184 ["AllowedBundleTypeSettings"]
      673 GETTABLEKS                       R77 R0 K190 ["onTabSelect"]
      675 SETTABLEKS                       R77 R76 K185 ["OnTabSelect"]
      677 GETTABLEKS                       R77 R0 K191 ["chooseThumbnail"]
      679 SETTABLEKS                       R77 R76 K186 ["ChooseThumbnail"]
      681 SETTABLEKS                       R23 R76 K28 ["assetTypeEnum"]
      683 JUMPIFNOT                        R64 ; [+3]
      684 GETTABLEKS                       R77 R2 K64 ["selectedColor"]
      686 JUMP                             ; [+1]
      687 LOADNIL                          R77
      688 SETTABLEKS                       R77 R76 K64 ["selectedColor"]
      690 GETUPVAL                         R78 18
      691 CALL                             R78 0 1
      692 JUMPIFNOT                        R78 ; [+3]
      693 GETTABLEKS                       R77 R2 K187 ["thumbnailCameraPreset"]
      695 JUMP                             ; [+1]
      696 LOADNIL                          R77
      697 SETTABLEKS                       R77 R76 K187 ["thumbnailCameraPreset"]
      699 SETTABLEKS                       R37 R76 K188 ["animationTypeThumbnailUri"]
      701 CALL                             R74 2 1
      702 SETTABLEKS                       R74 R73 K158 ["Preview"]
      704 GETUPVAL                         R74 19
      705 GETTABLEKS                       R74 R74 K100 ["createElement"]
      707 GETUPVAL                         R75 20
      708 GETTABLEKS                       R75 R75 K192 ["Divider"]
      710 DUPTABLE                         R76 K195 [{["orientation"], ["LayoutOrder"] = 2}]
      711 GETUPVAL                         R77 20
      712 GETTABLEKS                       R77 R77 K196 ["Enums"]
      714 GETTABLEKS                       R77 R77 K197 ["DividerOrientation"]
      716 GETTABLEKS                       R77 R77 K122 ["Vertical"]
      718 SETTABLEKS                       R77 R76 K193 ["orientation"]
      720 CALL                             R74 2 1
      721 SETTABLEKS                       R74 R73 K159 ["VerticalLine"]
      723 MOVE                             R74 R40
      724 JUMPIFNOT                        R74 ; [+47]
      725 GETUPVAL                         R74 11
      726 GETTABLEKS                       R74 R74 K100 ["createElement"]
      728 GETUPVAL                         R75 21
      729 DUPTABLE                         R76 K199 [{["LayoutOrder"] = 3, ["Size"]}]
      730 GETIMPORT                        R77 K156 [UDim2.new]
      732 LOADN                            R78 1
      733 LOADN                            R79 -240
      734 LOADN                            R80 1
      735 LOADN                            R81 0
      736 CALL                             R77 4 1
      737 SETTABLEKS                       R77 R76 K3 ["Size"]
      739 DUPTABLE                         R77 K201 [{"LoadingIndicator"}]
      740 GETUPVAL                         R78 11
      741 GETTABLEKS                       R78 R78 K100 ["createElement"]
      743 GETUPVAL                         R79 22
      744 DUPTABLE                         R80 K204 [{"Size", "AnchorPoint", "Position"}]
      745 GETIMPORT                        R81 K156 [UDim2.new]
      747 LOADN                            R82 0
      748 LOADN                            R83 100
      749 LOADN                            R84 0
      750 LOADN                            R85 100
      751 CALL                             R81 4 1
      752 SETTABLEKS                       R81 R80 K3 ["Size"]
      754 GETIMPORT                        R81 K206 [Vector2.new]
      756 LOADK                            R82 K207 [0.5]
      757 LOADK                            R83 K207 [0.5]
      758 CALL                             R81 2 1
      759 SETTABLEKS                       R81 R80 K202 ["AnchorPoint"]
      761 GETIMPORT                        R81 K209 [UDim2.fromScale]
      763 LOADK                            R82 K207 [0.5]
      764 LOADK                            R83 K207 [0.5]
      765 CALL                             R81 2 1
      766 SETTABLEKS                       R81 R80 K203 ["Position"]
      768 CALL                             R78 2 1
      769 SETTABLEKS                       R78 R77 K200 ["LoadingIndicator"]
      771 CALL                             R74 3 1
      772 SETTABLEKS                       R74 R73 K160 ["LoadingIndicatorWrapper"]
      774 NOT                              R74 R40
      775 JUMPIFNOT                        R74 ; [+268]
      776 GETUPVAL                         R74 2
      777 MOVE                             R76 R6
      778 NAMECALL                         R74 R74 K210 ["isGeneral"]
      780 CALL                             R74 2 1
      781 JUMPIFNOT                        R74 ; [+262]
      782 GETUPVAL                         R74 11
      783 GETTABLEKS                       R74 R74 K100 ["createElement"]
      785 GETUPVAL                         R75 23
      786 NEWTABLE                         R76 128 0
      788 GETIMPORT                        R77 K156 [UDim2.new]
      790 LOADN                            R78 1
      791 LOADN                            R79 -240
      792 LOADN                            R80 1
      793 LOADN                            R81 0
      794 CALL                             R77 4 1
      795 SETTABLEKS                       R77 R76 K3 ["Size"]
      797 SETTABLEKS                       R47 R76 K211 ["allowSelectPrivate"]
      799 SETTABLEKS                       R7 R76 K6 ["assetId"]
      801 SETTABLEKS                       R8 R76 K8 ["name"]
      803 SETTABLEKS                       R9 R76 K9 ["description"]
      805 SETTABLEKS                       R10 R76 K13 ["owner"]
      807 SETTABLEKS                       R11 R76 K14 ["allowCopy"]
      809 SETTABLEKS                       R12 R76 K15 ["copyOn"]
      811 SETTABLEKS                       R13 R76 K16 ["allowComment"]
      813 SETTABLEKS                       R14 R76 K17 ["commentOn"]
      815 SETTABLEKS                       R15 R76 K18 ["deleteLocal"]
      817 SETTABLEKS                       R17 R76 K20 ["isAssetPublic"]
      819 SETTABLEKS                       R18 R76 K21 ["publishingRestriction"]
      821 SETTABLEKS                       R23 R76 K28 ["assetTypeEnum"]
      823 GETUPVAL                         R78 18
      824 CALL                             R78 0 1
      825 JUMPIFNOT                        R78 ; [+3]
      826 GETTABLEKS                       R77 R2 K187 ["thumbnailCameraPreset"]
      828 JUMP                             ; [+1]
      829 LOADNIL                          R77
      830 SETTABLEKS                       R77 R76 K187 ["thumbnailCameraPreset"]
      832 GETUPVAL                         R78 18
      833 CALL                             R78 0 1
      834 JUMPIFNOT                        R78 ; [+3]
      835 GETTABLEKS                       R77 R0 K212 ["onThumbnailCameraPresetSelected"]
      837 JUMP                             ; [+1]
      838 LOADNIL                          R77
      839 SETTABLEKS                       R77 R76 K212 ["onThumbnailCameraPresetSelected"]
      841 GETTABLEKS                       R77 R0 K213 ["onNameChange"]
      843 SETTABLEKS                       R77 R76 K213 ["onNameChange"]
      845 GETTABLEKS                       R77 R0 K214 ["onDescChange"]
      847 SETTABLEKS                       R77 R76 K214 ["onDescChange"]
      849 GETTABLEKS                       R77 R1 K215 ["groupId"]
      851 SETTABLEKS                       R77 R76 K216 ["preselectedGroupId"]
      853 GETTABLEKS                       R77 R0 K217 ["onAccessChange"]
      855 SETTABLEKS                       R77 R76 K218 ["onOwnerSelected"]
      857 GETTABLEKS                       R77 R0 K219 ["onSharingChanged"]
      859 SETTABLEKS                       R77 R76 K219 ["onSharingChanged"]
      861 GETTABLEKS                       R77 R0 K220 ["onAdditionalImagesChanged"]
      863 SETTABLEKS                       R77 R76 K220 ["onAdditionalImagesChanged"]
      865 GETTABLEKS                       R77 R0 K221 ["toggleCopy"]
      867 SETTABLEKS                       R77 R76 K221 ["toggleCopy"]
      869 GETTABLEKS                       R77 R0 K222 ["toggleComment"]
      871 SETTABLEKS                       R77 R76 K222 ["toggleComment"]
      873 GETTABLEKS                       R77 R0 K223 ["toggleDeleteLocal"]
      875 SETTABLEKS                       R77 R76 K223 ["toggleDeleteLocal"]
      877 GETTABLEKS                       R77 R0 K224 ["onAnimationSelectionChanged"]
      879 SETTABLEKS                       R77 R76 K224 ["onAnimationSelectionChanged"]
      881 GETTABLEKS                       R77 R0 K225 ["onanimationSectionValidityChanged"]
      883 SETTABLEKS                       R77 R76 K225 ["onanimationSectionValidityChanged"]
      885 GETTABLEKS                       R77 R2 K226 ["dataSharingEnabled"]
      887 SETTABLEKS                       R77 R76 K226 ["dataSharingEnabled"]
      889 GETTABLEKS                       R77 R2 K227 ["dataSharingToggled"]
      891 SETTABLEKS                       R77 R76 K227 ["dataSharingToggled"]
      893 GETTABLEKS                       R77 R0 K228 ["onDataConsentToggleClick"]
      895 SETTABLEKS                       R77 R76 K228 ["onDataConsentToggleClick"]
      897 GETUPVAL                         R78 13
      898 CALL                             R78 0 1
      899 JUMPIFNOT                        R78 ; [+3]
      900 GETTABLEKS                       R77 R0 K229 ["checkAvatarItemDependencies"]
      902 JUMP                             ; [+1]
      903 LOADNIL                          R77
      904 SETTABLEKS                       R77 R76 K230 ["onAvatarItemCategorySelected"]
      906 GETTABLEKS                       R77 R0 K231 ["canOfferPublishOnApproval"]
      908 CALL                             R77 0 1
      909 SETTABLEKS                       R77 R76 K232 ["publishOnApprovalEnabled"]
      911 GETTABLEKS                       R77 R1 K233 ["hasPublishingPreferences"]
      913 SETTABLEKS                       R77 R76 K233 ["hasPublishingPreferences"]
      915 GETTABLEKS                       R77 R1 K234 ["hasPublishingFeePreview"]
      917 SETTABLEKS                       R77 R76 K234 ["hasPublishingFeePreview"]
      919 GETTABLEKS                       R77 R1 K235 ["publishingFeePreview"]
      921 SETTABLEKS                       R77 R76 K235 ["publishingFeePreview"]
      923 GETTABLEKS                       R77 R2 K236 ["publishOnApprovalToggled"]
      925 SETTABLEKS                       R77 R76 K236 ["publishOnApprovalToggled"]
      927 GETTABLEKS                       R77 R0 K237 ["onPublishToMarketplaceToggleClick"]
      929 SETTABLEKS                       R77 R76 K237 ["onPublishToMarketplaceToggleClick"]
      931 GETTABLEKS                       R77 R1 K238 ["specialAttributes"]
      933 SETTABLEKS                       R77 R76 K238 ["specialAttributes"]
      935 GETTABLEKS                       R77 R1 K239 ["hasMetadataPermission"]
      937 SETTABLEKS                       R77 R76 K239 ["hasMetadataPermission"]
      939 SETTABLEKS                       R31 R76 K240 ["displayOwnership"]
      941 SETTABLEKS                       R32 R76 K241 ["displayCopy"]
      943 SETTABLEKS                       R34 R76 K242 ["displayComment"]
      945 SETTABLEKS                       R35 R76 K243 ["displayAssetType"]
      947 SETTABLEKS                       R48 R76 K244 ["displaySharing"]
      949 SETTABLEKS                       R33 R76 K245 ["displayAssetTypeSelection"]
      951 SETTABLEKS                       R39 R76 K246 ["hideCreatorStoreConfiguration"]
      953 JUMPIFNOT                        R46 ; [+2]
      954 MOVE                             R77 R26
      955 JUMP                             ; [+1]
      956 LOADNIL                          R77
      957 SETTABLEKS                       R77 R76 K30 ["allowedAssetTypesForRelease"]
      959 SETTABLEKS                       R27 R76 K31 ["allowedAssetTypesForFree"]
      961 JUMPIFNOT                        R46 ; [+2]
      962 MOVE                             R77 R16
      963 JUMP                             ; [+1]
      964 LOADNIL                          R77
      965 SETTABLEKS                       R77 R76 K247 ["newAssetStatus"]
      967 JUMPIFNOT                        R46 ; [+2]
      968 MOVE                             R77 R29
      969 JUMP                             ; [+1]
      970 LOADNIL                          R77
      971 SETTABLEKS                       R77 R76 K248 ["currentAssetStatus"]
      973 JUMPIFNOT                        R46 ; [+3]
      974 GETTABLEKS                       R77 R0 K249 ["onStatusChange"]
      976 JUMP                             ; [+1]
      977 LOADNIL                          R77
      978 SETTABLEKS                       R77 R76 K249 ["onStatusChange"]
      980 JUMPIFNOT                        R46 ; [+3]
      981 GETTABLEKS                       R77 R0 K250 ["onPriceChange"]
      983 JUMP                             ; [+1]
      984 LOADNIL                          R77
      985 SETTABLEKS                       R77 R76 K250 ["onPriceChange"]
      987 JUMPIFNOT                        R46 ; [+2]
      988 MOVE                             R77 R30
      989 JUMP                             ; [+1]
      990 LOADNIL                          R77
      991 SETTABLEKS                       R77 R76 K35 ["price"]
      993 LOADNIL                          R77
      994 SETTABLEKS                       R77 R76 K251 ["minPrice"]
      996 LOADNIL                          R77
      997 SETTABLEKS                       R77 R76 K252 ["maxPrice"]
      999 LOADNIL                          R77
     1000 SETTABLEKS                       R77 R76 K253 ["feeRate"]
     1002 LOADNIL                          R77
     1003 SETTABLEKS                       R77 R76 K254 ["isPriceValid"]
     1005 LOADN                            R77 3
     1006 SETTABLEKS                       R77 R76 K128 ["LayoutOrder"]
     1008 GETTABLEKS                       R77 R1 K47 ["instances"]
     1010 SETTABLEKS                       R77 R76 K47 ["instances"]
     1012 SETTABLEKS                       R64 R76 K255 ["showColorPicker"]
     1014 JUMPIFNOT                        R64 ; [+3]
     1015 GETTABLEKS                       R77 R2 K256 ["showColorPickerRequiredError"]
     1017 JUMP                             ; [+1]
     1018 LOADNIL                          R77
     1019 SETTABLEKS                       R77 R76 K256 ["showColorPickerRequiredError"]
     1021 GETTABLEKS                       R77 R2 K257 ["showNameRequiredError"]
     1023 SETTABLEKS                       R77 R76 K257 ["showNameRequiredError"]
     1025 GETTABLEKS                       R77 R2 K258 ["showDescriptionRequiredError"]
     1027 SETTABLEKS                       R77 R76 K258 ["showDescriptionRequiredError"]
     1029 JUMPIFNOT                        R64 ; [+3]
     1030 GETTABLEKS                       R77 R2 K64 ["selectedColor"]
     1032 JUMP                             ; [+1]
     1033 LOADNIL                          R77
     1034 SETTABLEKS                       R77 R76 K64 ["selectedColor"]
     1036 JUMPIFNOT                        R64 ; [+3]
     1037 GETTABLEKS                       R77 R0 K259 ["onSelectedColorChange"]
     1039 JUMP                             ; [+1]
     1040 LOADNIL                          R77
     1041 SETTABLEKS                       R77 R76 K260 ["setSelectedColor"]
     1043 CALL                             R74 2 1
     1044 SETTABLEKS                       R74 R73 K161 ["PublishAsset"]
     1046 GETUPVAL                         R74 2
     1047 MOVE                             R76 R6
     1048 NAMECALL                         R74 R74 K261 ["isVersions"]
     1050 CALL                             R74 2 1
     1051 JUMPIFNOT                        R74 ; [+77]
     1052 GETUPVAL                         R74 11
     1053 GETTABLEKS                       R74 R74 K100 ["createElement"]
     1055 GETUPVAL                         R75 24
     1056 DUPTABLE                         R76 K275 [{["Size"], ["assetId"], ["assetTypeEnum"], ["LayoutOrder"] = 3, ["currentItem"], ["rootItems"], ["openInputKey"], ["previousInput"], ["pageIndex"], ["pageRootItems"], ["versionHistory"], ["onDescClicked"], ["closeInput"], ["setVersionError"], ["setPreviousInput"], ["onPageChange"], ["setStates"]}]
     1057 GETIMPORT                        R77 K156 [UDim2.new]
     1059 LOADN                            R78 1
     1060 LOADN                            R79 -240
     1061 LOADN                            R80 1
     1062 LOADN                            R81 -20
     1063 CALL                             R77 4 1
     1064 SETTABLEKS                       R77 R76 K3 ["Size"]
     1066 SETTABLEKS                       R7 R76 K6 ["assetId"]
     1068 SETTABLEKS                       R23 R76 K28 ["assetTypeEnum"]
     1070 GETTABLEKS                       R77 R2 K276 ["versionsCurrentItem"]
     1072 SETTABLEKS                       R77 R76 K262 ["currentItem"]
     1074 GETTABLEKS                       R77 R2 K277 ["versionsRootItems"]
     1076 SETTABLEKS                       R77 R76 K263 ["rootItems"]
     1078 GETTABLEKS                       R77 R2 K278 ["versionsOpenInputKey"]
     1080 SETTABLEKS                       R77 R76 K264 ["openInputKey"]
     1082 GETTABLEKS                       R77 R2 K279 ["versionsPreviousInput"]
     1084 SETTABLEKS                       R77 R76 K265 ["previousInput"]
     1086 GETTABLEKS                       R77 R2 K280 ["versionsPageIndex"]
     1088 SETTABLEKS                       R77 R76 K266 ["pageIndex"]
     1090 GETTABLEKS                       R77 R2 K281 ["versionsPageRootItems"]
     1092 SETTABLEKS                       R77 R76 K267 ["pageRootItems"]
     1094 GETUPVAL                         R78 25
     1095 CALL                             R78 0 1
     1096 JUMPIFNOT                        R78 ; [+3]
     1097 GETTABLEKS                       R77 R1 K282 ["versionHistoryWithDescriptions"]
     1099 JUMP                             ; [+2]
     1100 GETTABLEKS                       R77 R1 K268 ["versionHistory"]
     1102 SETTABLEKS                       R77 R76 K268 ["versionHistory"]
     1104 GETTABLEKS                       R77 R0 K283 ["versionsOnDescClicked"]
     1106 SETTABLEKS                       R77 R76 K269 ["onDescClicked"]
     1108 GETTABLEKS                       R77 R0 K284 ["versionsCloseInput"]
     1110 SETTABLEKS                       R77 R76 K270 ["closeInput"]
     1112 GETTABLEKS                       R77 R0 K271 ["setVersionError"]
     1114 SETTABLEKS                       R77 R76 K271 ["setVersionError"]
     1116 GETTABLEKS                       R77 R0 K285 ["versionsSetPreviousInput"]
     1118 SETTABLEKS                       R77 R76 K272 ["setPreviousInput"]
     1120 GETTABLEKS                       R77 R0 K286 ["versionsOnPageChange"]
     1122 SETTABLEKS                       R77 R76 K273 ["onPageChange"]
     1124 GETTABLEKS                       R77 R0 K287 ["versionsSetStates"]
     1126 SETTABLEKS                       R77 R76 K274 ["setStates"]
     1128 CALL                             R74 2 1
     1129 SETTABLEKS                       R74 R73 K162 ["Versions"]
     1131 GETUPVAL                         R75 2
     1132 MOVE                             R77 R6
     1133 NAMECALL                         R75 R75 K288 ["isSales"]
     1135 CALL                             R75 2 1
     1136 JUMPIFNOT                        R75 ; [+18]
     1137 GETUPVAL                         R74 11
     1138 GETTABLEKS                       R74 R74 K100 ["createElement"]
     1140 GETUPVAL                         R75 26
     1141 DUPTABLE                         R76 K291 [{["size"], ["assetId"], ["layoutOrder"] = 3}]
     1142 GETIMPORT                        R77 K156 [UDim2.new]
     1144 LOADN                            R78 1
     1145 LOADN                            R79 -240
     1146 LOADN                            R80 1
     1147 LOADN                            R81 0
     1148 CALL                             R77 4 1
     1149 SETTABLEKS                       R77 R76 K289 ["size"]
     1151 SETTABLEKS                       R7 R76 K6 ["assetId"]
     1153 CALL                             R74 2 1
     1154 JUMP                             ; [+1]
     1155 LOADNIL                          R74
     1156 SETTABLEKS                       R74 R73 K163 ["Sales"]
     1158 GETUPVAL                         R74 2
     1159 MOVE                             R76 R6
     1160 NAMECALL                         R74 R74 K292 ["isOverride"]
     1162 CALL                             R74 2 1
     1163 JUMPIFNOT                        R74 ; [+56]
     1164 GETUPVAL                         R75 27
     1165 CALL                             R75 0 1
     1166 JUMPIFNOT                        R75 ; [+28]
     1167 GETUPVAL                         R75 3
     1168 GETTABLEKS                       R75 R75 K293 ["isAvatarItemUpdateSupported"]
     1170 MOVE                             R76 R23
     1171 CALL                             R75 1 1
     1172 JUMPIFNOT                        R75 ; [+22]
     1173 GETUPVAL                         R74 19
     1174 GETTABLEKS                       R74 R74 K100 ["createElement"]
     1176 GETUPVAL                         R75 28
     1177 DUPTABLE                         R76 K295 [{["Size"], ["assetTypeEnum"], ["onOverrideAssetSelected"], ["LayoutOrder"] = 3}]
     1178 GETIMPORT                        R77 K156 [UDim2.new]
     1180 LOADN                            R78 1
     1181 LOADN                            R79 -240
     1182 LOADN                            R80 1
     1183 LOADN                            R81 0
     1184 CALL                             R77 4 1
     1185 SETTABLEKS                       R77 R76 K3 ["Size"]
     1187 SETTABLEKS                       R23 R76 K28 ["assetTypeEnum"]
     1189 GETTABLEKS                       R77 R0 K294 ["onOverrideAssetSelected"]
     1191 SETTABLEKS                       R77 R76 K294 ["onOverrideAssetSelected"]
     1193 CALL                             R74 2 1
     1194 JUMP                             ; [+25]
     1195 GETUPVAL                         R74 11
     1196 GETTABLEKS                       R74 R74 K100 ["createElement"]
     1198 GETUPVAL                         R75 29
     1199 DUPTABLE                         R76 K296 [{["Size"], ["assetTypeEnum"], ["instances"], ["onOverrideAssetSelected"], ["LayoutOrder"] = 3}]
     1200 GETIMPORT                        R77 K156 [UDim2.new]
     1202 LOADN                            R78 1
     1203 LOADN                            R79 -240
     1204 LOADN                            R80 1
     1205 LOADN                            R81 0
     1206 CALL                             R77 4 1
     1207 SETTABLEKS                       R77 R76 K3 ["Size"]
     1209 SETTABLEKS                       R23 R76 K28 ["assetTypeEnum"]
     1211 GETTABLEKS                       R77 R1 K47 ["instances"]
     1213 SETTABLEKS                       R77 R76 K47 ["instances"]
     1215 GETTABLEKS                       R77 R0 K294 ["onOverrideAssetSelected"]
     1217 SETTABLEKS                       R77 R76 K294 ["onOverrideAssetSelected"]
     1219 CALL                             R74 2 1
     1220 SETTABLEKS                       R74 R73 K164 ["OverrideAsset"]
     1222 GETUPVAL                         R74 2
     1223 MOVE                             R76 R6
     1224 NAMECALL                         R74 R74 K297 ["isPermissions"]
     1226 CALL                             R74 2 1
     1227 JUMPIFNOT                        R74 ; [+30]
     1228 GETUPVAL                         R74 11
     1229 GETTABLEKS                       R74 R74 K100 ["createElement"]
     1231 GETUPVAL                         R75 30
     1232 GETTABLEKS                       R75 R75 K298 ["AsyncCache"]
     1234 NEWTABLE                         R76 0 0
     1236 NEWTABLE                         R77 0 1
     1238 GETUPVAL                         R78 11
     1239 GETTABLEKS                       R78 R78 K100 ["createElement"]
     1241 GETUPVAL                         R79 31
     1242 DUPTABLE                         R80 K299 [{["Size"], ["AssetId"], ["LayoutOrder"] = 3}]
     1243 GETIMPORT                        R81 K156 [UDim2.new]
     1245 LOADN                            R82 1
     1246 MOVE                             R83 R42
     1247 LOADN                            R84 1
     1248 LOADN                            R85 0
     1249 CALL                             R81 4 1
     1250 SETTABLEKS                       R81 R80 K3 ["Size"]
     1252 SETTABLEKS                       R7 R80 K181 ["AssetId"]
     1254 CALL                             R78 2 -1
     1255 SETLIST                          R77 R78 -1 [1]
     1257 CALL                             R74 3 1
     1258 SETTABLEKS                       R74 R73 K165 ["PackagePermissions"]
     1260 CALL                             R70 3 1
     1261 SETTABLEKS                       R70 R69 K113 ["MainPage"]
     1263 GETUPVAL                         R70 11
     1264 GETTABLEKS                       R70 R70 K100 ["createElement"]
     1266 GETUPVAL                         R71 32
     1267 DUPTABLE                         R72 K305 [{["AssetId"], ["CanSave"], ["publishOnApprovalFee"], ["LayoutOrder"] = 2, ["Size"], ["TryCancel"], ["TryPublish"], ["OnPublishButtonHover"]}]
     1268 GETTABLEKS                       R73 R2 K306 ["overrideAssetId"]
     1270 SETTABLEKS                       R73 R72 K181 ["AssetId"]
     1272 SETTABLEKS                       R41 R72 K300 ["CanSave"]
     1274 GETUPVAL                         R74 9
     1275 CALL                             R74 0 1
     1276 JUMPIFNOT                        R74 ; [+2]
     1277 MOVE                             R73 R62
     1278 JUMP                             ; [+1]
     1279 LOADNIL                          R73
     1280 SETTABLEKS                       R73 R72 K301 ["publishOnApprovalFee"]
     1282 GETIMPORT                        R73 K156 [UDim2.new]
     1284 LOADN                            R74 1
     1285 LOADN                            R75 0
     1286 LOADN                            R76 0
     1287 LOADN                            R77 62
     1288 CALL                             R73 4 1
     1289 SETTABLEKS                       R73 R72 K3 ["Size"]
     1291 GETTABLEKS                       R73 R0 K307 ["tryCancelWithYield"]
     1293 SETTABLEKS                       R73 R72 K302 ["TryCancel"]
     1295 GETTABLEKS                       R73 R0 K308 ["tryPublishWithConfirmDialog"]
     1297 SETTABLEKS                       R73 R72 K303 ["TryPublish"]
     1299 JUMPIF                           R41 ; [+8]
     1300 NEWCLOSURE                       R73 P1
     1301 CAPTURE                          VAL R0
     1302 CAPTURE                          VAL R65
     1303 CAPTURE                          VAL R8
     1304 CAPTURE                          VAL R9
     1305 CAPTURE                          UPVAL U3
     1306 CAPTURE                          VAL R23
     1307 JUMP                             ; [+1]
     1308 LOADNIL                          R73
     1309 SETTABLEKS                       R73 R72 K304 ["OnPublishButtonHover"]
     1311 CALL                             R70 2 1
     1312 SETTABLEKS                       R70 R69 K114 ["Footer"]
     1314 CALL                             R66 3 -1
     1315 RETURN                           R66 -1

PROTO_90:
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
      275 RETURN                           R15 1

PROTO_91:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_92:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_93:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_94:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 0
        8 RETURN                           R0 0

PROTO_95:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["None"]
        5 CALL                             R1 1 -1
        6 CALL                             R0 -1 0
        7 RETURN                           R0 0

PROTO_96:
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

PROTO_97:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 0
        8 RETURN                           R0 0

PROTO_98:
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

PROTO_99:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_100:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_101:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADB                            R2 0
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 0
        5 RETURN                           R0 0

PROTO_102:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_103:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADB                            R2 0
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 0
        5 RETURN                           R0 0

PROTO_104:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 0
        8 RETURN                           R0 0

PROTO_105:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_106:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_107:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_108:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 LOADNIL                          R8
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 0
        8 RETURN                           R0 0

PROTO_109:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_110:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_111:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_112:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_113:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_114:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_115:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_116:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_117:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 -1
        8 RETURN                           R4 -1

PROTO_118:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_119:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_120:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_121:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_122:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_123:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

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
      232 GETTABLEKS                       R43 R2 K53 ["PublishUtil"]
      234 CALL                             R42 1 1
      235 GETIMPORT                        R43 K15 [require]
      237 GETTABLEKS                       R44 R2 K54 ["getAllowedAssetTypeEnums"]
      239 CALL                             R43 1 1
      240 GETIMPORT                        R44 K15 [require]
      242 GETTABLEKS                       R45 R2 K55 ["FiatUtil"]
      244 CALL                             R44 1 1
      245 GETIMPORT                        R45 K15 [require]
      247 GETTABLEKS                       R46 R2 K56 ["MetadataType"]
      249 CALL                             R45 1 1
      250 GETIMPORT                        R46 K15 [require]
      252 GETTABLEKS                       R47 R11 K57 ["Framework"]
      254 CALL                             R46 1 1
      255 GETTABLEKS                       R47 R46 K8 ["Util"]
      257 GETTABLEKS                       R47 R47 K58 ["deepCopy"]
      259 GETTABLEKS                       R48 R46 K8 ["Util"]
      261 GETTABLEKS                       R48 R48 K59 ["deepEqual"]
      263 GETTABLEKS                       R49 R46 K60 ["Dash"]
      265 GETTABLEKS                       R50 R49 K61 ["slice"]
      267 GETIMPORT                        R51 K15 [require]
      269 GETTABLEKS                       R52 R1 K7 ["Src"]
      271 GETTABLEKS                       R52 R52 K62 ["Networking"]
      273 GETTABLEKS                       R52 R52 K63 ["Requests"]
      275 GETTABLEKS                       R52 R52 K64 ["MakeChangeRequest"]
      277 CALL                             R51 1 1
      278 GETTABLEKS                       R52 R1 K7 ["Src"]
      280 GETTABLEKS                       R52 R52 K65 ["Types"]
      282 GETIMPORT                        R53 K15 [require]
      284 GETTABLEKS                       R54 R52 K66 ["AssetMediaTypes"]
      286 CALL                             R53 1 1
      287 GETIMPORT                        R54 K15 [require]
      289 GETTABLEKS                       R55 R52 K67 ["AssetSubTypes"]
      291 CALL                             R54 1 1
      292 GETIMPORT                        R55 K15 [require]
      294 GETTABLEKS                       R56 R52 K68 ["ConfigTypes"]
      296 CALL                             R55 1 1
      297 GETTABLEKS                       R56 R1 K7 ["Src"]
      299 GETTABLEKS                       R56 R56 K62 ["Networking"]
      301 GETTABLEKS                       R56 R56 K63 ["Requests"]
      303 GETIMPORT                        R57 K15 [require]
      305 GETTABLEKS                       R58 R56 K69 ["GetAssetDetailsRequest"]
      307 CALL                             R57 1 1
      308 GETIMPORT                        R58 K15 [require]
      310 GETTABLEKS                       R59 R56 K70 ["PostRevertVersionRequest"]
      312 CALL                             R58 1 1
      313 GETIMPORT                        R59 K15 [require]
      315 GETTABLEKS                       R60 R56 K71 ["PostRollbackVersionOpenCloudRequest"]
      317 CALL                             R59 1 1
      318 GETIMPORT                        R60 K15 [require]
      320 GETTABLEKS                       R61 R56 K72 ["PostVersionDescriptionRequest"]
      322 CALL                             R60 1 1
      323 GETIMPORT                        R61 K15 [require]
      325 GETTABLEKS                       R62 R56 K73 ["GetIsVerifiedCreatorRequest"]
      327 CALL                             R61 1 1
      328 GETIMPORT                        R62 K15 [require]
      330 GETTABLEKS                       R63 R56 K74 ["PostPackageMetadataRequest"]
      332 CALL                             R62 1 1
      333 GETIMPORT                        R63 K15 [require]
      335 GETTABLEKS                       R64 R56 K75 ["GetPackageCollaboratorsRequest"]
      337 CALL                             R63 1 1
      338 GETIMPORT                        R64 K15 [require]
      340 GETTABLEKS                       R65 R56 K76 ["PutPackagePermissionsRequest"]
      342 CALL                             R64 1 1
      343 GETIMPORT                        R65 K15 [require]
      345 GETTABLEKS                       R66 R56 K77 ["PostAssetCheckPermissions"]
      347 CALL                             R65 1 1
      348 GETIMPORT                        R66 K15 [require]
      350 GETTABLEKS                       R67 R56 K78 ["GetMarketplaceInfoRequest"]
      352 CALL                             R66 1 1
      353 GETIMPORT                        R67 K15 [require]
      355 GETTABLEKS                       R68 R56 K79 ["GetPublishingPreferencesRequest"]
      357 CALL                             R67 1 1
      358 GETIMPORT                        R68 K15 [require]
      360 GETTABLEKS                       R69 R56 K80 ["GetPublishingFeePreviewRequest"]
      362 CALL                             R68 1 1
      363 GETIMPORT                        R69 K15 [require]
      365 GETTABLEKS                       R70 R56 K81 ["PatchMakeAssetPublicRequest"]
      367 CALL                             R69 1 1
      368 GETIMPORT                        R70 K15 [require]
      370 GETTABLEKS                       R71 R56 K82 ["GetAssetPermissionsRequest"]
      372 CALL                             R70 1 1
      373 GETIMPORT                        R71 K15 [require]
      375 GETTABLEKS                       R72 R56 K83 ["GetPublishingRequirementsRequest"]
      377 CALL                             R71 1 1
      378 GETIMPORT                        R72 K15 [require]
      380 GETTABLEKS                       R73 R56 K84 ["GetAssetMediaMetadataArrayRequest"]
      382 CALL                             R72 1 1
      383 GETIMPORT                        R73 K15 [require]
      385 GETTABLEKS                       R74 R56 K85 ["GetVersionHistoryRequest"]
      387 CALL                             R73 1 1
      388 GETIMPORT                        R74 K15 [require]
      390 GETTABLEKS                       R75 R56 K86 ["GetFiatProductRequest"]
      392 CALL                             R74 1 1
      393 GETIMPORT                        R75 K15 [require]
      395 GETTABLEKS                       R76 R56 K87 ["GetSellerStatusRequest"]
      397 CALL                             R75 1 1
      398 GETIMPORT                        R76 K15 [require]
      400 GETTABLEKS                       R77 R56 K88 ["GetDefaultBundleDataSharingRequest"]
      402 CALL                             R76 1 1
      403 GETIMPORT                        R77 K15 [require]
      405 GETTABLEKS                       R78 R1 K7 ["Src"]
      407 GETTABLEKS                       R78 R78 K89 ["Actions"]
      409 GETTABLEKS                       R78 R78 K90 ["ClearChange"]
      411 CALL                             R77 1 1
      412 GETIMPORT                        R78 K15 [require]
      414 GETTABLEKS                       R79 R1 K7 ["Src"]
      416 GETTABLEKS                       R79 R79 K89 ["Actions"]
      418 GETTABLEKS                       R79 R79 K91 ["SetAssetConfigTab"]
      420 CALL                             R78 1 1
      421 GETIMPORT                        R79 K15 [require]
      423 GETTABLEKS                       R80 R1 K7 ["Src"]
      425 GETTABLEKS                       R80 R80 K89 ["Actions"]
      427 GETTABLEKS                       R80 R80 K92 ["UpdateAssetConfigStore"]
      429 CALL                             R79 1 1
      430 GETIMPORT                        R80 K15 [require]
      432 GETTABLEKS                       R81 R1 K7 ["Src"]
      434 GETTABLEKS                       R81 R81 K89 ["Actions"]
      436 GETTABLEKS                       R81 R81 K93 ["PublishingPreferencesReceived"]
      438 CALL                             R80 1 1
      439 GETIMPORT                        R81 K15 [require]
      441 GETTABLEKS                       R82 R1 K7 ["Src"]
      443 GETTABLEKS                       R82 R82 K89 ["Actions"]
      445 GETTABLEKS                       R82 R82 K94 ["PublishingFeePreviewReceived"]
      447 CALL                             R81 1 1
      448 GETIMPORT                        R82 K15 [require]
      450 GETTABLEKS                       R83 R1 K7 ["Src"]
      452 GETTABLEKS                       R83 R83 K89 ["Actions"]
      454 GETTABLEKS                       R83 R83 K95 ["SetDescendantPermissions"]
      456 CALL                             R82 1 1
      457 GETIMPORT                        R83 K15 [require]
      459 GETTABLEKS                       R84 R1 K7 ["Src"]
      461 GETTABLEKS                       R84 R84 K89 ["Actions"]
      463 GETTABLEKS                       R84 R84 K96 ["UploadResult"]
      465 CALL                             R83 1 1
      466 GETIMPORT                        R84 K15 [require]
      468 GETTABLEKS                       R85 R1 K7 ["Src"]
      470 GETTABLEKS                       R85 R85 K89 ["Actions"]
      472 GETTABLEKS                       R85 R85 K97 ["ValidateAnimationResult"]
      474 CALL                             R84 1 1
      475 GETIMPORT                        R85 K15 [require]
      477 GETTABLEKS                       R86 R1 K7 ["Src"]
      479 GETTABLEKS                       R86 R86 K98 ["Thunks"]
      481 GETTABLEKS                       R86 R86 K99 ["GetGroupMetadata"]
      483 CALL                             R85 1 1
      484 GETIMPORT                        R86 K15 [require]
      486 GETTABLEKS                       R87 R1 K7 ["Src"]
      488 GETTABLEKS                       R87 R87 K98 ["Thunks"]
      490 GETTABLEKS                       R87 R87 K100 ["GetGroupRoleInfo"]
      492 CALL                             R86 1 1
      493 GETIMPORT                        R87 K15 [require]
      495 GETTABLEKS                       R88 R1 K7 ["Src"]
      497 GETTABLEKS                       R88 R88 K98 ["Thunks"]
      499 GETTABLEKS                       R88 R88 K101 ["GetUsername"]
      501 CALL                             R87 1 1
      502 GETIMPORT                        R88 K15 [require]
      504 GETTABLEKS                       R89 R1 K7 ["Src"]
      506 GETTABLEKS                       R89 R89 K62 ["Networking"]
      508 GETTABLEKS                       R89 R89 K63 ["Requests"]
      510 GETTABLEKS                       R89 R89 K102 ["GetExperienceNameRequest"]
      512 CALL                             R88 1 1
      513 GETIMPORT                        R89 K15 [require]
      515 GETTABLEKS                       R90 R1 K7 ["Src"]
      517 GETTABLEKS                       R90 R90 K98 ["Thunks"]
      519 GETTABLEKS                       R90 R90 K103 ["CheckAvatarAssetPrivacy"]
      521 CALL                             R89 1 1
      522 GETIMPORT                        R90 K15 [require]
      524 GETTABLEKS                       R91 R1 K7 ["Src"]
      526 GETTABLEKS                       R91 R91 K98 ["Thunks"]
      528 GETTABLEKS                       R91 R91 K104 ["CheckAvatarItemDependencies"]
      530 CALL                             R90 1 1
      531 GETIMPORT                        R91 K15 [require]
      533 GETTABLEKS                       R92 R1 K7 ["Src"]
      535 GETTABLEKS                       R92 R92 K8 ["Util"]
      537 GETTABLEKS                       R92 R92 K105 ["Publishing"]
      539 GETTABLEKS                       R92 R92 K106 ["getAssetAccessController"]
      541 CALL                             R91 1 1
      542 GETIMPORT                        R92 K15 [require]
      544 GETTABLEKS                       R93 R1 K7 ["Src"]
      546 GETTABLEKS                       R93 R93 K98 ["Thunks"]
      548 GETTABLEKS                       R93 R93 K29 ["AssetConfiguration"]
      550 GETTABLEKS                       R93 R93 K107 ["DownloadFlowRequest"]
      552 CALL                             R92 1 1
      553 GETIMPORT                        R93 K15 [require]
      555 GETTABLEKS                       R94 R1 K7 ["Src"]
      557 GETTABLEKS                       R94 R94 K98 ["Thunks"]
      559 GETTABLEKS                       R94 R94 K29 ["AssetConfiguration"]
      561 GETTABLEKS                       R94 R94 K108 ["EditFlowRequest"]
      563 CALL                             R93 1 1
      564 GETIMPORT                        R94 K15 [require]
      566 GETTABLEKS                       R95 R1 K7 ["Src"]
      568 GETTABLEKS                       R95 R95 K98 ["Thunks"]
      570 GETTABLEKS                       R95 R95 K29 ["AssetConfiguration"]
      572 GETTABLEKS                       R95 R95 K109 ["UploadFlowRequest"]
      574 CALL                             R94 1 1
      575 GETIMPORT                        R95 K15 [require]
      577 GETTABLEKS                       R96 R1 K7 ["Src"]
      579 GETTABLEKS                       R96 R96 K98 ["Thunks"]
      581 GETTABLEKS                       R96 R96 K29 ["AssetConfiguration"]
      583 GETTABLEKS                       R96 R96 K110 ["FetchUploadFeeWithMetadataRequest"]
      585 CALL                             R95 1 1
      586 GETIMPORT                        R96 K15 [require]
      588 GETTABLEKS                       R97 R1 K7 ["Src"]
      590 GETTABLEKS                       R97 R97 K111 ["ContextServices"]
      592 GETTABLEKS                       R97 R97 K112 ["IXPContext"]
      594 CALL                             R96 1 1
      595 GETIMPORT                        R97 K15 [require]
      597 GETTABLEKS                       R98 R1 K7 ["Src"]
      599 GETTABLEKS                       R98 R98 K111 ["ContextServices"]
      601 GETTABLEKS                       R98 R98 K113 ["NetworkContext"]
      603 CALL                             R97 1 1
      604 GETIMPORT                        R98 K15 [require]
      606 GETTABLEKS                       R99 R1 K7 ["Src"]
      608 GETTABLEKS                       R99 R99 K111 ["ContextServices"]
      610 GETTABLEKS                       R99 R99 K114 ["PublishServiceContext"]
      612 CALL                             R98 1 1
      613 GETIMPORT                        R99 K15 [require]
      615 GETTABLEKS                       R100 R1 K7 ["Src"]
      617 GETTABLEKS                       R100 R100 K111 ["ContextServices"]
      619 GETTABLEKS                       R100 R100 K115 ["PluginGuiServiceContext"]
      621 CALL                             R99 1 1
      622 GETIMPORT                        R100 K15 [require]
      624 GETTABLEKS                       R101 R1 K7 ["Src"]
      626 GETTABLEKS                       R101 R101 K111 ["ContextServices"]
      628 GETTABLEKS                       R101 R101 K116 ["ContentProviderContext"]
      630 CALL                             R100 1 1
      631 GETIMPORT                        R101 K15 [require]
      633 GETTABLEKS                       R102 R11 K57 ["Framework"]
      635 CALL                             R101 1 1
      636 GETTABLEKS                       R102 R101 K111 ["ContextServices"]
      638 GETTABLEKS                       R103 R102 K117 ["withContext"]
      640 GETTABLEKS                       R104 R101 K118 ["UI"]
      642 GETTABLEKS                       R104 R104 K119 ["LoadingIndicator"]
      644 GETTABLEKS                       R105 R101 K118 ["UI"]
      646 GETTABLEKS                       R105 R105 K120 ["Container"]
      648 GETTABLEKS                       R106 R13 K121 ["PureComponent"]
      650 LOADK                            R108 K122 ["AssetConfig"]
      651 NAMECALL                         R106 R106 K123 ["extend"]
      653 CALL                             R106 2 1
      654 GETIMPORT                        R107 K15 [require]
      656 GETTABLEKS                       R108 R1 K7 ["Src"]
      658 GETTABLEKS                       R108 R108 K124 ["Flags"]
      660 GETTABLEKS                       R108 R108 K125 ["getFFlagEnableUpdateAvatarItem"]
      662 CALL                             R107 1 1
      663 GETIMPORT                        R108 K15 [require]
      665 GETTABLEKS                       R109 R1 K7 ["Src"]
      667 GETTABLEKS                       R109 R109 K124 ["Flags"]
      669 GETTABLEKS                       R109 R109 K126 ["getFFlagFetchFullVersionHistoryWithVersionNotesV2"]
      671 CALL                             R108 1 1
      672 GETIMPORT                        R109 K15 [require]
      674 GETTABLEKS                       R110 R1 K7 ["Src"]
      676 GETTABLEKS                       R110 R110 K124 ["Flags"]
      678 GETTABLEKS                       R110 R110 K127 ["getFFlagToolboxAssetConfigDeferFailureDialog"]
      680 CALL                             R109 1 1
      681 GETIMPORT                        R110 K15 [require]
      683 GETTABLEKS                       R111 R1 K7 ["Src"]
      685 GETTABLEKS                       R111 R111 K124 ["Flags"]
      687 GETTABLEKS                       R111 R111 K128 ["getEngineFeatureStudioTextDocumentUploadAsset"]
      689 CALL                             R110 1 1
      690 GETIMPORT                        R111 K15 [require]
      692 GETTABLEKS                       R112 R1 K7 ["Src"]
      694 GETTABLEKS                       R112 R112 K124 ["Flags"]
      696 GETTABLEKS                       R112 R112 K129 ["getFFlagToolboxExperienceCreatorTypeMarketplaceAssetConfig"]
      698 CALL                             R111 1 1
      699 GETIMPORT                        R112 K15 [require]
      701 GETTABLEKS                       R113 R1 K7 ["Src"]
      703 GETTABLEKS                       R113 R113 K124 ["Flags"]
      705 GETTABLEKS                       R113 R113 K130 ["getFFlagToolboxPublishOnApproval"]
      707 CALL                             R112 1 1
      708 GETIMPORT                        R113 K15 [require]
      710 GETTABLEKS                       R114 R1 K7 ["Src"]
      712 GETTABLEKS                       R114 R114 K124 ["Flags"]
      714 GETTABLEKS                       R114 R114 K131 ["getFFlagToolboxThumbnailCameraPresets"]
      716 CALL                             R113 1 1
      717 GETIMPORT                        R114 K15 [require]
      719 GETTABLEKS                       R115 R1 K7 ["Src"]
      721 GETTABLEKS                       R115 R115 K124 ["Flags"]
      723 GETTABLEKS                       R115 R115 K132 ["getFFlagToolboxAvatarItemPublishDraftDependencies"]
      725 CALL                             R114 1 1
      726 GETIMPORT                        R115 K15 [require]
      728 GETTABLEKS                       R116 R1 K7 ["Src"]
      730 GETTABLEKS                       R116 R116 K124 ["Flags"]
      732 GETTABLEKS                       R116 R116 K133 ["getFFlagToolboxEnableExtendedVersioning"]
      734 CALL                             R115 1 1
      735 DUPCLOSURE                       R116 K134 [PROTO_66]
      736 CAPTURE                          VAL R38
      737 CAPTURE                          VAL R40
      738 CAPTURE                          VAL R113
      739 CAPTURE                          VAL R41
      740 CAPTURE                          VAL R110
      741 CAPTURE                          VAL R37
      742 CAPTURE                          VAL R6
      743 CAPTURE                          VAL R34
      744 CAPTURE                          VAL R112
      745 CAPTURE                          VAL R115
      746 CAPTURE                          VAL R24
      747 CAPTURE                          VAL R16
      748 CAPTURE                          VAL R8
      749 CAPTURE                          VAL R17
      750 CAPTURE                          VAL R45
      751 CAPTURE                          VAL R91
      752 CAPTURE                          VAL R47
      753 CAPTURE                          VAL R48
      754 CAPTURE                          VAL R54
      755 CAPTURE                          VAL R36
      756 SETTABLEKS                       R116 R106 K135 ["init"]
      758 DUPCLOSURE                       R116 K136 [PROTO_67]
      759 SETTABLEKS                       R116 R106 K137 ["attachXButtonCallback"]
      761 DUPCLOSURE                       R116 K138 [PROTO_68]
      762 SETTABLEKS                       R116 R106 K139 ["detachXButtonCallback"]
      764 DUPCLOSURE                       R116 K140 [PROTO_69]
      765 CAPTURE                          VAL R37
      766 SETTABLEKS                       R116 R106 K141 ["isLoading"]
      768 DUPCLOSURE                       R116 K142 [PROTO_70]
      769 CAPTURE                          VAL R16
      770 DUPCLOSURE                       R117 K143 [PROTO_72]
      771 CAPTURE                          VAL R109
      772 CAPTURE                          VAL R55
      773 CAPTURE                          VAL R37
      774 CAPTURE                          VAL R111
      775 CAPTURE                          VAL R34
      776 CAPTURE                          VAL R40
      777 CAPTURE                          VAL R3
      778 CAPTURE                          VAL R42
      779 CAPTURE                          VAL R45
      780 CAPTURE                          VAL R16
      781 CAPTURE                          VAL R108
      782 CAPTURE                          VAL R115
      783 CAPTURE                          VAL R116
      784 CAPTURE                          VAL R38
      785 SETTABLEKS                       R117 R106 K144 ["didUpdate"]
      787 DUPCLOSURE                       R117 K145 [PROTO_73]
      788 CAPTURE                          VAL R50
      789 SETTABLEKS                       R117 R106 K146 ["versionsGetPageRootItems"]
      791 DUPCLOSURE                       R117 K147 [PROTO_76]
      792 CAPTURE                          VAL R76
      793 SETTABLEKS                       R117 R106 K148 ["getDefaultBundleDataSharing"]
      795 DUPCLOSURE                       R117 K149 [PROTO_82]
      796 CAPTURE                          VAL R37
      797 CAPTURE                          VAL R40
      798 CAPTURE                          VAL R16
      799 SETTABLEKS                       R117 R106 K150 ["getAssetInformation"]
      801 DUPCLOSURE                       R117 K151 [PROTO_85]
      802 CAPTURE                          VAL R40
      803 CAPTURE                          VAL R110
      804 CAPTURE                          VAL R115
      805 CAPTURE                          VAL R10
      806 CAPTURE                          VAL R9
      807 CAPTURE                          VAL R7
      808 CAPTURE                          VAL R44
      809 SETTABLEKS                       R117 R106 K152 ["didMount"]
      811 DUPCLOSURE                       R117 K153 [PROTO_86]
      812 SETTABLEKS                       R117 R106 K154 ["willUnmount"]
      814 DUPCLOSURE                       R117 K155 [PROTO_89]
      815 CAPTURE                          VAL R37
      816 CAPTURE                          VAL R109
      817 CAPTURE                          VAL R55
      818 CAPTURE                          VAL R40
      819 CAPTURE                          VAL R39
      820 CAPTURE                          VAL R35
      821 CAPTURE                          VAL R111
      822 CAPTURE                          VAL R42
      823 CAPTURE                          VAL R38
      824 CAPTURE                          VAL R112
      825 CAPTURE                          VAL R6
      826 CAPTURE                          VAL R13
      827 CAPTURE                          VAL R33
      828 CAPTURE                          VAL R114
      829 CAPTURE                          VAL R30
      830 CAPTURE                          VAL R29
      831 CAPTURE                          VAL R28
      832 CAPTURE                          VAL R20
      833 CAPTURE                          VAL R113
      834 CAPTURE                          VAL R12
      835 CAPTURE                          VAL R15
      836 CAPTURE                          VAL R105
      837 CAPTURE                          VAL R104
      838 CAPTURE                          VAL R21
      839 CAPTURE                          VAL R23
      840 CAPTURE                          VAL R108
      841 CAPTURE                          VAL R25
      842 CAPTURE                          VAL R107
      843 CAPTURE                          VAL R32
      844 CAPTURE                          VAL R31
      845 CAPTURE                          VAL R27
      846 CAPTURE                          VAL R26
      847 CAPTURE                          VAL R22
      848 SETTABLEKS                       R117 R106 K156 ["render"]
      850 MOVE                             R117 R103
      851 DUPTABLE                         R118 K166 [{"Focus", "IXP", "Localization", "Stylizer", "Plugin", "Network", "PublishService", "PluginGuiService", "ContentProvider"}]
      852 GETTABLEKS                       R119 R102 K157 ["Focus"]
      854 SETTABLEKS                       R119 R118 K157 ["Focus"]
      856 JUMPIFNOT                        R5 ; [+2]
      857 MOVE                             R119 R96
      858 JUMP                             ; [+1]
      859 LOADNIL                          R119
      860 SETTABLEKS                       R119 R118 K158 ["IXP"]
      862 GETTABLEKS                       R119 R102 K159 ["Localization"]
      864 SETTABLEKS                       R119 R118 K159 ["Localization"]
      866 GETTABLEKS                       R119 R102 K160 ["Stylizer"]
      868 SETTABLEKS                       R119 R118 K160 ["Stylizer"]
      870 GETTABLEKS                       R119 R102 K161 ["Plugin"]
      872 SETTABLEKS                       R119 R118 K161 ["Plugin"]
      874 SETTABLEKS                       R97 R118 K162 ["Network"]
      876 SETTABLEKS                       R98 R118 K163 ["PublishService"]
      878 SETTABLEKS                       R99 R118 K164 ["PluginGuiService"]
      880 SETTABLEKS                       R100 R118 K165 ["ContentProvider"]
      882 CALL                             R117 1 1
      883 MOVE                             R118 R106
      884 CALL                             R117 1 1
      885 MOVE                             R106 R117
      886 DUPCLOSURE                       R117 K167 [PROTO_90]
      887 CAPTURE                          VAL R54
      888 CAPTURE                          VAL R108
      889 CAPTURE                          VAL R4
      890 CAPTURE                          VAL R5
      891 CAPTURE                          VAL R3
      892 CAPTURE                          VAL R112
      893 CAPTURE                          VAL R44
      894 CAPTURE                          VAL R113
      895 DUPCLOSURE                       R118 K168 [PROTO_127]
      896 CAPTURE                          VAL R57
      897 CAPTURE                          VAL R66
      898 CAPTURE                          VAL R73
      899 CAPTURE                          VAL R51
      900 CAPTURE                          VAL R83
      901 CAPTURE                          VAL R16
      902 CAPTURE                          VAL R115
      903 CAPTURE                          VAL R59
      904 CAPTURE                          VAL R58
      905 CAPTURE                          VAL R60
      906 CAPTURE                          VAL R78
      907 CAPTURE                          VAL R77
      908 CAPTURE                          VAL R37
      909 CAPTURE                          VAL R61
      910 CAPTURE                          VAL R112
      911 CAPTURE                          VAL R67
      912 CAPTURE                          VAL R80
      913 CAPTURE                          VAL R68
      914 CAPTURE                          VAL R81
      915 CAPTURE                          VAL R95
      916 CAPTURE                          VAL R62
      917 CAPTURE                          VAL R79
      918 CAPTURE                          VAL R63
      919 CAPTURE                          VAL R64
      920 CAPTURE                          VAL R65
      921 CAPTURE                          VAL R85
      922 CAPTURE                          VAL R86
      923 CAPTURE                          VAL R87
      924 CAPTURE                          VAL R88
      925 CAPTURE                          VAL R69
      926 CAPTURE                          VAL R70
      927 CAPTURE                          VAL R82
      928 CAPTURE                          VAL R71
      929 CAPTURE                          VAL R72
      930 CAPTURE                          VAL R74
      931 CAPTURE                          VAL R7
      932 CAPTURE                          VAL R75
      933 CAPTURE                          VAL R84
      934 CAPTURE                          VAL R89
      935 CAPTURE                          VAL R114
      936 CAPTURE                          VAL R90
      937 CAPTURE                          VAL R92
      938 CAPTURE                          VAL R93
      939 CAPTURE                          VAL R94
      940 GETTABLEKS                       R119 R14 K169 ["connect"]
      942 MOVE                             R120 R117
      943 MOVE                             R121 R118
      944 CALL                             R119 2 1
      945 MOVE                             R120 R106
      946 CALL                             R119 1 -1
      947 RETURN                           R119 -1
