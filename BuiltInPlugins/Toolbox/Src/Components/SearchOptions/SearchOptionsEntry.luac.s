PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["Header"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["LayoutOrder"]
       12 GETTABLEKS                       R5 R0 K0 ["props"]
       14 GETTABLEKS                       R5 R5 K5 ["ZIndex"]
       16 ORK                              R4 R5 K4 [1]
       17 GETTABLEKS                       R6 R0 K0 ["props"]
       19 GETUPVAL                         R7 0
       20 GETTABLEKS                       R7 R7 K6 ["Children"]
       22 GETTABLE                         R5 R6 R7
       23 JUMPIF                           R5 ; [+2]
       24 NEWTABLE                         R5 0 0
       26 GETTABLEKS                       R6 R1 K7 ["searchOptions"]
       28 GETUPVAL                         R7 1
       29 MOVE                             R8 R2
       30 LOADNIL                          R9
       31 LOADNIL                          R10
       32 GETIMPORT                        R11 K10 [Vector2.new]
       34 LOADN                            R12 0
       35 LOADN                            R13 0
       36 CALL                             R11 2 -1
       37 CALL                             R7 -1 1
       38 GETUPVAL                         R9 2
       39 CALL                             R9 0 1
       40 JUMPIFNOT                        R9 ; [+5]
       41 GETUPVAL                         R8 3
       42 GETTABLEKS                       R8 R8 K9 ["new"]
       44 CALL                             R8 0 1
       45 JUMP                             ; [+1]
       46 LOADNIL                          R8
       47 GETUPVAL                         R10 2
       48 CALL                             R10 0 1
       49 JUMPIFNOT                        R10 ; [+123]
       50 DUPTABLE                         R9 K13 [{"Header", "Content", "SeparatorWithPadding"}]
       51 GETUPVAL                         R10 0
       52 GETTABLEKS                       R10 R10 K14 ["createElement"]
       54 LOADK                            R11 K15 ["TextLabel"]
       55 DUPTABLE                         R12 K22 [{["LayoutOrder"], ["BackgroundTransparency"] = 1, ["Font"], ["TextSize"], ["TextColor3"], ["Size"], ["Text"]}]
       56 NAMECALL                         R13 R8 K23 ["getNextOrder"]
       58 CALL                             R13 1 1
       59 SETTABLEKS                       R13 R12 K3 ["LayoutOrder"]
       61 GETUPVAL                         R13 4
       62 GETTABLEKS                       R13 R13 K24 ["FONT"]
       64 SETTABLEKS                       R13 R12 K17 ["Font"]
       66 GETUPVAL                         R13 4
       67 GETTABLEKS                       R13 R13 K25 ["FONT_SIZE_MEDIUM"]
       69 SETTABLEKS                       R13 R12 K18 ["TextSize"]
       71 GETTABLEKS                       R13 R6 K26 ["headerTextColor"]
       73 SETTABLEKS                       R13 R12 K19 ["TextColor3"]
       75 GETIMPORT                        R13 K29 [UDim2.fromOffset]
       77 GETTABLEKS                       R14 R7 K30 ["X"]
       79 GETTABLEKS                       R15 R7 K31 ["Y"]
       81 CALL                             R13 2 1
       82 SETTABLEKS                       R13 R12 K20 ["Size"]
       84 SETTABLEKS                       R2 R12 K21 ["Text"]
       86 CALL                             R10 2 1
       87 SETTABLEKS                       R10 R9 K2 ["Header"]
       89 GETUPVAL                         R10 0
       90 GETTABLEKS                       R10 R10 K14 ["createElement"]
       92 GETUPVAL                         R11 5
       93 DUPTABLE                         R12 K37 [{["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["LayoutOrder"], ["Size"], ["Spacing"] = 10}]
       94 GETIMPORT                        R13 K40 [Enum.AutomaticSize.XY]
       96 SETTABLEKS                       R13 R12 K32 ["AutomaticSize"]
       98 GETIMPORT                        R13 K42 [Enum.HorizontalAlignment.Left]
      100 SETTABLEKS                       R13 R12 K33 ["HorizontalAlignment"]
      102 GETIMPORT                        R13 K45 [Enum.FillDirection.Vertical]
      104 SETTABLEKS                       R13 R12 K34 ["Layout"]
      106 NAMECALL                         R13 R8 K23 ["getNextOrder"]
      108 CALL                             R13 1 1
      109 SETTABLEKS                       R13 R12 K3 ["LayoutOrder"]
      111 GETIMPORT                        R13 K47 [UDim2.fromScale]
      113 LOADN                            R14 1
      114 LOADN                            R15 0
      115 CALL                             R13 2 1
      116 SETTABLEKS                       R13 R12 K20 ["Size"]
      118 MOVE                             R13 R5
      119 CALL                             R10 3 1
      120 SETTABLEKS                       R10 R9 K11 ["Content"]
      122 GETTABLEKS                       R11 R0 K0 ["props"]
      124 GETTABLEKS                       R11 R11 K48 ["HideLowerSeparator"]
      126 JUMPIF                           R11 ; [+42]
      127 GETUPVAL                         R10 0
      128 GETTABLEKS                       R10 R10 K14 ["createElement"]
      130 GETUPVAL                         R11 5
      131 DUPTABLE                         R12 K50 [{"AutomaticSize", "HorizontalAlignment", "Layout", "LayoutOrder", "Padding", "Size"}]
      132 GETIMPORT                        R13 K40 [Enum.AutomaticSize.XY]
      134 SETTABLEKS                       R13 R12 K32 ["AutomaticSize"]
      136 GETIMPORT                        R13 K42 [Enum.HorizontalAlignment.Left]
      138 SETTABLEKS                       R13 R12 K33 ["HorizontalAlignment"]
      140 GETIMPORT                        R13 K45 [Enum.FillDirection.Vertical]
      142 SETTABLEKS                       R13 R12 K34 ["Layout"]
      144 NAMECALL                         R13 R8 K23 ["getNextOrder"]
      146 CALL                             R13 1 1
      147 SETTABLEKS                       R13 R12 K3 ["LayoutOrder"]
      149 DUPTABLE                         R13 K52 [{["Top"] = 10}]
      150 SETTABLEKS                       R13 R12 K49 ["Padding"]
      152 GETIMPORT                        R13 K47 [UDim2.fromScale]
      154 LOADN                            R14 1
      155 LOADN                            R15 0
      156 CALL                             R13 2 1
      157 SETTABLEKS                       R13 R12 K20 ["Size"]
      159 DUPTABLE                         R13 K54 [{"Separator"}]
      160 GETUPVAL                         R14 0
      161 GETTABLEKS                       R14 R14 K14 ["createElement"]
      163 GETUPVAL                         R15 6
      164 CALL                             R14 1 1
      165 SETTABLEKS                       R14 R13 K53 ["Separator"]
      167 CALL                             R10 3 1
      168 JUMP                             ; [+1]
      169 LOADNIL                          R10
      170 SETTABLEKS                       R10 R9 K12 ["SeparatorWithPadding"]
      172 JUMP                             ; [+41]
      173 GETUPVAL                         R9 7
      174 GETTABLEKS                       R9 R9 K55 ["Dictionary"]
      176 GETTABLEKS                       R9 R9 K56 ["join"]
      178 MOVE                             R10 R5
      179 DUPTABLE                         R11 K57 [{"Header"}]
      180 GETUPVAL                         R12 0
      181 GETTABLEKS                       R12 R12 K14 ["createElement"]
      183 LOADK                            R13 K15 ["TextLabel"]
      184 DUPTABLE                         R14 K59 [{["LayoutOrder"] = -1, ["BackgroundTransparency"] = 1, ["Font"], ["TextSize"], ["TextColor3"], ["Size"], ["Text"]}]
      185 GETUPVAL                         R15 4
      186 GETTABLEKS                       R15 R15 K24 ["FONT"]
      188 SETTABLEKS                       R15 R14 K17 ["Font"]
      190 GETUPVAL                         R15 4
      191 GETTABLEKS                       R15 R15 K25 ["FONT_SIZE_MEDIUM"]
      193 SETTABLEKS                       R15 R14 K18 ["TextSize"]
      195 GETTABLEKS                       R15 R6 K26 ["headerTextColor"]
      197 SETTABLEKS                       R15 R14 K19 ["TextColor3"]
      199 GETIMPORT                        R15 K29 [UDim2.fromOffset]
      201 GETTABLEKS                       R16 R7 K30 ["X"]
      203 GETTABLEKS                       R17 R7 K31 ["Y"]
      205 CALL                             R15 2 1
      206 SETTABLEKS                       R15 R14 K20 ["Size"]
      208 SETTABLEKS                       R2 R14 K21 ["Text"]
      210 CALL                             R12 2 1
      211 SETTABLEKS                       R12 R11 K2 ["Header"]
      213 CALL                             R9 2 1
      214 GETUPVAL                         R10 0
      215 GETTABLEKS                       R10 R10 K14 ["createElement"]
      217 GETUPVAL                         R11 5
      218 DUPTABLE                         R12 K62 [{["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["LayoutOrder"], ["Padding"] = 6, ["Spacing"], ["VerticalAlignment"], ["ZIndex"]}]
      219 GETIMPORT                        R13 K40 [Enum.AutomaticSize.XY]
      221 SETTABLEKS                       R13 R12 K32 ["AutomaticSize"]
      223 GETIMPORT                        R13 K42 [Enum.HorizontalAlignment.Left]
      225 SETTABLEKS                       R13 R12 K33 ["HorizontalAlignment"]
      227 GETIMPORT                        R13 K45 [Enum.FillDirection.Vertical]
      229 SETTABLEKS                       R13 R12 K34 ["Layout"]
      231 SETTABLEKS                       R3 R12 K3 ["LayoutOrder"]
      233 GETUPVAL                         R14 2
      234 CALL                             R14 0 1
      235 JUMPIFNOT                        R14 ; [+2]
      236 LOADN                            R13 6
      237 JUMP                             ; [+1]
      238 LOADNIL                          R13
      239 SETTABLEKS                       R13 R12 K35 ["Spacing"]
      241 GETIMPORT                        R13 K63 [Enum.VerticalAlignment.Top]
      243 SETTABLEKS                       R13 R12 K61 ["VerticalAlignment"]
      245 SETTABLEKS                       R4 R12 K5 ["ZIndex"]
      247 MOVE                             R13 R9
      248 CALL                             R10 3 -1
      249 RETURN                           R10 -1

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
       20 GETTABLEKS                       R4 R1 K7 ["Cryo"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["Framework"]
       27 CALL                             R4 1 1
       28 GETTABLEKS                       R5 R4 K9 ["Util"]
       30 GETTABLEKS                       R5 R5 K10 ["LayoutOrderIterator"]
       32 GETTABLEKS                       R6 R4 K11 ["UI"]
       34 GETTABLEKS                       R6 R6 K12 ["Separator"]
       36 GETIMPORT                        R7 K5 [require]
       38 GETTABLEKS                       R8 R0 K13 ["Src"]
       40 GETTABLEKS                       R8 R8 K9 ["Util"]
       42 GETTABLEKS                       R8 R8 K14 ["Constants"]
       44 CALL                             R7 1 1
       45 GETTABLEKS                       R8 R4 K11 ["UI"]
       47 GETTABLEKS                       R8 R8 K15 ["Pane"]
       49 GETTABLEKS                       R9 R4 K16 ["ContextServices"]
       51 GETTABLEKS                       R10 R9 K17 ["withContext"]
       53 GETTABLEKS                       R11 R4 K9 ["Util"]
       55 GETTABLEKS                       R11 R11 K18 ["GetTextSize"]
       57 GETIMPORT                        R12 K5 [require]
       59 GETTABLEKS                       R13 R0 K13 ["Src"]
       61 GETTABLEKS                       R13 R13 K9 ["Util"]
       63 GETTABLEKS                       R13 R13 K19 ["SharedFlags"]
       65 GETTABLEKS                       R13 R13 K20 ["getFFlagToolboxEnableSearchOptionsRefactor"]
       67 CALL                             R12 1 1
       68 GETTABLEKS                       R13 R2 K21 ["PureComponent"]
       70 LOADK                            R15 K22 ["SearchOptionsEntry"]
       71 NAMECALL                         R13 R13 K23 ["extend"]
       73 CALL                             R13 2 1
       74 DUPCLOSURE                       R14 K24 [PROTO_0]
       75 CAPTURE                          VAL R2
       76 CAPTURE                          VAL R11
       77 CAPTURE                          VAL R12
       78 CAPTURE                          VAL R5
       79 CAPTURE                          VAL R7
       80 CAPTURE                          VAL R8
       81 CAPTURE                          VAL R6
       82 CAPTURE                          VAL R3
       83 SETTABLEKS                       R14 R13 K25 ["render"]
       85 MOVE                             R14 R10
       86 DUPTABLE                         R15 K27 [{"Stylizer"}]
       87 GETTABLEKS                       R16 R9 K26 ["Stylizer"]
       89 SETTABLEKS                       R16 R15 K26 ["Stylizer"]
       91 CALL                             R14 1 1
       92 MOVE                             R15 R13
       93 CALL                             R14 1 1
       94 MOVE                             R13 R14
       95 RETURN                           R13 1
