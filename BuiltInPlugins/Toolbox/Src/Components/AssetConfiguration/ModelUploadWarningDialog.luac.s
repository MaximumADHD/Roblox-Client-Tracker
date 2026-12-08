PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isDead"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R1 R0 K1 ["Enabled"]
        7 JUMPIF                           R1 ; [+12]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K2 ["props"]
       11 GETTABLEKS                       R1 R1 K3 ["OnClose"]
       13 JUMPIFNOT                        R1 ; [+6]
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K2 ["props"]
       17 GETTABLEKS                       R1 R1 K3 ["OnClose"]
       19 CALL                             R1 0 0
       20 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["isDead"]
        3 JUMPIFNOT                        R3 ; [+1]
        4 RETURN                           R0 0
        5 JUMPIF                           R2 ; [+12]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["props"]
        9 GETTABLEKS                       R3 R3 K2 ["OnClose"]
       11 JUMPIFNOT                        R3 ; [+6]
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K1 ["props"]
       15 GETTABLEKS                       R3 R3 K2 ["OnClose"]
       17 CALL                             R3 0 0
       18 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnClose"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["NonBlockingDependencyIssues"]
        5 JUMPIF                           R0 ; [+1]
        6 RETURN                           R0 0
        7 NEWTABLE                         R1 0 0
        9 GETIMPORT                        R2 K3 [ipairs]
       11 GETUPVAL                         R3 1
       12 CALL                             R2 1 3
       13 FORGPREP_INEXT                   R2
       14 GETTABLE                         R7 R0 R6
       15 JUMPIFNOT                        R7 ; [+24]
       16 LENGTH                           R8 R7
       17 LOADN                            R9 0
       18 JUMPIFNOTLT                      R9 R8 ; [+21]
       20 GETIMPORT                        R8 K3 [ipairs]
       22 MOVE                             R9 R7
       23 CALL                             R8 1 3
       24 FORGPREP_INEXT                   R8
       25 LOADK                            R16 K4 ["rbxassetid://"]
       26 FASTCALL1                        TOSTRING R12 ; [+3]
       27 MOVE                             R18 R12
       28 GETIMPORT                        R17 K6 [tostring]
       30 CALL                             R17 1 1
       31 CONCAT                           R15 R16 R17
       32 FASTCALL2                        TABLE_INSERT R1 R15 ; [+4]
       34 MOVE                             R14 R1
       35 GETIMPORT                        R13 K9 [table.insert]
       37 CALL                             R13 2 0
       38 FORGLOOP                         R8 2 [inext] ; [-14]
       40 FORGLOOP                         R2 2 [inext] ; [-27]
       42 GETIMPORT                        R2 K11 [table.concat]
       44 MOVE                             R3 R1
       45 LOADK                            R4 K12 ["\n"]
       46 CALL                             R2 2 1
       47 GETUPVAL                         R3 2
       48 MOVE                             R5 R2
       49 NAMECALL                         R3 R3 K13 ["CopyToClipboard"]
       51 CALL                             R3 2 0
       52 GETUPVAL                         R3 0
       53 DUPTABLE                         R5 K16 [{["copied"] = True}]
       54 NAMECALL                         R3 R3 K17 ["setState"]
       56 CALL                             R3 2 0
       57 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R1 0
        1 SETTABLEKS                       R1 R0 K0 ["isDead"]
        3 DUPTABLE                         R3 K3 [{["copied"] = False}]
        4 NAMECALL                         R1 R0 K4 ["setState"]
        6 CALL                             R1 2 0
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K5 ["onEnabledChanged"]
       11 NEWCLOSURE                       R1 P1
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R1 R0 K6 ["onAncestryChanged"]
       15 NEWCLOSURE                       R1 P2
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R1 R0 K7 ["onCloseButtonClicked"]
       19 NEWCLOSURE                       R1 P3
       20 CAPTURE                          VAL R0
       21 CAPTURE                          UPVAL U0
       22 CAPTURE                          UPVAL U1
       23 SETTABLEKS                       R1 R0 K8 ["onCopyButtonClicked"]
       25 RETURN                           R0 0

PROTO_5:
        0 LOADB                            R1 1
        1 SETTABLEKS                       R1 R0 K0 ["isDead"]
        3 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["NonBlockingDependencyIssues"]
        8 GETTABLEKS                       R5 R2 K4 ["messageBox"]
       10 GETTABLEKS                       R5 R5 K5 ["textColor"]
       12 GETTABLEKS                       R6 R2 K4 ["messageBox"]
       14 GETTABLEKS                       R6 R6 K6 ["separatorColor"]
       16 JUMPIF                           R6 ; [+6]
       17 GETIMPORT                        R6 K9 [Color3.fromRGB]
       19 LOADN                            R7 180
       20 LOADN                            R8 180
       21 LOADN                            R9 180
       22 CALL                             R6 3 1
       23 DUPTABLE                         R7 K13 [{"BadPermissionState", "StoreIneligible", "NotFound"}]
       24 LOADK                            R10 K14 ["ModelUploadWarning"]
       25 LOADK                            R11 K15 ["ReasonBadPermissionState"]
       26 NAMECALL                         R8 R3 K16 ["getText"]
       28 CALL                             R8 3 1
       29 SETTABLEKS                       R8 R7 K10 ["BadPermissionState"]
       31 LOADK                            R10 K14 ["ModelUploadWarning"]
       32 LOADK                            R11 K17 ["ReasonStoreIneligible"]
       33 NAMECALL                         R8 R3 K16 ["getText"]
       35 CALL                             R8 3 1
       36 SETTABLEKS                       R8 R7 K11 ["StoreIneligible"]
       38 LOADK                            R10 K14 ["ModelUploadWarning"]
       39 LOADK                            R11 K18 ["ReasonNotFound"]
       40 NAMECALL                         R8 R3 K16 ["getText"]
       42 CALL                             R8 3 1
       43 SETTABLEKS                       R8 R7 K12 ["NotFound"]
       45 NEWTABLE                         R8 0 0
       47 JUMPIFNOT                        R4 ; [+38]
       48 GETIMPORT                        R9 K20 [ipairs]
       50 GETUPVAL                         R10 0
       51 CALL                             R9 1 3
       52 FORGPREP_INEXT                   R9
       53 GETTABLE                         R14 R4 R13
       54 GETTABLE                         R16 R7 R13
       55 OR                               R15 R16 R13
       56 JUMPIFNOT                        R14 ; [+27]
       57 LENGTH                           R16 R14
       58 LOADN                            R17 0
       59 JUMPIFNOTLT                      R17 R16 ; [+24]
       61 GETIMPORT                        R16 K20 [ipairs]
       63 MOVE                             R17 R14
       64 CALL                             R16 1 3
       65 FORGPREP_INEXT                   R16
       66 DUPTABLE                         R23 K23 [{"id", "reason"}]
       67 FASTCALL1                        TOSTRING R20 ; [+3]
       68 MOVE                             R25 R20
       69 GETIMPORT                        R24 K25 [tostring]
       71 CALL                             R24 1 1
       72 SETTABLEKS                       R24 R23 K21 ["id"]
       74 SETTABLEKS                       R15 R23 K22 ["reason"]
       76 FASTCALL2                        TABLE_INSERT R8 R23 ; [+4]
       78 MOVE                             R22 R8
       79 GETIMPORT                        R21 K28 [table.insert]
       81 CALL                             R21 2 0
       82 FORGLOOP                         R16 2 [inext] ; [-17]
       84 FORGLOOP                         R9 2 [inext] ; [-32]
       86 DUPTABLE                         R9 K30 [{"Layout"}]
       87 GETUPVAL                         R10 1
       88 GETTABLEKS                       R10 R10 K31 ["createElement"]
       90 LOADK                            R11 K32 ["UIListLayout"]
       91 DUPTABLE                         R12 K36 [{"SortOrder", "FillDirection", "Padding"}]
       92 GETIMPORT                        R13 K39 [Enum.SortOrder.LayoutOrder]
       94 SETTABLEKS                       R13 R12 K33 ["SortOrder"]
       96 GETIMPORT                        R13 K41 [Enum.FillDirection.Vertical]
       98 SETTABLEKS                       R13 R12 K34 ["FillDirection"]
      100 GETIMPORT                        R13 K44 [UDim.new]
      102 LOADN                            R14 0
      103 LOADN                            R15 0
      104 CALL                             R13 2 1
      105 SETTABLEKS                       R13 R12 K35 ["Padding"]
      107 CALL                             R10 2 1
      108 SETTABLEKS                       R10 R9 K29 ["Layout"]
      110 GETIMPORT                        R10 K20 [ipairs]
      112 MOVE                             R11 R8
      113 CALL                             R10 1 3
      114 FORGPREP_INEXT                   R10
      115 LOADK                            R16 K45 ["Row_"]
      116 MOVE                             R17 R13
      117 CONCAT                           R15 R16 R17
      118 GETUPVAL                         R16 1
      119 GETTABLEKS                       R16 R16 K31 ["createElement"]
      121 LOADK                            R17 K46 ["Frame"]
      122 DUPTABLE                         R18 K52 [{["BackgroundTransparency"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["LayoutOrder"], ["Size"]}]
      123 MODK                             R20 R13 K53 [2]
      124 JUMPIFNOTEQKN                    R20 K50 [0] ; [+3]
      126 LOADK                            R19 K54 [0.96]
      127 JUMP                             ; [+1]
      128 LOADN                            R19 1
      129 SETTABLEKS                       R19 R18 K47 ["BackgroundTransparency"]
      131 SETTABLEKS                       R5 R18 K48 ["BackgroundColor3"]
      133 SETTABLEKS                       R13 R18 K38 ["LayoutOrder"]
      135 GETIMPORT                        R19 K56 [UDim2.new]
      137 LOADN                            R20 1
      138 LOADN                            R21 0
      139 LOADN                            R22 0
      140 LOADN                            R23 22
      141 CALL                             R19 4 1
      142 SETTABLEKS                       R19 R18 K51 ["Size"]
      144 DUPTABLE                         R19 K59 [{"AssetId", "Reason"}]
      145 GETUPVAL                         R20 1
      146 GETTABLEKS                       R20 R20 K31 ["createElement"]
      148 LOADK                            R21 K60 ["TextBox"]
      149 DUPTABLE                         R22 K74 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ClearTextOnFocus"] = False, ["Font"], ["Position"], ["Size"], ["Text"], ["TextEditable"] = False, ["TextSize"], ["TextColor3"], ["TextXAlignment"], ["TextTruncate"], ["ClipsDescendants"] = True}]
      150 GETUPVAL                         R23 2
      151 GETTABLEKS                       R23 R23 K75 ["FONT"]
      153 SETTABLEKS                       R23 R22 K64 ["Font"]
      155 GETIMPORT                        R23 K56 [UDim2.new]
      157 LOADN                            R24 0
      158 LOADN                            R25 0
      159 LOADN                            R26 0
      160 LOADN                            R27 0
      161 CALL                             R23 4 1
      162 SETTABLEKS                       R23 R22 K65 ["Position"]
      164 GETIMPORT                        R23 K56 [UDim2.new]
      166 LOADK                            R24 K76 [0.6]
      167 LOADN                            R25 -4
      168 LOADN                            R26 1
      169 LOADN                            R27 0
      170 CALL                             R23 4 1
      171 SETTABLEKS                       R23 R22 K51 ["Size"]
      173 LOADK                            R24 K77 ["rbxassetid://"]
      174 GETTABLEKS                       R25 R14 K21 ["id"]
      176 CONCAT                           R23 R24 R25
      177 SETTABLEKS                       R23 R22 K66 ["Text"]
      179 GETUPVAL                         R23 2
      180 GETTABLEKS                       R23 R23 K78 ["FONT_SIZE_SMALL"]
      182 SETTABLEKS                       R23 R22 K68 ["TextSize"]
      184 SETTABLEKS                       R5 R22 K69 ["TextColor3"]
      186 GETIMPORT                        R23 K80 [Enum.TextXAlignment.Left]
      188 SETTABLEKS                       R23 R22 K70 ["TextXAlignment"]
      190 GETIMPORT                        R23 K82 [Enum.TextTruncate.AtEnd]
      192 SETTABLEKS                       R23 R22 K71 ["TextTruncate"]
      194 DUPTABLE                         R23 K83 [{"Padding"}]
      195 GETUPVAL                         R24 1
      196 GETTABLEKS                       R24 R24 K31 ["createElement"]
      198 LOADK                            R25 K84 ["UIPadding"]
      199 DUPTABLE                         R26 K86 [{"PaddingLeft"}]
      200 GETIMPORT                        R27 K44 [UDim.new]
      202 LOADN                            R28 0
      203 LOADN                            R29 4
      204 CALL                             R27 2 1
      205 SETTABLEKS                       R27 R26 K85 ["PaddingLeft"]
      207 CALL                             R24 2 1
      208 SETTABLEKS                       R24 R23 K35 ["Padding"]
      210 CALL                             R20 3 1
      211 SETTABLEKS                       R20 R19 K57 ["AssetId"]
      213 GETUPVAL                         R20 1
      214 GETTABLEKS                       R20 R20 K31 ["createElement"]
      216 LOADK                            R21 K87 ["TextLabel"]
      217 DUPTABLE                         R22 K89 [{["BackgroundTransparency"] = 1, ["Font"], ["AnchorPoint"], ["Position"], ["Size"], ["Text"], ["TextSize"], ["TextColor3"], ["TextXAlignment"], ["TextTruncate"]}]
      218 GETUPVAL                         R23 2
      219 GETTABLEKS                       R23 R23 K75 ["FONT"]
      221 SETTABLEKS                       R23 R22 K64 ["Font"]
      223 GETIMPORT                        R23 K91 [Vector2.new]
      225 LOADN                            R24 1
      226 LOADN                            R25 0
      227 CALL                             R23 2 1
      228 SETTABLEKS                       R23 R22 K88 ["AnchorPoint"]
      230 GETIMPORT                        R23 K93 [UDim2.fromScale]
      232 LOADN                            R24 1
      233 LOADN                            R25 0
      234 CALL                             R23 2 1
      235 SETTABLEKS                       R23 R22 K65 ["Position"]
      237 GETIMPORT                        R23 K56 [UDim2.new]
      239 LOADK                            R24 K94 [0.4]
      240 LOADN                            R25 -4
      241 LOADN                            R26 1
      242 LOADN                            R27 0
      243 CALL                             R23 4 1
      244 SETTABLEKS                       R23 R22 K51 ["Size"]
      246 GETTABLEKS                       R23 R14 K22 ["reason"]
      248 SETTABLEKS                       R23 R22 K66 ["Text"]
      250 GETUPVAL                         R23 2
      251 GETTABLEKS                       R23 R23 K78 ["FONT_SIZE_SMALL"]
      253 SETTABLEKS                       R23 R22 K68 ["TextSize"]
      255 SETTABLEKS                       R5 R22 K69 ["TextColor3"]
      257 GETIMPORT                        R23 K80 [Enum.TextXAlignment.Left]
      259 SETTABLEKS                       R23 R22 K70 ["TextXAlignment"]
      261 GETIMPORT                        R23 K82 [Enum.TextTruncate.AtEnd]
      263 SETTABLEKS                       R23 R22 K71 ["TextTruncate"]
      265 DUPTABLE                         R23 K83 [{"Padding"}]
      266 GETUPVAL                         R24 1
      267 GETTABLEKS                       R24 R24 K31 ["createElement"]
      269 LOADK                            R25 K84 ["UIPadding"]
      270 DUPTABLE                         R26 K86 [{"PaddingLeft"}]
      271 GETIMPORT                        R27 K44 [UDim.new]
      273 LOADN                            R28 0
      274 LOADN                            R29 4
      275 CALL                             R27 2 1
      276 SETTABLEKS                       R27 R26 K85 ["PaddingLeft"]
      278 CALL                             R24 2 1
      279 SETTABLEKS                       R24 R23 K35 ["Padding"]
      281 CALL                             R20 3 1
      282 SETTABLEKS                       R20 R19 K58 ["Reason"]
      284 CALL                             R16 3 1
      285 SETTABLE                         R16 R9 R15
      286 FORGLOOP                         R10 2 [inext] ; [-172]
      288 GETUPVAL                         R10 1
      289 GETTABLEKS                       R10 R10 K31 ["createElement"]
      291 GETUPVAL                         R11 3
      292 NEWTABLE                         R12 16 0
      294 LOADK                            R13 K95 ["Roblox Studio"]
      295 SETTABLEKS                       R13 R12 K96 ["Title"]
      297 LOADK                            R13 K97 ["ModelUploadWarningDialog"]
      298 SETTABLEKS                       R13 R12 K98 ["Name"]
      300 GETUPVAL                         R13 4
      301 SETTABLEKS                       R13 R12 K51 ["Size"]
      303 GETUPVAL                         R13 5
      304 SETTABLEKS                       R13 R12 K99 ["MinSize"]
      306 LOADB                            R13 1
      307 SETTABLEKS                       R13 R12 K100 ["Resizable"]
      309 LOADB                            R13 1
      310 SETTABLEKS                       R13 R12 K101 ["Modal"]
      312 GETTABLEKS                       R13 R1 K102 ["Plugin"]
      314 NAMECALL                         R13 R13 K103 ["get"]
      316 CALL                             R13 1 1
      317 SETTABLEKS                       R13 R12 K104 ["plugin"]
      319 GETUPVAL                         R13 1
      320 GETTABLEKS                       R13 R13 K105 ["Change"]
      322 GETTABLEKS                       R13 R13 K106 ["Enabled"]
      324 GETTABLEKS                       R14 R0 K107 ["onEnabledChanged"]
      326 SETTABLE                         R14 R12 R13
      327 GETUPVAL                         R13 1
      328 GETTABLEKS                       R13 R13 K108 ["Event"]
      330 GETTABLEKS                       R13 R13 K109 ["AncestryChanged"]
      332 GETTABLEKS                       R14 R0 K110 ["onAncestryChanged"]
      334 SETTABLE                         R14 R12 R13
      335 DUPTABLE                         R13 K112 [{"Background"}]
      336 GETUPVAL                         R14 1
      337 GETTABLEKS                       R14 R14 K31 ["createElement"]
      339 LOADK                            R15 K46 ["Frame"]
      340 DUPTABLE                         R16 K113 [{"Size", "BackgroundColor3"}]
      341 GETIMPORT                        R17 K93 [UDim2.fromScale]
      343 LOADN                            R18 1
      344 LOADN                            R19 1
      345 CALL                             R17 2 1
      346 SETTABLEKS                       R17 R16 K51 ["Size"]
      348 GETTABLEKS                       R17 R2 K4 ["messageBox"]
      350 GETTABLEKS                       R17 R17 K114 ["backgroundColor"]
      352 SETTABLEKS                       R17 R16 K48 ["BackgroundColor3"]
      354 DUPTABLE                         R17 K119 [{"UIPadding", "Header", "TableArea", "InfoBar", "ButtonBar"}]
      355 GETUPVAL                         R18 1
      356 GETTABLEKS                       R18 R18 K31 ["createElement"]
      358 LOADK                            R19 K84 ["UIPadding"]
      359 DUPTABLE                         R20 K123 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      360 GETIMPORT                        R21 K44 [UDim.new]
      362 LOADN                            R22 0
      363 LOADN                            R23 12
      364 CALL                             R21 2 1
      365 SETTABLEKS                       R21 R20 K120 ["PaddingTop"]
      367 GETIMPORT                        R21 K44 [UDim.new]
      369 LOADN                            R22 0
      370 LOADN                            R23 12
      371 CALL                             R21 2 1
      372 SETTABLEKS                       R21 R20 K121 ["PaddingBottom"]
      374 GETIMPORT                        R21 K44 [UDim.new]
      376 LOADN                            R22 0
      377 LOADN                            R23 12
      378 CALL                             R21 2 1
      379 SETTABLEKS                       R21 R20 K85 ["PaddingLeft"]
      381 GETIMPORT                        R21 K44 [UDim.new]
      383 LOADN                            R22 0
      384 LOADN                            R23 12
      385 CALL                             R21 2 1
      386 SETTABLEKS                       R21 R20 K122 ["PaddingRight"]
      388 CALL                             R18 2 1
      389 SETTABLEKS                       R18 R17 K84 ["UIPadding"]
      391 GETUPVAL                         R18 1
      392 GETTABLEKS                       R18 R18 K31 ["createElement"]
      394 LOADK                            R19 K46 ["Frame"]
      395 DUPTABLE                         R20 K124 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      396 GETIMPORT                        R21 K56 [UDim2.new]
      398 LOADN                            R22 0
      399 LOADN                            R23 0
      400 LOADN                            R24 0
      401 LOADN                            R25 0
      402 CALL                             R21 4 1
      403 SETTABLEKS                       R21 R20 K65 ["Position"]
      405 GETIMPORT                        R21 K56 [UDim2.new]
      407 LOADN                            R22 1
      408 LOADN                            R23 0
      409 LOADN                            R24 0
      410 LOADN                            R25 100
      411 CALL                             R21 4 1
      412 SETTABLEKS                       R21 R20 K51 ["Size"]
      414 DUPTABLE                         R21 K127 [{"Icon", "Title", "Subtitle"}]
      415 GETUPVAL                         R22 1
      416 GETTABLEKS                       R22 R22 K31 ["createElement"]
      418 LOADK                            R23 K128 ["ImageLabel"]
      419 DUPTABLE                         R24 K131 [{["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"], ["Position"], ["Size"]}]
      420 GETUPVAL                         R25 6
      421 GETTABLEKS                       R25 R25 K132 ["WARNING_ICON"]
      423 SETTABLEKS                       R25 R24 K129 ["Image"]
      425 GETTABLEKS                       R25 R2 K133 ["publishAsset"]
      427 GETTABLEKS                       R25 R25 K134 ["warningIconColor"]
      429 SETTABLEKS                       R25 R24 K130 ["ImageColor3"]
      431 GETIMPORT                        R25 K136 [UDim2.fromOffset]
      433 LOADN                            R26 0
      434 LOADN                            R27 12
      435 CALL                             R25 2 1
      436 SETTABLEKS                       R25 R24 K65 ["Position"]
      438 GETIMPORT                        R25 K136 [UDim2.fromOffset]
      440 LOADN                            R26 20
      441 LOADN                            R27 20
      442 CALL                             R25 2 1
      443 SETTABLEKS                       R25 R24 K51 ["Size"]
      445 CALL                             R22 2 1
      446 SETTABLEKS                       R22 R21 K125 ["Icon"]
      448 GETUPVAL                         R22 1
      449 GETTABLEKS                       R22 R22 K31 ["createElement"]
      451 LOADK                            R23 K60 ["TextBox"]
      452 DUPTABLE                         R24 K138 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ClearTextOnFocus"] = False, ["Font"], ["Position"], ["Size"], ["Text"], ["TextEditable"] = False, ["TextWrapped"] = True, ["TextXAlignment"], ["TextSize"], ["TextColor3"]}]
      453 GETUPVAL                         R25 2
      454 GETTABLEKS                       R25 R25 K139 ["FONT_BOLD"]
      456 SETTABLEKS                       R25 R24 K64 ["Font"]
      458 GETIMPORT                        R25 K136 [UDim2.fromOffset]
      460 LOADN                            R26 28
      461 LOADN                            R27 0
      462 CALL                             R25 2 1
      463 SETTABLEKS                       R25 R24 K65 ["Position"]
      465 GETIMPORT                        R25 K56 [UDim2.new]
      467 LOADN                            R26 1
      468 LOADN                            R27 -28
      469 LOADN                            R28 0
      470 LOADN                            R29 44
      471 CALL                             R25 4 1
      472 SETTABLEKS                       R25 R24 K51 ["Size"]
      474 LOADK                            R27 K14 ["ModelUploadWarning"]
      475 LOADK                            R28 K96 ["Title"]
      476 NAMECALL                         R25 R3 K16 ["getText"]
      478 CALL                             R25 3 1
      479 SETTABLEKS                       R25 R24 K66 ["Text"]
      481 GETIMPORT                        R25 K80 [Enum.TextXAlignment.Left]
      483 SETTABLEKS                       R25 R24 K70 ["TextXAlignment"]
      485 GETUPVAL                         R25 2
      486 GETTABLEKS                       R25 R25 K140 ["FONT_SIZE_MEDIUM"]
      488 SETTABLEKS                       R25 R24 K68 ["TextSize"]
      490 SETTABLEKS                       R5 R24 K69 ["TextColor3"]
      492 CALL                             R22 2 1
      493 SETTABLEKS                       R22 R21 K96 ["Title"]
      495 GETUPVAL                         R22 1
      496 GETTABLEKS                       R22 R22 K31 ["createElement"]
      498 LOADK                            R23 K87 ["TextLabel"]
      499 DUPTABLE                         R24 K141 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextSize"], ["TextColor3"], ["TextXAlignment"], ["TextWrapped"] = True}]
      500 GETUPVAL                         R25 2
      501 GETTABLEKS                       R25 R25 K75 ["FONT"]
      503 SETTABLEKS                       R25 R24 K64 ["Font"]
      505 GETIMPORT                        R25 K136 [UDim2.fromOffset]
      507 LOADN                            R26 28
      508 LOADN                            R27 46
      509 CALL                             R25 2 1
      510 SETTABLEKS                       R25 R24 K65 ["Position"]
      512 GETIMPORT                        R25 K56 [UDim2.new]
      514 LOADN                            R26 1
      515 LOADN                            R27 -28
      516 LOADN                            R28 0
      517 LOADN                            R29 54
      518 CALL                             R25 4 1
      519 SETTABLEKS                       R25 R24 K51 ["Size"]
      521 LOADK                            R27 K14 ["ModelUploadWarning"]
      522 LOADK                            R28 K126 ["Subtitle"]
      523 NAMECALL                         R25 R3 K16 ["getText"]
      525 CALL                             R25 3 1
      526 SETTABLEKS                       R25 R24 K66 ["Text"]
      528 GETUPVAL                         R25 2
      529 GETTABLEKS                       R25 R25 K78 ["FONT_SIZE_SMALL"]
      531 SETTABLEKS                       R25 R24 K68 ["TextSize"]
      533 SETTABLEKS                       R5 R24 K69 ["TextColor3"]
      535 GETIMPORT                        R25 K80 [Enum.TextXAlignment.Left]
      537 SETTABLEKS                       R25 R24 K70 ["TextXAlignment"]
      539 CALL                             R22 2 1
      540 SETTABLEKS                       R22 R21 K126 ["Subtitle"]
      542 CALL                             R18 3 1
      543 SETTABLEKS                       R18 R17 K115 ["Header"]
      545 GETUPVAL                         R18 1
      546 GETTABLEKS                       R18 R18 K31 ["createElement"]
      548 LOADK                            R19 K46 ["Frame"]
      549 DUPTABLE                         R20 K124 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      550 GETIMPORT                        R21 K136 [UDim2.fromOffset]
      552 LOADN                            R22 0
      553 LOADN                            R23 110
      554 CALL                             R21 2 1
      555 SETTABLEKS                       R21 R20 K65 ["Position"]
      557 GETIMPORT                        R21 K56 [UDim2.new]
      559 LOADN                            R22 1
      560 LOADN                            R23 0
      561 LOADN                            R24 1
      562 LOADN                            R25 -174
      563 CALL                             R21 4 1
      564 SETTABLEKS                       R21 R20 K51 ["Size"]
      566 DUPTABLE                         R21 K144 [{"TableHeader", "TableRows"}]
      567 GETUPVAL                         R22 1
      568 GETTABLEKS                       R22 R22 K31 ["createElement"]
      570 LOADK                            R23 K46 ["Frame"]
      571 DUPTABLE                         R24 K124 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      572 GETIMPORT                        R25 K56 [UDim2.new]
      574 LOADN                            R26 0
      575 LOADN                            R27 0
      576 LOADN                            R28 0
      577 LOADN                            R29 0
      578 CALL                             R25 4 1
      579 SETTABLEKS                       R25 R24 K65 ["Position"]
      581 GETIMPORT                        R25 K56 [UDim2.new]
      583 LOADN                            R26 1
      584 LOADN                            R27 0
      585 LOADN                            R28 0
      586 LOADN                            R29 24
      587 CALL                             R25 4 1
      588 SETTABLEKS                       R25 R24 K51 ["Size"]
      590 DUPTABLE                         R25 K149 [{"AssetIdLabel", "ColumnDivider", "ReasonLabel", "BottomSeparator"}]
      591 GETUPVAL                         R26 1
      592 GETTABLEKS                       R26 R26 K31 ["createElement"]
      594 LOADK                            R27 K87 ["TextLabel"]
      595 DUPTABLE                         R28 K150 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextSize"], ["TextColor3"], ["TextXAlignment"]}]
      596 GETUPVAL                         R29 2
      597 GETTABLEKS                       R29 R29 K139 ["FONT_BOLD"]
      599 SETTABLEKS                       R29 R28 K64 ["Font"]
      601 GETIMPORT                        R29 K136 [UDim2.fromOffset]
      603 LOADN                            R30 4
      604 LOADN                            R31 0
      605 CALL                             R29 2 1
      606 SETTABLEKS                       R29 R28 K65 ["Position"]
      608 GETIMPORT                        R29 K56 [UDim2.new]
      610 LOADK                            R30 K76 [0.6]
      611 LOADN                            R31 -8
      612 LOADN                            R32 1
      613 LOADN                            R33 0
      614 CALL                             R29 4 1
      615 SETTABLEKS                       R29 R28 K51 ["Size"]
      617 LOADK                            R31 K14 ["ModelUploadWarning"]
      618 LOADK                            R32 K151 ["ColumnAssetId"]
      619 NAMECALL                         R29 R3 K16 ["getText"]
      621 CALL                             R29 3 1
      622 SETTABLEKS                       R29 R28 K66 ["Text"]
      624 GETUPVAL                         R29 2
      625 GETTABLEKS                       R29 R29 K78 ["FONT_SIZE_SMALL"]
      627 SETTABLEKS                       R29 R28 K68 ["TextSize"]
      629 SETTABLEKS                       R5 R28 K69 ["TextColor3"]
      631 GETIMPORT                        R29 K80 [Enum.TextXAlignment.Left]
      633 SETTABLEKS                       R29 R28 K70 ["TextXAlignment"]
      635 CALL                             R26 2 1
      636 SETTABLEKS                       R26 R25 K145 ["AssetIdLabel"]
      638 GETUPVAL                         R26 1
      639 GETTABLEKS                       R26 R26 K31 ["createElement"]
      641 LOADK                            R27 K46 ["Frame"]
      642 DUPTABLE                         R28 K152 [{["BackgroundColor3"], ["BackgroundTransparency"] = 0, ["BorderSizePixel"] = 0, ["Position"], ["Size"]}]
      643 SETTABLEKS                       R6 R28 K48 ["BackgroundColor3"]
      645 GETIMPORT                        R29 K56 [UDim2.new]
      647 LOADK                            R30 K76 [0.6]
      648 LOADN                            R31 0
      649 LOADN                            R32 0
      650 LOADN                            R33 2
      651 CALL                             R29 4 1
      652 SETTABLEKS                       R29 R28 K65 ["Position"]
      654 GETIMPORT                        R29 K56 [UDim2.new]
      656 LOADN                            R30 0
      657 LOADN                            R31 1
      658 LOADN                            R32 1
      659 LOADN                            R33 -4
      660 CALL                             R29 4 1
      661 SETTABLEKS                       R29 R28 K51 ["Size"]
      663 CALL                             R26 2 1
      664 SETTABLEKS                       R26 R25 K146 ["ColumnDivider"]
      666 GETUPVAL                         R26 1
      667 GETTABLEKS                       R26 R26 K31 ["createElement"]
      669 LOADK                            R27 K87 ["TextLabel"]
      670 DUPTABLE                         R28 K153 [{["BackgroundTransparency"] = 1, ["Font"], ["AnchorPoint"], ["Position"], ["Size"], ["Text"], ["TextSize"], ["TextColor3"], ["TextXAlignment"]}]
      671 GETUPVAL                         R29 2
      672 GETTABLEKS                       R29 R29 K139 ["FONT_BOLD"]
      674 SETTABLEKS                       R29 R28 K64 ["Font"]
      676 GETIMPORT                        R29 K91 [Vector2.new]
      678 LOADN                            R30 1
      679 LOADN                            R31 0
      680 CALL                             R29 2 1
      681 SETTABLEKS                       R29 R28 K88 ["AnchorPoint"]
      683 GETIMPORT                        R29 K56 [UDim2.new]
      685 LOADN                            R30 1
      686 LOADN                            R31 -4
      687 LOADN                            R32 0
      688 LOADN                            R33 0
      689 CALL                             R29 4 1
      690 SETTABLEKS                       R29 R28 K65 ["Position"]
      692 GETIMPORT                        R29 K56 [UDim2.new]
      694 LOADK                            R30 K94 [0.4]
      695 LOADN                            R31 -8
      696 LOADN                            R32 1
      697 LOADN                            R33 0
      698 CALL                             R29 4 1
      699 SETTABLEKS                       R29 R28 K51 ["Size"]
      701 LOADK                            R31 K14 ["ModelUploadWarning"]
      702 LOADK                            R32 K154 ["ColumnReason"]
      703 NAMECALL                         R29 R3 K16 ["getText"]
      705 CALL                             R29 3 1
      706 SETTABLEKS                       R29 R28 K66 ["Text"]
      708 GETUPVAL                         R29 2
      709 GETTABLEKS                       R29 R29 K78 ["FONT_SIZE_SMALL"]
      711 SETTABLEKS                       R29 R28 K68 ["TextSize"]
      713 SETTABLEKS                       R5 R28 K69 ["TextColor3"]
      715 GETIMPORT                        R29 K80 [Enum.TextXAlignment.Left]
      717 SETTABLEKS                       R29 R28 K70 ["TextXAlignment"]
      719 CALL                             R26 2 1
      720 SETTABLEKS                       R26 R25 K147 ["ReasonLabel"]
      722 GETUPVAL                         R26 1
      723 GETTABLEKS                       R26 R26 K31 ["createElement"]
      725 LOADK                            R27 K46 ["Frame"]
      726 DUPTABLE                         R28 K155 [{["AnchorPoint"], ["BackgroundColor3"], ["BackgroundTransparency"] = 0, ["BorderSizePixel"] = 0, ["Position"], ["Size"]}]
      727 GETIMPORT                        R29 K91 [Vector2.new]
      729 LOADN                            R30 0
      730 LOADN                            R31 1
      731 CALL                             R29 2 1
      732 SETTABLEKS                       R29 R28 K88 ["AnchorPoint"]
      734 SETTABLEKS                       R6 R28 K48 ["BackgroundColor3"]
      736 GETIMPORT                        R29 K93 [UDim2.fromScale]
      738 LOADN                            R30 0
      739 LOADN                            R31 1
      740 CALL                             R29 2 1
      741 SETTABLEKS                       R29 R28 K65 ["Position"]
      743 GETIMPORT                        R29 K56 [UDim2.new]
      745 LOADN                            R30 1
      746 LOADN                            R31 0
      747 LOADN                            R32 0
      748 LOADN                            R33 1
      749 CALL                             R29 4 1
      750 SETTABLEKS                       R29 R28 K51 ["Size"]
      752 CALL                             R26 2 1
      753 SETTABLEKS                       R26 R25 K148 ["BottomSeparator"]
      755 CALL                             R22 3 1
      756 SETTABLEKS                       R22 R21 K142 ["TableHeader"]
      758 GETUPVAL                         R22 1
      759 GETTABLEKS                       R22 R22 K31 ["createElement"]
      761 GETUPVAL                         R23 7
      762 DUPTABLE                         R24 K158 [{"Position", "Size", "AutomaticCanvasSize", "CanvasSize"}]
      763 GETIMPORT                        R25 K136 [UDim2.fromOffset]
      765 LOADN                            R26 0
      766 LOADN                            R27 25
      767 CALL                             R25 2 1
      768 SETTABLEKS                       R25 R24 K65 ["Position"]
      770 GETIMPORT                        R25 K56 [UDim2.new]
      772 LOADN                            R26 1
      773 LOADN                            R27 0
      774 LOADN                            R28 1
      775 LOADN                            R29 -25
      776 CALL                             R25 4 1
      777 SETTABLEKS                       R25 R24 K51 ["Size"]
      779 GETIMPORT                        R25 K161 [Enum.AutomaticSize.Y]
      781 SETTABLEKS                       R25 R24 K156 ["AutomaticCanvasSize"]
      783 GETIMPORT                        R25 K93 [UDim2.fromScale]
      785 LOADN                            R26 1
      786 LOADN                            R27 0
      787 CALL                             R25 2 1
      788 SETTABLEKS                       R25 R24 K157 ["CanvasSize"]
      790 MOVE                             R25 R9
      791 CALL                             R22 3 1
      792 SETTABLEKS                       R22 R21 K143 ["TableRows"]
      794 CALL                             R18 3 1
      795 SETTABLEKS                       R18 R17 K116 ["TableArea"]
      797 GETUPVAL                         R18 1
      798 GETTABLEKS                       R18 R18 K31 ["createElement"]
      800 LOADK                            R19 K46 ["Frame"]
      801 DUPTABLE                         R20 K124 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      802 GETIMPORT                        R21 K56 [UDim2.new]
      804 LOADN                            R22 0
      805 LOADN                            R23 0
      806 LOADN                            R24 1
      807 LOADN                            R25 -58
      808 CALL                             R21 4 1
      809 SETTABLEKS                       R21 R20 K65 ["Position"]
      811 GETIMPORT                        R21 K56 [UDim2.new]
      813 LOADN                            R22 1
      814 LOADN                            R23 0
      815 LOADN                            R24 0
      816 LOADN                            R25 18
      817 CALL                             R21 4 1
      818 SETTABLEKS                       R21 R20 K51 ["Size"]
      820 DUPTABLE                         R21 K163 [{"Label"}]
      821 GETUPVAL                         R22 1
      822 GETTABLEKS                       R22 R22 K31 ["createElement"]
      824 LOADK                            R23 K87 ["TextLabel"]
      825 DUPTABLE                         R24 K164 [{["BackgroundTransparency"] = 1, ["Font"], ["Size"], ["Text"], ["TextSize"], ["TextColor3"], ["TextXAlignment"], ["TextTruncate"]}]
      826 GETUPVAL                         R25 2
      827 GETTABLEKS                       R25 R25 K75 ["FONT"]
      829 SETTABLEKS                       R25 R24 K64 ["Font"]
      831 GETIMPORT                        R25 K93 [UDim2.fromScale]
      833 LOADN                            R26 1
      834 LOADN                            R27 1
      835 CALL                             R25 2 1
      836 SETTABLEKS                       R25 R24 K51 ["Size"]
      838 LOADK                            R27 K14 ["ModelUploadWarning"]
      839 LOADK                            R28 K165 ["AiAssistantTip"]
      840 NAMECALL                         R25 R3 K16 ["getText"]
      842 CALL                             R25 3 1
      843 SETTABLEKS                       R25 R24 K66 ["Text"]
      845 GETUPVAL                         R25 2
      846 GETTABLEKS                       R25 R25 K78 ["FONT_SIZE_SMALL"]
      848 SETTABLEKS                       R25 R24 K68 ["TextSize"]
      850 SETTABLEKS                       R5 R24 K69 ["TextColor3"]
      852 GETIMPORT                        R25 K80 [Enum.TextXAlignment.Left]
      854 SETTABLEKS                       R25 R24 K70 ["TextXAlignment"]
      856 GETIMPORT                        R25 K82 [Enum.TextTruncate.AtEnd]
      858 SETTABLEKS                       R25 R24 K71 ["TextTruncate"]
      860 CALL                             R22 2 1
      861 SETTABLEKS                       R22 R21 K162 ["Label"]
      863 CALL                             R18 3 1
      864 SETTABLEKS                       R18 R17 K117 ["InfoBar"]
      866 GETUPVAL                         R18 1
      867 GETTABLEKS                       R18 R18 K31 ["createElement"]
      869 LOADK                            R19 K46 ["Frame"]
      870 DUPTABLE                         R20 K166 [{["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      871 GETIMPORT                        R21 K91 [Vector2.new]
      873 LOADN                            R22 0
      874 LOADN                            R23 1
      875 CALL                             R21 2 1
      876 SETTABLEKS                       R21 R20 K88 ["AnchorPoint"]
      878 GETIMPORT                        R21 K93 [UDim2.fromScale]
      880 LOADN                            R22 0
      881 LOADN                            R23 1
      882 CALL                             R21 2 1
      883 SETTABLEKS                       R21 R20 K65 ["Position"]
      885 GETIMPORT                        R21 K56 [UDim2.new]
      887 LOADN                            R22 1
      888 LOADN                            R23 0
      889 LOADN                            R24 0
      890 LOADN                            R25 32
      891 CALL                             R21 4 1
      892 SETTABLEKS                       R21 R20 K51 ["Size"]
      894 DUPTABLE                         R21 K171 [{"CopiedLabel", "ButtonLayout", "CopyButton", "CloseButton"}]
      895 GETUPVAL                         R22 1
      896 GETTABLEKS                       R22 R22 K31 ["createElement"]
      898 LOADK                            R23 K87 ["TextLabel"]
      899 DUPTABLE                         R24 K173 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextSize"], ["TextColor3"], ["TextXAlignment"], ["Visible"]}]
      900 GETUPVAL                         R25 2
      901 GETTABLEKS                       R25 R25 K75 ["FONT"]
      903 SETTABLEKS                       R25 R24 K64 ["Font"]
      905 GETIMPORT                        R25 K56 [UDim2.new]
      907 LOADN                            R26 0
      908 LOADN                            R27 0
      909 LOADN                            R28 0
      910 LOADN                            R29 0
      911 CALL                             R25 4 1
      912 SETTABLEKS                       R25 R24 K65 ["Position"]
      914 GETIMPORT                        R25 K56 [UDim2.new]
      916 LOADN                            R26 0
      917 LOADN                            R27 70
      918 LOADN                            R28 1
      919 LOADN                            R29 0
      920 CALL                             R25 4 1
      921 SETTABLEKS                       R25 R24 K51 ["Size"]
      923 LOADK                            R27 K14 ["ModelUploadWarning"]
      924 LOADK                            R28 K174 ["Copied"]
      925 NAMECALL                         R25 R3 K16 ["getText"]
      927 CALL                             R25 3 1
      928 SETTABLEKS                       R25 R24 K66 ["Text"]
      930 GETUPVAL                         R25 2
      931 GETTABLEKS                       R25 R25 K78 ["FONT_SIZE_SMALL"]
      933 SETTABLEKS                       R25 R24 K68 ["TextSize"]
      935 SETTABLEKS                       R5 R24 K69 ["TextColor3"]
      937 GETIMPORT                        R25 K80 [Enum.TextXAlignment.Left]
      939 SETTABLEKS                       R25 R24 K70 ["TextXAlignment"]
      941 GETTABLEKS                       R25 R0 K175 ["state"]
      943 GETTABLEKS                       R25 R25 K176 ["copied"]
      945 SETTABLEKS                       R25 R24 K172 ["Visible"]
      947 CALL                             R22 2 1
      948 SETTABLEKS                       R22 R21 K167 ["CopiedLabel"]
      950 GETUPVAL                         R22 1
      951 GETTABLEKS                       R22 R22 K31 ["createElement"]
      953 LOADK                            R23 K32 ["UIListLayout"]
      954 DUPTABLE                         R24 K179 [{"FillDirection", "HorizontalAlignment", "SortOrder", "VerticalAlignment", "Padding"}]
      955 GETIMPORT                        R25 K181 [Enum.FillDirection.Horizontal]
      957 SETTABLEKS                       R25 R24 K34 ["FillDirection"]
      959 GETIMPORT                        R25 K183 [Enum.HorizontalAlignment.Right]
      961 SETTABLEKS                       R25 R24 K177 ["HorizontalAlignment"]
      963 GETIMPORT                        R25 K39 [Enum.SortOrder.LayoutOrder]
      965 SETTABLEKS                       R25 R24 K33 ["SortOrder"]
      967 GETIMPORT                        R25 K185 [Enum.VerticalAlignment.Center]
      969 SETTABLEKS                       R25 R24 K178 ["VerticalAlignment"]
      971 GETIMPORT                        R25 K44 [UDim.new]
      973 LOADN                            R26 0
      974 LOADN                            R27 8
      975 CALL                             R25 2 1
      976 SETTABLEKS                       R25 R24 K35 ["Padding"]
      978 CALL                             R22 2 1
      979 SETTABLEKS                       R22 R21 K168 ["ButtonLayout"]
      981 GETUPVAL                         R22 1
      982 GETTABLEKS                       R22 R22 K31 ["createElement"]
      984 LOADK                            R23 K186 ["TextButton"]
      985 NEWTABLE                         R24 16 0
      987 LOADB                            R25 1
      988 SETTABLEKS                       R25 R24 K187 ["AutoButtonColor"]
      990 GETTABLEKS                       R25 R2 K4 ["messageBox"]
      992 GETTABLEKS                       R25 R25 K114 ["backgroundColor"]
      994 SETTABLEKS                       R25 R24 K48 ["BackgroundColor3"]
      996 SETTABLEKS                       R6 R24 K188 ["BorderColor3"]
      998 LOADN                            R25 1
      999 SETTABLEKS                       R25 R24 K49 ["BorderSizePixel"]
     1001 GETUPVAL                         R25 2
     1002 GETTABLEKS                       R25 R25 K75 ["FONT"]
     1004 SETTABLEKS                       R25 R24 K64 ["Font"]
     1006 LOADN                            R25 1
     1007 SETTABLEKS                       R25 R24 K38 ["LayoutOrder"]
     1009 GETIMPORT                        R25 K56 [UDim2.new]
     1011 LOADN                            R26 0
     1012 LOADN                            R27 130
     1013 LOADN                            R28 1
     1014 LOADN                            R29 0
     1015 CALL                             R25 4 1
     1016 SETTABLEKS                       R25 R24 K51 ["Size"]
     1018 LOADK                            R27 K14 ["ModelUploadWarning"]
     1019 LOADK                            R28 K189 ["CopyToClipboard"]
     1020 NAMECALL                         R25 R3 K16 ["getText"]
     1022 CALL                             R25 3 1
     1023 SETTABLEKS                       R25 R24 K66 ["Text"]
     1025 GETUPVAL                         R25 2
     1026 GETTABLEKS                       R25 R25 K78 ["FONT_SIZE_SMALL"]
     1028 SETTABLEKS                       R25 R24 K68 ["TextSize"]
     1030 SETTABLEKS                       R5 R24 K69 ["TextColor3"]
     1032 GETUPVAL                         R25 1
     1033 GETTABLEKS                       R25 R25 K108 ["Event"]
     1035 GETTABLEKS                       R25 R25 K190 ["Activated"]
     1037 GETTABLEKS                       R26 R0 K191 ["onCopyButtonClicked"]
     1039 SETTABLE                         R26 R24 R25
     1040 CALL                             R22 2 1
     1041 SETTABLEKS                       R22 R21 K169 ["CopyButton"]
     1043 GETUPVAL                         R22 1
     1044 GETTABLEKS                       R22 R22 K31 ["createElement"]
     1046 GETUPVAL                         R23 8
     1047 DUPTABLE                         R24 K196 [{["index"] = 2, ["Text"], ["action"] = "close", ["onButtonClicked"]}]
     1048 LOADK                            R27 K197 ["AssetUploadResult"]
     1049 LOADK                            R28 K198 ["Close"]
     1050 NAMECALL                         R25 R3 K16 ["getText"]
     1052 CALL                             R25 3 1
     1053 SETTABLEKS                       R25 R24 K66 ["Text"]
     1055 GETTABLEKS                       R25 R0 K199 ["onCloseButtonClicked"]
     1057 SETTABLEKS                       R25 R24 K195 ["onButtonClicked"]
     1059 CALL                             R22 2 1
     1060 SETTABLEKS                       R22 R21 K170 ["CloseButton"]
     1062 CALL                             R18 3 1
     1063 SETTABLEKS                       R18 R17 K118 ["ButtonBar"]
     1065 CALL                             R14 3 1
     1066 SETTABLEKS                       R14 R13 K111 ["Background"]
     1068 CALL                             R10 3 -1
     1069 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Roact"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R2 K9 ["ContextServices"]
       21 GETTABLEKS                       R5 R4 K10 ["withContext"]
       23 GETIMPORT                        R6 K6 [require]
       25 GETTABLEKS                       R7 R0 K11 ["Src"]
       27 GETTABLEKS                       R7 R7 K12 ["Util"]
       29 GETTABLEKS                       R7 R7 K13 ["Constants"]
       31 CALL                             R6 1 1
       32 GETIMPORT                        R7 K6 [require]
       34 GETTABLEKS                       R8 R0 K11 ["Src"]
       36 GETTABLEKS                       R8 R8 K12 ["Util"]
       38 GETTABLEKS                       R8 R8 K14 ["Images"]
       40 CALL                             R7 1 1
       41 GETIMPORT                        R8 K6 [require]
       43 GETTABLEKS                       R9 R0 K11 ["Src"]
       45 GETTABLEKS                       R9 R9 K15 ["Components"]
       47 GETTABLEKS                       R9 R9 K16 ["PluginWidget"]
       49 GETTABLEKS                       R9 R9 K17 ["Dialog"]
       51 CALL                             R8 1 1
       52 GETIMPORT                        R9 K6 [require]
       54 GETTABLEKS                       R10 R0 K11 ["Src"]
       56 GETTABLEKS                       R10 R10 K15 ["Components"]
       58 GETTABLEKS                       R10 R10 K18 ["MessageBox"]
       60 GETTABLEKS                       R10 R10 K19 ["MessageBoxButton"]
       62 CALL                             R9 1 1
       63 GETIMPORT                        R10 K6 [require]
       65 GETTABLEKS                       R11 R0 K11 ["Src"]
       67 GETTABLEKS                       R11 R11 K15 ["Components"]
       69 GETTABLEKS                       R11 R11 K20 ["StyledScrollingFrame"]
       71 CALL                             R10 1 1
       72 GETIMPORT                        R11 K22 [game]
       74 LOADK                            R13 K23 ["StudioService"]
       75 NAMECALL                         R11 R11 K24 ["GetService"]
       77 CALL                             R11 2 1
       78 GETIMPORT                        R12 K27 [Vector2.new]
       80 LOADN                            R13 560
       81 LOADN                            R14 460
       82 CALL                             R12 2 1
       83 GETIMPORT                        R13 K27 [Vector2.new]
       85 LOADN                            R14 400
       86 LOADN                            R15 300
       87 CALL                             R13 2 1
       88 NEWTABLE                         R14 0 3
       90 LOADK                            R15 K28 ["BadPermissionState"]
       91 LOADK                            R16 K29 ["StoreIneligible"]
       92 LOADK                            R17 K30 ["NotFound"]
       93 SETLIST                          R14 R15 3 [1]
       95 GETTABLEKS                       R15 R3 K31 ["PureComponent"]
       97 LOADK                            R17 K32 ["ModelUploadWarningDialog"]
       98 NAMECALL                         R15 R15 K33 ["extend"]
      100 CALL                             R15 2 1
      101 DUPCLOSURE                       R16 K34 [PROTO_4]
      102 CAPTURE                          VAL R14
      103 CAPTURE                          VAL R11
      104 SETTABLEKS                       R16 R15 K35 ["init"]
      106 DUPCLOSURE                       R16 K36 [PROTO_5]
      107 SETTABLEKS                       R16 R15 K37 ["willUnmount"]
      109 DUPCLOSURE                       R16 K38 [PROTO_6]
      110 CAPTURE                          VAL R14
      111 CAPTURE                          VAL R3
      112 CAPTURE                          VAL R6
      113 CAPTURE                          VAL R8
      114 CAPTURE                          VAL R12
      115 CAPTURE                          VAL R13
      116 CAPTURE                          VAL R7
      117 CAPTURE                          VAL R10
      118 CAPTURE                          VAL R9
      119 SETTABLEKS                       R16 R15 K39 ["render"]
      121 MOVE                             R16 R5
      122 DUPTABLE                         R17 K43 [{"Plugin", "Stylizer", "Localization"}]
      123 GETTABLEKS                       R18 R4 K40 ["Plugin"]
      125 SETTABLEKS                       R18 R17 K40 ["Plugin"]
      127 GETTABLEKS                       R18 R4 K41 ["Stylizer"]
      129 SETTABLEKS                       R18 R17 K41 ["Stylizer"]
      131 GETTABLEKS                       R18 R4 K42 ["Localization"]
      133 SETTABLEKS                       R18 R17 K42 ["Localization"]
      135 CALL                             R16 1 1
      136 MOVE                             R17 R15
      137 CALL                             R16 1 1
      138 MOVE                             R15 R16
      139 RETURN                           R15 1
