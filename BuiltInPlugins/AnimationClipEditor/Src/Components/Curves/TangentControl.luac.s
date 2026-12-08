PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Position"]
        6 GETTABLEKS                       R4 R1 K3 ["Slope"]
        8 GETTABLEKS                       R5 R1 K4 ["Length"]
       10 GETTABLEKS                       R7 R1 K5 ["Side"]
       12 GETUPVAL                         R8 0
       13 GETTABLEKS                       R8 R8 K6 ["SLOPES"]
       15 GETTABLEKS                       R8 R8 K7 ["Left"]
       17 JUMPIFEQ                         R7 R8 ; [+2]
       19 LOADB                            R6 0 +1
       20 LOADB                            R6 1
       21 GETTABLEKS                       R7 R1 K8 ["Auto"]
       23 GETTABLEKS                       R8 R1 K9 ["ZIndex"]
       25 FASTCALL2K                       MATH_ATAN2 R4 K10 ; [+5]
       27 MOVE                             R11 R4
       28 LOADK                            R12 K10 [1]
       29 GETIMPORT                        R10 K13 [math.atan2]
       31 CALL                             R10 2 1
       32 FASTCALL1                        MATH_DEG R10 ; [+2]
       33 GETIMPORT                        R9 K15 [math.deg]
       35 CALL                             R9 1 1
       36 GETUPVAL                         R10 1
       37 GETTABLEKS                       R10 R10 K16 ["createElement"]
       39 LOADK                            R11 K17 ["Frame"]
       40 DUPTABLE                         R12 K24 [{["Position"], ["AnchorPoint"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["Rotation"], ["ZIndex"]}]
       41 SETTABLEKS                       R3 R12 K2 ["Position"]
       43 GETIMPORT                        R13 K27 [Vector2.new]
       45 LOADK                            R14 K28 [0.5]
       46 LOADK                            R15 K28 [0.5]
       47 CALL                             R13 2 1
       48 SETTABLEKS                       R13 R12 K18 ["AnchorPoint"]
       50 GETIMPORT                        R13 K31 [UDim2.fromOffset]
       52 MULK                             R14 R5 K32 [2]
       53 LOADN                            R15 9
       54 CALL                             R13 2 1
       55 SETTABLEKS                       R13 R12 K19 ["Size"]
       57 SETTABLEKS                       R9 R12 K23 ["Rotation"]
       59 SETTABLEKS                       R8 R12 K9 ["ZIndex"]
       61 DUPTABLE                         R13 K35 [{"Line", "Control"}]
       62 GETUPVAL                         R14 1
       63 GETTABLEKS                       R14 R14 K16 ["createElement"]
       65 LOADK                            R15 K17 ["Frame"]
       66 DUPTABLE                         R16 K37 [{["Position"], ["Size"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 0, ["BackgroundColor3"]}]
       67 GETIMPORT                        R17 K39 [UDim2.fromScale]
       69 JUMPIFNOT                        R6 ; [+2]
       70 LOADN                            R18 0
       71 JUMP                             ; [+1]
       72 LOADK                            R18 K28 [0.5]
       73 LOADK                            R19 K28 [0.5]
       74 CALL                             R17 2 1
       75 SETTABLEKS                       R17 R16 K2 ["Position"]
       77 GETIMPORT                        R17 K31 [UDim2.fromOffset]
       79 MOVE                             R18 R5
       80 LOADN                            R19 1
       81 CALL                             R17 2 1
       82 SETTABLEKS                       R17 R16 K19 ["Size"]
       84 GETTABLEKS                       R17 R2 K40 ["curveTheme"]
       86 GETTABLEKS                       R17 R17 K41 ["tangentControlColor"]
       88 SETTABLEKS                       R17 R16 K36 ["BackgroundColor3"]
       90 CALL                             R14 2 1
       91 SETTABLEKS                       R14 R13 K33 ["Line"]
       93 GETUPVAL                         R14 1
       94 GETTABLEKS                       R14 R14 K16 ["createElement"]
       96 LOADK                            R15 K42 ["ImageButton"]
       97 NEWTABLE                         R16 16 0
       99 GETIMPORT                        R17 K31 [UDim2.fromOffset]
      101 LOADN                            R18 9
      102 LOADN                            R19 9
      103 CALL                             R17 2 1
      104 SETTABLEKS                       R17 R16 K19 ["Size"]
      106 GETIMPORT                        R17 K27 [Vector2.new]
      108 JUMPIFNOT                        R6 ; [+2]
      109 LOADN                            R18 1
      110 JUMP                             ; [+1]
      111 LOADN                            R18 0
      112 LOADK                            R19 K28 [0.5]
      113 CALL                             R17 2 1
      114 SETTABLEKS                       R17 R16 K18 ["AnchorPoint"]
      116 GETIMPORT                        R17 K39 [UDim2.fromScale]
      118 JUMPIFNOT                        R6 ; [+2]
      119 LOADN                            R18 0
      120 JUMP                             ; [+1]
      121 LOADN                            R18 1
      122 LOADK                            R19 K28 [0.5]
      123 CALL                             R17 2 1
      124 SETTABLEKS                       R17 R16 K2 ["Position"]
      126 JUMPIFNOT                        R7 ; [+5]
      127 GETTABLEKS                       R17 R2 K40 ["curveTheme"]
      129 GETTABLEKS                       R17 R17 K43 ["tangentAutoButton"]
      131 JUMP                             ; [+4]
      132 GETTABLEKS                       R17 R2 K40 ["curveTheme"]
      134 GETTABLEKS                       R17 R17 K44 ["tangentDefinedButton"]
      136 SETTABLEKS                       R17 R16 K45 ["Image"]
      138 GETTABLEKS                       R17 R2 K40 ["curveTheme"]
      140 GETTABLEKS                       R17 R17 K41 ["tangentControlColor"]
      142 SETTABLEKS                       R17 R16 K46 ["ImageColor3"]
      144 LOADN                            R17 0
      145 SETTABLEKS                       R17 R16 K47 ["ImageTransparency"]
      147 LOADN                            R17 1
      148 SETTABLEKS                       R17 R16 K20 ["BackgroundTransparency"]
      150 LOADB                            R17 0
      151 SETTABLEKS                       R17 R16 K48 ["AutoButtonColor"]
      153 LOADN                            R17 1
      154 SETTABLEKS                       R17 R16 K21 ["BorderSizePixel"]
      156 GETTABLEKS                       R17 R2 K40 ["curveTheme"]
      158 GETTABLEKS                       R17 R17 K41 ["tangentControlColor"]
      160 SETTABLEKS                       R17 R16 K49 ["BorderColor3"]
      162 GETTABLEKS                       R17 R2 K40 ["curveTheme"]
      164 GETTABLEKS                       R17 R17 K41 ["tangentControlColor"]
      166 SETTABLEKS                       R17 R16 K36 ["BackgroundColor3"]
      168 GETUPVAL                         R17 1
      169 GETTABLEKS                       R17 R17 K50 ["Event"]
      171 GETTABLEKS                       R17 R17 K51 ["MouseButton2Click"]
      173 GETTABLEKS                       R18 R1 K52 ["OnRightClick"]
      175 SETTABLE                         R18 R16 R17
      176 GETUPVAL                         R17 1
      177 GETTABLEKS                       R17 R17 K50 ["Event"]
      179 GETTABLEKS                       R17 R17 K53 ["InputBegan"]
      181 GETTABLEKS                       R18 R1 K54 ["OnInputBegan"]
      183 SETTABLE                         R18 R16 R17
      184 GETUPVAL                         R17 1
      185 GETTABLEKS                       R17 R17 K50 ["Event"]
      187 GETTABLEKS                       R17 R17 K55 ["InputEnded"]
      189 GETTABLEKS                       R18 R1 K56 ["OnInputEnded"]
      191 SETTABLE                         R18 R16 R17
      192 CALL                             R14 2 1
      193 SETTABLEKS                       R14 R13 K34 ["Control"]
      195 CALL                             R10 3 -1
      196 RETURN                           R10 -1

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
       36 LOADK                            R8 K15 ["TangentControl"]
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
