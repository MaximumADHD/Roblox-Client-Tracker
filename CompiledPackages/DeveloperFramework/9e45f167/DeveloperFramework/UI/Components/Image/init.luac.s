PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETUPVAL                         R3 0
        3 JUMPIFNOT                        R3 ; [+6]
        4 GETTABLEKS                       R2 R1 K1 ["Style"]
        6 JUMPIF                           R2 ; [+5]
        7 NEWTABLE                         R2 0 0
        9 JUMP                             ; [+2]
       10 GETTABLEKS                       R2 R1 K2 ["Stylizer"]
       12 GETUPVAL                         R4 0
       13 JUMPIFNOT                        R4 ; [+5]
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K3 ["Tag"]
       17 GETTABLE                         R3 R1 R4
       18 JUMP                             ; [+1]
       19 LOADNIL                          R3
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R5 R1 K4 ["Image"]
       23 GETTABLEKS                       R6 R2 K4 ["Image"]
       25 CALL                             R4 2 1
       26 GETUPVAL                         R5 2
       27 GETTABLEKS                       R6 R1 K5 ["ImageColor3"]
       29 GETTABLEKS                       R7 R2 K6 ["Color"]
       31 CALL                             R5 2 1
       32 GETUPVAL                         R6 2
       33 GETTABLEKS                       R7 R1 K7 ["ImageTransparency"]
       35 GETTABLEKS                       R8 R2 K8 ["Transparency"]
       37 CALL                             R6 2 1
       38 GETUPVAL                         R7 2
       39 GETTABLEKS                       R8 R1 K9 ["ImageRectSize"]
       41 GETTABLEKS                       R9 R2 K9 ["ImageRectSize"]
       43 CALL                             R7 2 1
       44 GETUPVAL                         R8 2
       45 GETTABLEKS                       R9 R1 K10 ["ImageRectOffset"]
       47 GETTABLEKS                       R10 R2 K10 ["ImageRectOffset"]
       49 CALL                             R8 2 1
       50 GETUPVAL                         R9 2
       51 GETTABLEKS                       R10 R1 K11 ["ScaleType"]
       53 GETTABLEKS                       R11 R2 K11 ["ScaleType"]
       55 CALL                             R9 2 1
       56 GETUPVAL                         R10 2
       57 GETTABLEKS                       R11 R1 K12 ["SizeConstraint"]
       59 GETTABLEKS                       R12 R2 K12 ["SizeConstraint"]
       61 CALL                             R10 2 1
       62 GETUPVAL                         R11 2
       63 GETTABLEKS                       R12 R1 K13 ["SliceCenter"]
       65 GETTABLEKS                       R13 R2 K13 ["SliceCenter"]
       67 CALL                             R11 2 1
       68 GETUPVAL                         R12 2
       69 GETTABLEKS                       R13 R1 K14 ["SliceScale"]
       71 GETTABLEKS                       R14 R2 K14 ["SliceScale"]
       73 CALL                             R12 2 1
       74 GETUPVAL                         R13 2
       75 GETTABLEKS                       R14 R1 K15 ["TileSize"]
       77 GETTABLEKS                       R15 R2 K15 ["TileSize"]
       79 CALL                             R13 2 1
       80 GETUPVAL                         R14 2
       81 GETTABLEKS                       R15 R1 K16 ["ResampleMode"]
       83 GETTABLEKS                       R16 R2 K16 ["ResampleMode"]
       85 CALL                             R14 2 1
       86 GETUPVAL                         R15 2
       87 GETTABLEKS                       R16 R1 K17 ["BackgroundColor3"]
       89 GETTABLEKS                       R17 R2 K17 ["BackgroundColor3"]
       91 CALL                             R15 2 1
       92 GETUPVAL                         R16 2
       93 GETTABLEKS                       R17 R1 K18 ["BackgroundTransparency"]
       95 GETTABLEKS                       R18 R2 K18 ["BackgroundTransparency"]
       97 LOADN                            R19 1
       98 CALL                             R16 3 1
       99 GETUPVAL                         R17 2
      100 GETTABLEKS                       R18 R1 K19 ["AnchorPoint"]
      102 GETTABLEKS                       R19 R2 K19 ["AnchorPoint"]
      104 CALL                             R17 2 1
      105 GETUPVAL                         R18 2
      106 GETTABLEKS                       R19 R1 K20 ["Position"]
      108 GETTABLEKS                       R20 R2 K20 ["Position"]
      110 GETUPVAL                         R22 0
      111 JUMPIFNOT                        R22 ; [+2]
      112 LOADNIL                          R21
      113 JUMP                             ; [+7]
      114 GETIMPORT                        R21 K23 [UDim2.new]
      116 LOADN                            R22 0
      117 LOADN                            R23 0
      118 LOADN                            R24 0
      119 LOADN                            R25 0
      120 CALL                             R21 4 1
      121 CALL                             R18 3 1
      122 GETUPVAL                         R19 2
      123 GETTABLEKS                       R20 R1 K24 ["Size"]
      125 GETTABLEKS                       R21 R2 K24 ["Size"]
      127 GETUPVAL                         R23 0
      128 JUMPIFNOT                        R23 ; [+2]
      129 LOADNIL                          R22
      130 JUMP                             ; [+5]
      131 GETIMPORT                        R22 K26 [UDim2.fromScale]
      133 LOADN                            R23 1
      134 LOADN                            R24 1
      135 CALL                             R22 2 1
      136 CALL                             R19 3 1
      137 GETUPVAL                         R20 2
      138 GETTABLEKS                       R21 R1 K27 ["Rotation"]
      140 GETTABLEKS                       R22 R2 K27 ["Rotation"]
      142 CALL                             R20 2 1
      143 GETTABLEKS                       R21 R1 K28 ["LayoutOrder"]
      145 GETTABLEKS                       R22 R1 K29 ["OnMouseEnter"]
      147 GETTABLEKS                       R23 R1 K30 ["OnMouseLeave"]
      149 GETUPVAL                         R24 3
      150 GETTABLEKS                       R24 R24 K31 ["createElement"]
      152 LOADK                            R25 K32 ["ImageLabel"]
      153 GETUPVAL                         R26 4
      154 NEWTABLE                         R27 32 0
      156 SETTABLEKS                       R17 R27 K19 ["AnchorPoint"]
      158 SETTABLEKS                       R19 R27 K24 ["Size"]
      160 SETTABLEKS                       R18 R27 K20 ["Position"]
      162 SETTABLEKS                       R16 R27 K18 ["BackgroundTransparency"]
      164 SETTABLEKS                       R15 R27 K17 ["BackgroundColor3"]
      166 SETTABLEKS                       R6 R27 K7 ["ImageTransparency"]
      168 SETTABLEKS                       R5 R27 K5 ["ImageColor3"]
      170 LOADN                            R28 0
      171 SETTABLEKS                       R28 R27 K33 ["BorderSizePixel"]
      173 SETTABLEKS                       R20 R27 K27 ["Rotation"]
      175 SETTABLEKS                       R4 R27 K4 ["Image"]
      177 SETTABLEKS                       R7 R27 K9 ["ImageRectSize"]
      179 SETTABLEKS                       R8 R27 K10 ["ImageRectOffset"]
      181 SETTABLEKS                       R9 R27 K11 ["ScaleType"]
      183 SETTABLEKS                       R11 R27 K13 ["SliceCenter"]
      185 SETTABLEKS                       R12 R27 K14 ["SliceScale"]
      187 SETTABLEKS                       R13 R27 K15 ["TileSize"]
      189 SETTABLEKS                       R14 R27 K16 ["ResampleMode"]
      191 SETTABLEKS                       R10 R27 K12 ["SizeConstraint"]
      193 SETTABLEKS                       R21 R27 K28 ["LayoutOrder"]
      195 GETUPVAL                         R28 3
      196 GETTABLEKS                       R28 R28 K34 ["Event"]
      198 GETTABLEKS                       R28 R28 K35 ["MouseEnter"]
      200 SETTABLE                         R22 R27 R28
      201 GETUPVAL                         R28 3
      202 GETTABLEKS                       R28 R28 K34 ["Event"]
      204 GETTABLEKS                       R28 R28 K36 ["MouseLeave"]
      206 SETTABLE                         R23 R27 R28
      207 GETUPVAL                         R29 0
      208 JUMPIFNOT                        R29 ; [+17]
      209 NEWTABLE                         R28 1 0
      211 GETUPVAL                         R29 1
      212 GETTABLEKS                       R29 R29 K3 ["Tag"]
      214 GETUPVAL                         R30 5
      215 LOADK                            R31 K37 ["Component-Image"]
      216 MOVE                             R32 R3
      217 GETUPVAL                         R34 6
      218 JUMPIFNOTEQ                      R19 R34 ; [+3]
      220 LOADK                            R33 K38 ["X-DefaultSize"]
      221 JUMP                             ; [+1]
      222 LOADNIL                          R33
      223 CALL                             R30 3 1
      224 SETTABLE                         R30 R28 R29
      225 JUMP                             ; [+1]
      226 LOADNIL                          R28
      227 CALL                             R26 2 1
      228 GETUPVAL                         R28 3
      229 GETTABLEKS                       R28 R28 K39 ["Children"]
      231 GETTABLE                         R27 R1 R28
      232 CALL                             R24 3 -1
      233 RETURN                           R24 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K4 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K6 [require]
       18 GETTABLEKS                       R3 R0 K2 ["UI"]
       20 GETTABLEKS                       R3 R3 K8 ["ContextServices"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K9 ["withContext"]
       25 GETIMPORT                        R4 K6 [require]
       27 GETTABLEKS                       R5 R0 K10 ["Util"]
       29 GETTABLEKS                       R5 R5 K11 ["prioritize"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K6 [require]
       34 GETTABLEKS                       R6 R0 K4 ["Parent"]
       36 GETTABLEKS                       R6 R6 K12 ["Dash"]
       38 CALL                             R5 1 1
       39 GETTABLEKS                       R6 R5 K13 ["join"]
       41 GETTABLEKS                       R8 R0 K4 ["Parent"]
       43 LOADK                            R10 K14 ["React"]
       44 NAMECALL                         R8 R8 K15 ["FindFirstChild"]
       46 CALL                             R8 2 1
       47 JUMPIFNOT                        R8 ; [+8]
       48 GETIMPORT                        R7 K6 [require]
       50 GETTABLEKS                       R8 R0 K4 ["Parent"]
       52 GETTABLEKS                       R8 R8 K14 ["React"]
       54 CALL                             R7 1 1
       55 JUMP                             ; [+1]
       56 LOADNIL                          R7
       57 GETIMPORT                        R8 K6 [require]
       59 GETTABLEKS                       R9 R0 K16 ["Styling"]
       61 GETTABLEKS                       R9 R9 K17 ["supportsStyleSheets"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K6 [require]
       66 GETTABLEKS                       R10 R0 K16 ["Styling"]
       68 GETTABLEKS                       R10 R10 K18 ["joinTags"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K6 [require]
       73 GETTABLEKS                       R11 R0 K10 ["Util"]
       75 GETTABLEKS                       R11 R11 K19 ["Typecheck"]
       77 CALL                             R10 1 1
       78 GETTABLEKS                       R11 R1 K20 ["PureComponent"]
       80 LOADK                            R13 K21 ["Image"]
       81 NAMECALL                         R11 R11 K22 ["extend"]
       83 CALL                             R11 2 1
       84 GETTABLEKS                       R12 R10 K23 ["wrap"]
       86 MOVE                             R13 R11
       87 GETIMPORT                        R14 K1 [script]
       89 CALL                             R12 2 0
       90 GETIMPORT                        R12 K26 [UDim2.fromScale]
       92 LOADN                            R13 0
       93 LOADN                            R14 0
       94 CALL                             R12 2 1
       95 DUPCLOSURE                       R13 K27 [PROTO_0]
       96 CAPTURE                          VAL R8
       97 CAPTURE                          VAL R7
       98 CAPTURE                          VAL R4
       99 CAPTURE                          VAL R1
      100 CAPTURE                          VAL R6
      101 CAPTURE                          VAL R9
      102 CAPTURE                          VAL R12
      103 SETTABLEKS                       R13 R11 K28 ["render"]
      105 JUMPIF                           R8 ; [+10]
      106 MOVE                             R13 R3
      107 DUPTABLE                         R14 K30 [{"Stylizer"}]
      108 GETTABLEKS                       R15 R2 K29 ["Stylizer"]
      110 SETTABLEKS                       R15 R14 K29 ["Stylizer"]
      112 CALL                             R13 1 1
      113 MOVE                             R14 R11
      114 CALL                             R13 1 1
      115 MOVE                             R11 R13
      116 RETURN                           R11 1
