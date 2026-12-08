PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnButtonClicked"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Key"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R4 R0 K0 ["props"]
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K1 ["PROMPT_BUTTON_SIZE"]
        5 GETTABLEKS                       R5 R5 K2 ["Y"]
        7 GETUPVAL                         R6 0
        8 GETTABLEKS                       R6 R6 K1 ["PROMPT_BUTTON_SIZE"]
       10 GETTABLEKS                       R6 R6 K3 ["X"]
       12 GETUPVAL                         R7 1
       13 GETTABLEKS                       R7 R7 K4 ["createElement"]
       15 GETUPVAL                         R8 2
       16 DUPTABLE                         R9 K10 [{"Size", "LayoutOrder", "Style", "Text", "OnClick"}]
       17 GETIMPORT                        R10 K13 [UDim2.fromOffset]
       19 MOVE                             R11 R6
       20 MOVE                             R12 R5
       21 CALL                             R10 2 1
       22 SETTABLEKS                       R10 R9 K5 ["Size"]
       24 SETTABLEKS                       R1 R9 K6 ["LayoutOrder"]
       26 GETTABLEKS                       R10 R2 K7 ["Style"]
       28 SETTABLEKS                       R10 R9 K7 ["Style"]
       30 GETTABLEKS                       R10 R2 K8 ["Text"]
       32 SETTABLEKS                       R10 R9 K8 ["Text"]
       34 NEWCLOSURE                       R10 P0
       35 CAPTURE                          VAL R4
       36 CAPTURE                          VAL R2
       37 SETTABLEKS                       R10 R9 K9 ["OnClick"]
       39 CALL                             R7 2 -1
       40 RETURN                           R7 -1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R2 K2 ["dialogTheme"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["PROMPT_BUTTON_PADDING"]
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K4 ["PROMPT_BUTTON_SIZE"]
       12 GETTABLEKS                       R5 R5 K5 ["Y"]
       14 GETTABLEKS                       R6 R1 K6 ["Buttons"]
       16 GETTABLEKS                       R7 R1 K7 ["PromptText"]
       18 GETTABLEKS                       R8 R1 K8 ["Size"]
       20 JUMPIF                           R8 ; [+3]
       21 GETUPVAL                         R8 0
       22 GETTABLEKS                       R8 R8 K9 ["PROMPT_SIZE"]
       24 LOADB                            R9 0
       25 GETUPVAL                         R10 1
       26 CALL                             R10 0 1
       27 JUMPIFNOT                        R10 ; [+4]
       28 GETUPVAL                         R10 2
       29 CALL                             R10 0 1
       30 JUMPIF                           R10 ; [+1]
       31 LOADB                            R9 1
       32 GETUPVAL                         R10 1
       33 CALL                             R10 0 1
       34 JUMPIFNOT                        R10 ; [+5]
       35 GETUPVAL                         R10 2
       36 CALL                             R10 0 1
       37 JUMPIFNOT                        R10 ; [+2]
       38 JUMPIF                           R7 ; [+1]
       39 LOADB                            R9 1
       40 LOADNIL                          R10
       41 JUMPIFNOT                        R7 ; [+36]
       42 DUPTABLE                         R11 K10 [{"PromptText"}]
       43 GETUPVAL                         R12 3
       44 GETTABLEKS                       R12 R12 K11 ["createElement"]
       46 LOADK                            R13 K12 ["TextLabel"]
       47 DUPTABLE                         R14 K22 [{["Size"], ["BackgroundTransparency"] = 1, ["TextSize"], ["TextColor3"], ["TextXAlignment"], ["Font"], ["Text"], ["TextWrapped"] = True}]
       48 GETIMPORT                        R15 K25 [UDim2.fromScale]
       50 LOADN                            R16 1
       51 LOADN                            R17 1
       52 CALL                             R15 2 1
       53 SETTABLEKS                       R15 R14 K8 ["Size"]
       55 GETTABLEKS                       R15 R3 K26 ["textSize"]
       57 SETTABLEKS                       R15 R14 K15 ["TextSize"]
       59 GETTABLEKS                       R15 R3 K27 ["textColor"]
       61 SETTABLEKS                       R15 R14 K16 ["TextColor3"]
       63 GETIMPORT                        R15 K30 [Enum.TextXAlignment.Left]
       65 SETTABLEKS                       R15 R14 K17 ["TextXAlignment"]
       67 GETTABLEKS                       R15 R2 K31 ["font"]
       69 SETTABLEKS                       R15 R14 K18 ["Font"]
       71 SETTABLEKS                       R7 R14 K19 ["Text"]
       73 CALL                             R12 2 1
       74 SETTABLEKS                       R12 R11 K7 ["PromptText"]
       76 MOVE                             R10 R11
       77 JUMP                             ; [+6]
       78 GETTABLEKS                       R11 R0 K0 ["props"]
       80 GETUPVAL                         R12 3
       81 GETTABLEKS                       R12 R12 K32 ["Children"]
       83 GETTABLE                         R10 R11 R12
       84 DUPTABLE                         R11 K34 [{"Layout"}]
       85 GETUPVAL                         R12 3
       86 GETTABLEKS                       R12 R12 K11 ["createElement"]
       88 LOADK                            R13 K35 ["UIListLayout"]
       89 DUPTABLE                         R14 K40 [{"SortOrder", "FillDirection", "HorizontalAlignment", "Padding"}]
       90 GETIMPORT                        R15 K42 [Enum.SortOrder.LayoutOrder]
       92 SETTABLEKS                       R15 R14 K36 ["SortOrder"]
       94 GETIMPORT                        R15 K44 [Enum.FillDirection.Horizontal]
       96 SETTABLEKS                       R15 R14 K37 ["FillDirection"]
       98 GETIMPORT                        R15 K46 [Enum.HorizontalAlignment.Center]
      100 SETTABLEKS                       R15 R14 K38 ["HorizontalAlignment"]
      102 GETIMPORT                        R15 K49 [UDim.new]
      104 LOADN                            R16 0
      105 MOVE                             R17 R4
      106 CALL                             R15 2 1
      107 SETTABLEKS                       R15 R14 K39 ["Padding"]
      109 CALL                             R12 2 1
      110 SETTABLEKS                       R12 R11 K33 ["Layout"]
      112 GETIMPORT                        R12 K51 [ipairs]
      114 MOVE                             R13 R6
      115 CALL                             R12 1 3
      116 FORGPREP_INEXT                   R12
      117 MOVE                             R18 R11
      118 MOVE                             R21 R15
      119 MOVE                             R22 R16
      120 GETTABLEKS                       R23 R3 K26 ["textSize"]
      122 NAMECALL                         R19 R0 K52 ["renderButton"]
      124 CALL                             R19 4 -1
      125 FASTCALL                         TABLE_INSERT ; [+2]
      126 GETIMPORT                        R17 K55 [table.insert]
      128 CALL                             R17 -1 0
      129 FORGLOOP                         R12 2 [inext] ; [-13]
      131 GETUPVAL                         R12 3
      132 GETTABLEKS                       R12 R12 K11 ["createElement"]
      134 GETUPVAL                         R13 4
      135 NEWTABLE                         R14 0 0
      137 DUPTABLE                         R15 K57 [{"Background"}]
      138 GETUPVAL                         R16 3
      139 GETTABLEKS                       R16 R16 K11 ["createElement"]
      141 LOADK                            R17 K58 ["Frame"]
      142 DUPTABLE                         R18 K63 [{["Size"], ["BackgroundTransparency"] = 0.35, ["BorderSizePixel"] = 0, ["BackgroundColor3"]}]
      143 GETIMPORT                        R19 K25 [UDim2.fromScale]
      145 LOADN                            R20 1
      146 LOADN                            R21 1
      147 CALL                             R19 2 1
      148 SETTABLEKS                       R19 R18 K8 ["Size"]
      150 GETIMPORT                        R19 K65 [Color3.new]
      152 CALL                             R19 0 1
      153 SETTABLEKS                       R19 R18 K62 ["BackgroundColor3"]
      155 DUPTABLE                         R19 K67 [{"CenterFrame"}]
      156 GETUPVAL                         R20 3
      157 GETTABLEKS                       R20 R20 K11 ["createElement"]
      159 LOADK                            R21 K68 ["ImageButton"]
      160 DUPTABLE                         R22 K74 [{["Size"], ["Position"], ["AnchorPoint"], ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["AutoButtonColor"] = False, ["ImageTransparency"] = 1}]
      161 JUMPIFNOT                        R9 ; [+11]
      162 GETIMPORT                        R23 K75 [UDim2.new]
      164 LOADN                            R24 0
      165 GETTABLEKS                       R25 R8 K76 ["X"]
      167 GETTABLEKS                       R25 R25 K77 ["Offset"]
      169 LOADK                            R26 K78 [0.9]
      170 LOADN                            R27 0
      171 CALL                             R23 4 1
      172 JUMP                             ; [+1]
      173 MOVE                             R23 R8
      174 SETTABLEKS                       R23 R22 K8 ["Size"]
      176 GETIMPORT                        R23 K25 [UDim2.fromScale]
      178 LOADK                            R24 K79 [0.5]
      179 LOADK                            R25 K79 [0.5]
      180 CALL                             R23 2 1
      181 SETTABLEKS                       R23 R22 K69 ["Position"]
      183 GETIMPORT                        R23 K81 [Vector2.new]
      185 LOADK                            R24 K79 [0.5]
      186 LOADK                            R25 K79 [0.5]
      187 CALL                             R23 2 1
      188 SETTABLEKS                       R23 R22 K70 ["AnchorPoint"]
      190 GETTABLEKS                       R23 R2 K82 ["backgroundColor"]
      192 SETTABLEKS                       R23 R22 K62 ["BackgroundColor3"]
      194 DUPTABLE                         R23 K85 [{"SizeConstraint", "Padding", "Container", "Buttons"}]
      195 JUMPIFNOT                        R9 ; [+20]
      196 GETUPVAL                         R24 3
      197 GETTABLEKS                       R24 R24 K11 ["createElement"]
      199 LOADK                            R25 K86 ["UISizeConstraint"]
      200 DUPTABLE                         R26 K88 [{"MaxSize"}]
      201 GETIMPORT                        R27 K81 [Vector2.new]
      203 GETTABLEKS                       R28 R8 K76 ["X"]
      205 GETTABLEKS                       R28 R28 K77 ["Offset"]
      207 GETTABLEKS                       R29 R8 K5 ["Y"]
      209 GETTABLEKS                       R29 R29 K77 ["Offset"]
      211 CALL                             R27 2 1
      212 SETTABLEKS                       R27 R26 K87 ["MaxSize"]
      214 CALL                             R24 2 1
      215 JUMP                             ; [+1]
      216 LOADNIL                          R24
      217 SETTABLEKS                       R24 R23 K83 ["SizeConstraint"]
      219 GETUPVAL                         R24 3
      220 GETTABLEKS                       R24 R24 K11 ["createElement"]
      222 LOADK                            R25 K89 ["UIPadding"]
      223 DUPTABLE                         R26 K94 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      224 GETIMPORT                        R27 K49 [UDim.new]
      226 LOADN                            R28 0
      227 GETUPVAL                         R29 0
      228 GETTABLEKS                       R29 R29 K95 ["PROMPT_VERTICAL_PADDING"]
      230 CALL                             R27 2 1
      231 SETTABLEKS                       R27 R26 K90 ["PaddingTop"]
      233 GETIMPORT                        R27 K49 [UDim.new]
      235 LOADN                            R28 0
      236 GETUPVAL                         R29 0
      237 GETTABLEKS                       R29 R29 K95 ["PROMPT_VERTICAL_PADDING"]
      239 CALL                             R27 2 1
      240 SETTABLEKS                       R27 R26 K91 ["PaddingBottom"]
      242 GETIMPORT                        R27 K49 [UDim.new]
      244 LOADN                            R28 0
      245 GETUPVAL                         R29 0
      246 GETTABLEKS                       R29 R29 K96 ["PROMPT_HORIZONTAL_PADDING"]
      248 CALL                             R27 2 1
      249 SETTABLEKS                       R27 R26 K92 ["PaddingLeft"]
      251 GETIMPORT                        R27 K49 [UDim.new]
      253 LOADN                            R28 0
      254 GETUPVAL                         R29 0
      255 GETTABLEKS                       R29 R29 K96 ["PROMPT_HORIZONTAL_PADDING"]
      257 CALL                             R27 2 1
      258 SETTABLEKS                       R27 R26 K93 ["PaddingRight"]
      260 CALL                             R24 2 1
      261 SETTABLEKS                       R24 R23 K39 ["Padding"]
      263 GETUPVAL                         R24 3
      264 GETTABLEKS                       R24 R24 K11 ["createElement"]
      266 JUMPIFNOT                        R9 ; [+2]
      267 LOADK                            R25 K97 ["ScrollingFrame"]
      268 JUMP                             ; [+1]
      269 LOADK                            R25 K58 ["Frame"]
      270 JUMPIFNOT                        R9 ; [+66]
      271 DUPTABLE                         R26 K108 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ScrollBarThickness"] = 8, ["ScrollBarImageColor3"], ["ScrollBarImageTransparency"] = 0, ["ScrollingDirection"], ["CanvasSize"], ["TopImage"] = "rbxasset://textures/ui/Scroll/scroll-middle.png", ["MidImage"] = "rbxasset://textures/ui/Scroll/scroll-middle.png", ["BottomImage"] = "rbxasset://textures/ui/Scroll/scroll-middle.png"}]
      272 GETIMPORT                        R27 K75 [UDim2.new]
      274 LOADN                            R28 1
      275 LOADN                            R29 0
      276 LOADN                            R30 1
      277 GETUPVAL                         R33 0
      278 GETTABLEKS                       R33 R33 K95 ["PROMPT_VERTICAL_PADDING"]
      280 ADD                              R32 R5 R33
      281 MINUS                            R31 R32
      282 CALL                             R27 4 1
      283 SETTABLEKS                       R27 R26 K8 ["Size"]
      285 GETIMPORT                        R27 K81 [Vector2.new]
      287 LOADK                            R28 K79 [0.5]
      288 LOADN                            R29 0
      289 CALL                             R27 2 1
      290 SETTABLEKS                       R27 R26 K70 ["AnchorPoint"]
      292 GETIMPORT                        R27 K25 [UDim2.fromScale]
      294 LOADK                            R28 K79 [0.5]
      295 LOADN                            R29 0
      296 CALL                             R27 2 1
      297 SETTABLEKS                       R27 R26 K69 ["Position"]
      299 GETIMPORT                        R27 K110 [Color3.fromRGB]
      301 LOADN                            R28 160
      302 LOADN                            R29 160
      303 LOADN                            R30 160
      304 CALL                             R27 3 1
      305 SETTABLEKS                       R27 R26 K100 ["ScrollBarImageColor3"]
      307 GETIMPORT                        R27 K111 [Enum.ScrollingDirection.Y]
      309 SETTABLEKS                       R27 R26 K102 ["ScrollingDirection"]
      311 GETIMPORT                        R27 K75 [UDim2.new]
      313 LOADN                            R28 1
      314 LOADN                            R29 0
      315 LOADN                            R30 0
      316 GETTABLEKS                       R34 R1 K112 ["ContentHeight"]
      318 JUMPIF                           R34 ; [+4]
      319 GETTABLEKS                       R34 R8 K5 ["Y"]
      321 GETTABLEKS                       R34 R34 K77 ["Offset"]
      323 GETUPVAL                         R36 0
      324 GETTABLEKS                       R36 R36 K95 ["PROMPT_VERTICAL_PADDING"]
      326 MULK                             R35 R36 K113 [2]
      327 SUB                              R33 R34 R35
      328 SUB                              R32 R33 R5
      329 GETUPVAL                         R33 0
      330 GETTABLEKS                       R33 R33 K95 ["PROMPT_VERTICAL_PADDING"]
      332 SUB                              R31 R32 R33
      333 CALL                             R27 4 1
      334 SETTABLEKS                       R27 R26 K103 ["CanvasSize"]
      336 JUMP                             ; [+28]
      337 DUPTABLE                         R26 K114 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
      338 GETIMPORT                        R27 K75 [UDim2.new]
      340 LOADN                            R28 1
      341 LOADN                            R29 0
      342 LOADN                            R30 1
      343 GETUPVAL                         R33 0
      344 GETTABLEKS                       R33 R33 K95 ["PROMPT_VERTICAL_PADDING"]
      346 ADD                              R32 R5 R33
      347 MINUS                            R31 R32
      348 CALL                             R27 4 1
      349 SETTABLEKS                       R27 R26 K8 ["Size"]
      351 GETIMPORT                        R27 K81 [Vector2.new]
      353 LOADK                            R28 K79 [0.5]
      354 LOADN                            R29 0
      355 CALL                             R27 2 1
      356 SETTABLEKS                       R27 R26 K70 ["AnchorPoint"]
      358 GETIMPORT                        R27 K25 [UDim2.fromScale]
      360 LOADK                            R28 K79 [0.5]
      361 LOADN                            R29 0
      362 CALL                             R27 2 1
      363 SETTABLEKS                       R27 R26 K69 ["Position"]
      365 MOVE                             R27 R10
      366 CALL                             R24 3 1
      367 SETTABLEKS                       R24 R23 K84 ["Container"]
      369 GETUPVAL                         R24 3
      370 GETTABLEKS                       R24 R24 K11 ["createElement"]
      372 LOADK                            R25 K58 ["Frame"]
      373 DUPTABLE                         R26 K114 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
      374 GETIMPORT                        R27 K75 [UDim2.new]
      376 LOADN                            R28 1
      377 LOADN                            R29 0
      378 LOADN                            R30 0
      379 MOVE                             R31 R5
      380 CALL                             R27 4 1
      381 SETTABLEKS                       R27 R26 K8 ["Size"]
      383 GETIMPORT                        R27 K81 [Vector2.new]
      385 LOADK                            R28 K79 [0.5]
      386 LOADN                            R29 1
      387 CALL                             R27 2 1
      388 SETTABLEKS                       R27 R26 K70 ["AnchorPoint"]
      390 GETIMPORT                        R27 K25 [UDim2.fromScale]
      392 LOADK                            R28 K79 [0.5]
      393 LOADN                            R29 1
      394 CALL                             R27 2 1
      395 SETTABLEKS                       R27 R26 K69 ["Position"]
      397 MOVE                             R27 R11
      398 CALL                             R24 3 1
      399 SETTABLEKS                       R24 R23 K6 ["Buttons"]
      401 CALL                             R20 3 1
      402 SETTABLEKS                       R20 R19 K66 ["CenterFrame"]
      404 CALL                             R16 3 1
      405 SETTABLEKS                       R16 R15 K56 ["Background"]
      407 CALL                             R12 3 -1
      408 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["Constants"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Flags"]
       29 GETTABLEKS                       R4 R4 K12 ["getFFlagACEImportScale"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K11 ["Flags"]
       38 GETTABLEKS                       R5 R5 K13 ["getFFlagACEFixPromptTextClipping"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K6 ["Packages"]
       45 GETTABLEKS                       R6 R6 K14 ["Framework"]
       47 CALL                             R5 1 1
       48 GETTABLEKS                       R6 R5 K15 ["UI"]
       50 GETTABLEKS                       R6 R6 K16 ["Button"]
       52 GETTABLEKS                       R7 R5 K15 ["UI"]
       54 GETTABLEKS                       R7 R7 K17 ["CaptureFocus"]
       56 GETTABLEKS                       R8 R5 K18 ["ContextServices"]
       58 GETTABLEKS                       R9 R8 K19 ["withContext"]
       60 GETTABLEKS                       R10 R1 K20 ["PureComponent"]
       62 LOADK                            R12 K21 ["FocusedPrompt"]
       63 NAMECALL                         R10 R10 K22 ["extend"]
       65 CALL                             R10 2 1
       66 DUPCLOSURE                       R11 K23 [PROTO_1]
       67 CAPTURE                          VAL R2
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R6
       70 SETTABLEKS                       R11 R10 K24 ["renderButton"]
       72 DUPCLOSURE                       R11 K25 [PROTO_2]
       73 CAPTURE                          VAL R2
       74 CAPTURE                          VAL R3
       75 CAPTURE                          VAL R4
       76 CAPTURE                          VAL R1
       77 CAPTURE                          VAL R7
       78 SETTABLEKS                       R11 R10 K26 ["render"]
       80 MOVE                             R11 R9
       81 DUPTABLE                         R12 K28 [{"Stylizer"}]
       82 GETTABLEKS                       R13 R8 K27 ["Stylizer"]
       84 SETTABLEKS                       R13 R12 K27 ["Stylizer"]
       86 CALL                             R11 1 1
       87 MOVE                             R12 R10
       88 CALL                             R11 1 1
       89 MOVE                             R10 R11
       90 RETURN                           R10 1
