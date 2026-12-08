PROTO_0:
        0 JUMPIFNOTEQKS                    R0 K0 ["false"] ; [+3]
        2 LOADB                            R1 0
        3 RETURN                           R1 1
        4 LOADB                            R1 1
        5 RETURN                           R1 1

PROTO_1:
        0 FASTCALL1                        TONUMBER R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [tonumber]
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+3]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["PARAMETER_PANE_WIDTH"]
        9 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Enums"]
        3 GETTABLEKS                       R1 R1 K1 ["ControlState"]
        5 GETTABLEKS                       R1 R1 K2 ["Hover"]
        7 JUMPIFEQ                         R0 R1 ; [+10]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K0 ["Enums"]
       12 GETTABLEKS                       R1 R1 K1 ["ControlState"]
       14 GETTABLEKS                       R1 R1 K3 ["Pressed"]
       16 JUMPIFNOTEQ                      R0 R1 ; [+14]
       18 GETUPVAL                         R1 1
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K0 ["Enums"]
       22 GETTABLEKS                       R2 R2 K1 ["ControlState"]
       24 GETTABLEKS                       R2 R2 K2 ["Hover"]
       26 CALL                             R1 1 0
       27 GETUPVAL                         R1 2
       28 MOVE                             R2 R0
       29 CALL                             R1 1 0
       30 RETURN                           R0 0
       31 GETUPVAL                         R1 3
       32 JUMPIF                           R1 ; [+18]
       33 GETUPVAL                         R1 1
       34 GETUPVAL                         R2 0
       35 GETTABLEKS                       R2 R2 K0 ["Enums"]
       37 GETTABLEKS                       R2 R2 K1 ["ControlState"]
       39 GETTABLEKS                       R2 R2 K4 ["Default"]
       41 CALL                             R1 1 0
       42 GETUPVAL                         R1 2
       43 GETUPVAL                         R2 0
       44 GETTABLEKS                       R2 R2 K0 ["Enums"]
       46 GETTABLEKS                       R2 R2 K1 ["ControlState"]
       48 GETTABLEKS                       R2 R2 K4 ["Default"]
       50 CALL                             R1 1 0
       51 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R4 R1 K0 ["X"]
        3 GETUPVAL                         R5 1
        4 SUB                              R3 R4 R5
        5 CALL                             R2 1 0
        6 GETUPVAL                         R2 2
        7 LOADB                            R3 1
        8 CALL                             R2 1 0
        9 GETUPVAL                         R2 3
       10 GETUPVAL                         R3 4
       11 GETTABLEKS                       R3 R3 K1 ["Enums"]
       13 GETTABLEKS                       R3 R3 K2 ["ControlState"]
       15 GETTABLEKS                       R3 R3 K3 ["Hover"]
       17 CALL                             R2 1 0
       18 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R3 R1 K0 ["X"]
        2 GETUPVAL                         R4 0
        3 SUB                              R2 R3 R4
        4 GETUPVAL                         R3 1
        5 GETUPVAL                         R5 2
        6 GETTABLEKS                       R5 R5 K1 ["PARAMETER_PANE_MIN_WIDTH"]
        8 FASTCALL2                        MATH_MAX R5 R2 ; [+4]
       10 MOVE                             R6 R2
       11 GETIMPORT                        R4 K4 [math.max]
       13 CALL                             R4 2 1
       14 CALL                             R3 1 0
       15 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["Enums"]
        4 GETTABLEKS                       R3 R3 K1 ["ControlState"]
        6 GETTABLEKS                       R3 R3 K2 ["Default"]
        8 CALL                             R2 1 0
        9 GETUPVAL                         R2 2
       10 LOADB                            R3 0
       11 CALL                             R2 1 0
       12 GETUPVAL                         R2 3
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K0 ["Enums"]
       16 GETTABLEKS                       R3 R3 K1 ["ControlState"]
       18 GETTABLEKS                       R3 R3 K2 ["Default"]
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setFrame"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["canvasFrameRef"]
        6 GETTABLEKS                       R1 R1 K2 ["current"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R3 K2 [string.lower]
        2 MOVE                             R4 R0
        3 CALL                             R3 1 1
        4 GETIMPORT                        R4 K2 [string.lower]
        6 MOVE                             R5 R1
        7 CALL                             R4 1 1
        8 JUMPIFLT                         R3 R4 ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 GETUPVAL                         R5 0
        3 GETTABLE                         R4 R5 R1
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+72]
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+70]
        5 NEWTABLE                         R0 0 0
        7 GETUPVAL                         R1 1
        8 LOADNIL                          R2
        9 LOADNIL                          R3
       10 FORGPREP                         R1
       11 FASTCALL2                        TABLE_INSERT R0 R4 ; [+5]
       13 MOVE                             R7 R0
       14 MOVE                             R8 R4
       15 GETIMPORT                        R6 K2 [table.insert]
       17 CALL                             R6 2 0
       18 FORGLOOP                         R1 1 ; [-8]
       20 GETIMPORT                        R1 K4 [table.sort]
       22 MOVE                             R2 R0
       23 DUPCLOSURE                       R3 K5 [PROTO_7]
       24 CALL                             R1 2 0
       25 NEWTABLE                         R1 0 0
       27 MOVE                             R2 R0
       28 LOADNIL                          R3
       29 LOADNIL                          R4
       30 FORGPREP                         R2
       31 DUPTABLE                         R7 K14 [{"inputPinIds", "outputPinToConnectionMap", "inputPinToConnectionMap", "inputLabelPinToConnectionMap", "className", "id", "name", "nodeType"}]
       32 NEWTABLE                         R8 0 0
       34 SETTABLEKS                       R8 R7 K6 ["inputPinIds"]
       36 NEWTABLE                         R8 0 0
       38 SETTABLEKS                       R8 R7 K7 ["outputPinToConnectionMap"]
       40 NEWTABLE                         R8 0 0
       42 SETTABLEKS                       R8 R7 K8 ["inputPinToConnectionMap"]
       44 NEWTABLE                         R8 0 0
       46 SETTABLEKS                       R8 R7 K9 ["inputLabelPinToConnectionMap"]
       48 GETUPVAL                         R8 2
       49 GETTABLEKS                       R8 R8 K15 ["PARAMETER_NODE_CLASSNAME"]
       51 SETTABLEKS                       R8 R7 K10 ["className"]
       53 SETTABLEKS                       R6 R7 K11 ["id"]
       55 SETTABLEKS                       R6 R7 K12 ["name"]
       57 GETUPVAL                         R9 1
       58 GETTABLE                         R8 R9 R6
       59 SETTABLEKS                       R8 R7 K13 ["nodeType"]
       61 GETUPVAL                         R8 3
       62 GETTABLEKS                       R8 R8 K16 ["createElement"]
       64 GETUPVAL                         R9 4
       65 DUPTABLE                         R10 K19 [{"LayoutOrder", "node"}]
       66 SETTABLEKS                       R5 R10 K17 ["LayoutOrder"]
       68 SETTABLEKS                       R7 R10 K18 ["node"]
       70 CALL                             R8 2 1
       71 SETTABLE                         R8 R1 R6
       72 FORGLOOP                         R2 2 ; [-42]
       74 RETURN                           R1 1
       75 GETUPVAL                         R0 5
       76 JUMPIF                           R0 ; [+3]
       77 NEWTABLE                         R0 0 0
       79 RETURN                           R0 1
       80 NEWTABLE                         R0 0 0
       82 NEWTABLE                         R1 0 0
       84 NEWTABLE                         R2 0 0
       86 GETUPVAL                         R3 5
       87 LOADNIL                          R4
       88 LOADNIL                          R5
       89 FORGPREP                         R3
       90 GETTABLEKS                       R8 R7 K10 ["className"]
       92 JUMPIFNOTEQKS                    R8 K20 ["Parameter"] ; [+44]
       94 GETUPVAL                         R8 6
       95 CALL                             R8 0 1
       96 JUMPIFNOT                        R8 ; [+7]
       97 GETTABLEKS                       R8 R7 K13 ["nodeType"]
       99 GETUPVAL                         R9 2
      100 GETTABLEKS                       R9 R9 K21 ["EXPRESSION_NODE_CLASSNAME"]
      102 JUMPIFEQ                         R8 R9 ; [+34]
      104 GETUPVAL                         R8 7
      105 GETTABLEKS                       R9 R7 K13 ["nodeType"]
      107 CALL                             R8 1 1
      108 JUMPIF                           R8 ; [+28]
      109 GETTABLEKS                       R8 R7 K12 ["name"]
      111 JUMPIFEQKNIL                     R8 ; [+25]
      113 GETTABLE                         R9 R0 R8
      114 JUMPIF                           R9 ; [+22]
      115 GETTABLEKS                       R10 R7 K13 ["nodeType"]
      117 FASTCALL1                        TYPE R10 ; [+2]
      118 GETIMPORT                        R9 K23 [type]
      120 CALL                             R9 1 1
      121 JUMPIFNOTEQKS                    R9 K24 ["string"] ; [+15]
      123 LOADB                            R9 1
      124 SETTABLE                         R9 R0 R8
      125 GETIMPORT                        R9 K26 [string.lower]
      127 MOVE                             R10 R8
      128 CALL                             R9 1 1
      129 SETTABLE                         R9 R2 R7
      130 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
      132 MOVE                             R10 R1
      133 MOVE                             R11 R7
      134 GETIMPORT                        R9 K2 [table.insert]
      136 CALL                             R9 2 0
      137 FORGLOOP                         R3 2 ; [-48]
      139 GETIMPORT                        R3 K4 [table.sort]
      141 MOVE                             R4 R1
      142 NEWCLOSURE                       R5 P1
      143 CAPTURE                          VAL R2
      144 CALL                             R3 2 0
      145 NEWTABLE                         R3 0 0
      147 MOVE                             R4 R1
      148 LOADNIL                          R5
      149 LOADNIL                          R6
      150 FORGPREP                         R4
      151 GETTABLEKS                       R9 R8 K11 ["id"]
      153 GETUPVAL                         R10 3
      154 GETTABLEKS                       R10 R10 K16 ["createElement"]
      156 GETUPVAL                         R11 4
      157 DUPTABLE                         R12 K19 [{"LayoutOrder", "node"}]
      158 SETTABLEKS                       R7 R12 K17 ["LayoutOrder"]
      160 SETTABLEKS                       R8 R12 K18 ["node"]
      162 CALL                             R10 2 1
      163 SETTABLE                         R10 R3 R9
      164 FORGLOOP                         R4 2 ; [-14]
      166 RETURN                           R3 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setRightEdge"]
        3 LOADN                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setRightEdge"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["PARAMETER_PANE_POSITION_OFFSET"]
        6 GETTABLEKS                       R2 R2 K2 ["X"]
        8 GETTABLEKS                       R2 R2 K3 ["Offset"]
       10 GETUPVAL                         R3 2
       11 ADD                              R1 R2 R3
       12 CALL                             R0 1 0
       13 NEWCLOSURE                       R0 P0
       14 CAPTURE                          UPVAL U0
       15 RETURN                           R0 1

PROTO_12:
        0 JUMPIFNOT                        R0 ; [+22]
        1 GETUPVAL                         R1 0
        2 CALL                             R1 0 1
        3 JUMPIFNOT                        R1 ; [+12]
        4 GETIMPORT                        R1 K3 [Enum.AutomaticSize.None]
        6 SETTABLEKS                       R1 R0 K1 ["AutomaticSize"]
        8 GETIMPORT                        R1 K6 [UDim2.fromScale]
       10 LOADN                            R2 1
       11 LOADN                            R3 1
       12 CALL                             R1 2 1
       13 SETTABLEKS                       R1 R0 K7 ["Size"]
       15 RETURN                           R0 0
       16 GETIMPORT                        R1 K6 [UDim2.fromScale]
       18 LOADN                            R2 1
       19 LOADN                            R3 0
       20 CALL                             R1 2 1
       21 SETTABLEKS                       R1 R0 K7 ["Size"]
       23 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+6]
        2 GETIMPORT                        R0 K2 [Vector2.new]
        4 LOADK                            R1 K3 [Infinity]
        5 LOADK                            R2 K3 [Infinity]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1
        8 GETIMPORT                        R0 K2 [Vector2.new]
       10 LOADK                            R1 K3 [Infinity]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K5 ["Y"]
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K6 ["PARAMETER_PANE_POSITION_OFFSET"]
       17 GETTABLEKS                       R5 R5 K5 ["Y"]
       19 GETTABLEKS                       R5 R5 K7 ["Offset"]
       21 SUB                              R3 R4 R5
       22 SUBK                             R2 R3 K4 [8]
       23 CALL                             R0 2 -1
       24 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["useSignalState"]
       10 GETTABLEKS                       R3 R1 K3 ["nodePayloadDispatcher"]
       12 GETTABLEKS                       R3 R3 K4 ["observeMap"]
       14 CALL                             R2 1 1
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K0 ["useContext"]
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K1 ["Context"]
       21 CALL                             R3 1 1
       22 GETUPVAL                         R4 0
       23 GETTABLEKS                       R4 R4 K0 ["useContext"]
       25 GETUPVAL                         R5 4
       26 GETTABLEKS                       R5 R5 K1 ["Context"]
       28 CALL                             R4 1 1
       29 GETUPVAL                         R5 5
       30 GETTABLEKS                       R5 R5 K5 ["createNextOrder"]
       32 CALL                             R5 0 1
       33 GETUPVAL                         R6 6
       34 GETTABLEKS                       R6 R6 K6 ["Hooks"]
       36 GETTABLEKS                       R6 R6 K7 ["useTokens"]
       38 CALL                             R6 0 1
       39 GETUPVAL                         R8 7
       40 CALL                             R8 0 1
       41 JUMPIFNOT                        R8 ; [+7]
       42 GETUPVAL                         R7 2
       43 GETTABLEKS                       R7 R7 K2 ["useSignalState"]
       45 GETTABLEKS                       R8 R3 K8 ["observeParameters"]
       47 CALL                             R7 1 1
       48 JUMP                             ; [+1]
       49 LOADNIL                          R7
       50 GETUPVAL                         R8 2
       51 GETTABLEKS                       R8 R8 K2 ["useSignalState"]
       53 GETTABLEKS                       R9 R3 K9 ["observeParameterDefinitions"]
       55 JUMPIF                           R9 ; [+1]
       56 GETUPVAL                         R9 8
       57 CALL                             R8 1 1
       58 GETUPVAL                         R9 9
       59 LOADK                            R10 K10 ["ParameterPaneExpanded"]
       60 LOADB                            R11 1
       61 GETIMPORT                        R12 K12 [tostring]
       63 DUPCLOSURE                       R13 K13 [PROTO_0]
       64 CALL                             R9 4 2
       65 GETUPVAL                         R11 9
       66 LOADK                            R12 K14 ["ParameterPaneWidth"]
       67 GETUPVAL                         R13 10
       68 GETTABLEKS                       R13 R13 K15 ["PARAMETER_PANE_WIDTH"]
       70 GETIMPORT                        R14 K12 [tostring]
       72 DUPCLOSURE                       R15 K16 [PROTO_1]
       73 CAPTURE                          UPVAL U10
       74 CALL                             R11 4 2
       75 GETUPVAL                         R13 11
       76 LOADK                            R14 K17 ["SizeEW"]
       77 CALL                             R13 1 1
       78 GETUPVAL                         R14 0
       79 GETTABLEKS                       R14 R14 K18 ["useState"]
       81 LOADN                            R15 0
       82 CALL                             R14 1 2
       83 GETUPVAL                         R16 0
       84 GETTABLEKS                       R16 R16 K18 ["useState"]
       86 LOADB                            R17 0
       87 CALL                             R16 1 2
       88 GETUPVAL                         R18 0
       89 GETTABLEKS                       R18 R18 K18 ["useState"]
       91 GETUPVAL                         R19 6
       92 GETTABLEKS                       R19 R19 K19 ["Enums"]
       94 GETTABLEKS                       R19 R19 K20 ["ControlState"]
       96 GETTABLEKS                       R19 R19 K21 ["Default"]
       98 CALL                             R18 1 2
       99 GETUPVAL                         R20 0
      100 GETTABLEKS                       R20 R20 K22 ["useCallback"]
      102 NEWCLOSURE                       R21 P2
      103 CAPTURE                          UPVAL U6
      104 CAPTURE                          VAL R13
      105 CAPTURE                          VAL R19
      106 CAPTURE                          VAL R16
      107 NEWTABLE                         R22 0 3
      109 MOVE                             R23 R19
      110 MOVE                             R24 R13
      111 MOVE                             R25 R16
      112 SETLIST                          R22 R23 3 [1]
      114 CALL                             R20 2 1
      115 GETUPVAL                         R21 0
      116 GETTABLEKS                       R21 R21 K22 ["useCallback"]
      118 NEWCLOSURE                       R22 P3
      119 CAPTURE                          VAL R15
      120 CAPTURE                          VAL R11
      121 CAPTURE                          VAL R17
      122 CAPTURE                          VAL R13
      123 CAPTURE                          UPVAL U6
      124 NEWTABLE                         R23 0 4
      126 MOVE                             R24 R15
      127 MOVE                             R25 R17
      128 MOVE                             R26 R13
      129 MOVE                             R27 R11
      130 SETLIST                          R23 R24 4 [1]
      132 CALL                             R21 2 1
      133 GETUPVAL                         R22 0
      134 GETTABLEKS                       R22 R22 K22 ["useCallback"]
      136 NEWCLOSURE                       R23 P4
      137 CAPTURE                          VAL R14
      138 CAPTURE                          VAL R12
      139 CAPTURE                          UPVAL U10
      140 NEWTABLE                         R24 0 2
      142 MOVE                             R25 R14
      143 MOVE                             R26 R12
      144 SETLIST                          R24 R25 2 [1]
      146 CALL                             R22 2 1
      147 GETUPVAL                         R23 0
      148 GETTABLEKS                       R23 R23 K22 ["useCallback"]
      150 NEWCLOSURE                       R24 P5
      151 CAPTURE                          VAL R13
      152 CAPTURE                          UPVAL U6
      153 CAPTURE                          VAL R17
      154 CAPTURE                          VAL R19
      155 NEWTABLE                         R25 0 3
      157 MOVE                             R26 R17
      158 MOVE                             R27 R19
      159 MOVE                             R28 R13
      160 SETLIST                          R25 R26 3 [1]
      162 CALL                             R23 2 1
      163 LOADB                            R24 1
      164 GETUPVAL                         R25 6
      165 GETTABLEKS                       R25 R25 K19 ["Enums"]
      167 GETTABLEKS                       R25 R25 K20 ["ControlState"]
      169 GETTABLEKS                       R25 R25 K23 ["Hover"]
      171 JUMPIFEQ                         R18 R25 ; [+12]
      173 GETUPVAL                         R25 6
      174 GETTABLEKS                       R25 R25 K19 ["Enums"]
      176 GETTABLEKS                       R25 R25 K20 ["ControlState"]
      178 GETTABLEKS                       R25 R25 K24 ["Pressed"]
      180 JUMPIFEQ                         R18 R25 ; [+2]
      182 LOADB                            R24 0 +1
      183 LOADB                            R24 1
      184 JUMPIFNOT                        R24 ; [+28]
      185 GETIMPORT                        R25 K27 [NumberSequence.new]
      187 NEWTABLE                         R26 0 4
      189 GETIMPORT                        R27 K29 [NumberSequenceKeypoint.new]
      191 LOADN                            R28 0
      192 LOADN                            R29 1
      193 CALL                             R27 2 1
      194 GETIMPORT                        R28 K29 [NumberSequenceKeypoint.new]
      196 LOADK                            R29 K30 [0.5]
      197 LOADK                            R30 K31 [0.25]
      198 CALL                             R28 2 1
      199 GETIMPORT                        R29 K29 [NumberSequenceKeypoint.new]
      201 LOADK                            R30 K32 [0.5001]
      202 LOADN                            R31 1
      203 CALL                             R29 2 1
      204 GETIMPORT                        R30 K29 [NumberSequenceKeypoint.new]
      206 LOADN                            R31 1
      207 LOADN                            R32 1
      208 CALL                             R30 2 -1
      209 SETLIST                          R26 R27 -1 [1]
      211 CALL                             R25 1 1
      212 JUMP                             ; [+4]
      213 GETIMPORT                        R25 K27 [NumberSequence.new]
      215 LOADN                            R26 1
      216 CALL                             R25 1 1
      217 GETUPVAL                         R26 12
      218 CALL                             R26 0 1
      219 GETUPVAL                         R27 0
      220 GETTABLEKS                       R27 R27 K33 ["useEffect"]
      222 NEWCLOSURE                       R28 P6
      223 CAPTURE                          VAL R26
      224 CAPTURE                          VAL R0
      225 NEWTABLE                         R29 0 2
      227 GETTABLEKS                       R30 R26 K34 ["setFrame"]
      229 GETTABLEKS                       R31 R0 K35 ["canvasFrameRef"]
      231 GETTABLEKS                       R31 R31 K36 ["current"]
      233 SETLIST                          R29 R30 2 [1]
      235 CALL                             R27 2 0
      236 GETUPVAL                         R27 0
      237 GETTABLEKS                       R27 R27 K37 ["useMemo"]
      239 NEWCLOSURE                       R28 P7
      240 CAPTURE                          UPVAL U13
      241 CAPTURE                          VAL R8
      242 CAPTURE                          UPVAL U14
      243 CAPTURE                          UPVAL U0
      244 CAPTURE                          UPVAL U15
      245 CAPTURE                          VAL R2
      246 CAPTURE                          UPVAL U16
      247 CAPTURE                          UPVAL U17
      248 NEWTABLE                         R29 0 3
      250 MOVE                             R30 R2
      251 MOVE                             R31 R7
      252 MOVE                             R32 R8
      253 SETLIST                          R29 R30 3 [1]
      255 CALL                             R27 2 1
      256 GETUPVAL                         R28 6
      257 GETTABLEKS                       R28 R28 K6 ["Hooks"]
      259 GETTABLEKS                       R28 R28 K38 ["useScaledValue"]
      261 MOVE                             R29 R11
      262 CALL                             R28 1 1
      263 GETIMPORT                        R29 K41 [UDim2.fromOffset]
      265 MOVE                             R30 R28
      266 LOADN                            R31 0
      267 CALL                             R29 2 1
      268 GETUPVAL                         R30 0
      269 GETTABLEKS                       R30 R30 K33 ["useEffect"]
      271 NEWCLOSURE                       R31 P8
      272 CAPTURE                          VAL R4
      273 CAPTURE                          UPVAL U10
      274 CAPTURE                          VAL R28
      275 NEWTABLE                         R32 0 2
      277 MOVE                             R33 R4
      278 MOVE                             R34 R28
      279 SETLIST                          R32 R33 2 [1]
      281 CALL                             R30 2 0
      282 GETIMPORT                        R31 K43 [next]
      284 MOVE                             R32 R27
      285 CALL                             R31 1 1
      286 JUMPIFNOTEQKNIL                  R31 ; [+2]
      288 LOADB                            R30 0 +1
      289 LOADB                            R30 1
      290 GETUPVAL                         R31 0
      291 GETTABLEKS                       R31 R31 K22 ["useCallback"]
      293 DUPCLOSURE                       R32 K44 [PROTO_12]
      294 CAPTURE                          UPVAL U18
      295 NEWTABLE                         R33 0 0
      297 CALL                             R31 2 1
      298 GETUPVAL                         R32 2
      299 GETTABLEKS                       R32 R32 K2 ["useSignalState"]
      301 GETTABLEKS                       R33 R26 K45 ["observeAbsoluteSize"]
      303 CALL                             R32 1 1
      304 GETUPVAL                         R33 0
      305 GETTABLEKS                       R33 R33 K37 ["useMemo"]
      307 NEWCLOSURE                       R34 P10
      308 CAPTURE                          VAL R32
      309 CAPTURE                          UPVAL U10
      310 NEWTABLE                         R35 0 1
      312 MOVE                             R36 R32
      313 SETLIST                          R35 R36 1 [1]
      315 CALL                             R33 2 1
      316 GETUPVAL                         R34 0
      317 GETTABLEKS                       R34 R34 K46 ["createElement"]
      319 GETUPVAL                         R35 6
      320 GETTABLEKS                       R35 R35 K47 ["View"]
      322 DUPTABLE                         R36 K54 [{["tag"] = "auto-y", ["Size"], ["Position"], ["ZIndex"], ["stateLayer"]}]
      323 SETTABLEKS                       R29 R36 K50 ["Size"]
      325 GETUPVAL                         R37 10
      326 GETTABLEKS                       R37 R37 K55 ["PARAMETER_PANE_POSITION_OFFSET"]
      328 SETTABLEKS                       R37 R36 K51 ["Position"]
      330 GETTABLEKS                       R37 R0 K52 ["ZIndex"]
      332 SETTABLEKS                       R37 R36 K52 ["ZIndex"]
      334 DUPTABLE                         R37 K57 [{"affordance"}]
      335 GETUPVAL                         R38 6
      336 GETTABLEKS                       R38 R38 K19 ["Enums"]
      338 GETTABLEKS                       R38 R38 K58 ["StateLayerAffordance"]
      340 GETTABLEKS                       R38 R38 K59 ["None"]
      342 SETTABLEKS                       R38 R37 K56 ["affordance"]
      344 SETTABLEKS                       R37 R36 K53 ["stateLayer"]
      346 DUPTABLE                         R37 K62 [{"Content", "ResizeBarRight"}]
      347 GETUPVAL                         R38 0
      348 GETTABLEKS                       R38 R38 K46 ["createElement"]
      350 GETUPVAL                         R39 6
      351 GETTABLEKS                       R39 R39 K47 ["View"]
      353 DUPTABLE                         R40 K65 [{["tag"] = "col align-x-center gap-xsmall auto-y padding-bottom-small stroke-muted radius-small bg-surface-200 size-full-0", ["stateLayer"], ["sizeConstraint"]}]
      354 DUPTABLE                         R41 K57 [{"affordance"}]
      355 GETUPVAL                         R42 6
      356 GETTABLEKS                       R42 R42 K19 ["Enums"]
      358 GETTABLEKS                       R42 R42 K58 ["StateLayerAffordance"]
      360 GETTABLEKS                       R42 R42 K59 ["None"]
      362 SETTABLEKS                       R42 R41 K56 ["affordance"]
      364 SETTABLEKS                       R41 R40 K53 ["stateLayer"]
      366 DUPTABLE                         R41 K67 [{"MaxSize"}]
      367 SETTABLEKS                       R33 R41 K66 ["MaxSize"]
      369 SETTABLEKS                       R41 R40 K64 ["sizeConstraint"]
      371 DUPTABLE                         R41 K70 [{"ParameterPaneHeader", "ParameterPaneScrollView"}]
      372 GETUPVAL                         R42 0
      373 GETTABLEKS                       R42 R42 K46 ["createElement"]
      375 GETUPVAL                         R43 19
      376 DUPTABLE                         R44 K75 [{"LayoutOrder", "canExpand", "expanded", "setExpanded"}]
      377 MOVE                             R45 R5
      378 CALL                             R45 0 1
      379 SETTABLEKS                       R45 R44 K71 ["LayoutOrder"]
      381 SETTABLEKS                       R30 R44 K72 ["canExpand"]
      383 SETTABLEKS                       R9 R44 K73 ["expanded"]
      385 SETTABLEKS                       R10 R44 K74 ["setExpanded"]
      387 CALL                             R42 2 1
      388 SETTABLEKS                       R42 R41 K68 ["ParameterPaneHeader"]
      390 JUMPIFNOT                        R9 ; [+112]
      391 GETUPVAL                         R42 0
      392 GETTABLEKS                       R42 R42 K46 ["createElement"]
      394 GETUPVAL                         R43 6
      395 GETTABLEKS                       R43 R43 K76 ["ScrollView"]
      397 DUPTABLE                         R44 K83 [{["tag"], ["AutomaticSize"], ["scroll"], ["scrollingFrameRef"], ["testId"] = "ParameterPane-ScrollView", ["Visible"], ["LayoutOrder"]}]
      398 NEWTABLE                         R45 2 0
      400 LOADB                            R46 1
      401 SETTABLEKS                       R46 R45 K84 ["fill size-full-0 auto-y"]
      403 GETUPVAL                         R46 18
      404 CALL                             R46 0 1
      405 SETTABLEKS                       R46 R45 K85 ["padding-right-small"]
      407 SETTABLEKS                       R45 R44 K48 ["tag"]
      409 GETIMPORT                        R45 K88 [Enum.AutomaticSize.Y]
      411 SETTABLEKS                       R45 R44 K77 ["AutomaticSize"]
      413 DUPTABLE                         R45 K93 [{"CanvasSize", "AutomaticSize", "AutomaticCanvasSize", "scrollBarVisibility", "ScrollingDirection"}]
      414 GETIMPORT                        R46 K41 [UDim2.fromOffset]
      416 LOADN                            R47 0
      417 LOADN                            R48 0
      418 CALL                             R46 2 1
      419 SETTABLEKS                       R46 R45 K89 ["CanvasSize"]
      421 GETIMPORT                        R46 K88 [Enum.AutomaticSize.Y]
      423 SETTABLEKS                       R46 R45 K77 ["AutomaticSize"]
      425 GETIMPORT                        R46 K88 [Enum.AutomaticSize.Y]
      427 SETTABLEKS                       R46 R45 K90 ["AutomaticCanvasSize"]
      429 GETUPVAL                         R47 18
      430 CALL                             R47 0 1
      431 JUMPIFNOT                        R47 ; [+8]
      432 GETUPVAL                         R46 6
      433 GETTABLEKS                       R46 R46 K19 ["Enums"]
      435 GETTABLEKS                       R46 R46 K94 ["Visibility"]
      437 GETTABLEKS                       R46 R46 K95 ["Always"]
      439 JUMP                             ; [+7]
      440 GETUPVAL                         R46 6
      441 GETTABLEKS                       R46 R46 K19 ["Enums"]
      443 GETTABLEKS                       R46 R46 K94 ["Visibility"]
      445 GETTABLEKS                       R46 R46 K96 ["Auto"]
      447 SETTABLEKS                       R46 R45 K91 ["scrollBarVisibility"]
      449 GETIMPORT                        R46 K97 [Enum.ScrollingDirection.Y]
      451 SETTABLEKS                       R46 R45 K92 ["ScrollingDirection"]
      453 SETTABLEKS                       R45 R44 K78 ["scroll"]
      455 SETTABLEKS                       R31 R44 K79 ["scrollingFrameRef"]
      457 SETTABLEKS                       R30 R44 K82 ["Visible"]
      459 MOVE                             R45 R5
      460 CALL                             R45 0 1
      461 SETTABLEKS                       R45 R44 K71 ["LayoutOrder"]
      463 DUPTABLE                         R45 K99 [{"ParameterNodeItemContainer"}]
      464 GETUPVAL                         R46 0
      465 GETTABLEKS                       R46 R46 K46 ["createElement"]
      467 GETUPVAL                         R47 6
      468 GETTABLEKS                       R47 R47 K47 ["View"]
      470 DUPTABLE                         R48 K100 [{"tag", "Size"}]
      471 GETUPVAL                         R50 18
      472 CALL                             R50 0 1
      473 JUMPIFNOT                        R50 ; [+2]
      474 LOADK                            R49 K101 ["col auto-y"]
      475 JUMP                             ; [+1]
      476 LOADK                            R49 K102 ["col size-full-0 auto-y"]
      477 SETTABLEKS                       R49 R48 K48 ["tag"]
      479 GETUPVAL                         R50 18
      480 CALL                             R50 0 1
      481 JUMPIFNOT                        R50 ; [+12]
      482 GETIMPORT                        R49 K103 [UDim2.new]
      484 LOADN                            R50 1
      485 GETTABLEKS                       R52 R6 K50 ["Size"]
      487 GETTABLEKS                       R52 R52 K104 ["Size_150"]
      489 MINUS                            R51 R52
      490 LOADN                            R52 0
      491 LOADN                            R53 0
      492 CALL                             R49 4 1
      493 JUMP                             ; [+1]
      494 LOADNIL                          R49
      495 SETTABLEKS                       R49 R48 K50 ["Size"]
      497 MOVE                             R49 R27
      498 CALL                             R46 3 1
      499 SETTABLEKS                       R46 R45 K98 ["ParameterNodeItemContainer"]
      501 CALL                             R42 3 1
      502 JUMP                             ; [+1]
      503 LOADNIL                          R42
      504 SETTABLEKS                       R42 R41 K69 ["ParameterPaneScrollView"]
      506 CALL                             R38 3 1
      507 SETTABLEKS                       R38 R37 K60 ["Content"]
      509 GETUPVAL                         R38 0
      510 GETTABLEKS                       R38 R38 K46 ["createElement"]
      512 GETUPVAL                         R39 6
      513 GETTABLEKS                       R39 R39 K47 ["View"]
      515 DUPTABLE                         R40 K107 [{"backgroundStyle", "Size", "Position", "onStateChanged", "stateLayer"}]
      516 GETTABLEKS                       R41 R6 K108 ["Color"]
      518 GETTABLEKS                       R41 R41 K109 ["Stroke"]
      520 GETTABLEKS                       R41 R41 K21 ["Default"]
      522 SETTABLEKS                       R41 R40 K105 ["backgroundStyle"]
      524 GETIMPORT                        R41 K103 [UDim2.new]
      526 LOADN                            R42 0
      527 LOADN                            R43 10
      528 LOADN                            R44 1
      529 LOADN                            R45 0
      530 CALL                             R41 4 1
      531 SETTABLEKS                       R41 R40 K50 ["Size"]
      533 GETIMPORT                        R41 K103 [UDim2.new]
      535 LOADN                            R42 1
      536 LOADN                            R43 -5
      537 LOADN                            R44 0
      538 LOADN                            R45 0
      539 CALL                             R41 4 1
      540 SETTABLEKS                       R41 R40 K51 ["Position"]
      542 SETTABLEKS                       R20 R40 K106 ["onStateChanged"]
      544 DUPTABLE                         R41 K57 [{"affordance"}]
      545 GETUPVAL                         R42 6
      546 GETTABLEKS                       R42 R42 K19 ["Enums"]
      548 GETTABLEKS                       R42 R42 K58 ["StateLayerAffordance"]
      550 GETTABLEKS                       R42 R42 K59 ["None"]
      552 SETTABLEKS                       R42 R41 K56 ["affordance"]
      554 SETTABLEKS                       R41 R40 K53 ["stateLayer"]
      556 DUPTABLE                         R41 K112 [{"Gradient", "DragDetector"}]
      557 GETUPVAL                         R42 0
      558 GETTABLEKS                       R42 R42 K46 ["createElement"]
      560 LOADK                            R43 K113 ["UIGradient"]
      561 DUPTABLE                         R44 K115 [{"Transparency"}]
      562 SETTABLEKS                       R25 R44 K114 ["Transparency"]
      564 CALL                             R42 2 1
      565 SETTABLEKS                       R42 R41 K110 ["Gradient"]
      567 GETUPVAL                         R42 0
      568 GETTABLEKS                       R42 R42 K46 ["createElement"]
      570 LOADK                            R43 K116 ["UIDragDetector"]
      571 NEWTABLE                         R44 8 0
      573 GETIMPORT                        R45 K119 [Enum.UIDragDetectorDragStyle.Scriptable]
      575 SETTABLEKS                       R45 R44 K120 ["DragStyle"]
      577 GETTABLEKS                       R45 R0 K35 ["canvasFrameRef"]
      579 GETTABLEKS                       R45 R45 K36 ["current"]
      581 SETTABLEKS                       R45 R44 K121 ["ReferenceUIInstance"]
      583 GETUPVAL                         R45 0
      584 GETTABLEKS                       R45 R45 K122 ["Event"]
      586 GETTABLEKS                       R45 R45 K123 ["DragStart"]
      588 SETTABLE                         R21 R44 R45
      589 GETUPVAL                         R45 0
      590 GETTABLEKS                       R45 R45 K122 ["Event"]
      592 GETTABLEKS                       R45 R45 K124 ["DragContinue"]
      594 SETTABLE                         R22 R44 R45
      595 GETUPVAL                         R45 0
      596 GETTABLEKS                       R45 R45 K122 ["Event"]
      598 GETTABLEKS                       R45 R45 K125 ["DragEnd"]
      600 SETTABLE                         R23 R44 R45
      601 CALL                             R42 2 1
      602 SETTABLEKS                       R42 R41 K111 ["DragDetector"]
      604 CALL                             R38 3 1
      605 SETTABLEKS                       R38 R37 K61 ["ResizeBarRight"]
      607 CALL                             R34 3 -1
      608 RETURN                           R34 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Constants"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Parent"]
       16 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Components"]
       23 GETTABLEKS                       R4 R4 K10 ["GraphContext"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K11 ["NodeViewTypes"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K5 [require]
       33 GETTABLEKS                       R6 R0 K9 ["Components"]
       35 GETTABLEKS                       R6 R6 K12 ["ParameterContext"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K5 [require]
       40 GETTABLEKS                       R7 R0 K9 ["Components"]
       42 GETTABLEKS                       R7 R7 K13 ["ParameterPaneBoundsContext"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K5 [require]
       47 GETIMPORT                        R8 K1 [script]
       49 GETTABLEKS                       R8 R8 K6 ["Constants"]
       51 CALL                             R7 1 1
       52 GETIMPORT                        R8 K5 [require]
       54 GETIMPORT                        R9 K1 [script]
       56 GETTABLEKS                       R9 R9 K14 ["ParameterPaneHeader"]
       58 CALL                             R8 1 1
       59 GETIMPORT                        R9 K5 [require]
       61 GETIMPORT                        R10 K1 [script]
       63 GETTABLEKS                       R10 R10 K15 ["ParameterPaneItem"]
       65 CALL                             R9 1 1
       66 GETIMPORT                        R10 K5 [require]
       68 GETTABLEKS                       R11 R0 K7 ["Parent"]
       70 GETTABLEKS                       R11 R11 K16 ["React"]
       72 CALL                             R10 1 1
       73 GETIMPORT                        R11 K5 [require]
       75 GETTABLEKS                       R12 R0 K7 ["Parent"]
       77 GETTABLEKS                       R12 R12 K17 ["ReactUtils"]
       79 CALL                             R11 1 1
       80 GETIMPORT                        R12 K5 [require]
       82 GETTABLEKS                       R13 R0 K7 ["Parent"]
       84 GETTABLEKS                       R13 R13 K18 ["SignalsReact"]
       86 CALL                             R12 1 1
       87 GETIMPORT                        R13 K5 [require]
       89 GETTABLEKS                       R14 R0 K7 ["Parent"]
       91 GETTABLEKS                       R14 R14 K19 ["SignalsUtils"]
       93 CALL                             R13 1 1
       94 GETIMPORT                        R14 K5 [require]
       96 GETTABLEKS                       R15 R0 K20 ["Util"]
       98 GETTABLEKS                       R15 R15 K21 ["isMultiOutputValueNodeClass"]
      100 CALL                             R14 1 1
      101 GETIMPORT                        R15 K5 [require]
      103 GETTABLEKS                       R16 R0 K22 ["Hooks"]
      105 GETTABLEKS                       R16 R16 K23 ["useAbsoluteSize"]
      107 CALL                             R15 1 1
      108 GETIMPORT                        R16 K5 [require]
      110 GETTABLEKS                       R17 R0 K22 ["Hooks"]
      112 GETTABLEKS                       R17 R17 K24 ["useOnStateChangedCursor"]
      114 CALL                             R16 1 1
      115 GETIMPORT                        R17 K5 [require]
      117 GETTABLEKS                       R18 R0 K22 ["Hooks"]
      119 GETTABLEKS                       R18 R18 K25 ["usePluginSetting"]
      121 CALL                             R17 1 1
      122 GETIMPORT                        R18 K5 [require]
      124 GETTABLEKS                       R19 R0 K26 ["Flags"]
      126 GETTABLEKS                       R19 R19 K27 ["getFFlagAnimGraphUIDisallowParameterNodeDeletionOnNodeDelete"]
      128 CALL                             R18 1 1
      129 GETIMPORT                        R19 K5 [require]
      131 GETTABLEKS                       R20 R0 K26 ["Flags"]
      133 GETTABLEKS                       R20 R20 K28 ["getFFlagAnimGraphUIEnableExpressionNodes"]
      135 CALL                             R19 1 1
      136 GETIMPORT                        R20 K5 [require]
      138 GETTABLEKS                       R21 R0 K26 ["Flags"]
      140 GETTABLEKS                       R21 R21 K29 ["getFFlagAnimGraphUIEnableValueNodes"]
      142 CALL                             R20 1 1
      143 GETIMPORT                        R21 K5 [require]
      145 GETTABLEKS                       R22 R0 K26 ["Flags"]
      147 GETTABLEKS                       R22 R22 K30 ["getFFlagAnimGraphUIScrollableParameterPane"]
      149 CALL                             R21 1 1
      150 GETTABLEKS                       R22 R13 K31 ["of"]
      152 LOADNIL                          R23
      153 CALL                             R22 1 1
      154 DUPCLOSURE                       R23 K32 [PROTO_14]
      155 CAPTURE                          VAL R10
      156 CAPTURE                          VAL R3
      157 CAPTURE                          VAL R12
      158 CAPTURE                          VAL R5
      159 CAPTURE                          VAL R6
      160 CAPTURE                          VAL R11
      161 CAPTURE                          VAL R2
      162 CAPTURE                          VAL R20
      163 CAPTURE                          VAL R22
      164 CAPTURE                          VAL R17
      165 CAPTURE                          VAL R7
      166 CAPTURE                          VAL R16
      167 CAPTURE                          VAL R15
      168 CAPTURE                          VAL R18
      169 CAPTURE                          VAL R1
      170 CAPTURE                          VAL R9
      171 CAPTURE                          VAL R19
      172 CAPTURE                          VAL R14
      173 CAPTURE                          VAL R21
      174 CAPTURE                          VAL R8
      175 RETURN                           R23 1
