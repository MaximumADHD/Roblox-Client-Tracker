PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["prefix"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["Name"]
       12 GETTABLEKS                       R4 R0 K0 ["props"]
       14 GETTABLEKS                       R4 R4 K4 ["onDelete"]
       16 GETUPVAL                         R5 0
       17 MOVE                             R6 R3
       18 LOADNIL                          R7
       19 LOADNIL                          R8
       20 GETIMPORT                        R9 K7 [Vector2.new]
       22 LOADN                            R10 0
       23 LOADN                            R11 0
       24 CALL                             R9 2 -1
       25 CALL                             R5 -1 1
       26 GETTABLEKS                       R5 R5 K8 ["X"]
       28 GETUPVAL                         R6 0
       29 MOVE                             R7 R2
       30 GETUPVAL                         R8 1
       31 GETTABLEKS                       R8 R8 K9 ["FONT_SIZE_MEDIUM"]
       33 GETUPVAL                         R9 1
       34 GETTABLEKS                       R9 R9 K10 ["FONT_BOLD"]
       36 GETIMPORT                        R10 K7 [Vector2.new]
       38 LOADN                            R11 0
       39 LOADN                            R12 0
       40 CALL                             R10 2 -1
       41 CALL                             R6 -1 1
       42 GETTABLEKS                       R6 R6 K8 ["X"]
       44 ADD                              R9 R6 R5
       45 ADDK                             R8 R9 K12 [10]
       46 ADDK                             R7 R8 K11 [16]
       47 GETUPVAL                         R8 2
       48 GETTABLEKS                       R8 R8 K13 ["createElement"]
       50 GETUPVAL                         R9 3
       51 DUPTABLE                         R10 K20 [{"Size", "BackgroundColor3", "BorderColor3", "AnchorPoint", "Position", "LayoutOrder"}]
       52 GETIMPORT                        R11 K23 [UDim2.fromOffset]
       54 MOVE                             R12 R7
       55 GETUPVAL                         R13 4
       56 CALL                             R11 2 1
       57 SETTABLEKS                       R11 R10 K14 ["Size"]
       59 GETTABLEKS                       R11 R1 K24 ["searchTag"]
       61 GETTABLEKS                       R11 R11 K25 ["backgroundColor"]
       63 SETTABLEKS                       R11 R10 K15 ["BackgroundColor3"]
       65 GETTABLEKS                       R11 R1 K24 ["searchTag"]
       67 GETTABLEKS                       R11 R11 K26 ["borderColor"]
       69 SETTABLEKS                       R11 R10 K16 ["BorderColor3"]
       71 GETIMPORT                        R11 K7 [Vector2.new]
       73 LOADK                            R12 K27 [0.5]
       74 LOADK                            R13 K27 [0.5]
       75 CALL                             R11 2 1
       76 SETTABLEKS                       R11 R10 K17 ["AnchorPoint"]
       78 GETIMPORT                        R11 K29 [UDim2.fromScale]
       80 LOADK                            R12 K27 [0.5]
       81 LOADK                            R13 K27 [0.5]
       82 CALL                             R11 2 1
       83 SETTABLEKS                       R11 R10 K18 ["Position"]
       85 GETTABLEKS                       R12 R0 K0 ["props"]
       87 GETTABLEKS                       R12 R12 K19 ["LayoutOrder"]
       89 ORK                              R11 R12 K30 [1]
       90 SETTABLEKS                       R11 R10 K19 ["LayoutOrder"]
       92 DUPTABLE                         R11 K35 [{"UIPadding", "ByLabel", "NameLabel", "DeleteButton"}]
       93 GETUPVAL                         R12 2
       94 GETTABLEKS                       R12 R12 K13 ["createElement"]
       96 LOADK                            R13 K31 ["UIPadding"]
       97 DUPTABLE                         R14 K38 [{"PaddingLeft", "PaddingRight"}]
       98 GETIMPORT                        R15 K40 [UDim.new]
      100 LOADN                            R16 0
      101 LOADN                            R17 4
      102 CALL                             R15 2 1
      103 SETTABLEKS                       R15 R14 K36 ["PaddingLeft"]
      105 GETIMPORT                        R15 K40 [UDim.new]
      107 LOADN                            R16 0
      108 LOADN                            R17 4
      109 CALL                             R15 2 1
      110 SETTABLEKS                       R15 R14 K37 ["PaddingRight"]
      112 CALL                             R12 2 1
      113 SETTABLEKS                       R12 R11 K31 ["UIPadding"]
      115 GETUPVAL                         R12 2
      116 GETTABLEKS                       R12 R12 K13 ["createElement"]
      118 LOADK                            R13 K41 ["TextLabel"]
      119 DUPTABLE                         R14 K49 [{["Font"], ["TextSize"], ["TextColor3"], ["Size"], ["BackgroundTransparency"] = 1, ["ZIndex"] = 2, ["Text"]}]
      120 GETUPVAL                         R15 1
      121 GETTABLEKS                       R15 R15 K10 ["FONT_BOLD"]
      123 SETTABLEKS                       R15 R14 K42 ["Font"]
      125 GETUPVAL                         R15 1
      126 GETTABLEKS                       R15 R15 K9 ["FONT_SIZE_MEDIUM"]
      128 SETTABLEKS                       R15 R14 K43 ["TextSize"]
      130 GETTABLEKS                       R15 R1 K24 ["searchTag"]
      132 GETTABLEKS                       R15 R15 K50 ["textColor"]
      134 SETTABLEKS                       R15 R14 K44 ["TextColor3"]
      136 GETIMPORT                        R15 K51 [UDim2.new]
      138 LOADN                            R16 0
      139 MOVE                             R17 R6
      140 LOADN                            R18 1
      141 LOADN                            R19 0
      142 CALL                             R15 4 1
      143 SETTABLEKS                       R15 R14 K14 ["Size"]
      145 SETTABLEKS                       R2 R14 K48 ["Text"]
      147 CALL                             R12 2 1
      148 SETTABLEKS                       R12 R11 K32 ["ByLabel"]
      150 GETUPVAL                         R12 2
      151 GETTABLEKS                       R12 R12 K13 ["createElement"]
      153 LOADK                            R13 K41 ["TextLabel"]
      154 DUPTABLE                         R14 K52 [{["Font"], ["TextSize"], ["TextColor3"], ["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["ZIndex"] = 2, ["Text"]}]
      155 GETUPVAL                         R15 1
      156 GETTABLEKS                       R15 R15 K53 ["FONT"]
      158 SETTABLEKS                       R15 R14 K42 ["Font"]
      160 GETUPVAL                         R15 1
      161 GETTABLEKS                       R15 R15 K9 ["FONT_SIZE_MEDIUM"]
      163 SETTABLEKS                       R15 R14 K43 ["TextSize"]
      165 GETTABLEKS                       R15 R1 K24 ["searchTag"]
      167 GETTABLEKS                       R15 R15 K50 ["textColor"]
      169 SETTABLEKS                       R15 R14 K44 ["TextColor3"]
      171 GETIMPORT                        R15 K51 [UDim2.new]
      173 LOADN                            R16 0
      174 MOVE                             R17 R5
      175 LOADN                            R18 1
      176 LOADN                            R19 0
      177 CALL                             R15 4 1
      178 SETTABLEKS                       R15 R14 K14 ["Size"]
      180 GETIMPORT                        R15 K23 [UDim2.fromOffset]
      182 ADDK                             R16 R6 K54 [4]
      183 LOADN                            R17 0
      184 CALL                             R15 2 1
      185 SETTABLEKS                       R15 R14 K18 ["Position"]
      187 SETTABLEKS                       R3 R14 K48 ["Text"]
      189 CALL                             R12 2 1
      190 SETTABLEKS                       R12 R11 K33 ["NameLabel"]
      192 GETUPVAL                         R12 2
      193 GETTABLEKS                       R12 R12 K13 ["createElement"]
      195 LOADK                            R13 K55 ["ImageButton"]
      196 NEWTABLE                         R14 8 0
      198 GETIMPORT                        R15 K7 [Vector2.new]
      200 LOADN                            R16 1
      201 LOADK                            R17 K27 [0.5]
      202 CALL                             R15 2 1
      203 SETTABLEKS                       R15 R14 K17 ["AnchorPoint"]
      205 GETIMPORT                        R15 K29 [UDim2.fromScale]
      207 LOADN                            R16 1
      208 LOADK                            R17 K27 [0.5]
      209 CALL                             R15 2 1
      210 SETTABLEKS                       R15 R14 K18 ["Position"]
      212 GETIMPORT                        R15 K23 [UDim2.fromOffset]
      214 LOADN                            R16 10
      215 LOADN                            R17 10
      216 CALL                             R15 2 1
      217 SETTABLEKS                       R15 R14 K14 ["Size"]
      219 LOADN                            R15 1
      220 SETTABLEKS                       R15 R14 K45 ["BackgroundTransparency"]
      222 GETUPVAL                         R15 5
      223 GETTABLEKS                       R15 R15 K56 ["DELETE_BUTTON"]
      225 SETTABLEKS                       R15 R14 K57 ["Image"]
      227 GETTABLEKS                       R15 R1 K24 ["searchTag"]
      229 GETTABLEKS                       R15 R15 K50 ["textColor"]
      231 SETTABLEKS                       R15 R14 K58 ["ImageColor3"]
      233 GETUPVAL                         R15 2
      234 GETTABLEKS                       R15 R15 K59 ["Event"]
      236 GETTABLEKS                       R15 R15 K60 ["Activated"]
      238 SETTABLE                         R4 R14 R15
      239 CALL                             R12 2 1
      240 SETTABLEKS                       R12 R11 K34 ["DeleteButton"]
      242 CALL                             R8 3 -1
      243 RETURN                           R8 -1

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
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R0 K8 ["Src"]
       27 GETTABLEKS                       R5 R5 K9 ["Util"]
       29 GETTABLEKS                       R5 R5 K10 ["Images"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K8 ["Src"]
       36 GETTABLEKS                       R6 R6 K9 ["Util"]
       38 GETTABLEKS                       R6 R6 K11 ["Constants"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K8 ["Src"]
       45 GETTABLEKS                       R7 R7 K12 ["Components"]
       47 GETTABLEKS                       R7 R7 K13 ["RoundFrame"]
       49 CALL                             R6 1 1
       50 GETTABLEKS                       R7 R3 K14 ["ContextServices"]
       52 GETTABLEKS                       R8 R7 K15 ["withContext"]
       54 GETTABLEKS                       R9 R3 K9 ["Util"]
       56 GETTABLEKS                       R9 R9 K16 ["GetTextSize"]
       58 GETTABLEKS                       R10 R5 K17 ["SEARCH_TAG_HEIGHT"]
       60 GETTABLEKS                       R11 R2 K18 ["PureComponent"]
       62 LOADK                            R13 K19 ["SearchTag"]
       63 NAMECALL                         R11 R11 K20 ["extend"]
       65 CALL                             R11 2 1
       66 DUPTABLE                         R12 K24 [{["Name"] = "", ["prefix"] = ""}]
       67 SETTABLEKS                       R12 R11 K25 ["defaultProps"]
       69 DUPCLOSURE                       R12 K26 [PROTO_0]
       70 CAPTURE                          VAL R9
       71 CAPTURE                          VAL R5
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R6
       74 CAPTURE                          VAL R10
       75 CAPTURE                          VAL R4
       76 SETTABLEKS                       R12 R11 K27 ["render"]
       78 MOVE                             R12 R8
       79 DUPTABLE                         R13 K29 [{"Stylizer"}]
       80 GETTABLEKS                       R14 R7 K28 ["Stylizer"]
       82 SETTABLEKS                       R14 R13 K28 ["Stylizer"]
       84 CALL                             R12 1 1
       85 MOVE                             R13 R11
       86 CALL                             R12 1 1
       87 MOVE                             R11 R12
       88 RETURN                           R11 1
