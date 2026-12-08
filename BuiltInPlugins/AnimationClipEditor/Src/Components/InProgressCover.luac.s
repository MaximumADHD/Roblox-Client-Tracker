PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["OnCancel"]
        2 JUMPIF                           R2 ; [+2]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["createElement"]
        8 GETUPVAL                         R3 1
        9 DUPTABLE                         R4 K9 [{["Size"], ["LayoutOrder"] = 3, ["Style"] = "Round", ["Text"], ["OnClick"]}]
       10 GETIMPORT                        R5 K12 [UDim2.fromOffset]
       12 GETUPVAL                         R6 2
       13 GETTABLEKS                       R6 R6 K13 ["PROMPT_BUTTON_SIZE"]
       15 GETTABLEKS                       R6 R6 K14 ["X"]
       17 GETUPVAL                         R7 2
       18 GETTABLEKS                       R7 R7 K13 ["PROMPT_BUTTON_SIZE"]
       20 GETTABLEKS                       R7 R7 K15 ["Y"]
       22 CALL                             R5 2 1
       23 SETTABLEKS                       R5 R4 K2 ["Size"]
       25 LOADK                            R7 K16 ["Dialog"]
       26 LOADK                            R8 K17 ["Cancel"]
       27 NAMECALL                         R5 R1 K18 ["getText"]
       29 CALL                             R5 3 1
       30 SETTABLEKS                       R5 R4 K7 ["Text"]
       32 GETTABLEKS                       R5 R0 K0 ["OnCancel"]
       34 SETTABLEKS                       R5 R4 K8 ["OnClick"]
       36 CALL                             R2 2 -1
       37 RETURN                           R2 -1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R3 K2 ["Localization"]
        8 GETTABLEKS                       R4 R1 K3 ["Size"]
       10 JUMPIF                           R4 ; [+3]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K4 ["PROMPT_SIZE"]
       14 GETIMPORT                        R5 K7 [Vector2.new]
       16 LOADN                            R6 60
       17 LOADN                            R7 15
       18 CALL                             R5 2 1
       19 GETTABLEKS                       R6 R2 K8 ["startScreenTheme"]
       21 GETTABLEKS                       R6 R6 K9 ["textSize"]
       23 GETTABLEKS                       R7 R1 K10 ["Text"]
       25 JUMPIF                           R7 ; [+5]
       26 LOADK                            R9 K11 ["Toast"]
       27 LOADK                            R10 K12 ["ImportingAnimation"]
       28 NAMECALL                         R7 R3 K13 ["getText"]
       30 CALL                             R7 3 1
       31 GETTABLEKS                       R9 R2 K8 ["startScreenTheme"]
       33 GETTABLEKS                       R9 R9 K9 ["textSize"]
       35 ADDK                             R8 R9 K14 [4]
       36 GETUPVAL                         R9 1
       37 GETTABLEKS                       R9 R9 K15 ["createElement"]
       39 GETUPVAL                         R10 2
       40 NEWTABLE                         R11 0 0
       42 DUPTABLE                         R12 K17 [{"Background"}]
       43 GETUPVAL                         R13 1
       44 GETTABLEKS                       R13 R13 K15 ["createElement"]
       46 LOADK                            R14 K18 ["Frame"]
       47 DUPTABLE                         R15 K24 [{["Size"], ["BackgroundTransparency"] = 0.35, ["BorderSizePixel"] = 0, ["BackgroundColor3"]}]
       48 GETIMPORT                        R16 K27 [UDim2.fromScale]
       50 LOADN                            R17 1
       51 LOADN                            R18 1
       52 CALL                             R16 2 1
       53 SETTABLEKS                       R16 R15 K3 ["Size"]
       55 GETIMPORT                        R16 K29 [Color3.new]
       57 CALL                             R16 0 1
       58 SETTABLEKS                       R16 R15 K23 ["BackgroundColor3"]
       60 DUPTABLE                         R16 K31 [{"CenterFrame"}]
       61 GETUPVAL                         R17 1
       62 GETTABLEKS                       R17 R17 K15 ["createElement"]
       64 LOADK                            R18 K32 ["ImageButton"]
       65 DUPTABLE                         R19 K39 [{["Size"], ["Position"], ["AnchorPoint"], ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["AutoButtonColor"] = False, ["ImageTransparency"] = 1}]
       66 SETTABLEKS                       R4 R19 K3 ["Size"]
       68 GETIMPORT                        R20 K27 [UDim2.fromScale]
       70 LOADK                            R21 K40 [0.5]
       71 LOADK                            R22 K40 [0.5]
       72 CALL                             R20 2 1
       73 SETTABLEKS                       R20 R19 K33 ["Position"]
       75 GETIMPORT                        R20 K7 [Vector2.new]
       77 LOADK                            R21 K40 [0.5]
       78 LOADK                            R22 K40 [0.5]
       79 CALL                             R20 2 1
       80 SETTABLEKS                       R20 R19 K34 ["AnchorPoint"]
       82 GETTABLEKS                       R20 R2 K41 ["backgroundColor"]
       84 SETTABLEKS                       R20 R19 K23 ["BackgroundColor3"]
       86 DUPTABLE                         R20 K44 [{"Padding", "Container"}]
       87 GETUPVAL                         R21 1
       88 GETTABLEKS                       R21 R21 K15 ["createElement"]
       90 LOADK                            R22 K45 ["UIPadding"]
       91 DUPTABLE                         R23 K50 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
       92 GETIMPORT                        R24 K52 [UDim.new]
       94 LOADN                            R25 0
       95 GETUPVAL                         R26 0
       96 GETTABLEKS                       R26 R26 K53 ["PROMPT_VERTICAL_PADDING"]
       98 CALL                             R24 2 1
       99 SETTABLEKS                       R24 R23 K46 ["PaddingTop"]
      101 GETIMPORT                        R24 K52 [UDim.new]
      103 LOADN                            R25 0
      104 GETUPVAL                         R26 0
      105 GETTABLEKS                       R26 R26 K53 ["PROMPT_VERTICAL_PADDING"]
      107 CALL                             R24 2 1
      108 SETTABLEKS                       R24 R23 K47 ["PaddingBottom"]
      110 GETIMPORT                        R24 K52 [UDim.new]
      112 LOADN                            R25 0
      113 GETUPVAL                         R26 0
      114 GETTABLEKS                       R26 R26 K54 ["PROMPT_HORIZONTAL_PADDING"]
      116 CALL                             R24 2 1
      117 SETTABLEKS                       R24 R23 K48 ["PaddingLeft"]
      119 GETIMPORT                        R24 K52 [UDim.new]
      121 LOADN                            R25 0
      122 GETUPVAL                         R26 0
      123 GETTABLEKS                       R26 R26 K54 ["PROMPT_HORIZONTAL_PADDING"]
      125 CALL                             R24 2 1
      126 SETTABLEKS                       R24 R23 K49 ["PaddingRight"]
      128 CALL                             R21 2 1
      129 SETTABLEKS                       R21 R20 K42 ["Padding"]
      131 GETUPVAL                         R21 1
      132 GETTABLEKS                       R21 R21 K15 ["createElement"]
      134 LOADK                            R22 K18 ["Frame"]
      135 DUPTABLE                         R23 K55 [{["Size"], ["BackgroundTransparency"] = 1}]
      136 GETIMPORT                        R24 K27 [UDim2.fromScale]
      138 LOADN                            R25 1
      139 LOADN                            R26 1
      140 CALL                             R24 2 1
      141 SETTABLEKS                       R24 R23 K3 ["Size"]
      143 DUPTABLE                         R24 K59 [{"Layout", "LoadingIndicator", "Text", "CancelButton"}]
      144 GETUPVAL                         R25 1
      145 GETTABLEKS                       R25 R25 K15 ["createElement"]
      147 LOADK                            R26 K60 ["UIListLayout"]
      148 DUPTABLE                         R27 K65 [{"SortOrder", "FillDirection", "HorizontalAlignment", "VerticalAlignment", "Padding"}]
      149 GETIMPORT                        R28 K68 [Enum.SortOrder.LayoutOrder]
      151 SETTABLEKS                       R28 R27 K61 ["SortOrder"]
      153 GETIMPORT                        R28 K70 [Enum.FillDirection.Vertical]
      155 SETTABLEKS                       R28 R27 K62 ["FillDirection"]
      157 GETIMPORT                        R28 K72 [Enum.HorizontalAlignment.Center]
      159 SETTABLEKS                       R28 R27 K63 ["HorizontalAlignment"]
      161 GETIMPORT                        R28 K73 [Enum.VerticalAlignment.Center]
      163 SETTABLEKS                       R28 R27 K64 ["VerticalAlignment"]
      165 GETIMPORT                        R28 K52 [UDim.new]
      167 LOADN                            R29 0
      168 GETUPVAL                         R31 0
      169 GETTABLEKS                       R31 R31 K53 ["PROMPT_VERTICAL_PADDING"]
      171 DIVK                             R30 R31 K74 [2]
      172 CALL                             R28 2 1
      173 SETTABLEKS                       R28 R27 K42 ["Padding"]
      175 CALL                             R25 2 1
      176 SETTABLEKS                       R25 R24 K56 ["Layout"]
      178 GETUPVAL                         R25 1
      179 GETTABLEKS                       R25 R25 K15 ["createElement"]
      181 GETUPVAL                         R26 3
      182 DUPTABLE                         R27 K75 [{["Size"], ["LayoutOrder"] = 1}]
      183 GETIMPORT                        R28 K77 [UDim2.fromOffset]
      185 GETTABLEKS                       R29 R5 K78 ["X"]
      187 GETTABLEKS                       R30 R5 K79 ["Y"]
      189 CALL                             R28 2 1
      190 SETTABLEKS                       R28 R27 K3 ["Size"]
      192 CALL                             R25 2 1
      193 SETTABLEKS                       R25 R24 K57 ["LoadingIndicator"]
      195 GETUPVAL                         R25 1
      196 GETTABLEKS                       R25 R25 K15 ["createElement"]
      198 LOADK                            R26 K80 ["TextLabel"]
      199 DUPTABLE                         R27 K87 [{["Size"], ["Text"], ["Font"], ["TextSize"], ["TextColor3"], ["TextTruncate"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextYAlignment"], ["LayoutOrder"] = 2}]
      200 GETIMPORT                        R28 K88 [UDim2.new]
      202 LOADN                            R29 1
      203 LOADN                            R30 0
      204 LOADN                            R31 0
      205 MOVE                             R32 R8
      206 CALL                             R28 4 1
      207 SETTABLEKS                       R28 R27 K3 ["Size"]
      209 SETTABLEKS                       R7 R27 K10 ["Text"]
      211 GETTABLEKS                       R28 R2 K89 ["font"]
      213 SETTABLEKS                       R28 R27 K81 ["Font"]
      215 SETTABLEKS                       R6 R27 K82 ["TextSize"]
      217 GETTABLEKS                       R28 R2 K8 ["startScreenTheme"]
      219 GETTABLEKS                       R28 R28 K90 ["darkTextColor"]
      221 SETTABLEKS                       R28 R27 K83 ["TextColor3"]
      223 GETIMPORT                        R28 K92 [Enum.TextTruncate.AtEnd]
      225 SETTABLEKS                       R28 R27 K84 ["TextTruncate"]
      227 GETIMPORT                        R28 K93 [Enum.TextXAlignment.Center]
      229 SETTABLEKS                       R28 R27 K85 ["TextXAlignment"]
      231 GETIMPORT                        R28 K94 [Enum.TextYAlignment.Center]
      233 SETTABLEKS                       R28 R27 K86 ["TextYAlignment"]
      235 CALL                             R25 2 1
      236 SETTABLEKS                       R25 R24 K10 ["Text"]
      238 GETUPVAL                         R25 4
      239 MOVE                             R26 R1
      240 MOVE                             R27 R3
      241 CALL                             R25 2 1
      242 SETTABLEKS                       R25 R24 K58 ["CancelButton"]
      244 CALL                             R21 3 1
      245 SETTABLEKS                       R21 R20 K43 ["Container"]
      247 CALL                             R17 3 1
      248 SETTABLEKS                       R17 R16 K30 ["CenterFrame"]
      250 CALL                             R13 3 1
      251 SETTABLEKS                       R13 R12 K16 ["Background"]
      253 CALL                             R9 3 -1
      254 RETURN                           R9 -1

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
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R4 R3 K10 ["withContext"]
       25 GETTABLEKS                       R5 R2 K11 ["UI"]
       27 GETTABLEKS                       R5 R5 K12 ["CaptureFocus"]
       29 GETIMPORT                        R6 K5 [require]
       31 GETTABLEKS                       R7 R0 K13 ["Src"]
       33 GETTABLEKS                       R7 R7 K14 ["Util"]
       35 GETTABLEKS                       R7 R7 K15 ["Constants"]
       37 CALL                             R6 1 1
       38 GETTABLEKS                       R7 R2 K11 ["UI"]
       40 GETTABLEKS                       R8 R7 K16 ["Button"]
       42 GETTABLEKS                       R9 R7 K17 ["LoadingIndicator"]
       44 GETTABLEKS                       R10 R1 K18 ["PureComponent"]
       46 LOADK                            R12 K19 ["InProgressCover"]
       47 NAMECALL                         R10 R10 K20 ["extend"]
       49 CALL                             R10 2 1
       50 DUPCLOSURE                       R11 K21 [PROTO_0]
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R8
       53 CAPTURE                          VAL R6
       54 SETTABLEKS                       R11 R10 K22 ["renderCancelButton"]
       56 DUPCLOSURE                       R12 K23 [PROTO_1]
       57 CAPTURE                          VAL R6
       58 CAPTURE                          VAL R1
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R9
       61 CAPTURE                          VAL R11
       62 SETTABLEKS                       R12 R10 K24 ["render"]
       64 MOVE                             R12 R4
       65 DUPTABLE                         R13 K27 [{"Stylizer", "Localization"}]
       66 GETTABLEKS                       R14 R3 K25 ["Stylizer"]
       68 SETTABLEKS                       R14 R13 K25 ["Stylizer"]
       70 GETTABLEKS                       R14 R3 K26 ["Localization"]
       72 SETTABLEKS                       R14 R13 K26 ["Localization"]
       74 CALL                             R12 1 1
       75 MOVE                             R13 R10
       76 CALL                             R12 1 1
       77 MOVE                             R10 R12
       78 RETURN                           R10 1
