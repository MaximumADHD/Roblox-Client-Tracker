PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R2 K2 ["timelineTheme"]
        6 GETTABLEKS                       R4 R1 K3 ["Time"]
        8 GETTABLEKS                       R5 R1 K4 ["Height"]
       10 GETTABLEKS                       R6 R1 K5 ["Position"]
       12 GETTABLEKS                       R7 R1 K6 ["LabelSize"]
       14 JUMPIF                           R7 ; [+1]
       15 GETUPVAL                         R7 0
       16 GETTABLEKS                       R8 R1 K7 ["LabelPosition"]
       18 JUMPIF                           R8 ; [+1]
       19 GETUPVAL                         R8 1
       20 GETTABLEKS                       R10 R1 K9 ["TickHeightScale"]
       22 ORK                              R9 R10 K8 [0.7]
       23 GETTABLEKS                       R10 R1 K10 ["ShowTime"]
       25 GETTABLEKS                       R11 R1 K11 ["Highlight"]
       27 GETTABLEKS                       R12 R1 K12 ["PastEnd"]
       29 GETTABLEKS                       R13 R1 K13 ["TimeInSeconds"]
       31 GETUPVAL                         R14 2
       32 GETTABLEKS                       R14 R14 K14 ["createElement"]
       34 LOADK                            R15 K15 ["Frame"]
       35 DUPTABLE                         R16 K21 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["Position"]}]
       36 GETIMPORT                        R17 K24 [UDim2.fromOffset]
       38 MOVE                             R18 R5
       39 MOVE                             R19 R5
       40 CALL                             R17 2 1
       41 SETTABLEKS                       R17 R16 K16 ["Size"]
       43 SETTABLEKS                       R6 R16 K5 ["Position"]
       45 DUPTABLE                         R17 K28 [{"TimeLabel", "TickLine", "LowerTick"}]
       46 GETUPVAL                         R18 2
       47 GETTABLEKS                       R18 R18 K14 ["createElement"]
       49 LOADK                            R19 K29 ["TextLabel"]
       50 DUPTABLE                         R20 K37 [{["TextColor3"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1, ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["Font"], ["Text"], ["Position"], ["Size"], ["Visible"]}]
       51 JUMPIFNOT                        R12 ; [+3]
       52 GETTABLEKS                       R21 R3 K38 ["dimmedColor"]
       54 JUMPIF                           R21 ; [+2]
       55 GETTABLEKS                       R21 R3 K39 ["textColor"]
       57 SETTABLEKS                       R21 R20 K30 ["TextColor3"]
       59 GETTABLEKS                       R21 R3 K40 ["textSize"]
       61 SETTABLEKS                       R21 R20 K31 ["TextSize"]
       63 GETIMPORT                        R21 K43 [Enum.TextXAlignment.Left]
       65 SETTABLEKS                       R21 R20 K32 ["TextXAlignment"]
       67 GETIMPORT                        R21 K45 [Enum.TextYAlignment.Center]
       69 SETTABLEKS                       R21 R20 K33 ["TextYAlignment"]
       71 GETTABLEKS                       R21 R2 K46 ["font"]
       73 SETTABLEKS                       R21 R20 K34 ["Font"]
       75 SETTABLEKS                       R4 R20 K35 ["Text"]
       77 SETTABLEKS                       R8 R20 K5 ["Position"]
       79 SETTABLEKS                       R7 R20 K16 ["Size"]
       81 SETTABLEKS                       R10 R20 K36 ["Visible"]
       83 CALL                             R18 2 1
       84 SETTABLEKS                       R18 R17 K25 ["TimeLabel"]
       86 GETUPVAL                         R18 2
       87 GETTABLEKS                       R18 R18 K14 ["createElement"]
       89 LOADK                            R19 K15 ["Frame"]
       90 DUPTABLE                         R20 K49 [{["AnchorPoint"], ["Position"], ["Size"], ["BorderSizePixel"] = 0, ["BackgroundColor3"]}]
       91 GETIMPORT                        R21 K52 [Vector2.new]
       93 LOADN                            R22 0
       94 LOADN                            R23 1
       95 CALL                             R21 2 1
       96 SETTABLEKS                       R21 R20 K47 ["AnchorPoint"]
       98 GETIMPORT                        R21 K54 [UDim2.fromScale]
      100 LOADN                            R22 0
      101 LOADN                            R23 1
      102 CALL                             R21 2 1
      103 SETTABLEKS                       R21 R20 K5 ["Position"]
      105 GETIMPORT                        R21 K55 [UDim2.new]
      107 LOADN                            R22 0
      108 LOADN                            R23 1
      109 MOVE                             R24 R9
      110 LOADN                            R25 0
      111 CALL                             R21 4 1
      112 SETTABLEKS                       R21 R20 K16 ["Size"]
      114 JUMPIFNOT                        R12 ; [+3]
      115 GETTABLEKS                       R21 R3 K38 ["dimmedColor"]
      117 JUMPIF                           R21 ; [+2]
      118 GETTABLEKS                       R21 R3 K56 ["lineColor"]
      120 SETTABLEKS                       R21 R20 K48 ["BackgroundColor3"]
      122 DUPTABLE                         R21 K58 [{"Tooltip"}]
      123 MOVE                             R22 R13
      124 JUMPIFNOT                        R22 ; [+8]
      125 GETUPVAL                         R22 2
      126 GETTABLEKS                       R22 R22 K14 ["createElement"]
      128 GETUPVAL                         R23 3
      129 DUPTABLE                         R24 K60 [{["Text"], ["ShowDelay"] = 0}]
      130 SETTABLEKS                       R13 R24 K35 ["Text"]
      132 CALL                             R22 2 1
      133 SETTABLEKS                       R22 R21 K57 ["Tooltip"]
      135 CALL                             R18 3 1
      136 SETTABLEKS                       R18 R17 K26 ["TickLine"]
      138 GETUPVAL                         R18 2
      139 GETTABLEKS                       R18 R18 K14 ["createElement"]
      141 LOADK                            R19 K15 ["Frame"]
      142 DUPTABLE                         R20 K61 [{["Position"], ["Size"], ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["BackgroundTransparency"]}]
      143 GETIMPORT                        R21 K54 [UDim2.fromScale]
      145 LOADN                            R22 0
      146 LOADN                            R23 1
      147 CALL                             R21 2 1
      148 SETTABLEKS                       R21 R20 K5 ["Position"]
      150 GETIMPORT                        R21 K55 [UDim2.new]
      152 LOADN                            R22 0
      153 LOADN                            R23 1
      154 LOADN                            R24 50
      155 LOADN                            R25 0
      156 CALL                             R21 4 1
      157 SETTABLEKS                       R21 R20 K16 ["Size"]
      159 GETTABLEKS                       R21 R3 K56 ["lineColor"]
      161 SETTABLEKS                       R21 R20 K48 ["BackgroundColor3"]
      163 JUMPIFNOT                        R11 ; [+3]
      164 GETTABLEKS                       R21 R3 K62 ["lowerBrightTransparency"]
      166 JUMPIF                           R21 ; [+2]
      167 GETTABLEKS                       R21 R3 K63 ["lowerTransparency"]
      169 SETTABLEKS                       R21 R20 K17 ["BackgroundTransparency"]
      171 CALL                             R18 2 1
      172 SETTABLEKS                       R18 R17 K27 ["LowerTick"]
      174 CALL                             R14 3 -1
      175 RETURN                           R14 -1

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
       25 GETTABLEKS                       R5 R1 K11 ["PureComponent"]
       27 LOADK                            R7 K12 ["TimelineTick"]
       28 NAMECALL                         R5 R5 K13 ["extend"]
       30 CALL                             R5 2 1
       31 GETIMPORT                        R6 K5 [require]
       33 GETTABLEKS                       R7 R0 K14 ["Src"]
       35 GETTABLEKS                       R7 R7 K15 ["Components"]
       37 GETTABLEKS                       R7 R7 K16 ["Tooltip"]
       39 CALL                             R6 1 1
       40 GETIMPORT                        R7 K19 [UDim2.fromOffset]
       42 LOADN                            R8 25
       43 LOADN                            R9 15
       44 CALL                             R7 2 1
       45 GETIMPORT                        R8 K19 [UDim2.fromOffset]
       47 LOADN                            R9 5
       48 LOADN                            R10 0
       49 CALL                             R8 2 1
       50 DUPCLOSURE                       R9 K20 [PROTO_0]
       51 CAPTURE                          VAL R7
       52 CAPTURE                          VAL R8
       53 CAPTURE                          VAL R1
       54 CAPTURE                          VAL R6
       55 SETTABLEKS                       R9 R5 K21 ["render"]
       57 MOVE                             R9 R4
       58 DUPTABLE                         R10 K23 [{"Stylizer"}]
       59 GETTABLEKS                       R11 R3 K22 ["Stylizer"]
       61 SETTABLEKS                       R11 R10 K22 ["Stylizer"]
       63 CALL                             R9 1 1
       64 MOVE                             R10 R5
       65 CALL                             R9 1 1
       66 MOVE                             R5 R9
       67 RETURN                           R5 1
