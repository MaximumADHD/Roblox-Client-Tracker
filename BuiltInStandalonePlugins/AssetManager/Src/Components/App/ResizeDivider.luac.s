PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["Enums"]
        5 GETTABLEKS                       R3 R3 K1 ["ControlState"]
        7 GETTABLEKS                       R3 R3 K2 ["Hover"]
        9 JUMPIFEQ                         R0 R3 ; [+12]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K0 ["Enums"]
       14 GETTABLEKS                       R3 R3 K1 ["ControlState"]
       16 GETTABLEKS                       R3 R3 K3 ["Pressed"]
       18 JUMPIFEQ                         R0 R3 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+5]
        2 GETTABLEKS                       R2 R0 K0 ["DragUDim2"]
        4 GETTABLEKS                       R2 R2 K1 ["X"]
        6 JUMP                             ; [+4]
        7 GETTABLEKS                       R2 R0 K0 ["DragUDim2"]
        9 GETTABLEKS                       R2 R2 K2 ["Y"]
       11 GETTABLEKS                       R4 R2 K3 ["Offset"]
       13 GETUPVAL                         R5 1
       14 GETTABLEKS                       R5 R5 K4 ["current"]
       16 GETTABLEKS                       R5 R5 K3 ["Offset"]
       18 SUB                              R3 R4 R5
       19 GETUPVAL                         R4 1
       20 SETTABLEKS                       R2 R4 K4 ["current"]
       22 GETUPVAL                         R4 2
       23 GETTABLEKS                       R4 R4 K5 ["OnResize"]
       25 MOVE                             R5 R3
       26 CALL                             R4 1 0
       27 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 LOADB                            R3 1
        2 CALL                             R2 1 0
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 MOVE                             R4 R1
        6 CALL                             R2 2 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETIMPORT                        R3 K2 [UDim.new]
        3 CALL                             R3 0 1
        4 SETTABLEKS                       R3 R2 K3 ["current"]
        6 GETUPVAL                         R2 1
        7 LOADB                            R3 0
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETTABLEKS                       R3 R0 K2 ["orientation"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K3 ["Enums"]
       11 GETTABLEKS                       R4 R4 K4 ["Orientation"]
       13 GETTABLEKS                       R4 R4 K5 ["Vertical"]
       15 JUMPIFEQ                         R3 R4 ; [+2]
       17 LOADB                            R2 0 +1
       18 LOADB                            R2 1
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K6 ["useRef"]
       22 GETIMPORT                        R4 K9 [UDim.new]
       24 CALL                             R4 0 -1
       25 CALL                             R3 -1 1
       26 GETUPVAL                         R4 1
       27 GETTABLEKS                       R4 R4 K10 ["useState"]
       29 LOADB                            R5 0
       30 CALL                             R4 1 2
       31 GETUPVAL                         R6 1
       32 GETTABLEKS                       R6 R6 K10 ["useState"]
       34 LOADB                            R7 0
       35 CALL                             R6 1 2
       36 OR                               R8 R4 R6
       37 GETUPVAL                         R9 1
       38 GETTABLEKS                       R9 R9 K11 ["useCallback"]
       40 NEWCLOSURE                       R10 P0
       41 CAPTURE                          VAL R5
       42 CAPTURE                          UPVAL U0
       43 NEWTABLE                         R11 0 0
       45 CALL                             R9 2 1
       46 GETUPVAL                         R10 1
       47 GETTABLEKS                       R10 R10 K11 ["useCallback"]
       49 NEWCLOSURE                       R11 P1
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R0
       53 NEWTABLE                         R12 0 2
       55 MOVE                             R13 R2
       56 GETTABLEKS                       R14 R0 K12 ["OnResize"]
       58 SETLIST                          R12 R13 2 [1]
       60 CALL                             R10 2 1
       61 GETUPVAL                         R11 1
       62 GETTABLEKS                       R11 R11 K11 ["useCallback"]
       64 NEWCLOSURE                       R12 P2
       65 CAPTURE                          VAL R7
       66 CAPTURE                          VAL R10
       67 NEWTABLE                         R13 0 1
       69 MOVE                             R14 R10
       70 SETLIST                          R13 R14 1 [1]
       72 CALL                             R11 2 1
       73 GETUPVAL                         R12 1
       74 GETTABLEKS                       R12 R12 K11 ["useCallback"]
       76 NEWCLOSURE                       R13 P3
       77 CAPTURE                          VAL R3
       78 CAPTURE                          VAL R7
       79 NEWTABLE                         R14 0 0
       81 CALL                             R12 2 1
       82 GETTABLEKS                       R13 R1 K13 ["Size"]
       84 GETTABLEKS                       R13 R13 K14 ["Size_400"]
       86 GETUPVAL                         R14 1
       87 GETTABLEKS                       R14 R14 K15 ["createElement"]
       89 GETUPVAL                         R15 0
       90 GETTABLEKS                       R15 R15 K16 ["View"]
       92 DUPTABLE                         R16 K24 [{["LayoutOrder"], ["ZIndex"] = 10, ["Size"], ["Position"], ["tag"], ["onStateChanged"], ["stateLayer"]}]
       93 GETTABLEKS                       R17 R0 K17 ["LayoutOrder"]
       95 SETTABLEKS                       R17 R16 K17 ["LayoutOrder"]
       97 JUMPIFNOT                        R2 ; [+8]
       98 GETIMPORT                        R17 K26 [UDim2.new]
      100 LOADN                            R18 0
      101 MOVE                             R19 R13
      102 LOADN                            R20 1
      103 LOADN                            R21 0
      104 CALL                             R17 4 1
      105 JUMP                             ; [+7]
      106 GETIMPORT                        R17 K26 [UDim2.new]
      108 LOADN                            R18 1
      109 LOADN                            R19 0
      110 LOADN                            R20 0
      111 MOVE                             R21 R13
      112 CALL                             R17 4 1
      113 SETTABLEKS                       R17 R16 K13 ["Size"]
      115 JUMPIFNOT                        R2 ; [+7]
      116 GETIMPORT                        R17 K28 [UDim2.fromOffset]
      118 MINUS                            R19 R13
      119 DIVK                             R18 R19 K29 [2]
      120 LOADN                            R19 0
      121 CALL                             R17 2 1
      122 JUMP                             ; [+6]
      123 GETIMPORT                        R17 K28 [UDim2.fromOffset]
      125 LOADN                            R18 0
      126 MINUS                            R20 R13
      127 DIVK                             R19 R20 K29 [2]
      128 CALL                             R17 2 1
      129 SETTABLEKS                       R17 R16 K20 ["Position"]
      131 JUMPIFNOT                        R2 ; [+2]
      132 LOADK                            R17 K30 ["align-x-center"]
      133 JUMP                             ; [+1]
      134 LOADK                            R17 K31 ["align-y-center"]
      135 SETTABLEKS                       R17 R16 K21 ["tag"]
      137 SETTABLEKS                       R9 R16 K22 ["onStateChanged"]
      139 DUPTABLE                         R17 K33 [{"affordance"}]
      140 GETUPVAL                         R18 0
      141 GETTABLEKS                       R18 R18 K3 ["Enums"]
      143 GETTABLEKS                       R18 R18 K34 ["StateLayerAffordance"]
      145 GETTABLEKS                       R18 R18 K35 ["None"]
      147 SETTABLEKS                       R18 R17 K32 ["affordance"]
      149 SETTABLEKS                       R17 R16 K23 ["stateLayer"]
      151 DUPTABLE                         R17 K38 [{"Divider", "Drag"}]
      152 JUMPIFNOT                        R8 ; [+11]
      153 GETUPVAL                         R18 1
      154 GETTABLEKS                       R18 R18 K15 ["createElement"]
      156 GETUPVAL                         R19 2
      157 DUPTABLE                         R20 K39 [{"orientation"}]
      158 GETTABLEKS                       R21 R0 K2 ["orientation"]
      160 SETTABLEKS                       R21 R20 K2 ["orientation"]
      162 CALL                             R18 2 1
      163 JUMP                             ; [+12]
      164 GETUPVAL                         R18 1
      165 GETTABLEKS                       R18 R18 K15 ["createElement"]
      167 GETUPVAL                         R19 0
      168 GETTABLEKS                       R19 R19 K36 ["Divider"]
      170 DUPTABLE                         R20 K39 [{"orientation"}]
      171 GETTABLEKS                       R21 R0 K2 ["orientation"]
      173 SETTABLEKS                       R21 R20 K2 ["orientation"]
      175 CALL                             R18 2 1
      176 SETTABLEKS                       R18 R17 K36 ["Divider"]
      178 GETUPVAL                         R18 1
      179 GETTABLEKS                       R18 R18 K15 ["createElement"]
      181 LOADK                            R19 K40 ["UIDragDetector"]
      182 NEWTABLE                         R20 8 0
      184 JUMPIFNOT                        R2 ; [+6]
      185 GETIMPORT                        R21 K42 [Vector2.new]
      187 LOADN                            R22 1
      188 LOADN                            R23 0
      189 CALL                             R21 2 1
      190 JUMP                             ; [+5]
      191 GETIMPORT                        R21 K42 [Vector2.new]
      193 LOADN                            R22 0
      194 LOADN                            R23 1
      195 CALL                             R21 2 1
      196 SETTABLEKS                       R21 R20 K43 ["DragAxis"]
      198 GETIMPORT                        R21 K47 [Enum.UIDragDetectorDragStyle.TranslateLine]
      200 SETTABLEKS                       R21 R20 K48 ["DragStyle"]
      202 GETIMPORT                        R21 K51 [Enum.UIDragDetectorResponseStyle.CustomOffset]
      204 SETTABLEKS                       R21 R20 K52 ["ResponseStyle"]
      206 GETUPVAL                         R21 1
      207 GETTABLEKS                       R21 R21 K53 ["Event"]
      209 GETTABLEKS                       R21 R21 K54 ["DragStart"]
      211 SETTABLE                         R11 R20 R21
      212 GETUPVAL                         R21 1
      213 GETTABLEKS                       R21 R21 K53 ["Event"]
      215 GETTABLEKS                       R21 R21 K55 ["DragContinue"]
      217 SETTABLE                         R10 R20 R21
      218 GETUPVAL                         R21 1
      219 GETTABLEKS                       R21 R21 K53 ["Event"]
      221 GETTABLEKS                       R21 R21 K56 ["DragEnd"]
      223 SETTABLE                         R12 R20 R21
      224 CALL                             R18 2 1
      225 SETTABLEKS                       R18 R17 K37 ["Drag"]
      227 CALL                             R14 3 -1
      228 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Components"]
       27 GETTABLEKS                       R4 R4 K11 ["Shared"]
       29 GETTABLEKS                       R4 R4 K12 ["CustomDividerHighlight"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K13 [PROTO_4]
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R3
       36 RETURN                           R4 1
