PROTO_0:
        0 NEWTABLE                         R0 0 2
        2 LOADK                            R1 K0 ["SelectedTabColor"]
        3 LOADK                            R2 K1 ["UIGroupColor"]
        4 SETLIST                          R0 R1 2 [1]
        6 GETIMPORT                        R1 K3 [ipairs]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 3
       10 FORGPREP_INEXT                   R1
       11 GETUPVAL                         R6 0
       12 GETUPVAL                         R8 1
       13 GETUPVAL                         R10 0
       14 GETTABLE                         R9 R10 R5
       15 GETTABLE                         R7 R8 R9
       16 SETTABLE                         R7 R6 R5
       17 FORGLOOP                         R1 2 [inext] ; [-7]
       19 RETURN                           R0 0

PROTO_1:
        0 NEWTABLE                         R0 32 0
        2 GETIMPORT                        R1 K2 [UDim2.fromOffset]
        4 LOADN                            R2 160
        5 LOADN                            R3 32
        6 CALL                             R1 2 1
        7 SETTABLEKS                       R1 R0 K3 ["PrimaryButtonSize"]
        9 LOADN                            R1 340
       10 SETTABLEKS                       R1 R0 K4 ["UIGroupWidthPx"]
       12 LOADN                            R1 10
       13 SETTABLEKS                       R1 R0 K5 ["PaddingPx"]
       15 GETUPVAL                         R1 0
       16 GETTABLEKS                       R1 R1 K6 ["Button"]
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R2 R2 K7 ["Dictionary"]
       21 GETTABLEKS                       R2 R2 K8 ["join"]
       23 GETUPVAL                         R3 2
       24 NEWTABLE                         R4 2 0
       26 GETUPVAL                         R5 1
       27 GETTABLEKS                       R5 R5 K7 ["Dictionary"]
       29 GETTABLEKS                       R5 R5 K8 ["join"]
       31 GETUPVAL                         R6 3
       32 NEWTABLE                         R7 2 0
       34 GETUPVAL                         R8 4
       35 GETTABLEKS                       R8 R8 K9 ["Selected"]
       37 DUPTABLE                         R9 K12 [{"BackgroundStyle", "TextColor"}]
       38 GETUPVAL                         R10 1
       39 GETTABLEKS                       R10 R10 K7 ["Dictionary"]
       41 GETTABLEKS                       R10 R10 K8 ["join"]
       43 GETUPVAL                         R11 5
       44 DUPTABLE                         R12 K14 [{"Color"}]
       45 GETIMPORT                        R13 K17 [Color3.fromRGB]
       47 LOADN                            R14 255
       48 LOADN                            R15 211
       49 LOADN                            R16 16
       50 CALL                             R13 3 1
       51 SETTABLEKS                       R13 R12 K13 ["Color"]
       53 CALL                             R10 2 1
       54 SETTABLEKS                       R10 R9 K10 ["BackgroundStyle"]
       56 GETIMPORT                        R10 K17 [Color3.fromRGB]
       58 LOADN                            R11 0
       59 LOADN                            R12 0
       60 LOADN                            R13 0
       61 CALL                             R10 3 1
       62 SETTABLEKS                       R10 R9 K11 ["TextColor"]
       64 SETTABLE                         R9 R7 R8
       65 GETUPVAL                         R8 4
       66 GETTABLEKS                       R8 R8 K18 ["Pressed"]
       68 DUPTABLE                         R9 K12 [{"BackgroundStyle", "TextColor"}]
       69 GETUPVAL                         R10 1
       70 GETTABLEKS                       R10 R10 K7 ["Dictionary"]
       72 GETTABLEKS                       R10 R10 K8 ["join"]
       74 GETUPVAL                         R11 5
       75 DUPTABLE                         R12 K14 [{"Color"}]
       76 GETIMPORT                        R13 K17 [Color3.fromRGB]
       78 LOADN                            R14 255
       79 LOADN                            R15 25
       80 LOADN                            R16 25
       81 CALL                             R13 3 1
       82 SETTABLEKS                       R13 R12 K13 ["Color"]
       84 CALL                             R10 2 1
       85 SETTABLEKS                       R10 R9 K10 ["BackgroundStyle"]
       87 GETIMPORT                        R10 K17 [Color3.fromRGB]
       89 LOADN                            R11 255
       90 LOADN                            R12 255
       91 LOADN                            R13 255
       92 CALL                             R10 3 1
       93 SETTABLEKS                       R10 R9 K11 ["TextColor"]
       95 SETTABLE                         R9 R7 R8
       96 CALL                             R5 2 1
       97 SETTABLEKS                       R5 R4 K19 ["&RoundPrimaryRecordButton"]
       99 GETUPVAL                         R5 1
      100 GETTABLEKS                       R5 R5 K7 ["Dictionary"]
      102 GETTABLEKS                       R5 R5 K8 ["join"]
      104 GETUPVAL                         R6 3
      105 NEWTABLE                         R7 2 0
      107 GETUPVAL                         R8 4
      108 GETTABLEKS                       R8 R8 K9 ["Selected"]
      110 DUPTABLE                         R9 K12 [{"BackgroundStyle", "TextColor"}]
      111 GETUPVAL                         R10 1
      112 GETTABLEKS                       R10 R10 K7 ["Dictionary"]
      114 GETTABLEKS                       R10 R10 K8 ["join"]
      116 GETUPVAL                         R11 5
      117 DUPTABLE                         R12 K14 [{"Color"}]
      118 GETIMPORT                        R13 K17 [Color3.fromRGB]
      120 LOADN                            R14 255
      121 LOADN                            R15 211
      122 LOADN                            R16 16
      123 CALL                             R13 3 1
      124 SETTABLEKS                       R13 R12 K13 ["Color"]
      126 CALL                             R10 2 1
      127 SETTABLEKS                       R10 R9 K10 ["BackgroundStyle"]
      129 GETIMPORT                        R10 K17 [Color3.fromRGB]
      131 LOADN                            R11 0
      132 LOADN                            R12 0
      133 LOADN                            R13 0
      134 CALL                             R10 3 1
      135 SETTABLEKS                       R10 R9 K11 ["TextColor"]
      137 SETTABLE                         R9 R7 R8
      138 GETUPVAL                         R8 4
      139 GETTABLEKS                       R8 R8 K18 ["Pressed"]
      141 DUPTABLE                         R9 K12 [{"BackgroundStyle", "TextColor"}]
      142 GETUPVAL                         R10 1
      143 GETTABLEKS                       R10 R10 K7 ["Dictionary"]
      145 GETTABLEKS                       R10 R10 K8 ["join"]
      147 GETUPVAL                         R11 5
      148 DUPTABLE                         R12 K14 [{"Color"}]
      149 GETIMPORT                        R13 K17 [Color3.fromRGB]
      151 LOADN                            R14 0
      152 LOADN                            R15 219
      153 LOADN                            R16 26
      154 CALL                             R13 3 1
      155 SETTABLEKS                       R13 R12 K13 ["Color"]
      157 CALL                             R10 2 1
      158 SETTABLEKS                       R10 R9 K10 ["BackgroundStyle"]
      160 GETIMPORT                        R10 K17 [Color3.fromRGB]
      162 LOADN                            R11 255
      163 LOADN                            R12 255
      164 LOADN                            R13 255
      165 CALL                             R10 3 1
      166 SETTABLEKS                       R10 R9 K11 ["TextColor"]
      168 SETTABLE                         R9 R7 R8
      169 CALL                             R5 2 1
      170 SETTABLEKS                       R5 R4 K20 ["&RoundPrimaryPlayButton"]
      172 CALL                             R2 2 1
      173 SETTABLE                         R2 R0 R1
      174 GETUPVAL                         R1 0
      175 GETTABLEKS                       R1 R1 K21 ["Pane"]
      177 GETUPVAL                         R2 1
      178 GETTABLEKS                       R2 R2 K7 ["Dictionary"]
      180 GETTABLEKS                       R2 R2 K8 ["join"]
      182 GETUPVAL                         R3 6
      183 NEWTABLE                         R4 2 0
      185 DUPTABLE                         R5 K24 [{"CornerRadius", "Background"}]
      186 GETIMPORT                        R6 K27 [UDim.new]
      188 LOADN                            R7 0
      189 LOADN                            R8 8
      190 CALL                             R6 2 1
      191 SETTABLEKS                       R6 R5 K22 ["CornerRadius"]
      193 GETUPVAL                         R6 7
      194 GETTABLEKS                       R6 R6 K28 ["UIGroupColor"]
      196 SETTABLEKS                       R6 R5 K23 ["Background"]
      198 SETTABLEKS                       R5 R4 K29 ["&CornerBox"]
      200 DUPTABLE                         R5 K24 [{"CornerRadius", "Background"}]
      201 GETIMPORT                        R6 K27 [UDim.new]
      203 LOADN                            R7 0
      204 LOADN                            R8 8
      205 CALL                             R6 2 1
      206 SETTABLEKS                       R6 R5 K22 ["CornerRadius"]
      208 GETIMPORT                        R6 K30 [Color3.new]
      210 LOADN                            R7 0
      211 LOADN                            R8 0
      212 LOADN                            R9 0
      213 CALL                             R6 3 1
      214 SETTABLEKS                       R6 R5 K23 ["Background"]
      216 SETTABLEKS                       R5 R4 K31 ["&KeyTileBox"]
      218 CALL                             R2 2 1
      219 SETTABLE                         R2 R0 R1
      220 GETUPVAL                         R1 0
      221 GETTABLEKS                       R1 R1 K32 ["TabbedView"]
      223 DUPTABLE                         R2 K37 [{["TabBarHeightPx"] = 30, ["ForegroundTabColor"], ["TabBarBackgroundColor"]}]
      224 GETUPVAL                         R3 7
      225 GETTABLEKS                       R3 R3 K38 ["SelectedTabColor"]
      227 SETTABLEKS                       R3 R2 K35 ["ForegroundTabColor"]
      229 GETUPVAL                         R3 7
      230 GETTABLEKS                       R3 R3 K39 ["SubBackground"]
      232 SETTABLEKS                       R3 R2 K36 ["TabBarBackgroundColor"]
      234 SETTABLE                         R2 R0 R1
      235 GETUPVAL                         R1 0
      236 GETTABLEKS                       R1 R1 K40 ["PlaybackTabView"]
      238 DUPTABLE                         R2 K42 [{["PaddingPx"] = 10}]
      239 SETTABLE                         R2 R0 R1
      240 GETUPVAL                         R1 0
      241 GETTABLEKS                       R1 R1 K43 ["FileSelectorUIGroup"]
      243 DUPTABLE                         R2 K42 [{["PaddingPx"] = 10}]
      244 SETTABLE                         R2 R0 R1
      245 GETUPVAL                         R1 0
      246 GETTABLEKS                       R1 R1 K44 ["TextLabel"]
      248 GETUPVAL                         R2 1
      249 GETTABLEKS                       R2 R2 K7 ["Dictionary"]
      251 GETTABLEKS                       R2 R2 K8 ["join"]
      253 GETUPVAL                         R3 8
      254 NEWTABLE                         R4 1 0
      256 DUPTABLE                         R5 K49 [{["TextSize"] = 16, ["TextColor"], ["TextWrapped"] = True}]
      257 GETUPVAL                         R6 7
      258 GETTABLEKS                       R6 R6 K50 ["MainText"]
      260 SETTABLEKS                       R6 R5 K11 ["TextColor"]
      262 SETTABLEKS                       R5 R4 K51 ["&StatusTextLabel"]
      264 CALL                             R2 2 1
      265 SETTABLE                         R2 R0 R1
      266 GETUPVAL                         R1 0
      267 GETTABLEKS                       R1 R1 K52 ["LabeledToggleButton"]
      269 DUPTABLE                         R2 K57 [{["ComponentSize"], ["ToggleSize"], ["LeftInsetPx"] = 12, ["PaddingPx"] = 10}]
      270 GETIMPORT                        R3 K2 [UDim2.fromOffset]
      272 LOADN                            R4 150
      273 LOADN                            R5 30
      274 CALL                             R3 2 1
      275 SETTABLEKS                       R3 R2 K53 ["ComponentSize"]
      277 GETIMPORT                        R3 K2 [UDim2.fromOffset]
      279 LOADN                            R4 40
      280 LOADN                            R5 24
      281 CALL                             R3 2 1
      282 SETTABLEKS                       R3 R2 K54 ["ToggleSize"]
      284 SETTABLE                         R2 R0 R1
      285 GETUPVAL                         R1 0
      286 GETTABLEKS                       R1 R1 K58 ["UIKeyValueTextLabel"]
      288 DUPTABLE                         R2 K63 [{["PaddingPx"] = 10, ["HeightPx"] = 25, ["KeyWidthPx"] = 150}]
      289 SETTABLE                         R2 R0 R1
      290 GETUPVAL                         R1 0
      291 GETTABLEKS                       R1 R1 K43 ["FileSelectorUIGroup"]
      293 DUPTABLE                         R2 K66 [{["PaddingPx"] = 10, ["ProgressBarWidth"] = 250}]
      294 SETTABLE                         R2 R0 R1
      295 GETUPVAL                         R1 0
      296 GETTABLEKS                       R1 R1 K67 ["FilterSettingsUIGroup"]
      298 DUPTABLE                         R2 K73 [{["GridAreaHeightPx"] = 100, ["PaddingPx"] = 10, ["GridLayoutCellSize"], ["GridCellPaddingYPx"] = 2}]
      299 GETIMPORT                        R3 K2 [UDim2.fromOffset]
      301 LOADN                            R4 150
      302 LOADN                            R5 30
      303 CALL                             R3 2 1
      304 SETTABLEKS                       R3 R2 K70 ["GridLayoutCellSize"]
      306 SETTABLE                         R2 R0 R1
      307 GETUPVAL                         R1 0
      308 GETTABLEKS                       R1 R1 K74 ["PlaybackInfoUIGroup"]
      310 DUPTABLE                         R2 K42 [{["PaddingPx"] = 10}]
      311 SETTABLE                         R2 R0 R1
      312 GETUPVAL                         R1 1
      313 GETTABLEKS                       R1 R1 K7 ["Dictionary"]
      315 GETTABLEKS                       R1 R1 K8 ["join"]
      317 GETUPVAL                         R2 9
      318 DUPTABLE                         R3 K76 [{"Size"}]
      319 GETIMPORT                        R4 K2 [UDim2.fromOffset]
      321 LOADN                            R5 240
      322 LOADN                            R6 32
      323 CALL                             R4 2 1
      324 SETTABLEKS                       R4 R3 K75 ["Size"]
      326 CALL                             R1 2 1
      327 SETTABLEKS                       R1 R0 K77 ["PlaybackSelectInput"]
      329 GETUPVAL                         R1 0
      330 GETTABLEKS                       R1 R1 K78 ["ChooseRecordingNamePopUp"]
      332 DUPTABLE                         R2 K85 [{["ContentSize"], ["PanelSize"], ["PanelPosition"], ["DialogMessageSize"], ["TextInputSize"], ["PaddingPx"] = 1}]
      333 GETIMPORT                        R3 K87 [Vector2.new]
      335 LOADN                            R4 300
      336 LOADN                            R5 60
      337 CALL                             R3 2 1
      338 SETTABLEKS                       R3 R2 K79 ["ContentSize"]
      340 GETIMPORT                        R3 K2 [UDim2.fromOffset]
      342 LOADN                            R4 250
      343 LOADN                            R5 60
      344 CALL                             R3 2 1
      345 SETTABLEKS                       R3 R2 K80 ["PanelSize"]
      347 GETIMPORT                        R3 K2 [UDim2.fromOffset]
      349 LOADN                            R4 20
      350 LOADN                            R5 -10
      351 CALL                             R3 2 1
      352 SETTABLEKS                       R3 R2 K81 ["PanelPosition"]
      354 GETIMPORT                        R3 K88 [UDim2.new]
      356 LOADN                            R4 1
      357 LOADN                            R5 0
      358 LOADN                            R6 0
      359 LOADN                            R7 40
      360 CALL                             R3 4 1
      361 SETTABLEKS                       R3 R2 K82 ["DialogMessageSize"]
      363 GETIMPORT                        R3 K2 [UDim2.fromOffset]
      365 LOADN                            R4 250
      366 LOADN                            R5 30
      367 CALL                             R3 2 1
      368 SETTABLEKS                       R3 R2 K83 ["TextInputSize"]
      370 SETTABLE                         R2 R0 R1
      371 GETUPVAL                         R1 0
      372 GETTABLEKS                       R1 R1 K89 ["InputVisualizer"]
      374 DUPTABLE                         R2 K92 [{["KeyBarRowSpacingPx"] = 2, ["KeyBarSize"]}]
      375 GETIMPORT                        R3 K2 [UDim2.fromOffset]
      377 LOADN                            R4 200
      378 LOADN                            R5 100
      379 CALL                             R3 2 1
      380 SETTABLEKS                       R3 R2 K91 ["KeyBarSize"]
      382 SETTABLE                         R2 R0 R1
      383 GETUPVAL                         R1 0
      384 GETTABLEKS                       R1 R1 K93 ["KeyBarTile"]
      386 DUPTABLE                         R2 K95 [{"TextColor", "BackgroundColor"}]
      387 GETIMPORT                        R3 K30 [Color3.new]
      389 LOADN                            R4 1
      390 LOADN                            R5 1
      391 LOADN                            R6 1
      392 CALL                             R3 3 1
      393 SETTABLEKS                       R3 R2 K11 ["TextColor"]
      395 GETIMPORT                        R3 K30 [Color3.new]
      397 LOADN                            R4 0
      398 LOADN                            R5 0
      399 LOADN                            R6 0
      400 CALL                             R3 3 1
      401 SETTABLEKS                       R3 R2 K94 ["BackgroundColor"]
      403 SETTABLE                         R2 R0 R1
      404 RETURN                           R0 1

PROTO_2:
        0 LOADNIL                          R1
        1 JUMPIFNOT                        R0 ; [+10]
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["mock"]
        7 GETUPVAL                         R3 2
        8 GETUPVAL                         R4 3
        9 CALL                             R2 2 1
       10 MOVE                             R1 R2
       11 JUMP                             ; [+7]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K1 ["new"]
       15 GETUPVAL                         R3 2
       16 GETUPVAL                         R4 3
       17 CALL                             R2 2 1
       18 MOVE                             R1 R2
       19 GETUPVAL                         R4 4
       20 CALL                             R4 0 1
       21 NAMECALL                         R2 R1 K2 ["extend"]
       23 CALL                             R2 2 -1
       24 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Framework"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Cryo"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R1 K8 ["Style"]
       25 GETTABLEKS                       R3 R3 K9 ["getRawComponentStyle"]
       27 GETTABLEKS                       R4 R1 K8 ["Style"]
       29 GETTABLEKS                       R5 R4 K10 ["Themes"]
       31 GETTABLEKS                       R5 R5 K11 ["StudioTheme"]
       33 GETTABLEKS                       R6 R4 K12 ["ComponentSymbols"]
       35 GETTABLEKS                       R7 R4 K13 ["StyleKey"]
       37 GETTABLEKS                       R8 R1 K14 ["Util"]
       39 GETTABLEKS                       R9 R8 K15 ["StyleModifier"]
       41 GETTABLEKS                       R10 R8 K16 ["deepCopy"]
       43 GETTABLEKS                       R11 R4 K10 ["Themes"]
       45 GETTABLEKS                       R11 R11 K17 ["DarkTheme"]
       47 GETTABLEKS                       R12 R4 K10 ["Themes"]
       49 GETTABLEKS                       R12 R12 K18 ["LightTheme"]
       51 GETTABLEKS                       R13 R2 K19 ["Dictionary"]
       53 GETTABLEKS                       R13 R13 K20 ["join"]
       55 MOVE                             R14 R11
       56 NEWTABLE                         R15 2 0
       58 GETTABLEKS                       R16 R7 K21 ["SelectedTabColor"]
       60 GETIMPORT                        R17 K24 [Color3.fromRGB]
       62 LOADN                            R18 64
       63 LOADN                            R19 64
       64 LOADN                            R20 64
       65 CALL                             R17 3 1
       66 SETTABLE                         R17 R15 R16
       67 GETTABLEKS                       R16 R7 K25 ["UIGroupColor"]
       69 GETIMPORT                        R17 K24 [Color3.fromRGB]
       71 LOADN                            R18 77
       72 LOADN                            R19 77
       73 LOADN                            R20 77
       74 CALL                             R17 3 1
       75 SETTABLE                         R17 R15 R16
       76 CALL                             R13 2 1
       77 GETTABLEKS                       R14 R2 K19 ["Dictionary"]
       79 GETTABLEKS                       R14 R14 K20 ["join"]
       81 MOVE                             R15 R12
       82 NEWTABLE                         R16 2 0
       84 GETTABLEKS                       R17 R7 K21 ["SelectedTabColor"]
       86 GETIMPORT                        R18 K24 [Color3.fromRGB]
       88 LOADN                            R19 253
       89 LOADN                            R20 253
       90 LOADN                            R21 253
       91 CALL                             R18 3 1
       92 SETTABLE                         R18 R16 R17
       93 GETTABLEKS                       R17 R7 K25 ["UIGroupColor"]
       95 GETIMPORT                        R18 K24 [Color3.fromRGB]
       97 LOADN                            R19 246
       98 LOADN                            R20 247
       99 LOADN                            R21 248
      100 CALL                             R18 3 1
      101 SETTABLE                         R18 R16 R17
      102 CALL                             R14 2 1
      103 DUPCLOSURE                       R15 K26 [PROTO_0]
      104 CAPTURE                          VAL R7
      105 CAPTURE                          VAL R14
      106 LOADK                            R18 K27 ["TabbedView"]
      107 NAMECALL                         R16 R6 K28 ["add"]
      109 CALL                             R16 2 0
      110 LOADK                            R18 K29 ["PlaybackTabView"]
      111 NAMECALL                         R16 R6 K28 ["add"]
      113 CALL                             R16 2 0
      114 LOADK                            R18 K30 ["FileSelectorUIGroup"]
      115 NAMECALL                         R16 R6 K28 ["add"]
      117 CALL                             R16 2 0
      118 LOADK                            R18 K31 ["PlaybackInfoUIGroup"]
      119 NAMECALL                         R16 R6 K28 ["add"]
      121 CALL                             R16 2 0
      122 LOADK                            R18 K32 ["FilterSettingsUIGroup"]
      123 NAMECALL                         R16 R6 K28 ["add"]
      125 CALL                             R16 2 0
      126 LOADK                            R18 K33 ["LabeledToggleButton"]
      127 NAMECALL                         R16 R6 K28 ["add"]
      129 CALL                             R16 2 0
      130 LOADK                            R18 K34 ["UIKeyValueTextLabel"]
      131 NAMECALL                         R16 R6 K28 ["add"]
      133 CALL                             R16 2 0
      134 LOADK                            R18 K35 ["ChooseRecordingNamePopUp"]
      135 NAMECALL                         R16 R6 K28 ["add"]
      137 CALL                             R16 2 0
      138 LOADK                            R18 K36 ["InputVisualizer"]
      139 NAMECALL                         R16 R6 K28 ["add"]
      141 CALL                             R16 2 0
      142 LOADK                            R18 K37 ["KeyBarTile"]
      143 NAMECALL                         R16 R6 K28 ["add"]
      145 CALL                             R16 2 0
      146 MOVE                             R16 R3
      147 LOADK                            R17 K38 ["Button"]
      148 CALL                             R16 1 1
      149 GETTABLEKS                       R17 R16 K39 ["&RoundPrimary"]
      151 MOVE                             R18 R3
      152 LOADK                            R19 K40 ["TextLabel"]
      153 CALL                             R18 1 1
      154 MOVE                             R19 R3
      155 LOADK                            R20 K41 ["RoundBox"]
      156 CALL                             R19 1 1
      157 MOVE                             R20 R3
      158 LOADK                            R21 K42 ["SelectInput"]
      159 CALL                             R20 1 1
      160 MOVE                             R21 R3
      161 LOADK                            R22 K43 ["Pane"]
      162 CALL                             R21 1 1
      163 MOVE                             R22 R10
      164 MOVE                             R23 R19
      165 CALL                             R22 1 1
      166 DUPCLOSURE                       R23 K44 [PROTO_1]
      167 CAPTURE                          VAL R6
      168 CAPTURE                          VAL R2
      169 CAPTURE                          VAL R16
      170 CAPTURE                          VAL R17
      171 CAPTURE                          VAL R9
      172 CAPTURE                          VAL R22
      173 CAPTURE                          VAL R21
      174 CAPTURE                          VAL R7
      175 CAPTURE                          VAL R18
      176 CAPTURE                          VAL R20
      177 DUPCLOSURE                       R24 K45 [PROTO_2]
      178 CAPTURE                          VAL R15
      179 CAPTURE                          VAL R5
      180 CAPTURE                          VAL R13
      181 CAPTURE                          VAL R14
      182 CAPTURE                          VAL R23
      183 RETURN                           R24 1
