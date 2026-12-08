PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["SetValue"]
        5 JUMPIFNOT                        R1 ; [+7]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["props"]
        9 GETTABLEKS                       R1 R1 K1 ["SetValue"]
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"valueText"}]
        2 SETTABLEKS                       R0 R3 K0 ["valueText"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["valueText"]
        5 FASTCALL1                        TONUMBER R1 ; [+2]
        6 GETIMPORT                        R0 K3 [tonumber]
        8 CALL                             R0 1 1
        9 RETURN                           R0 1

PROTO_3:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIFNOT                        R0 ; [+32]
        7 JUMPIFNOT                        R1 ; [+31]
        8 LOADN                            R4 0
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K2 ["props"]
       12 GETTABLEKS                       R5 R5 K3 ["MaxValue"]
       14 FASTCALL3                        MATH_CLAMP R1 R4 R5
       16 MOVE                             R3 R1
       17 GETIMPORT                        R2 K6 [math.clamp]
       19 CALL                             R2 3 1
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K7 ["onValueChanged"]
       23 MOVE                             R4 R2
       24 CALL                             R3 1 0
       25 GETUPVAL                         R3 0
       26 GETTABLEKS                       R3 R3 K2 ["props"]
       28 GETTABLEKS                       R3 R3 K8 ["OnTextBoxValueChanged"]
       30 JUMPIFNOT                        R3 ; [+13]
       31 GETUPVAL                         R3 0
       32 GETTABLEKS                       R3 R3 K2 ["props"]
       34 GETTABLEKS                       R3 R3 K8 ["OnTextBoxValueChanged"]
       36 MOVE                             R4 R2
       37 CALL                             R3 1 0
       38 RETURN                           R0 0
       39 GETUPVAL                         R2 0
       40 GETTABLEKS                       R2 R2 K7 ["onValueChanged"]
       42 LOADN                            R3 0
       43 CALL                             R2 1 0
       44 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R2 K1 [{"valueText"}]
        1 GETTABLEKS                       R4 R1 K2 ["Value"]
        3 FASTCALL1                        TOSTRING R4 ; [+2]
        4 GETIMPORT                        R3 K4 [tostring]
        6 CALL                             R3 1 1
        7 SETTABLEKS                       R3 R2 K0 ["valueText"]
        9 SETTABLEKS                       R2 R0 K5 ["state"]
       11 GETTABLEKS                       R2 R1 K2 ["Value"]
       13 SETTABLEKS                       R2 R0 K6 ["previoustPropsValue"]
       15 NEWCLOSURE                       R2 P0
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R2 R0 K7 ["onValueChanged"]
       19 NEWCLOSURE                       R2 P1
       20 CAPTURE                          VAL R0
       21 SETTABLEKS                       R2 R0 K8 ["onTextChanged"]
       23 NEWCLOSURE                       R2 P2
       24 CAPTURE                          VAL R0
       25 SETTABLEKS                       R2 R0 K9 ["onTextSubmitted"]
       27 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Title"]
        6 GETTABLEKS                       R4 R1 K3 ["Value"]
        8 SETTABLEKS                       R4 R0 K4 ["previoustPropsValue"]
       10 GETTABLEKS                       R5 R1 K5 ["MaxValue"]
       12 GETTABLEKS                       R6 R1 K6 ["Height"]
       14 GETTABLEKS                       R7 R1 K7 ["UsePercentage"]
       16 GETTABLEKS                       R8 R1 K8 ["LayoutOrder"]
       18 GETTABLEKS                       R9 R1 K9 ["IsDisabled"]
       20 GETTABLEKS                       R10 R1 K10 ["ShowInputField"]
       22 GETTABLEKS                       R11 R1 K11 ["ShowBackground"]
       24 GETUPVAL                         R12 0
       25 GETTABLEKS                       R12 R12 K12 ["new"]
       27 CALL                             R12 0 1
       28 GETTABLEKS                       R13 R1 K13 ["Stylizer"]
       30 GETTABLEKS                       R14 R1 K14 ["OnChangeBegan"]
       32 GETTABLEKS                       R15 R1 K15 ["SnapIncrement"]
       34 JUMPIF                           R15 ; [+2]
       35 GETTABLEKS                       R15 R13 K16 ["DefaultSnap"]
       37 GETTABLEKS                       R17 R0 K4 ["previoustPropsValue"]
       39 JUMPIFNOTEQ                      R17 R4 ; [+4]
       41 GETTABLEKS                       R16 R2 K17 ["value"]
       43 JUMPIF                           R16 ; [+1]
       44 MOVE                             R16 R4
       45 GETTABLEKS                       R17 R13 K16 ["DefaultSnap"]
       47 JUMPIFNOTEQ                      R15 R17 ; [+8]
       49 GETIMPORT                        R17 K20 [string.format]
       51 LOADK                            R18 K21 ["%d"]
       52 MOVE                             R19 R16
       53 CALL                             R17 2 1
       54 MOVE                             R16 R17
       55 JUMP                             ; [+9]
       56 GETIMPORT                        R17 K20 [string.format]
       58 LOADK                            R19 K22 ["%"]
       59 MOVE                             R20 R15
       60 LOADK                            R21 K23 ["f"]
       61 CONCAT                           R18 R19 R21
       62 MOVE                             R19 R16
       63 CALL                             R17 2 1
       64 MOVE                             R16 R17
       65 LOADB                            R17 0
       66 JUMPIFEQKNIL                     R3 ; [+5]
       68 JUMPIFNOTEQKS                    R3 K24 [""] ; [+2]
       70 LOADB                            R17 0 +1
       71 LOADB                            R17 1
       72 GETTABLEKS                       R18 R13 K25 ["InputWidth"]
       74 GETTABLEKS                       R19 R13 K26 ["InputHeight"]
       76 GETTABLEKS                       R22 R13 K27 ["PercentageLabelWidth"]
       78 GETTABLEKS                       R23 R13 K28 ["ValueTextBoxPadding"]
       80 ADD                              R21 R22 R23
       81 GETTABLEKS                       R22 R13 K25 ["InputWidth"]
       83 ADD                              R20 R21 R22
       84 JUMPIFNOT                        R11 ; [+2]
       85 LOADK                            R21 K29 ["RoundBox"]
       86 JUMP                             ; [+1]
       87 LOADNIL                          R21
       88 GETUPVAL                         R22 1
       89 GETTABLEKS                       R22 R22 K30 ["createElement"]
       91 GETUPVAL                         R23 2
       92 DUPTABLE                         R24 K38 [{"LayoutOrder", "Size", "AutomaticSize", "Layout", "HorizontalAlignment", "Spacing", "Style", "Padding"}]
       93 SETTABLEKS                       R8 R24 K8 ["LayoutOrder"]
       95 GETIMPORT                        R25 K41 [UDim2.fromOffset]
       97 LOADN                            R26 0
       98 MOVE                             R27 R6
       99 CALL                             R25 2 1
      100 SETTABLEKS                       R25 R24 K31 ["Size"]
      102 GETIMPORT                        R25 K44 [Enum.AutomaticSize.X]
      104 SETTABLEKS                       R25 R24 K32 ["AutomaticSize"]
      106 GETIMPORT                        R25 K47 [Enum.FillDirection.Horizontal]
      108 SETTABLEKS                       R25 R24 K33 ["Layout"]
      110 GETIMPORT                        R25 K49 [Enum.HorizontalAlignment.Left]
      112 SETTABLEKS                       R25 R24 K34 ["HorizontalAlignment"]
      114 GETTABLEKS                       R25 R13 K50 ["SliderContainerPadding"]
      116 SETTABLEKS                       R25 R24 K35 ["Spacing"]
      118 SETTABLEKS                       R21 R24 K36 ["Style"]
      120 DUPTABLE                         R25 K52 [{"Left", "Right"}]
      121 GETTABLEKS                       R26 R13 K50 ["SliderContainerPadding"]
      123 SETTABLEKS                       R26 R25 K48 ["Left"]
      125 GETTABLEKS                       R26 R13 K50 ["SliderContainerPadding"]
      127 SETTABLEKS                       R26 R25 K51 ["Right"]
      129 SETTABLEKS                       R25 R24 K37 ["Padding"]
      131 DUPTABLE                         R25 K55 [{"Label", "SliderContainer"}]
      132 MOVE                             R26 R17
      133 JUMPIFNOT                        R26 ; [+25]
      134 GETUPVAL                         R26 1
      135 GETTABLEKS                       R26 R26 K30 ["createElement"]
      137 GETUPVAL                         R27 3
      138 DUPTABLE                         R28 K58 [{"Text", "StyleModifier", "AutomaticSize", "LayoutOrder"}]
      139 SETTABLEKS                       R3 R28 K56 ["Text"]
      141 JUMPIFNOT                        R9 ; [+4]
      142 GETUPVAL                         R29 4
      143 GETTABLEKS                       R29 R29 K59 ["Disabled"]
      145 JUMPIF                           R29 ; [+1]
      146 LOADNIL                          R29
      147 SETTABLEKS                       R29 R28 K57 ["StyleModifier"]
      149 GETIMPORT                        R29 K61 [Enum.AutomaticSize.XY]
      151 SETTABLEKS                       R29 R28 K32 ["AutomaticSize"]
      153 NAMECALL                         R29 R12 K62 ["getNextOrder"]
      155 CALL                             R29 1 1
      156 SETTABLEKS                       R29 R28 K8 ["LayoutOrder"]
      158 CALL                             R26 2 1
      159 SETTABLEKS                       R26 R25 K53 ["Label"]
      161 GETUPVAL                         R26 1
      162 GETTABLEKS                       R26 R26 K30 ["createElement"]
      164 GETUPVAL                         R27 2
      165 DUPTABLE                         R28 K63 [{"Size", "AutomaticSize", "LayoutOrder", "Layout", "HorizontalAlignment", "Spacing"}]
      166 GETIMPORT                        R29 K41 [UDim2.fromOffset]
      168 LOADN                            R30 0
      169 MOVE                             R31 R6
      170 CALL                             R29 2 1
      171 SETTABLEKS                       R29 R28 K31 ["Size"]
      173 GETIMPORT                        R29 K44 [Enum.AutomaticSize.X]
      175 SETTABLEKS                       R29 R28 K32 ["AutomaticSize"]
      177 NAMECALL                         R29 R12 K62 ["getNextOrder"]
      179 CALL                             R29 1 1
      180 SETTABLEKS                       R29 R28 K8 ["LayoutOrder"]
      182 GETIMPORT                        R29 K47 [Enum.FillDirection.Horizontal]
      184 SETTABLEKS                       R29 R28 K33 ["Layout"]
      186 GETIMPORT                        R29 K64 [Enum.HorizontalAlignment.Right]
      188 SETTABLEKS                       R29 R28 K34 ["HorizontalAlignment"]
      190 GETTABLEKS                       R29 R13 K50 ["SliderContainerPadding"]
      192 SETTABLEKS                       R29 R28 K35 ["Spacing"]
      194 DUPTABLE                         R29 K67 [{"ValueSlider", "ValueTextBoxFrame"}]
      195 GETUPVAL                         R30 1
      196 GETTABLEKS                       R30 R30 K30 ["createElement"]
      198 GETUPVAL                         R31 5
      199 DUPTABLE                         R32 K72 [{["Disabled"], ["Min"] = 0, ["Max"], ["Value"], ["SnapIncrement"], ["Size"], ["LayoutOrder"], ["OnValueChanged"], ["OnChangeBegan"]}]
      200 SETTABLEKS                       R9 R32 K59 ["Disabled"]
      202 SETTABLEKS                       R5 R32 K70 ["Max"]
      204 SETTABLEKS                       R4 R32 K3 ["Value"]
      206 SETTABLEKS                       R15 R32 K15 ["SnapIncrement"]
      208 GETIMPORT                        R33 K41 [UDim2.fromOffset]
      210 GETTABLEKS                       R34 R13 K73 ["SliderWidth"]
      212 MOVE                             R35 R6
      213 CALL                             R33 2 1
      214 SETTABLEKS                       R33 R32 K31 ["Size"]
      216 NAMECALL                         R33 R12 K62 ["getNextOrder"]
      218 CALL                             R33 1 1
      219 SETTABLEKS                       R33 R32 K8 ["LayoutOrder"]
      221 GETTABLEKS                       R33 R0 K74 ["onValueChanged"]
      223 SETTABLEKS                       R33 R32 K71 ["OnValueChanged"]
      225 SETTABLEKS                       R14 R32 K14 ["OnChangeBegan"]
      227 CALL                             R30 2 1
      228 SETTABLEKS                       R30 R29 K65 ["ValueSlider"]
      230 MOVE                             R30 R10
      231 JUMPIFNOT                        R30 ; [+111]
      232 GETUPVAL                         R30 1
      233 GETTABLEKS                       R30 R30 K30 ["createElement"]
      235 GETUPVAL                         R31 2
      236 DUPTABLE                         R32 K76 [{"LayoutOrder", "Size", "BackgroundColor3", "Layout", "HorizontalAlignment", "Spacing"}]
      237 NAMECALL                         R33 R12 K62 ["getNextOrder"]
      239 CALL                             R33 1 1
      240 SETTABLEKS                       R33 R32 K8 ["LayoutOrder"]
      242 GETIMPORT                        R33 K77 [UDim2.new]
      244 LOADN                            R34 0
      245 MOVE                             R35 R20
      246 LOADN                            R36 1
      247 LOADN                            R37 0
      248 CALL                             R33 4 1
      249 SETTABLEKS                       R33 R32 K31 ["Size"]
      251 GETTABLEKS                       R33 R13 K78 ["BackgroundColor"]
      253 SETTABLEKS                       R33 R32 K75 ["BackgroundColor3"]
      255 GETIMPORT                        R33 K47 [Enum.FillDirection.Horizontal]
      257 SETTABLEKS                       R33 R32 K33 ["Layout"]
      259 GETIMPORT                        R33 K64 [Enum.HorizontalAlignment.Right]
      261 SETTABLEKS                       R33 R32 K34 ["HorizontalAlignment"]
      263 GETTABLEKS                       R33 R13 K28 ["ValueTextBoxPadding"]
      265 SETTABLEKS                       R33 R32 K35 ["Spacing"]
      267 DUPTABLE                         R33 K81 [{"ValueTextBox", "PercentageLabel"}]
      268 GETUPVAL                         R34 1
      269 GETTABLEKS                       R34 R34 K30 ["createElement"]
      271 GETUPVAL                         R35 6
      272 DUPTABLE                         R36 K86 [{["Enabled"], ["LayoutOrder"], ["Text"], ["Size"], ["OnTextChanged"], ["OnFocusLost"], ["Style"] = "FilledRoundedBorder", ["StyleModifier"]}]
      273 NOT                              R37 R9
      274 SETTABLEKS                       R37 R36 K82 ["Enabled"]
      276 NAMECALL                         R37 R12 K62 ["getNextOrder"]
      278 CALL                             R37 1 1
      279 SETTABLEKS                       R37 R36 K8 ["LayoutOrder"]
      281 SETTABLEKS                       R16 R36 K56 ["Text"]
      283 GETIMPORT                        R37 K41 [UDim2.fromOffset]
      285 MOVE                             R38 R18
      286 MOVE                             R39 R19
      287 CALL                             R37 2 1
      288 SETTABLEKS                       R37 R36 K31 ["Size"]
      290 GETTABLEKS                       R37 R0 K87 ["onTextChanged"]
      292 SETTABLEKS                       R37 R36 K83 ["OnTextChanged"]
      294 GETTABLEKS                       R37 R0 K88 ["onTextSubmitted"]
      296 SETTABLEKS                       R37 R36 K84 ["OnFocusLost"]
      298 JUMPIFNOT                        R9 ; [+4]
      299 GETUPVAL                         R37 4
      300 GETTABLEKS                       R37 R37 K59 ["Disabled"]
      302 JUMPIF                           R37 ; [+1]
      303 LOADNIL                          R37
      304 SETTABLEKS                       R37 R36 K57 ["StyleModifier"]
      306 CALL                             R34 2 1
      307 SETTABLEKS                       R34 R33 K79 ["ValueTextBox"]
      309 MOVE                             R34 R7
      310 JUMPIFNOT                        R34 ; [+29]
      311 GETUPVAL                         R34 1
      312 GETTABLEKS                       R34 R34 K30 ["createElement"]
      314 GETUPVAL                         R35 3
      315 DUPTABLE                         R36 K89 [{["Text"] = "%", ["StyleModifier"], ["Size"], ["LayoutOrder"]}]
      316 JUMPIFNOT                        R9 ; [+4]
      317 GETUPVAL                         R37 4
      318 GETTABLEKS                       R37 R37 K59 ["Disabled"]
      320 JUMPIF                           R37 ; [+1]
      321 LOADNIL                          R37
      322 SETTABLEKS                       R37 R36 K57 ["StyleModifier"]
      324 GETIMPORT                        R37 K77 [UDim2.new]
      326 LOADN                            R38 0
      327 GETTABLEKS                       R39 R13 K27 ["PercentageLabelWidth"]
      329 LOADN                            R40 1
      330 LOADN                            R41 0
      331 CALL                             R37 4 1
      332 SETTABLEKS                       R37 R36 K31 ["Size"]
      334 NAMECALL                         R37 R12 K62 ["getNextOrder"]
      336 CALL                             R37 1 1
      337 SETTABLEKS                       R37 R36 K8 ["LayoutOrder"]
      339 CALL                             R34 2 1
      340 SETTABLEKS                       R34 R33 K80 ["PercentageLabel"]
      342 CALL                             R30 3 1
      343 SETTABLEKS                       R30 R29 K66 ["ValueTextBoxFrame"]
      345 CALL                             R26 3 1
      346 SETTABLEKS                       R26 R25 K54 ["SliderContainer"]
      348 CALL                             R22 3 -1
      349 RETURN                           R22 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K1 [script]
        9 GETTABLEKS                       R1 R1 K2 ["Parent"]
       11 GETTABLEKS                       R1 R1 K2 ["Parent"]
       13 GETTABLEKS                       R1 R1 K2 ["Parent"]
       15 GETIMPORT                        R2 K4 [require]
       17 GETTABLEKS                       R3 R1 K5 ["Roact"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K4 [require]
       22 GETTABLEKS                       R4 R1 K6 ["Framework"]
       24 CALL                             R3 1 1
       25 GETTABLEKS                       R4 R3 K7 ["ContextServices"]
       27 GETTABLEKS                       R5 R4 K8 ["withContext"]
       29 GETTABLEKS                       R6 R3 K9 ["UI"]
       31 GETTABLEKS                       R7 R6 K10 ["Slider"]
       33 GETTABLEKS                       R8 R6 K11 ["DEPRECATED_TextInput"]
       35 GETTABLEKS                       R9 R6 K12 ["TextLabel"]
       37 GETTABLEKS                       R10 R6 K13 ["Pane"]
       39 GETTABLEKS                       R11 R3 K14 ["Util"]
       41 GETTABLEKS                       R12 R11 K15 ["LayoutOrderIterator"]
       43 GETTABLEKS                       R13 R11 K16 ["StyleModifier"]
       45 GETTABLEKS                       R14 R2 K17 ["PureComponent"]
       47 LOADK                            R16 K18 ["SliderSetting"]
       48 NAMECALL                         R14 R14 K19 ["extend"]
       50 CALL                             R14 2 1
       51 GETTABLEKS                       R15 R11 K20 ["Typecheck"]
       53 GETTABLEKS                       R16 R15 K21 ["wrap"]
       55 MOVE                             R17 R14
       56 GETIMPORT                        R18 K1 [script]
       58 CALL                             R16 2 0
       59 DUPTABLE                         R16 K26 [{["ShowInputField"] = True, ["ShowBackground"] = False}]
       60 SETTABLEKS                       R16 R14 K27 ["defaultProps"]
       62 DUPCLOSURE                       R16 K28 [PROTO_4]
       63 SETTABLEKS                       R16 R14 K29 ["init"]
       65 DUPCLOSURE                       R16 K30 [PROTO_5]
       66 CAPTURE                          VAL R12
       67 CAPTURE                          VAL R2
       68 CAPTURE                          VAL R10
       69 CAPTURE                          VAL R9
       70 CAPTURE                          VAL R13
       71 CAPTURE                          VAL R7
       72 CAPTURE                          VAL R8
       73 SETTABLEKS                       R16 R14 K31 ["render"]
       75 MOVE                             R16 R5
       76 DUPTABLE                         R17 K33 [{"Stylizer"}]
       77 GETTABLEKS                       R18 R4 K32 ["Stylizer"]
       79 SETTABLEKS                       R18 R17 K32 ["Stylizer"]
       81 CALL                             R16 1 1
       82 MOVE                             R17 R14
       83 CALL                             R16 1 1
       84 MOVE                             R14 R16
       85 RETURN                           R14 1
