PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Disabled"]
        5 JUMPIFNOT                        R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K0 ["props"]
       10 GETTABLEKS                       R0 R0 K2 ["onClick"]
       12 JUMPIFNOT                        R0 ; [+6]
       13 GETUPVAL                         R0 0
       14 GETTABLEKS                       R0 R0 K0 ["props"]
       16 GETTABLEKS                       R0 R0 K2 ["onClick"]
       18 CALL                             R0 0 0
       19 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Disabled"]
        5 JUMPIFNOT                        R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 0
        8 DUPTABLE                         R2 K4 [{["hovered"] = True}]
        9 NAMECALL                         R0 R0 K5 ["setState"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Disabled"]
        5 JUMPIFNOT                        R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 0
        8 DUPTABLE                         R2 K4 [{["hovered"] = False}]
        9 NAMECALL                         R0 R0 K5 ["setState"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K4 ["onClick"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K5 ["mouseEnter"]
       11 NEWCLOSURE                       R1 P2
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R1 R0 K6 ["mouseLeave"]
       15 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R3 K3 ["Text"]
        8 ORK                              R2 R3 K2 [""]
        9 GETTABLEKS                       R3 R0 K0 ["props"]
       11 GETTABLEKS                       R3 R3 K4 ["Image"]
       13 GETTABLEKS                       R5 R0 K0 ["props"]
       15 GETTABLEKS                       R5 R5 K6 ["LayoutOrder"]
       17 ORK                              R4 R5 K5 [0]
       18 GETTABLEKS                       R6 R0 K0 ["props"]
       20 GETTABLEKS                       R6 R6 K8 ["Selected"]
       22 ORK                              R5 R6 K7 [False]
       23 GETTABLEKS                       R6 R0 K9 ["state"]
       25 GETTABLEKS                       R6 R6 K10 ["hovered"]
       27 GETTABLEKS                       R7 R1 K11 ["tabSet"]
       29 GETTABLEKS                       R8 R0 K0 ["props"]
       31 GETTABLEKS                       R8 R8 K12 ["TabWidth"]
       33 GETTABLEKS                       R9 R0 K0 ["props"]
       35 GETTABLEKS                       R9 R9 K13 ["DisplayText"]
       37 GETTABLEKS                       R10 R0 K0 ["props"]
       39 GETTABLEKS                       R10 R10 K14 ["Disabled"]
       41 GETUPVAL                         R11 0
       42 MOVE                             R12 R2
       43 LOADNIL                          R13
       44 GETUPVAL                         R14 1
       45 GETTABLEKS                       R14 R14 K15 ["FONT_BOLD"]
       47 GETIMPORT                        R15 K18 [Vector2.new]
       49 LOADN                            R16 0
       50 LOADN                            R17 0
       51 CALL                             R15 2 -1
       52 CALL                             R11 -1 1
       53 GETTABLEKS                       R11 R11 K19 ["X"]
       55 JUMPIFNOT                        R10 ; [+3]
       56 GETTABLEKS                       R12 R7 K20 ["disabledColor"]
       58 JUMP                             ; [+7]
       59 JUMPIF                           R5 ; [+1]
       60 JUMPIFNOT                        R6 ; [+3]
       61 GETTABLEKS                       R12 R7 K21 ["selectedColor"]
       63 JUMP                             ; [+2]
       64 GETTABLEKS                       R12 R7 K22 ["contentColor"]
       66 JUMPIF                           R9 ; [+16]
       67 GETUPVAL                         R13 2
       68 GETTABLEKS                       R13 R13 K23 ["createElement"]
       70 GETUPVAL                         R14 3
       71 DUPTABLE                         R15 K25 [{"AnchorPoint", "Text"}]
       72 GETIMPORT                        R16 K28 [UDim2.fromOffset]
       74 LOADN                            R17 0
       75 LOADN                            R18 50
       76 CALL                             R16 2 1
       77 SETTABLEKS                       R16 R15 K24 ["AnchorPoint"]
       79 SETTABLEKS                       R2 R15 K3 ["Text"]
       81 CALL                             R13 2 1
       82 JUMPIF                           R13 ; [+1]
       83 LOADNIL                          R13
       84 GETUPVAL                         R14 2
       85 GETTABLEKS                       R14 R14 K23 ["createElement"]
       87 LOADK                            R15 K29 ["ImageButton"]
       88 NEWTABLE                         R16 16 0
       90 SETTABLEKS                       R4 R16 K6 ["LayoutOrder"]
       92 GETIMPORT                        R17 K30 [UDim2.new]
       94 LOADN                            R18 0
       95 MOVE                             R19 R8
       96 LOADN                            R20 1
       97 LOADN                            R21 0
       98 CALL                             R17 4 1
       99 SETTABLEKS                       R17 R16 K31 ["Size"]
      101 JUMPIFNOT                        R5 ; [+2]
      102 LOADN                            R17 2
      103 JUMP                             ; [+1]
      104 LOADN                            R17 0
      105 SETTABLEKS                       R17 R16 K32 ["BorderSizePixel"]
      107 GETTABLEKS                       R17 R7 K33 ["borderColor"]
      109 SETTABLEKS                       R17 R16 K34 ["BorderColor3"]
      111 JUMPIFNOT                        R5 ; [+2]
      112 LOADN                            R17 2
      113 JUMP                             ; [+1]
      114 LOADN                            R17 0
      115 SETTABLEKS                       R17 R16 K35 ["ZIndex"]
      117 GETTABLEKS                       R17 R7 K36 ["tabBackground"]
      119 SETTABLEKS                       R17 R16 K37 ["BackgroundColor3"]
      121 LOADB                            R17 0
      122 SETTABLEKS                       R17 R16 K38 ["AutoButtonColor"]
      124 GETUPVAL                         R17 2
      125 GETTABLEKS                       R17 R17 K39 ["Event"]
      127 GETTABLEKS                       R17 R17 K40 ["MouseEnter"]
      129 GETTABLEKS                       R18 R0 K41 ["mouseEnter"]
      131 SETTABLE                         R18 R16 R17
      132 GETUPVAL                         R17 2
      133 GETTABLEKS                       R17 R17 K39 ["Event"]
      135 GETTABLEKS                       R17 R17 K42 ["MouseLeave"]
      137 GETTABLEKS                       R18 R0 K43 ["mouseLeave"]
      139 SETTABLE                         R18 R16 R17
      140 GETUPVAL                         R17 2
      141 GETTABLEKS                       R17 R17 K39 ["Event"]
      143 GETTABLEKS                       R17 R17 K44 ["Activated"]
      145 GETTABLEKS                       R18 R0 K45 ["onClick"]
      147 SETTABLE                         R18 R16 R17
      148 DUPTABLE                         R17 K50 [{"Tooltip", "UpperBorder", "LowerBorder", "Content"}]
      149 SETTABLEKS                       R13 R17 K46 ["Tooltip"]
      151 MOVE                             R18 R5
      152 JUMPIFNOT                        R18 ; [+19]
      153 GETUPVAL                         R18 2
      154 GETTABLEKS                       R18 R18 K23 ["createElement"]
      156 LOADK                            R19 K51 ["Frame"]
      157 DUPTABLE                         R20 K52 [{["Size"], ["BorderSizePixel"] = 0, ["BackgroundColor3"]}]
      158 GETIMPORT                        R21 K30 [UDim2.new]
      160 LOADN                            R22 1
      161 LOADN                            R23 0
      162 LOADN                            R24 0
      163 LOADN                            R25 2
      164 CALL                             R21 4 1
      165 SETTABLEKS                       R21 R20 K31 ["Size"]
      167 GETTABLEKS                       R21 R7 K53 ["topBorderColor"]
      169 SETTABLEKS                       R21 R20 K37 ["BackgroundColor3"]
      171 CALL                             R18 2 1
      172 SETTABLEKS                       R18 R17 K47 ["UpperBorder"]
      174 NOT                              R18 R5
      175 JUMPIFNOT                        R18 ; [+33]
      176 GETUPVAL                         R18 2
      177 GETTABLEKS                       R18 R18 K23 ["createElement"]
      179 LOADK                            R19 K51 ["Frame"]
      180 DUPTABLE                         R20 K55 [{["Size"], ["AnchorPoint"], ["Position"], ["BorderSizePixel"] = 0, ["BackgroundColor3"]}]
      181 GETIMPORT                        R21 K30 [UDim2.new]
      183 LOADN                            R22 1
      184 LOADN                            R23 0
      185 LOADN                            R24 0
      186 LOADN                            R25 2
      187 CALL                             R21 4 1
      188 SETTABLEKS                       R21 R20 K31 ["Size"]
      190 GETIMPORT                        R21 K18 [Vector2.new]
      192 LOADN                            R22 0
      193 LOADN                            R23 1
      194 CALL                             R21 2 1
      195 SETTABLEKS                       R21 R20 K24 ["AnchorPoint"]
      197 GETIMPORT                        R21 K57 [UDim2.fromScale]
      199 LOADN                            R22 0
      200 LOADN                            R23 1
      201 CALL                             R21 2 1
      202 SETTABLEKS                       R21 R20 K54 ["Position"]
      204 GETTABLEKS                       R21 R7 K33 ["borderColor"]
      206 SETTABLEKS                       R21 R20 K37 ["BackgroundColor3"]
      208 CALL                             R18 2 1
      209 SETTABLEKS                       R18 R17 K48 ["LowerBorder"]
      211 GETUPVAL                         R18 2
      212 GETTABLEKS                       R18 R18 K23 ["createElement"]
      214 LOADK                            R19 K51 ["Frame"]
      215 DUPTABLE                         R20 K60 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      216 GETIMPORT                        R21 K30 [UDim2.new]
      218 LOADN                            R22 1
      219 GETUPVAL                         R25 1
      220 GETTABLEKS                       R25 R25 K62 ["TAB_OUTER_PADDING"]
      222 MULK                             R24 R25 K61 [2]
      223 MINUS                            R23 R24
      224 LOADN                            R24 1
      225 LOADN                            R25 0
      226 CALL                             R21 4 1
      227 SETTABLEKS                       R21 R20 K31 ["Size"]
      229 GETIMPORT                        R21 K28 [UDim2.fromOffset]
      231 GETUPVAL                         R22 1
      232 GETTABLEKS                       R22 R22 K62 ["TAB_OUTER_PADDING"]
      234 LOADN                            R23 0
      235 CALL                             R21 2 1
      236 SETTABLEKS                       R21 R20 K54 ["Position"]
      238 DUPTABLE                         R21 K65 [{"Layout", "Icon", "Text"}]
      239 GETUPVAL                         R22 2
      240 GETTABLEKS                       R22 R22 K23 ["createElement"]
      242 LOADK                            R23 K66 ["UIListLayout"]
      243 DUPTABLE                         R24 K72 [{"SortOrder", "FillDirection", "HorizontalAlignment", "VerticalAlignment", "Padding"}]
      244 GETIMPORT                        R25 K74 [Enum.SortOrder.LayoutOrder]
      246 SETTABLEKS                       R25 R24 K67 ["SortOrder"]
      248 GETIMPORT                        R25 K76 [Enum.FillDirection.Horizontal]
      250 SETTABLEKS                       R25 R24 K68 ["FillDirection"]
      252 GETIMPORT                        R25 K78 [Enum.HorizontalAlignment.Center]
      254 SETTABLEKS                       R25 R24 K69 ["HorizontalAlignment"]
      256 GETIMPORT                        R25 K79 [Enum.VerticalAlignment.Center]
      258 SETTABLEKS                       R25 R24 K70 ["VerticalAlignment"]
      260 GETIMPORT                        R25 K81 [UDim.new]
      262 LOADN                            R26 0
      263 GETUPVAL                         R27 1
      264 GETTABLEKS                       R27 R27 K82 ["TAB_INNER_PADDING"]
      266 CALL                             R25 2 1
      267 SETTABLEKS                       R25 R24 K71 ["Padding"]
      269 CALL                             R22 2 1
      270 SETTABLEKS                       R22 R21 K63 ["Layout"]
      272 GETUPVAL                         R22 2
      273 GETTABLEKS                       R22 R22 K23 ["createElement"]
      275 LOADK                            R23 K83 ["ImageLabel"]
      276 DUPTABLE                         R24 K85 [{["LayoutOrder"] = 1, ["Size"], ["BackgroundTransparency"] = 1, ["ImageColor3"], ["Image"]}]
      277 GETIMPORT                        R25 K28 [UDim2.fromOffset]
      279 GETUPVAL                         R26 1
      280 GETTABLEKS                       R26 R26 K86 ["TAB_ICON_SIZE"]
      282 GETUPVAL                         R27 1
      283 GETTABLEKS                       R27 R27 K86 ["TAB_ICON_SIZE"]
      285 CALL                             R25 2 1
      286 SETTABLEKS                       R25 R24 K31 ["Size"]
      288 SETTABLEKS                       R12 R24 K84 ["ImageColor3"]
      290 SETTABLEKS                       R3 R24 K4 ["Image"]
      292 CALL                             R22 2 1
      293 SETTABLEKS                       R22 R21 K64 ["Icon"]
      295 MOVE                             R22 R9
      296 JUMPIFNOT                        R22 ; [+38]
      297 GETUPVAL                         R22 2
      298 GETTABLEKS                       R22 R22 K23 ["createElement"]
      300 LOADK                            R23 K87 ["TextLabel"]
      301 DUPTABLE                         R24 K94 [{["LayoutOrder"] = 2, ["Text"], ["Font"], ["TextSize"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["Size"], ["TextXAlignment"], ["ClipsDescendants"] = True}]
      302 SETTABLEKS                       R2 R24 K3 ["Text"]
      304 JUMPIFNOT                        R5 ; [+4]
      305 GETUPVAL                         R25 1
      306 GETTABLEKS                       R25 R25 K15 ["FONT_BOLD"]
      308 JUMPIF                           R25 ; [+3]
      309 GETUPVAL                         R25 1
      310 GETTABLEKS                       R25 R25 K95 ["FONT"]
      312 SETTABLEKS                       R25 R24 K88 ["Font"]
      314 GETUPVAL                         R25 1
      315 GETTABLEKS                       R25 R25 K96 ["FONT_SIZE_MEDIUM"]
      317 SETTABLEKS                       R25 R24 K89 ["TextSize"]
      319 SETTABLEKS                       R12 R24 K90 ["TextColor3"]
      321 GETIMPORT                        R25 K30 [UDim2.new]
      323 LOADN                            R26 0
      324 MOVE                             R27 R11
      325 LOADN                            R28 1
      326 LOADN                            R29 0
      327 CALL                             R25 4 1
      328 SETTABLEKS                       R25 R24 K31 ["Size"]
      330 GETIMPORT                        R25 K98 [Enum.TextXAlignment.Left]
      332 SETTABLEKS                       R25 R24 K91 ["TextXAlignment"]
      334 CALL                             R22 2 1
      335 SETTABLEKS                       R22 R21 K3 ["Text"]
      337 CALL                             R18 3 1
      338 SETTABLEKS                       R18 R17 K49 ["Content"]
      340 CALL                             R14 3 -1
      341 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["Roact"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["Framework"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K5 [require]
       23 GETTABLEKS                       R5 R0 K8 ["Src"]
       25 GETTABLEKS                       R5 R5 K9 ["Util"]
       27 GETTABLEKS                       R5 R5 K10 ["Constants"]
       29 CALL                             R4 1 1
       30 GETTABLEKS                       R5 R3 K11 ["UI"]
       32 GETTABLEKS                       R5 R5 K12 ["Tooltip"]
       34 GETTABLEKS                       R6 R3 K9 ["Util"]
       36 GETTABLEKS                       R6 R6 K13 ["GetTextSize"]
       38 GETTABLEKS                       R7 R3 K14 ["ContextServices"]
       40 GETTABLEKS                       R8 R7 K15 ["withContext"]
       42 GETTABLEKS                       R9 R2 K16 ["PureComponent"]
       44 LOADK                            R11 K17 ["Tab"]
       45 NAMECALL                         R9 R9 K18 ["extend"]
       47 CALL                             R9 2 1
       48 DUPCLOSURE                       R10 K19 [PROTO_3]
       49 SETTABLEKS                       R10 R9 K20 ["init"]
       51 DUPCLOSURE                       R10 K21 [PROTO_4]
       52 CAPTURE                          VAL R6
       53 CAPTURE                          VAL R4
       54 CAPTURE                          VAL R2
       55 CAPTURE                          VAL R5
       56 SETTABLEKS                       R10 R9 K22 ["render"]
       58 MOVE                             R10 R8
       59 DUPTABLE                         R11 K24 [{"Stylizer"}]
       60 GETTABLEKS                       R12 R7 K23 ["Stylizer"]
       62 SETTABLEKS                       R12 R11 K23 ["Stylizer"]
       64 CALL                             R10 1 1
       65 MOVE                             R11 R9
       66 CALL                             R10 1 1
       67 MOVE                             R9 R10
       68 RETURN                           R9 1
