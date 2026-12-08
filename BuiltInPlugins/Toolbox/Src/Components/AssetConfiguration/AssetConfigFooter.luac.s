PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["toggleOverride"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["props"]
        6 GETTABLEKS                       R1 R1 K2 ["currentTab"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["normalizeAnimationAssetIdInput"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 MOVE                             R0 R1
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["props"]
        9 GETTABLEKS                       R1 R1 K2 ["validateAnimation"]
       11 JUMPIFNOT                        R1 ; [+18]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K1 ["props"]
       15 GETTABLEKS                       R1 R1 K2 ["validateAnimation"]
       17 DUPTABLE                         R2 K5 [{"networkInterface", "assetId"}]
       18 GETUPVAL                         R3 1
       19 GETTABLEKS                       R3 R3 K1 ["props"]
       21 GETTABLEKS                       R3 R3 K6 ["Network"]
       23 GETTABLEKS                       R3 R3 K3 ["networkInterface"]
       25 SETTABLEKS                       R3 R2 K3 ["networkInterface"]
       27 SETTABLEKS                       R0 R2 K4 ["assetId"]
       29 CALL                             R1 1 0
       30 GETUPVAL                         R1 1
       31 DUPTABLE                         R3 K8 [{"animationId"}]
       32 SETTABLEKS                       R0 R3 K7 ["animationId"]
       34 NAMECALL                         R1 R1 K9 ["setState"]
       36 CALL                             R1 2 0
       37 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["TryPublish"]
        5 JUMPIFNOT                        R0 ; [+11]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K1 ["TryPublish"]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K2 ["state"]
       14 GETTABLEKS                       R1 R1 K3 ["animationId"]
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_3:
        0 LOADB                            R2 1
        1 SETTABLEKS                       R2 R0 K0 ["hideInvalidAnimationID"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          VAL R0
        6 SETTABLEKS                       R2 R0 K1 ["onFlowButtonActivated"]
        8 DUPTABLE                         R2 K6 [{["animationId"] = "", ["disablePublish"] = False}]
        9 SETTABLEKS                       R2 R0 K7 ["state"]
       11 NEWCLOSURE                       R2 P1
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R2 R0 K8 ["onAnimationIDChanged"]
       16 NEWCLOSURE                       R2 P2
       17 CAPTURE                          VAL R0
       18 SETTABLEKS                       R2 R0 K9 ["onPublishActivated"]
       20 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R3 R0 K0 ["state"]
        2 JUMPIFEQ                         R2 R3 ; [+3]
        4 LOADB                            R3 1
        5 RETURN                           R3 1
        6 GETUPVAL                         R3 0
        7 JUMPIFNOT                        R3 ; [+33]
        8 GETTABLEKS                       R3 R0 K1 ["hideInvalidAnimationID"]
       10 GETTABLEKS                       R4 R2 K2 ["animationId"]
       12 JUMPIFNOTEQKS                    R4 K3 [""] ; [+5]
       14 LOADB                            R4 1
       15 SETTABLEKS                       R4 R0 K1 ["hideInvalidAnimationID"]
       17 JUMP                             ; [+17]
       18 GETTABLEKS                       R4 R1 K4 ["validateAnimationSucceeded"]
       20 JUMPIF                           R4 ; [+12]
       21 GETTABLEKS                       R6 R1 K5 ["AssetId"]
       23 FASTCALL1                        TOSTRING R6 ; [+2]
       24 GETIMPORT                        R5 K7 [tostring]
       26 CALL                             R5 1 1
       27 GETTABLEKS                       R6 R2 K2 ["animationId"]
       29 JUMPIFEQ                         R5 R6 ; [+2]
       31 LOADB                            R4 0 +1
       32 LOADB                            R4 1
       33 SETTABLEKS                       R4 R0 K1 ["hideInvalidAnimationID"]
       35 GETTABLEKS                       R4 R0 K1 ["hideInvalidAnimationID"]
       37 JUMPIFEQ                         R3 R4 ; [+3]
       39 LOADB                            R4 1
       40 RETURN                           R4 1
       41 GETUPVAL                         R3 1
       42 GETTABLEKS                       R3 R3 K8 ["deepEqual"]
       44 MOVE                             R4 R1
       45 GETTABLEKS                       R5 R0 K9 ["props"]
       47 CALL                             R3 2 1
       48 JUMPIFNOT                        R3 ; [+2]
       49 LOADB                            R3 0
       50 RETURN                           R3 1
       51 LOADB                            R3 1
       52 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+6]
        3 GETTABLEKS                       R2 R0 K1 ["props"]
        5 GETTABLEKS                       R2 R2 K2 ["uploadFee"]
        7 ORK                              R1 R2 K0 [0]
        8 RETURN                           R1 1
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K3 ["getSubmitTotal"]
       12 GETTABLEKS                       R2 R0 K1 ["props"]
       14 GETTABLEKS                       R2 R2 K2 ["uploadFee"]
       16 GETTABLEKS                       R3 R0 K1 ["props"]
       18 GETTABLEKS                       R3 R3 K4 ["publishOnApprovalFee"]
       20 CALL                             R1 2 -1
       21 RETURN                           R1 -1

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R2 K1 ["Localization"]
        4 LOADK                            R4 K2 ["AssetConfigFooter"]
        5 LOADK                            R5 K3 ["UploadFeeWithRobuxIcon"]
        6 DUPTABLE                         R6 K5 [{"price"}]
        7 GETUPVAL                         R8 0
        8 MOVE                             R9 R1
        9 CONCAT                           R7 R8 R9
       10 SETTABLEKS                       R7 R6 K4 ["price"]
       12 NAMECALL                         R2 R2 K6 ["getText"]
       14 CALL                             R2 4 -1
       15 RETURN                           R2 -1

PROTO_7:
        0 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnPublishButtonHover"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnPublishButtonHover"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R3 K2 ["Stylizer"]
        8 GETTABLEKS                       R4 R1 K3 ["Size"]
       10 GETTABLEKS                       R5 R1 K4 ["LayoutOrder"]
       12 GETTABLEKS                       R6 R1 K5 ["TryPublish"]
       14 GETTABLEKS                       R7 R1 K6 ["TryCancel"]
       16 GETTABLEKS                       R8 R3 K7 ["footer"]
       18 GETTABLEKS                       R9 R1 K8 ["CanSave"]
       20 GETTABLEKS                       R10 R1 K9 ["screenFlowType"]
       22 GETTABLEKS                       R11 R1 K10 ["assetTypeEnum"]
       24 GETTABLEKS                       R12 R1 K11 ["currentTab"]
       26 GETTABLEKS                       R13 R1 K12 ["validateAnimationSucceeded"]
       28 MOVE                             R14 R13
       29 JUMPIF                           R14 ; [+6]
       30 GETTABLEKS                       R15 R2 K13 ["animationId"]
       32 JUMPIFEQKS                       R15 K14 [""] ; [+2]
       34 LOADB                            R14 0 +1
       35 LOADB                            R14 1
       36 GETUPVAL                         R15 0
       37 JUMPIFNOT                        R15 ; [+2]
       38 GETTABLEKS                       R14 R0 K15 ["hideInvalidAnimationID"]
       40 GETUPVAL                         R15 1
       41 GETTABLEKS                       R15 R15 K16 ["queryParam"]
       43 MOVE                             R16 R10
       44 MOVE                             R17 R11
       45 GETUPVAL                         R18 1
       46 GETTABLEKS                       R18 R18 K17 ["keys"]
       48 GETTABLEKS                       R18 R18 K18 ["SHOW_OVERRIDE_BUTTON"]
       50 CALL                             R15 3 1
       51 GETUPVAL                         R16 2
       52 CALL                             R16 0 1
       53 JUMPIFNOT                        R16 ; [+5]
       54 GETUPVAL                         R16 3
       55 GETTABLEKS                       R16 R16 K19 ["isAvatarItemUpdateSupported"]
       57 MOVE                             R17 R11
       58 CALL                             R16 1 1
       59 OR                               R17 R15 R16
       60 LOADNIL                          R18
       61 GETUPVAL                         R19 4
       62 MOVE                             R21 R12
       63 NAMECALL                         R19 R19 K20 ["isOverride"]
       65 CALL                             R19 2 1
       66 JUMPIFNOT                        R19 ; [+9]
       67 GETTABLEKS                       R19 R1 K21 ["Localization"]
       69 LOADK                            R21 K22 ["AssetConfigFooter"]
       70 LOADK                            R22 K23 ["NewAsset"]
       71 NAMECALL                         R19 R19 K24 ["getText"]
       73 CALL                             R19 3 1
       74 MOVE                             R18 R19
       75 JUMP                             ; [+8]
       76 GETTABLEKS                       R19 R1 K21 ["Localization"]
       78 LOADK                            R21 K22 ["AssetConfigFooter"]
       79 LOADK                            R22 K25 ["Override"]
       80 NAMECALL                         R19 R19 K24 ["getText"]
       82 CALL                             R19 3 1
       83 MOVE                             R18 R19
       84 MOVE                             R20 R16
       85 JUMPIFNOT                        R20 ; [+10]
       86 GETUPVAL                         R21 4
       87 MOVE                             R23 R12
       88 NAMECALL                         R21 R21 K20 ["isOverride"]
       90 CALL                             R21 2 1
       91 NOT                              R20 R21
       92 JUMPIFNOT                        R20 ; [+3]
       93 GETTABLEKS                       R21 R1 K26 ["assetTypeValidationSucceeded"]
       95 NOT                              R20 R21
       96 NOT                              R19 R20
       97 LOADB                            R20 0
       98 GETIMPORT                        R21 K30 [Enum.AssetType.Animation]
      100 JUMPIFNOTEQ                      R11 R21 ; [+6]
      102 GETUPVAL                         R20 4
      103 MOVE                             R22 R12
      104 NAMECALL                         R20 R20 K20 ["isOverride"]
      106 CALL                             R20 2 1
      107 MOVE                             R21 R20
      108 JUMPIFNOT                        R21 ; [+11]
      109 GETUPVAL                         R22 5
      110 GETTABLEKS                       R22 R22 K31 ["FLOW_TYPE"]
      112 GETTABLEKS                       R22 R22 K32 ["DOWNLOAD_FLOW"]
      114 GETTABLEKS                       R23 R1 K9 ["screenFlowType"]
      116 JUMPIFEQ                         R22 R23 ; [+2]
      118 LOADB                            R21 0 +1
      119 LOADB                            R21 1
      120 GETTABLEKS                       R22 R1 K33 ["AssetId"]
      122 JUMPIF                           R22 ; [+2]
      123 GETTABLEKS                       R22 R2 K34 ["animationID"]
      125 LOADB                            R23 0
      126 MOVE                             R24 R9
      127 JUMPIFNOT                        R24 ; [+3]
      128 GETTABLEKS                       R25 R2 K35 ["disablePublish"]
      130 NOT                              R24 R25
      131 JUMPIFNOT                        R21 ; [+15]
      132 JUMPIF                           R9 ; [+2]
      133 MOVE                             R24 R13
      134 JUMP                             ; [+2]
      135 JUMPIF                           R13 ; [+1]
      136 LOADB                            R24 0
      137 JUMPIFNOT                        R22 ; [+9]
      138 GETIMPORT                        R25 K38 [utf8.len]
      140 MOVE                             R26 R22
      141 CALL                             R25 1 1
      142 LOADN                            R26 32
      143 JUMPIFLT                         R26 R25 ; [+2]
      145 LOADB                            R23 0 +1
      146 LOADB                            R23 1
      147 LOADNIL                          R25
      148 JUMPIFNOT                        R21 ; [+9]
      149 GETTABLEKS                       R26 R1 K21 ["Localization"]
      151 LOADK                            R28 K39 ["Common"]
      152 LOADK                            R29 K40 ["Import"]
      153 NAMECALL                         R26 R26 K24 ["getText"]
      155 CALL                             R26 3 1
      156 MOVE                             R25 R26
      157 JUMP                             ; [+8]
      158 GETTABLEKS                       R26 R1 K21 ["Localization"]
      160 LOADK                            R28 K39 ["Common"]
      161 LOADK                            R29 K41 ["Save"]
      162 NAMECALL                         R26 R26 K24 ["getText"]
      164 CALL                             R26 3 1
      165 MOVE                             R25 R26
      166 GETUPVAL                         R26 3
      167 GETTABLEKS                       R26 R26 K42 ["isCatalogAsset"]
      169 MOVE                             R27 R11
      170 CALL                             R26 1 1
      171 JUMPIF                           R26 ; [+5]
      172 GETUPVAL                         R26 3
      173 GETTABLEKS                       R26 R26 K43 ["isUGCBundleType"]
      175 MOVE                             R27 R11
      176 CALL                             R26 1 1
      177 GETUPVAL                         R27 5
      178 GETTABLEKS                       R27 R27 K31 ["FLOW_TYPE"]
      180 GETTABLEKS                       R27 R27 K44 ["UPLOAD_FLOW"]
      182 JUMPIFNOTEQ                      R10 R27 ; [+33]
      184 JUMPIFNOT                        R26 ; [+31]
      185 GETTABLEKS                       R27 R1 K45 ["isUploadFeeEnabled"]
      187 JUMPIFNOT                        R27 ; [+16]
      188 NAMECALL                         R27 R0 K46 ["getSubmitTotal"]
      190 CALL                             R27 1 1
      191 LOADN                            R28 0
      192 JUMPIFNOTLT                      R28 R27 ; [+6]
      194 MOVE                             R30 R27
      195 NAMECALL                         R28 R0 K47 ["getUploadFeeWithRobuxIcon"]
      197 CALL                             R28 2 1
      198 MOVE                             R25 R28
      199 GETTABLEKS                       R28 R1 K48 ["canAffordUploadFee"]
      201 JUMPIF                           R28 ; [+14]
      202 LOADB                            R24 0
      203 JUMP                             ; [+12]
      204 GETTABLEKS                       R27 R1 K45 ["isUploadFeeEnabled"]
      206 JUMPIFEQKNIL                     R27 ; [+8]
      208 GETUPVAL                         R27 6
      209 CALL                             R27 0 1
      210 JUMPIFNOT                        R27 ; [+5]
      211 GETTABLEKS                       R27 R1 K45 ["isUploadFeeEnabled"]
      213 JUMPIFNOTEQKB                    R27 FALSE ; [+2]
      215 LOADB                            R24 0
      216 LOADB                            R27 0
      217 GETTABLEKS                       R29 R1 K49 ["avatarAssetCurrentIndex"]
      219 FASTCALL1                        TYPE R29 ; [+2]
      220 GETIMPORT                        R28 K51 [type]
      222 CALL                             R28 1 1
      223 JUMPIFNOTEQKS                    R28 K52 ["number"] ; [+17]
      225 LOADB                            R27 0
      226 GETTABLEKS                       R29 R1 K53 ["avatarAssetTotalCount"]
      228 FASTCALL1                        TYPE R29 ; [+2]
      229 GETIMPORT                        R28 K51 [type]
      231 CALL                             R28 1 1
      232 JUMPIFNOTEQKS                    R28 K52 ["number"] ; [+8]
      234 GETTABLEKS                       R28 R1 K53 ["avatarAssetTotalCount"]
      236 LOADN                            R29 1
      237 JUMPIFLT                         R29 R28 ; [+2]
      239 LOADB                            R27 0 +1
      240 LOADB                            R27 1
      241 JUMPIFNOT                        R27 ; [+7]
      242 GETTABLEKS                       R30 R1 K49 ["avatarAssetCurrentIndex"]
      244 GETTABLEKS                       R31 R1 K53 ["avatarAssetTotalCount"]
      246 DIV                              R29 R30 R31
      247 MULK                             R28 R29 K54 [100]
      248 JUMPIF                           R28 ; [+1]
      249 LOADN                            R28 0
      250 JUMPIFNOT                        R27 ; [+7]
      251 GETTABLEKS                       R30 R1 K49 ["avatarAssetCurrentIndex"]
      253 FASTCALL1                        MATH_FLOOR R30 ; [+2]
      254 GETIMPORT                        R29 K57 [math.floor]
      256 CALL                             R29 1 1
      257 JUMPIF                           R29 ; [+1]
      258 LOADN                            R29 0
      259 JUMPIFNOT                        R27 ; [+7]
      260 GETTABLEKS                       R31 R1 K53 ["avatarAssetTotalCount"]
      262 FASTCALL1                        MATH_FLOOR R31 ; [+2]
      263 GETIMPORT                        R30 K57 [math.floor]
      265 CALL                             R30 1 1
      266 JUMPIF                           R30 ; [+1]
      267 LOADN                            R30 0
      268 JUMPIFNOT                        R27 ; [+23]
      269 GETTABLEKS                       R31 R1 K21 ["Localization"]
      271 LOADK                            R33 K58 ["General"]
      272 LOADK                            R34 K59 ["AssetXOutOfY"]
      273 DUPTABLE                         R35 K62 [{"current", "total"}]
      274 FASTCALL1                        TOSTRING R29 ; [+3]
      275 MOVE                             R37 R29
      276 GETIMPORT                        R36 K64 [tostring]
      278 CALL                             R36 1 1
      279 SETTABLEKS                       R36 R35 K60 ["current"]
      281 FASTCALL1                        TOSTRING R30 ; [+3]
      282 MOVE                             R37 R30
      283 GETIMPORT                        R36 K64 [tostring]
      285 CALL                             R36 1 1
      286 SETTABLEKS                       R36 R35 K61 ["total"]
      288 NAMECALL                         R31 R31 K24 ["getText"]
      290 CALL                             R31 4 1
      291 JUMPIF                           R31 ; [+1]
      292 LOADK                            R31 K14 [""]
      293 GETUPVAL                         R32 7
      294 GETTABLEKS                       R32 R32 K65 ["new"]
      296 CALL                             R32 0 1
      297 NAMECALL                         R33 R0 K46 ["getSubmitTotal"]
      299 CALL                             R33 1 1
      300 GETUPVAL                         R35 5
      301 GETTABLEKS                       R35 R35 K31 ["FLOW_TYPE"]
      303 GETTABLEKS                       R35 R35 K44 ["UPLOAD_FLOW"]
      305 JUMPIFNOTEQ                      R10 R35 ; [+16]
      307 JUMPIFNOT                        R26 ; [+14]
      308 GETTABLEKS                       R35 R1 K45 ["isUploadFeeEnabled"]
      310 JUMPIFNOT                        R35 ; [+11]
      311 LOADN                            R35 0
      312 JUMPIFNOTLT                      R35 R33 ; [+9]
      314 GETUPVAL                         R35 8
      315 FASTCALL1                        TOSTRING R33 ; [+3]
      316 MOVE                             R37 R33
      317 GETIMPORT                        R36 K64 [tostring]
      319 CALL                             R36 1 1
      320 CONCAT                           R34 R35 R36
      321 JUMPIF                           R34 ; [+1]
      322 MOVE                             R34 R25
      323 GETUPVAL                         R35 9
      324 GETTABLEKS                       R35 R35 K66 ["createElement"]
      326 GETUPVAL                         R36 10
      327 GETTABLEKS                       R36 R36 K67 ["View"]
      329 DUPTABLE                         R37 K70 [{["tag"] = "row flex-x-between align-y-center gap-small padding-x-medium", ["Size"], ["LayoutOrder"]}]
      330 SETTABLEKS                       R4 R37 K3 ["Size"]
      332 SETTABLEKS                       R5 R37 K4 ["LayoutOrder"]
      334 DUPTABLE                         R38 K74 [{"LeftContent", "AnimationImportRow", "ButtonsSection"}]
      335 GETUPVAL                         R39 9
      336 GETTABLEKS                       R39 R39 K66 ["createElement"]
      338 GETUPVAL                         R40 10
      339 GETTABLEKS                       R40 R40 K67 ["View"]
      341 DUPTABLE                         R41 K77 [{["tag"] = "row align-y-center fill gap-small", ["LayoutOrder"], ["Size"], ["AutomaticSize"]}]
      342 NAMECALL                         R42 R32 K78 ["getNextOrder"]
      344 CALL                             R42 1 1
      345 SETTABLEKS                       R42 R41 K4 ["LayoutOrder"]
      347 GETIMPORT                        R42 K81 [UDim2.fromScale]
      349 LOADN                            R43 0
      350 LOADN                            R44 1
      351 CALL                             R42 2 1
      352 SETTABLEKS                       R42 R41 K3 ["Size"]
      354 GETIMPORT                        R42 K83 [Enum.AutomaticSize.X]
      356 SETTABLEKS                       R42 R41 K76 ["AutomaticSize"]
      358 DUPTABLE                         R42 K86 [{"AnimationOverride", "AssetProgressRow"}]
      359 JUMPIFNOT                        R17 ; [+37]
      360 GETUPVAL                         R43 9
      361 GETTABLEKS                       R43 R43 K66 ["createElement"]
      363 GETUPVAL                         R44 10
      364 GETTABLEKS                       R44 R44 K67 ["View"]
      366 DUPTABLE                         R45 K88 [{["tag"] = "align-y-center fill auto-y"}]
      367 DUPTABLE                         R46 K90 [{"OverrideLink"}]
      368 GETUPVAL                         R47 9
      369 GETTABLEKS                       R47 R47 K66 ["createElement"]
      371 GETUPVAL                         R48 10
      372 GETTABLEKS                       R48 R48 K91 ["Text"]
      374 DUPTABLE                         R49 K93 [{"tag", "Text", "onActivated"}]
      375 LOADK                            R51 K94 ["auto-xy text-body-small text-wrap text-align-x-left text-align-y-center "]
      376 JUMPIFNOT                        R19 ; [+2]
      377 LOADK                            R52 K95 ["content-link"]
      378 JUMP                             ; [+1]
      379 LOADK                            R52 K96 ["content-muted"]
      380 CONCAT                           R50 R51 R52
      381 SETTABLEKS                       R50 R49 K68 ["tag"]
      383 SETTABLEKS                       R18 R49 K91 ["Text"]
      385 JUMPIFNOT                        R19 ; [+3]
      386 GETTABLEKS                       R50 R0 K97 ["onFlowButtonActivated"]
      388 JUMPIF                           R50 ; [+1]
      389 LOADNIL                          R50
      390 SETTABLEKS                       R50 R49 K92 ["onActivated"]
      392 CALL                             R47 2 1
      393 SETTABLEKS                       R47 R46 K89 ["OverrideLink"]
      395 CALL                             R43 3 1
      396 JUMPIF                           R43 ; [+1]
      397 LOADNIL                          R43
      398 SETTABLEKS                       R43 R42 K84 ["AnimationOverride"]
      400 JUMPIFNOT                        R27 ; [+65]
      401 GETUPVAL                         R43 9
      402 GETTABLEKS                       R43 R43 K66 ["createElement"]
      404 GETUPVAL                         R44 10
      405 GETTABLEKS                       R44 R44 K67 ["View"]
      407 DUPTABLE                         R45 K99 [{["tag"] = "row align-y-center"}]
      408 DUPTABLE                         R46 K102 [{"AssetProgressLabel", "AssetProgressBar"}]
      409 GETUPVAL                         R47 9
      410 GETTABLEKS                       R47 R47 K66 ["createElement"]
      412 GETUPVAL                         R48 10
      413 GETTABLEKS                       R48 R48 K91 ["Text"]
      415 DUPTABLE                         R49 K105 [{["tag"] = "auto-y text-title-small content-emphasis", ["Text"], ["Size"], ["LayoutOrder"] = 1}]
      416 SETTABLEKS                       R31 R49 K91 ["Text"]
      418 GETIMPORT                        R50 K106 [UDim2.new]
      420 LOADN                            R51 0
      421 LOADN                            R52 100
      422 LOADN                            R53 1
      423 LOADN                            R54 0
      424 CALL                             R50 4 1
      425 SETTABLEKS                       R50 R49 K3 ["Size"]
      427 CALL                             R47 2 1
      428 SETTABLEKS                       R47 R46 K100 ["AssetProgressLabel"]
      430 GETUPVAL                         R47 9
      431 GETTABLEKS                       R47 R47 K66 ["createElement"]
      433 GETUPVAL                         R48 10
      434 GETTABLEKS                       R48 R48 K107 ["Progress"]
      436 DUPTABLE                         R49 K113 [{["value"], ["size"], ["shape"], ["width"], ["LayoutOrder"] = 2}]
      437 ORK                              R50 R28 K114 [0]
      438 SETTABLEKS                       R50 R49 K108 ["value"]
      440 GETUPVAL                         R50 11
      441 GETTABLEKS                       R50 R50 K115 ["ProgressSize"]
      443 GETTABLEKS                       R50 R50 K116 ["Medium"]
      445 SETTABLEKS                       R50 R49 K109 ["size"]
      447 GETUPVAL                         R50 11
      448 GETTABLEKS                       R50 R50 K117 ["ProgressShape"]
      450 GETTABLEKS                       R50 R50 K118 ["Bar"]
      452 SETTABLEKS                       R50 R49 K110 ["shape"]
      454 GETIMPORT                        R50 K120 [UDim.new]
      456 LOADN                            R51 0
      457 LOADN                            R52 220
      458 CALL                             R50 2 1
      459 SETTABLEKS                       R50 R49 K111 ["width"]
      461 CALL                             R47 2 1
      462 SETTABLEKS                       R47 R46 K101 ["AssetProgressBar"]
      464 CALL                             R43 3 1
      465 JUMPIF                           R43 ; [+1]
      466 LOADNIL                          R43
      467 SETTABLEKS                       R43 R42 K85 ["AssetProgressRow"]
      469 CALL                             R39 3 1
      470 JUMPIF                           R39 ; [+13]
      471 GETUPVAL                         R39 9
      472 GETTABLEKS                       R39 R39 K66 ["createElement"]
      474 GETUPVAL                         R40 10
      475 GETTABLEKS                       R40 R40 K67 ["View"]
      477 DUPTABLE                         R41 K122 [{["tag"] = "size-0-0", ["LayoutOrder"]}]
      478 NAMECALL                         R42 R32 K78 ["getNextOrder"]
      480 CALL                             R42 1 1
      481 SETTABLEKS                       R42 R41 K4 ["LayoutOrder"]
      483 CALL                             R39 2 1
      484 SETTABLEKS                       R39 R38 K71 ["LeftContent"]
      486 JUMPIFNOT                        R21 ; [+103]
      487 GETUPVAL                         R39 9
      488 GETTABLEKS                       R39 R39 K66 ["createElement"]
      490 GETUPVAL                         R40 10
      491 GETTABLEKS                       R40 R40 K67 ["View"]
      493 DUPTABLE                         R41 K124 [{["tag"] = "row align-y-center gap-small auto-x", ["LayoutOrder"], ["Size"]}]
      494 NAMECALL                         R42 R32 K78 ["getNextOrder"]
      496 CALL                             R42 1 1
      497 SETTABLEKS                       R42 R41 K4 ["LayoutOrder"]
      499 GETIMPORT                        R42 K81 [UDim2.fromScale]
      501 LOADN                            R43 0
      502 LOADN                            R44 1
      503 CALL                             R42 2 1
      504 SETTABLEKS                       R42 R41 K3 ["Size"]
      506 DUPTABLE                         R42 K127 [{"InvalidAnimationLabel", "AnimationIdInput"}]
      507 JUMPIF                           R14 ; [+27]
      508 GETUPVAL                         R43 9
      509 GETTABLEKS                       R43 R43 K66 ["createElement"]
      511 GETUPVAL                         R44 10
      512 GETTABLEKS                       R44 R44 K91 ["Text"]
      514 DUPTABLE                         R45 K129 [{["tag"] = "text-caption-small text-align-y-center content-alert", ["Text"], ["Size"], ["LayoutOrder"] = 1}]
      515 GETTABLEKS                       R46 R1 K21 ["Localization"]
      517 LOADK                            R48 K130 ["AssetConfigAnimation"]
      518 LOADK                            R49 K131 ["InvalidAnimationID"]
      519 NAMECALL                         R46 R46 K24 ["getText"]
      521 CALL                             R46 3 1
      522 SETTABLEKS                       R46 R45 K91 ["Text"]
      524 GETIMPORT                        R46 K106 [UDim2.new]
      526 LOADN                            R47 0
      527 LOADN                            R48 96
      528 LOADN                            R49 1
      529 LOADN                            R50 0
      530 CALL                             R46 4 1
      531 SETTABLEKS                       R46 R45 K3 ["Size"]
      533 CALL                             R43 2 1
      534 JUMPIF                           R43 ; [+1]
      535 LOADNIL                          R43
      536 SETTABLEKS                       R43 R42 K125 ["InvalidAnimationLabel"]
      538 GETUPVAL                         R43 9
      539 GETTABLEKS                       R43 R43 K66 ["createElement"]
      541 GETUPVAL                         R44 10
      542 GETTABLEKS                       R44 R44 K132 ["TextInput"]
      544 DUPTABLE                         R45 K138 [{["LayoutOrder"] = 2, ["text"], ["onChanged"], ["label"] = "", ["placeholder"], ["hasError"], ["size"], ["width"]}]
      545 JUMPIFEQKNIL                     R22 ; [+7]
      547 FASTCALL1                        TOSTRING R22 ; [+3]
      548 MOVE                             R47 R22
      549 GETIMPORT                        R46 K64 [tostring]
      551 CALL                             R46 1 1
      552 JUMP                             ; [+1]
      553 LOADK                            R46 K14 [""]
      554 SETTABLEKS                       R46 R45 K133 ["text"]
      556 GETTABLEKS                       R46 R0 K139 ["onAnimationIDChanged"]
      558 SETTABLEKS                       R46 R45 K134 ["onChanged"]
      560 GETTABLEKS                       R46 R1 K21 ["Localization"]
      562 LOADK                            R48 K130 ["AssetConfigAnimation"]
      563 LOADK                            R49 K140 ["AnimationID"]
      564 NAMECALL                         R46 R46 K24 ["getText"]
      566 CALL                             R46 3 1
      567 SETTABLEKS                       R46 R45 K136 ["placeholder"]
      569 SETTABLEKS                       R23 R45 K137 ["hasError"]
      571 GETUPVAL                         R46 11
      572 GETTABLEKS                       R46 R46 K141 ["InputSize"]
      574 GETTABLEKS                       R46 R46 K142 ["Small"]
      576 SETTABLEKS                       R46 R45 K109 ["size"]
      578 GETIMPORT                        R46 K120 [UDim.new]
      580 LOADN                            R47 0
      581 LOADN                            R48 160
      582 CALL                             R46 2 1
      583 SETTABLEKS                       R46 R45 K111 ["width"]
      585 CALL                             R43 2 1
      586 SETTABLEKS                       R43 R42 K126 ["AnimationIdInput"]
      588 CALL                             R39 3 1
      589 JUMPIF                           R39 ; [+1]
      590 LOADNIL                          R39
      591 SETTABLEKS                       R39 R38 K72 ["AnimationImportRow"]
      593 GETUPVAL                         R39 9
      594 GETTABLEKS                       R39 R39 K66 ["createElement"]
      596 GETUPVAL                         R40 10
      597 GETTABLEKS                       R40 R40 K67 ["View"]
      599 DUPTABLE                         R41 K144 [{["tag"] = "row align-x-right align-y-center gap-small auto-xy", ["LayoutOrder"]}]
      600 NAMECALL                         R42 R32 K78 ["getNextOrder"]
      602 CALL                             R42 1 1
      603 SETTABLEKS                       R42 R41 K4 ["LayoutOrder"]
      605 DUPTABLE                         R42 K147 [{"PublishButton", "CancelButton"}]
      606 JUMPIF                           R24 ; [+104]
      607 GETUPVAL                         R43 9
      608 GETTABLEKS                       R43 R43 K66 ["createElement"]
      610 GETUPVAL                         R44 10
      611 GETTABLEKS                       R44 R44 K67 ["View"]
      613 DUPTABLE                         R45 K148 [{"Size", "AutomaticSize", "LayoutOrder"}]
      614 GETIMPORT                        R46 K150 [UDim2.fromOffset]
      616 LOADN                            R47 0
      617 LOADN                            R48 40
      618 CALL                             R46 2 1
      619 SETTABLEKS                       R46 R45 K3 ["Size"]
      621 GETIMPORT                        R46 K83 [Enum.AutomaticSize.X]
      623 SETTABLEKS                       R46 R45 K76 ["AutomaticSize"]
      625 NAMECALL                         R46 R32 K78 ["getNextOrder"]
      627 CALL                             R46 1 1
      628 SETTABLEKS                       R46 R45 K4 ["LayoutOrder"]
      630 DUPTABLE                         R46 K153 [{"DisabledButton", "HoverOverlay"}]
      631 GETUPVAL                         R47 9
      632 GETTABLEKS                       R47 R47 K66 ["createElement"]
      634 GETUPVAL                         R48 10
      635 GETTABLEKS                       R48 R48 K154 ["Button"]
      637 DUPTABLE                         R49 K158 [{["text"], ["variant"], ["onActivated"], ["isDisabled"] = True, ["size"]}]
      638 SETTABLEKS                       R34 R49 K133 ["text"]
      640 GETUPVAL                         R50 11
      641 GETTABLEKS                       R50 R50 K159 ["ButtonVariant"]
      643 GETTABLEKS                       R50 R50 K160 ["Emphasis"]
      645 SETTABLEKS                       R50 R49 K155 ["variant"]
      647 DUPCLOSURE                       R50 K161 [PROTO_7]
      648 SETTABLEKS                       R50 R49 K92 ["onActivated"]
      650 GETUPVAL                         R50 11
      651 GETTABLEKS                       R50 R50 K141 ["InputSize"]
      653 GETTABLEKS                       R50 R50 K142 ["Small"]
      655 SETTABLEKS                       R50 R49 K109 ["size"]
      657 CALL                             R47 2 1
      658 SETTABLEKS                       R47 R46 K151 ["DisabledButton"]
      660 GETTABLEKS                       R48 R1 K162 ["OnPublishButtonHover"]
      662 JUMPIFNOT                        R48 ; [+43]
      663 GETUPVAL                         R47 9
      664 GETTABLEKS                       R47 R47 K66 ["createElement"]
      666 LOADK                            R48 K163 ["Frame"]
      667 NEWTABLE                         R49 8 0
      669 GETIMPORT                        R50 K81 [UDim2.fromScale]
      671 LOADN                            R51 1
      672 LOADN                            R52 1
      673 CALL                             R50 2 1
      674 SETTABLEKS                       R50 R49 K3 ["Size"]
      676 GETIMPORT                        R50 K106 [UDim2.new]
      678 LOADN                            R51 0
      679 LOADN                            R52 0
      680 LOADN                            R53 0
      681 LOADN                            R54 0
      682 CALL                             R50 4 1
      683 SETTABLEKS                       R50 R49 K164 ["Position"]
      685 LOADN                            R50 1
      686 SETTABLEKS                       R50 R49 K165 ["BackgroundTransparency"]
      688 GETUPVAL                         R50 12
      689 GETTABLEKS                       R50 R50 K166 ["Event"]
      691 GETTABLEKS                       R50 R50 K167 ["MouseEnter"]
      693 NEWCLOSURE                       R51 P1
      694 CAPTURE                          VAL R1
      695 SETTABLE                         R51 R49 R50
      696 GETUPVAL                         R50 12
      697 GETTABLEKS                       R50 R50 K166 ["Event"]
      699 GETTABLEKS                       R50 R50 K168 ["MouseLeave"]
      701 NEWCLOSURE                       R51 P2
      702 CAPTURE                          VAL R1
      703 SETTABLE                         R51 R49 R50
      704 CALL                             R47 2 1
      705 JUMPIF                           R47 ; [+1]
      706 LOADNIL                          R47
      707 SETTABLEKS                       R47 R46 K152 ["HoverOverlay"]
      709 CALL                             R43 3 1
      710 JUMP                             ; [+58]
      711 GETUPVAL                         R43 9
      712 GETTABLEKS                       R43 R43 K66 ["createElement"]
      714 GETUPVAL                         R44 10
      715 GETTABLEKS                       R44 R44 K67 ["View"]
      717 DUPTABLE                         R45 K148 [{"Size", "AutomaticSize", "LayoutOrder"}]
      718 GETIMPORT                        R46 K150 [UDim2.fromOffset]
      720 LOADN                            R47 0
      721 LOADN                            R48 40
      722 CALL                             R46 2 1
      723 SETTABLEKS                       R46 R45 K3 ["Size"]
      725 GETIMPORT                        R46 K83 [Enum.AutomaticSize.X]
      727 SETTABLEKS                       R46 R45 K76 ["AutomaticSize"]
      729 NAMECALL                         R46 R32 K78 ["getNextOrder"]
      731 CALL                             R46 1 1
      732 SETTABLEKS                       R46 R45 K4 ["LayoutOrder"]
      734 DUPTABLE                         R46 K169 [{"Button"}]
      735 GETUPVAL                         R47 9
      736 GETTABLEKS                       R47 R47 K66 ["createElement"]
      738 GETUPVAL                         R48 10
      739 GETTABLEKS                       R48 R48 K154 ["Button"]
      741 DUPTABLE                         R49 K170 [{"text", "variant", "onActivated", "isDisabled", "size"}]
      742 SETTABLEKS                       R34 R49 K133 ["text"]
      744 GETUPVAL                         R50 11
      745 GETTABLEKS                       R50 R50 K159 ["ButtonVariant"]
      747 GETTABLEKS                       R50 R50 K160 ["Emphasis"]
      749 SETTABLEKS                       R50 R49 K155 ["variant"]
      751 GETTABLEKS                       R50 R0 K171 ["onPublishActivated"]
      753 SETTABLEKS                       R50 R49 K92 ["onActivated"]
      755 NOT                              R50 R24
      756 SETTABLEKS                       R50 R49 K156 ["isDisabled"]
      758 GETUPVAL                         R50 11
      759 GETTABLEKS                       R50 R50 K141 ["InputSize"]
      761 GETTABLEKS                       R50 R50 K142 ["Small"]
      763 SETTABLEKS                       R50 R49 K109 ["size"]
      765 CALL                             R47 2 1
      766 SETTABLEKS                       R47 R46 K154 ["Button"]
      768 CALL                             R43 3 1
      769 SETTABLEKS                       R43 R42 K145 ["PublishButton"]
      771 GETUPVAL                         R43 9
      772 GETTABLEKS                       R43 R43 K66 ["createElement"]
      774 GETUPVAL                         R44 10
      775 GETTABLEKS                       R44 R44 K67 ["View"]
      777 DUPTABLE                         R45 K148 [{"Size", "AutomaticSize", "LayoutOrder"}]
      778 GETIMPORT                        R46 K150 [UDim2.fromOffset]
      780 LOADN                            R47 0
      781 LOADN                            R48 40
      782 CALL                             R46 2 1
      783 SETTABLEKS                       R46 R45 K3 ["Size"]
      785 GETIMPORT                        R46 K83 [Enum.AutomaticSize.X]
      787 SETTABLEKS                       R46 R45 K76 ["AutomaticSize"]
      789 NAMECALL                         R46 R32 K78 ["getNextOrder"]
      791 CALL                             R46 1 1
      792 SETTABLEKS                       R46 R45 K4 ["LayoutOrder"]
      794 DUPTABLE                         R46 K169 [{"Button"}]
      795 GETUPVAL                         R47 9
      796 GETTABLEKS                       R47 R47 K66 ["createElement"]
      798 GETUPVAL                         R48 10
      799 GETTABLEKS                       R48 R48 K154 ["Button"]
      801 DUPTABLE                         R49 K172 [{"text", "variant", "onActivated", "size"}]
      802 GETTABLEKS                       R50 R1 K21 ["Localization"]
      804 LOADK                            R52 K58 ["General"]
      805 LOADK                            R53 K173 ["SearchOptionsCancel"]
      806 NAMECALL                         R50 R50 K24 ["getText"]
      808 CALL                             R50 3 1
      809 SETTABLEKS                       R50 R49 K133 ["text"]
      811 GETUPVAL                         R50 11
      812 GETTABLEKS                       R50 R50 K159 ["ButtonVariant"]
      814 GETTABLEKS                       R50 R50 K174 ["Standard"]
      816 SETTABLEKS                       R50 R49 K155 ["variant"]
      818 SETTABLEKS                       R7 R49 K92 ["onActivated"]
      820 GETUPVAL                         R50 11
      821 GETTABLEKS                       R50 R50 K141 ["InputSize"]
      823 GETTABLEKS                       R50 R50 K142 ["Small"]
      825 SETTABLEKS                       R50 R49 K109 ["size"]
      827 CALL                             R47 2 1
      828 SETTABLEKS                       R47 R46 K154 ["Button"]
      830 CALL                             R43 3 1
      831 SETTABLEKS                       R43 R42 K146 ["CancelButton"]
      833 CALL                             R39 3 1
      834 SETTABLEKS                       R39 R38 K73 ["ButtonsSection"]
      836 CALL                             R35 3 -1
      837 RETURN                           R35 -1

PROTO_11:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 DUPTABLE                         R2 K11 [{"currentTab", "instances", "screenFlowType", "assetTypeEnum", "isUploadFeeEnabled", "uploadFee", "canAffordUploadFee", "hasSubsequent", "isAvatarItemDialogFlowEnabled", "avatarAssetCurrentIndex", "avatarAssetTotalCount"}]
        6 GETTABLEKS                       R3 R0 K0 ["currentTab"]
        8 SETTABLEKS                       R3 R2 K0 ["currentTab"]
       10 GETTABLEKS                       R3 R0 K1 ["instances"]
       12 SETTABLEKS                       R3 R2 K1 ["instances"]
       14 GETTABLEKS                       R3 R0 K2 ["screenFlowType"]
       16 SETTABLEKS                       R3 R2 K2 ["screenFlowType"]
       18 GETTABLEKS                       R3 R0 K3 ["assetTypeEnum"]
       20 SETTABLEKS                       R3 R2 K3 ["assetTypeEnum"]
       22 GETTABLEKS                       R3 R0 K4 ["isUploadFeeEnabled"]
       24 SETTABLEKS                       R3 R2 K4 ["isUploadFeeEnabled"]
       26 GETTABLEKS                       R3 R0 K5 ["uploadFee"]
       28 SETTABLEKS                       R3 R2 K5 ["uploadFee"]
       30 GETTABLEKS                       R3 R0 K6 ["canAffordUploadFee"]
       32 SETTABLEKS                       R3 R2 K6 ["canAffordUploadFee"]
       34 GETTABLEKS                       R3 R0 K7 ["hasSubsequent"]
       36 SETTABLEKS                       R3 R2 K7 ["hasSubsequent"]
       38 GETTABLEKS                       R3 R0 K8 ["isAvatarItemDialogFlowEnabled"]
       40 SETTABLEKS                       R3 R2 K8 ["isAvatarItemDialogFlowEnabled"]
       42 GETTABLEKS                       R3 R0 K9 ["avatarAssetCurrentIndex"]
       44 SETTABLEKS                       R3 R2 K9 ["avatarAssetCurrentIndex"]
       46 GETTABLEKS                       R3 R0 K10 ["avatarAssetTotalCount"]
       48 SETTABLEKS                       R3 R2 K10 ["avatarAssetTotalCount"]
       50 GETTABLEKS                       R3 R0 K12 ["validateAnimationSucceeded"]
       52 SETTABLEKS                       R3 R2 K12 ["validateAnimationSucceeded"]
       54 GETTABLEKS                       R3 R0 K13 ["assetTypeValidationSucceeded"]
       56 SETTABLEKS                       R3 R2 K13 ["assetTypeValidationSucceeded"]
       58 RETURN                           R2 1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_14:
        0 DUPTABLE                         R1 K1 [{"toggleOverride"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["toggleOverride"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K2 ["validateAnimation"]
       11 RETURN                           R1 1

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
       20 GETTABLEKS                       R4 R1 K7 ["React"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["RoactRodux"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K5 [require]
       30 GETTABLEKS                       R6 R1 K9 ["Framework"]
       32 CALL                             R5 1 1
       33 GETTABLEKS                       R5 R5 K10 ["ContextServices"]
       35 GETTABLEKS                       R6 R5 K11 ["withContext"]
       37 GETIMPORT                        R7 K5 [require]
       39 GETTABLEKS                       R8 R0 K12 ["Src"]
       41 GETTABLEKS                       R8 R8 K10 ["ContextServices"]
       43 GETTABLEKS                       R8 R8 K13 ["NetworkContext"]
       45 CALL                             R7 1 1
       46 GETTABLEKS                       R8 R0 K12 ["Src"]
       48 GETTABLEKS                       R8 R8 K14 ["Util"]
       50 GETIMPORT                        R9 K5 [require]
       52 GETTABLEKS                       R10 R8 K15 ["Constants"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K5 [require]
       57 GETTABLEKS                       R11 R8 K16 ["LayoutOrderIterator"]
       59 CALL                             R10 1 1
       60 GETIMPORT                        R11 K5 [require]
       62 GETTABLEKS                       R12 R8 K17 ["ScreenSetup"]
       64 CALL                             R11 1 1
       65 GETIMPORT                        R12 K5 [require]
       67 GETTABLEKS                       R13 R8 K18 ["AssetConfigConstants"]
       69 CALL                             R12 1 1
       70 GETIMPORT                        R13 K5 [require]
       72 GETTABLEKS                       R14 R8 K19 ["AssetConfigUtil"]
       74 CALL                             R13 1 1
       75 GETIMPORT                        R14 K5 [require]
       77 GETTABLEKS                       R15 R1 K9 ["Framework"]
       79 CALL                             R14 1 1
       80 GETTABLEKS                       R14 R14 K14 ["Util"]
       82 GETIMPORT                        R15 K5 [require]
       84 GETTABLEKS                       R16 R1 K9 ["Framework"]
       86 CALL                             R15 1 1
       87 GETTABLEKS                       R15 R15 K14 ["Util"]
       89 GETTABLEKS                       R15 R15 K20 ["StyleModifier"]
       91 GETIMPORT                        R16 K5 [require]
       93 GETTABLEKS                       R17 R1 K9 ["Framework"]
       95 CALL                             R16 1 1
       96 GETTABLEKS                       R17 R16 K21 ["UI"]
       98 GETTABLEKS                       R18 R17 K22 ["Button"]
      100 GETTABLEKS                       R19 R17 K23 ["DEPRECATED_TextInput"]
      102 GETIMPORT                        R20 K5 [require]
      104 GETTABLEKS                       R21 R0 K12 ["Src"]
      106 GETTABLEKS                       R21 R21 K24 ["Types"]
      108 GETTABLEKS                       R21 R21 K25 ["ConfigTypes"]
      110 CALL                             R20 1 1
      111 GETTABLEKS                       R21 R0 K12 ["Src"]
      113 GETTABLEKS                       R21 R21 K26 ["Networking"]
      115 GETTABLEKS                       R21 R21 K27 ["Requests"]
      117 GETIMPORT                        R22 K5 [require]
      119 GETTABLEKS                       R23 R21 K28 ["ToggleOverrideRequest"]
      121 CALL                             R22 1 1
      122 GETIMPORT                        R23 K5 [require]
      124 GETTABLEKS                       R24 R21 K29 ["ValidateAnimationRequest"]
      126 CALL                             R23 1 1
      127 GETTABLEKS                       R24 R0 K12 ["Src"]
      129 GETTABLEKS                       R24 R24 K30 ["Components"]
      131 GETTABLEKS                       R24 R24 K31 ["AssetConfiguration"]
      133 GETIMPORT                        R25 K5 [require]
      135 GETTABLEKS                       R26 R24 K32 ["LinkButton"]
      137 CALL                             R25 1 1
      138 GETIMPORT                        R26 K5 [require]
      140 GETTABLEKS                       R27 R1 K33 ["Foundation"]
      142 CALL                             R26 1 1
      143 GETTABLEKS                       R27 R26 K34 ["Enums"]
      145 GETIMPORT                        R28 K5 [require]
      147 GETTABLEKS                       R29 R0 K12 ["Src"]
      149 GETTABLEKS                       R29 R29 K35 ["Flags"]
      151 GETTABLEKS                       R29 R29 K36 ["getFFlagToolboxPublishOnApproval"]
      153 CALL                             R28 1 1
      154 GETIMPORT                        R29 K5 [require]
      156 GETTABLEKS                       R30 R0 K12 ["Src"]
      158 GETTABLEKS                       R30 R30 K35 ["Flags"]
      160 GETTABLEKS                       R30 R30 K37 ["getFFlagEnableUpdateAvatarItem"]
      162 CALL                             R29 1 1
      163 GETIMPORT                        R30 K5 [require]
      165 GETTABLEKS                       R31 R0 K12 ["Src"]
      167 GETTABLEKS                       R31 R31 K35 ["Flags"]
      169 GETTABLEKS                       R31 R31 K38 ["getFFlagToolboxRemoveLegacyCatalogUpload"]
      171 CALL                             R30 1 1
      172 GETTABLEKS                       R31 R2 K39 ["Component"]
      174 LOADK                            R33 K40 ["AssetConfigFooter"]
      175 NAMECALL                         R31 R31 K41 ["extend"]
      177 CALL                             R31 2 1
      178 GETIMPORT                        R32 K43 [game]
      180 LOADK                            R34 K44 ["AssetConfigFixBadIdVerifyState"]
      181 NAMECALL                         R32 R32 K45 ["GetFastFlag"]
      183 CALL                             R32 2 1
      184 GETIMPORT                        R33 K48 [utf8.char]
      186 LOADK                            R34 K49 [57346]
      187 CALL                             R33 1 1
      188 DUPCLOSURE                       R34 K50 [PROTO_3]
      189 CAPTURE                          VAL R13
      190 SETTABLEKS                       R34 R31 K51 ["init"]
      192 DUPCLOSURE                       R34 K52 [PROTO_4]
      193 CAPTURE                          VAL R32
      194 CAPTURE                          VAL R14
      195 SETTABLEKS                       R34 R31 K53 ["shouldUpdate"]
      197 DUPCLOSURE                       R34 K54 [PROTO_5]
      198 CAPTURE                          VAL R28
      199 CAPTURE                          VAL R13
      200 SETTABLEKS                       R34 R31 K55 ["getSubmitTotal"]
      202 DUPCLOSURE                       R34 K56 [PROTO_6]
      203 CAPTURE                          VAL R33
      204 SETTABLEKS                       R34 R31 K57 ["getUploadFeeWithRobuxIcon"]
      206 DUPCLOSURE                       R34 K58 [PROTO_10]
      207 CAPTURE                          VAL R32
      208 CAPTURE                          VAL R11
      209 CAPTURE                          VAL R29
      210 CAPTURE                          VAL R13
      211 CAPTURE                          VAL R20
      212 CAPTURE                          VAL R12
      213 CAPTURE                          VAL R30
      214 CAPTURE                          VAL R10
      215 CAPTURE                          VAL R33
      216 CAPTURE                          VAL R3
      217 CAPTURE                          VAL R26
      218 CAPTURE                          VAL R27
      219 CAPTURE                          VAL R2
      220 SETTABLEKS                       R34 R31 K59 ["render"]
      222 DUPCLOSURE                       R34 K60 [PROTO_11]
      223 DUPCLOSURE                       R35 K61 [PROTO_14]
      224 CAPTURE                          VAL R22
      225 CAPTURE                          VAL R23
      226 MOVE                             R36 R6
      227 DUPTABLE                         R37 K65 [{"Stylizer", "Localization", "Network"}]
      228 GETTABLEKS                       R38 R5 K62 ["Stylizer"]
      230 SETTABLEKS                       R38 R37 K62 ["Stylizer"]
      232 GETTABLEKS                       R38 R5 K63 ["Localization"]
      234 SETTABLEKS                       R38 R37 K63 ["Localization"]
      236 SETTABLEKS                       R7 R37 K64 ["Network"]
      238 CALL                             R36 1 1
      239 MOVE                             R37 R31
      240 CALL                             R36 1 1
      241 MOVE                             R31 R36
      242 GETTABLEKS                       R36 R4 K66 ["connect"]
      244 MOVE                             R37 R34
      245 MOVE                             R38 R35
      246 CALL                             R36 2 1
      247 MOVE                             R37 R31
      248 CALL                             R36 1 -1
      249 RETURN                           R36 -1
