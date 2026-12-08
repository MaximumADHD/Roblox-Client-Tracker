PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R4 2
        3 GETTABLEKS                       R4 R4 K0 ["AVATAR_IMPORTER_DEVHUB"]
        5 NAMECALL                         R2 R2 K1 ["GetDocumentationUrl"]
        7 CALL                             R2 2 -1
        8 NAMECALL                         R0 R0 K2 ["OpenBrowserWindow"]
       10 CALL                             R0 -1 0
       11 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 LOADK                            R2 K1 ["Frame"]
        4 DUPTABLE                         R3 K6 [{["Name"] = "ErrorPrompt", ["Size"], ["BackgroundColor3"]}]
        5 GETIMPORT                        R4 K9 [UDim2.fromScale]
        7 LOADN                            R5 1
        8 LOADN                            R6 1
        9 CALL                             R4 2 1
       10 SETTABLEKS                       R4 R3 K4 ["Size"]
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K10 ["Theme"]
       15 GETIMPORT                        R6 K14 [Enum.StudioStyleGuideColor.MainBackground]
       17 GETIMPORT                        R7 K17 [Enum.StudioStyleGuideModifier.Default]
       19 NAMECALL                         R4 R4 K18 ["GetColor"]
       21 CALL                             R4 3 1
       22 SETTABLEKS                       R4 R3 K5 ["BackgroundColor3"]
       24 DUPTABLE                         R4 K26 [{"errorIcon", "errorTitle", "requirementsHeader", "requirements", "bottomDescription", "infoLink", "buttons"}]
       25 GETUPVAL                         R5 0
       26 GETTABLEKS                       R5 R5 K0 ["createElement"]
       28 LOADK                            R6 K27 ["ImageLabel"]
       29 DUPTABLE                         R7 K32 [{["BackgroundTransparency"] = 1, ["Image"], ["Size"], ["Position"]}]
       30 GETUPVAL                         R8 2
       31 GETTABLEKS                       R8 R8 K33 ["ERROR_ICON"]
       33 SETTABLEKS                       R8 R7 K30 ["Image"]
       35 GETIMPORT                        R8 K35 [UDim2.fromOffset]
       37 LOADN                            R9 22
       38 LOADN                            R10 22
       39 CALL                             R8 2 1
       40 SETTABLEKS                       R8 R7 K4 ["Size"]
       42 GETIMPORT                        R8 K35 [UDim2.fromOffset]
       44 LOADN                            R9 30
       45 LOADN                            R10 20
       46 CALL                             R8 2 1
       47 SETTABLEKS                       R8 R7 K31 ["Position"]
       49 CALL                             R5 2 1
       50 SETTABLEKS                       R5 R4 K19 ["errorIcon"]
       52 GETUPVAL                         R5 0
       53 GETTABLEKS                       R5 R5 K0 ["createElement"]
       55 LOADK                            R6 K36 ["TextLabel"]
       56 DUPTABLE                         R7 K45 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["ClipsDescendants"] = True, ["TextColor3"]}]
       57 GETUPVAL                         R8 3
       58 GETTABLEKS                       R8 R8 K46 ["FONT"]
       60 SETTABLEKS                       R8 R7 K37 ["Font"]
       62 GETIMPORT                        R8 K35 [UDim2.fromOffset]
       64 LOADN                            R9 62
       65 LOADN                            R10 20
       66 CALL                             R8 2 1
       67 SETTABLEKS                       R8 R7 K31 ["Position"]
       69 GETIMPORT                        R8 K48 [UDim2.new]
       71 LOADN                            R9 1
       72 LOADN                            R10 -62
       73 LOADN                            R11 0
       74 LOADN                            R12 20
       75 CALL                             R8 4 1
       76 SETTABLEKS                       R8 R7 K4 ["Size"]
       78 GETTABLEKS                       R8 R0 K49 ["props"]
       80 GETTABLEKS                       R8 R8 K50 ["name"]
       82 SETTABLEKS                       R8 R7 K38 ["Text"]
       84 GETUPVAL                         R8 3
       85 GETTABLEKS                       R8 R8 K51 ["FONT_SIZE_TITLE"]
       87 SETTABLEKS                       R8 R7 K39 ["TextSize"]
       89 GETIMPORT                        R8 K53 [Enum.TextXAlignment.Left]
       91 SETTABLEKS                       R8 R7 K40 ["TextXAlignment"]
       93 GETIMPORT                        R8 K55 [Enum.TextYAlignment.Center]
       95 SETTABLEKS                       R8 R7 K41 ["TextYAlignment"]
       97 GETUPVAL                         R8 1
       98 GETTABLEKS                       R8 R8 K10 ["Theme"]
      100 GETIMPORT                        R10 K57 [Enum.StudioStyleGuideColor.MainText]
      102 GETIMPORT                        R11 K17 [Enum.StudioStyleGuideModifier.Default]
      104 NAMECALL                         R8 R8 K18 ["GetColor"]
      106 CALL                             R8 3 1
      107 SETTABLEKS                       R8 R7 K44 ["TextColor3"]
      109 CALL                             R5 2 1
      110 SETTABLEKS                       R5 R4 K20 ["errorTitle"]
      112 GETUPVAL                         R5 0
      113 GETTABLEKS                       R5 R5 K0 ["createElement"]
      115 LOADK                            R6 K36 ["TextLabel"]
      116 DUPTABLE                         R7 K59 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"] = "The file failed to meet the import requirement(s):", ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"]}]
      117 GETUPVAL                         R8 3
      118 GETTABLEKS                       R8 R8 K60 ["FONT_BOLD"]
      120 SETTABLEKS                       R8 R7 K37 ["Font"]
      122 GETIMPORT                        R8 K35 [UDim2.fromOffset]
      124 LOADN                            R9 62
      125 LOADN                            R10 60
      126 CALL                             R8 2 1
      127 SETTABLEKS                       R8 R7 K31 ["Position"]
      129 GETIMPORT                        R8 K35 [UDim2.fromOffset]
      131 LOADN                            R9 302
      132 GETUPVAL                         R10 3
      133 GETTABLEKS                       R10 R10 K61 ["FONT_SIZE_MEDIUM"]
      135 CALL                             R8 2 1
      136 SETTABLEKS                       R8 R7 K4 ["Size"]
      138 GETUPVAL                         R8 3
      139 GETTABLEKS                       R8 R8 K61 ["FONT_SIZE_MEDIUM"]
      141 SETTABLEKS                       R8 R7 K39 ["TextSize"]
      143 GETIMPORT                        R8 K53 [Enum.TextXAlignment.Left]
      145 SETTABLEKS                       R8 R7 K40 ["TextXAlignment"]
      147 GETIMPORT                        R8 K55 [Enum.TextYAlignment.Center]
      149 SETTABLEKS                       R8 R7 K41 ["TextYAlignment"]
      151 GETUPVAL                         R8 1
      152 GETTABLEKS                       R8 R8 K10 ["Theme"]
      154 GETIMPORT                        R10 K57 [Enum.StudioStyleGuideColor.MainText]
      156 GETIMPORT                        R11 K17 [Enum.StudioStyleGuideModifier.Default]
      158 NAMECALL                         R8 R8 K18 ["GetColor"]
      160 CALL                             R8 3 1
      161 SETTABLEKS                       R8 R7 K44 ["TextColor3"]
      163 CALL                             R5 2 1
      164 SETTABLEKS                       R5 R4 K21 ["requirementsHeader"]
      166 GETUPVAL                         R5 0
      167 GETTABLEKS                       R5 R5 K0 ["createElement"]
      169 LOADK                            R6 K36 ["TextLabel"]
      170 DUPTABLE                         R7 K62 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"]}]
      171 GETUPVAL                         R8 3
      172 GETTABLEKS                       R8 R8 K46 ["FONT"]
      174 SETTABLEKS                       R8 R7 K37 ["Font"]
      176 GETIMPORT                        R8 K35 [UDim2.fromOffset]
      178 LOADN                            R9 62
      179 LOADN                            R10 86
      180 CALL                             R8 2 1
      181 SETTABLEKS                       R8 R7 K31 ["Position"]
      183 GETIMPORT                        R8 K35 [UDim2.fromOffset]
      185 LOADN                            R9 302
      186 GETUPVAL                         R10 3
      187 GETTABLEKS                       R10 R10 K61 ["FONT_SIZE_MEDIUM"]
      189 CALL                             R8 2 1
      190 SETTABLEKS                       R8 R7 K4 ["Size"]
      192 GETTABLEKS                       R8 R0 K49 ["props"]
      194 GETTABLEKS                       R8 R8 K63 ["message"]
      196 SETTABLEKS                       R8 R7 K38 ["Text"]
      198 GETUPVAL                         R8 3
      199 GETTABLEKS                       R8 R8 K61 ["FONT_SIZE_MEDIUM"]
      201 SETTABLEKS                       R8 R7 K39 ["TextSize"]
      203 GETIMPORT                        R8 K53 [Enum.TextXAlignment.Left]
      205 SETTABLEKS                       R8 R7 K40 ["TextXAlignment"]
      207 GETIMPORT                        R8 K65 [Enum.TextYAlignment.Top]
      209 SETTABLEKS                       R8 R7 K41 ["TextYAlignment"]
      211 GETUPVAL                         R8 1
      212 GETTABLEKS                       R8 R8 K10 ["Theme"]
      214 GETIMPORT                        R10 K57 [Enum.StudioStyleGuideColor.MainText]
      216 GETIMPORT                        R11 K17 [Enum.StudioStyleGuideModifier.Default]
      218 NAMECALL                         R8 R8 K18 ["GetColor"]
      220 CALL                             R8 3 1
      221 SETTABLEKS                       R8 R7 K44 ["TextColor3"]
      223 CALL                             R5 2 1
      224 SETTABLEKS                       R5 R4 K22 ["requirements"]
      226 GETUPVAL                         R5 0
      227 GETTABLEKS                       R5 R5 K0 ["createElement"]
      229 LOADK                            R6 K36 ["TextLabel"]
      230 DUPTABLE                         R7 K67 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"] = "Please update the file and try again", ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"]}]
      231 GETUPVAL                         R8 3
      232 GETTABLEKS                       R8 R8 K46 ["FONT"]
      234 SETTABLEKS                       R8 R7 K37 ["Font"]
      236 GETIMPORT                        R8 K48 [UDim2.new]
      238 LOADN                            R9 0
      239 LOADN                            R10 62
      240 LOADN                            R11 1
      241 LOADN                            R12 -149
      242 CALL                             R8 4 1
      243 SETTABLEKS                       R8 R7 K31 ["Position"]
      245 GETIMPORT                        R8 K35 [UDim2.fromOffset]
      247 LOADN                            R9 210
      248 GETUPVAL                         R10 3
      249 GETTABLEKS                       R10 R10 K61 ["FONT_SIZE_MEDIUM"]
      251 CALL                             R8 2 1
      252 SETTABLEKS                       R8 R7 K4 ["Size"]
      254 GETUPVAL                         R8 3
      255 GETTABLEKS                       R8 R8 K61 ["FONT_SIZE_MEDIUM"]
      257 SETTABLEKS                       R8 R7 K39 ["TextSize"]
      259 GETIMPORT                        R8 K53 [Enum.TextXAlignment.Left]
      261 SETTABLEKS                       R8 R7 K40 ["TextXAlignment"]
      263 GETIMPORT                        R8 K65 [Enum.TextYAlignment.Top]
      265 SETTABLEKS                       R8 R7 K41 ["TextYAlignment"]
      267 GETUPVAL                         R8 1
      268 GETTABLEKS                       R8 R8 K10 ["Theme"]
      270 GETIMPORT                        R10 K57 [Enum.StudioStyleGuideColor.MainText]
      272 GETIMPORT                        R11 K17 [Enum.StudioStyleGuideModifier.Default]
      274 NAMECALL                         R8 R8 K18 ["GetColor"]
      276 CALL                             R8 3 1
      277 SETTABLEKS                       R8 R7 K44 ["TextColor3"]
      279 CALL                             R5 2 1
      280 SETTABLEKS                       R5 R4 K23 ["bottomDescription"]
      282 GETUPVAL                         R5 0
      283 GETTABLEKS                       R5 R5 K0 ["createElement"]
      285 LOADK                            R6 K68 ["TextButton"]
      286 NEWTABLE                         R7 16 0
      288 LOADN                            R8 1
      289 SETTABLEKS                       R8 R7 K28 ["BackgroundTransparency"]
      291 GETUPVAL                         R8 3
      292 GETTABLEKS                       R8 R8 K46 ["FONT"]
      294 SETTABLEKS                       R8 R7 K37 ["Font"]
      296 GETIMPORT                        R8 K48 [UDim2.new]
      298 LOADN                            R9 0
      299 LOADN                            R10 62
      300 LOADN                            R11 1
      301 LOADN                            R12 -123
      302 CALL                             R8 4 1
      303 SETTABLEKS                       R8 R7 K31 ["Position"]
      305 GETIMPORT                        R8 K35 [UDim2.fromOffset]
      307 LOADN                            R9 210
      308 GETUPVAL                         R10 3
      309 GETTABLEKS                       R10 R10 K61 ["FONT_SIZE_MEDIUM"]
      311 CALL                             R8 2 1
      312 SETTABLEKS                       R8 R7 K4 ["Size"]
      314 LOADK                            R8 K69 ["What are import requirements?"]
      315 SETTABLEKS                       R8 R7 K38 ["Text"]
      317 GETUPVAL                         R8 3
      318 GETTABLEKS                       R8 R8 K61 ["FONT_SIZE_MEDIUM"]
      320 SETTABLEKS                       R8 R7 K39 ["TextSize"]
      322 GETIMPORT                        R8 K53 [Enum.TextXAlignment.Left]
      324 SETTABLEKS                       R8 R7 K40 ["TextXAlignment"]
      326 GETIMPORT                        R8 K65 [Enum.TextYAlignment.Top]
      328 SETTABLEKS                       R8 R7 K41 ["TextYAlignment"]
      330 GETUPVAL                         R8 4
      331 DUPTABLE                         R9 K72 [{"Light", "Dark"}]
      332 GETIMPORT                        R10 K75 [Color3.fromRGB]
      334 LOADN                            R11 0
      335 LOADN                            R12 162
      336 LOADN                            R13 255
      337 CALL                             R10 3 1
      338 SETTABLEKS                       R10 R9 K70 ["Light"]
      340 GETIMPORT                        R10 K75 [Color3.fromRGB]
      342 LOADN                            R11 255
      343 LOADN                            R12 255
      344 LOADN                            R13 255
      345 CALL                             R10 3 1
      346 SETTABLEKS                       R10 R9 K71 ["Dark"]
      348 CALL                             R8 1 1
      349 SETTABLEKS                       R8 R7 K44 ["TextColor3"]
      351 GETUPVAL                         R8 0
      352 GETTABLEKS                       R8 R8 K76 ["Event"]
      354 GETTABLEKS                       R8 R8 K77 ["MouseButton1Click"]
      356 DUPCLOSURE                       R9 K78 [PROTO_0]
      357 CAPTURE                          UPVAL U5
      358 CAPTURE                          UPVAL U6
      359 CAPTURE                          UPVAL U3
      360 SETTABLE                         R9 R7 R8
      361 CALL                             R5 2 1
      362 SETTABLEKS                       R5 R4 K24 ["infoLink"]
      364 GETUPVAL                         R5 0
      365 GETTABLEKS                       R5 R5 K0 ["createElement"]
      367 LOADK                            R6 K1 ["Frame"]
      368 DUPTABLE                         R7 K79 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      369 GETIMPORT                        R8 K48 [UDim2.new]
      371 LOADN                            R9 0
      372 LOADN                            R10 0
      373 LOADN                            R11 1
      374 LOADN                            R12 -64
      375 CALL                             R8 4 1
      376 SETTABLEKS                       R8 R7 K31 ["Position"]
      378 GETIMPORT                        R8 K48 [UDim2.new]
      380 LOADN                            R9 1
      381 LOADN                            R10 0
      382 LOADN                            R11 0
      383 LOADN                            R12 34
      384 CALL                             R8 4 1
      385 SETTABLEKS                       R8 R7 K4 ["Size"]
      387 DUPTABLE                         R8 K83 [{"buttonsListLayout", "cancelButton", "retryButton"}]
      388 GETUPVAL                         R9 0
      389 GETTABLEKS                       R9 R9 K0 ["createElement"]
      391 LOADK                            R10 K84 ["UIListLayout"]
      392 DUPTABLE                         R11 K89 [{"Padding", "FillDirection", "HorizontalAlignment", "SortOrder"}]
      393 GETIMPORT                        R12 K91 [UDim.new]
      395 LOADN                            R13 0
      396 LOADN                            R14 21
      397 CALL                             R12 2 1
      398 SETTABLEKS                       R12 R11 K85 ["Padding"]
      400 GETIMPORT                        R12 K93 [Enum.FillDirection.Horizontal]
      402 SETTABLEKS                       R12 R11 K86 ["FillDirection"]
      404 GETIMPORT                        R12 K94 [Enum.HorizontalAlignment.Center]
      406 SETTABLEKS                       R12 R11 K87 ["HorizontalAlignment"]
      408 GETIMPORT                        R12 K96 [Enum.SortOrder.LayoutOrder]
      410 SETTABLEKS                       R12 R11 K88 ["SortOrder"]
      412 CALL                             R9 2 1
      413 SETTABLEKS                       R9 R8 K80 ["buttonsListLayout"]
      415 GETUPVAL                         R9 0
      416 GETTABLEKS                       R9 R9 K0 ["createElement"]
      418 GETUPVAL                         R10 7
      419 NEWTABLE                         R11 4 0
      421 LOADK                            R12 K97 ["CancelButton"]
      422 SETTABLEKS                       R12 R11 K50 ["name"]
      424 LOADK                            R12 K98 ["Cancel"]
      425 SETTABLEKS                       R12 R11 K99 ["labelText"]
      427 LOADN                            R12 0
      428 SETTABLEKS                       R12 R11 K100 ["layoutOrder"]
      430 GETUPVAL                         R12 0
      431 GETTABLEKS                       R12 R12 K76 ["Event"]
      433 GETTABLEKS                       R12 R12 K77 ["MouseButton1Click"]
      435 GETTABLEKS                       R13 R0 K49 ["props"]
      437 GETTABLEKS                       R13 R13 K101 ["doClose"]
      439 SETTABLE                         R13 R11 R12
      440 CALL                             R9 2 1
      441 SETTABLEKS                       R9 R8 K81 ["cancelButton"]
      443 GETUPVAL                         R9 0
      444 GETTABLEKS                       R9 R9 K0 ["createElement"]
      446 GETUPVAL                         R10 7
      447 NEWTABLE                         R11 8 0
      449 LOADK                            R12 K102 ["RetryButton"]
      450 SETTABLEKS                       R12 R11 K50 ["name"]
      452 LOADK                            R12 K103 ["Try Again"]
      453 SETTABLEKS                       R12 R11 K99 ["labelText"]
      455 LOADN                            R12 1
      456 SETTABLEKS                       R12 R11 K100 ["layoutOrder"]
      458 LOADB                            R12 1
      459 SETTABLEKS                       R12 R11 K104 ["isMain"]
      461 GETUPVAL                         R12 0
      462 GETTABLEKS                       R12 R12 K76 ["Event"]
      464 GETTABLEKS                       R12 R12 K77 ["MouseButton1Click"]
      466 GETTABLEKS                       R13 R0 K49 ["props"]
      468 GETTABLEKS                       R13 R13 K105 ["doRetry"]
      470 SETTABLE                         R13 R11 R12
      471 CALL                             R9 2 1
      472 SETTABLEKS                       R9 R8 K82 ["retryButton"]
      474 CALL                             R5 3 1
      475 SETTABLEKS                       R5 R4 K25 ["buttons"]
      477 CALL                             R1 3 -1
      478 RETURN                           R1 -1

PROTO_2:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+2]
        2 NEWTABLE                         R1 0 0
        4 MOVE                             R0 R1
        5 DUPTABLE                         R1 K2 [{"name", "message"}]
        6 GETTABLEKS                       R2 R0 K3 ["error"]
        8 GETTABLEKS                       R2 R2 K0 ["name"]
       10 SETTABLEKS                       R2 R1 K0 ["name"]
       12 GETTABLEKS                       R2 R0 K3 ["error"]
       14 GETTABLEKS                       R2 R2 K1 ["message"]
       16 SETTABLEKS                       R2 R1 K1 ["message"]
       18 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["SCREENS"]
        5 GETTABLEKS                       R2 R2 K1 ["AVATAR"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R1 K2 [{"doRetry", "doClose"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 SETTABLEKS                       R2 R1 K0 ["doRetry"]
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U2
       10 SETTABLEKS                       R2 R1 K1 ["doClose"]
       12 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [game]
       11 LOADK                            R3 K5 ["GuiService"]
       12 NAMECALL                         R1 R1 K6 ["GetService"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K4 [game]
       17 LOADK                            R4 K7 ["HttpRbxApiService"]
       18 NAMECALL                         R2 R2 K6 ["GetService"]
       20 CALL                             R2 2 1
       21 GETIMPORT                        R3 K9 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Packages"]
       25 GETTABLEKS                       R4 R4 K11 ["Roact"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K9 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Packages"]
       32 GETTABLEKS                       R5 R5 K12 ["RoactRodux"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K9 [require]
       37 GETTABLEKS                       R6 R0 K13 ["src"]
       39 GETTABLEKS                       R6 R6 K14 ["Assets"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K9 [require]
       44 GETTABLEKS                       R7 R0 K13 ["src"]
       46 GETTABLEKS                       R7 R7 K15 ["Constants"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K9 [require]
       51 GETTABLEKS                       R8 R0 K13 ["src"]
       53 GETTABLEKS                       R8 R8 K16 ["components"]
       55 GETTABLEKS                       R8 R8 K17 ["CustomTextButton"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K9 [require]
       60 GETTABLEKS                       R9 R0 K13 ["src"]
       62 GETTABLEKS                       R9 R9 K18 ["utils"]
       64 GETTABLEKS                       R9 R9 K19 ["themeConfig"]
       66 CALL                             R8 1 1
       67 GETTABLEKS                       R9 R0 K13 ["src"]
       69 GETTABLEKS                       R9 R9 K20 ["actions"]
       71 GETIMPORT                        R10 K9 [require]
       73 GETTABLEKS                       R11 R9 K21 ["SetScreen"]
       75 CALL                             R10 1 1
       76 GETIMPORT                        R11 K9 [require]
       78 GETTABLEKS                       R12 R9 K22 ["ClosePlugin"]
       80 CALL                             R11 1 1
       81 GETIMPORT                        R12 K24 [settings]
       83 CALL                             R12 0 1
       84 GETTABLEKS                       R12 R12 K25 ["Studio"]
       86 GETTABLEKS                       R13 R3 K26 ["Component"]
       88 LOADK                            R15 K27 ["ErrorPrompt"]
       89 NAMECALL                         R13 R13 K28 ["extend"]
       91 CALL                             R13 2 1
       92 DUPCLOSURE                       R14 K29 [PROTO_1]
       93 CAPTURE                          VAL R3
       94 CAPTURE                          VAL R12
       95 CAPTURE                          VAL R5
       96 CAPTURE                          VAL R6
       97 CAPTURE                          VAL R8
       98 CAPTURE                          VAL R1
       99 CAPTURE                          VAL R2
      100 CAPTURE                          VAL R7
      101 SETTABLEKS                       R14 R13 K30 ["render"]
      103 DUPCLOSURE                       R14 K31 [PROTO_2]
      104 DUPCLOSURE                       R15 K32 [PROTO_5]
      105 CAPTURE                          VAL R10
      106 CAPTURE                          VAL R6
      107 CAPTURE                          VAL R11
      108 GETTABLEKS                       R16 R4 K33 ["connect"]
      110 MOVE                             R17 R14
      111 MOVE                             R18 R15
      112 CALL                             R16 2 1
      113 MOVE                             R17 R13
      114 CALL                             R16 1 -1
      115 RETURN                           R16 -1
