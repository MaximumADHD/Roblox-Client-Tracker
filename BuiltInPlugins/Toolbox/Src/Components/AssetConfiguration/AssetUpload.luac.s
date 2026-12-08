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
       76 JUMPIFNOT                        R12 ; [+54]
       77 GETUPVAL                         R12 3
       78 GETTABLEKS                       R12 R12 K14 ["createElement"]
       80 GETUPVAL                         R13 4
       81 DUPTABLE                         R14 K35 [{["title"], ["titleHeight"] = 24, ["titlePadding"] = 12, ["Position"], ["Size"], ["AssetType"], ["AllowedBundleTypeSettings"], ["CameraPreset"]}]
       82 GETTABLEKS                       R15 R1 K36 ["assetName"]
       84 SETTABLEKS                       R15 R14 K27 ["title"]
       86 GETIMPORT                        R15 K39 [UDim2.new]
       88 LOADK                            R16 K40 [0.5]
       89 LOADN                            R17 -75
       90 LOADN                            R18 0
       91 LOADN                            R19 48
       92 CALL                             R15 4 1
       93 SETTABLEKS                       R15 R14 K32 ["Position"]
       95 GETIMPORT                        R15 K39 [UDim2.new]
       97 LOADN                            R16 0
       98 LOADN                            R17 150
       99 LOADN                            R18 0
      100 MOVE                             R19 R7
      101 CALL                             R15 4 1
      102 SETTABLEKS                       R15 R14 K20 ["Size"]
      104 GETTABLEKS                       R15 R1 K3 ["assetTypeEnum"]
      106 SETTABLEKS                       R15 R14 K11 ["AssetType"]
      108 GETUPVAL                         R16 0
      109 GETTABLEKS                       R16 R16 K41 ["isUGCBundleType"]
      111 GETTABLEKS                       R17 R1 K3 ["assetTypeEnum"]
      113 CALL                             R16 1 1
      114 JUMPIFNOT                        R16 ; [+3]
      115 GETTABLEKS                       R15 R1 K42 ["allowedBundleTypeSettings"]
      117 JUMP                             ; [+1]
      118 LOADNIL                          R15
      119 SETTABLEKS                       R15 R14 K33 ["AllowedBundleTypeSettings"]
      121 GETUPVAL                         R16 5
      122 CALL                             R16 0 1
      123 JUMPIFNOT                        R16 ; [+3]
      124 GETTABLEKS                       R15 R1 K43 ["thumbnailCameraPreset"]
      126 JUMP                             ; [+1]
      127 LOADNIL                          R15
      128 SETTABLEKS                       R15 R14 K34 ["CameraPreset"]
      130 CALL                             R12 2 1
      131 SETTABLEKS                       R12 R11 K7 ["ModelPreview"]
      133 MOVE                             R12 R6
      134 JUMPIFNOT                        R12 ; [+44]
      135 GETUPVAL                         R12 3
      136 GETTABLEKS                       R12 R12 K14 ["createElement"]
      138 LOADK                            R13 K44 ["ImageLabel"]
      139 DUPTABLE                         R14 K48 [{["Position"], ["Size"], ["Image"], ["ScaleType"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      140 GETIMPORT                        R15 K39 [UDim2.new]
      142 LOADK                            R16 K40 [0.5]
      143 LOADN                            R17 -75
      144 LOADN                            R18 0
      145 LOADN                            R19 48
      146 CALL                             R15 4 1
      147 SETTABLEKS                       R15 R14 K32 ["Position"]
      149 GETIMPORT                        R15 K39 [UDim2.new]
      151 LOADN                            R16 0
      152 LOADN                            R17 150
      153 LOADN                            R18 0
      154 LOADN                            R19 150
      155 CALL                             R15 4 1
      156 SETTABLEKS                       R15 R14 K20 ["Size"]
      158 MOVE                             R15 R4
      159 JUMPIF                           R15 ; [+8]
      160 GETUPVAL                         R15 0
      161 GETTABLEKS                       R15 R15 K49 ["getResultThumbnail"]
      163 GETTABLEKS                       R16 R1 K50 ["assetId"]
      165 GETTABLEKS                       R17 R1 K51 ["iconFile"]
      167 CALL                             R15 2 1
      168 SETTABLEKS                       R15 R14 K45 ["Image"]
      170 JUMPIFEQKNIL                     R4 ; [+4]
      172 GETIMPORT                        R15 K53 [Enum.ScaleType.Fit]
      174 JUMP                             ; [+1]
      175 LOADNIL                          R15
      176 SETTABLEKS                       R15 R14 K46 ["ScaleType"]
      178 CALL                             R12 2 1
      179 SETTABLEKS                       R12 R11 K24 ["ThumbnailPreview"]
      181 GETUPVAL                         R12 3
      182 GETTABLEKS                       R12 R12 K14 ["createElement"]
      184 GETUPVAL                         R13 6
      185 DUPTABLE                         R14 K58 [{"loadingText", "loadingTime", "holdPercent", "onFinish"}]
      186 GETUPVAL                         R16 0
      187 GETTABLEKS                       R16 R16 K41 ["isUGCBundleType"]
      189 GETTABLEKS                       R17 R1 K3 ["assetTypeEnum"]
      191 CALL                             R16 1 1
      192 JUMPIF                           R16 ; [+2]
      193 LOADK                            R15 K59 ["Uploading"]
      194 JUMP                             ; [+1]
      195 LOADNIL                          R15
      196 SETTABLEKS                       R15 R14 K54 ["loadingText"]
      198 GETUPVAL                         R16 0
      199 GETTABLEKS                       R16 R16 K41 ["isUGCBundleType"]
      201 GETTABLEKS                       R17 R1 K3 ["assetTypeEnum"]
      203 CALL                             R16 1 1
      204 JUMPIF                           R16 ; [+2]
      205 LOADK                            R15 K40 [0.5]
      206 JUMP                             ; [+1]
      207 LOADNIL                          R15
      208 SETTABLEKS                       R15 R14 K55 ["loadingTime"]
      210 GETUPVAL                         R16 0
      211 GETTABLEKS                       R16 R16 K41 ["isUGCBundleType"]
      213 GETTABLEKS                       R17 R1 K3 ["assetTypeEnum"]
      215 CALL                             R16 1 1
      216 JUMPIF                           R16 ; [+2]
      217 LOADK                            R15 K60 [0.92]
      218 JUMP                             ; [+1]
      219 LOADNIL                          R15
      220 SETTABLEKS                       R15 R14 K56 ["holdPercent"]
      222 GETUPVAL                         R16 0
      223 GETTABLEKS                       R16 R16 K41 ["isUGCBundleType"]
      225 GETTABLEKS                       R17 R1 K3 ["assetTypeEnum"]
      227 CALL                             R16 1 1
      228 JUMPIFNOT                        R16 ; [+3]
      229 GETTABLEKS                       R15 R1 K61 ["onNext"]
      231 JUMP                             ; [+8]
      232 GETTABLEKS                       R16 R1 K62 ["uploadSucceeded"]
      234 JUMPIFEQKNIL                     R16 ; [+4]
      236 GETTABLEKS                       R15 R1 K61 ["onNext"]
      238 JUMPIF                           R15 ; [+1]
      239 LOADNIL                          R15
      240 SETTABLEKS                       R15 R14 K57 ["onFinish"]
      242 CALL                             R12 2 1
      243 SETTABLEKS                       R12 R11 K25 ["LoadingBar"]
      245 CALL                             R8 3 -1
      246 RETURN                           R8 -1

PROTO_2:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 DUPTABLE                         R2 K11 [{"uploadSucceeded", "instances", "assetId", "assetName", "screenFlowType", "animationPackType", "assetTypeEnum", "thumbnailStatus", "iconFile", "allowedBundleTypeSettings", "thumbnailCameraPreset"}]
        6 GETTABLEKS                       R3 R0 K0 ["uploadSucceeded"]
        8 SETTABLEKS                       R3 R2 K0 ["uploadSucceeded"]
       10 GETTABLEKS                       R3 R0 K1 ["instances"]
       12 SETTABLEKS                       R3 R2 K1 ["instances"]
       14 GETTABLEKS                       R3 R0 K2 ["assetId"]
       16 SETTABLEKS                       R3 R2 K2 ["assetId"]
       18 GETTABLEKS                       R4 R0 K12 ["changed"]
       20 JUMPIFNOT                        R4 ; [+5]
       21 GETTABLEKS                       R3 R0 K12 ["changed"]
       23 GETTABLEKS                       R3 R3 K13 ["AssetConfigName"]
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
       63 RETURN                           R2 1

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
       87 GETTABLEKS                       R18 R2 K25 ["PureComponent"]
       89 LOADK                            R20 K26 ["AssetUpload"]
       90 NAMECALL                         R18 R18 K27 ["extend"]
       92 CALL                             R18 2 1
       93 DUPCLOSURE                       R19 K28 [PROTO_0]
       94 SETTABLEKS                       R19 R18 K29 ["init"]
       96 DUPCLOSURE                       R19 K30 [PROTO_1]
       97 CAPTURE                          VAL R8
       98 CAPTURE                          VAL R13
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R2
      101 CAPTURE                          VAL R16
      102 CAPTURE                          VAL R17
      103 CAPTURE                          VAL R15
      104 SETTABLEKS                       R19 R18 K31 ["render"]
      106 DUPCLOSURE                       R19 K32 [PROTO_2]
      107 CAPTURE                          VAL R17
      108 DUPCLOSURE                       R20 K33 [PROTO_4]
      109 CAPTURE                          VAL R10
      110 CAPTURE                          VAL R6
      111 MOVE                             R21 R12
      112 DUPTABLE                         R22 K35 [{"Stylizer"}]
      113 GETTABLEKS                       R23 R11 K34 ["Stylizer"]
      115 SETTABLEKS                       R23 R22 K34 ["Stylizer"]
      117 CALL                             R21 1 1
      118 MOVE                             R22 R18
      119 CALL                             R21 1 1
      120 MOVE                             R18 R21
      121 GETTABLEKS                       R21 R3 K36 ["connect"]
      123 MOVE                             R22 R19
      124 MOVE                             R23 R20
      125 CALL                             R21 2 1
      126 MOVE                             R22 R18
      127 CALL                             R21 1 -1
      128 RETURN                           R21 -1
