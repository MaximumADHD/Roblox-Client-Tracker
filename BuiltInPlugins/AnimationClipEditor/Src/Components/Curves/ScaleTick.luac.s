PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R2 K2 ["timelineTheme"]
        6 GETTABLEKS                       R4 R1 K3 ["Value"]
        8 GETTABLEKS                       R5 R1 K4 ["Width"]
       10 GETTABLEKS                       R6 R1 K5 ["Position"]
       12 GETTABLEKS                       R7 R1 K6 ["ScaleType"]
       14 GETUPVAL                         R9 0
       15 GETTABLEKS                       R9 R9 K7 ["SCALE_TYPE"]
       17 GETTABLEKS                       R9 R9 K8 ["Number"]
       19 JUMPIFEQ                         R7 R9 ; [+2]
       21 LOADB                            R8 0 +1
       22 LOADB                            R8 1
       23 GETUPVAL                         R9 0
       24 GETTABLEKS                       R9 R9 K9 ["TICK_LABEL_SIZE"]
       26 GETTABLEKS                       R10 R1 K10 ["TickWidthScale"]
       28 GETUPVAL                         R12 0
       29 GETTABLEKS                       R12 R12 K11 ["TICK_LABEL_POSITION"]
       31 GETTABLE                         R11 R12 R7
       32 GETUPVAL                         R12 1
       33 GETTABLEKS                       R12 R12 K12 ["createElement"]
       35 LOADK                            R13 K13 ["Frame"]
       36 DUPTABLE                         R14 K20 [{["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
       37 GETIMPORT                        R15 K23 [UDim2.fromOffset]
       39 MOVE                             R16 R5
       40 MOVE                             R17 R5
       41 CALL                             R15 2 1
       42 SETTABLEKS                       R15 R14 K14 ["Size"]
       44 SETTABLEKS                       R6 R14 K5 ["Position"]
       46 GETIMPORT                        R15 K26 [Vector2.new]
       48 LOADN                            R16 0
       49 LOADN                            R17 1
       50 CALL                             R15 2 1
       51 SETTABLEKS                       R15 R14 K15 ["AnchorPoint"]
       53 DUPTABLE                         R15 K30 [{"TimeLabel", "Tick", "Line"}]
       54 JUMPIFEQKS                       R4 K31 [""] ; [+41]
       56 GETUPVAL                         R16 1
       57 GETTABLEKS                       R16 R16 K12 ["createElement"]
       59 LOADK                            R17 K32 ["TextLabel"]
       60 DUPTABLE                         R18 K41 [{["Position"], ["Size"], ["AnchorPoint"], ["TextColor3"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1, ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["Font"], ["Text"], ["Rotation"] = -90}]
       61 SETTABLEKS                       R11 R18 K5 ["Position"]
       63 SETTABLEKS                       R9 R18 K14 ["Size"]
       65 GETIMPORT                        R19 K26 [Vector2.new]
       67 LOADK                            R20 K42 [0.5]
       68 LOADK                            R21 K42 [0.5]
       69 CALL                             R19 2 1
       70 SETTABLEKS                       R19 R18 K15 ["AnchorPoint"]
       72 GETTABLEKS                       R19 R3 K43 ["textColor"]
       74 SETTABLEKS                       R19 R18 K33 ["TextColor3"]
       76 GETTABLEKS                       R19 R3 K44 ["textSize"]
       78 SETTABLEKS                       R19 R18 K34 ["TextSize"]
       80 GETIMPORT                        R19 K47 [Enum.TextXAlignment.Left]
       82 SETTABLEKS                       R19 R18 K35 ["TextXAlignment"]
       84 GETIMPORT                        R19 K49 [Enum.TextYAlignment.Center]
       86 SETTABLEKS                       R19 R18 K36 ["TextYAlignment"]
       88 GETTABLEKS                       R19 R2 K50 ["font"]
       90 SETTABLEKS                       R19 R18 K37 ["Font"]
       92 SETTABLEKS                       R4 R18 K38 ["Text"]
       94 CALL                             R16 2 1
       95 JUMP                             ; [+1]
       96 LOADNIL                          R16
       97 SETTABLEKS                       R16 R15 K27 ["TimeLabel"]
       99 GETUPVAL                         R17 1
      100 GETTABLEKS                       R17 R17 K12 ["createElement"]
      102 LOADK                            R18 K13 ["Frame"]
      103 DUPTABLE                         R19 K53 [{["AnchorPoint"], ["Position"], ["Size"], ["BorderSizePixel"] = 0, ["BackgroundColor3"]}]
      104 GETIMPORT                        R20 K26 [Vector2.new]
      106 JUMPIFNOT                        R8 ; [+2]
      107 LOADN                            R21 1
      108 JUMP                             ; [+1]
      109 LOADN                            R21 0
      110 LOADN                            R22 0
      111 CALL                             R20 2 1
      112 SETTABLEKS                       R20 R19 K15 ["AnchorPoint"]
      114 GETIMPORT                        R20 K55 [UDim2.fromScale]
      116 JUMPIFNOT                        R8 ; [+2]
      117 LOADN                            R21 1
      118 JUMP                             ; [+1]
      119 LOADN                            R21 0
      120 LOADN                            R22 1
      121 CALL                             R20 2 1
      122 SETTABLEKS                       R20 R19 K5 ["Position"]
      124 GETIMPORT                        R20 K56 [UDim2.new]
      126 MOVE                             R21 R10
      127 LOADN                            R22 0
      128 LOADN                            R23 0
      129 LOADN                            R24 1
      130 CALL                             R20 4 1
      131 SETTABLEKS                       R20 R19 K14 ["Size"]
      133 GETTABLEKS                       R20 R3 K57 ["lineColor"]
      135 SETTABLEKS                       R20 R19 K52 ["BackgroundColor3"]
      137 CALL                             R17 2 1
      138 ORK                              R16 R17 K51 []
      139 SETTABLEKS                       R16 R15 K28 ["Tick"]
      141 JUMPIFNOT                        R8 ; [+38]
      142 GETUPVAL                         R16 1
      143 GETTABLEKS                       R16 R16 K12 ["createElement"]
      145 LOADK                            R17 K13 ["Frame"]
      146 DUPTABLE                         R18 K58 [{["Position"], ["Size"], ["AnchorPoint"], ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["BackgroundTransparency"]}]
      147 GETIMPORT                        R19 K55 [UDim2.fromScale]
      149 LOADN                            R20 1
      150 LOADN                            R21 1
      151 CALL                             R19 2 1
      152 SETTABLEKS                       R19 R18 K5 ["Position"]
      154 GETIMPORT                        R19 K56 [UDim2.new]
      156 LOADN                            R20 50
      157 LOADN                            R21 0
      158 LOADN                            R22 0
      159 LOADN                            R23 1
      160 CALL                             R19 4 1
      161 SETTABLEKS                       R19 R18 K14 ["Size"]
      163 GETIMPORT                        R19 K26 [Vector2.new]
      165 LOADN                            R20 0
      166 LOADN                            R21 0
      167 CALL                             R19 2 1
      168 SETTABLEKS                       R19 R18 K15 ["AnchorPoint"]
      170 GETTABLEKS                       R19 R3 K57 ["lineColor"]
      172 SETTABLEKS                       R19 R18 K52 ["BackgroundColor3"]
      174 GETTABLEKS                       R19 R3 K59 ["lowerTransparency"]
      176 SETTABLEKS                       R19 R18 K16 ["BackgroundTransparency"]
      178 CALL                             R16 2 1
      179 JUMPIF                           R16 ; [+1]
      180 LOADNIL                          R16
      181 SETTABLEKS                       R16 R15 K29 ["Line"]
      183 CALL                             R12 3 -1
      184 RETURN                           R12 -1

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
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K11 ["Src"]
       29 GETTABLEKS                       R6 R6 K12 ["Util"]
       31 GETTABLEKS                       R6 R6 K13 ["Constants"]
       33 CALL                             R5 1 1
       34 GETTABLEKS                       R6 R1 K14 ["PureComponent"]
       36 LOADK                            R8 K15 ["ScaleTick"]
       37 NAMECALL                         R6 R6 K16 ["extend"]
       39 CALL                             R6 2 1
       40 DUPCLOSURE                       R7 K17 [PROTO_0]
       41 CAPTURE                          VAL R5
       42 CAPTURE                          VAL R1
       43 SETTABLEKS                       R7 R6 K18 ["render"]
       45 MOVE                             R7 R4
       46 DUPTABLE                         R8 K20 [{"Stylizer"}]
       47 GETTABLEKS                       R9 R3 K19 ["Stylizer"]
       49 SETTABLEKS                       R9 R8 K19 ["Stylizer"]
       51 CALL                             R7 1 1
       52 MOVE                             R8 R6
       53 CALL                             R7 1 1
       54 MOVE                             R6 R7
       55 RETURN                           R6 1
