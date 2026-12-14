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
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["LayoutController"]
        4 NAMECALL                         R2 R2 K1 ["getColumnWidths"]
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K2 ["Index"]
       10 GETTABLE                         R1 R2 R3
       11 GETTABLEKS                       R1 R1 K3 ["Offset"]
       13 SETTABLEKS                       R1 R0 K4 ["current"]
       15 GETUPVAL                         R0 2
       16 LOADB                            R1 1
       17 CALL                             R0 1 0
       18 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["LayoutController"]
        5 NAMECALL                         R2 R2 K4 ["getColumnWidths"]
        7 CALL                             R2 1 -1
        8 CALL                             R1 -1 1
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K5 ["MinColumnSize"]
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K6 ["current"]
       15 GETTABLEKS                       R6 R0 K7 ["DragUDim2"]
       17 GETTABLEKS                       R6 R6 K8 ["X"]
       19 GETTABLEKS                       R6 R6 K9 ["Offset"]
       21 ADD                              R4 R5 R6
       22 FASTCALL2                        MATH_MAX R3 R4 ; [+3]
       24 GETIMPORT                        R2 K12 [math.max]
       26 CALL                             R2 2 1
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K13 ["Index"]
       30 GETIMPORT                        R4 K16 [UDim.new]
       32 LOADN                            R5 0
       33 MOVE                             R6 R2
       34 CALL                             R4 2 1
       35 SETTABLE                         R4 R1 R3
       36 GETUPVAL                         R3 0
       37 GETTABLEKS                       R3 R3 K3 ["LayoutController"]
       39 MOVE                             R5 R1
       40 NAMECALL                         R3 R3 K17 ["setColumnWidths"]
       42 CALL                             R3 2 0
       43 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useRef"]
        3 LOADN                            R2 0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["useState"]
        8 LOADB                            R3 0
        9 CALL                             R2 1 2
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K1 ["useState"]
       13 LOADB                            R5 0
       14 CALL                             R4 1 2
       15 OR                               R6 R2 R4
       16 NEWCLOSURE                       R7 P0
       17 CAPTURE                          VAL R3
       18 CAPTURE                          UPVAL U1
       19 NEWCLOSURE                       R8 P1
       20 CAPTURE                          VAL R1
       21 CAPTURE                          VAL R0
       22 CAPTURE                          VAL R5
       23 NEWCLOSURE                       R9 P2
       24 CAPTURE                          VAL R5
       25 NEWCLOSURE                       R10 P3
       26 CAPTURE                          VAL R0
       27 CAPTURE                          VAL R1
       28 GETUPVAL                         R11 0
       29 GETTABLEKS                       R11 R11 K2 ["createElement"]
       31 LOADK                            R12 K3 ["UIDragDetector"]
       32 NEWTABLE                         R13 8 0
       34 GETIMPORT                        R14 K6 [Vector2.new]
       36 LOADN                            R15 1
       37 LOADN                            R16 0
       38 CALL                             R14 2 1
       39 SETTABLEKS                       R14 R13 K7 ["DragAxis"]
       41 GETIMPORT                        R14 K11 [Enum.UIDragDetectorDragStyle.TranslateLine]
       43 SETTABLEKS                       R14 R13 K12 ["DragStyle"]
       45 GETIMPORT                        R14 K15 [Enum.UIDragDetectorResponseStyle.CustomOffset]
       47 SETTABLEKS                       R14 R13 K16 ["ResponseStyle"]
       49 GETUPVAL                         R14 0
       50 GETTABLEKS                       R14 R14 K17 ["Event"]
       52 GETTABLEKS                       R14 R14 K18 ["DragStart"]
       54 SETTABLE                         R8 R13 R14
       55 GETUPVAL                         R14 0
       56 GETTABLEKS                       R14 R14 K17 ["Event"]
       58 GETTABLEKS                       R14 R14 K19 ["DragContinue"]
       60 SETTABLE                         R10 R13 R14
       61 GETUPVAL                         R14 0
       62 GETTABLEKS                       R14 R14 K17 ["Event"]
       64 GETTABLEKS                       R14 R14 K20 ["DragEnd"]
       66 SETTABLE                         R9 R13 R14
       67 CALL                             R11 2 1
       68 GETUPVAL                         R12 0
       69 GETTABLEKS                       R12 R12 K2 ["createElement"]
       71 GETUPVAL                         R13 1
       72 GETTABLEKS                       R13 R13 K21 ["View"]
       74 DUPTABLE                         R14 K27 [{"LayoutOrder", "Size", "onStateChanged", "stateLayer", "testId"}]
       75 GETTABLEKS                       R15 R0 K22 ["LayoutOrder"]
       77 SETTABLEKS                       R15 R14 K22 ["LayoutOrder"]
       79 GETIMPORT                        R15 K29 [UDim2.new]
       81 LOADN                            R16 0
       82 LOADN                            R17 6
       83 LOADN                            R18 1
       84 LOADN                            R19 0
       85 CALL                             R15 4 1
       86 SETTABLEKS                       R15 R14 K23 ["Size"]
       88 SETTABLEKS                       R7 R14 K24 ["onStateChanged"]
       90 DUPTABLE                         R15 K31 [{"affordance"}]
       91 GETUPVAL                         R16 1
       92 GETTABLEKS                       R16 R16 K32 ["Enums"]
       94 GETTABLEKS                       R16 R16 K33 ["StateLayerAffordance"]
       96 GETTABLEKS                       R16 R16 K34 ["None"]
       98 SETTABLEKS                       R16 R15 K30 ["affordance"]
      100 SETTABLEKS                       R15 R14 K25 ["stateLayer"]
      102 LOADK                            R15 K35 ["column-resize-handle-%*"]
      103 GETTABLEKS                       R17 R0 K36 ["Index"]
      105 NAMECALL                         R15 R15 K37 ["format"]
      107 CALL                             R15 2 1
      108 SETTABLEKS                       R15 R14 K26 ["testId"]
      110 DUPTABLE                         R15 K40 [{"DividerContainer", "Drag"}]
      111 GETUPVAL                         R16 0
      112 GETTABLEKS                       R16 R16 K2 ["createElement"]
      114 GETUPVAL                         R17 1
      115 GETTABLEKS                       R17 R17 K21 ["View"]
      117 DUPTABLE                         R18 K43 [{["tag"] = "align-x-center align-y-center size-full"}]
      118 DUPTABLE                         R19 K45 [{"DividerHighlight"}]
      119 JUMPIFNOT                        R6 ; [+24]
      120 GETUPVAL                         R20 0
      121 GETTABLEKS                       R20 R20 K2 ["createElement"]
      123 GETUPVAL                         R21 2
      124 DUPTABLE                         R22 K47 [{"orientation", "testId"}]
      125 GETUPVAL                         R23 1
      126 GETTABLEKS                       R23 R23 K32 ["Enums"]
      128 GETTABLEKS                       R23 R23 K48 ["DividerOrientation"]
      130 GETTABLEKS                       R23 R23 K49 ["Vertical"]
      132 SETTABLEKS                       R23 R22 K46 ["orientation"]
      134 LOADK                            R23 K50 ["column-resize-handle-highlight-%*"]
      135 GETTABLEKS                       R25 R0 K36 ["Index"]
      137 NAMECALL                         R23 R23 K37 ["format"]
      139 CALL                             R23 2 1
      140 SETTABLEKS                       R23 R22 K26 ["testId"]
      142 CALL                             R20 2 1
      143 JUMP                             ; [+26]
      144 GETUPVAL                         R20 0
      145 GETTABLEKS                       R20 R20 K2 ["createElement"]
      147 GETUPVAL                         R21 1
      148 GETTABLEKS                       R21 R21 K51 ["Divider"]
      150 DUPTABLE                         R22 K53 [{"orientation", "variant"}]
      151 GETUPVAL                         R23 1
      152 GETTABLEKS                       R23 R23 K32 ["Enums"]
      154 GETTABLEKS                       R23 R23 K48 ["DividerOrientation"]
      156 GETTABLEKS                       R23 R23 K49 ["Vertical"]
      158 SETTABLEKS                       R23 R22 K46 ["orientation"]
      160 GETUPVAL                         R23 1
      161 GETTABLEKS                       R23 R23 K32 ["Enums"]
      163 GETTABLEKS                       R23 R23 K54 ["DividerVariant"]
      165 GETTABLEKS                       R23 R23 K55 ["Default"]
      167 SETTABLEKS                       R23 R22 K52 ["variant"]
      169 CALL                             R20 2 1
      170 SETTABLEKS                       R20 R19 K44 ["DividerHighlight"]
      172 CALL                             R16 3 1
      173 SETTABLEKS                       R16 R15 K38 ["DividerContainer"]
      175 SETTABLEKS                       R11 R15 K39 ["Drag"]
      177 CALL                             R12 3 -1
      178 RETURN                           R12 -1

PROTO_5:
        0 JUMPIFNOT                        R0 ; [+13]
        1 GETTABLEKS                       R2 R0 K0 ["Key"]
        3 JUMPIFNOTEQ                      R2 R1 ; [+10]
        5 GETTABLEKS                       R2 R0 K1 ["IsAscending"]
        7 JUMPIFNOT                        R2 ; [+3]
        8 LOADK                            R2 K2 ["Bold"]
        9 LOADK                            R3 K3 ["icon-arrow-up"]
       10 RETURN                           R2 2
       11 LOADK                            R2 K2 ["Bold"]
       12 LOADK                            R3 K4 ["icon-arrow-down"]
       13 RETURN                           R2 2
       14 LOADK                            R2 K5 [""]
       15 LOADK                            R3 K5 [""]
       16 RETURN                           R2 2

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["addSort"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R3 0 0
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K0 ["use"]
        5 CALL                             R4 0 1
        6 GETUPVAL                         R5 1
        7 GETTABLEKS                       R5 R5 K0 ["use"]
        9 CALL                             R5 0 1
       10 GETUPVAL                         R6 2
       11 GETUPVAL                         R7 3
       12 GETTABLEKS                       R7 R7 K1 ["MenuContext"]
       14 GETTABLEKS                       R7 R7 K2 ["Column"]
       16 CALL                             R6 1 1
       17 LENGTH                           R7 R1
       18 MOVE                             R8 R1
       19 LOADNIL                          R9
       20 LOADNIL                          R10
       21 FORGPREP                         R8
       22 GETTABLEN                        R15 R0 1
       23 JUMPIFNOT                        R15 ; [+13]
       24 GETTABLEKS                       R16 R15 K3 ["Key"]
       26 JUMPIFNOTEQ                      R16 R12 ; [+10]
       28 GETTABLEKS                       R16 R15 K4 ["IsAscending"]
       30 JUMPIFNOT                        R16 ; [+3]
       31 LOADK                            R13 K5 ["Bold"]
       32 LOADK                            R14 K6 ["icon-arrow-up"]
       33 JUMP                             ; [+5]
       34 LOADK                            R13 K5 ["Bold"]
       35 LOADK                            R14 K7 ["icon-arrow-down"]
       36 JUMP                             ; [+2]
       37 LOADK                            R13 K8 [""]
       38 LOADK                            R14 K8 [""]
       39 GETUPVAL                         R16 3
       40 GETTABLEKS                       R16 R16 K9 ["AssetInfoField"]
       42 GETTABLEKS                       R16 R16 K10 ["AssetId"]
       44 JUMPIFNOTEQ                      R12 R16 ; [+7]
       46 LOADK                            R17 K11 ["ItemProperty"]
       47 LOADK                            R18 K12 ["ItemId"]
       48 NAMECALL                         R15 R5 K13 ["getText"]
       50 CALL                             R15 3 1
       51 JUMP                             ; [+18]
       52 GETUPVAL                         R16 3
       53 GETTABLEKS                       R16 R16 K9 ["AssetInfoField"]
       55 GETTABLEKS                       R16 R16 K14 ["AssetType"]
       57 JUMPIFNOTEQ                      R12 R16 ; [+7]
       59 LOADK                            R17 K11 ["ItemProperty"]
       60 LOADK                            R18 K15 ["ItemType"]
       61 NAMECALL                         R15 R5 K13 ["getText"]
       63 CALL                             R15 3 1
       64 JUMP                             ; [+5]
       65 LOADK                            R17 K16 ["AssetProperty"]
       66 MOVE                             R18 R12
       67 NAMECALL                         R15 R5 K13 ["getText"]
       69 CALL                             R15 3 1
       70 JUMPIFEQ                         R11 R7 ; [+2]
       72 LOADB                            R16 0 +1
       73 LOADB                            R16 1
       74 GETTABLEKS                       R18 R2 K17 ["ColumnWidths"]
       76 GETTABLE                         R17 R18 R11
       77 JUMPIFNOT                        R17 ; [+147]
       78 GETTABLEKS                       R18 R17 K18 ["Offset"]
       80 JUMPIFNOT                        R16 ; [+2]
       81 MOVE                             R19 R18
       82 JUMP                             ; [+1]
       83 SUBK                             R19 R18 K19 [6]
       84 LOADK                            R21 K2 ["Column"]
       85 MOVE                             R22 R11
       86 CONCAT                           R20 R21 R22
       87 GETUPVAL                         R21 4
       88 GETTABLEKS                       R21 R21 K20 ["createElement"]
       90 GETUPVAL                         R22 5
       91 GETTABLEKS                       R22 R22 K21 ["View"]
       93 DUPTABLE                         R23 K26 [{["LayoutOrder"], ["Size"], ["tag"] = "X-PadS"}]
       94 MULK                             R25 R11 K28 [2]
       95 SUBK                             R24 R25 K27 [1]
       96 SETTABLEKS                       R24 R23 K22 ["LayoutOrder"]
       98 GETIMPORT                        R24 K31 [UDim2.new]
      100 LOADN                            R25 0
      101 MOVE                             R26 R19
      102 LOADN                            R27 1
      103 LOADN                            R28 0
      104 CALL                             R24 4 1
      105 SETTABLEKS                       R24 R23 K23 ["Size"]
      107 DUPTABLE                         R24 K33 [{"ColumnHeader"}]
      108 GETUPVAL                         R25 4
      109 GETTABLEKS                       R25 R25 K20 ["createElement"]
      111 GETUPVAL                         R26 5
      112 GETTABLEKS                       R26 R26 K21 ["View"]
      114 DUPTABLE                         R27 K39 [{["onActivated"], ["onSecondaryActivated"], ["stateLayer"], ["tag"] = "row align-x-left align-y-center size-full", ["testId"]}]
      115 NEWCLOSURE                       R28 P0
      116 CAPTURE                          VAL R4
      117 CAPTURE                          VAL R12
      118 SETTABLEKS                       R28 R27 K34 ["onActivated"]
      120 NEWCLOSURE                       R28 P1
      121 CAPTURE                          VAL R6
      122 SETTABLEKS                       R28 R27 K35 ["onSecondaryActivated"]
      124 DUPTABLE                         R28 K41 [{"affordance"}]
      125 GETUPVAL                         R29 5
      126 GETTABLEKS                       R29 R29 K42 ["Enums"]
      128 GETTABLEKS                       R29 R29 K43 ["StateLayerAffordance"]
      130 GETTABLEKS                       R29 R29 K44 ["None"]
      132 SETTABLEKS                       R29 R28 K40 ["affordance"]
      134 SETTABLEKS                       R28 R27 K36 ["stateLayer"]
      136 LOADK                            R28 K45 ["column-header-%*"]
      137 MOVE                             R30 R12
      138 NAMECALL                         R28 R28 K46 ["format"]
      140 CALL                             R28 2 1
      141 SETTABLEKS                       R28 R27 K38 ["testId"]
      143 DUPTABLE                         R28 K49 [{"Text", "ArrowIcon"}]
      144 GETUPVAL                         R29 4
      145 GETTABLEKS                       R29 R29 K20 ["createElement"]
      147 GETUPVAL                         R30 6
      148 NEWTABLE                         R31 4 0
      150 LOADN                            R32 1
      151 SETTABLEKS                       R32 R31 K22 ["LayoutOrder"]
      153 SETTABLEKS                       R15 R31 K47 ["Text"]
      155 GETIMPORT                        R32 K53 [Enum.TextTruncate.AtEnd]
      157 SETTABLEKS                       R32 R31 K51 ["TextTruncate"]
      159 GETUPVAL                         R32 4
      160 GETTABLEKS                       R32 R32 K54 ["Tag"]
      162 LOADK                            R33 K55 ["X-Fit %*"]
      163 MOVE                             R35 R13
      164 NAMECALL                         R33 R33 K46 ["format"]
      166 CALL                             R33 2 1
      167 SETTABLE                         R33 R31 R32
      168 CALL                             R29 2 1
      169 SETTABLEKS                       R29 R28 K47 ["Text"]
      171 JUMPIFEQKS                       R13 K8 [""] ; [+21]
      173 GETUPVAL                         R29 4
      174 GETTABLEKS                       R29 R29 K20 ["createElement"]
      176 GETUPVAL                         R30 7
      177 NEWTABLE                         R31 2 0
      179 LOADN                            R32 2
      180 SETTABLEKS                       R32 R31 K22 ["LayoutOrder"]
      182 GETUPVAL                         R32 4
      183 GETTABLEKS                       R32 R32 K54 ["Tag"]
      185 LOADK                            R33 K56 ["%* Icon16"]
      186 MOVE                             R35 R14
      187 NAMECALL                         R33 R33 K46 ["format"]
      189 CALL                             R33 2 1
      190 SETTABLE                         R33 R31 R32
      191 CALL                             R29 2 1
      192 JUMP                             ; [+1]
      193 LOADNIL                          R29
      194 SETTABLEKS                       R29 R28 K48 ["ArrowIcon"]
      196 CALL                             R25 3 1
      197 SETTABLEKS                       R25 R24 K32 ["ColumnHeader"]
      199 CALL                             R21 3 1
      200 SETTABLE                         R21 R3 R20
      201 JUMPIF                           R16 ; [+23]
      202 LOADK                            R21 K57 ["Handle"]
      203 MOVE                             R22 R11
      204 CONCAT                           R20 R21 R22
      205 GETUPVAL                         R21 4
      206 GETTABLEKS                       R21 R21 K20 ["createElement"]
      208 GETUPVAL                         R22 8
      209 DUPTABLE                         R23 K61 [{"Index", "LayoutOrder", "LayoutController", "MinColumnSize"}]
      210 SETTABLEKS                       R11 R23 K58 ["Index"]
      212 MULK                             R24 R11 K28 [2]
      213 SETTABLEKS                       R24 R23 K22 ["LayoutOrder"]
      215 GETTABLEKS                       R24 R2 K59 ["LayoutController"]
      217 SETTABLEKS                       R24 R23 K59 ["LayoutController"]
      219 GETTABLEKS                       R24 R2 K60 ["MinColumnSize"]
      221 SETTABLEKS                       R24 R23 K60 ["MinColumnSize"]
      223 CALL                             R21 2 1
      224 SETTABLE                         R21 R3 R20
      225 FORGLOOP                         R8 2 ; [-204]
      227 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R2
        2 NAMECALL                         R0 R0 K0 ["setListHeaderRow"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+7]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["current"]
        8 NAMECALL                         R0 R0 K1 ["setListHeaderRow"]
       10 CALL                             R0 2 0
       11 NEWCLOSURE                       R0 P0
       12 CAPTURE                          UPVAL U1
       13 RETURN                           R0 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useRef"]
        7 LOADNIL                          R3
        8 CALL                             R2 1 1
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K2 ["useEffect"]
       12 NEWCLOSURE                       R4 P0
       13 CAPTURE                          VAL R2
       14 CAPTURE                          VAL R1
       15 NEWTABLE                         R5 0 0
       17 CALL                             R3 2 0
       18 GETUPVAL                         R3 2
       19 CALL                             R3 0 1
       20 GETUPVAL                         R4 3
       21 CALL                             R4 0 2
       22 GETUPVAL                         R6 4
       23 MOVE                             R7 R3
       24 MOVE                             R8 R4
       25 DUPTABLE                         R9 K6 [{"ColumnWidths", "LayoutController", "MinColumnSize"}]
       26 SETTABLEKS                       R5 R9 K3 ["ColumnWidths"]
       28 SETTABLEKS                       R1 R9 K4 ["LayoutController"]
       30 GETUPVAL                         R10 5
       31 LOADK                            R12 K7 ["ColumnMinSize"]
       32 NAMECALL                         R10 R10 K8 ["GetAttribute"]
       34 CALL                             R10 2 1
       35 GETTABLEKS                       R10 R10 K9 ["Offset"]
       37 SETTABLEKS                       R10 R9 K5 ["MinColumnSize"]
       39 CALL                             R6 3 1
       40 GETUPVAL                         R7 1
       41 GETTABLEKS                       R7 R7 K10 ["createElement"]
       43 LOADK                            R8 K11 ["ScrollingFrame"]
       44 NEWTABLE                         R9 8 0
       46 GETTABLEKS                       R10 R0 K12 ["LayoutOrder"]
       48 SETTABLEKS                       R10 R9 K12 ["LayoutOrder"]
       50 GETIMPORT                        R10 K16 [Enum.AutomaticSize.X]
       52 SETTABLEKS                       R10 R9 K17 ["AutomaticCanvasSize"]
       54 GETIMPORT                        R10 K19 [Enum.ScrollingDirection.X]
       56 SETTABLEKS                       R10 R9 K18 ["ScrollingDirection"]
       58 LOADN                            R10 0
       59 SETTABLEKS                       R10 R9 K20 ["ScrollBarThickness"]
       61 LOADB                            R10 0
       62 SETTABLEKS                       R10 R9 K21 ["ScrollingEnabled"]
       64 SETTABLEKS                       R2 R9 K22 ["ref"]
       66 GETUPVAL                         R10 1
       67 GETTABLEKS                       R10 R10 K23 ["Tag"]
       69 LOADK                            R11 K24 ["am-size-full-headerrow row gui-object-defaults"]
       70 SETTABLE                         R11 R9 R10
       71 DUPTABLE                         R10 K27 [{"Contents", "Filler"}]
       72 GETUPVAL                         R11 1
       73 GETTABLEKS                       R11 R11 K10 ["createElement"]
       75 GETUPVAL                         R12 6
       76 GETTABLEKS                       R12 R12 K28 ["View"]
       78 DUPTABLE                         R13 K32 [{["LayoutOrder"] = 1, ["tag"] = "am-size-fit-headerrow row"}]
       79 MOVE                             R14 R6
       80 CALL                             R11 3 1
       81 SETTABLEKS                       R11 R10 K25 ["Contents"]
       83 GETUPVAL                         R11 1
       84 GETTABLEKS                       R11 R11 K10 ["createElement"]
       86 GETUPVAL                         R12 6
       87 GETTABLEKS                       R12 R12 K28 ["View"]
       89 DUPTABLE                         R13 K35 [{["LayoutOrder"] = 2, ["tag"] = "am-size-scrollbar-full"}]
       90 CALL                             R11 2 1
       91 SETTABLEKS                       R11 R10 K26 ["Filler"]
       93 CALL                             R7 3 -1
       94 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K10 ["ContextServices"]
       30 GETTABLEKS                       R5 R4 K11 ["Localization"]
       32 GETTABLEKS                       R6 R2 K12 ["UI"]
       34 GETTABLEKS                       R7 R6 K13 ["Image"]
       36 GETTABLEKS                       R8 R6 K14 ["TextLabel"]
       38 GETIMPORT                        R9 K5 [require]
       40 GETTABLEKS                       R10 R0 K15 ["Src"]
       42 GETTABLEKS                       R10 R10 K16 ["Components"]
       44 GETTABLEKS                       R10 R10 K17 ["Shared"]
       46 GETTABLEKS                       R10 R10 K18 ["CustomDividerHighlight"]
       48 CALL                             R9 1 1
       49 GETIMPORT                        R10 K5 [require]
       51 GETTABLEKS                       R11 R0 K15 ["Src"]
       53 GETTABLEKS                       R11 R11 K19 ["Controllers"]
       55 GETTABLEKS                       R11 R11 K20 ["ItemsController"]
       57 CALL                             R10 1 1
       58 GETIMPORT                        R11 K5 [require]
       60 GETTABLEKS                       R12 R0 K15 ["Src"]
       62 GETTABLEKS                       R12 R12 K19 ["Controllers"]
       64 GETTABLEKS                       R12 R12 K21 ["LayoutController"]
       66 CALL                             R11 1 1
       67 GETIMPORT                        R12 K5 [require]
       69 GETTABLEKS                       R13 R0 K15 ["Src"]
       71 GETTABLEKS                       R13 R13 K22 ["Types"]
       73 CALL                             R12 1 1
       74 GETIMPORT                        R13 K5 [require]
       76 GETTABLEKS                       R14 R0 K15 ["Src"]
       78 GETTABLEKS                       R14 R14 K23 ["Resources"]
       80 GETTABLEKS                       R14 R14 K24 ["PluginStyles"]
       82 CALL                             R13 1 1
       83 GETIMPORT                        R14 K5 [require]
       85 GETTABLEKS                       R15 R0 K15 ["Src"]
       87 GETTABLEKS                       R15 R15 K25 ["Hooks"]
       89 GETTABLEKS                       R15 R15 K26 ["useColumns"]
       91 CALL                             R14 1 1
       92 GETIMPORT                        R15 K5 [require]
       94 GETTABLEKS                       R16 R0 K15 ["Src"]
       96 GETTABLEKS                       R16 R16 K25 ["Hooks"]
       98 GETTABLEKS                       R16 R16 K27 ["useContextMenu"]
      100 CALL                             R15 1 1
      101 GETIMPORT                        R16 K5 [require]
      103 GETTABLEKS                       R17 R0 K15 ["Src"]
      105 GETTABLEKS                       R17 R17 K25 ["Hooks"]
      107 GETTABLEKS                       R17 R17 K28 ["useSortFilter"]
      109 CALL                             R16 1 1
      110 DUPCLOSURE                       R17 K29 [PROTO_4]
      111 CAPTURE                          VAL R3
      112 CAPTURE                          VAL R1
      113 CAPTURE                          VAL R9
      114 DUPCLOSURE                       R18 K30 [PROTO_5]
      115 DUPCLOSURE                       R19 K31 [PROTO_8]
      116 CAPTURE                          VAL R10
      117 CAPTURE                          VAL R5
      118 CAPTURE                          VAL R15
      119 CAPTURE                          VAL R12
      120 CAPTURE                          VAL R3
      121 CAPTURE                          VAL R1
      122 CAPTURE                          VAL R8
      123 CAPTURE                          VAL R7
      124 CAPTURE                          VAL R17
      125 DUPCLOSURE                       R20 K32 [PROTO_11]
      126 CAPTURE                          VAL R11
      127 CAPTURE                          VAL R3
      128 CAPTURE                          VAL R16
      129 CAPTURE                          VAL R14
      130 CAPTURE                          VAL R19
      131 CAPTURE                          VAL R13
      132 CAPTURE                          VAL R1
      133 RETURN                           R20 1
