PROTO_0:
        0 DUPTABLE                         R2 K2 [{[1] = True}]
        1 SETTABLEKS                       R2 R0 K3 ["state"]
        3 RETURN                           R0 0

PROTO_1:
        0 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R1 K3 ["assetName"]
        8 GETUPVAL                         R5 0
        9 GETTABLEKS                       R5 R5 K4 ["createElement"]
       11 LOADK                            R6 K5 ["Frame"]
       12 DUPTABLE                         R7 K11 [{["BackgroundColor3"], ["BackgroundTransparency"] = 0, ["BorderSizePixel"] = 0, ["Size"]}]
       13 GETTABLEKS                       R8 R3 K12 ["uploadResult"]
       15 GETTABLEKS                       R8 R8 K13 ["background"]
       17 SETTABLEKS                       R8 R7 K6 ["BackgroundColor3"]
       19 GETTABLEKS                       R8 R1 K10 ["Size"]
       21 SETTABLEKS                       R8 R7 K10 ["Size"]
       23 DUPTABLE                         R8 K18 [{"ModelPreview", "LoadingResultSuccess", "LoadingResultFailure", "Footer"}]
       24 GETUPVAL                         R9 0
       25 GETTABLEKS                       R9 R9 K4 ["createElement"]
       27 GETUPVAL                         R10 1
       28 DUPTABLE                         R11 K25 [{["title"], ["titleHeight"] = 24, ["titlePadding"] = 12, ["Position"], ["Size"]}]
       29 SETTABLEKS                       R4 R11 K19 ["title"]
       31 GETIMPORT                        R12 K28 [UDim2.new]
       33 LOADK                            R13 K29 [0.5]
       34 LOADN                            R14 -75
       35 LOADN                            R15 0
       36 LOADN                            R16 48
       37 CALL                             R12 4 1
       38 SETTABLEKS                       R12 R11 K24 ["Position"]
       40 GETIMPORT                        R12 K31 [UDim2.fromOffset]
       42 LOADN                            R13 150
       43 LOADN                            R14 186
       44 CALL                             R12 2 1
       45 SETTABLEKS                       R12 R11 K10 ["Size"]
       47 CALL                             R9 2 1
       48 SETTABLEKS                       R9 R8 K14 ["ModelPreview"]
       50 GETTABLEKS                       R9 R1 K32 ["uploadSucceeded"]
       52 JUMPIFNOT                        R9 ; [+166]
       53 GETUPVAL                         R9 0
       54 GETTABLEKS                       R9 R9 K4 ["createElement"]
       56 LOADK                            R10 K5 ["Frame"]
       57 DUPTABLE                         R11 K34 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
       58 GETIMPORT                        R12 K31 [UDim2.fromOffset]
       60 LOADN                            R13 0
       61 LOADN                            R14 279
       62 CALL                             R12 2 1
       63 SETTABLEKS                       R12 R11 K24 ["Position"]
       65 GETIMPORT                        R12 K28 [UDim2.new]
       67 LOADN                            R13 1
       68 LOADN                            R14 0
       69 LOADN                            R15 1
       70 LOADN                            R16 -279
       71 CALL                             R12 4 1
       72 SETTABLEKS                       R12 R11 K10 ["Size"]
       74 DUPTABLE                         R12 K37 [{"Title", "Rows"}]
       75 GETUPVAL                         R13 0
       76 GETTABLEKS                       R13 R13 K4 ["createElement"]
       78 LOADK                            R14 K38 ["TextLabel"]
       79 DUPTABLE                         R15 K45 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"], ["Text"], ["Font"], ["TextColor3"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"]}]
       80 GETIMPORT                        R16 K28 [UDim2.new]
       82 LOADK                            R17 K29 [0.5]
       83 LOADN                            R18 -200
       84 LOADN                            R19 0
       85 LOADN                            R20 0
       86 CALL                             R16 4 1
       87 SETTABLEKS                       R16 R15 K24 ["Position"]
       89 GETIMPORT                        R16 K31 [UDim2.fromOffset]
       91 LOADN                            R17 400
       92 LOADN                            R18 36
       93 CALL                             R16 2 1
       94 SETTABLEKS                       R16 R15 K10 ["Size"]
       96 LOADK                            R18 K46 ["General"]
       97 LOADK                            R19 K47 ["SuccessfullyConverted"]
       98 NAMECALL                         R16 R2 K48 ["getText"]
      100 CALL                             R16 3 1
      101 SETTABLEKS                       R16 R15 K39 ["Text"]
      103 GETUPVAL                         R16 2
      104 GETTABLEKS                       R16 R16 K49 ["FONT"]
      106 SETTABLEKS                       R16 R15 K40 ["Font"]
      108 GETTABLEKS                       R16 R3 K12 ["uploadResult"]
      110 GETTABLEKS                       R16 R16 K50 ["successText"]
      112 SETTABLEKS                       R16 R15 K41 ["TextColor3"]
      114 GETUPVAL                         R16 2
      115 GETTABLEKS                       R16 R16 K51 ["FONT_SIZE_TITLE"]
      117 SETTABLEKS                       R16 R15 K42 ["TextSize"]
      119 GETIMPORT                        R16 K54 [Enum.TextXAlignment.Center]
      121 SETTABLEKS                       R16 R15 K43 ["TextXAlignment"]
      123 GETIMPORT                        R16 K55 [Enum.TextYAlignment.Center]
      125 SETTABLEKS                       R16 R15 K44 ["TextYAlignment"]
      127 CALL                             R13 2 1
      128 SETTABLEKS                       R13 R12 K35 ["Title"]
      130 GETUPVAL                         R13 0
      131 GETTABLEKS                       R13 R13 K4 ["createElement"]
      133 LOADK                            R14 K5 ["Frame"]
      134 DUPTABLE                         R15 K56 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"]}]
      135 GETIMPORT                        R16 K31 [UDim2.fromOffset]
      137 LOADN                            R17 400
      138 LOADN                            R18 72
      139 CALL                             R16 2 1
      140 SETTABLEKS                       R16 R15 K10 ["Size"]
      142 GETIMPORT                        R16 K28 [UDim2.new]
      144 LOADK                            R17 K29 [0.5]
      145 LOADN                            R18 -200
      146 LOADN                            R19 0
      147 LOADN                            R20 49
      148 CALL                             R16 4 1
      149 SETTABLEKS                       R16 R15 K24 ["Position"]
      151 DUPTABLE                         R16 K59 [{"UIListLayout", "ModerationMessage"}]
      152 GETUPVAL                         R17 0
      153 GETTABLEKS                       R17 R17 K4 ["createElement"]
      155 LOADK                            R18 K57 ["UIListLayout"]
      156 DUPTABLE                         R19 K62 [{"Padding", "SortOrder"}]
      157 GETIMPORT                        R20 K64 [UDim.new]
      159 LOADN                            R21 0
      160 LOADN                            R22 12
      161 CALL                             R20 2 1
      162 SETTABLEKS                       R20 R19 K60 ["Padding"]
      164 GETIMPORT                        R20 K66 [Enum.SortOrder.LayoutOrder]
      166 SETTABLEKS                       R20 R19 K61 ["SortOrder"]
      168 CALL                             R17 2 1
      169 SETTABLEKS                       R17 R16 K57 ["UIListLayout"]
      171 GETUPVAL                         R17 0
      172 GETTABLEKS                       R17 R17 K4 ["createElement"]
      174 LOADK                            R18 K38 ["TextLabel"]
      175 DUPTABLE                         R19 K67 [{["BackgroundTransparency"] = 1, ["Font"], ["Text"], ["TextColor3"], ["TextSize"], ["Size"], ["TextYAlignment"], ["LayoutOrder"] = 0}]
      176 GETUPVAL                         R20 2
      177 GETTABLEKS                       R20 R20 K49 ["FONT"]
      179 SETTABLEKS                       R20 R19 K40 ["Font"]
      181 LOADK                            R22 K46 ["General"]
      182 LOADK                            R23 K68 ["YouMayFindPackagesInToolbox"]
      183 NAMECALL                         R20 R2 K48 ["getText"]
      185 CALL                             R20 3 1
      186 SETTABLEKS                       R20 R19 K39 ["Text"]
      188 GETTABLEKS                       R20 R3 K12 ["uploadResult"]
      190 GETTABLEKS                       R20 R20 K69 ["text"]
      192 SETTABLEKS                       R20 R19 K41 ["TextColor3"]
      194 GETUPVAL                         R20 2
      195 GETTABLEKS                       R20 R20 K70 ["FONT_SIZE_MEDIUM"]
      197 SETTABLEKS                       R20 R19 K42 ["TextSize"]
      199 GETIMPORT                        R20 K28 [UDim2.new]
      201 LOADN                            R21 1
      202 LOADN                            R22 0
      203 LOADN                            R23 0
      204 LOADN                            R24 24
      205 CALL                             R20 4 1
      206 SETTABLEKS                       R20 R19 K10 ["Size"]
      208 GETIMPORT                        R20 K55 [Enum.TextYAlignment.Center]
      210 SETTABLEKS                       R20 R19 K44 ["TextYAlignment"]
      212 CALL                             R17 2 1
      213 SETTABLEKS                       R17 R16 K58 ["ModerationMessage"]
      215 CALL                             R13 3 1
      216 SETTABLEKS                       R13 R12 K36 ["Rows"]
      218 CALL                             R9 3 1
      219 SETTABLEKS                       R9 R8 K15 ["LoadingResultSuccess"]
      221 GETTABLEKS                       R10 R1 K32 ["uploadSucceeded"]
      223 NOT                              R9 R10
      224 JUMPIFNOT                        R9 ; [+132]
      225 GETUPVAL                         R9 0
      226 GETTABLEKS                       R9 R9 K4 ["createElement"]
      228 LOADK                            R10 K5 ["Frame"]
      229 DUPTABLE                         R11 K34 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
      230 GETIMPORT                        R12 K31 [UDim2.fromOffset]
      232 LOADN                            R13 0
      233 LOADN                            R14 279
      234 CALL                             R12 2 1
      235 SETTABLEKS                       R12 R11 K24 ["Position"]
      237 GETIMPORT                        R12 K28 [UDim2.new]
      239 LOADN                            R13 1
      240 LOADN                            R14 0
      241 LOADN                            R15 1
      242 LOADN                            R16 -279
      243 CALL                             R12 4 1
      244 SETTABLEKS                       R12 R11 K10 ["Size"]
      246 DUPTABLE                         R12 K72 [{"Title", "Reason"}]
      247 GETUPVAL                         R13 0
      248 GETTABLEKS                       R13 R13 K4 ["createElement"]
      250 LOADK                            R14 K38 ["TextLabel"]
      251 DUPTABLE                         R15 K73 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextColor3"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"]}]
      252 GETUPVAL                         R16 2
      253 GETTABLEKS                       R16 R16 K49 ["FONT"]
      255 SETTABLEKS                       R16 R15 K40 ["Font"]
      257 GETIMPORT                        R16 K28 [UDim2.new]
      259 LOADK                            R17 K29 [0.5]
      260 LOADN                            R18 -200
      261 LOADN                            R19 0
      262 LOADN                            R20 0
      263 CALL                             R16 4 1
      264 SETTABLEKS                       R16 R15 K24 ["Position"]
      266 GETIMPORT                        R16 K31 [UDim2.fromOffset]
      268 LOADN                            R17 400
      269 LOADN                            R18 36
      270 CALL                             R16 2 1
      271 SETTABLEKS                       R16 R15 K10 ["Size"]
      273 LOADK                            R18 K46 ["General"]
      274 LOADK                            R19 K74 ["ConvertToPackageFailed"]
      275 NAMECALL                         R16 R2 K48 ["getText"]
      277 CALL                             R16 3 1
      278 SETTABLEKS                       R16 R15 K39 ["Text"]
      280 GETTABLEKS                       R16 R3 K12 ["uploadResult"]
      282 GETTABLEKS                       R16 R16 K69 ["text"]
      284 SETTABLEKS                       R16 R15 K41 ["TextColor3"]
      286 GETUPVAL                         R16 2
      287 GETTABLEKS                       R16 R16 K51 ["FONT_SIZE_TITLE"]
      289 SETTABLEKS                       R16 R15 K42 ["TextSize"]
      291 GETIMPORT                        R16 K54 [Enum.TextXAlignment.Center]
      293 SETTABLEKS                       R16 R15 K43 ["TextXAlignment"]
      295 GETIMPORT                        R16 K55 [Enum.TextYAlignment.Center]
      297 SETTABLEKS                       R16 R15 K44 ["TextYAlignment"]
      299 CALL                             R13 2 1
      300 SETTABLEKS                       R13 R12 K35 ["Title"]
      302 GETUPVAL                         R13 0
      303 GETTABLEKS                       R13 R13 K4 ["createElement"]
      305 LOADK                            R14 K38 ["TextLabel"]
      306 DUPTABLE                         R15 K77 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextWrapped"] = True, ["TextColor3"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"]}]
      307 GETUPVAL                         R16 2
      308 GETTABLEKS                       R16 R16 K49 ["FONT"]
      310 SETTABLEKS                       R16 R15 K40 ["Font"]
      312 GETIMPORT                        R16 K28 [UDim2.new]
      314 LOADK                            R17 K29 [0.5]
      315 LOADN                            R18 -200
      316 LOADN                            R19 0
      317 LOADN                            R20 49
      318 CALL                             R16 4 1
      319 SETTABLEKS                       R16 R15 K24 ["Position"]
      321 GETIMPORT                        R16 K31 [UDim2.fromOffset]
      323 LOADN                            R17 400
      324 LOADN                            R18 72
      325 CALL                             R16 2 1
      326 SETTABLEKS                       R16 R15 K10 ["Size"]
      328 GETTABLEKS                       R16 R1 K78 ["networkError"]
      330 GETTABLEKS                       R16 R16 K79 ["responseBody"]
      332 SETTABLEKS                       R16 R15 K39 ["Text"]
      334 GETTABLEKS                       R16 R3 K12 ["uploadResult"]
      336 GETTABLEKS                       R16 R16 K69 ["text"]
      338 SETTABLEKS                       R16 R15 K41 ["TextColor3"]
      340 GETUPVAL                         R16 2
      341 GETTABLEKS                       R16 R16 K70 ["FONT_SIZE_MEDIUM"]
      343 SETTABLEKS                       R16 R15 K42 ["TextSize"]
      345 GETIMPORT                        R16 K54 [Enum.TextXAlignment.Center]
      347 SETTABLEKS                       R16 R15 K43 ["TextXAlignment"]
      349 GETIMPORT                        R16 K81 [Enum.TextYAlignment.Top]
      351 SETTABLEKS                       R16 R15 K44 ["TextYAlignment"]
      353 CALL                             R13 2 1
      354 SETTABLEKS                       R13 R12 K71 ["Reason"]
      356 CALL                             R9 3 1
      357 SETTABLEKS                       R9 R8 K16 ["LoadingResultFailure"]
      359 GETUPVAL                         R9 0
      360 GETTABLEKS                       R9 R9 K4 ["createElement"]
      362 LOADK                            R10 K5 ["Frame"]
      363 DUPTABLE                         R11 K82 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      364 GETIMPORT                        R12 K28 [UDim2.new]
      366 LOADN                            R13 0
      367 LOADN                            R14 0
      368 LOADN                            R15 1
      369 LOADN                            R16 -80
      370 CALL                             R12 4 1
      371 SETTABLEKS                       R12 R11 K24 ["Position"]
      373 GETIMPORT                        R12 K28 [UDim2.new]
      375 LOADN                            R13 1
      376 LOADN                            R14 0
      377 LOADN                            R15 0
      378 LOADN                            R16 80
      379 CALL                             R12 4 1
      380 SETTABLEKS                       R12 R11 K10 ["Size"]
      382 DUPTABLE                         R12 K84 [{"CloseButton"}]
      383 GETUPVAL                         R13 0
      384 GETTABLEKS                       R13 R13 K4 ["createElement"]
      386 GETUPVAL                         R14 3
      387 DUPTABLE                         R15 K88 [{["LayoutOrder"] = 0, ["OnClick"], ["Position"], ["Size"], ["Style"] = "Round", ["Text"]}]
      388 GETTABLEKS                       R16 R1 K89 ["onClose"]
      390 JUMPIF                           R16 ; [+1]
      391 DUPCLOSURE                       R16 K90 [PROTO_1]
      392 SETTABLEKS                       R16 R15 K85 ["OnClick"]
      394 GETIMPORT                        R16 K28 [UDim2.new]
      396 LOADK                            R17 K29 [0.5]
      397 LOADN                            R18 -60
      398 LOADK                            R19 K29 [0.5]
      399 LOADN                            R20 -16
      400 CALL                             R16 4 1
      401 SETTABLEKS                       R16 R15 K24 ["Position"]
      403 GETIMPORT                        R16 K31 [UDim2.fromOffset]
      405 LOADN                            R17 120
      406 LOADN                            R18 32
      407 CALL                             R16 2 1
      408 SETTABLEKS                       R16 R15 K10 ["Size"]
      410 LOADK                            R18 K91 ["Action"]
      411 LOADK                            R19 K92 ["Close"]
      412 NAMECALL                         R16 R2 K48 ["getText"]
      414 CALL                             R16 3 1
      415 SETTABLEKS                       R16 R15 K39 ["Text"]
      417 CALL                             R13 2 1
      418 SETTABLEKS                       R13 R12 K83 ["CloseButton"]
      420 CALL                             R9 3 1
      421 SETTABLEKS                       R9 R8 K17 ["Footer"]
      423 CALL                             R5 3 -1
      424 RETURN                           R5 -1

PROTO_3:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 DUPTABLE                         R2 K6 [{"assetId", "assetName", "uploadSucceeded", "networkError", "assetConfigData", "assetTypeEnum"}]
        6 GETTABLEKS                       R3 R0 K7 ["AssetConfigReducer"]
        8 GETTABLEKS                       R3 R3 K0 ["assetId"]
       10 SETTABLEKS                       R3 R2 K0 ["assetId"]
       12 GETTABLEKS                       R3 R0 K7 ["AssetConfigReducer"]
       14 GETTABLEKS                       R3 R3 K1 ["assetName"]
       16 SETTABLEKS                       R3 R2 K1 ["assetName"]
       18 GETTABLEKS                       R3 R0 K7 ["AssetConfigReducer"]
       20 GETTABLEKS                       R3 R3 K2 ["uploadSucceeded"]
       22 SETTABLEKS                       R3 R2 K2 ["uploadSucceeded"]
       24 GETTABLEKS                       R3 R0 K8 ["NetworkReducer"]
       26 GETTABLEKS                       R3 R3 K3 ["networkError"]
       28 SETTABLEKS                       R3 R2 K3 ["networkError"]
       30 GETTABLEKS                       R3 R0 K7 ["AssetConfigReducer"]
       32 GETTABLEKS                       R3 R3 K4 ["assetConfigData"]
       34 SETTABLEKS                       R3 R2 K4 ["assetConfigData"]
       36 GETTABLEKS                       R3 R0 K7 ["AssetConfigReducer"]
       38 GETTABLEKS                       R3 R3 K5 ["assetTypeEnum"]
       40 SETTABLEKS                       R3 R2 K5 ["assetTypeEnum"]
       42 RETURN                           R2 1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 RETURN                           R1 1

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
       25 GETTABLEKS                       R5 R0 K3 ["Packages"]
       27 GETTABLEKS                       R5 R5 K8 ["Framework"]
       29 CALL                             R4 1 1
       30 GETTABLEKS                       R5 R4 K9 ["ContextServices"]
       32 GETTABLEKS                       R6 R5 K10 ["withContext"]
       34 GETTABLEKS                       R7 R0 K11 ["Src"]
       36 GETTABLEKS                       R7 R7 K12 ["Util"]
       38 GETIMPORT                        R8 K5 [require]
       40 GETTABLEKS                       R9 R7 K13 ["Constants"]
       42 CALL                             R8 1 1
       43 GETTABLEKS                       R9 R4 K14 ["UI"]
       45 GETTABLEKS                       R10 R9 K15 ["Button"]
       47 GETTABLEKS                       R11 R0 K11 ["Src"]
       49 GETTABLEKS                       R11 R11 K16 ["Components"]
       51 GETIMPORT                        R12 K5 [require]
       53 GETTABLEKS                       R13 R11 K17 ["ConvertToPackageWindow"]
       55 GETTABLEKS                       R13 R13 K18 ["AssetThumbnailPreview"]
       57 CALL                             R12 1 1
       58 GETTABLEKS                       R13 R2 K19 ["PureComponent"]
       60 LOADK                            R15 K20 ["AssetUploadResult"]
       61 NAMECALL                         R13 R13 K21 ["extend"]
       63 CALL                             R13 2 1
       64 DUPCLOSURE                       R14 K22 [PROTO_0]
       65 SETTABLEKS                       R14 R13 K23 ["init"]
       67 DUPCLOSURE                       R14 K24 [PROTO_2]
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R12
       70 CAPTURE                          VAL R8
       71 CAPTURE                          VAL R10
       72 SETTABLEKS                       R14 R13 K25 ["render"]
       74 MOVE                             R14 R6
       75 DUPTABLE                         R15 K28 [{"Localization", "Stylizer"}]
       76 GETTABLEKS                       R16 R5 K26 ["Localization"]
       78 SETTABLEKS                       R16 R15 K26 ["Localization"]
       80 GETTABLEKS                       R16 R5 K27 ["Stylizer"]
       82 SETTABLEKS                       R16 R15 K27 ["Stylizer"]
       84 CALL                             R14 1 1
       85 MOVE                             R15 R13
       86 CALL                             R14 1 1
       87 MOVE                             R13 R14
       88 DUPCLOSURE                       R14 K29 [PROTO_3]
       89 DUPCLOSURE                       R15 K30 [PROTO_4]
       90 GETTABLEKS                       R16 R3 K31 ["connect"]
       92 MOVE                             R17 R14
       93 MOVE                             R18 R15
       94 CALL                             R16 2 1
       95 MOVE                             R17 R13
       96 CALL                             R16 1 -1
       97 RETURN                           R16 -1
