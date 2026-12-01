PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["AbsolutePosition"]
        3 GETTABLEKS                       R1 R1 K1 ["X"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["CanvasPosition"]
        8 GETTABLEKS                       R2 R2 K1 ["X"]
       10 SUB                              R0 R1 R2
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K0 ["AbsolutePosition"]
       14 GETTABLEKS                       R2 R2 K1 ["X"]
       16 SUB                              R1 R2 R0
       17 GETUPVAL                         R4 0
       18 GETTABLEKS                       R4 R4 K3 ["AbsoluteWindowSize"]
       20 GETTABLEKS                       R4 R4 K1 ["X"]
       22 SUB                              R3 R4 R1
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K4 ["MODESELECTOR_SIDE_MARGIN"]
       26 SUB                              R2 R3 R4
       27 GETUPVAL                         R3 3
       28 FASTCALL1                        MATH_FLOOR R2 ; [+3]
       29 MOVE                             R6 R2
       30 GETIMPORT                        R5 K7 [math.floor]
       32 CALL                             R5 1 1
       33 LOADN                            R6 0
       34 GETUPVAL                         R7 4
       35 GETTABLEKS                       R7 R7 K1 ["X"]
       37 FASTCALL                         MATH_CLAMP ; [+2]
       38 GETIMPORT                        R4 K9 [math.clamp]
       40 CALL                             R4 3 1
       41 CALL                             R3 1 0
       42 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 CALL                             R1 0 1
        5 JUMPIFNOT                        R1 ; [+2]
        6 JUMPIFNOTEQKNIL                  R0 ; [+3]
        8 LOADNIL                          R1
        9 RETURN                           R1 1
       10 LOADK                            R3 K1 ["ScrollingFrame"]
       11 NAMECALL                         R1 R0 K2 ["FindFirstAncestorWhichIsA"]
       13 CALL                             R1 2 1
       14 JUMPIFNOTEQKNIL                  R1 ; [+3]
       16 LOADNIL                          R2
       17 RETURN                           R2 1
       18 NEWCLOSURE                       R2 P0
       19 CAPTURE                          VAL R1
       20 CAPTURE                          VAL R0
       21 CAPTURE                          UPVAL U2
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          UPVAL U4
       24 GETTABLEKS                       R4 R1 K3 ["AbsolutePosition"]
       26 GETTABLEKS                       R4 R4 K4 ["X"]
       28 GETTABLEKS                       R5 R1 K5 ["CanvasPosition"]
       30 GETTABLEKS                       R5 R5 K4 ["X"]
       32 SUB                              R3 R4 R5
       33 GETTABLEKS                       R5 R0 K3 ["AbsolutePosition"]
       35 GETTABLEKS                       R5 R5 K4 ["X"]
       37 SUB                              R4 R5 R3
       38 GETTABLEKS                       R7 R1 K6 ["AbsoluteWindowSize"]
       40 GETTABLEKS                       R7 R7 K4 ["X"]
       42 SUB                              R6 R7 R4
       43 GETUPVAL                         R7 2
       44 GETTABLEKS                       R7 R7 K7 ["MODESELECTOR_SIDE_MARGIN"]
       46 SUB                              R5 R6 R7
       47 GETUPVAL                         R6 3
       48 FASTCALL1                        MATH_FLOOR R5 ; [+3]
       49 MOVE                             R9 R5
       50 GETIMPORT                        R8 K10 [math.floor]
       52 CALL                             R8 1 1
       53 LOADN                            R9 0
       54 GETUPVAL                         R10 4
       55 GETTABLEKS                       R10 R10 K4 ["X"]
       57 FASTCALL                         MATH_CLAMP ; [+2]
       58 GETIMPORT                        R7 K12 [math.clamp]
       60 CALL                             R7 3 1
       61 CALL                             R6 1 0
       62 NEWTABLE                         R3 0 2
       64 LOADK                            R6 K6 ["AbsoluteWindowSize"]
       65 NAMECALL                         R4 R1 K13 ["GetPropertyChangedSignal"]
       67 CALL                             R4 2 1
       68 MOVE                             R6 R2
       69 NAMECALL                         R4 R4 K14 ["Connect"]
       71 CALL                             R4 2 1
       72 LOADK                            R7 K3 ["AbsolutePosition"]
       73 NAMECALL                         R5 R0 K13 ["GetPropertyChangedSignal"]
       75 CALL                             R5 2 1
       76 MOVE                             R7 R2
       77 NAMECALL                         R5 R5 K14 ["Connect"]
       79 CALL                             R5 2 -1
       80 SETLIST                          R3 R4 -1 [1]
       82 NEWCLOSURE                       R4 P1
       83 CAPTURE                          VAL R3
       84 RETURN                           R4 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQ                         R0 R1 ; [+9]
        3 GETUPVAL                         R1 1
        4 LOADK                            R3 K0 ["PresetSelected"]
        5 DUPTABLE                         R4 K2 [{"presetType"}]
        6 SETTABLEKS                       R0 R4 K1 ["presetType"]
        8 NAMECALL                         R1 R1 K3 ["logCounter"]
       10 CALL                             R1 3 0
       11 JUMPIFNOTEQKS                    R0 K4 ["PlayerChoice"] ; [+11]
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K5 ["settings"]
       16 GETTABLEKS                       R1 R1 K6 ["navigationBarSettings"]
       18 GETTABLEKS                       R1 R1 K7 ["setAvatarPreset"]
       20 LOADK                            R2 K4 ["PlayerChoice"]
       21 CALL                             R1 1 0
       22 RETURN                           R0 0
       23 JUMPIFNOTEQKS                    R0 K8 ["ConsistentGameplay"] ; [+11]
       25 GETUPVAL                         R1 2
       26 GETTABLEKS                       R1 R1 K5 ["settings"]
       28 GETTABLEKS                       R1 R1 K6 ["navigationBarSettings"]
       30 GETTABLEKS                       R1 R1 K7 ["setAvatarPreset"]
       32 LOADK                            R2 K8 ["ConsistentGameplay"]
       33 CALL                             R1 1 0
       34 RETURN                           R0 0
       35 GETUPVAL                         R1 2
       36 GETTABLEKS                       R1 R1 K5 ["settings"]
       38 GETTABLEKS                       R1 R1 K6 ["navigationBarSettings"]
       40 GETTABLEKS                       R1 R1 K7 ["setAvatarPreset"]
       42 LOADNIL                          R2
       43 CALL                             R1 1 0
       44 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K0 ["use"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 CALL                             R3 0 1
       10 GETUPVAL                         R4 3
       11 GETTABLEKS                       R4 R4 K1 ["useContext"]
       13 GETUPVAL                         R5 4
       14 CALL                             R4 1 1
       15 GETTABLEKS                       R7 R4 K2 ["settings"]
       17 JUMPIFNOTEQKNIL                  R7 ; [+2]
       19 LOADB                            R6 0 +1
       20 LOADB                            R6 1
       21 FASTCALL2K                       ASSERT R6 K3 ; [+4]
       23 LOADK                            R7 K3 ["Settings must not be nil in AvatarSettingsContext"]
       24 GETIMPORT                        R5 K5 [assert]
       26 CALL                             R5 2 0
       27 GETUPVAL                         R5 5
       28 GETTABLEKS                       R5 R5 K6 ["computeCurrentPresetType"]
       30 MOVE                             R6 R4
       31 CALL                             R5 1 1
       32 NEWTABLE                         R6 0 2
       34 DUPTABLE                         R7 K10 [{["Id"] = "PlayerChoice", ["Label"]}]
       35 LOADK                            R10 K11 ["AvatarTypeSelector"]
       36 LOADK                            R11 K12 ["PlayerChoiceTitle"]
       37 NAMECALL                         R8 R1 K13 ["getText"]
       39 CALL                             R8 3 1
       40 SETTABLEKS                       R8 R7 K9 ["Label"]
       42 DUPTABLE                         R8 K15 [{["Id"] = "ConsistentGameplay", ["Label"]}]
       43 LOADK                            R11 K11 ["AvatarTypeSelector"]
       44 LOADK                            R12 K16 ["ConsistentGameplayTitle"]
       45 NAMECALL                         R9 R1 K13 ["getText"]
       47 CALL                             R9 3 1
       48 SETTABLEKS                       R9 R8 K9 ["Label"]
       50 SETLIST                          R6 R7 2 [1]
       52 GETUPVAL                         R7 3
       53 GETTABLEKS                       R7 R7 K17 ["useRef"]
       55 LOADNIL                          R8
       56 CALL                             R7 1 1
       57 GETUPVAL                         R8 3
       58 GETTABLEKS                       R8 R8 K18 ["useState"]
       60 GETUPVAL                         R9 6
       61 GETTABLEKS                       R9 R9 K19 ["X"]
       63 CALL                             R8 1 2
       64 JUMPIFNOTEQKNIL                  R5 ; [+2]
       66 LOADB                            R10 0 +1
       67 LOADB                            R10 1
       68 GETUPVAL                         R11 3
       69 GETTABLEKS                       R11 R11 K20 ["useEffect"]
       71 NEWCLOSURE                       R12 P0
       72 CAPTURE                          VAL R7
       73 CAPTURE                          UPVAL U7
       74 CAPTURE                          UPVAL U8
       75 CAPTURE                          VAL R9
       76 CAPTURE                          UPVAL U6
       77 NEWTABLE                         R13 0 1
       79 MOVE                             R14 R10
       80 SETLIST                          R13 R14 1 [1]
       82 CALL                             R11 2 0
       83 GETUPVAL                         R12 7
       84 CALL                             R12 0 1
       85 JUMPIFNOT                        R12 ; [+33]
       86 DUPTABLE                         R11 K23 [{"AspectRatio", "MaxSize"}]
       87 GETUPVAL                         R12 9
       88 LOADK                            R13 K24 ["UIAspectRatioConstraint"]
       89 DUPTABLE                         R14 K27 [{"AspectRatio", "AspectType", "DominantAxis"}]
       90 GETUPVAL                         R15 10
       91 SETTABLEKS                       R15 R14 K21 ["AspectRatio"]
       93 GETIMPORT                        R15 K30 [Enum.AspectType.FitWithinMaxSize]
       95 SETTABLEKS                       R15 R14 K25 ["AspectType"]
       97 GETIMPORT                        R15 K32 [Enum.DominantAxis.Width]
       99 SETTABLEKS                       R15 R14 K26 ["DominantAxis"]
      101 CALL                             R12 2 1
      102 SETTABLEKS                       R12 R11 K21 ["AspectRatio"]
      104 GETUPVAL                         R12 9
      105 LOADK                            R13 K33 ["UISizeConstraint"]
      106 DUPTABLE                         R14 K34 [{"MaxSize"}]
      107 GETIMPORT                        R15 K37 [Vector2.new]
      109 MOVE                             R16 R8
      110 GETUPVAL                         R18 10
      111 DIV                              R17 R8 R18
      112 CALL                             R15 2 1
      113 SETTABLEKS                       R15 R14 K22 ["MaxSize"]
      115 CALL                             R12 2 1
      116 SETTABLEKS                       R12 R11 K22 ["MaxSize"]
      118 JUMP                             ; [+1]
      119 LOADNIL                          R11
      120 GETUPVAL                         R12 9
      121 GETUPVAL                         R13 11
      122 NEWTABLE                         R14 1 0
      124 GETUPVAL                         R15 3
      125 GETTABLEKS                       R15 R15 K38 ["Tag"]
      127 LOADK                            R16 K39 ["AvatarSettings-SettingsPage X-Column"]
      128 SETTABLE                         R16 R14 R15
      129 DUPTABLE                         R15 K41 [{"PresetSection"}]
      130 GETUPVAL                         R16 9
      131 GETUPVAL                         R17 12
      132 DUPTABLE                         R18 K46 [{["alwaysExpanded"] = True, ["text"], ["layoutOrder"]}]
      133 LOADK                            R21 K47 ["GeneralSettings"]
      134 LOADK                            R22 K40 ["PresetSection"]
      135 NAMECALL                         R19 R1 K13 ["getText"]
      137 CALL                             R19 3 1
      138 SETTABLEKS                       R19 R18 K44 ["text"]
      140 MOVE                             R19 R3
      141 CALL                             R19 0 1
      142 SETTABLEKS                       R19 R18 K45 ["layoutOrder"]
      144 DUPTABLE                         R19 K50 [{"GenericModeSelector", "TextContent"}]
      145 GETUPVAL                         R20 9
      146 GETUPVAL                         R21 13
      147 DUPTABLE                         R22 K54 [{"layoutOrder", "items", "selected", "onItemActivated"}]
      148 MOVE                             R23 R3
      149 CALL                             R23 0 1
      150 SETTABLEKS                       R23 R22 K45 ["layoutOrder"]
      152 SETTABLEKS                       R6 R22 K51 ["items"]
      154 SETTABLEKS                       R5 R22 K52 ["selected"]
      156 NEWCLOSURE                       R23 P1
      157 CAPTURE                          VAL R5
      158 CAPTURE                          VAL R2
      159 CAPTURE                          VAL R4
      160 SETTABLEKS                       R23 R22 K53 ["onItemActivated"]
      162 CALL                             R20 2 1
      163 SETTABLEKS                       R20 R19 K48 ["GenericModeSelector"]
      165 GETUPVAL                         R20 9
      166 GETUPVAL                         R21 11
      167 NEWTABLE                         R22 4 0
      169 GETUPVAL                         R23 3
      170 GETTABLEKS                       R23 R23 K38 ["Tag"]
      172 LOADK                            R24 K55 ["X-Column X-Left ColumnSpacing-Standard"]
      173 SETTABLE                         R24 R22 R23
      174 MOVE                             R23 R3
      175 CALL                             R23 0 1
      176 SETTABLEKS                       R23 R22 K56 ["LayoutOrder"]
      178 GETIMPORT                        R23 K58 [UDim2.new]
      180 LOADN                            R24 1
      181 GETUPVAL                         R26 8
      182 GETTABLEKS                       R26 R26 K59 ["MODESELECTOR_SIDE_MARGIN"]
      184 MINUS                            R25 R26
      185 LOADN                            R26 0
      186 LOADN                            R27 0
      187 CALL                             R23 4 1
      188 SETTABLEKS                       R23 R22 K60 ["Size"]
      190 GETIMPORT                        R23 K63 [Enum.AutomaticSize.Y]
      192 SETTABLEKS                       R23 R22 K61 ["AutomaticSize"]
      194 DUPTABLE                         R23 K71 [{"Alert", "PresetImage", "DescriptionText", "Divider1", "GameplayDescriptionText", "Divider2", "LowerTextSection"}]
      195 JUMPIFNOTEQKNIL                  R5 ; [+24]
      197 GETUPVAL                         R24 9
      198 GETUPVAL                         R25 14
      199 DUPTABLE                         R26 K76 [{["LayoutOrder"], ["Style"] = "Info", ["Title"], ["Description"]}]
      200 MOVE                             R27 R3
      201 CALL                             R27 0 1
      202 SETTABLEKS                       R27 R26 K56 ["LayoutOrder"]
      204 LOADK                            R29 K47 ["GeneralSettings"]
      205 LOADK                            R30 K77 ["CustomizedSettingsAlertTitle"]
      206 NAMECALL                         R27 R1 K13 ["getText"]
      208 CALL                             R27 3 1
      209 SETTABLEKS                       R27 R26 K74 ["Title"]
      211 LOADK                            R29 K47 ["GeneralSettings"]
      212 LOADK                            R30 K78 ["CustomSettingsAlertDescription"]
      213 NAMECALL                         R27 R1 K13 ["getText"]
      215 CALL                             R27 3 1
      216 SETTABLEKS                       R27 R26 K75 ["Description"]
      218 CALL                             R24 2 1
      219 JUMP                             ; [+1]
      220 LOADNIL                          R24
      221 SETTABLEKS                       R24 R23 K64 ["Alert"]
      223 JUMPIFEQKNIL                     R5 ; [+40]
      225 GETUPVAL                         R24 9
      226 LOADK                            R25 K79 ["ImageLabel"]
      227 NEWTABLE                         R26 4 0
      229 GETUPVAL                         R27 3
      230 GETTABLEKS                       R27 R27 K38 ["Tag"]
      232 GETUPVAL                         R28 15
      233 LOADK                            R29 K65 ["PresetImage"]
      234 JUMPIFNOTEQKS                    R5 K8 ["PlayerChoice"] ; [+3]
      236 LOADK                            R30 K8 ["PlayerChoice"]
      237 JUMP                             ; [+1]
      238 LOADK                            R30 K80 ["Consistent"]
      239 CALL                             R28 2 1
      240 SETTABLE                         R28 R26 R27
      241 MOVE                             R27 R3
      242 CALL                             R27 0 1
      243 SETTABLEKS                       R27 R26 K56 ["LayoutOrder"]
      245 GETUPVAL                         R28 7
      246 CALL                             R28 0 1
      247 JUMPIFNOT                        R28 ; [+2]
      248 GETUPVAL                         R27 16
      249 JUMP                             ; [+1]
      250 GETUPVAL                         R27 17
      251 SETTABLEKS                       R27 R26 K60 ["Size"]
      253 GETUPVAL                         R28 7
      254 CALL                             R28 0 1
      255 JUMPIFNOT                        R28 ; [+2]
      256 MOVE                             R27 R7
      257 JUMP                             ; [+1]
      258 LOADNIL                          R27
      259 SETTABLEKS                       R27 R26 K81 ["ref"]
      261 MOVE                             R27 R11
      262 CALL                             R24 3 1
      263 JUMP                             ; [+1]
      264 LOADNIL                          R24
      265 SETTABLEKS                       R24 R23 K65 ["PresetImage"]
      267 JUMPIFEQKNIL                     R5 ; [+43]
      269 GETUPVAL                         R24 9
      270 LOADK                            R25 K82 ["TextLabel"]
      271 NEWTABLE                         R26 8 0
      273 GETUPVAL                         R27 3
      274 GETTABLEKS                       R27 R27 K38 ["Tag"]
      276 LOADK                            R28 K83 ["Component-TextLabel SubText"]
      277 SETTABLE                         R28 R26 R27
      278 GETIMPORT                        R27 K85 [UDim2.fromScale]
      280 LOADN                            R28 1
      281 LOADN                            R29 0
      282 CALL                             R27 2 1
      283 SETTABLEKS                       R27 R26 K60 ["Size"]
      285 GETIMPORT                        R27 K87 [Enum.AutomaticSize.XY]
      287 SETTABLEKS                       R27 R26 K61 ["AutomaticSize"]
      289 LOADK                            R29 K47 ["GeneralSettings"]
      290 MOVE                             R31 R5
      291 LOADK                            R32 K75 ["Description"]
      292 CONCAT                           R30 R31 R32
      293 NAMECALL                         R27 R1 K13 ["getText"]
      295 CALL                             R27 3 1
      296 SETTABLEKS                       R27 R26 K88 ["Text"]
      298 GETIMPORT                        R27 K91 [Enum.TextXAlignment.Left]
      300 SETTABLEKS                       R27 R26 K89 ["TextXAlignment"]
      302 LOADB                            R27 1
      303 SETTABLEKS                       R27 R26 K92 ["TextWrapped"]
      305 MOVE                             R27 R3
      306 CALL                             R27 0 1
      307 SETTABLEKS                       R27 R26 K56 ["LayoutOrder"]
      309 CALL                             R24 2 1
      310 JUMP                             ; [+1]
      311 LOADNIL                          R24
      312 SETTABLEKS                       R24 R23 K66 ["DescriptionText"]
      314 JUMPIFEQKNIL                     R5 ; [+21]
      316 GETUPVAL                         R24 9
      317 GETUPVAL                         R25 11
      318 NEWTABLE                         R26 2 0
      320 GETUPVAL                         R27 3
      321 GETTABLEKS                       R27 R27 K38 ["Tag"]
      323 GETUPVAL                         R29 18
      324 CALL                             R29 0 1
      325 JUMPIFNOT                        R29 ; [+2]
      326 LOADK                            R28 K93 ["Separator"]
      327 JUMP                             ; [+1]
      328 LOADK                            R28 K94 ["PresetHoverTooltipDivider"]
      329 SETTABLE                         R28 R26 R27
      330 MOVE                             R27 R3
      331 CALL                             R27 0 1
      332 SETTABLEKS                       R27 R26 K56 ["LayoutOrder"]
      334 CALL                             R24 2 1
      335 JUMP                             ; [+1]
      336 LOADNIL                          R24
      337 SETTABLEKS                       R24 R23 K67 ["Divider1"]
      339 JUMPIFEQKNIL                     R5 ; [+156]
      341 GETUPVAL                         R24 9
      342 GETUPVAL                         R25 11
      343 NEWTABLE                         R26 4 0
      345 GETUPVAL                         R27 3
      346 GETTABLEKS                       R27 R27 K38 ["Tag"]
      348 LOADK                            R28 K95 ["X-Row X-Middle"]
      349 SETTABLE                         R28 R26 R27
      350 GETIMPORT                        R27 K58 [UDim2.new]
      352 LOADN                            R28 1
      353 LOADN                            R29 0
      354 LOADN                            R30 0
      355 GETUPVAL                         R31 8
      356 GETTABLEKS                       R31 R31 K96 ["STANDARD_IMAGE_SIZE"]
      358 CALL                             R27 4 1
      359 SETTABLEKS                       R27 R26 K60 ["Size"]
      361 GETIMPORT                        R27 K87 [Enum.AutomaticSize.XY]
      363 SETTABLEKS                       R27 R26 K61 ["AutomaticSize"]
      365 MOVE                             R27 R3
      366 CALL                             R27 0 1
      367 SETTABLEKS                       R27 R26 K56 ["LayoutOrder"]
      369 DUPTABLE                         R27 K98 [{"ImageContainer", "Text"}]
      370 GETUPVAL                         R28 9
      371 GETUPVAL                         R29 11
      372 DUPTABLE                         R30 K99 [{"Size", "LayoutOrder"}]
      373 GETIMPORT                        R31 K101 [UDim2.fromOffset]
      375 GETUPVAL                         R32 8
      376 GETTABLEKS                       R32 R32 K96 ["STANDARD_IMAGE_SIZE"]
      378 GETUPVAL                         R33 8
      379 GETTABLEKS                       R33 R33 K96 ["STANDARD_IMAGE_SIZE"]
      381 CALL                             R31 2 1
      382 SETTABLEKS                       R31 R30 K60 ["Size"]
      384 MOVE                             R31 R3
      385 CALL                             R31 0 1
      386 SETTABLEKS                       R31 R30 K56 ["LayoutOrder"]
      388 DUPTABLE                         R31 K103 [{"Image"}]
      389 GETUPVAL                         R32 9
      390 LOADK                            R33 K79 ["ImageLabel"]
      391 NEWTABLE                         R34 8 0
      393 GETUPVAL                         R35 3
      394 GETTABLEKS                       R35 R35 K38 ["Tag"]
      396 LOADK                            R36 K104 ["GeneralSettingsGameplayDescriptionImage"]
      397 SETTABLE                         R36 R34 R35
      398 GETIMPORT                        R35 K85 [UDim2.fromScale]
      400 LOADK                            R36 K105 [0.5]
      401 LOADK                            R37 K105 [0.5]
      402 CALL                             R35 2 1
      403 SETTABLEKS                       R35 R34 K106 ["Position"]
      405 GETIMPORT                        R35 K37 [Vector2.new]
      407 LOADK                            R36 K105 [0.5]
      408 LOADK                            R37 K105 [0.5]
      409 CALL                             R35 2 1
      410 SETTABLEKS                       R35 R34 K107 ["AnchorPoint"]
      412 GETUPVAL                         R35 19
      413 SETTABLEKS                       R35 R34 K60 ["Size"]
      415 GETIMPORT                        R35 K110 [Enum.SizeConstraint.RelativeYY]
      417 SETTABLEKS                       R35 R34 K108 ["SizeConstraint"]
      419 LOADN                            R35 1
      420 SETTABLEKS                       R35 R34 K111 ["BackgroundTransparency"]
      422 MOVE                             R35 R3
      423 CALL                             R35 0 1
      424 SETTABLEKS                       R35 R34 K56 ["LayoutOrder"]
      426 CALL                             R32 2 1
      427 SETTABLEKS                       R32 R31 K102 ["Image"]
      429 CALL                             R28 3 1
      430 SETTABLEKS                       R28 R27 K97 ["ImageContainer"]
      432 GETUPVAL                         R28 9
      433 LOADK                            R29 K82 ["TextLabel"]
      434 NEWTABLE                         R30 8 0
      436 GETUPVAL                         R31 3
      437 GETTABLEKS                       R31 R31 K38 ["Tag"]
      439 LOADK                            R32 K83 ["Component-TextLabel SubText"]
      440 SETTABLE                         R32 R30 R31
      441 GETIMPORT                        R31 K58 [UDim2.new]
      443 LOADN                            R32 1
      444 GETUPVAL                         R34 8
      445 GETTABLEKS                       R34 R34 K96 ["STANDARD_IMAGE_SIZE"]
      447 MINUS                            R33 R34
      448 LOADN                            R34 0
      449 LOADN                            R35 0
      450 CALL                             R31 4 1
      451 SETTABLEKS                       R31 R30 K60 ["Size"]
      453 GETIMPORT                        R31 K87 [Enum.AutomaticSize.XY]
      455 SETTABLEKS                       R31 R30 K61 ["AutomaticSize"]
      457 LOADK                            R33 K47 ["GeneralSettings"]
      458 MOVE                             R35 R5
      459 LOADK                            R36 K112 ["GameplayDescription"]
      460 CONCAT                           R34 R35 R36
      461 NAMECALL                         R31 R1 K13 ["getText"]
      463 CALL                             R31 3 1
      464 SETTABLEKS                       R31 R30 K88 ["Text"]
      466 GETIMPORT                        R31 K91 [Enum.TextXAlignment.Left]
      468 SETTABLEKS                       R31 R30 K89 ["TextXAlignment"]
      470 LOADB                            R31 1
      471 SETTABLEKS                       R31 R30 K92 ["TextWrapped"]
      473 MOVE                             R31 R3
      474 CALL                             R31 0 1
      475 SETTABLEKS                       R31 R30 K56 ["LayoutOrder"]
      477 DUPTABLE                         R31 K114 [{"UIPadding"}]
      478 GETUPVAL                         R32 9
      479 LOADK                            R33 K113 ["UIPadding"]
      480 DUPTABLE                         R34 K116 [{"PaddingLeft"}]
      481 GETIMPORT                        R35 K118 [UDim.new]
      483 LOADN                            R36 0
      484 LOADN                            R37 4
      485 CALL                             R35 2 1
      486 SETTABLEKS                       R35 R34 K115 ["PaddingLeft"]
      488 CALL                             R32 2 1
      489 SETTABLEKS                       R32 R31 K113 ["UIPadding"]
      491 CALL                             R28 3 1
      492 SETTABLEKS                       R28 R27 K88 ["Text"]
      494 CALL                             R24 3 1
      495 JUMP                             ; [+1]
      496 LOADNIL                          R24
      497 SETTABLEKS                       R24 R23 K68 ["GameplayDescriptionText"]
      499 JUMPIFEQKNIL                     R5 ; [+21]
      501 GETUPVAL                         R24 9
      502 GETUPVAL                         R25 11
      503 NEWTABLE                         R26 2 0
      505 GETUPVAL                         R27 3
      506 GETTABLEKS                       R27 R27 K38 ["Tag"]
      508 GETUPVAL                         R29 18
      509 CALL                             R29 0 1
      510 JUMPIFNOT                        R29 ; [+2]
      511 LOADK                            R28 K93 ["Separator"]
      512 JUMP                             ; [+1]
      513 LOADK                            R28 K94 ["PresetHoverTooltipDivider"]
      514 SETTABLE                         R28 R26 R27
      515 MOVE                             R27 R3
      516 CALL                             R27 0 1
      517 SETTABLEKS                       R27 R26 K56 ["LayoutOrder"]
      519 CALL                             R24 2 1
      520 JUMP                             ; [+1]
      521 LOADNIL                          R24
      522 SETTABLEKS                       R24 R23 K69 ["Divider2"]
      524 JUMPIFEQKNIL                     R5 ; [+15]
      526 GETUPVAL                         R24 9
      527 GETUPVAL                         R25 20
      528 DUPTABLE                         R26 K122 [{["size"], ["layoutOrder"], ["currentPreset"], ["removePadding"] = True}]
      529 GETUPVAL                         R27 21
      530 SETTABLEKS                       R27 R26 K119 ["size"]
      532 MOVE                             R27 R3
      533 CALL                             R27 0 1
      534 SETTABLEKS                       R27 R26 K45 ["layoutOrder"]
      536 SETTABLEKS                       R5 R26 K120 ["currentPreset"]
      538 CALL                             R24 2 1
      539 JUMP                             ; [+1]
      540 LOADNIL                          R24
      541 SETTABLEKS                       R24 R23 K70 ["LowerTextSection"]
      543 CALL                             R20 3 1
      544 SETTABLEKS                       R20 R19 K49 ["TextContent"]
      546 CALL                             R16 3 1
      547 SETTABLEKS                       R16 R15 K40 ["PresetSection"]
      549 CALL                             R12 3 -1
      550 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["AvatarPresetUtil"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Components"]
       22 GETTABLEKS                       R3 R3 K10 ["Contexts"]
       24 GETTABLEKS                       R3 R3 K11 ["AvatarSettingsContext"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K5 [require]
       29 GETTABLEKS                       R4 R0 K6 ["Src"]
       31 GETTABLEKS                       R4 R4 K7 ["Util"]
       33 GETTABLEKS                       R4 R4 K12 ["AvatarSettingsProviderTypes"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K6 ["Src"]
       40 GETTABLEKS                       R5 R5 K7 ["Util"]
       42 GETTABLEKS                       R5 R5 K13 ["Constants"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETTABLEKS                       R6 R0 K6 ["Src"]
       49 GETTABLEKS                       R6 R6 K9 ["Components"]
       51 GETTABLEKS                       R6 R6 K14 ["ExpandableSection"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K5 [require]
       56 GETTABLEKS                       R7 R0 K15 ["Packages"]
       58 GETTABLEKS                       R7 R7 K16 ["Framework"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K6 ["Src"]
       65 GETTABLEKS                       R8 R8 K9 ["Components"]
       67 GETTABLEKS                       R8 R8 K17 ["GenericModeSelector"]
       69 CALL                             R7 1 1
       70 GETIMPORT                        R8 K5 [require]
       72 GETTABLEKS                       R9 R0 K6 ["Src"]
       74 GETTABLEKS                       R9 R9 K9 ["Components"]
       76 GETTABLEKS                       R9 R9 K18 ["PresetTooltipDescriptionSection"]
       78 CALL                             R8 1 1
       79 GETIMPORT                        R9 K5 [require]
       81 GETTABLEKS                       R10 R0 K15 ["Packages"]
       83 GETTABLEKS                       R10 R10 K19 ["React"]
       85 CALL                             R9 1 1
       86 GETIMPORT                        R10 K5 [require]
       88 GETTABLEKS                       R11 R0 K15 ["Packages"]
       90 GETTABLEKS                       R11 R11 K20 ["ReactUtils"]
       92 CALL                             R10 1 1
       93 GETIMPORT                        R11 K5 [require]
       95 GETTABLEKS                       R12 R0 K6 ["Src"]
       97 GETTABLEKS                       R12 R12 K21 ["Flags"]
       99 GETTABLEKS                       R12 R12 K22 ["getFFlagAvatarSettingsChangeSeparatorColor"]
      101 CALL                             R11 1 1
      102 GETIMPORT                        R12 K5 [require]
      104 GETTABLEKS                       R13 R0 K6 ["Src"]
      106 GETTABLEKS                       R13 R13 K21 ["Flags"]
      108 GETTABLEKS                       R13 R13 K23 ["getFFlagAvatarSettingsResponsivePresetImage"]
      110 CALL                             R12 1 1
      111 GETTABLEKS                       R13 R6 K24 ["ContextServices"]
      113 GETTABLEKS                       R14 R13 K25 ["Localization"]
      115 GETTABLEKS                       R15 R6 K26 ["Styling"]
      117 GETTABLEKS                       R15 R15 K27 ["joinTags"]
      119 GETIMPORT                        R16 K5 [require]
      121 GETTABLEKS                       R17 R0 K6 ["Src"]
      123 GETTABLEKS                       R17 R17 K7 ["Util"]
      125 GETTABLEKS                       R17 R17 K28 ["Telemetry"]
      127 GETTABLEKS                       R17 R17 K29 ["TelemetryContext"]
      129 CALL                             R16 1 1
      130 GETTABLEKS                       R17 R6 K30 ["UI"]
      132 GETTABLEKS                       R18 R17 K31 ["Alert"]
      134 GETTABLEKS                       R19 R17 K32 ["Pane"]
      136 GETTABLEKS                       R20 R10 K33 ["createNextOrder"]
      138 GETTABLEKS                       R21 R9 K34 ["createElement"]
      140 GETIMPORT                        R22 K37 [UDim2.fromOffset]
      142 LOADN                            R23 526
      143 LOADN                            R24 285
      144 CALL                             R22 2 1
      145 GETIMPORT                        R23 K40 [Vector2.new]
      147 LOADN                            R24 526
      148 LOADN                            R25 285
      149 CALL                             R23 2 1
      150 GETTABLEKS                       R25 R23 K41 ["X"]
      152 GETTABLEKS                       R26 R23 K42 ["Y"]
      154 DIV                              R24 R25 R26
      155 GETIMPORT                        R25 K43 [UDim2.new]
      157 LOADN                            R26 1
      158 LOADN                            R27 0
      159 LOADN                            R28 0
      160 GETTABLEKS                       R29 R23 K42 ["Y"]
      162 CALL                             R25 4 1
      163 GETIMPORT                        R26 K43 [UDim2.new]
      165 LOADN                            R27 1
      166 LOADN                            R28 0
      167 LOADN                            R29 0
      168 LOADN                            R30 80
      169 CALL                             R26 4 1
      170 GETIMPORT                        R27 K37 [UDim2.fromOffset]
      172 LOADN                            R28 14
      173 LOADN                            R29 14
      174 CALL                             R27 2 1
      175 DUPCLOSURE                       R28 K44 [PROTO_4]
      176 CAPTURE                          VAL R14
      177 CAPTURE                          VAL R16
      178 CAPTURE                          VAL R20
      179 CAPTURE                          VAL R9
      180 CAPTURE                          VAL R2
      181 CAPTURE                          VAL R1
      182 CAPTURE                          VAL R23
      183 CAPTURE                          VAL R12
      184 CAPTURE                          VAL R4
      185 CAPTURE                          VAL R21
      186 CAPTURE                          VAL R24
      187 CAPTURE                          VAL R19
      188 CAPTURE                          VAL R5
      189 CAPTURE                          VAL R7
      190 CAPTURE                          VAL R18
      191 CAPTURE                          VAL R15
      192 CAPTURE                          VAL R25
      193 CAPTURE                          VAL R22
      194 CAPTURE                          VAL R11
      195 CAPTURE                          VAL R27
      196 CAPTURE                          VAL R8
      197 CAPTURE                          VAL R26
      198 RETURN                           R28 1
