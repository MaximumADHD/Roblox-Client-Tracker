PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["captures"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETTABLEKS                       R9 R6 K1 ["label"]
        9 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       11 MOVE                             R8 R1
       12 GETIMPORT                        R7 K4 [table.insert]
       14 CALL                             R7 2 0
       15 FORGLOOP                         R2 2 ; [-9]
       17 GETIMPORT                        R2 K6 [table.concat]
       19 MOVE                             R3 R1
       20 LOADK                            R4 K7 [" · "]
       21 CALL                             R2 2 -1
       22 RETURN                           R2 -1

PROTO_1:
        0 JUMPIFEQKNIL                     R1 ; [+3]
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 RETURN                           R0 1
        5 GETTABLEKS                       R4 R1 K0 ["AbsoluteSize"]
        7 GETTABLEKS                       R5 R2 K0 ["AbsoluteSize"]
        9 SUB                              R3 R4 R5
       10 GETIMPORT                        R4 K3 [Vector2.new]
       12 GETTABLEKS                       R6 R0 K4 ["X"]
       14 LOADN                            R7 0
       15 LOADN                            R9 0
       16 GETTABLEKS                       R10 R3 K4 ["X"]
       18 FASTCALL2                        MATH_MAX R9 R10 ; [+3]
       20 GETIMPORT                        R8 K7 [math.max]
       22 CALL                             R8 2 1
       23 FASTCALL                         MATH_CLAMP ; [+2]
       24 GETIMPORT                        R5 K9 [math.clamp]
       26 CALL                             R5 3 1
       27 GETTABLEKS                       R7 R0 K10 ["Y"]
       29 LOADN                            R8 0
       30 LOADN                            R10 0
       31 GETTABLEKS                       R11 R3 K10 ["Y"]
       33 FASTCALL2                        MATH_MAX R10 R11 ; [+3]
       35 GETIMPORT                        R9 K7 [math.max]
       37 CALL                             R9 2 1
       38 FASTCALL                         MATH_CLAMP ; [+2]
       39 GETIMPORT                        R6 K9 [math.clamp]
       41 CALL                             R6 3 1
       42 CALL                             R4 2 -1
       43 RETURN                           R4 -1

PROTO_2:
        0 JUMPIFNOT                        R0 ; [+4]
        1 GETTABLEKS                       R3 R0 K0 ["contexts"]
        3 GETTABLE                         R2 R3 R1
        4 RETURN                           R2 1
        5 LOADNIL                          R2
        6 RETURN                           R2 1

PROTO_3:
        0 NEWTABLE                         R0 0 3
        2 GETUPVAL                         R1 0
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 SETLIST                          R0 R1 3 [1]
        7 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onToolChanged"]
        3 LOADK                            R1 K1 ["none"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["findCapture"]
        3 LOADK                            R1 K1 ["selection"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_6:
        0 LOADB                            R1 1
        1 JUMPIFEQKS                       R0 K0 ["none"] ; [+8]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["activeTool"]
        6 JUMPIFEQ                         R0 R2 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 GETUPVAL                         R2 1
       11 MOVE                             R3 R1
       12 CALL                             R2 1 0
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K2 ["stopCapture"]
       16 MOVE                             R3 R1
       17 CALL                             R2 1 0
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K3 ["onToolChanged"]
       21 MOVE                             R3 R0
       22 CALL                             R2 1 0
       23 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["validate"]
        5 CALL                             R1 0 1
        6 JUMPIFNOT                        R1 ; [+5]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["onSave"]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["metadata"]
        3 GETTABLEKS                       R2 R2 K1 ["id"]
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K2 ["CurrentCamera"]
        9 GETUPVAL                         R2 2
       10 JUMPIF                           R2 ; [+21]
       11 JUMPIFNOT                        R0 ; [+5]
       12 GETTABLEKS                       R3 R0 K4 ["contexts"]
       14 GETTABLEKS                       R2 R3 K3 ["pen"]
       16 JUMP                             ; [+1]
       17 LOADNIL                          R2
       18 JUMPIFEQKNIL                     R2 ; [+13]
       20 JUMPIFNOT                        R1 ; [+11]
       21 GETUPVAL                         R2 3
       22 MOVE                             R3 R1
       23 GETUPVAL                         R4 4
       24 GETTABLEKS                       R4 R4 K5 ["readView"]
       26 GETTABLEKS                       R5 R0 K0 ["metadata"]
       28 GETTABLEKS                       R5 R5 K6 ["view"]
       30 CALL                             R4 1 -1
       31 CALL                             R2 -1 0
       32 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R2 R0 K0 ["metadata"]
        6 GETTABLEKS                       R2 R2 K1 ["id"]
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K2 ["CurrentCamera"]
       12 GETUPVAL                         R2 3
       13 JUMPIF                           R2 ; [+13]
       14 JUMPIFEQKNIL                     R1 ; [+12]
       16 GETUPVAL                         R2 4
       17 MOVE                             R3 R1
       18 GETUPVAL                         R4 5
       19 GETTABLEKS                       R4 R4 K3 ["readView"]
       21 GETTABLEKS                       R5 R0 K0 ["metadata"]
       23 GETTABLEKS                       R5 R5 K4 ["view"]
       25 CALL                             R4 1 -1
       26 CALL                             R2 -1 0
       27 RETURN                           R0 0

PROTO_11:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 LOADNIL                          R1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0
        6 GETUPVAL                         R0 2
        7 DUPCLOSURE                       R1 K0 [PROTO_11]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+32]
        4 JUMPIFEQKNIL                     R2 ; [+31]
        6 GETUPVAL                         R3 1
        7 GETIMPORT                        R4 K3 [Vector2.new]
        9 LOADN                            R6 0
       10 GETTABLEKS                       R9 R2 K4 ["AbsoluteSize"]
       12 GETTABLEKS                       R9 R9 K5 ["X"]
       14 GETTABLEKS                       R10 R1 K5 ["X"]
       16 SUB                              R8 R9 R10
       17 GETUPVAL                         R9 2
       18 GETTABLEKS                       R9 R9 K6 ["Gap"]
       20 GETTABLEKS                       R9 R9 K7 ["Medium"]
       22 SUB                              R7 R8 R9
       23 FASTCALL2                        MATH_MAX R6 R7 ; [+3]
       25 GETIMPORT                        R5 K10 [math.max]
       27 CALL                             R5 2 1
       28 GETUPVAL                         R6 2
       29 GETTABLEKS                       R6 R6 K6 ["Gap"]
       31 GETTABLEKS                       R6 R6 K7 ["Medium"]
       33 CALL                             R4 2 -1
       34 CALL                             R3 -1 0
       35 JUMP                             ; [+3]
       36 GETUPVAL                         R3 1
       37 LOADNIL                          R4
       38 CALL                             R3 1 0
       39 GETUPVAL                         R3 3
       40 NOT                              R4 R0
       41 CALL                             R3 1 0
       42 RETURN                           R0 0

PROTO_15:
        0 JUMPIFEQKNIL                     R0 ; [+55]
        2 GETUPVAL                         R3 0
        3 ADD                              R2 R0 R3
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["current"]
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K0 ["current"]
       10 JUMPIFEQKNIL                     R3 ; [+3]
       12 JUMPIFNOTEQKNIL                  R4 ; [+3]
       14 MOVE                             R1 R2
       15 RETURN                           R1 1
       16 GETTABLEKS                       R6 R3 K1 ["AbsoluteSize"]
       18 GETTABLEKS                       R7 R4 K1 ["AbsoluteSize"]
       20 SUB                              R5 R6 R7
       21 GETIMPORT                        R6 K4 [Vector2.new]
       23 GETTABLEKS                       R8 R2 K5 ["X"]
       25 LOADN                            R9 0
       26 LOADN                            R11 0
       27 GETTABLEKS                       R12 R5 K5 ["X"]
       29 FASTCALL2                        MATH_MAX R11 R12 ; [+3]
       31 GETIMPORT                        R10 K8 [math.max]
       33 CALL                             R10 2 1
       34 FASTCALL                         MATH_CLAMP ; [+2]
       35 GETIMPORT                        R7 K10 [math.clamp]
       37 CALL                             R7 3 1
       38 GETTABLEKS                       R9 R2 K11 ["Y"]
       40 LOADN                            R10 0
       41 LOADN                            R12 0
       42 GETTABLEKS                       R13 R5 K11 ["Y"]
       44 FASTCALL2                        MATH_MAX R12 R13 ; [+3]
       46 GETIMPORT                        R11 K8 [math.max]
       48 CALL                             R11 2 1
       49 FASTCALL                         MATH_CLAMP ; [+2]
       50 GETIMPORT                        R8 K10 [math.clamp]
       52 CALL                             R8 3 1
       53 CALL                             R6 2 1
       54 MOVE                             R1 R6
       55 RETURN                           R1 1
       56 LOADNIL                          R1
       57 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_17:
        0 JUMPIFEQKNIL                     R0 ; [+53]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["current"]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K0 ["current"]
        8 JUMPIFEQKNIL                     R2 ; [+3]
       10 JUMPIFNOTEQKNIL                  R3 ; [+3]
       12 MOVE                             R1 R0
       13 RETURN                           R1 1
       14 GETTABLEKS                       R5 R2 K1 ["AbsoluteSize"]
       16 GETTABLEKS                       R6 R3 K1 ["AbsoluteSize"]
       18 SUB                              R4 R5 R6
       19 GETIMPORT                        R5 K4 [Vector2.new]
       21 GETTABLEKS                       R7 R0 K5 ["X"]
       23 LOADN                            R8 0
       24 LOADN                            R10 0
       25 GETTABLEKS                       R11 R4 K5 ["X"]
       27 FASTCALL2                        MATH_MAX R10 R11 ; [+3]
       29 GETIMPORT                        R9 K8 [math.max]
       31 CALL                             R9 2 1
       32 FASTCALL                         MATH_CLAMP ; [+2]
       33 GETIMPORT                        R6 K10 [math.clamp]
       35 CALL                             R6 3 1
       36 GETTABLEKS                       R8 R0 K11 ["Y"]
       38 LOADN                            R9 0
       39 LOADN                            R11 0
       40 GETTABLEKS                       R12 R4 K11 ["Y"]
       42 FASTCALL2                        MATH_MAX R11 R12 ; [+3]
       44 GETIMPORT                        R10 K8 [math.max]
       46 CALL                             R10 2 1
       47 FASTCALL                         MATH_CLAMP ; [+2]
       48 GETIMPORT                        R7 K10 [math.clamp]
       50 CALL                             R7 3 1
       51 CALL                             R5 2 1
       52 MOVE                             R1 R5
       53 RETURN                           R1 1
       54 LOADNIL                          R1
       55 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+6]
        3 GETUPVAL                         R0 1
        4 JUMPIF                           R0 ; [+3]
        5 GETUPVAL                         R0 2
        6 LOADNIL                          R1
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 CALL                             R2 0 1
        8 GETTABLEKS                       R3 R0 K2 ["acquirePointer"]
       10 JUMPIF                           R3 ; [+3]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K3 ["acquire"]
       14 GETUPVAL                         R4 3
       15 GETTABLEKS                       R4 R4 K4 ["useRef"]
       17 LOADNIL                          R5
       18 CALL                             R4 1 1
       19 GETUPVAL                         R5 3
       20 GETTABLEKS                       R5 R5 K4 ["useRef"]
       22 LOADNIL                          R6
       23 CALL                             R5 1 1
       24 GETUPVAL                         R6 3
       25 GETTABLEKS                       R6 R6 K4 ["useRef"]
       27 LOADNIL                          R7
       28 CALL                             R6 1 1
       29 GETUPVAL                         R7 3
       30 GETTABLEKS                       R7 R7 K4 ["useRef"]
       32 LOADNIL                          R8
       33 CALL                             R7 1 1
       34 GETUPVAL                         R8 3
       35 GETTABLEKS                       R8 R8 K5 ["useMemo"]
       37 NEWCLOSURE                       R9 P0
       38 CAPTURE                          VAL R4
       39 CAPTURE                          VAL R5
       40 CAPTURE                          VAL R7
       41 NEWTABLE                         R10 0 0
       43 CALL                             R8 2 1
       44 GETUPVAL                         R9 3
       45 GETTABLEKS                       R9 R9 K6 ["useCallback"]
       47 NEWCLOSURE                       R10 P1
       48 CAPTURE                          VAL R2
       49 NEWTABLE                         R11 0 1
       51 GETTABLEKS                       R12 R2 K7 ["onToolChanged"]
       53 SETLIST                          R11 R12 1 [1]
       55 CALL                             R9 2 1
       56 GETUPVAL                         R10 4
       57 MOVE                             R11 R9
       58 GETTABLEKS                       R12 R0 K8 ["onSaveNote"]
       60 CALL                             R10 2 1
       61 GETUPVAL                         R11 5
       62 CALL                             R11 0 1
       63 GETUPVAL                         R12 3
       64 GETTABLEKS                       R12 R12 K9 ["useState"]
       66 LOADB                            R13 1
       67 CALL                             R12 1 2
       68 GETUPVAL                         R14 3
       69 GETTABLEKS                       R14 R14 K9 ["useState"]
       71 LOADB                            R15 0
       72 CALL                             R14 1 2
       73 GETUPVAL                         R16 3
       74 GETTABLEKS                       R16 R16 K9 ["useState"]
       76 LOADB                            R17 0
       77 CALL                             R16 1 2
       78 GETUPVAL                         R18 3
       79 GETTABLEKS                       R18 R18 K9 ["useState"]
       81 LOADNIL                          R19
       82 CALL                             R18 1 2
       83 JUMPIFNOTEQKNIL                  R18 ; [+2]
       85 LOADB                            R20 0 +1
       86 LOADB                            R20 1
       87 GETUPVAL                         R21 3
       88 GETTABLEKS                       R21 R21 K9 ["useState"]
       90 LOADNIL                          R22
       91 CALL                             R21 1 2
       92 GETUPVAL                         R23 6
       93 GETTABLEKS                       R24 R10 K10 ["draft"]
       95 CALL                             R23 1 1
       96 GETUPVAL                         R25 7
       97 GETTABLEKS                       R25 R25 K11 ["findCapture"]
       99 GETTABLEKS                       R26 R10 K10 ["draft"]
      101 LOADK                            R27 K12 ["pen"]
      102 CALL                             R25 2 1
      103 JUMPIFNOTEQKNIL                  R25 ; [+2]
      105 LOADB                            R24 0 +1
      106 LOADB                            R24 1
      107 GETUPVAL                         R25 3
      108 GETTABLEKS                       R25 R25 K6 ["useCallback"]
      110 NEWCLOSURE                       R26 P2
      111 CAPTURE                          VAL R10
      112 NEWTABLE                         R27 0 1
      114 GETTABLEKS                       R28 R10 K11 ["findCapture"]
      116 SETLIST                          R27 R28 1 [1]
      118 CALL                             R25 2 1
      119 GETUPVAL                         R26 8
      120 DUPTABLE                         R27 K19 [{"plugin", "activeTool", "isToolActive", "getNoteSelection", "onCaptureChanged", "onCaptureRemoved"}]
      121 GETTABLEKS                       R28 R0 K13 ["plugin"]
      123 SETTABLEKS                       R28 R27 K13 ["plugin"]
      125 GETTABLEKS                       R28 R2 K14 ["activeTool"]
      127 SETTABLEKS                       R28 R27 K14 ["activeTool"]
      129 GETTABLEKS                       R28 R2 K15 ["isToolActive"]
      131 SETTABLEKS                       R28 R27 K15 ["isToolActive"]
      133 SETTABLEKS                       R25 R27 K16 ["getNoteSelection"]
      135 GETTABLEKS                       R28 R10 K17 ["onCaptureChanged"]
      137 SETTABLEKS                       R28 R27 K17 ["onCaptureChanged"]
      139 GETTABLEKS                       R28 R10 K18 ["onCaptureRemoved"]
      141 SETTABLEKS                       R28 R27 K18 ["onCaptureRemoved"]
      143 CALL                             R26 1 0
      144 GETUPVAL                         R26 9
      145 DUPTABLE                         R27 K22 [{"acquirePointer", "plugin", "activeTool", "editorUiRefs", "onCaptureChanged", "onDeactivated"}]
      146 SETTABLEKS                       R3 R27 K2 ["acquirePointer"]
      148 GETTABLEKS                       R28 R0 K13 ["plugin"]
      150 SETTABLEKS                       R28 R27 K13 ["plugin"]
      152 GETTABLEKS                       R28 R2 K14 ["activeTool"]
      154 SETTABLEKS                       R28 R27 K14 ["activeTool"]
      156 SETTABLEKS                       R8 R27 K20 ["editorUiRefs"]
      158 GETTABLEKS                       R28 R10 K17 ["onCaptureChanged"]
      160 SETTABLEKS                       R28 R27 K17 ["onCaptureChanged"]
      162 SETTABLEKS                       R9 R27 K21 ["onDeactivated"]
      164 CALL                             R26 1 2
      165 GETUPVAL                         R28 10
      166 DUPTABLE                         R29 K24 [{"acquirePointer", "plugin", "activeTool", "isSaving", "editorUiRefs", "onCaptureChanged", "onCaptureRemoved", "onDeactivated"}]
      167 SETTABLEKS                       R3 R29 K2 ["acquirePointer"]
      169 GETTABLEKS                       R30 R0 K13 ["plugin"]
      171 SETTABLEKS                       R30 R29 K13 ["plugin"]
      173 GETTABLEKS                       R30 R2 K14 ["activeTool"]
      175 SETTABLEKS                       R30 R29 K14 ["activeTool"]
      177 GETTABLEKS                       R30 R10 K23 ["isSaving"]
      179 SETTABLEKS                       R30 R29 K23 ["isSaving"]
      181 SETTABLEKS                       R8 R29 K20 ["editorUiRefs"]
      183 GETTABLEKS                       R30 R10 K17 ["onCaptureChanged"]
      185 SETTABLEKS                       R30 R29 K17 ["onCaptureChanged"]
      187 GETTABLEKS                       R30 R10 K18 ["onCaptureRemoved"]
      189 SETTABLEKS                       R30 R29 K18 ["onCaptureRemoved"]
      191 SETTABLEKS                       R9 R29 K21 ["onDeactivated"]
      193 CALL                             R28 1 1
      194 GETUPVAL                         R29 3
      195 GETTABLEKS                       R29 R29 K6 ["useCallback"]
      197 NEWCLOSURE                       R30 P3
      198 CAPTURE                          VAL R2
      199 CAPTURE                          VAL R26
      200 CAPTURE                          VAL R28
      201 NEWTABLE                         R31 0 4
      203 GETTABLEKS                       R32 R2 K14 ["activeTool"]
      205 MOVE                             R33 R26
      206 GETTABLEKS                       R34 R28 K25 ["stopCapture"]
      208 GETTABLEKS                       R35 R2 K7 ["onToolChanged"]
      210 SETLIST                          R31 R32 4 [1]
      212 CALL                             R29 2 1
      213 GETUPVAL                         R30 3
      214 GETTABLEKS                       R30 R30 K6 ["useCallback"]
      216 NEWCLOSURE                       R31 P4
      217 CAPTURE                          VAL R24
      218 CAPTURE                          VAL R28
      219 CAPTURE                          VAL R10
      220 NEWTABLE                         R32 0 3
      222 MOVE                             R33 R24
      223 GETTABLEKS                       R34 R28 K26 ["validate"]
      225 GETTABLEKS                       R35 R10 K27 ["onSave"]
      227 SETLIST                          R32 R33 3 [1]
      229 CALL                             R30 2 1
      230 GETUPVAL                         R31 3
      231 GETTABLEKS                       R31 R31 K6 ["useCallback"]
      233 NEWCLOSURE                       R32 P5
      234 CAPTURE                          VAL R22
      235 CAPTURE                          UPVAL U11
      236 CAPTURE                          VAL R24
      237 CAPTURE                          UPVAL U12
      238 CAPTURE                          UPVAL U13
      239 NEWTABLE                         R33 0 1
      241 MOVE                             R34 R24
      242 SETLIST                          R33 R34 1 [1]
      244 CALL                             R31 2 1
      245 GETUPVAL                         R32 3
      246 GETTABLEKS                       R32 R32 K6 ["useCallback"]
      248 NEWCLOSURE                       R33 P6
      249 CAPTURE                          VAL R22
      250 NEWTABLE                         R34 0 0
      252 CALL                             R32 2 1
      253 GETUPVAL                         R33 3
      254 GETTABLEKS                       R33 R33 K6 ["useCallback"]
      256 NEWCLOSURE                       R34 P7
      257 CAPTURE                          VAL R17
      258 CAPTURE                          VAL R22
      259 CAPTURE                          UPVAL U11
      260 CAPTURE                          VAL R24
      261 CAPTURE                          UPVAL U12
      262 CAPTURE                          UPVAL U13
      263 NEWTABLE                         R35 0 1
      265 MOVE                             R36 R24
      266 SETLIST                          R35 R36 1 [1]
      268 CALL                             R33 2 1
      269 GETUPVAL                         R34 3
      270 GETTABLEKS                       R34 R34 K6 ["useCallback"]
      272 NEWCLOSURE                       R35 P8
      273 CAPTURE                          VAL R20
      274 CAPTURE                          VAL R19
      275 CAPTURE                          VAL R17
      276 NEWTABLE                         R36 0 1
      278 MOVE                             R37 R20
      279 SETLIST                          R36 R37 1 [1]
      281 CALL                             R34 2 1
      282 GETUPVAL                         R35 3
      283 GETTABLEKS                       R35 R35 K6 ["useCallback"]
      285 NEWCLOSURE                       R36 P9
      286 CAPTURE                          VAL R17
      287 CAPTURE                          VAL R19
      288 NEWTABLE                         R37 0 0
      290 CALL                             R35 2 1
      291 GETUPVAL                         R36 3
      292 GETTABLEKS                       R36 R36 K6 ["useCallback"]
      294 NEWCLOSURE                       R37 P10
      295 CAPTURE                          VAL R6
      296 CAPTURE                          VAL R19
      297 CAPTURE                          VAL R1
      298 CAPTURE                          VAL R17
      299 NEWTABLE                         R38 0 1
      301 MOVE                             R39 R1
      302 SETLIST                          R38 R39 1 [1]
      304 CALL                             R36 2 1
      305 GETUPVAL                         R37 3
      306 GETTABLEKS                       R37 R37 K6 ["useCallback"]
      308 NEWCLOSURE                       R38 P11
      309 CAPTURE                          VAL R19
      310 CAPTURE                          VAL R6
      311 CAPTURE                          VAL R7
      312 NEWTABLE                         R39 0 0
      314 CALL                             R37 2 1
      315 GETUPVAL                         R38 3
      316 GETTABLEKS                       R38 R38 K6 ["useCallback"]
      318 NEWCLOSURE                       R39 P12
      319 CAPTURE                          VAL R19
      320 CAPTURE                          VAL R6
      321 CAPTURE                          VAL R7
      322 NEWTABLE                         R40 0 0
      324 CALL                             R38 2 1
      325 LOADB                            R39 0
      326 GETTABLEKS                       R40 R11 K28 ["notes"]
      328 LOADNIL                          R41
      329 LOADNIL                          R42
      330 FORGPREP                         R40
      331 GETTABLEKS                       R45 R44 K29 ["metadata"]
      333 GETTABLEKS                       R45 R45 K30 ["id"]
      335 JUMPIFNOTEQ                      R45 R21 ; [+2]
      337 LOADB                            R39 1
      338 FORGLOOP                         R40 2 ; [-8]
      340 GETUPVAL                         R40 3
      341 GETTABLEKS                       R40 R40 K31 ["useEffect"]
      343 NEWCLOSURE                       R41 P13
      344 CAPTURE                          VAL R21
      345 CAPTURE                          REF R39
      346 CAPTURE                          VAL R22
      347 NEWTABLE                         R42 0 2
      349 MOVE                             R43 R21
      350 MOVE                             R44 R39
      351 SETLIST                          R42 R43 2 [1]
      353 CALL                             R40 2 0
      354 NEWTABLE                         R40 0 0
      356 LOADNIL                          R41
      357 GETTABLEKS                       R42 R10 K23 ["isSaving"]
      359 JUMPIF                           R42 ; [+73]
      360 GETTABLEKS                       R42 R11 K28 ["notes"]
      362 LOADNIL                          R43
      363 LOADNIL                          R44
      364 FORGPREP                         R42
      365 GETTABLEKS                       R48 R46 K29 ["metadata"]
      367 GETTABLEKS                       R48 R48 K30 ["id"]
      369 JUMPIFEQ                         R48 R21 ; [+2]
      371 LOADB                            R47 0 +1
      372 LOADB                            R47 1
      373 JUMPIFNOT                        R47 ; [+1]
      374 MOVE                             R41 R46
      375 MOVE                             R48 R47
      376 JUMPIF                           R48 ; [+14]
      377 MOVE                             R48 R12
      378 JUMPIFNOT                        R48 ; [+12]
      379 GETTABLEKS                       R50 R46 K29 ["metadata"]
      381 GETTABLEKS                       R50 R50 K32 ["status"]
      383 JUMPIFEQKS                       R50 K33 ["done"] ; [+2]
      385 LOADB                            R49 0 +1
      386 LOADB                            R49 1
      387 JUMPIFEQ                         R49 R14 ; [+2]
      389 LOADB                            R48 0 +1
      390 LOADB                            R48 1
      391 JUMPIFNOT                        R48 ; [+39]
      392 GETTABLEKS                       R49 R46 K29 ["metadata"]
      394 GETTABLEKS                       R49 R49 K30 ["id"]
      396 GETUPVAL                         R50 14
      397 GETUPVAL                         R51 15
      398 DUPTABLE                         R52 K43 [{"note", "toolbarRef", "isOpen", "isReadOnly", "onOpen", "onClose", "onEdit", "onResolvedChanged", "onDelete"}]
      399 SETTABLEKS                       R46 R52 K34 ["note"]
      401 SETTABLEKS                       R4 R52 K35 ["toolbarRef"]
      403 SETTABLEKS                       R47 R52 K36 ["isOpen"]
      405 GETTABLEKS                       R54 R0 K44 ["areSavedNotesReadOnly"]
      407 JUMPIFEQKB                       R54 TRUE ; [+2]
      409 LOADB                            R53 0 +1
      410 LOADB                            R53 1
      411 SETTABLEKS                       R53 R52 K37 ["isReadOnly"]
      413 SETTABLEKS                       R31 R52 K38 ["onOpen"]
      415 SETTABLEKS                       R32 R52 K39 ["onClose"]
      417 GETTABLEKS                       R53 R11 K45 ["editNote"]
      419 SETTABLEKS                       R53 R52 K40 ["onEdit"]
      421 GETTABLEKS                       R53 R11 K46 ["setNoteResolved"]
      423 SETTABLEKS                       R53 R52 K41 ["onResolvedChanged"]
      425 GETTABLEKS                       R53 R11 K47 ["deleteNote"]
      427 SETTABLEKS                       R53 R52 K42 ["onDelete"]
      429 CALL                             R50 2 1
      430 SETTABLE                         R50 R40 R49
      431 FORGLOOP                         R42 2 ; [-67]
      433 JUMPIFNOT                        R41 ; [+5]
      434 GETTABLEKS                       R44 R41 K49 ["contexts"]
      436 GETTABLEKS                       R42 R44 K48 ["selection"]
      438 JUMP                             ; [+1]
      439 LOADNIL                          R42
      440 JUMPIFNOT                        R41 ; [+5]
      441 GETTABLEKS                       R45 R41 K49 ["contexts"]
      443 GETTABLEKS                       R43 R45 K12 ["pen"]
      445 JUMP                             ; [+1]
      446 LOADNIL                          R43
      447 GETUPVAL                         R44 14
      448 GETUPVAL                         R45 16
      449 DUPTABLE                         R46 K59 [{"notes", "isReadOnly", "showsOnlyResolved", "showsPins", "onShowsOnlyResolvedChanged", "onShowsPinsChanged", "onResolvedChanged", "isPoppedOut", "onPoppedOutChanged", "onMoved", "onClosed", "onNoteOpened"}]
      450 GETTABLEKS                       R47 R11 K28 ["notes"]
      452 SETTABLEKS                       R47 R46 K28 ["notes"]
      454 GETTABLEKS                       R48 R0 K44 ["areSavedNotesReadOnly"]
      456 JUMPIFEQKB                       R48 TRUE ; [+2]
      458 LOADB                            R47 0 +1
      459 LOADB                            R47 1
      460 SETTABLEKS                       R47 R46 K37 ["isReadOnly"]
      462 SETTABLEKS                       R14 R46 K50 ["showsOnlyResolved"]
      464 SETTABLEKS                       R12 R46 K51 ["showsPins"]
      466 SETTABLEKS                       R15 R46 K52 ["onShowsOnlyResolvedChanged"]
      468 SETTABLEKS                       R13 R46 K53 ["onShowsPinsChanged"]
      470 GETTABLEKS                       R47 R11 K46 ["setNoteResolved"]
      472 SETTABLEKS                       R47 R46 K41 ["onResolvedChanged"]
      474 SETTABLEKS                       R20 R46 K54 ["isPoppedOut"]
      476 SETTABLEKS                       R36 R46 K55 ["onPoppedOutChanged"]
      478 SETTABLEKS                       R37 R46 K56 ["onMoved"]
      480 SETTABLEKS                       R35 R46 K57 ["onClosed"]
      482 SETTABLEKS                       R33 R46 K58 ["onNoteOpened"]
      484 CALL                             R44 2 1
      485 GETUPVAL                         R45 14
      486 GETUPVAL                         R46 3
      487 GETTABLEKS                       R46 R46 K60 ["Fragment"]
      489 LOADNIL                          R47
      490 DUPTABLE                         R48 K70 [{"SavedNotePins", "OpenNoteOutline", "OpenNoteDrawing", "Ink", "CommentPinRing", "CommentPreviewRing", "Toolbar", "NotesListArea", "Composer"}]
      491 GETUPVAL                         R49 14
      492 GETUPVAL                         R50 3
      493 GETTABLEKS                       R50 R50 K60 ["Fragment"]
      495 LOADNIL                          R51
      496 MOVE                             R52 R40
      497 CALL                             R49 3 1
      498 SETTABLEKS                       R49 R48 K61 ["SavedNotePins"]
      500 JUMPIFNOT                        R42 ; [+7]
      501 GETUPVAL                         R49 14
      502 GETUPVAL                         R50 17
      503 DUPTABLE                         R51 K71 [{"selection"}]
      504 SETTABLEKS                       R42 R51 K48 ["selection"]
      506 CALL                             R49 2 1
      507 JUMP                             ; [+1]
      508 LOADNIL                          R49
      509 SETTABLEKS                       R49 R48 K62 ["OpenNoteOutline"]
      511 JUMPIFNOT                        R41 ; [+14]
      512 JUMPIFNOT                        R43 ; [+13]
      513 GETUPVAL                         R49 14
      514 GETUPVAL                         R50 18
      515 DUPTABLE                         R51 K74 [{"drawing", "view"}]
      516 SETTABLEKS                       R43 R51 K72 ["drawing"]
      518 GETTABLEKS                       R52 R41 K29 ["metadata"]
      520 GETTABLEKS                       R52 R52 K73 ["view"]
      522 SETTABLEKS                       R52 R51 K73 ["view"]
      524 CALL                             R49 2 1
      525 JUMP                             ; [+1]
      526 LOADNIL                          R49
      527 SETTABLEKS                       R49 R48 K63 ["OpenNoteDrawing"]
      529 GETTABLEKS                       R50 R2 K14 ["activeTool"]
      531 JUMPIFEQKS                       R50 K75 ["draw"] ; [+2]
      533 JUMPIFNOT                        R24 ; [+13]
      534 GETUPVAL                         R49 14
      535 GETUPVAL                         R50 19
      536 DUPTABLE                         R51 K78 [{"session", "onReady"}]
      537 GETTABLEKS                       R52 R28 K76 ["session"]
      539 SETTABLEKS                       R52 R51 K76 ["session"]
      541 GETTABLEKS                       R52 R28 K79 ["onRendererReady"]
      543 SETTABLEKS                       R52 R51 K77 ["onReady"]
      545 CALL                             R49 2 1
      546 JUMP                             ; [+1]
      547 LOADNIL                          R49
      548 SETTABLEKS                       R49 R48 K64 ["Ink"]
      550 JUMPIFNOT                        R23 ; [+7]
      551 GETUPVAL                         R49 14
      552 GETUPVAL                         R50 20
      553 DUPTABLE                         R51 K81 [{"hit"}]
      554 SETTABLEKS                       R23 R51 K80 ["hit"]
      556 CALL                             R49 2 1
      557 JUMP                             ; [+1]
      558 LOADNIL                          R49
      559 SETTABLEKS                       R49 R48 K65 ["CommentPinRing"]
      561 GETTABLEKS                       R50 R2 K14 ["activeTool"]
      563 JUMPIFNOTEQKS                    R50 K82 ["comment"] ; [+13]
      565 GETTABLEKS                       R50 R10 K23 ["isSaving"]
      567 JUMPIF                           R50 ; [+9]
      568 GETUPVAL                         R49 14
      569 GETUPVAL                         R50 21
      570 DUPTABLE                         R51 K84 [{"pointerRef", "editorUiRefs"}]
      571 SETTABLEKS                       R27 R51 K83 ["pointerRef"]
      573 SETTABLEKS                       R8 R51 K20 ["editorUiRefs"]
      575 CALL                             R49 2 1
      576 JUMP                             ; [+1]
      577 LOADNIL                          R49
      578 SETTABLEKS                       R49 R48 K66 ["CommentPreviewRing"]
      580 GETUPVAL                         R49 14
      581 GETUPVAL                         R50 22
      582 DUPTABLE                         R51 K88 [{"isVisible", "toolbarRef", "activeTool", "onToolChanged", "availableTools", "notesButton"}]
      583 GETTABLEKS                       R53 R10 K23 ["isSaving"]
      585 NOT                              R52 R53
      586 SETTABLEKS                       R52 R51 K85 ["isVisible"]
      588 SETTABLEKS                       R4 R51 K35 ["toolbarRef"]
      590 GETTABLEKS                       R52 R2 K14 ["activeTool"]
      592 SETTABLEKS                       R52 R51 K14 ["activeTool"]
      594 SETTABLEKS                       R29 R51 K7 ["onToolChanged"]
      596 GETTABLEKS                       R52 R0 K86 ["availableTools"]
      598 SETTABLEKS                       R52 R51 K86 ["availableTools"]
      600 GETUPVAL                         R52 14
      601 GETUPVAL                         R53 23
      602 DUPTABLE                         R54 K91 [{"isOpen", "isActive", "onActivated", "onClose"}]
      603 SETTABLEKS                       R16 R54 K36 ["isOpen"]
      605 OR                               R55 R16 R20
      606 SETTABLEKS                       R55 R54 K89 ["isActive"]
      608 SETTABLEKS                       R34 R54 K90 ["onActivated"]
      610 SETTABLEKS                       R35 R54 K39 ["onClose"]
      612 DUPTABLE                         R55 K93 [{"List"}]
      613 JUMPIFNOT                        R20 ; [+2]
      614 LOADNIL                          R56
      615 JUMP                             ; [+1]
      616 MOVE                             R56 R44
      617 SETTABLEKS                       R56 R55 K92 ["List"]
      619 CALL                             R52 3 1
      620 SETTABLEKS                       R52 R51 K87 ["notesButton"]
      622 CALL                             R49 2 1
      623 SETTABLEKS                       R49 R48 K67 ["Toolbar"]
      625 GETUPVAL                         R49 14
      626 GETUPVAL                         R50 0
      627 GETTABLEKS                       R50 R50 K94 ["View"]
      629 DUPTABLE                         R51 K101 [{["ref"], ["tag"] = "size-full", ["ZIndex"] = 4, ["onAbsoluteSizeChanged"]}]
      630 SETTABLEKS                       R6 R51 K95 ["ref"]
      632 SETTABLEKS                       R38 R51 K100 ["onAbsoluteSizeChanged"]
      634 DUPTABLE                         R52 K103 [{"PoppedOutNotesList"}]
      635 JUMPIFEQKNIL                     R18 ; [+27]
      637 GETTABLEKS                       R54 R10 K23 ["isSaving"]
      639 JUMPIF                           R54 ; [+23]
      640 GETUPVAL                         R53 14
      641 GETUPVAL                         R54 0
      642 GETTABLEKS                       R54 R54 K94 ["View"]
      644 DUPTABLE                         R55 K108 [{["ref"], ["tag"] = "auto-xy radius-medium bg-surface-100", ["Position"], ["onAbsoluteSizeChanged"], ["testId"] = "AnnotationsPoppedOutNotesList"}]
      645 SETTABLEKS                       R7 R55 K95 ["ref"]
      647 GETIMPORT                        R56 K111 [UDim2.fromOffset]
      649 GETTABLEKS                       R57 R18 K112 ["X"]
      651 GETTABLEKS                       R58 R18 K113 ["Y"]
      653 CALL                             R56 2 1
      654 SETTABLEKS                       R56 R55 K105 ["Position"]
      656 SETTABLEKS                       R38 R55 K100 ["onAbsoluteSizeChanged"]
      658 DUPTABLE                         R56 K93 [{"List"}]
      659 SETTABLEKS                       R44 R56 K92 ["List"]
      661 CALL                             R53 3 1
      662 JUMP                             ; [+1]
      663 LOADNIL                          R53
      664 SETTABLEKS                       R53 R52 K102 ["PoppedOutNotesList"]
      666 CALL                             R49 3 1
      667 SETTABLEKS                       R49 R48 K68 ["NotesListArea"]
      669 GETTABLEKS                       R50 R10 K10 ["draft"]
      671 JUMPIFNOT                        R50 ; [+56]
      672 GETTABLEKS                       R50 R2 K14 ["activeTool"]
      674 JUMPIFNOTEQKS                    R50 K75 ["draw"] ; [+4]
      676 GETTABLEKS                       R50 R28 K114 ["isDrawing"]
      678 JUMPIF                           R50 ; [+49]
      679 GETUPVAL                         R49 14
      680 GETUPVAL                         R50 24
      681 DUPTABLE                         R51 K125 [{["anchor"], ["toolbarRef"], ["composerRef"], ["text"], ["contextLabel"], ["onTextChanged"], ["onSave"], ["onCancel"], ["canSave"], ["hideComposer"], ["saveError"], ["testId"] = "AnnotationsDraftMarker"}]
      682 GETTABLEKS                       R52 R10 K10 ["draft"]
      684 GETTABLEKS                       R52 R52 K115 ["anchor"]
      686 SETTABLEKS                       R52 R51 K115 ["anchor"]
      688 SETTABLEKS                       R4 R51 K35 ["toolbarRef"]
      690 SETTABLEKS                       R5 R51 K116 ["composerRef"]
      692 GETTABLEKS                       R52 R10 K10 ["draft"]
      694 GETTABLEKS                       R52 R52 K117 ["text"]
      696 SETTABLEKS                       R52 R51 K117 ["text"]
      698 GETUPVAL                         R52 25
      699 GETTABLEKS                       R53 R10 K10 ["draft"]
      701 CALL                             R52 1 1
      702 SETTABLEKS                       R52 R51 K118 ["contextLabel"]
      704 GETTABLEKS                       R52 R10 K119 ["onTextChanged"]
      706 SETTABLEKS                       R52 R51 K119 ["onTextChanged"]
      708 SETTABLEKS                       R30 R51 K27 ["onSave"]
      710 GETTABLEKS                       R52 R10 K120 ["onCancel"]
      712 SETTABLEKS                       R52 R51 K120 ["onCancel"]
      714 GETTABLEKS                       R52 R10 K121 ["canSave"]
      716 SETTABLEKS                       R52 R51 K121 ["canSave"]
      718 GETTABLEKS                       R52 R10 K23 ["isSaving"]
      720 SETTABLEKS                       R52 R51 K122 ["hideComposer"]
      722 GETTABLEKS                       R52 R10 K123 ["saveError"]
      724 SETTABLEKS                       R52 R51 K123 ["saveError"]
      726 CALL                             R49 2 1
      727 JUMP                             ; [+1]
      728 LOADNIL                          R49
      729 SETTABLEKS                       R49 R48 K69 ["Composer"]
      731 CALL                             R45 3 -1
      732 CLOSEUPVALS                      R39
      733 RETURN                           R45 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Workspace"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Parent"]
       17 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Parent"]
       24 GETTABLEKS                       R4 R4 K12 ["React"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K13 ["Tools"]
       31 GETTABLEKS                       R5 R5 K14 ["UI"]
       33 GETTABLEKS                       R5 R5 K15 ["Toolbar"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K16 ["Viewport"]
       40 GETTABLEKS                       R6 R6 K14 ["UI"]
       42 GETTABLEKS                       R6 R6 K17 ["WorldNote"]
       44 CALL                             R5 1 1
       45 GETIMPORT                        R6 K9 [require]
       47 GETTABLEKS                       R7 R1 K16 ["Viewport"]
       49 GETTABLEKS                       R7 R7 K14 ["UI"]
       51 GETTABLEKS                       R7 R7 K18 ["SavedNotePin"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K9 [require]
       56 GETTABLEKS                       R8 R1 K19 ["Notes"]
       58 GETTABLEKS                       R8 R8 K20 ["Types"]
       60 CALL                             R7 1 1
       61 GETIMPORT                        R8 K9 [require]
       63 GETTABLEKS                       R9 R1 K13 ["Tools"]
       65 GETTABLEKS                       R9 R9 K20 ["Types"]
       67 CALL                             R8 1 1
       68 GETIMPORT                        R9 K9 [require]
       70 GETTABLEKS                       R10 R1 K13 ["Tools"]
       72 GETTABLEKS                       R10 R10 K21 ["useActiveTool"]
       74 CALL                             R9 1 1
       75 GETIMPORT                        R10 K9 [require]
       77 GETTABLEKS                       R11 R1 K13 ["Tools"]
       79 GETTABLEKS                       R11 R11 K22 ["Comment"]
       81 GETTABLEKS                       R11 R11 K23 ["useCommentCapture"]
       83 CALL                             R10 1 1
       84 GETIMPORT                        R11 K9 [require]
       86 GETTABLEKS                       R12 R1 K13 ["Tools"]
       88 GETTABLEKS                       R12 R12 K22 ["Comment"]
       90 GETTABLEKS                       R12 R12 K14 ["UI"]
       92 GETTABLEKS                       R12 R12 K24 ["CommentPinRing"]
       94 CALL                             R11 1 1
       95 GETIMPORT                        R12 K9 [require]
       97 GETTABLEKS                       R13 R1 K13 ["Tools"]
       99 GETTABLEKS                       R13 R13 K22 ["Comment"]
      101 GETTABLEKS                       R13 R13 K14 ["UI"]
      103 GETTABLEKS                       R13 R13 K25 ["CommentPreviewRing"]
      105 CALL                             R12 1 1
      106 GETIMPORT                        R13 K9 [require]
      108 GETTABLEKS                       R14 R1 K13 ["Tools"]
      110 GETTABLEKS                       R14 R14 K26 ["Selection"]
      112 GETTABLEKS                       R14 R14 K27 ["useSelectionCapture"]
      114 CALL                             R13 1 1
      115 GETIMPORT                        R14 K9 [require]
      117 GETTABLEKS                       R15 R1 K19 ["Notes"]
      119 GETTABLEKS                       R15 R15 K28 ["useNoteSession"]
      121 CALL                             R14 1 1
      122 GETIMPORT                        R15 K9 [require]
      124 GETTABLEKS                       R16 R1 K13 ["Tools"]
      126 GETTABLEKS                       R16 R16 K22 ["Comment"]
      128 GETTABLEKS                       R16 R16 K29 ["findPinHit"]
      130 CALL                             R15 1 1
      131 GETIMPORT                        R16 K9 [require]
      133 GETTABLEKS                       R17 R1 K19 ["Notes"]
      135 GETTABLEKS                       R17 R17 K30 ["NoteDraft"]
      137 CALL                             R16 1 1
      138 GETIMPORT                        R17 K9 [require]
      140 GETTABLEKS                       R18 R1 K13 ["Tools"]
      142 GETTABLEKS                       R18 R18 K31 ["Draw"]
      144 GETTABLEKS                       R18 R18 K32 ["useDrawCapture"]
      146 CALL                             R17 1 1
      147 GETIMPORT                        R18 K9 [require]
      149 GETTABLEKS                       R19 R1 K13 ["Tools"]
      151 GETTABLEKS                       R19 R19 K31 ["Draw"]
      153 GETTABLEKS                       R19 R19 K14 ["UI"]
      155 GETTABLEKS                       R19 R19 K33 ["DrawingCanvas"]
      157 CALL                             R18 1 1
      158 GETIMPORT                        R19 K9 [require]
      160 GETTABLEKS                       R20 R1 K34 ["Adapters"]
      162 GETTABLEKS                       R20 R20 K35 ["Pointer"]
      164 GETTABLEKS                       R20 R20 K36 ["Studio"]
      166 CALL                             R19 1 1
      167 GETIMPORT                        R20 K9 [require]
      169 GETTABLEKS                       R21 R1 K34 ["Adapters"]
      171 GETTABLEKS                       R21 R21 K36 ["Studio"]
      173 GETTABLEKS                       R21 R21 K37 ["useSavedNotes"]
      175 CALL                             R20 1 1
      176 GETIMPORT                        R21 K9 [require]
      178 GETTABLEKS                       R22 R1 K34 ["Adapters"]
      180 GETTABLEKS                       R22 R22 K38 ["Persistence"]
      182 GETTABLEKS                       R22 R22 K20 ["Types"]
      184 CALL                             R21 1 1
      185 GETIMPORT                        R22 K9 [require]
      187 GETTABLEKS                       R23 R1 K34 ["Adapters"]
      189 GETTABLEKS                       R23 R23 K38 ["Persistence"]
      191 GETTABLEKS                       R23 R23 K39 ["Serialization"]
      193 CALL                             R22 1 1
      194 GETIMPORT                        R23 K9 [require]
      196 GETTABLEKS                       R24 R1 K13 ["Tools"]
      198 GETTABLEKS                       R24 R24 K31 ["Draw"]
      200 GETTABLEKS                       R24 R24 K14 ["UI"]
      202 GETTABLEKS                       R24 R24 K40 ["SavedDrawing"]
      204 CALL                             R23 1 1
      205 GETIMPORT                        R24 K9 [require]
      207 GETTABLEKS                       R25 R1 K13 ["Tools"]
      209 GETTABLEKS                       R25 R25 K26 ["Selection"]
      211 GETTABLEKS                       R25 R25 K14 ["UI"]
      213 GETTABLEKS                       R25 R25 K41 ["SavedSelectionOutline"]
      215 CALL                             R24 1 1
      216 GETIMPORT                        R25 K9 [require]
      218 GETTABLEKS                       R26 R1 K16 ["Viewport"]
      220 GETTABLEKS                       R26 R26 K42 ["moveCameraToView"]
      222 CALL                             R25 1 1
      223 GETIMPORT                        R26 K9 [require]
      225 GETTABLEKS                       R27 R1 K19 ["Notes"]
      227 GETTABLEKS                       R27 R27 K14 ["UI"]
      229 GETTABLEKS                       R27 R27 K43 ["NotesButton"]
      231 CALL                             R26 1 1
      232 GETIMPORT                        R27 K9 [require]
      234 GETTABLEKS                       R28 R1 K19 ["Notes"]
      236 GETTABLEKS                       R28 R28 K14 ["UI"]
      238 GETTABLEKS                       R28 R28 K44 ["NotesList"]
      240 CALL                             R27 1 1
      241 GETTABLEKS                       R28 R3 K45 ["createElement"]
      243 DUPCLOSURE                       R29 K46 [PROTO_0]
      244 DUPCLOSURE                       R30 K47 [PROTO_1]
      245 DUPCLOSURE                       R31 K48 [PROTO_2]
      246 DUPCLOSURE                       R32 K49 [PROTO_20]
      247 CAPTURE                          VAL R2
      248 CAPTURE                          VAL R9
      249 CAPTURE                          VAL R19
      250 CAPTURE                          VAL R3
      251 CAPTURE                          VAL R14
      252 CAPTURE                          VAL R20
      253 CAPTURE                          VAL R15
      254 CAPTURE                          VAL R16
      255 CAPTURE                          VAL R13
      256 CAPTURE                          VAL R10
      257 CAPTURE                          VAL R17
      258 CAPTURE                          VAL R0
      259 CAPTURE                          VAL R25
      260 CAPTURE                          VAL R22
      261 CAPTURE                          VAL R28
      262 CAPTURE                          VAL R6
      263 CAPTURE                          VAL R27
      264 CAPTURE                          VAL R24
      265 CAPTURE                          VAL R23
      266 CAPTURE                          VAL R18
      267 CAPTURE                          VAL R11
      268 CAPTURE                          VAL R12
      269 CAPTURE                          VAL R4
      270 CAPTURE                          VAL R26
      271 CAPTURE                          VAL R5
      272 CAPTURE                          VAL R29
      273 RETURN                           R32 1
