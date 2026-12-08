PROTO_0:
        0 DUPTABLE                         R2 K2 [{[1] = True}]
        1 SETTABLEKS                       R2 R0 K3 ["state"]
        3 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["getPreviewType"]
        7 GETTABLEKS                       R4 R1 K3 ["assetTypeEnum"]
        9 GETTABLEKS                       R5 R1 K4 ["instances"]
       11 CALL                             R3 2 1
       12 GETTABLEKS                       R5 R1 K5 ["animationPackType"]
       14 JUMPIFEQKNIL                     R5 ; [+8]
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K6 ["getAvatarAnimationPartThumbnailUri"]
       19 GETTABLEKS                       R5 R1 K5 ["animationPackType"]
       21 CALL                             R4 1 1
       22 JUMP                             ; [+1]
       23 LOADNIL                          R4
       24 LOADB                            R5 0
       25 GETUPVAL                         R6 2
       26 GETTABLEKS                       R6 R6 K7 ["ModelPreview"]
       28 JUMPIFNOTEQ                      R3 R6 ; [+5]
       30 JUMPIFEQKNIL                     R4 ; [+2]
       32 LOADB                            R5 0 +1
       33 LOADB                            R5 1
       34 LOADB                            R6 1
       35 GETUPVAL                         R7 2
       36 GETTABLEKS                       R7 R7 K8 ["Thumbnail"]
       38 JUMPIFEQ                         R3 R7 ; [+11]
       40 LOADB                            R6 1
       41 GETUPVAL                         R7 2
       42 GETTABLEKS                       R7 R7 K9 ["ImagePicker"]
       44 JUMPIFEQ                         R3 R7 ; [+5]
       46 JUMPIFNOTEQKNIL                  R4 ; [+2]
       48 LOADB                            R6 0 +1
       49 LOADB                            R6 1
       50 GETTABLEKS                       R8 R1 K3 ["assetTypeEnum"]
       52 GETIMPORT                        R9 K13 [Enum.AssetType.EmoteAnimation]
       54 JUMPIFNOTEQ                      R8 R9 ; [+3]
       56 LOADN                            R7 150
       57 JUMP                             ; [+1]
       58 LOADN                            R7 186
       59 GETUPVAL                         R8 3
       60 GETTABLEKS                       R8 R8 K14 ["createElement"]
       62 LOADK                            R9 K15 ["Frame"]
       63 DUPTABLE                         R10 K21 [{["BackgroundColor3"], ["BackgroundTransparency"] = 0, ["BorderSizePixel"] = 0, ["Size"]}]
       64 GETTABLEKS                       R11 R2 K22 ["typeValidation"]
       66 GETTABLEKS                       R11 R11 K23 ["background"]
       68 SETTABLEKS                       R11 R10 K16 ["BackgroundColor3"]
       70 GETTABLEKS                       R11 R1 K20 ["Size"]
       72 SETTABLEKS                       R11 R10 K20 ["Size"]
       74 DUPTABLE                         R11 K26 [{"ModelPreview", "ThumbnailPreview", "LoadingBar"}]
       75 MOVE                             R12 R5
       76 JUMPIFNOT                        R12 ; [+61]
       77 GETUPVAL                         R12 3
       78 GETTABLEKS                       R12 R12 K14 ["createElement"]
       80 GETUPVAL                         R13 4
       81 DUPTABLE                         R14 K36 [{["title"], ["titleHeight"] = 24, ["titlePadding"] = 12, ["Position"], ["Size"], ["AssetType"], ["AllowedBundleTypeSettings"], ["CameraPreset"], ["SkinColor"]}]
       82 GETTABLEKS                       R15 R1 K37 ["assetName"]
       84 SETTABLEKS                       R15 R14 K27 ["title"]
       86 GETIMPORT                        R15 K40 [UDim2.new]
       88 LOADK                            R16 K41 [0.5]
       89 LOADN                            R17 -75
       90 LOADN                            R18 0
       91 LOADN                            R19 48
       92 CALL                             R15 4 1
       93 SETTABLEKS                       R15 R14 K32 ["Position"]
       95 GETIMPORT                        R15 K43 [UDim2.fromOffset]
       97 LOADN                            R16 150
       98 MOVE                             R17 R7
       99 CALL                             R15 2 1
      100 SETTABLEKS                       R15 R14 K20 ["Size"]
      102 GETTABLEKS                       R15 R1 K3 ["assetTypeEnum"]
      104 SETTABLEKS                       R15 R14 K11 ["AssetType"]
      106 GETUPVAL                         R16 0
      107 GETTABLEKS                       R16 R16 K44 ["isUGCBundleType"]
      109 GETTABLEKS                       R17 R1 K3 ["assetTypeEnum"]
      111 CALL                             R16 1 1
      112 JUMPIFNOT                        R16 ; [+3]
      113 GETTABLEKS                       R15 R1 K45 ["allowedBundleTypeSettings"]
      115 JUMP                             ; [+1]
      116 LOADNIL                          R15
      117 SETTABLEKS                       R15 R14 K33 ["AllowedBundleTypeSettings"]
      119 GETUPVAL                         R16 5
      120 CALL                             R16 0 1
      121 JUMPIFNOT                        R16 ; [+3]
      122 GETTABLEKS                       R15 R1 K46 ["thumbnailCameraPreset"]
      124 JUMP                             ; [+1]
      125 LOADNIL                          R15
      126 SETTABLEKS                       R15 R14 K34 ["CameraPreset"]
      128 GETUPVAL                         R16 6
      129 CALL                             R16 0 1
      130 JUMPIFNOT                        R16 ; [+3]
      131 GETTABLEKS                       R15 R1 K47 ["thumbnailSkinColor"]
      133 JUMP                             ; [+1]
      134 LOADNIL                          R15
      135 SETTABLEKS                       R15 R14 K35 ["SkinColor"]
      137 CALL                             R12 2 1
      138 SETTABLEKS                       R12 R11 K7 ["ModelPreview"]
      140 MOVE                             R12 R6
      141 JUMPIFNOT                        R12 ; [+42]
      142 GETUPVAL                         R12 3
      143 GETTABLEKS                       R12 R12 K14 ["createElement"]
      145 LOADK                            R13 K48 ["ImageLabel"]
      146 DUPTABLE                         R14 K52 [{["Position"], ["Size"], ["Image"], ["ScaleType"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      147 GETIMPORT                        R15 K40 [UDim2.new]
      149 LOADK                            R16 K41 [0.5]
      150 LOADN                            R17 -75
      151 LOADN                            R18 0
      152 LOADN                            R19 48
      153 CALL                             R15 4 1
      154 SETTABLEKS                       R15 R14 K32 ["Position"]
      156 GETIMPORT                        R15 K43 [UDim2.fromOffset]
      158 LOADN                            R16 150
      159 LOADN                            R17 150
      160 CALL                             R15 2 1
      161 SETTABLEKS                       R15 R14 K20 ["Size"]
      163 MOVE                             R15 R4
      164 JUMPIF                           R15 ; [+8]
      165 GETUPVAL                         R15 0
      166 GETTABLEKS                       R15 R15 K53 ["getResultThumbnail"]
      168 GETTABLEKS                       R16 R1 K54 ["assetId"]
      170 GETTABLEKS                       R17 R1 K55 ["iconFile"]
      172 CALL                             R15 2 1
      173 SETTABLEKS                       R15 R14 K49 ["Image"]
      175 JUMPIFEQKNIL                     R4 ; [+4]
      177 GETIMPORT                        R15 K57 [Enum.ScaleType.Fit]
      179 JUMP                             ; [+1]
      180 LOADNIL                          R15
      181 SETTABLEKS                       R15 R14 K50 ["ScaleType"]
      183 CALL                             R12 2 1
      184 SETTABLEKS                       R12 R11 K24 ["ThumbnailPreview"]
      186 GETUPVAL                         R12 3
      187 GETTABLEKS                       R12 R12 K14 ["createElement"]
      189 GETUPVAL                         R13 7
      190 DUPTABLE                         R14 K62 [{"loadingText", "loadingTime", "holdPercent", "onFinish"}]
      191 GETUPVAL                         R16 0
      192 GETTABLEKS                       R16 R16 K44 ["isUGCBundleType"]
      194 GETTABLEKS                       R17 R1 K3 ["assetTypeEnum"]
      196 CALL                             R16 1 1
      197 JUMPIF                           R16 ; [+2]
      198 LOADK                            R15 K63 ["Uploading"]
      199 JUMP                             ; [+1]
      200 LOADNIL                          R15
      201 SETTABLEKS                       R15 R14 K58 ["loadingText"]
      203 GETUPVAL                         R16 0
      204 GETTABLEKS                       R16 R16 K44 ["isUGCBundleType"]
      206 GETTABLEKS                       R17 R1 K3 ["assetTypeEnum"]
      208 CALL                             R16 1 1
      209 JUMPIF                           R16 ; [+2]
      210 LOADK                            R15 K41 [0.5]
      211 JUMP                             ; [+1]
      212 LOADNIL                          R15
      213 SETTABLEKS                       R15 R14 K59 ["loadingTime"]
      215 GETUPVAL                         R16 0
      216 GETTABLEKS                       R16 R16 K44 ["isUGCBundleType"]
      218 GETTABLEKS                       R17 R1 K3 ["assetTypeEnum"]
      220 CALL                             R16 1 1
      221 JUMPIF                           R16 ; [+2]
      222 LOADK                            R15 K64 [0.92]
      223 JUMP                             ; [+1]
      224 LOADNIL                          R15
      225 SETTABLEKS                       R15 R14 K60 ["holdPercent"]
      227 GETUPVAL                         R16 0
      228 GETTABLEKS                       R16 R16 K44 ["isUGCBundleType"]
      230 GETTABLEKS                       R17 R1 K3 ["assetTypeEnum"]
      232 CALL                             R16 1 1
      233 JUMPIFNOT                        R16 ; [+3]
      234 GETTABLEKS                       R15 R1 K65 ["onNext"]
      236 JUMP                             ; [+8]
      237 GETTABLEKS                       R16 R1 K66 ["uploadSucceeded"]
      239 JUMPIFEQKNIL                     R16 ; [+4]
      241 GETTABLEKS                       R15 R1 K65 ["onNext"]
      243 JUMPIF                           R15 ; [+1]
      244 LOADNIL                          R15
      245 SETTABLEKS                       R15 R14 K61 ["onFinish"]
      247 CALL                             R12 2 1
      248 SETTABLEKS                       R12 R11 K25 ["LoadingBar"]
      250 CALL                             R8 3 -1
      251 RETURN                           R8 -1

PROTO_2:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 DUPTABLE                         R2 K12 [{"uploadSucceeded", "instances", "assetId", "assetName", "screenFlowType", "animationPackType", "assetTypeEnum", "thumbnailStatus", "iconFile", "allowedBundleTypeSettings", "thumbnailCameraPreset", "thumbnailSkinColor"}]
        6 GETTABLEKS                       R3 R0 K0 ["uploadSucceeded"]
        8 SETTABLEKS                       R3 R2 K0 ["uploadSucceeded"]
       10 GETTABLEKS                       R3 R0 K1 ["instances"]
       12 SETTABLEKS                       R3 R2 K1 ["instances"]
       14 GETTABLEKS                       R3 R0 K2 ["assetId"]
       16 SETTABLEKS                       R3 R2 K2 ["assetId"]
       18 GETTABLEKS                       R4 R0 K13 ["changed"]
       20 JUMPIFNOT                        R4 ; [+5]
       21 GETTABLEKS                       R3 R0 K13 ["changed"]
       23 GETTABLEKS                       R3 R3 K14 ["AssetConfigName"]
       25 JUMPIF                           R3 ; [+2]
       26 GETTABLEKS                       R3 R0 K3 ["assetName"]
       28 SETTABLEKS                       R3 R2 K3 ["assetName"]
       30 GETTABLEKS                       R3 R0 K4 ["screenFlowType"]
       32 SETTABLEKS                       R3 R2 K4 ["screenFlowType"]
       34 GETTABLEKS                       R3 R0 K5 ["animationPackType"]
       36 SETTABLEKS                       R3 R2 K5 ["animationPackType"]
       38 GETTABLEKS                       R3 R0 K6 ["assetTypeEnum"]
       40 SETTABLEKS                       R3 R2 K6 ["assetTypeEnum"]
       42 GETTABLEKS                       R3 R0 K7 ["thumbnailStatus"]
       44 SETTABLEKS                       R3 R2 K7 ["thumbnailStatus"]
       46 GETTABLEKS                       R3 R0 K8 ["iconFile"]
       48 SETTABLEKS                       R3 R2 K8 ["iconFile"]
       50 GETTABLEKS                       R3 R0 K9 ["allowedBundleTypeSettings"]
       52 SETTABLEKS                       R3 R2 K9 ["allowedBundleTypeSettings"]
       54 GETUPVAL                         R4 0
       55 CALL                             R4 0 1
       56 JUMPIFNOT                        R4 ; [+3]
       57 GETTABLEKS                       R3 R0 K10 ["thumbnailCameraPreset"]
       59 JUMP                             ; [+1]
       60 LOADNIL                          R3
       61 SETTABLEKS                       R3 R2 K10 ["thumbnailCameraPreset"]
       63 GETUPVAL                         R4 1
       64 CALL                             R4 0 1
       65 JUMPIFNOT                        R4 ; [+3]
       66 GETTABLEKS                       R3 R0 K11 ["thumbnailSkinColor"]
       68 JUMP                             ; [+1]
       69 LOADNIL                          R3
       70 SETTABLEKS                       R3 R2 K11 ["thumbnailSkinColor"]
       72 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["SCREENS"]
        5 GETTABLEKS                       R2 R2 K1 ["UPLOAD_ASSET_RESULT"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R1 K1 [{"onNext"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 SETTABLEKS                       R2 R1 K0 ["onNext"]
        7 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Roact"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["RoactRodux"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["Framework"]
       27 CALL                             R4 1 1
       28 GETTABLEKS                       R5 R0 K9 ["Src"]
       30 GETTABLEKS                       R5 R5 K10 ["Util"]
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R5 K11 ["AssetConfigConstants"]
       36 CALL                             R6 1 1
       37 GETTABLEKS                       R7 R6 K12 ["PreviewTypes"]
       39 GETIMPORT                        R8 K5 [require]
       41 GETTABLEKS                       R9 R5 K13 ["AssetConfigUtil"]
       43 CALL                             R8 1 1
       44 GETTABLEKS                       R9 R0 K9 ["Src"]
       46 GETTABLEKS                       R9 R9 K14 ["Actions"]
       48 GETIMPORT                        R10 K5 [require]
       50 GETTABLEKS                       R11 R9 K15 ["SetCurrentScreen"]
       52 CALL                             R10 1 1
       53 GETTABLEKS                       R11 R4 K16 ["ContextServices"]
       55 GETTABLEKS                       R12 R11 K17 ["withContext"]
       57 GETIMPORT                        R13 K5 [require]
       59 GETTABLEKS                       R14 R5 K18 ["AvatarAnimationStudioToolboxTextures"]
       61 CALL                             R13 1 1
       62 GETTABLEKS                       R14 R0 K9 ["Src"]
       64 GETTABLEKS                       R14 R14 K19 ["Components"]
       66 GETTABLEKS                       R14 R14 K20 ["AssetConfiguration"]
       68 GETIMPORT                        R15 K5 [require]
       70 GETTABLEKS                       R16 R14 K21 ["UploadProgressBar"]
       72 CALL                             R15 1 1
       73 GETIMPORT                        R16 K5 [require]
       75 GETTABLEKS                       R17 R14 K22 ["AssetThumbnailPreview"]
       77 CALL                             R16 1 1
       78 GETIMPORT                        R17 K5 [require]
       80 GETTABLEKS                       R18 R0 K9 ["Src"]
       82 GETTABLEKS                       R18 R18 K23 ["Flags"]
       84 GETTABLEKS                       R18 R18 K24 ["getFFlagToolboxThumbnailCameraPresets"]
       86 CALL                             R17 1 1
       87 GETIMPORT                        R18 K5 [require]
       89 GETTABLEKS                       R19 R0 K9 ["Src"]
       91 GETTABLEKS                       R19 R19 K23 ["Flags"]
       93 GETTABLEKS                       R19 R19 K25 ["getFFlagToolboxThumbnailSkinColor"]
       95 CALL                             R18 1 1
       96 GETTABLEKS                       R19 R2 K26 ["PureComponent"]
       98 LOADK                            R21 K27 ["AssetUpload"]
       99 NAMECALL                         R19 R19 K28 ["extend"]
      101 CALL                             R19 2 1
      102 DUPCLOSURE                       R20 K29 [PROTO_0]
      103 SETTABLEKS                       R20 R19 K30 ["init"]
      105 DUPCLOSURE                       R20 K31 [PROTO_1]
      106 CAPTURE                          VAL R8
      107 CAPTURE                          VAL R13
      108 CAPTURE                          VAL R7
      109 CAPTURE                          VAL R2
      110 CAPTURE                          VAL R16
      111 CAPTURE                          VAL R17
      112 CAPTURE                          VAL R18
      113 CAPTURE                          VAL R15
      114 SETTABLEKS                       R20 R19 K32 ["render"]
      116 DUPCLOSURE                       R20 K33 [PROTO_2]
      117 CAPTURE                          VAL R17
      118 CAPTURE                          VAL R18
      119 DUPCLOSURE                       R21 K34 [PROTO_4]
      120 CAPTURE                          VAL R10
      121 CAPTURE                          VAL R6
      122 MOVE                             R22 R12
      123 DUPTABLE                         R23 K36 [{"Stylizer"}]
      124 GETTABLEKS                       R24 R11 K35 ["Stylizer"]
      126 SETTABLEKS                       R24 R23 K35 ["Stylizer"]
      128 CALL                             R22 1 1
      129 MOVE                             R23 R19
      130 CALL                             R22 1 1
      131 MOVE                             R19 R22
      132 GETTABLEKS                       R22 R3 K37 ["connect"]
      134 MOVE                             R23 R20
      135 MOVE                             R24 R21
      136 CALL                             R22 2 1
      137 MOVE                             R23 R19
      138 CALL                             R22 1 -1
      139 RETURN                           R22 -1
