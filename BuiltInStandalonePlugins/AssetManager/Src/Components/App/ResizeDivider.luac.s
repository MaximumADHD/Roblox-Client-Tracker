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
       82 GETTABLEKS                       R14 R1 K14 ["Size"]
       84 GETTABLEKS                       R14 R14 K15 ["Size_400"]
       86 DIVK                             R13 R14 K13 [2]
       87 GETUPVAL                         R14 1
       88 GETTABLEKS                       R14 R14 K16 ["createElement"]
       90 GETUPVAL                         R15 0
       91 GETTABLEKS                       R15 R15 K17 ["View"]
       93 DUPTABLE                         R16 K24 [{["LayoutOrder"], ["ZIndex"] = 10, ["Size"], ["tag"], ["onStateChanged"], ["stateLayer"]}]
       94 GETTABLEKS                       R17 R0 K18 ["LayoutOrder"]
       96 SETTABLEKS                       R17 R16 K18 ["LayoutOrder"]
       98 JUMPIFNOT                        R2 ; [+8]
       99 GETIMPORT                        R17 K26 [UDim2.new]
      101 LOADN                            R18 0
      102 MOVE                             R19 R13
      103 LOADN                            R20 1
      104 LOADN                            R21 0
      105 CALL                             R17 4 1
      106 JUMP                             ; [+7]
      107 GETIMPORT                        R17 K26 [UDim2.new]
      109 LOADN                            R18 1
      110 LOADN                            R19 0
      111 LOADN                            R20 0
      112 MOVE                             R21 R13
      113 CALL                             R17 4 1
      114 SETTABLEKS                       R17 R16 K14 ["Size"]
      116 JUMPIFNOT                        R2 ; [+2]
      117 LOADK                            R17 K27 ["align-x-left"]
      118 JUMP                             ; [+1]
      119 LOADK                            R17 K28 ["align-y-top"]
      120 SETTABLEKS                       R17 R16 K21 ["tag"]
      122 SETTABLEKS                       R9 R16 K22 ["onStateChanged"]
      124 DUPTABLE                         R17 K30 [{"affordance"}]
      125 GETUPVAL                         R18 0
      126 GETTABLEKS                       R18 R18 K3 ["Enums"]
      128 GETTABLEKS                       R18 R18 K31 ["StateLayerAffordance"]
      130 GETTABLEKS                       R18 R18 K32 ["None"]
      132 SETTABLEKS                       R18 R17 K29 ["affordance"]
      134 SETTABLEKS                       R17 R16 K23 ["stateLayer"]
      136 DUPTABLE                         R17 K35 [{"Divider", "Drag"}]
      137 JUMPIFNOT                        R8 ; [+11]
      138 GETUPVAL                         R18 1
      139 GETTABLEKS                       R18 R18 K16 ["createElement"]
      141 GETUPVAL                         R19 2
      142 DUPTABLE                         R20 K36 [{"orientation"}]
      143 GETTABLEKS                       R21 R0 K2 ["orientation"]
      145 SETTABLEKS                       R21 R20 K2 ["orientation"]
      147 CALL                             R18 2 1
      148 JUMP                             ; [+12]
      149 GETUPVAL                         R18 1
      150 GETTABLEKS                       R18 R18 K16 ["createElement"]
      152 GETUPVAL                         R19 0
      153 GETTABLEKS                       R19 R19 K33 ["Divider"]
      155 DUPTABLE                         R20 K36 [{"orientation"}]
      156 GETTABLEKS                       R21 R0 K2 ["orientation"]
      158 SETTABLEKS                       R21 R20 K2 ["orientation"]
      160 CALL                             R18 2 1
      161 SETTABLEKS                       R18 R17 K33 ["Divider"]
      163 GETUPVAL                         R18 1
      164 GETTABLEKS                       R18 R18 K16 ["createElement"]
      166 LOADK                            R19 K37 ["UIDragDetector"]
      167 NEWTABLE                         R20 8 0
      169 JUMPIFNOT                        R2 ; [+6]
      170 GETIMPORT                        R21 K39 [Vector2.new]
      172 LOADN                            R22 1
      173 LOADN                            R23 0
      174 CALL                             R21 2 1
      175 JUMP                             ; [+5]
      176 GETIMPORT                        R21 K39 [Vector2.new]
      178 LOADN                            R22 0
      179 LOADN                            R23 1
      180 CALL                             R21 2 1
      181 SETTABLEKS                       R21 R20 K40 ["DragAxis"]
      183 GETIMPORT                        R21 K44 [Enum.UIDragDetectorDragStyle.TranslateLine]
      185 SETTABLEKS                       R21 R20 K45 ["DragStyle"]
      187 GETIMPORT                        R21 K48 [Enum.UIDragDetectorResponseStyle.CustomOffset]
      189 SETTABLEKS                       R21 R20 K49 ["ResponseStyle"]
      191 GETUPVAL                         R21 1
      192 GETTABLEKS                       R21 R21 K50 ["Event"]
      194 GETTABLEKS                       R21 R21 K51 ["DragStart"]
      196 SETTABLE                         R11 R20 R21
      197 GETUPVAL                         R21 1
      198 GETTABLEKS                       R21 R21 K50 ["Event"]
      200 GETTABLEKS                       R21 R21 K52 ["DragContinue"]
      202 SETTABLE                         R10 R20 R21
      203 GETUPVAL                         R21 1
      204 GETTABLEKS                       R21 R21 K50 ["Event"]
      206 GETTABLEKS                       R21 R21 K53 ["DragEnd"]
      208 SETTABLE                         R12 R20 R21
      209 CALL                             R18 2 1
      210 SETTABLEKS                       R18 R17 K34 ["Drag"]
      212 CALL                             R14 3 -1
      213 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["Shared"]
       15 GETTABLEKS                       R2 R2 K9 ["CustomDividerHighlight"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K10 ["Packages"]
       22 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K10 ["Packages"]
       29 GETTABLEKS                       R4 R4 K12 ["React"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K13 [PROTO_4]
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R3
       35 CAPTURE                          VAL R1
       36 RETURN                           R4 1
