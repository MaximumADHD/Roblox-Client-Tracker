PROTO_0:
        0 DUPTABLE                         R4 K1 [{"hovering"}]
        1 SETTABLEKS                       R1 R4 K0 ["hovering"]
        3 NAMECALL                         R2 R0 K2 ["setState"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 1
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R0 K2 ["state"]
        6 GETTABLEKS                       R2 R2 K3 ["hovering"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K4 ["OnClicked"]
       12 GETTABLEKS                       R4 R0 K0 ["props"]
       14 GETTABLEKS                       R4 R4 K5 ["Title"]
       16 GETTABLEKS                       R5 R0 K0 ["props"]
       18 GETTABLEKS                       R5 R5 K6 ["ShowError"]
       20 GETTABLEKS                       R6 R0 K0 ["props"]
       22 GETTABLEKS                       R6 R6 K7 ["ShowWarning"]
       24 GETTABLEKS                       R7 R0 K0 ["props"]
       26 GETTABLEKS                       R7 R7 K8 ["Selected"]
       28 OR                               R8 R2 R7
       29 GETUPVAL                         R9 0
       30 GETTABLEKS                       R9 R9 K9 ["createElement"]
       32 LOADK                            R10 K10 ["Frame"]
       33 NEWTABLE                         R11 8 0
       35 GETIMPORT                        R12 K13 [UDim2.new]
       37 LOADN                            R13 1
       38 LOADN                            R14 0
       39 LOADN                            R15 0
       40 LOADN                            R16 42
       41 CALL                             R12 4 1
       42 SETTABLEKS                       R12 R11 K14 ["Size"]
       44 JUMPIFNOT                        R8 ; [+5]
       45 GETTABLEKS                       R12 R1 K15 ["menuEntry"]
       47 GETTABLEKS                       R12 R12 K16 ["hover"]
       49 JUMPIF                           R12 ; [+4]
       50 GETTABLEKS                       R12 R1 K17 ["menuBar"]
       52 GETTABLEKS                       R12 R12 K18 ["backgroundColor"]
       54 SETTABLEKS                       R12 R11 K19 ["BackgroundColor3"]
       56 LOADN                            R12 0
       57 SETTABLEKS                       R12 R11 K20 ["BorderSizePixel"]
       59 GETUPVAL                         R12 0
       60 GETTABLEKS                       R12 R12 K21 ["Event"]
       62 GETTABLEKS                       R12 R12 K22 ["MouseEnter"]
       64 NEWCLOSURE                       R13 P0
       65 CAPTURE                          VAL R0
       66 SETTABLE                         R13 R11 R12
       67 GETUPVAL                         R12 0
       68 GETTABLEKS                       R12 R12 K21 ["Event"]
       70 GETTABLEKS                       R12 R12 K23 ["MouseLeave"]
       72 NEWCLOSURE                       R13 P1
       73 CAPTURE                          VAL R0
       74 SETTABLE                         R13 R11 R12
       75 DUPTABLE                         R12 K26 [{"Highlight", "Title", "Error"}]
       76 GETUPVAL                         R13 0
       77 GETTABLEKS                       R13 R13 K9 ["createElement"]
       79 LOADK                            R14 K10 ["Frame"]
       80 DUPTABLE                         R15 K31 [{["ZIndex"] = 1, ["Size"], ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["BackgroundTransparency"]}]
       81 GETIMPORT                        R16 K33 [UDim2.fromScale]
       83 LOADN                            R17 1
       84 LOADN                            R18 1
       85 CALL                             R16 2 1
       86 SETTABLEKS                       R16 R15 K14 ["Size"]
       88 GETTABLEKS                       R16 R1 K15 ["menuEntry"]
       90 GETTABLEKS                       R16 R16 K34 ["highlight"]
       92 SETTABLEKS                       R16 R15 K19 ["BackgroundColor3"]
       94 JUMPIFNOT                        R7 ; [+2]
       95 LOADN                            R16 0
       96 JUMP                             ; [+1]
       97 LOADN                            R16 1
       98 SETTABLEKS                       R16 R15 K30 ["BackgroundTransparency"]
      100 CALL                             R13 2 1
      101 SETTABLEKS                       R13 R12 K24 ["Highlight"]
      103 GETUPVAL                         R13 0
      104 GETTABLEKS                       R13 R13 K9 ["createElement"]
      106 LOADK                            R14 K35 ["TextButton"]
      107 NEWTABLE                         R15 16 0
      109 LOADN                            R16 2
      110 SETTABLEKS                       R16 R15 K27 ["ZIndex"]
      112 GETIMPORT                        R16 K13 [UDim2.new]
      114 LOADN                            R17 1
      115 LOADN                            R18 -15
      116 LOADN                            R19 1
      117 LOADN                            R20 0
      118 CALL                             R16 4 1
      119 SETTABLEKS                       R16 R15 K14 ["Size"]
      121 GETIMPORT                        R16 K37 [UDim2.fromOffset]
      123 LOADN                            R17 15
      124 LOADN                            R18 0
      125 CALL                             R16 2 1
      126 SETTABLEKS                       R16 R15 K38 ["Position"]
      128 LOADN                            R16 1
      129 SETTABLEKS                       R16 R15 K30 ["BackgroundTransparency"]
      131 LOADN                            R16 0
      132 SETTABLEKS                       R16 R15 K20 ["BorderSizePixel"]
      134 GETIMPORT                        R16 K42 [Enum.TextXAlignment.Left]
      136 SETTABLEKS                       R16 R15 K40 ["TextXAlignment"]
      138 GETIMPORT                        R16 K45 [Enum.TextYAlignment.Center]
      140 SETTABLEKS                       R16 R15 K43 ["TextYAlignment"]
      142 SETTABLEKS                       R4 R15 K46 ["Text"]
      144 JUMPIFNOT                        R7 ; [+7]
      145 GETTABLEKS                       R16 R1 K15 ["menuEntry"]
      147 GETTABLEKS                       R16 R16 K47 ["font"]
      149 GETTABLEKS                       R16 R16 K48 ["selected"]
      151 JUMPIF                           R16 ; [+6]
      152 GETTABLEKS                       R16 R1 K15 ["menuEntry"]
      154 GETTABLEKS                       R16 R16 K47 ["font"]
      156 GETTABLEKS                       R16 R16 K49 ["unselected"]
      158 SETTABLEKS                       R16 R15 K50 ["Font"]
      160 LOADN                            R16 24
      161 SETTABLEKS                       R16 R15 K51 ["TextSize"]
      163 GETTABLEKS                       R16 R1 K15 ["menuEntry"]
      165 GETTABLEKS                       R16 R16 K52 ["text"]
      167 SETTABLEKS                       R16 R15 K53 ["TextColor3"]
      169 GETUPVAL                         R16 0
      170 GETTABLEKS                       R16 R16 K21 ["Event"]
      172 GETTABLEKS                       R16 R16 K54 ["Activated"]
      174 SETTABLE                         R3 R15 R16
      175 CALL                             R13 2 1
      176 SETTABLEKS                       R13 R12 K5 ["Title"]
      178 GETUPVAL                         R13 0
      179 GETTABLEKS                       R13 R13 K9 ["createElement"]
      181 LOADK                            R14 K55 ["ImageLabel"]
      182 DUPTABLE                         R15 K60 [{["ZIndex"] = 3, ["Visible"], ["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Image"]}]
      183 MOVE                             R16 R5
      184 JUMPIF                           R16 ; [+3]
      185 MOVE                             R16 R6
      186 JUMPIF                           R16 ; [+1]
      187 LOADB                            R16 0
      188 SETTABLEKS                       R16 R15 K57 ["Visible"]
      190 GETIMPORT                        R16 K37 [UDim2.fromOffset]
      192 LOADN                            R17 18
      193 LOADN                            R18 18
      194 CALL                             R16 2 1
      195 SETTABLEKS                       R16 R15 K14 ["Size"]
      197 GETIMPORT                        R16 K13 [UDim2.new]
      199 LOADN                            R17 1
      200 LOADN                            R18 -12
      201 LOADK                            R19 K61 [0.5]
      202 LOADN                            R20 0
      203 CALL                             R16 4 1
      204 SETTABLEKS                       R16 R15 K38 ["Position"]
      206 GETIMPORT                        R16 K63 [Vector2.new]
      208 LOADN                            R17 1
      209 LOADK                            R18 K61 [0.5]
      210 CALL                             R16 2 1
      211 SETTABLEKS                       R16 R15 K58 ["AnchorPoint"]
      213 JUMPIFNOT                        R5 ; [+2]
      214 LOADK                            R16 K64 ["rbxasset://textures/GameSettings/ErrorIcon.png"]
      215 JUMP                             ; [+1]
      216 LOADK                            R16 K65 ["rbxasset://textures/GameSettings/Warning.png"]
      217 SETTABLEKS                       R16 R15 K59 ["Image"]
      219 CALL                             R13 2 1
      220 SETTABLEKS                       R13 R12 K25 ["Error"]
      222 CALL                             R9 3 -1
      223 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Roact"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Framework"]
       24 CALL                             R2 1 1
       25 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       27 GETTABLEKS                       R4 R3 K9 ["withContext"]
       29 GETTABLEKS                       R5 R1 K10 ["PureComponent"]
       31 LOADK                            R7 K11 ["MenuEntry"]
       32 NAMECALL                         R5 R5 K12 ["extend"]
       34 CALL                             R5 2 1
       35 DUPCLOSURE                       R6 K13 [PROTO_0]
       36 SETTABLEKS                       R6 R5 K14 ["mouseHoverChanged"]
       38 DUPCLOSURE                       R6 K15 [PROTO_3]
       39 CAPTURE                          VAL R1
       40 SETTABLEKS                       R6 R5 K16 ["render"]
       42 MOVE                             R6 R4
       43 DUPTABLE                         R7 K18 [{"Stylizer"}]
       44 GETTABLEKS                       R8 R3 K17 ["Stylizer"]
       46 SETTABLEKS                       R8 R7 K17 ["Stylizer"]
       48 CALL                             R6 1 1
       49 MOVE                             R7 R5
       50 CALL                             R6 1 1
       51 MOVE                             R5 R6
       52 RETURN                           R5 1
