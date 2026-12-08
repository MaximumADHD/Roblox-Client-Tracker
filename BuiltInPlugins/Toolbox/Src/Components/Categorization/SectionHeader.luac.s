PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createRef"]
        3 CALL                             R1 0 1
        4 SETTABLEKS                       R1 R0 K1 ["hostRef"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["createRef"]
        9 CALL                             R1 0 1
       10 SETTABLEKS                       R1 R0 K2 ["seeAllRef"]
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K0 ["createRef"]
       15 CALL                             R1 0 1
       16 SETTABLEKS                       R1 R0 K3 ["frameRef"]
       18 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["AbsoluteSize"]
        4 GETTABLEKS                       R3 R1 K2 ["IsResponsive"]
        6 GETTABLEKS                       R4 R1 K3 ["LayoutOrder"]
        8 GETTABLEKS                       R5 R1 K4 ["OnClickSeeAll"]
       10 GETTABLEKS                       R6 R1 K5 ["Position"]
       12 GETTABLEKS                       R7 R1 K6 ["Localization"]
       14 GETTABLEKS                       R8 R1 K7 ["SeeAllText"]
       16 JUMPIF                           R8 ; [+7]
       17 LOADK                            R11 K8 ["HomeView"]
       18 LOADK                            R12 K9 ["SeeAll"]
       19 NAMECALL                         R9 R7 K10 ["getText"]
       21 CALL                             R9 3 1
       22 LOADK                            R10 K11 [" >"]
       23 CONCAT                           R8 R9 R10
       24 GETTABLEKS                       R9 R1 K12 ["ShowSeeAllText"]
       26 GETTABLEKS                       R10 R1 K13 ["Stylizer"]
       28 GETTABLEKS                       R10 R10 K14 ["sectionHeader"]
       30 GETTABLEKS                       R11 R1 K15 ["Title"]
       32 GETTABLEKS                       R12 R1 K16 ["WrapperProps"]
       34 JUMPIFNOT                        R2 ; [+10]
       35 MOVE                             R13 R3
       36 JUMPIFNOT                        R13 ; [+9]
       37 GETTABLEKS                       R14 R2 K17 ["X"]
       39 LOADN                            R15 300
       40 JUMPIFLT                         R14 R15 ; [+2]
       42 LOADB                            R13 0 +1
       43 LOADB                            R13 1
       44 JUMP                             ; [+1]
       45 LOADNIL                          R13
       46 JUMPIFNOT                        R13 ; [+2]
       47 LOADN                            R14 0
       48 JUMP                             ; [+1]
       49 LOADN                            R14 1
       50 GETTABLEKS                       R16 R0 K18 ["seeAllRef"]
       52 GETTABLEKS                       R16 R16 K19 ["current"]
       54 JUMPIFNOT                        R16 ; [+29]
       55 GETTABLEKS                       R16 R0 K20 ["hostRef"]
       57 GETTABLEKS                       R16 R16 K19 ["current"]
       59 JUMPIFNOT                        R16 ; [+24]
       60 GETIMPORT                        R15 K23 [UDim2.new]
       62 LOADN                            R16 0
       63 GETTABLEKS                       R18 R0 K20 ["hostRef"]
       65 GETTABLEKS                       R18 R18 K19 ["current"]
       67 GETTABLEKS                       R18 R18 K1 ["AbsoluteSize"]
       69 GETTABLEKS                       R18 R18 K17 ["X"]
       71 GETTABLEKS                       R19 R0 K18 ["seeAllRef"]
       73 GETTABLEKS                       R19 R19 K19 ["current"]
       75 GETTABLEKS                       R19 R19 K1 ["AbsoluteSize"]
       77 GETTABLEKS                       R19 R19 K17 ["X"]
       79 SUB                              R17 R18 R19
       80 MOVE                             R18 R14
       81 LOADN                            R19 0
       82 CALL                             R15 4 1
       83 JUMP                             ; [+5]
       84 GETIMPORT                        R15 K25 [UDim2.fromScale]
       86 LOADK                            R16 K26 [0.6]
       87 MOVE                             R17 R14
       88 CALL                             R15 2 1
       89 GETUPVAL                         R16 0
       90 GETTABLEKS                       R16 R16 K22 ["new"]
       92 CALL                             R16 0 1
       93 DUPTABLE                         R17 K27 [{"Title", "SeeAll"}]
       94 GETUPVAL                         R18 1
       95 GETTABLEKS                       R18 R18 K28 ["createElement"]
       97 LOADK                            R19 K29 ["TextLabel"]
       98 NEWTABLE                         R20 16 0
      100 GETIMPORT                        R21 K33 [Enum.AutomaticSize.XY]
      102 SETTABLEKS                       R21 R20 K31 ["AutomaticSize"]
      104 LOADN                            R21 1
      105 SETTABLEKS                       R21 R20 K34 ["BackgroundTransparency"]
      107 GETTABLEKS                       R21 R10 K35 ["font"]
      109 SETTABLEKS                       R21 R20 K36 ["Font"]
      111 NAMECALL                         R21 R16 K37 ["getNextOrder"]
      113 CALL                             R21 1 1
      114 SETTABLEKS                       R21 R20 K3 ["LayoutOrder"]
      116 GETIMPORT                        R21 K23 [UDim2.new]
      118 LOADN                            R22 0
      119 LOADN                            R23 0
      120 LOADN                            R24 0
      121 LOADN                            R25 0
      122 CALL                             R21 4 1
      123 SETTABLEKS                       R21 R20 K5 ["Position"]
      125 SETTABLEKS                       R15 R20 K38 ["Size"]
      127 SETTABLEKS                       R11 R20 K39 ["Text"]
      129 GETTABLEKS                       R21 R10 K40 ["textColor"]
      131 SETTABLEKS                       R21 R20 K41 ["TextColor3"]
      133 GETTABLEKS                       R21 R10 K42 ["textSize"]
      135 SETTABLEKS                       R21 R20 K43 ["TextSize"]
      137 GETIMPORT                        R21 K46 [Enum.TextXAlignment.Left]
      139 SETTABLEKS                       R21 R20 K44 ["TextXAlignment"]
      141 GETUPVAL                         R21 1
      142 GETTABLEKS                       R21 R21 K47 ["Ref"]
      144 GETTABLEKS                       R22 R0 K20 ["hostRef"]
      146 SETTABLE                         R22 R20 R21
      147 CALL                             R18 2 1
      148 SETTABLEKS                       R18 R17 K15 ["Title"]
      150 MOVE                             R18 R9
      151 JUMPIFNOT                        R18 ; [+46]
      152 GETUPVAL                         R18 1
      153 GETTABLEKS                       R18 R18 K28 ["createElement"]
      155 LOADK                            R19 K48 ["Frame"]
      156 DUPTABLE                         R20 K51 [{["AnchorPoint"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Position"]}]
      157 GETIMPORT                        R21 K53 [Vector2.new]
      159 LOADN                            R22 1
      160 LOADN                            R23 0
      161 CALL                             R21 2 1
      162 SETTABLEKS                       R21 R20 K49 ["AnchorPoint"]
      164 GETIMPORT                        R21 K33 [Enum.AutomaticSize.XY]
      166 SETTABLEKS                       R21 R20 K31 ["AutomaticSize"]
      168 NAMECALL                         R21 R16 K37 ["getNextOrder"]
      170 CALL                             R21 1 1
      171 SETTABLEKS                       R21 R20 K3 ["LayoutOrder"]
      173 GETIMPORT                        R21 K25 [UDim2.fromScale]
      175 LOADN                            R22 1
      176 LOADN                            R23 0
      177 CALL                             R21 2 1
      178 SETTABLEKS                       R21 R20 K5 ["Position"]
      180 DUPTABLE                         R21 K55 [{"SeeAllButton"}]
      181 GETUPVAL                         R22 1
      182 GETTABLEKS                       R22 R22 K28 ["createElement"]
      184 GETUPVAL                         R23 2
      185 DUPTABLE                         R24 K59 [{["OnClick"], ["Style"] = "Unobtrusive", ["Text"], ["TextSize"]}]
      186 SETTABLEKS                       R5 R24 K56 ["OnClick"]
      188 SETTABLEKS                       R8 R24 K39 ["Text"]
      190 GETTABLEKS                       R25 R1 K60 ["SeeAllTextSize"]
      192 SETTABLEKS                       R25 R24 K43 ["TextSize"]
      194 CALL                             R22 2 1
      195 SETTABLEKS                       R22 R21 K54 ["SeeAllButton"]
      197 CALL                             R18 3 1
      198 SETTABLEKS                       R18 R17 K9 ["SeeAll"]
      200 GETUPVAL                         R18 1
      201 GETTABLEKS                       R18 R18 K28 ["createElement"]
      203 GETUPVAL                         R19 3
      204 GETUPVAL                         R20 4
      205 GETTABLEKS                       R20 R20 K61 ["join"]
      207 NEWTABLE                         R21 16 0
      209 GETIMPORT                        R22 K63 [Enum.AutomaticSize.Y]
      211 SETTABLEKS                       R22 R21 K31 ["AutomaticSize"]
      213 LOADN                            R22 1
      214 SETTABLEKS                       R22 R21 K34 ["BackgroundTransparency"]
      216 JUMPIFNOT                        R13 ; [+3]
      217 GETIMPORT                        R22 K65 [Enum.HorizontalAlignment.Left]
      219 JUMP                             ; [+1]
      220 LOADNIL                          R22
      221 SETTABLEKS                       R22 R21 K64 ["HorizontalAlignment"]
      223 JUMPIFNOT                        R13 ; [+3]
      224 GETIMPORT                        R22 K68 [Enum.FillDirection.Vertical]
      226 JUMP                             ; [+1]
      227 LOADNIL                          R22
      228 SETTABLEKS                       R22 R21 K69 ["Layout"]
      230 SETTABLEKS                       R4 R21 K3 ["LayoutOrder"]
      232 GETIMPORT                        R22 K25 [UDim2.fromScale]
      234 LOADN                            R23 1
      235 LOADN                            R24 0
      236 CALL                             R22 2 1
      237 SETTABLEKS                       R22 R21 K38 ["Size"]
      239 JUMPIFNOT                        R13 ; [+2]
      240 LOADN                            R22 5
      241 JUMP                             ; [+1]
      242 LOADN                            R22 0
      243 SETTABLEKS                       R22 R21 K70 ["Spacing"]
      245 SETTABLEKS                       R6 R21 K5 ["Position"]
      247 GETUPVAL                         R22 1
      248 GETTABLEKS                       R22 R22 K71 ["Change"]
      250 GETTABLEKS                       R22 R22 K1 ["AbsoluteSize"]
      252 GETTABLEKS                       R23 R0 K72 ["onAbsoluteSizeChange"]
      254 SETTABLE                         R23 R21 R22
      255 GETUPVAL                         R22 1
      256 GETTABLEKS                       R22 R22 K47 ["Ref"]
      258 GETTABLEKS                       R23 R0 K73 ["frameRef"]
      260 SETTABLE                         R23 R21 R22
      261 MOVE                             R22 R12
      262 CALL                             R20 2 1
      263 MOVE                             R21 R17
      264 CALL                             R18 3 -1
      265 RETURN                           R18 -1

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
       20 GETTABLEKS                       R4 R1 K7 ["Framework"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R3 K8 ["UI"]
       25 GETTABLEKS                       R4 R4 K9 ["LinkText"]
       27 GETTABLEKS                       R5 R3 K8 ["UI"]
       29 GETTABLEKS                       R5 R5 K10 ["Pane"]
       31 GETIMPORT                        R6 K5 [require]
       33 GETTABLEKS                       R7 R1 K11 ["Dash"]
       35 CALL                             R6 1 1
       36 GETTABLEKS                       R7 R3 K12 ["Util"]
       38 GETTABLEKS                       R7 R7 K13 ["LayoutOrderIterator"]
       40 GETTABLEKS                       R8 R3 K14 ["Wrappers"]
       42 GETTABLEKS                       R8 R8 K15 ["withAbsoluteSize"]
       44 GETIMPORT                        R9 K5 [require]
       46 GETTABLEKS                       R10 R1 K7 ["Framework"]
       48 CALL                             R9 1 1
       49 GETTABLEKS                       R9 R9 K16 ["ContextServices"]
       51 GETTABLEKS                       R10 R9 K17 ["withContext"]
       53 GETTABLEKS                       R11 R2 K18 ["PureComponent"]
       55 LOADK                            R13 K19 ["SectionHeader"]
       56 NAMECALL                         R11 R11 K20 ["extend"]
       58 CALL                             R11 2 1
       59 DUPTABLE                         R12 K25 [{["Title"] = "", ["ShowSeeAllText"] = True}]
       60 SETTABLEKS                       R12 R11 K26 ["defaultProps"]
       62 DUPCLOSURE                       R12 K27 [PROTO_0]
       63 CAPTURE                          VAL R2
       64 SETTABLEKS                       R12 R11 K28 ["init"]
       66 DUPCLOSURE                       R12 K29 [PROTO_1]
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R4
       70 CAPTURE                          VAL R5
       71 CAPTURE                          VAL R6
       72 SETTABLEKS                       R12 R11 K30 ["render"]
       74 MOVE                             R12 R10
       75 DUPTABLE                         R13 K33 [{"Localization", "Stylizer"}]
       76 GETTABLEKS                       R14 R9 K31 ["Localization"]
       78 SETTABLEKS                       R14 R13 K31 ["Localization"]
       80 GETTABLEKS                       R14 R9 K32 ["Stylizer"]
       82 SETTABLEKS                       R14 R13 K32 ["Stylizer"]
       84 CALL                             R12 1 1
       85 MOVE                             R13 R11
       86 CALL                             R12 1 1
       87 MOVE                             R11 R12
       88 MOVE                             R12 R8
       89 MOVE                             R13 R11
       90 CALL                             R12 1 -1
       91 RETURN                           R12 -1
