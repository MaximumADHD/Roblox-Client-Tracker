PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createElement"]
        3 LOADK                            R3 K1 ["ScrollingFrame"]
        4 DUPTABLE                         R4 K11 [{["Size"], ["ScrollingEnabled"] = True, ["CanvasSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ScrollBarThickness"] = 0}]
        5 GETIMPORT                        R5 K14 [UDim2.fromScale]
        7 LOADN                            R6 1
        8 LOADN                            R7 1
        9 CALL                             R5 2 1
       10 SETTABLEKS                       R5 R4 K2 ["Size"]
       12 GETIMPORT                        R5 K14 [UDim2.fromScale]
       14 LOADN                            R6 1
       15 LOADN                            R7 1
       16 CALL                             R5 2 1
       17 SETTABLEKS                       R5 R4 K5 ["CanvasSize"]
       19 MOVE                             R5 R1
       20 CALL                             R2 3 -1
       21 RETURN                           R2 -1

PROTO_1:
        0 DUPTABLE                         R3 K1 [{"ScrollBlocker"}]
        1 NAMECALL                         R4 R0 K2 ["getScrollBlocker"]
        3 CALL                             R4 1 1
        4 SETTABLEKS                       R4 R3 K0 ["ScrollBlocker"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["createElement"]
        9 LOADK                            R5 K4 ["Frame"]
       10 DUPTABLE                         R6 K11 [{["ZIndex"] = 10, ["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
       11 GETIMPORT                        R7 K14 [UDim2.new]
       13 LOADN                            R8 0
       14 LOADN                            R9 0
       15 LOADN                            R10 0
       16 LOADN                            R11 0
       17 CALL                             R7 4 1
       18 SETTABLEKS                       R7 R6 K7 ["Position"]
       20 GETIMPORT                        R7 K16 [UDim2.fromScale]
       22 LOADN                            R8 1
       23 LOADN                            R9 1
       24 CALL                             R7 2 1
       25 SETTABLEKS                       R7 R6 K8 ["Size"]
       27 DUPTABLE                         R7 K22 [{"Top", "Left", "Right", "Bottom", "Content"}]
       28 GETUPVAL                         R8 0
       29 GETTABLEKS                       R8 R8 K3 ["createElement"]
       31 LOADK                            R9 K23 ["ImageButton"]
       32 NEWTABLE                         R10 8 0
       34 LOADB                            R11 0
       35 SETTABLEKS                       R11 R10 K24 ["AutoButtonColor"]
       37 LOADN                            R11 1
       38 SETTABLEKS                       R11 R10 K9 ["BackgroundTransparency"]
       40 GETIMPORT                        R11 K14 [UDim2.new]
       42 LOADN                            R12 0
       43 LOADN                            R13 0
       44 LOADN                            R14 0
       45 LOADN                            R15 0
       46 CALL                             R11 4 1
       47 SETTABLEKS                       R11 R10 K7 ["Position"]
       49 GETIMPORT                        R11 K14 [UDim2.new]
       51 LOADN                            R12 1
       52 LOADN                            R13 0
       53 LOADN                            R14 0
       54 GETTABLEKS                       R15 R1 K25 ["Y"]
       56 CALL                             R11 4 1
       57 SETTABLEKS                       R11 R10 K8 ["Size"]
       59 GETUPVAL                         R11 0
       60 GETTABLEKS                       R11 R11 K26 ["Event"]
       62 GETTABLEKS                       R11 R11 K27 ["Activated"]
       64 GETTABLEKS                       R13 R0 K28 ["props"]
       66 GETUPVAL                         R14 0
       67 GETTABLEKS                       R14 R14 K26 ["Event"]
       69 GETTABLEKS                       R14 R14 K27 ["Activated"]
       71 GETTABLE                         R12 R13 R14
       72 SETTABLE                         R12 R10 R11
       73 MOVE                             R11 R3
       74 CALL                             R8 3 1
       75 SETTABLEKS                       R8 R7 K17 ["Top"]
       77 GETUPVAL                         R8 0
       78 GETTABLEKS                       R8 R8 K3 ["createElement"]
       80 LOADK                            R9 K23 ["ImageButton"]
       81 NEWTABLE                         R10 8 0
       83 LOADB                            R11 0
       84 SETTABLEKS                       R11 R10 K24 ["AutoButtonColor"]
       86 LOADN                            R11 1
       87 SETTABLEKS                       R11 R10 K9 ["BackgroundTransparency"]
       89 GETIMPORT                        R11 K30 [UDim2.fromOffset]
       91 LOADN                            R12 0
       92 GETTABLEKS                       R13 R1 K25 ["Y"]
       94 CALL                             R11 2 1
       95 SETTABLEKS                       R11 R10 K7 ["Position"]
       97 GETIMPORT                        R11 K30 [UDim2.fromOffset]
       99 GETTABLEKS                       R12 R1 K31 ["X"]
      101 GETTABLEKS                       R13 R2 K25 ["Y"]
      103 CALL                             R11 2 1
      104 SETTABLEKS                       R11 R10 K8 ["Size"]
      106 GETUPVAL                         R11 0
      107 GETTABLEKS                       R11 R11 K26 ["Event"]
      109 GETTABLEKS                       R11 R11 K27 ["Activated"]
      111 GETTABLEKS                       R13 R0 K28 ["props"]
      113 GETUPVAL                         R14 0
      114 GETTABLEKS                       R14 R14 K26 ["Event"]
      116 GETTABLEKS                       R14 R14 K27 ["Activated"]
      118 GETTABLE                         R12 R13 R14
      119 SETTABLE                         R12 R10 R11
      120 MOVE                             R11 R3
      121 CALL                             R8 3 1
      122 SETTABLEKS                       R8 R7 K18 ["Left"]
      124 GETUPVAL                         R8 0
      125 GETTABLEKS                       R8 R8 K3 ["createElement"]
      127 LOADK                            R9 K23 ["ImageButton"]
      128 NEWTABLE                         R10 8 0
      130 LOADB                            R11 0
      131 SETTABLEKS                       R11 R10 K24 ["AutoButtonColor"]
      133 LOADN                            R11 1
      134 SETTABLEKS                       R11 R10 K9 ["BackgroundTransparency"]
      136 GETIMPORT                        R11 K30 [UDim2.fromOffset]
      138 GETTABLEKS                       R13 R1 K31 ["X"]
      140 GETTABLEKS                       R14 R2 K31 ["X"]
      142 ADD                              R12 R13 R14
      143 GETTABLEKS                       R13 R1 K25 ["Y"]
      145 CALL                             R11 2 1
      146 SETTABLEKS                       R11 R10 K7 ["Position"]
      148 GETIMPORT                        R11 K14 [UDim2.new]
      150 LOADN                            R12 1
      151 GETTABLEKS                       R15 R1 K31 ["X"]
      153 GETTABLEKS                       R16 R2 K31 ["X"]
      155 ADD                              R14 R15 R16
      156 MINUS                            R13 R14
      157 LOADN                            R14 0
      158 GETTABLEKS                       R15 R2 K25 ["Y"]
      160 CALL                             R11 4 1
      161 SETTABLEKS                       R11 R10 K8 ["Size"]
      163 GETUPVAL                         R11 0
      164 GETTABLEKS                       R11 R11 K26 ["Event"]
      166 GETTABLEKS                       R11 R11 K27 ["Activated"]
      168 GETTABLEKS                       R13 R0 K28 ["props"]
      170 GETUPVAL                         R14 0
      171 GETTABLEKS                       R14 R14 K26 ["Event"]
      173 GETTABLEKS                       R14 R14 K27 ["Activated"]
      175 GETTABLE                         R12 R13 R14
      176 SETTABLE                         R12 R10 R11
      177 MOVE                             R11 R3
      178 CALL                             R8 3 1
      179 SETTABLEKS                       R8 R7 K19 ["Right"]
      181 GETUPVAL                         R8 0
      182 GETTABLEKS                       R8 R8 K3 ["createElement"]
      184 LOADK                            R9 K23 ["ImageButton"]
      185 NEWTABLE                         R10 8 0
      187 LOADB                            R11 0
      188 SETTABLEKS                       R11 R10 K24 ["AutoButtonColor"]
      190 LOADN                            R11 1
      191 SETTABLEKS                       R11 R10 K9 ["BackgroundTransparency"]
      193 GETIMPORT                        R11 K30 [UDim2.fromOffset]
      195 LOADN                            R12 0
      196 GETTABLEKS                       R14 R1 K25 ["Y"]
      198 GETTABLEKS                       R15 R2 K25 ["Y"]
      200 ADD                              R13 R14 R15
      201 CALL                             R11 2 1
      202 SETTABLEKS                       R11 R10 K7 ["Position"]
      204 GETIMPORT                        R11 K14 [UDim2.new]
      206 LOADN                            R12 1
      207 LOADN                            R13 0
      208 LOADN                            R14 1
      209 GETTABLEKS                       R17 R1 K25 ["Y"]
      211 GETTABLEKS                       R18 R2 K25 ["Y"]
      213 ADD                              R16 R17 R18
      214 MINUS                            R15 R16
      215 CALL                             R11 4 1
      216 SETTABLEKS                       R11 R10 K8 ["Size"]
      218 GETUPVAL                         R11 0
      219 GETTABLEKS                       R11 R11 K26 ["Event"]
      221 GETTABLEKS                       R11 R11 K27 ["Activated"]
      223 GETTABLEKS                       R13 R0 K28 ["props"]
      225 GETUPVAL                         R14 0
      226 GETTABLEKS                       R14 R14 K26 ["Event"]
      228 GETTABLEKS                       R14 R14 K27 ["Activated"]
      230 GETTABLE                         R12 R13 R14
      231 SETTABLE                         R12 R10 R11
      232 MOVE                             R11 R3
      233 CALL                             R8 3 1
      234 SETTABLEKS                       R8 R7 K20 ["Bottom"]
      236 GETUPVAL                         R8 0
      237 GETTABLEKS                       R8 R8 K3 ["createElement"]
      239 LOADK                            R9 K4 ["Frame"]
      240 DUPTABLE                         R10 K32 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      241 GETIMPORT                        R11 K14 [UDim2.new]
      243 LOADN                            R12 0
      244 LOADN                            R13 0
      245 LOADN                            R14 0
      246 LOADN                            R15 0
      247 CALL                             R11 4 1
      248 SETTABLEKS                       R11 R10 K7 ["Position"]
      250 GETIMPORT                        R11 K16 [UDim2.fromScale]
      252 LOADN                            R12 1
      253 LOADN                            R13 1
      254 CALL                             R11 2 1
      255 SETTABLEKS                       R11 R10 K8 ["Size"]
      257 GETTABLEKS                       R12 R0 K28 ["props"]
      259 GETUPVAL                         R13 0
      260 GETTABLEKS                       R13 R13 K33 ["Children"]
      262 GETTABLE                         R11 R12 R13
      263 CALL                             R8 3 1
      264 SETTABLEKS                       R8 R7 K21 ["Content"]
      266 CALL                             R4 3 -1
      267 RETURN                           R4 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 LOADK                            R2 K1 ["ImageButton"]
        4 NEWTABLE                         R3 8 0
        6 LOADN                            R4 10
        7 SETTABLEKS                       R4 R3 K2 ["ZIndex"]
        9 GETIMPORT                        R4 K5 [UDim2.new]
       11 LOADN                            R5 0
       12 LOADN                            R6 0
       13 LOADN                            R7 0
       14 LOADN                            R8 0
       15 CALL                             R4 4 1
       16 SETTABLEKS                       R4 R3 K6 ["Position"]
       18 GETIMPORT                        R4 K8 [UDim2.fromScale]
       20 LOADN                            R5 1
       21 LOADN                            R6 1
       22 CALL                             R4 2 1
       23 SETTABLEKS                       R4 R3 K9 ["Size"]
       25 LOADN                            R4 1
       26 SETTABLEKS                       R4 R3 K10 ["BackgroundTransparency"]
       28 LOADB                            R4 0
       29 SETTABLEKS                       R4 R3 K11 ["AutoButtonColor"]
       31 GETUPVAL                         R4 0
       32 GETTABLEKS                       R4 R4 K12 ["Event"]
       34 GETTABLEKS                       R4 R4 K13 ["Activated"]
       36 GETTABLEKS                       R6 R0 K14 ["props"]
       38 GETUPVAL                         R7 0
       39 GETTABLEKS                       R7 R7 K12 ["Event"]
       41 GETTABLEKS                       R7 R7 K13 ["Activated"]
       43 GETTABLE                         R5 R6 R7
       44 SETTABLE                         R5 R3 R4
       45 DUPTABLE                         R4 K16 [{"ScrollBlocker"}]
       46 GETTABLEKS                       R8 R0 K14 ["props"]
       48 GETUPVAL                         R9 0
       49 GETTABLEKS                       R9 R9 K17 ["Children"]
       51 GETTABLE                         R7 R8 R9
       52 NAMECALL                         R5 R0 K18 ["getScrollBlocker"]
       54 CALL                             R5 2 1
       55 SETTABLEKS                       R5 R4 K15 ["ScrollBlocker"]
       57 CALL                             R1 3 -1
       58 RETURN                           R1 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Modal"]
        4 GETTABLEKS                       R2 R2 K2 ["modalTarget"]
        6 GETTABLEKS                       R3 R1 K3 ["windowPosition"]
        8 JUMPIF                           R3 ; [+7]
        9 GETIMPORT                        R3 K6 [UDim2.new]
       11 LOADN                            R4 0
       12 LOADN                            R5 0
       13 LOADN                            R6 0
       14 LOADN                            R7 0
       15 CALL                             R3 4 1
       16 GETTABLEKS                       R4 R1 K7 ["windowSize"]
       18 LOADNIL                          R5
       19 JUMPIFNOT                        R4 ; [+7]
       20 MOVE                             R8 R3
       21 MOVE                             R9 R4
       22 NAMECALL                         R6 R0 K8 ["getClickDetectFrameWithWindow"]
       24 CALL                             R6 3 1
       25 MOVE                             R5 R6
       26 JUMP                             ; [+4]
       27 NAMECALL                         R6 R0 K9 ["getClickDetectFrame"]
       29 CALL                             R6 1 1
       30 MOVE                             R5 R6
       31 MOVE                             R6 R2
       32 JUMPIFNOT                        R6 ; [+13]
       33 GETUPVAL                         R6 0
       34 GETTABLEKS                       R6 R6 K10 ["createElement"]
       36 GETUPVAL                         R7 0
       37 GETTABLEKS                       R7 R7 K11 ["Portal"]
       39 DUPTABLE                         R8 K13 [{"target"}]
       40 SETTABLEKS                       R2 R8 K12 ["target"]
       42 DUPTABLE                         R9 K15 [{"ClickEventDetectFrame"}]
       43 SETTABLEKS                       R5 R9 K14 ["ClickEventDetectFrame"]
       45 CALL                             R6 3 1
       46 RETURN                           R6 1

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
       21 GETTABLEKS                       R3 R3 K8 ["ContextServices"]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETIMPORT                        R5 K5 [require]
       29 GETTABLEKS                       R6 R0 K9 ["Src"]
       31 GETTABLEKS                       R6 R6 K8 ["ContextServices"]
       33 GETTABLEKS                       R6 R6 K11 ["ModalContext"]
       35 CALL                             R5 1 1
       36 GETTABLEKS                       R6 R3 K12 ["withContext"]
       38 GETTABLEKS                       R7 R2 K13 ["PureComponent"]
       40 LOADK                            R9 K14 ["ClickEventDetectFrame"]
       41 NAMECALL                         R7 R7 K15 ["extend"]
       43 CALL                             R7 2 1
       44 DUPCLOSURE                       R8 K16 [PROTO_0]
       45 CAPTURE                          VAL R2
       46 SETTABLEKS                       R8 R7 K17 ["getScrollBlocker"]
       48 DUPCLOSURE                       R8 K18 [PROTO_1]
       49 CAPTURE                          VAL R2
       50 SETTABLEKS                       R8 R7 K19 ["getClickDetectFrameWithWindow"]
       52 DUPCLOSURE                       R8 K20 [PROTO_2]
       53 CAPTURE                          VAL R2
       54 SETTABLEKS                       R8 R7 K21 ["getClickDetectFrame"]
       56 DUPCLOSURE                       R8 K22 [PROTO_3]
       57 CAPTURE                          VAL R2
       58 SETTABLEKS                       R8 R7 K23 ["render"]
       60 MOVE                             R8 R6
       61 DUPTABLE                         R9 K25 [{"Modal"}]
       62 SETTABLEKS                       R5 R9 K24 ["Modal"]
       64 CALL                             R8 1 1
       65 MOVE                             R9 R7
       66 CALL                             R8 1 1
       67 MOVE                             R7 R8
       68 RETURN                           R7 1
