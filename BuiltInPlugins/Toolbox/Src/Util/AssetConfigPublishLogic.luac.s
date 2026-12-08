PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+2]
        3 LOADB                            R1 0
        4 RETURN                           R1 1
        5 LOADB                            R1 0
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K0 ["FLOW_TYPE"]
        9 GETTABLEKS                       R2 R2 K1 ["UPLOAD_FLOW"]
       11 GETTABLEKS                       R3 R0 K2 ["screenFlowType"]
       13 JUMPIFNOTEQ                      R2 R3 ; [+23]
       15 GETUPVAL                         R1 2
       16 GETTABLEKS                       R1 R1 K3 ["canAutoPublishAvatarAssetType"]
       18 GETTABLEKS                       R2 R0 K4 ["assetTypeEnum"]
       20 CALL                             R1 1 1
       21 JUMPIFNOT                        R1 ; [+15]
       22 LOADB                            R1 0
       23 GETUPVAL                         R2 3
       24 GETTABLEKS                       R2 R2 K5 ["isEmissiveFromAttributes"]
       26 GETTABLEKS                       R3 R0 K6 ["specialAttributes"]
       28 CALL                             R2 1 1
       29 JUMPIFEQKB                       R2 TRUE ; [+7]
       31 GETTABLEKS                       R2 R0 K7 ["isUploadFeeEnabled"]
       33 JUMPIFEQKB                       R2 TRUE ; [+2]
       35 LOADB                            R1 0 +1
       36 LOADB                            R1 1
       37 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIF                           R2 ; [+2]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 DUPTABLE                         R2 K5 [{"publishOnApprovalEnabled", "publishOnApprovalToggled", "hasPublishingPreferences", "hasPublishingFeePreview", "publishingFeePreview"}]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K6 ["canOfferPublishOnApproval"]
        9 MOVE                             R4 R0
       10 CALL                             R3 1 1
       11 SETTABLEKS                       R3 R2 K0 ["publishOnApprovalEnabled"]
       13 GETTABLEKS                       R3 R1 K1 ["publishOnApprovalToggled"]
       15 SETTABLEKS                       R3 R2 K1 ["publishOnApprovalToggled"]
       17 GETTABLEKS                       R3 R0 K2 ["hasPublishingPreferences"]
       19 SETTABLEKS                       R3 R2 K2 ["hasPublishingPreferences"]
       21 GETTABLEKS                       R3 R0 K3 ["hasPublishingFeePreview"]
       23 SETTABLEKS                       R3 R2 K3 ["hasPublishingFeePreview"]
       25 GETTABLEKS                       R3 R0 K4 ["publishingFeePreview"]
       27 SETTABLEKS                       R3 R2 K4 ["publishingFeePreview"]
       29 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["Action"]
        3 GETTABLEKS                       R5 R0 K1 ["assetTypeEnum"]
        5 GETIMPORT                        R6 K5 [Enum.AssetType.Audio]
        7 JUMPIFEQ                         R5 R6 ; [+2]
        9 LOADB                            R4 0 +1
       10 LOADB                            R4 1
       11 GETTABLEKS                       R6 R0 K1 ["assetTypeEnum"]
       13 GETIMPORT                        R7 K7 [Enum.AssetType.Video]
       15 JUMPIFEQ                         R6 R7 ; [+2]
       17 LOADB                            R5 0 +1
       18 LOADB                            R5 1
       19 GETTABLEKS                       R7 R0 K1 ["assetTypeEnum"]
       21 GETIMPORT                        R8 K9 [Enum.AssetType.Model]
       23 JUMPIFEQ                         R7 R8 ; [+2]
       25 LOADB                            R6 0 +1
       26 LOADB                            R6 1
       27 GETUPVAL                         R7 1
       28 GETTABLEKS                       R7 R7 K10 ["isCatalogAsset"]
       30 GETTABLEKS                       R8 R0 K1 ["assetTypeEnum"]
       32 CALL                             R7 1 1
       33 GETUPVAL                         R8 1
       34 GETTABLEKS                       R8 R8 K11 ["isUGCBundleType"]
       36 GETTABLEKS                       R9 R0 K1 ["assetTypeEnum"]
       38 CALL                             R8 1 1
       39 GETTABLEKS                       R10 R0 K13 ["uploadFee"]
       41 ORK                              R9 R10 K12 [0]
       42 JUMPIF                           R4 ; [+3]
       43 GETUPVAL                         R10 2
       44 JUMPIFNOT                        R10 ; [+17]
       45 JUMPIFNOT                        R5 ; [+16]
       46 GETTABLEKS                       R10 R1 K14 ["isAssetPublicOriginalValue"]
       48 JUMPIFEQKB                       R10 TRUE ; [+13]
       50 GETTABLEKS                       R10 R1 K15 ["isAssetPublic"]
       52 GETUPVAL                         R11 3
       53 GETTABLEKS                       R11 R11 K16 ["SHARING_KEYS"]
       55 GETTABLEKS                       R11 R11 K17 ["Public"]
       57 JUMPIFNOTEQ                      R10 R11 ; [+4]
       59 GETTABLEKS                       R10 R3 K18 ["ConfirmPublicSharing"]
       61 RETURN                           R10 1
       62 JUMPIFNOT                        R6 ; [+38]
       63 GETTABLEKS                       R10 R1 K15 ["isAssetPublic"]
       65 GETUPVAL                         R11 3
       66 GETTABLEKS                       R11 R11 K16 ["SHARING_KEYS"]
       68 GETTABLEKS                       R11 R11 K17 ["Public"]
       70 JUMPIFNOTEQ                      R10 R11 ; [+30]
       72 GETUPVAL                         R10 3
       73 GETTABLEKS                       R10 R10 K19 ["FLOW_TYPE"]
       75 GETTABLEKS                       R10 R10 K20 ["UPLOAD_FLOW"]
       77 GETTABLEKS                       R11 R0 K21 ["screenFlowType"]
       79 JUMPIFNOTEQ                      R10 R11 ; [+21]
       81 GETIMPORT                        R10 K23 [pairs]
       83 GETTABLEKS                       R11 R0 K24 ["descendantPermissions"]
       85 CALL                             R10 1 3
       86 FORGPREP_NEXT                    R10
       87 GETUPVAL                         R15 4
       88 GETTABLEKS                       R15 R15 K15 ["isAssetPublic"]
       90 MOVE                             R16 R14
       91 CALL                             R15 1 1
       92 JUMPIF                           R15 ; [+3]
       93 GETTABLEKS                       R15 R3 K25 ["PromptMakeDescendantsPublic"]
       95 RETURN                           R15 1
       96 FORGLOOP                         R10 2 ; [-10]
       98 GETTABLEKS                       R10 R3 K26 ["PublishWithoutImportId"]
      100 RETURN                           R10 1
      101 LOADNIL                          R10
      102 GETUPVAL                         R11 5
      103 CALL                             R11 0 1
      104 JUMPIFNOT                        R11 ; [+17]
      105 GETUPVAL                         R11 1
      106 GETTABLEKS                       R11 R11 K27 ["getPublishOnApprovalFee"]
      108 MOVE                             R12 R2
      109 CALL                             R11 1 1
      110 GETUPVAL                         R12 1
      111 GETTABLEKS                       R12 R12 K28 ["getSubmitTotal"]
      113 MOVE                             R13 R9
      114 MOVE                             R14 R11
      115 CALL                             R12 2 1
      116 LOADN                            R13 0
      117 JUMPIFLT                         R13 R12 ; [+2]
      119 LOADB                            R10 0 +1
      120 LOADB                            R10 1
      121 JUMP                             ; [+9]
      122 LOADB                            R11 0
      123 JUMPIFEQKNIL                     R9 ; [+6]
      125 LOADN                            R12 0
      126 JUMPIFLT                         R12 R9 ; [+2]
      128 LOADB                            R11 0 +1
      129 LOADB                            R11 1
      130 MOVE                             R10 R11
      131 JUMPIF                           R7 ; [+1]
      132 JUMPIFNOT                        R8 ; [+4]
      133 JUMPIFNOT                        R10 ; [+3]
      134 GETTABLEKS                       R11 R3 K29 ["CheckAvatarAssetPrivacy"]
      136 RETURN                           R11 1
      137 GETTABLEKS                       R11 R3 K30 ["Publish"]
      139 RETURN                           R11 1

PROTO_3:
        0 DUPTABLE                         R2 K14 [{"networkInterface", "ixp", "assetId", "stateAssetId", "name", "description", "price", "status", "copyOn", "copyChanged", "commentOn", "isAssetPublic", "iconFile", "assetMediaUpdateData"}]
        1 GETTABLEKS                       R3 R0 K15 ["Network"]
        3 GETTABLEKS                       R3 R3 K0 ["networkInterface"]
        5 SETTABLEKS                       R3 R2 K0 ["networkInterface"]
        7 GETTABLEKS                       R3 R0 K16 ["IXP"]
        9 SETTABLEKS                       R3 R2 K1 ["ixp"]
       11 GETTABLEKS                       R3 R0 K2 ["assetId"]
       13 SETTABLEKS                       R3 R2 K2 ["assetId"]
       15 GETTABLEKS                       R3 R1 K2 ["assetId"]
       17 SETTABLEKS                       R3 R2 K3 ["stateAssetId"]
       19 GETTABLEKS                       R3 R1 K4 ["name"]
       21 SETTABLEKS                       R3 R2 K4 ["name"]
       23 GETTABLEKS                       R3 R1 K5 ["description"]
       25 SETTABLEKS                       R3 R2 K5 ["description"]
       27 GETTABLEKS                       R3 R1 K6 ["price"]
       29 SETTABLEKS                       R3 R2 K6 ["price"]
       31 GETTABLEKS                       R3 R1 K7 ["status"]
       33 SETTABLEKS                       R3 R2 K7 ["status"]
       35 GETTABLEKS                       R3 R1 K8 ["copyOn"]
       37 SETTABLEKS                       R3 R2 K8 ["copyOn"]
       39 GETTABLEKS                       R3 R1 K9 ["copyChanged"]
       41 SETTABLEKS                       R3 R2 K9 ["copyChanged"]
       43 GETTABLEKS                       R3 R1 K10 ["commentOn"]
       45 SETTABLEKS                       R3 R2 K10 ["commentOn"]
       47 GETTABLEKS                       R3 R1 K11 ["isAssetPublic"]
       49 SETTABLEKS                       R3 R2 K11 ["isAssetPublic"]
       51 GETTABLEKS                       R3 R1 K12 ["iconFile"]
       53 SETTABLEKS                       R3 R2 K12 ["iconFile"]
       55 GETTABLEKS                       R3 R1 K13 ["assetMediaUpdateData"]
       57 SETTABLEKS                       R3 R2 K13 ["assetMediaUpdateData"]
       59 RETURN                           R2 1

PROTO_4:
        0 DUPTABLE                         R3 K22 [{"networkInterface", "localization", "publishService", "ixp", "assetId", "groupId", "name", "description", "overrideAssetId", "copyOn", "commentOn", "status", "price", "iconFile", "selectedColor", "thumbnailCameraPreset", "thumbnailSkinColor", "assetMediaUpdateData", "dataSharingLicenseTypes", "dataSharingEnabled", "dataSharingToggled", "publishOnApprovalCreationContext"}]
        1 GETTABLEKS                       R4 R0 K23 ["Network"]
        3 GETTABLEKS                       R4 R4 K0 ["networkInterface"]
        5 SETTABLEKS                       R4 R3 K0 ["networkInterface"]
        7 GETTABLEKS                       R4 R0 K24 ["Localization"]
        9 SETTABLEKS                       R4 R3 K1 ["localization"]
       11 GETTABLEKS                       R4 R0 K25 ["PublishService"]
       13 GETTABLEKS                       R4 R4 K2 ["publishService"]
       15 SETTABLEKS                       R4 R3 K2 ["publishService"]
       17 GETTABLEKS                       R4 R0 K26 ["IXP"]
       19 SETTABLEKS                       R4 R3 K3 ["ixp"]
       21 GETTABLEKS                       R4 R0 K4 ["assetId"]
       23 SETTABLEKS                       R4 R3 K4 ["assetId"]
       25 GETTABLEKS                       R5 R0 K5 ["groupId"]
       27 JUMPIFNOT                        R5 ; [+10]
       28 GETTABLEKS                       R5 R0 K5 ["groupId"]
       30 GETUPVAL                         R6 0
       31 GETTABLEKS                       R6 R6 K27 ["None"]
       33 JUMPIFEQ                         R5 R6 ; [+4]
       35 GETTABLEKS                       R4 R0 K5 ["groupId"]
       37 JUMP                             ; [+1]
       38 LOADNIL                          R4
       39 SETTABLEKS                       R4 R3 K5 ["groupId"]
       41 GETTABLEKS                       R4 R1 K6 ["name"]
       43 SETTABLEKS                       R4 R3 K6 ["name"]
       45 GETTABLEKS                       R4 R1 K7 ["description"]
       47 SETTABLEKS                       R4 R3 K7 ["description"]
       49 GETTABLEKS                       R4 R1 K8 ["overrideAssetId"]
       51 SETTABLEKS                       R4 R3 K8 ["overrideAssetId"]
       53 GETTABLEKS                       R4 R1 K9 ["copyOn"]
       55 SETTABLEKS                       R4 R3 K9 ["copyOn"]
       57 GETTABLEKS                       R4 R1 K10 ["commentOn"]
       59 SETTABLEKS                       R4 R3 K10 ["commentOn"]
       61 GETTABLEKS                       R4 R1 K11 ["status"]
       63 SETTABLEKS                       R4 R3 K11 ["status"]
       65 GETTABLEKS                       R4 R1 K12 ["price"]
       67 SETTABLEKS                       R4 R3 K12 ["price"]
       69 GETTABLEKS                       R4 R1 K13 ["iconFile"]
       71 SETTABLEKS                       R4 R3 K13 ["iconFile"]
       73 GETTABLEKS                       R4 R1 K14 ["selectedColor"]
       75 SETTABLEKS                       R4 R3 K14 ["selectedColor"]
       77 GETUPVAL                         R5 1
       78 CALL                             R5 0 1
       79 JUMPIFNOT                        R5 ; [+3]
       80 GETTABLEKS                       R4 R1 K15 ["thumbnailCameraPreset"]
       82 JUMP                             ; [+1]
       83 LOADNIL                          R4
       84 SETTABLEKS                       R4 R3 K15 ["thumbnailCameraPreset"]
       86 GETUPVAL                         R5 2
       87 CALL                             R5 0 1
       88 JUMPIFNOT                        R5 ; [+3]
       89 GETTABLEKS                       R4 R1 K16 ["thumbnailSkinColor"]
       91 JUMP                             ; [+1]
       92 LOADNIL                          R4
       93 SETTABLEKS                       R4 R3 K16 ["thumbnailSkinColor"]
       95 GETTABLEKS                       R4 R1 K17 ["assetMediaUpdateData"]
       97 SETTABLEKS                       R4 R3 K17 ["assetMediaUpdateData"]
       99 SETTABLEKS                       R2 R3 K18 ["dataSharingLicenseTypes"]
      101 GETTABLEKS                       R4 R1 K19 ["dataSharingEnabled"]
      103 SETTABLEKS                       R4 R3 K19 ["dataSharingEnabled"]
      105 GETTABLEKS                       R4 R1 K20 ["dataSharingToggled"]
      107 SETTABLEKS                       R4 R3 K20 ["dataSharingToggled"]
      109 GETUPVAL                         R4 3
      110 GETTABLEKS                       R4 R4 K28 ["getPublishOnApprovalCreationContext"]
      112 GETTABLEKS                       R5 R1 K29 ["publishOnApprovalToggled"]
      114 GETTABLEKS                       R6 R0 K30 ["hasPublishingPreferences"]
      116 GETTABLEKS                       R7 R0 K31 ["hasPublishingFeePreview"]
      118 GETTABLEKS                       R8 R0 K32 ["publishingFeePreview"]
      120 CALL                             R4 4 1
      121 SETTABLEKS                       R4 R3 K21 ["publishOnApprovalCreationContext"]
      123 RETURN                           R3 1

PROTO_5:
        0 GETTABLEKS                       R4 R2 K0 ["VersionItemSelect"]
        2 JUMPIFNOT                        R4 ; [+3]
        3 GETTABLEKS                       R5 R2 K0 ["VersionItemSelect"]
        5 GETTABLEN                        R4 R5 1
        6 NEWTABLE                         R5 0 0
        8 GETTABLEKS                       R6 R2 K1 ["VersionDescriptionSave"]
       10 JUMPIFNOT                        R6 ; [+9]
       11 GETIMPORT                        R6 K3 [pairs]
       13 GETTABLEKS                       R7 R2 K1 ["VersionDescriptionSave"]
       15 CALL                             R6 1 3
       16 FORGPREP_NEXT                    R6
       17 SETTABLE                         R10 R5 R9
       18 FORGLOOP                         R6 2 ; [-2]
       20 LOADNIL                          R6
       21 LOADNIL                          R7
       22 JUMPIFNOT                        R0 ; [+11]
       23 JUMPIFNOT                        R4 ; [+10]
       24 MOVE                             R6 R4
       25 MOVE                             R7 R1
       26 GETTABLEKS                       R10 R2 K0 ["VersionItemSelect"]
       28 GETTABLEN                        R9 R10 2
       29 ADDK                             R8 R9 K4 [1]
       30 MOVE                             R9 R3
       31 MOVE                             R10 R4
       32 CALL                             R9 1 1
       33 SETTABLE                         R9 R5 R8
       34 GETUPVAL                         R8 0
       35 CALL                             R8 0 1
       36 JUMPIFNOT                        R8 ; [+14]
       37 GETIMPORT                        R8 K8 [Enum.AssetType.Model]
       39 JUMPIFEQ                         R1 R8 ; [+11]
       41 DUPTABLE                         R8 K12 [{"revertVersionNumber", "revertAssetTypeEnum", "descriptionsToPost"}]
       42 SETTABLEKS                       R6 R8 K9 ["revertVersionNumber"]
       44 SETTABLEKS                       R7 R8 K10 ["revertAssetTypeEnum"]
       46 NEWTABLE                         R9 0 0
       48 SETTABLEKS                       R9 R8 K11 ["descriptionsToPost"]
       50 RETURN                           R8 1
       51 NEWTABLE                         R8 0 0
       53 GETIMPORT                        R9 K3 [pairs]
       55 MOVE                             R10 R5
       56 CALL                             R9 1 3
       57 FORGPREP_NEXT                    R9
       58 JUMPIFNOT                        R13 ; [+1]
       59 SETTABLE                         R13 R8 R12
       60 FORGLOOP                         R9 2 ; [-3]
       62 DUPTABLE                         R9 K12 [{"revertVersionNumber", "revertAssetTypeEnum", "descriptionsToPost"}]
       63 SETTABLEKS                       R6 R9 K9 ["revertVersionNumber"]
       65 SETTABLEKS                       R7 R9 K10 ["revertAssetTypeEnum"]
       67 SETTABLEKS                       R8 R9 K11 ["descriptionsToPost"]
       69 RETURN                           R9 1

PROTO_6:
        0 GETIMPORT                        R4 K1 [next]
        2 MOVE                             R5 R0
        3 JUMPIF                           R5 ; [+2]
        4 NEWTABLE                         R5 0 0
        6 CALL                             R4 1 1
        7 JUMPIFNOTEQKNIL                  R4 ; [+2]
        9 LOADB                            R3 0 +1
       10 LOADB                            R3 1
       11 LOADB                            R4 0
       12 GETIMPORT                        R5 K5 [Enum.AssetType.Animation]
       14 JUMPIFNOTEQ                      R1 R5 ; [+10]
       16 GETUPVAL                         R5 0
       17 GETTABLEKS                       R5 R5 K6 ["FLOW_TYPE"]
       19 GETTABLEKS                       R5 R5 K7 ["DOWNLOAD_FLOW"]
       21 JUMPIFEQ                         R2 R5 ; [+2]
       23 LOADB                            R4 0 +1
       24 LOADB                            R4 1
       25 MOVE                             R5 R3
       26 JUMPIFNOT                        R5 ; [+1]
       27 NOT                              R5 R4
       28 RETURN                           R5 1

PROTO_7:
        0 JUMPIFNOT                        R0 ; [+8]
        1 NEWTABLE                         R1 0 1
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K0 ["Package"]
        6 SETLIST                          R1 R2 1 [1]
        8 RETURN                           R1 1
        9 LOADNIL                          R1
       10 RETURN                           R1 1

PROTO_8:
        0 MOVE                             R2 R0
        1 JUMPIFNOT                        R2 ; [+7]
        2 GETTABLEKS                       R2 R0 K0 ["verification"]
        4 JUMPIFNOT                        R2 ; [+4]
        5 GETTABLEKS                       R2 R0 K0 ["verification"]
        7 GETTABLEKS                       R2 R2 K1 ["isVerified"]
        9 GETIMPORT                        R4 K5 [Enum.AssetType.Plugin]
       11 JUMPIFEQ                         R1 R4 ; [+2]
       13 LOADB                            R3 0 +1
       14 LOADB                            R3 1
       15 JUMPIFNOT                        R2 ; [+3]
       16 JUMPIFNOT                        R3 ; [+2]
       17 LOADB                            R4 1
       18 RETURN                           R4 1
       19 LOADB                            R4 0
       20 RETURN                           R4 1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isCatalogAsset"]
        3 GETTABLEKS                       R3 R0 K1 ["assetTypeEnum"]
        5 CALL                             R2 1 1
        6 JUMPIF                           R2 ; [+7]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K2 ["isUGCBundleType"]
       10 GETTABLEKS                       R2 R0 K1 ["assetTypeEnum"]
       12 CALL                             R1 1 1
       13 JUMPIFNOT                        R1 ; [+2]
       14 GETTABLEKS                       R1 R0 K3 ["assetTypeValidationSucceeded"]
       16 RETURN                           R1 1

PROTO_10:
        0 GETTABLEKS                       R2 R0 K1 ["assetConfigData"]
        2 GETTABLEKS                       R2 R2 K2 ["IsCopyingAllowed"]
        4 ORK                              R1 R2 K0 [False]
        5 GETTABLEKS                       R2 R0 K3 ["fiatProduct"]
        7 JUMPIFNOT                        R2 ; [+4]
        8 GETTABLEKS                       R2 R0 K3 ["fiatProduct"]
       10 GETTABLEKS                       R1 R2 K4 ["purchasable"]
       12 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Src"]
       11 GETTABLEKS                       R1 R1 K4 ["Util"]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETIMPORT                        R3 K7 [require]
       17 GETTABLEKS                       R4 R2 K8 ["Cryo"]
       19 CALL                             R3 1 1
       20 GETIMPORT                        R4 K7 [require]
       22 GETTABLEKS                       R5 R1 K9 ["AssetConfigConstants"]
       24 CALL                             R4 1 1
       25 GETIMPORT                        R5 K7 [require]
       27 GETTABLEKS                       R6 R1 K10 ["AssetConfigUtil"]
       29 CALL                             R5 1 1
       30 GETIMPORT                        R6 K7 [require]
       32 GETTABLEKS                       R7 R1 K11 ["AssetPermissionUtil"]
       34 CALL                             R6 1 1
       35 GETIMPORT                        R7 K7 [require]
       37 GETTABLEKS                       R8 R1 K12 ["MetadataType"]
       39 CALL                             R7 1 1
       40 GETIMPORT                        R8 K7 [require]
       42 GETTABLEKS                       R9 R0 K3 ["Src"]
       44 GETTABLEKS                       R9 R9 K13 ["Types"]
       46 GETTABLEKS                       R9 R9 K14 ["AssetSubTypes"]
       48 CALL                             R8 1 1
       49 GETIMPORT                        R9 K7 [require]
       51 GETTABLEKS                       R10 R0 K3 ["Src"]
       53 GETTABLEKS                       R10 R10 K15 ["Flags"]
       55 GETTABLEKS                       R10 R10 K16 ["getFFlagToolboxPublishOnApproval"]
       57 CALL                             R9 1 1
       58 GETIMPORT                        R10 K7 [require]
       60 GETTABLEKS                       R11 R0 K3 ["Src"]
       62 GETTABLEKS                       R11 R11 K15 ["Flags"]
       64 GETTABLEKS                       R11 R11 K17 ["getFFlagToolboxEnableExtendedVersioning"]
       66 CALL                             R10 1 1
       67 GETIMPORT                        R11 K7 [require]
       69 GETTABLEKS                       R12 R0 K3 ["Src"]
       71 GETTABLEKS                       R12 R12 K15 ["Flags"]
       73 GETTABLEKS                       R12 R12 K18 ["getFFlagToolboxThumbnailCameraPresets"]
       75 CALL                             R11 1 1
       76 GETIMPORT                        R12 K7 [require]
       78 GETTABLEKS                       R13 R0 K3 ["Src"]
       80 GETTABLEKS                       R13 R13 K15 ["Flags"]
       82 GETTABLEKS                       R13 R13 K19 ["getFFlagToolboxThumbnailSkinColor"]
       84 CALL                             R12 1 1
       85 GETIMPORT                        R13 K21 [game]
       87 LOADK                            R15 K22 ["ToolboxVideoConfigSharing2"]
       88 NAMECALL                         R13 R13 K23 ["GetFastFlag"]
       90 CALL                             R13 2 1
       91 NEWTABLE                         R14 16 0
       93 DUPTABLE                         R15 K29 [{["ConfirmPublicSharing"] = "ConfirmPublicSharing", ["PromptMakeDescendantsPublic"] = "PromptMakeDescendantsPublic", ["PublishWithoutImportId"] = "PublishWithoutImportId", ["CheckAvatarAssetPrivacy"] = "CheckAvatarAssetPrivacy", ["Publish"] = "Publish"}]
       94 SETTABLEKS                       R15 R14 K30 ["Action"]
       96 DUPCLOSURE                       R15 K31 [PROTO_0]
       97 CAPTURE                          VAL R9
       98 CAPTURE                          VAL R4
       99 CAPTURE                          VAL R5
      100 CAPTURE                          VAL R7
      101 SETTABLEKS                       R15 R14 K32 ["canOfferPublishOnApproval"]
      103 DUPCLOSURE                       R15 K33 [PROTO_1]
      104 CAPTURE                          VAL R9
      105 CAPTURE                          VAL R14
      106 SETTABLEKS                       R15 R14 K34 ["getPublishInfo"]
      108 DUPCLOSURE                       R15 K35 [PROTO_2]
      109 CAPTURE                          VAL R14
      110 CAPTURE                          VAL R5
      111 CAPTURE                          VAL R13
      112 CAPTURE                          VAL R4
      113 CAPTURE                          VAL R6
      114 CAPTURE                          VAL R9
      115 SETTABLEKS                       R15 R14 K36 ["getPublishConfirmationAction"]
      117 DUPCLOSURE                       R15 K37 [PROTO_3]
      118 SETTABLEKS                       R15 R14 K38 ["getEditFlowParams"]
      120 DUPCLOSURE                       R15 K39 [PROTO_4]
      121 CAPTURE                          VAL R3
      122 CAPTURE                          VAL R11
      123 CAPTURE                          VAL R12
      124 CAPTURE                          VAL R5
      125 SETTABLEKS                       R15 R14 K40 ["getUploadFlowParams"]
      127 DUPCLOSURE                       R15 K41 [PROTO_5]
      128 CAPTURE                          VAL R10
      129 SETTABLEKS                       R15 R14 K42 ["getVersionPublishPlan"]
      131 DUPCLOSURE                       R15 K43 [PROTO_6]
      132 CAPTURE                          VAL R4
      133 SETTABLEKS                       R15 R14 K44 ["shouldConfirmDiscard"]
      135 DUPCLOSURE                       R15 K45 [PROTO_7]
      136 CAPTURE                          VAL R8
      137 SETTABLEKS                       R15 R14 K46 ["getPublishingRequirementsSubTypes"]
      139 DUPCLOSURE                       R15 K47 [PROTO_8]
      140 SETTABLEKS                       R15 R14 K48 ["supportsAssetMedia"]
      142 DUPCLOSURE                       R15 K49 [PROTO_9]
      143 CAPTURE                          VAL R5
      144 SETTABLEKS                       R15 R14 K50 ["isValidCatalogAsset"]
      146 DUPCLOSURE                       R15 K51 [PROTO_10]
      147 SETTABLEKS                       R15 R14 K52 ["getOriginalCopyingAllowed"]
      149 RETURN                           R14 1
