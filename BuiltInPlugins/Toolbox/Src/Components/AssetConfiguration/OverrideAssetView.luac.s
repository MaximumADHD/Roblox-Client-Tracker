PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"layoutContentSize"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteContentSize"]
        4 SETTABLEKS                       R4 R3 K0 ["layoutContentSize"]
        6 NAMECALL                         R1 R1 K3 ["setState"]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["Asset"]
        2 GETTABLEKS                       R1 R1 K1 ["Id"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["props"]
        7 GETTABLEKS                       R3 R3 K3 ["selectedAssetId"]
        9 JUMPIFNOTEQKNIL                  R3 ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 JUMPIFNOT                        R2 ; [+6]
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K2 ["props"]
       17 GETTABLEKS                       R3 R3 K3 ["selectedAssetId"]
       19 JUMP                             ; [+5]
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K4 ["state"]
       23 GETTABLEKS                       R3 R3 K3 ["selectedAssetId"]
       25 JUMPIFNOTEQ                      R1 R3 ; [+24]
       27 JUMPIFNOT                        R2 ; [+21]
       28 GETUPVAL                         R4 1
       29 GETTABLEKS                       R4 R4 K5 ["onOverrideAssetSelected"]
       31 LOADNIL                          R5
       32 CALL                             R4 1 0
       33 GETUPVAL                         R4 0
       34 GETTABLEKS                       R4 R4 K2 ["props"]
       36 GETTABLEKS                       R4 R4 K6 ["makeChangeRequest"]
       38 GETUPVAL                         R5 2
       39 GETTABLEKS                       R5 R5 K7 ["OVERRIDE_ASSET_ID"]
       41 MOVE                             R6 R3
       42 MOVE                             R7 R3
       43 CALL                             R4 3 0
       44 GETUPVAL                         R4 0
       45 DUPTABLE                         R6 K9 [{["selectedAssetId"] = 0}]
       46 NAMECALL                         R4 R4 K10 ["setState"]
       48 CALL                             R4 2 0
       49 RETURN                           R0 0
       50 GETUPVAL                         R4 1
       51 GETTABLEKS                       R4 R4 K5 ["onOverrideAssetSelected"]
       53 MOVE                             R5 R1
       54 CALL                             R4 1 0
       55 GETUPVAL                         R4 0
       56 GETTABLEKS                       R4 R4 K2 ["props"]
       58 GETTABLEKS                       R4 R4 K6 ["makeChangeRequest"]
       60 GETUPVAL                         R5 2
       61 GETTABLEKS                       R5 R5 K7 ["OVERRIDE_ASSET_ID"]
       63 MOVE                             R6 R3
       64 MOVE                             R7 R1
       65 CALL                             R4 3 0
       66 GETUPVAL                         R4 0
       67 DUPTABLE                         R6 K11 [{"selectedAssetId"}]
       68 SETTABLEKS                       R1 R6 K3 ["selectedAssetId"]
       70 NAMECALL                         R4 R4 K10 ["setState"]
       72 CALL                             R4 2 0
       73 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getOverrideAssets"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["state"]
        6 GETTABLEKS                       R1 R1 K2 ["pageIndex"]
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 1
       10 DUPTABLE                         R2 K3 [{"pageIndex"}]
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K1 ["state"]
       14 GETTABLEKS                       R4 R4 K2 ["pageIndex"]
       16 ADDK                             R3 R4 K4 [1]
       17 SETTABLEKS                       R3 R2 K2 ["pageIndex"]
       19 NAMECALL                         R0 R0 K5 ["setState"]
       21 CALL                             R0 2 0
       22 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getOverrideAssets"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["state"]
        8 GETTABLEKS                       R1 R1 K2 ["pageIndex"]
       10 JUMPIFEQ                         R1 R0 ; [+8]
       12 GETUPVAL                         R1 1
       13 DUPTABLE                         R3 K3 [{"pageIndex"}]
       14 SETTABLEKS                       R0 R3 K2 ["pageIndex"]
       16 NAMECALL                         R1 R1 K4 ["setState"]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R2 K5 [{[1] = 0, ["pageIndex"] = 1, ["layoutContentSize"]}]
        1 GETIMPORT                        R3 K8 [Vector2.new]
        3 CALL                             R3 0 1
        4 SETTABLEKS                       R3 R2 K4 ["layoutContentSize"]
        6 SETTABLEKS                       R2 R0 K9 ["state"]
        8 DUPTABLE                         R2 K12 [{"assetTypeEnum", "instances"}]
        9 GETTABLEKS                       R3 R1 K10 ["assetTypeEnum"]
       11 SETTABLEKS                       R3 R2 K10 ["assetTypeEnum"]
       13 GETTABLEKS                       R3 R1 K11 ["instances"]
       15 SETTABLEKS                       R3 R2 K11 ["instances"]
       17 SETTABLEKS                       R2 R0 K13 ["newAssetInfo"]
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K14 ["createRef"]
       22 CALL                             R2 0 1
       23 SETTABLEKS                       R2 R0 K15 ["layouterRef"]
       25 NEWCLOSURE                       R2 P0
       26 CAPTURE                          VAL R0
       27 SETTABLEKS                       R2 R0 K16 ["onLayoutContentSizeChange"]
       29 NEWCLOSURE                       R2 P1
       30 CAPTURE                          VAL R0
       31 CAPTURE                          VAL R1
       32 CAPTURE                          UPVAL U1
       33 SETTABLEKS                       R2 R0 K17 ["onAssetActivated"]
       35 NEWCLOSURE                       R2 P2
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R0
       38 SETTABLEKS                       R2 R0 K18 ["requestOverrideAsset"]
       40 NEWCLOSURE                       R2 P3
       41 CAPTURE                          VAL R1
       42 CAPTURE                          VAL R0
       43 SETTABLEKS                       R2 R0 K19 ["DEPRECATED_requestOverrideAsset"]
       45 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onAssetActivated"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R3 R2 K0 ["assetConfig"]
        2 DUPTABLE                         R4 K3 [{"UIPadding", "UIGridLayout"}]
        3 GETUPVAL                         R5 0
        4 GETTABLEKS                       R5 R5 K4 ["createElement"]
        6 LOADK                            R6 K1 ["UIPadding"]
        7 DUPTABLE                         R7 K9 [{"PaddingBottom", "PaddingLeft", "PaddingRight", "PaddingTop"}]
        8 GETIMPORT                        R8 K12 [UDim.new]
       10 LOADN                            R9 0
       11 LOADN                            R10 12
       12 CALL                             R8 2 1
       13 SETTABLEKS                       R8 R7 K5 ["PaddingBottom"]
       15 GETIMPORT                        R8 K12 [UDim.new]
       17 LOADN                            R9 0
       18 LOADN                            R10 1
       19 CALL                             R8 2 1
       20 SETTABLEKS                       R8 R7 K6 ["PaddingLeft"]
       22 GETIMPORT                        R8 K12 [UDim.new]
       24 LOADN                            R9 0
       25 LOADN                            R10 1
       26 CALL                             R8 2 1
       27 SETTABLEKS                       R8 R7 K7 ["PaddingRight"]
       29 GETIMPORT                        R8 K12 [UDim.new]
       31 LOADN                            R9 0
       32 LOADN                            R10 12
       33 CALL                             R8 2 1
       34 SETTABLEKS                       R8 R7 K8 ["PaddingTop"]
       36 CALL                             R5 2 1
       37 SETTABLEKS                       R5 R4 K1 ["UIPadding"]
       39 GETUPVAL                         R5 0
       40 GETTABLEKS                       R5 R5 K4 ["createElement"]
       42 LOADK                            R6 K2 ["UIGridLayout"]
       43 NEWTABLE                         R7 16 0
       45 GETIMPORT                        R8 K16 [Enum.FillDirection.Horizontal]
       47 SETTABLEKS                       R8 R7 K14 ["FillDirection"]
       49 GETIMPORT                        R8 K19 [Enum.HorizontalAlignment.Left]
       51 SETTABLEKS                       R8 R7 K17 ["HorizontalAlignment"]
       53 GETIMPORT                        R8 K22 [Enum.VerticalAlignment.Top]
       55 SETTABLEKS                       R8 R7 K20 ["VerticalAlignment"]
       57 GETIMPORT                        R8 K25 [Enum.SortOrder.LayoutOrder]
       59 SETTABLEKS                       R8 R7 K23 ["SortOrder"]
       61 GETIMPORT                        R8 K28 [UDim2.fromOffset]
       63 LOADN                            R9 24
       64 LOADN                            R10 26
       65 CALL                             R8 2 1
       66 SETTABLEKS                       R8 R7 K29 ["CellPadding"]
       68 GETIMPORT                        R8 K28 [UDim2.fromOffset]
       70 LOADN                            R9 150
       71 LOADN                            R10 198
       72 CALL                             R8 2 1
       73 SETTABLEKS                       R8 R7 K30 ["CellSize"]
       75 LOADN                            R8 4
       76 SETTABLEKS                       R8 R7 K31 ["FillDirectionMaxCells"]
       78 GETIMPORT                        R8 K34 [Enum.StartCorner.TopLeft]
       80 SETTABLEKS                       R8 R7 K32 ["StartCorner"]
       82 GETUPVAL                         R8 0
       83 GETTABLEKS                       R8 R8 K35 ["Ref"]
       85 GETTABLEKS                       R9 R0 K36 ["layouterRef"]
       87 SETTABLE                         R9 R7 R8
       88 GETUPVAL                         R8 0
       89 GETTABLEKS                       R8 R8 K37 ["Change"]
       91 GETTABLEKS                       R8 R8 K38 ["AbsoluteContentSize"]
       93 GETTABLEKS                       R9 R0 K39 ["onLayoutContentSizeChange"]
       95 SETTABLE                         R9 R7 R8
       96 CALL                             R5 2 1
       97 SETTABLEKS                       R5 R4 K2 ["UIGridLayout"]
       99 GETTABLEKS                       R5 R0 K40 ["props"]
      101 GETTABLEKS                       R5 R5 K41 ["filterID"]
      103 GETUPVAL                         R6 1
      104 CALL                             R6 0 1
      105 JUMPIFNOT                        R6 ; [+8]
      106 GETUPVAL                         R6 2
      107 GETTABLEKS                       R6 R6 K42 ["isTextDocumentAsset"]
      109 GETTABLEKS                       R7 R0 K40 ["props"]
      111 GETTABLEKS                       R7 R7 K43 ["assetTypeEnum"]
      113 CALL                             R6 1 1
      114 GETTABLEKS                       R8 R0 K40 ["props"]
      116 GETTABLEKS                       R8 R8 K44 ["selectedAssetId"]
      118 JUMPIFEQKNIL                     R8 ; [+6]
      120 GETTABLEKS                       R7 R0 K40 ["props"]
      122 GETTABLEKS                       R7 R7 K44 ["selectedAssetId"]
      124 JUMP                             ; [+4]
      125 GETTABLEKS                       R7 R0 K45 ["state"]
      127 GETTABLEKS                       R7 R7 K44 ["selectedAssetId"]
      129 GETIMPORT                        R8 K47 [pairs]
      131 MOVE                             R9 R1
      132 CALL                             R8 1 3
      133 FORGPREP_NEXT                    R8
      134 GETTABLEKS                       R13 R12 K48 ["Asset"]
      136 GETTABLEKS                       R13 R13 K49 ["Id"]
      138 GETUPVAL                         R14 3
      139 GETTABLEKS                       R14 R14 K50 ["constructAssetThumbnailUrl"]
      141 MOVE                             R15 R13
      142 GETUPVAL                         R16 4
      143 GETTABLEKS                       R16 R16 K51 ["THUMBNAIL_SIZE_LARGE"]
      145 GETUPVAL                         R17 4
      146 GETTABLEKS                       R17 R17 K51 ["THUMBNAIL_SIZE_LARGE"]
      148 CALL                             R14 3 1
      149 JUMPIFEQ                         R7 R13 ; [+2]
      151 LOADB                            R15 0 +1
      152 LOADB                            R15 1
      153 LOADB                            R16 1
      154 LOADB                            R17 1
      155 JUMPIFEQKS                       R5 K52 [""] ; [+12]
      157 FASTCALL1                        TOSTRING R13 ; [+3]
      158 MOVE                             R18 R13
      159 GETIMPORT                        R17 K54 [tostring]
      161 CALL                             R17 1 1
      162 MOVE                             R19 R5
      163 LOADN                            R20 1
      164 LOADB                            R21 1
      165 NAMECALL                         R17 R17 K55 ["find"]
      167 CALL                             R17 4 1
      168 MOVE                             R16 R17
      169 MOVE                             R17 R16
      170 JUMPIFNOT                        R17 ; [+228]
      171 GETUPVAL                         R17 0
      172 GETTABLEKS                       R17 R17 K4 ["createElement"]
      174 LOADK                            R18 K56 ["TextButton"]
      175 NEWTABLE                         R19 8 0
      177 GETUPVAL                         R20 5
      178 GETTABLEKS                       R20 R20 K57 ["OverrideAssetItemSize"]
      180 SETTABLEKS                       R20 R19 K58 ["Size"]
      182 LOADN                            R20 0
      183 SETTABLEKS                       R20 R19 K59 ["BorderSizePixel"]
      185 LOADN                            R20 1
      186 SETTABLEKS                       R20 R19 K60 ["BackgroundTransparency"]
      188 LOADK                            R20 K52 [""]
      189 SETTABLEKS                       R20 R19 K61 ["Text"]
      191 GETUPVAL                         R20 4
      192 GETTABLEKS                       R20 R20 K62 ["FONT"]
      194 SETTABLEKS                       R20 R19 K63 ["Font"]
      196 GETUPVAL                         R20 4
      197 GETTABLEKS                       R20 R20 K64 ["FONT_SIZE_MEDIUM"]
      199 SETTABLEKS                       R20 R19 K65 ["TextSize"]
      201 GETUPVAL                         R20 0
      202 GETTABLEKS                       R20 R20 K66 ["Event"]
      204 GETTABLEKS                       R20 R20 K67 ["Activated"]
      206 NEWCLOSURE                       R21 P0
      207 CAPTURE                          VAL R0
      208 CAPTURE                          VAL R12
      209 SETTABLE                         R21 R19 R20
      210 SETTABLEKS                       R11 R19 K24 ["LayoutOrder"]
      212 DUPTABLE                         R20 K71 [{"UIListLayout", "Border", "Title"}]
      213 GETUPVAL                         R21 0
      214 GETTABLEKS                       R21 R21 K4 ["createElement"]
      216 LOADK                            R22 K68 ["UIListLayout"]
      217 CALL                             R21 1 1
      218 SETTABLEKS                       R21 R20 K68 ["UIListLayout"]
      220 GETUPVAL                         R21 0
      221 GETTABLEKS                       R21 R21 K4 ["createElement"]
      223 LOADK                            R22 K72 ["Frame"]
      224 DUPTABLE                         R23 K77 [{["Size"], ["BackgroundTransparency"] = 0, ["BackgroundColor3"], ["BorderSizePixel"] = 1, ["BorderColor3"], ["LayoutOrder"] = 1}]
      225 GETIMPORT                        R24 K78 [UDim2.new]
      227 LOADN                            R25 1
      228 LOADN                            R26 0
      229 LOADN                            R27 1
      230 LOADN                            R28 -48
      231 CALL                             R24 4 1
      232 SETTABLEKS                       R24 R23 K58 ["Size"]
      234 JUMPIFNOT                        R6 ; [+5]
      235 GETTABLEKS                       R24 R2 K79 ["thumbnailPreview"]
      237 GETTABLEKS                       R24 R24 K80 ["background"]
      239 JUMP                             ; [+3]
      240 GETUPVAL                         R24 6
      241 GETTABLEKS                       R24 R24 K81 ["WHITE"]
      243 SETTABLEKS                       R24 R23 K74 ["BackgroundColor3"]
      245 JUMPIFNOT                        R15 ; [+4]
      246 GETUPVAL                         R24 6
      247 GETTABLEKS                       R24 R24 K82 ["BLUE_PRIMARY"]
      249 JUMPIF                           R24 ; [+3]
      250 GETUPVAL                         R24 6
      251 GETTABLEKS                       R24 R24 K83 ["GRAY_3"]
      253 SETTABLEKS                       R24 R23 K76 ["BorderColor3"]
      255 DUPTABLE                         R24 K87 [{"ThumbNail", "CheckedIcon", "Tooltip"}]
      256 JUMPIFNOT                        R6 ; [+6]
      257 GETUPVAL                         R25 0
      258 GETTABLEKS                       R25 R25 K4 ["createElement"]
      260 GETUPVAL                         R26 7
      261 CALL                             R25 1 1
      262 JUMP                             ; [+24]
      263 GETUPVAL                         R25 0
      264 GETTABLEKS                       R25 R25 K4 ["createElement"]
      266 LOADK                            R26 K88 ["ImageLabel"]
      267 DUPTABLE                         R27 K91 [{["Size"], ["Position"], ["BorderSizePixel"] = 1, ["BackgroundTransparency"] = 1, ["Image"]}]
      268 GETIMPORT                        R28 K93 [UDim2.fromScale]
      270 LOADN                            R29 1
      271 LOADN                            R30 1
      272 CALL                             R28 2 1
      273 SETTABLEKS                       R28 R27 K58 ["Size"]
      275 GETIMPORT                        R28 K78 [UDim2.new]
      277 LOADN                            R29 0
      278 LOADN                            R30 0
      279 LOADN                            R31 0
      280 LOADN                            R32 0
      281 CALL                             R28 4 1
      282 SETTABLEKS                       R28 R27 K89 ["Position"]
      284 SETTABLEKS                       R14 R27 K90 ["Image"]
      286 CALL                             R25 2 1
      287 SETTABLEKS                       R25 R24 K84 ["ThumbNail"]
      289 MOVE                             R25 R15
      290 JUMPIFNOT                        R25 ; [+30]
      291 GETUPVAL                         R25 0
      292 GETTABLEKS                       R25 R25 K4 ["createElement"]
      294 LOADK                            R26 K88 ["ImageLabel"]
      295 DUPTABLE                         R27 K95 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["Image"], ["ImageColor3"]}]
      296 GETIMPORT                        R28 K28 [UDim2.fromOffset]
      298 LOADN                            R29 4
      299 LOADN                            R30 4
      300 CALL                             R28 2 1
      301 SETTABLEKS                       R28 R27 K89 ["Position"]
      303 GETIMPORT                        R28 K28 [UDim2.fromOffset]
      305 LOADN                            R29 28
      306 LOADN                            R30 28
      307 CALL                             R28 2 1
      308 SETTABLEKS                       R28 R27 K58 ["Size"]
      310 GETUPVAL                         R28 8
      311 GETTABLEKS                       R28 R28 K96 ["SELECTED_CHECK"]
      313 SETTABLEKS                       R28 R27 K90 ["Image"]
      315 GETUPVAL                         R28 6
      316 GETTABLEKS                       R28 R28 K82 ["BLUE_PRIMARY"]
      318 SETTABLEKS                       R28 R27 K94 ["ImageColor3"]
      320 CALL                             R25 2 1
      321 SETTABLEKS                       R25 R24 K85 ["CheckedIcon"]
      323 GETUPVAL                         R26 0
      324 GETTABLEKS                       R26 R26 K4 ["createElement"]
      326 GETUPVAL                         R27 9
      327 DUPTABLE                         R28 K98 [{"Text"}]
      328 GETTABLEKS                       R29 R12 K48 ["Asset"]
      330 GETTABLEKS                       R29 R29 K99 ["Name"]
      332 SETTABLEKS                       R29 R28 K61 ["Text"]
      334 CALL                             R26 2 1
      335 ORK                              R25 R26 K97 []
      336 SETTABLEKS                       R25 R24 K86 ["Tooltip"]
      338 CALL                             R21 3 1
      339 SETTABLEKS                       R21 R20 K69 ["Border"]
      341 GETUPVAL                         R21 0
      342 GETTABLEKS                       R21 R21 K4 ["createElement"]
      344 LOADK                            R22 K100 ["TextLabel"]
      345 DUPTABLE                         R23 K104 [{["Size"], ["Text"], ["Font"], ["TextColor3"], ["TextSize"], ["TextTruncate"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2}]
      346 GETIMPORT                        R24 K78 [UDim2.new]
      348 LOADN                            R25 1
      349 LOADN                            R26 0
      350 LOADN                            R27 0
      351 LOADN                            R28 48
      352 CALL                             R24 4 1
      353 SETTABLEKS                       R24 R23 K58 ["Size"]
      355 GETTABLEKS                       R24 R12 K48 ["Asset"]
      357 GETTABLEKS                       R24 R24 K99 ["Name"]
      359 SETTABLEKS                       R24 R23 K61 ["Text"]
      361 GETUPVAL                         R24 4
      362 GETTABLEKS                       R24 R24 K62 ["FONT"]
      364 SETTABLEKS                       R24 R23 K63 ["Font"]
      366 GETTABLEKS                       R24 R3 K105 ["textColor"]
      368 SETTABLEKS                       R24 R23 K101 ["TextColor3"]
      370 GETUPVAL                         R24 4
      371 GETTABLEKS                       R24 R24 K64 ["FONT_SIZE_MEDIUM"]
      373 SETTABLEKS                       R24 R23 K65 ["TextSize"]
      375 GETIMPORT                        R24 K107 [Enum.TextTruncate.AtEnd]
      377 SETTABLEKS                       R24 R23 K102 ["TextTruncate"]
      379 DUPTABLE                         R24 K108 [{"Tooltip"}]
      380 GETUPVAL                         R26 0
      381 GETTABLEKS                       R26 R26 K4 ["createElement"]
      383 GETUPVAL                         R27 9
      384 DUPTABLE                         R28 K98 [{"Text"}]
      385 GETTABLEKS                       R29 R12 K48 ["Asset"]
      387 GETTABLEKS                       R29 R29 K99 ["Name"]
      389 SETTABLEKS                       R29 R28 K61 ["Text"]
      391 CALL                             R26 2 1
      392 ORK                              R25 R26 K97 []
      393 SETTABLEKS                       R25 R24 K86 ["Tooltip"]
      395 CALL                             R21 3 1
      396 SETTABLEKS                       R21 R20 K70 ["Title"]
      398 CALL                             R17 3 1
      399 SETTABLE                         R17 R4 R13
      400 FORGLOOP                         R8 2 ; [-267]
      402 RETURN                           R4 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R3 K2 ["Stylizer"]
        8 GETTABLEKS                       R4 R1 K3 ["Size"]
       10 GETTABLEKS                       R7 R1 K4 ["resultsArray"]
       12 JUMPIF                           R7 ; [+2]
       13 NEWTABLE                         R7 0 0
       15 MOVE                             R8 R3
       16 NAMECALL                         R5 R0 K5 ["createAssets"]
       18 CALL                             R5 3 1
       19 GETTABLEKS                       R6 R3 K6 ["publishAsset"]
       21 GETTABLEKS                       R7 R0 K7 ["layouterRef"]
       23 GETUPVAL                         R8 0
       24 GETTABLEKS                       R8 R8 K8 ["createElement"]
       26 GETUPVAL                         R9 1
       27 DUPTABLE                         R10 K12 [{"Size", "BackgroundColor3", "layouterRef", "nextPageFunc", "LayoutOrder"}]
       28 SETTABLEKS                       R4 R10 K3 ["Size"]
       30 GETTABLEKS                       R11 R6 K13 ["backgroundColor"]
       32 SETTABLEKS                       R11 R10 K9 ["BackgroundColor3"]
       34 SETTABLEKS                       R7 R10 K7 ["layouterRef"]
       36 GETTABLEKS                       R11 R0 K14 ["DEPRECATED_requestOverrideAsset"]
       38 SETTABLEKS                       R11 R10 K10 ["nextPageFunc"]
       40 GETTABLEKS                       R11 R1 K11 ["LayoutOrder"]
       42 SETTABLEKS                       R11 R10 K11 ["LayoutOrder"]
       44 MOVE                             R11 R5
       45 CALL                             R8 3 -1
       46 RETURN                           R8 -1

PROTO_8:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_9:
        0 DUPTABLE                         R1 K1 [{"makeChangeRequest"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["makeChangeRequest"]
        6 RETURN                           R1 1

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
       28 GETTABLEKS                       R5 R4 K9 ["UI"]
       30 GETTABLEKS                       R5 R5 K10 ["Tooltip"]
       32 GETTABLEKS                       R6 R0 K11 ["Src"]
       34 GETTABLEKS                       R6 R6 K12 ["Networking"]
       36 GETTABLEKS                       R6 R6 K13 ["Requests"]
       38 GETIMPORT                        R7 K5 [require]
       40 GETTABLEKS                       R8 R6 K14 ["MakeChangeRequest"]
       42 CALL                             R7 1 1
       43 GETTABLEKS                       R8 R0 K11 ["Src"]
       45 GETTABLEKS                       R8 R8 K15 ["Util"]
       47 GETIMPORT                        R9 K5 [require]
       49 GETTABLEKS                       R10 R8 K16 ["Constants"]
       51 CALL                             R9 1 1
       52 GETIMPORT                        R10 K5 [require]
       54 GETTABLEKS                       R11 R8 K17 ["Urls"]
       56 CALL                             R10 1 1
       57 GETIMPORT                        R11 K5 [require]
       59 GETTABLEKS                       R12 R8 K18 ["Images"]
       61 CALL                             R11 1 1
       62 GETIMPORT                        R12 K5 [require]
       64 GETTABLEKS                       R13 R8 K19 ["Colors"]
       66 CALL                             R12 1 1
       67 GETIMPORT                        R13 K5 [require]
       69 GETTABLEKS                       R14 R8 K20 ["AssetConfigConstants"]
       71 CALL                             R13 1 1
       72 GETIMPORT                        R14 K5 [require]
       74 GETTABLEKS                       R15 R8 K21 ["AssetConfigUtil"]
       76 CALL                             R14 1 1
       77 GETIMPORT                        R15 K5 [require]
       79 GETTABLEKS                       R16 R0 K11 ["Src"]
       81 GETTABLEKS                       R16 R16 K22 ["Flags"]
       83 GETTABLEKS                       R16 R16 K23 ["getEngineFeatureStudioTextDocumentUploadAsset"]
       85 CALL                             R15 1 1
       86 GETIMPORT                        R16 K5 [require]
       88 GETTABLEKS                       R17 R0 K11 ["Src"]
       90 GETTABLEKS                       R17 R17 K24 ["Components"]
       92 GETTABLEKS                       R17 R17 K25 ["InfiniteScrollingFrame"]
       94 CALL                             R16 1 1
       95 GETIMPORT                        R17 K5 [require]
       97 GETTABLEKS                       R18 R0 K11 ["Src"]
       99 GETTABLEKS                       R18 R18 K24 ["Components"]
      101 GETTABLEKS                       R18 R18 K26 ["AssetConfiguration"]
      103 GETTABLEKS                       R18 R18 K27 ["TextDocumentIcon"]
      105 CALL                             R17 1 1
      106 GETTABLEKS                       R18 R4 K28 ["ContextServices"]
      108 GETTABLEKS                       R19 R18 K29 ["withContext"]
      110 GETTABLEKS                       R20 R2 K30 ["PureComponent"]
      112 LOADK                            R22 K31 ["OverrideAssetView"]
      113 NAMECALL                         R20 R20 K32 ["extend"]
      115 CALL                             R20 2 1
      116 DUPCLOSURE                       R21 K33 [PROTO_4]
      117 CAPTURE                          VAL R2
      118 CAPTURE                          VAL R13
      119 SETTABLEKS                       R21 R20 K34 ["init"]
      121 DUPCLOSURE                       R21 K35 [PROTO_6]
      122 CAPTURE                          VAL R2
      123 CAPTURE                          VAL R15
      124 CAPTURE                          VAL R14
      125 CAPTURE                          VAL R10
      126 CAPTURE                          VAL R9
      127 CAPTURE                          VAL R13
      128 CAPTURE                          VAL R12
      129 CAPTURE                          VAL R17
      130 CAPTURE                          VAL R11
      131 CAPTURE                          VAL R5
      132 SETTABLEKS                       R21 R20 K36 ["createAssets"]
      134 DUPCLOSURE                       R21 K37 [PROTO_7]
      135 CAPTURE                          VAL R2
      136 CAPTURE                          VAL R16
      137 SETTABLEKS                       R21 R20 K38 ["render"]
      139 DUPCLOSURE                       R21 K39 [PROTO_9]
      140 CAPTURE                          VAL R7
      141 MOVE                             R22 R19
      142 DUPTABLE                         R23 K41 [{"Stylizer"}]
      143 GETTABLEKS                       R24 R18 K40 ["Stylizer"]
      145 SETTABLEKS                       R24 R23 K40 ["Stylizer"]
      147 CALL                             R22 1 1
      148 MOVE                             R23 R20
      149 CALL                             R22 1 1
      150 MOVE                             R20 R22
      151 GETTABLEKS                       R22 R3 K42 ["connect"]
      153 LOADNIL                          R23
      154 MOVE                             R24 R21
      155 CALL                             R22 2 1
      156 MOVE                             R23 R20
      157 CALL                             R22 1 -1
      158 RETURN                           R22 -1
