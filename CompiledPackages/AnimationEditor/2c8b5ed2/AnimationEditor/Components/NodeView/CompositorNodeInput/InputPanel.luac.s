PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 MOVE                             R4 R1
        4 NAMECALL                         R2 R2 K1 ["SetPosition"]
        6 CALL                             R2 2 0
        7 GETUPVAL                         R2 1
        8 MOVE                             R3 R0
        9 CALL                             R2 1 0
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K2 ["inputDown"]
       13 GETUPVAL                         R3 3
       14 GETTABLEKS                       R3 R3 K3 ["NodeId"]
       16 MOVE                             R4 R0
       17 GETUPVAL                         R5 4
       18 GETTABLEKS                       R5 R5 K4 ["isShiftPressed"]
       20 CALL                             R5 0 1
       21 GETUPVAL                         R6 4
       22 GETTABLEKS                       R6 R6 K5 ["isCtrlPressed"]
       24 CALL                             R6 0 -1
       25 CALL                             R2 -1 0
       26 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 MOVE                             R4 R1
        4 NAMECALL                         R2 R2 K1 ["SetPosition"]
        6 CALL                             R2 2 0
        7 GETUPVAL                         R2 1
        8 LOADB                            R3 1
        9 CALL                             R2 1 0
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K0 ["current"]
       13 LOADNIL                          R3
       14 LOADNIL                          R4
       15 FORGPREP                         R2
       16 GETTABLEKS                       R7 R1 K2 ["Y"]
       18 GETTABLEKS                       R8 R6 K3 ["absolutePosition"]
       20 GETTABLEKS                       R8 R8 K2 ["Y"]
       22 JUMPIFNOTLT                      R8 R7 ; [+19]
       24 GETTABLEKS                       R7 R1 K2 ["Y"]
       26 GETTABLEKS                       R9 R6 K3 ["absolutePosition"]
       28 GETTABLEKS                       R9 R9 K2 ["Y"]
       30 GETTABLEKS                       R11 R6 K5 ["absoluteSize"]
       32 GETTABLEKS                       R11 R11 K2 ["Y"]
       34 DIVK                             R10 R11 K4 [2]
       35 ADD                              R8 R9 R10
       36 JUMPIFNOTLT                      R7 R8 ; [+5]
       38 GETUPVAL                         R7 3
       39 MOVE                             R8 R5
       40 CALL                             R7 1 0
       41 RETURN                           R0 0
       42 GETTABLEKS                       R7 R1 K2 ["Y"]
       44 GETTABLEKS                       R9 R6 K3 ["absolutePosition"]
       46 GETTABLEKS                       R9 R9 K2 ["Y"]
       48 GETTABLEKS                       R11 R6 K5 ["absoluteSize"]
       50 GETTABLEKS                       R11 R11 K2 ["Y"]
       52 DIVK                             R10 R11 K4 [2]
       53 ADD                              R8 R9 R10
       54 JUMPIFNOTLE                      R8 R7 ; [+18]
       56 GETTABLEKS                       R7 R1 K2 ["Y"]
       58 GETTABLEKS                       R9 R6 K3 ["absolutePosition"]
       60 GETTABLEKS                       R9 R9 K2 ["Y"]
       62 GETTABLEKS                       R10 R6 K5 ["absoluteSize"]
       64 GETTABLEKS                       R10 R10 K2 ["Y"]
       66 ADD                              R8 R9 R10
       67 JUMPIFNOTLT                      R7 R8 ; [+5]
       69 GETUPVAL                         R7 3
       70 ADDK                             R8 R5 K6 [1]
       71 CALL                             R7 1 0
       72 RETURN                           R0 0
       73 FORGLOOP                         R2 2 ; [-58]
       75 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+30]
        2 GETUPVAL                         R2 1
        3 JUMPIFEQKNIL                     R2 ; [+28]
        5 GETUPVAL                         R2 2
        6 JUMPIFEQKNIL                     R2 ; [+25]
        8 GETUPVAL                         R2 3
        9 GETTABLEKS                       R2 R2 K0 ["getSelectedIndices"]
       11 CALL                             R2 0 1
       12 LENGTH                           R3 R2
       13 JUMPIFNOTEQKN                    R3 K1 [0] ; [+7]
       15 NEWTABLE                         R3 0 1
       17 GETUPVAL                         R4 1
       18 SETLIST                          R3 R4 1 [1]
       20 MOVE                             R2 R3
       21 GETUPVAL                         R3 4
       22 GETTABLEKS                       R3 R3 K2 ["OnInputReordered"]
       24 MOVE                             R4 R2
       25 GETUPVAL                         R5 2
       26 CALL                             R3 2 0
       27 GETUPVAL                         R3 3
       28 GETTABLEKS                       R3 R3 K3 ["clearSelection"]
       30 CALL                             R3 0 0
       31 JUMP                             ; [+16]
       32 GETUPVAL                         R2 3
       33 GETTABLEKS                       R2 R2 K4 ["inputUp"]
       35 GETUPVAL                         R3 4
       36 GETTABLEKS                       R3 R3 K5 ["NodeId"]
       38 MOVE                             R4 R0
       39 GETUPVAL                         R5 5
       40 GETTABLEKS                       R5 R5 K6 ["isShiftPressed"]
       42 CALL                             R5 0 1
       43 GETUPVAL                         R6 5
       44 GETTABLEKS                       R6 R6 K7 ["isCtrlPressed"]
       46 CALL                             R6 0 -1
       47 CALL                             R2 -1 0
       48 GETUPVAL                         R2 6
       49 LOADNIL                          R3
       50 CALL                             R2 1 0
       51 GETUPVAL                         R2 7
       52 LOADNIL                          R3
       53 CALL                             R2 1 0
       54 GETUPVAL                         R2 8
       55 LOADB                            R3 0
       56 CALL                             R2 1 0
       57 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K2 ["ModifierKeysContext"]
       13 GETTABLEKS                       R3 R3 K1 ["Context"]
       15 CALL                             R2 1 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K3 ["useRef"]
       19 NEWTABLE                         R4 0 0
       21 CALL                             R3 1 1
       22 GETUPVAL                         R4 3
       23 GETTABLEKS                       R4 R4 K4 ["Hooks"]
       25 GETTABLEKS                       R4 R4 K5 ["useMeasurableRef"]
       27 GETIMPORT                        R5 K8 [Vector2.zero]
       29 CALL                             R4 1 1
       30 GETUPVAL                         R5 0
       31 GETTABLEKS                       R5 R5 K9 ["useState"]
       33 LOADB                            R6 0
       34 CALL                             R5 1 2
       35 GETUPVAL                         R7 0
       36 GETTABLEKS                       R7 R7 K9 ["useState"]
       38 LOADNIL                          R8
       39 CALL                             R7 1 2
       40 GETUPVAL                         R9 0
       41 GETTABLEKS                       R9 R9 K9 ["useState"]
       43 LOADNIL                          R10
       44 CALL                             R9 1 2
       45 GETUPVAL                         R11 0
       46 GETTABLEKS                       R11 R11 K10 ["useCallback"]
       48 NEWCLOSURE                       R12 P0
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R8
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R0
       53 CAPTURE                          VAL R2
       54 NEWTABLE                         R13 0 6
       56 MOVE                             R14 R4
       57 MOVE                             R15 R8
       58 GETTABLEKS                       R16 R1 K11 ["inputDown"]
       60 GETTABLEKS                       R17 R0 K12 ["NodeId"]
       62 GETTABLEKS                       R18 R2 K13 ["isShiftPressed"]
       64 CALL                             R18 0 1
       65 GETTABLEKS                       R19 R2 K14 ["isCtrlPressed"]
       67 CALL                             R19 0 -1
       68 SETLIST                          R13 R14 -1 [1]
       70 CALL                             R11 2 1
       71 GETUPVAL                         R12 0
       72 GETTABLEKS                       R12 R12 K10 ["useCallback"]
       74 NEWCLOSURE                       R13 P1
       75 CAPTURE                          VAL R4
       76 CAPTURE                          VAL R6
       77 CAPTURE                          VAL R3
       78 CAPTURE                          VAL R10
       79 NEWTABLE                         R14 0 5
       81 MOVE                             R15 R10
       82 MOVE                             R16 R9
       83 MOVE                             R17 R4
       84 GETTABLEKS                       R18 R3 K15 ["current"]
       86 MOVE                             R19 R6
       87 SETLIST                          R14 R15 5 [1]
       89 CALL                             R12 2 1
       90 GETUPVAL                         R13 0
       91 GETTABLEKS                       R13 R13 K10 ["useCallback"]
       93 NEWCLOSURE                       R14 P2
       94 CAPTURE                          VAL R5
       95 CAPTURE                          VAL R7
       96 CAPTURE                          VAL R9
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R0
       99 CAPTURE                          VAL R2
      100 CAPTURE                          VAL R8
      101 CAPTURE                          VAL R10
      102 CAPTURE                          VAL R6
      103 NEWTABLE                         R15 0 11
      105 GETTABLEKS                       R16 R0 K16 ["OnInputReordered"]
      107 MOVE                             R17 R7
      108 MOVE                             R18 R9
      109 MOVE                             R19 R8
      110 MOVE                             R20 R10
      111 MOVE                             R21 R6
      112 MOVE                             R22 R5
      113 GETTABLEKS                       R23 R1 K17 ["inputUp"]
      115 GETTABLEKS                       R24 R0 K12 ["NodeId"]
      117 GETTABLEKS                       R25 R2 K13 ["isShiftPressed"]
      119 CALL                             R25 0 1
      120 GETTABLEKS                       R26 R2 K14 ["isCtrlPressed"]
      122 CALL                             R26 0 -1
      123 SETLIST                          R15 R16 -1 [1]
      125 CALL                             R13 2 1
      126 DUPTABLE                         R14 K26 [{"absoluteSizesRef", "onDragStart", "onDragContinue", "onDragEnd", "draggedIndex", "highlightedIndex", "virtualRef", "isDragging"}]
      127 SETTABLEKS                       R3 R14 K18 ["absoluteSizesRef"]
      129 SETTABLEKS                       R11 R14 K19 ["onDragStart"]
      131 SETTABLEKS                       R12 R14 K20 ["onDragContinue"]
      133 SETTABLEKS                       R13 R14 K21 ["onDragEnd"]
      135 SETTABLEKS                       R7 R14 K22 ["draggedIndex"]
      137 SETTABLEKS                       R9 R14 K23 ["highlightedIndex"]
      139 SETTABLEKS                       R4 R14 K24 ["virtualRef"]
      141 SETTABLEKS                       R5 R14 K25 ["isDragging"]
      143 RETURN                           R14 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_5:
        0 JUMPIFNOTEQKS                    R0 K0 ["Hover"] ; [+5]
        2 GETUPVAL                         R1 0
        3 LOADB                            R2 1
        4 CALL                             R1 1 0
        5 RETURN                           R0 0
        6 JUMPIFNOTEQKS                    R0 K1 ["Default"] ; [+4]
        8 GETUPVAL                         R1 0
        9 LOADB                            R2 0
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeAbsoluteSizeState"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+10]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["dragHelper"]
        9 GETTABLEKS                       R2 R2 K2 ["absoluteSizesRef"]
       11 GETTABLEKS                       R2 R2 K3 ["current"]
       13 GETUPVAL                         R3 2
       14 SETTABLE                         R1 R2 R3
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K1 ["dragHelper"]
       19 GETTABLEKS                       R2 R2 K2 ["absoluteSizesRef"]
       21 GETTABLEKS                       R2 R2 K3 ["current"]
       23 GETUPVAL                         R3 2
       24 LOADNIL                          R4
       25 SETTABLE                         R4 R2 R3
       26 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createEffect"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CALL                             R0 1 -1
        8 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["InputPanelProps"]
        3 GETTABLEKS                       R1 R1 K1 ["OnInputChanged"]
        5 JUMPIFNOT                        R1 ; [+8]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["InputPanelProps"]
        9 GETTABLEKS                       R1 R1 K1 ["OnInputChanged"]
       11 GETUPVAL                         R2 1
       12 MOVE                             R3 R0
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["InputPanelProps"]
        3 GETTABLEKS                       R0 R0 K1 ["OnInputDeleted"]
        5 JUMPIFNOT                        R0 ; [+7]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["InputPanelProps"]
        9 GETTABLEKS                       R0 R0 K1 ["OnInputDeleted"]
       11 GETUPVAL                         R1 1
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["InputPanelProps"]
        3 GETTABLEKS                       R1 R1 K1 ["OnInputRenamed"]
        5 JUMPIFNOT                        R1 ; [+8]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["InputPanelProps"]
        9 GETTABLEKS                       R1 R1 K1 ["OnInputRenamed"]
       11 GETUPVAL                         R2 1
       12 MOVE                             R3 R0
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["dragHelper"]
        3 GETTABLEKS                       R2 R2 K1 ["onDragStart"]
        5 GETUPVAL                         R3 1
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["dragHelper"]
        3 GETTABLEKS                       R2 R2 K1 ["onDragContinue"]
        5 GETUPVAL                         R3 1
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["dragHelper"]
        3 GETTABLEKS                       R2 R2 K1 ["onDragEnd"]
        5 GETUPVAL                         R3 1
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 RETURN                           R0 0

PROTO_14:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["input"]
        3 GETTABLEKS                       R0 R0 K1 ["ConnectedNodeId"]
        5 JUMPIF                           R0 ; [+6]
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K2 ["createComputed"]
        9 DUPCLOSURE                       R1 K3 [PROTO_14]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1
       12 GETUPVAL                         R0 2
       13 GETTABLEKS                       R0 R0 K4 ["nodePayloadDispatcher"]
       15 GETTABLEKS                       R0 R0 K5 ["observe"]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K0 ["input"]
       20 GETTABLEKS                       R1 R1 K1 ["ConnectedNodeId"]
       22 CALL                             R0 1 -1
       23 RETURN                           R0 -1

PROTO_16:
        0 DUPTABLE                         R0 K1 [{"Weight"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["Weight"]
        4 GETUPVAL                         R1 1
        5 JUMPIFEQKNIL                     R1 ; [+11]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K2 ["editName"]
       10 JUMPIFEQKS                       R1 K3 [""] ; [+6]
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K2 ["editName"]
       15 SETTABLEKS                       R1 R0 K4 ["ConnectedNodeName"]
       17 GETUPVAL                         R1 3
       18 GETTABLEKS                       R1 R1 K5 ["join"]
       20 GETUPVAL                         R2 4
       21 GETTABLEKS                       R2 R2 K6 ["input"]
       23 MOVE                             R3 R0
       24 CALL                             R1 2 -1
       25 RETURN                           R1 -1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["GraphContext"]
        6 GETTABLEKS                       R2 R2 K2 ["Context"]
        8 CALL                             R1 1 1
        9 GETTABLEKS                       R2 R0 K3 ["index"]
       11 GETUPVAL                         R3 2
       12 CALL                             R3 0 1
       13 GETUPVAL                         R4 3
       14 GETTABLEKS                       R4 R4 K4 ["Hooks"]
       16 GETTABLEKS                       R4 R4 K5 ["useTokens"]
       18 CALL                             R4 0 1
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K6 ["useState"]
       22 LOADB                            R6 0
       23 CALL                             R5 1 2
       24 GETUPVAL                         R7 4
       25 GETTABLEKS                       R7 R7 K7 ["useRefToState"]
       27 MOVE                             R8 R5
       28 CALL                             R7 1 1
       29 GETUPVAL                         R8 0
       30 GETTABLEKS                       R8 R8 K8 ["useEffect"]
       32 NEWCLOSURE                       R9 P0
       33 CAPTURE                          VAL R7
       34 CAPTURE                          VAL R5
       35 NEWTABLE                         R10 0 1
       37 MOVE                             R11 R5
       38 SETLIST                          R10 R11 1 [1]
       40 CALL                             R8 2 0
       41 GETUPVAL                         R8 0
       42 GETTABLEKS                       R8 R8 K9 ["useCallback"]
       44 NEWCLOSURE                       R9 P1
       45 CAPTURE                          VAL R6
       46 NEWTABLE                         R10 0 1
       48 MOVE                             R11 R6
       49 SETLIST                          R10 R11 1 [1]
       51 CALL                             R8 2 1
       52 GETUPVAL                         R9 0
       53 GETTABLEKS                       R9 R9 K8 ["useEffect"]
       55 NEWCLOSURE                       R10 P2
       56 CAPTURE                          UPVAL U5
       57 CAPTURE                          VAL R3
       58 CAPTURE                          VAL R0
       59 CAPTURE                          VAL R2
       60 NEWTABLE                         R11 0 2
       62 GETTABLEKS                       R12 R3 K10 ["observeAbsoluteSizeState"]
       64 MOVE                             R13 R2
       65 SETLIST                          R11 R12 2 [1]
       67 CALL                             R9 2 0
       68 GETUPVAL                         R9 0
       69 GETTABLEKS                       R9 R9 K9 ["useCallback"]
       71 NEWCLOSURE                       R10 P3
       72 CAPTURE                          VAL R0
       73 CAPTURE                          VAL R2
       74 NEWTABLE                         R11 0 2
       76 GETTABLEKS                       R12 R0 K11 ["InputPanelProps"]
       78 GETTABLEKS                       R12 R12 K12 ["OnInputChanged"]
       80 MOVE                             R13 R2
       81 SETLIST                          R11 R12 2 [1]
       83 CALL                             R9 2 1
       84 GETUPVAL                         R10 0
       85 GETTABLEKS                       R10 R10 K9 ["useCallback"]
       87 NEWCLOSURE                       R11 P4
       88 CAPTURE                          VAL R0
       89 CAPTURE                          VAL R2
       90 NEWTABLE                         R12 0 2
       92 GETTABLEKS                       R13 R0 K11 ["InputPanelProps"]
       94 GETTABLEKS                       R13 R13 K13 ["OnInputDeleted"]
       96 MOVE                             R14 R2
       97 SETLIST                          R12 R13 2 [1]
       99 CALL                             R10 2 1
      100 GETUPVAL                         R11 0
      101 GETTABLEKS                       R11 R11 K9 ["useCallback"]
      103 NEWCLOSURE                       R12 P5
      104 CAPTURE                          VAL R0
      105 CAPTURE                          VAL R2
      106 NEWTABLE                         R13 0 2
      108 GETTABLEKS                       R14 R0 K11 ["InputPanelProps"]
      110 GETTABLEKS                       R14 R14 K14 ["OnInputRenamed"]
      112 MOVE                             R15 R2
      113 SETLIST                          R13 R14 2 [1]
      115 CALL                             R11 2 1
      116 GETUPVAL                         R12 0
      117 GETTABLEKS                       R12 R12 K9 ["useCallback"]
      119 NEWCLOSURE                       R13 P6
      120 CAPTURE                          VAL R0
      121 CAPTURE                          VAL R2
      122 NEWTABLE                         R14 0 2
      124 GETTABLEKS                       R15 R0 K15 ["dragHelper"]
      126 MOVE                             R16 R2
      127 SETLIST                          R14 R15 2 [1]
      129 CALL                             R12 2 1
      130 GETUPVAL                         R13 0
      131 GETTABLEKS                       R13 R13 K9 ["useCallback"]
      133 NEWCLOSURE                       R14 P7
      134 CAPTURE                          VAL R0
      135 CAPTURE                          VAL R2
      136 NEWTABLE                         R15 0 2
      138 GETTABLEKS                       R16 R0 K15 ["dragHelper"]
      140 MOVE                             R17 R2
      141 SETLIST                          R15 R16 2 [1]
      143 CALL                             R13 2 1
      144 GETUPVAL                         R14 0
      145 GETTABLEKS                       R14 R14 K9 ["useCallback"]
      147 NEWCLOSURE                       R15 P8
      148 CAPTURE                          VAL R0
      149 CAPTURE                          VAL R2
      150 NEWTABLE                         R16 0 2
      152 GETTABLEKS                       R17 R0 K15 ["dragHelper"]
      154 MOVE                             R18 R2
      155 SETLIST                          R16 R17 2 [1]
      157 CALL                             R14 2 1
      158 GETUPVAL                         R15 0
      159 GETTABLEKS                       R15 R15 K0 ["useContext"]
      161 GETUPVAL                         R16 6
      162 GETTABLEKS                       R16 R16 K2 ["Context"]
      164 CALL                             R15 1 1
      165 GETUPVAL                         R16 0
      166 GETTABLEKS                       R16 R16 K0 ["useContext"]
      168 GETUPVAL                         R17 7
      169 GETTABLEKS                       R17 R17 K2 ["Context"]
      171 CALL                             R16 1 1
      172 GETTABLEKS                       R17 R15 K16 ["isPreviewEnabled"]
      174 JUMPIF                           R17 ; [+2]
      175 GETTABLEKS                       R17 R16 K17 ["isPreviewRunning"]
      177 GETUPVAL                         R18 8
      178 GETTABLEKS                       R18 R18 K18 ["useObserveNodeWeight"]
      180 GETUPVAL                         R20 9
      181 CALL                             R20 0 1
      182 JUMPIFNOT                        R20 ; [+2]
      183 LOADNIL                          R19
      184 JUMP                             ; [+4]
      185 GETTABLEKS                       R19 R0 K19 ["input"]
      187 GETTABLEKS                       R19 R19 K20 ["ConnectedNodeId"]
      189 CALL                             R18 1 1
      190 GETUPVAL                         R19 8
      191 GETTABLEKS                       R19 R19 K21 ["useObserveInputWeight"]
      193 GETUPVAL                         R21 9
      194 CALL                             R21 0 1
      195 JUMPIFNOT                        R21 ; [+6]
      196 JUMPIFNOT                        R17 ; [+5]
      197 GETTABLEKS                       R20 R0 K11 ["InputPanelProps"]
      199 GETTABLEKS                       R20 R20 K22 ["NodeId"]
      201 JUMP                             ; [+1]
      202 LOADNIL                          R20
      203 GETTABLEKS                       R21 R0 K19 ["input"]
      205 GETTABLEKS                       R21 R21 K23 ["Name"]
      207 CALL                             R19 2 1
      208 GETUPVAL                         R20 10
      209 GETTABLEKS                       R20 R20 K24 ["useSignalState"]
      211 GETUPVAL                         R22 9
      212 CALL                             R22 0 1
      213 JUMPIFNOT                        R22 ; [+2]
      214 MOVE                             R21 R19
      215 JUMP                             ; [+1]
      216 MOVE                             R21 R18
      217 CALL                             R20 1 1
      218 GETUPVAL                         R21 0
      219 GETTABLEKS                       R21 R21 K25 ["useMemo"]
      221 NEWCLOSURE                       R22 P9
      222 CAPTURE                          VAL R0
      223 CAPTURE                          UPVAL U5
      224 CAPTURE                          VAL R1
      225 NEWTABLE                         R23 0 2
      227 GETTABLEKS                       R24 R0 K19 ["input"]
      229 GETTABLEKS                       R24 R24 K20 ["ConnectedNodeId"]
      231 GETTABLEKS                       R25 R1 K26 ["nodePayloadDispatcher"]
      233 GETTABLEKS                       R25 R25 K27 ["observe"]
      235 SETLIST                          R23 R24 2 [1]
      237 CALL                             R21 2 1
      238 GETUPVAL                         R22 10
      239 GETTABLEKS                       R22 R22 K24 ["useSignalState"]
      241 MOVE                             R23 R21
      242 CALL                             R22 1 1
      243 GETUPVAL                         R23 1
      244 GETTABLEKS                       R23 R23 K28 ["useNodeNames"]
      246 MOVE                             R24 R22
      247 JUMPIF                           R24 ; [+1]
      248 GETUPVAL                         R24 11
      249 CALL                             R23 1 1
      250 GETUPVAL                         R24 0
      251 GETTABLEKS                       R24 R24 K25 ["useMemo"]
      253 NEWCLOSURE                       R25 P10
      254 CAPTURE                          VAL R20
      255 CAPTURE                          VAL R22
      256 CAPTURE                          VAL R23
      257 CAPTURE                          UPVAL U12
      258 CAPTURE                          VAL R0
      259 NEWTABLE                         R26 0 4
      261 GETTABLEKS                       R27 R0 K19 ["input"]
      263 MOVE                             R28 R20
      264 MOVE                             R29 R22
      265 GETTABLEKS                       R30 R23 K29 ["editName"]
      267 SETLIST                          R26 R27 4 [1]
      269 CALL                             R24 2 1
      270 GETUPVAL                         R25 0
      271 GETTABLEKS                       R25 R25 K30 ["createElement"]
      273 GETUPVAL                         R26 0
      274 GETTABLEKS                       R26 R26 K31 ["Fragment"]
      276 NEWTABLE                         R27 0 0
      278 DUPTABLE                         R28 K34 [{"Divider", "Input"}]
      279 GETUPVAL                         R29 0
      280 GETTABLEKS                       R29 R29 K30 ["createElement"]
      282 GETUPVAL                         R30 13
      283 DUPTABLE                         R31 K37 [{"Highlighted", "LayoutOrder"}]
      284 GETTABLEKS                       R32 R0 K38 ["highlighted"]
      286 SETTABLEKS                       R32 R31 K35 ["Highlighted"]
      288 MULK                             R33 R2 K40 [2]
      289 SUBK                             R32 R33 K39 [1]
      290 SETTABLEKS                       R32 R31 K36 ["LayoutOrder"]
      292 CALL                             R29 2 1
      293 SETTABLEKS                       R29 R28 K32 ["Divider"]
      295 GETUPVAL                         R29 0
      296 GETTABLEKS                       R29 R29 K30 ["createElement"]
      298 GETUPVAL                         R30 3
      299 GETTABLEKS                       R30 R30 K41 ["View"]
      301 DUPTABLE                         R31 K48 [{["tag"] = "gap-small size-full-700 auto-xy", ["testId"], ["LayoutOrder"], ["ref"], ["onStateChanged"], ["backgroundStyle"]}]
      302 LOADK                            R32 K49 ["--compositor-node-input-%*"]
      303 MOVE                             R34 R2
      304 NAMECALL                         R32 R32 K50 ["format"]
      306 CALL                             R32 2 1
      307 SETTABLEKS                       R32 R31 K44 ["testId"]
      309 MULK                             R32 R2 K40 [2]
      310 SETTABLEKS                       R32 R31 K36 ["LayoutOrder"]
      312 GETTABLEKS                       R32 R3 K51 ["setFrame"]
      314 SETTABLEKS                       R32 R31 K45 ["ref"]
      316 SETTABLEKS                       R8 R31 K46 ["onStateChanged"]
      318 GETTABLEKS                       R33 R0 K52 ["selected"]
      320 JUMPIFNOT                        R33 ; [+12]
      321 DUPTABLE                         R32 K56 [{["Color3"], ["Transparency"] = 0.5}]
      322 GETTABLEKS                       R33 R4 K57 ["Color"]
      324 GETTABLEKS                       R33 R33 K58 ["System"]
      326 GETTABLEKS                       R33 R33 K59 ["Emphasis"]
      328 GETTABLEKS                       R33 R33 K53 ["Color3"]
      330 SETTABLEKS                       R33 R32 K53 ["Color3"]
      332 JUMP                             ; [+1]
      333 LOADNIL                          R32
      334 SETTABLEKS                       R32 R31 K47 ["backgroundStyle"]
      336 DUPTABLE                         R32 K62 [{"Content", "DragDetector"}]
      337 GETUPVAL                         R33 0
      338 GETTABLEKS                       R33 R33 K30 ["createElement"]
      340 GETTABLEKS                       R34 R0 K11 ["InputPanelProps"]
      342 GETTABLEKS                       R34 R34 K63 ["InputBuilder"]
      344 DUPTABLE                         R35 K78 [{"NodeId", "InputBuilderProps", "InputIndex", "Input", "GraphPayload", "Position", "Size", "PropertyLookup", "StateLookup", "text", "editName", "OnChanged", "OnDelete", "OnRename", "IsHovered", "IsSelected", "HasDuplicateName"}]
      345 GETTABLEKS                       R36 R0 K11 ["InputPanelProps"]
      347 GETTABLEKS                       R36 R36 K22 ["NodeId"]
      349 SETTABLEKS                       R36 R35 K22 ["NodeId"]
      351 GETTABLEKS                       R36 R0 K11 ["InputPanelProps"]
      353 GETTABLEKS                       R36 R36 K64 ["InputBuilderProps"]
      355 SETTABLEKS                       R36 R35 K64 ["InputBuilderProps"]
      357 SETTABLEKS                       R2 R35 K65 ["InputIndex"]
      359 SETTABLEKS                       R24 R35 K33 ["Input"]
      361 GETTABLEKS                       R36 R0 K66 ["GraphPayload"]
      363 SETTABLEKS                       R36 R35 K66 ["GraphPayload"]
      365 GETTABLEKS                       R36 R0 K67 ["Position"]
      367 SETTABLEKS                       R36 R35 K67 ["Position"]
      369 GETTABLEKS                       R36 R0 K68 ["Size"]
      371 SETTABLEKS                       R36 R35 K68 ["Size"]
      373 GETTABLEKS                       R36 R0 K69 ["PropertyLookup"]
      375 SETTABLEKS                       R36 R35 K69 ["PropertyLookup"]
      377 GETTABLEKS                       R36 R0 K70 ["StateLookup"]
      379 SETTABLEKS                       R36 R35 K70 ["StateLookup"]
      381 GETTABLEKS                       R36 R0 K71 ["text"]
      383 SETTABLEKS                       R36 R35 K71 ["text"]
      385 GETTABLEKS                       R36 R0 K29 ["editName"]
      387 SETTABLEKS                       R36 R35 K29 ["editName"]
      389 SETTABLEKS                       R9 R35 K72 ["OnChanged"]
      391 SETTABLEKS                       R10 R35 K73 ["OnDelete"]
      393 SETTABLEKS                       R11 R35 K74 ["OnRename"]
      395 MOVE                             R36 R5
      396 JUMPIFNOT                        R36 ; [+2]
      397 GETTABLEKS                       R36 R7 K79 ["current"]
      399 SETTABLEKS                       R36 R35 K75 ["IsHovered"]
      401 GETTABLEKS                       R36 R0 K52 ["selected"]
      403 SETTABLEKS                       R36 R35 K76 ["IsSelected"]
      405 GETTABLEKS                       R36 R0 K77 ["HasDuplicateName"]
      407 SETTABLEKS                       R36 R35 K77 ["HasDuplicateName"]
      409 CALL                             R33 2 1
      410 SETTABLEKS                       R33 R32 K60 ["Content"]
      412 GETUPVAL                         R33 0
      413 GETTABLEKS                       R33 R33 K30 ["createElement"]
      415 LOADK                            R34 K80 ["UIDragDetector"]
      416 NEWTABLE                         R35 4 0
      418 GETIMPORT                        R36 K84 [Enum.UIDragDetectorDragStyle.Scriptable]
      420 SETTABLEKS                       R36 R35 K85 ["DragStyle"]
      422 GETUPVAL                         R36 0
      423 GETTABLEKS                       R36 R36 K86 ["Event"]
      425 GETTABLEKS                       R36 R36 K87 ["DragStart"]
      427 SETTABLE                         R12 R35 R36
      428 GETUPVAL                         R36 0
      429 GETTABLEKS                       R36 R36 K86 ["Event"]
      431 GETTABLEKS                       R36 R36 K88 ["DragContinue"]
      433 SETTABLE                         R13 R35 R36
      434 GETUPVAL                         R36 0
      435 GETTABLEKS                       R36 R36 K86 ["Event"]
      437 GETTABLEKS                       R36 R36 K89 ["DragEnd"]
      439 SETTABLE                         R14 R35 R36
      440 CALL                             R33 2 1
      441 SETTABLEKS                       R33 R32 K61 ["DragDetector"]
      443 CALL                             R29 3 1
      444 SETTABLEKS                       R29 R28 K33 ["Input"]
      446 CALL                             R25 3 -1
      447 RETURN                           R25 -1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isDragging"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["draggedIndex"]
        7 JUMPIF                           R0 ; [+2]
        8 LOADNIL                          R0
        9 RETURN                           R0 1
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R0 R0 K2 ["createElement"]
       13 GETUPVAL                         R1 2
       14 DUPTABLE                         R2 K5 [{"virtualRef", "draggedIndex", "inputs"}]
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K3 ["virtualRef"]
       18 SETTABLEKS                       R3 R2 K3 ["virtualRef"]
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K1 ["draggedIndex"]
       23 SETTABLEKS                       R3 R2 K1 ["draggedIndex"]
       25 GETUPVAL                         R3 3
       26 GETTABLEKS                       R3 R3 K6 ["Inputs"]
       28 SETTABLEKS                       R3 R2 K4 ["inputs"]
       30 CALL                             R0 2 -1
       31 RETURN                           R0 -1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 MOVE                             R3 R0
        9 CALL                             R2 1 1
       10 NEWTABLE                         R3 0 0
       12 NEWTABLE                         R4 0 0
       14 GETTABLEKS                       R5 R0 K2 ["Inputs"]
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 FORGPREP                         R5
       19 GETUPVAL                         R11 3
       20 CALL                             R11 0 1
       21 JUMPIFNOT                        R11 ; [+3]
       22 GETTABLEKS                       R10 R9 K3 ["Name"]
       24 JUMP                             ; [+2]
       25 GETTABLEKS                       R10 R9 K4 ["ConnectedNodeName"]
       27 FASTCALL1                        TYPE R10 ; [+3]
       28 MOVE                             R12 R10
       29 GETIMPORT                        R11 K6 [type]
       31 CALL                             R11 1 1
       32 JUMPIFNOTEQKS                    R11 K7 ["string"] ; [+7]
       34 GETTABLE                         R11 R3 R10
       35 JUMPIFNOT                        R11 ; [+2]
       36 LOADB                            R11 1
       37 SETTABLE                         R11 R4 R8
       38 LOADB                            R11 1
       39 SETTABLE                         R11 R3 R10
       40 FORGLOOP                         R5 2 ; [-22]
       42 NEWTABLE                         R5 0 0
       44 GETTABLEKS                       R6 R0 K2 ["Inputs"]
       46 LOADNIL                          R7
       47 LOADNIL                          R8
       48 FORGPREP                         R6
       49 LOADK                            R11 K8 ["Input%*"]
       50 MOVE                             R13 R9
       51 NAMECALL                         R11 R11 K9 ["format"]
       53 CALL                             R11 2 1
       54 GETUPVAL                         R12 0
       55 GETTABLEKS                       R12 R12 K10 ["createElement"]
       57 GETUPVAL                         R13 4
       58 DUPTABLE                         R14 K25 [{"index", "highlighted", "selected", "dragHelper", "input", "InputPanelProps", "HasDuplicateName", "GraphPayload", "Position", "Size", "PropertyLookup", "StateLookup", "text", "editName"}]
       59 SETTABLEKS                       R9 R14 K11 ["index"]
       61 GETTABLEKS                       R16 R2 K26 ["highlightedIndex"]
       63 JUMPIFEQ                         R16 R9 ; [+2]
       65 LOADB                            R15 0 +1
       66 LOADB                            R15 1
       67 SETTABLEKS                       R15 R14 K12 ["highlighted"]
       69 GETTABLEKS                       R15 R1 K27 ["isInputSelected"]
       71 GETTABLEKS                       R16 R0 K28 ["NodeId"]
       73 MOVE                             R17 R9
       74 CALL                             R15 2 1
       75 SETTABLEKS                       R15 R14 K13 ["selected"]
       77 SETTABLEKS                       R2 R14 K14 ["dragHelper"]
       79 SETTABLEKS                       R10 R14 K15 ["input"]
       81 SETTABLEKS                       R0 R14 K16 ["InputPanelProps"]
       83 GETTABLE                         R15 R4 R9
       84 SETTABLEKS                       R15 R14 K17 ["HasDuplicateName"]
       86 GETTABLEKS                       R15 R0 K18 ["GraphPayload"]
       88 SETTABLEKS                       R15 R14 K18 ["GraphPayload"]
       90 GETTABLEKS                       R15 R0 K19 ["Position"]
       92 SETTABLEKS                       R15 R14 K19 ["Position"]
       94 GETTABLEKS                       R15 R0 K20 ["Size"]
       96 SETTABLEKS                       R15 R14 K20 ["Size"]
       98 GETTABLEKS                       R15 R0 K21 ["PropertyLookup"]
      100 SETTABLEKS                       R15 R14 K21 ["PropertyLookup"]
      102 GETTABLEKS                       R15 R0 K22 ["StateLookup"]
      104 SETTABLEKS                       R15 R14 K22 ["StateLookup"]
      106 GETTABLEKS                       R15 R0 K23 ["text"]
      108 SETTABLEKS                       R15 R14 K23 ["text"]
      110 GETTABLEKS                       R15 R0 K24 ["editName"]
      112 SETTABLEKS                       R15 R14 K24 ["editName"]
      114 CALL                             R12 2 1
      115 SETTABLE                         R12 R5 R11
      116 FORGLOOP                         R6 2 ; [-68]
      118 GETTABLEKS                       R7 R2 K26 ["highlightedIndex"]
      120 GETTABLEKS                       R10 R0 K2 ["Inputs"]
      122 LENGTH                           R9 R10
      123 ADDK                             R8 R9 K29 [1]
      124 JUMPIFEQ                         R7 R8 ; [+2]
      126 LOADB                            R6 0 +1
      127 LOADB                            R6 1
      128 GETUPVAL                         R7 0
      129 GETTABLEKS                       R7 R7 K10 ["createElement"]
      131 GETUPVAL                         R8 5
      132 DUPTABLE                         R9 K32 [{"LayoutOrder", "Highlighted"}]
      133 GETTABLEKS                       R14 R0 K2 ["Inputs"]
      135 LENGTH                           R13 R14
      136 ADDK                             R12 R13 K29 [1]
      137 MULK                             R11 R12 K33 [2]
      138 SUBK                             R10 R11 K29 [1]
      139 SETTABLEKS                       R10 R9 K30 ["LayoutOrder"]
      141 SETTABLEKS                       R6 R9 K31 ["Highlighted"]
      143 CALL                             R7 2 1
      144 SETTABLEKS                       R7 R5 K34 ["NextDivider"]
      146 GETTABLEKS                       R7 R0 K35 ["AllowAddInput"]
      148 JUMPIFEQKB                       R7 FALSE ; [+109]
      150 GETUPVAL                         R7 0
      151 GETTABLEKS                       R7 R7 K10 ["createElement"]
      153 GETUPVAL                         R8 6
      154 GETTABLEKS                       R8 R8 K36 ["View"]
      156 DUPTABLE                         R9 K39 [{["tag"] = "col gap-small size-full-700 auto-y", ["LayoutOrder"]}]
      157 GETTABLEKS                       R13 R0 K2 ["Inputs"]
      159 LENGTH                           R12 R13
      160 ADDK                             R11 R12 K29 [1]
      161 MULK                             R10 R11 K33 [2]
      162 SETTABLEKS                       R10 R9 K30 ["LayoutOrder"]
      164 DUPTABLE                         R10 K41 [{"Input"}]
      165 GETTABLEKS                       R12 R0 K42 ["InputBuilderProps"]
      167 JUMPIFNOT                        R12 ; [+84]
      168 GETTABLEKS                       R12 R0 K28 ["NodeId"]
      170 JUMPIFNOT                        R12 ; [+81]
      171 GETUPVAL                         R12 7
      172 JUMPIFNOT                        R12 ; [+79]
      173 GETUPVAL                         R11 0
      174 GETTABLEKS                       R11 R11 K10 ["createElement"]
      176 GETUPVAL                         R12 7
      177 DUPTABLE                         R13 K46 [{["Name"], ["Label"], ["HideWeight"] = True, ["InputBuilderProps"], ["Input"], ["NodeId"], ["LayoutOrder"], ["Position"], ["PropertyLookup"], ["Size"], ["StateLookup"], ["text"], ["editName"], ["GraphPayload"]}]
      178 LOADK                            R14 K8 ["Input%*"]
      179 GETTABLEKS                       R17 R0 K2 ["Inputs"]
      181 LENGTH                           R16 R17
      182 NAMECALL                         R14 R14 K9 ["format"]
      184 CALL                             R14 2 1
      185 SETTABLEKS                       R14 R13 K3 ["Name"]
      187 GETUPVAL                         R14 8
      188 GETTABLEKS                       R14 R14 K47 ["NEW_INPUT"]
      190 SETTABLEKS                       R14 R13 K43 ["Label"]
      192 GETTABLEKS                       R14 R0 K42 ["InputBuilderProps"]
      194 SETTABLEKS                       R14 R13 K42 ["InputBuilderProps"]
      196 DUPTABLE                         R14 K51 [{["Name"], ["Weight"] = , ["Value"]}]
      197 LOADK                            R15 K8 ["Input%*"]
      198 GETTABLEKS                       R18 R0 K2 ["Inputs"]
      200 LENGTH                           R17 R18
      201 NAMECALL                         R15 R15 K9 ["format"]
      203 CALL                             R15 2 1
      204 SETTABLEKS                       R15 R14 K3 ["Name"]
      206 GETTABLEKS                       R15 R0 K52 ["NewInputDefaultValue"]
      208 SETTABLEKS                       R15 R14 K50 ["Value"]
      210 SETTABLEKS                       R14 R13 K40 ["Input"]
      212 GETTABLEKS                       R14 R0 K28 ["NodeId"]
      214 SETTABLEKS                       R14 R13 K28 ["NodeId"]
      216 GETTABLEKS                       R16 R0 K2 ["Inputs"]
      218 LENGTH                           R15 R16
      219 ADDK                             R14 R15 K29 [1]
      220 SETTABLEKS                       R14 R13 K30 ["LayoutOrder"]
      222 GETTABLEKS                       R14 R0 K19 ["Position"]
      224 SETTABLEKS                       R14 R13 K19 ["Position"]
      226 GETTABLEKS                       R14 R0 K21 ["PropertyLookup"]
      228 SETTABLEKS                       R14 R13 K21 ["PropertyLookup"]
      230 GETTABLEKS                       R14 R0 K20 ["Size"]
      232 SETTABLEKS                       R14 R13 K20 ["Size"]
      234 GETTABLEKS                       R14 R0 K22 ["StateLookup"]
      236 SETTABLEKS                       R14 R13 K22 ["StateLookup"]
      238 GETTABLEKS                       R14 R0 K23 ["text"]
      240 SETTABLEKS                       R14 R13 K23 ["text"]
      242 GETTABLEKS                       R14 R0 K24 ["editName"]
      244 SETTABLEKS                       R14 R13 K24 ["editName"]
      246 GETTABLEKS                       R14 R0 K18 ["GraphPayload"]
      248 SETTABLEKS                       R14 R13 K18 ["GraphPayload"]
      250 CALL                             R11 2 1
      251 JUMP                             ; [+1]
      252 LOADNIL                          R11
      253 SETTABLEKS                       R11 R10 K40 ["Input"]
      255 CALL                             R7 3 1
      256 SETTABLEKS                       R7 R5 K53 ["NextInput"]
      258 GETUPVAL                         R7 0
      259 GETTABLEKS                       R7 R7 K54 ["useMemo"]
      261 NEWCLOSURE                       R8 P0
      262 CAPTURE                          VAL R2
      263 CAPTURE                          UPVAL U0
      264 CAPTURE                          UPVAL U9
      265 CAPTURE                          VAL R0
      266 NEWTABLE                         R9 0 5
      268 GETTABLEKS                       R10 R2 K55 ["draggedIndex"]
      270 GETTABLEKS                       R11 R2 K56 ["virtualRef"]
      272 GETTABLEKS                       R12 R0 K2 ["Inputs"]
      274 GETTABLEKS                       R13 R2 K57 ["isDragging"]
      276 GETTABLEKS                       R14 R1 K58 ["getSelectedIndices"]
      278 CALL                             R14 0 -1
      279 SETLIST                          R9 R10 -1 [1]
      281 CALL                             R7 2 1
      282 GETUPVAL                         R8 0
      283 GETTABLEKS                       R8 R8 K10 ["createElement"]
      285 GETUPVAL                         R9 6
      286 GETTABLEKS                       R9 R9 K36 ["View"]
      288 DUPTABLE                         R10 K60 [{["tag"] = "col gap-none size-full-700 auto-y", ["LayoutOrder"]}]
      289 GETTABLEKS                       R11 R0 K30 ["LayoutOrder"]
      291 SETTABLEKS                       R11 R10 K30 ["LayoutOrder"]
      293 DUPTABLE                         R11 K63 [{"Children", "PopOver"}]
      294 GETUPVAL                         R12 0
      295 GETTABLEKS                       R12 R12 K10 ["createElement"]
      297 GETUPVAL                         R13 0
      298 GETTABLEKS                       R13 R13 K64 ["Fragment"]
      300 NEWTABLE                         R14 0 0
      302 MOVE                             R15 R5
      303 CALL                             R12 3 1
      304 SETTABLEKS                       R12 R11 K61 ["Children"]
      306 SETTABLEKS                       R7 R11 K62 ["PopOver"]
      308 CALL                             R8 3 -1
      309 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeView"]
       13 GETTABLEKS                       R2 R2 K8 ["CompositorNodes"]
       15 GETTABLEKS                       R2 R2 K9 ["CompositorStateUtils"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K10 ["Parent"]
       22 GETTABLEKS                       R3 R3 K11 ["Dash"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Components"]
       29 GETTABLEKS                       R4 R4 K7 ["NodeView"]
       31 GETTABLEKS                       R4 R4 K12 ["CompositorNodeInput"]
       33 GETTABLEKS                       R4 R4 K13 ["Divider"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K10 ["Parent"]
       40 GETTABLEKS                       R5 R5 K14 ["Foundation"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K15 ["Contexts"]
       47 GETTABLEKS                       R6 R6 K16 ["GraphPlayedContext"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Components"]
       54 GETTABLEKS                       R7 R7 K7 ["NodeView"]
       56 GETTABLEKS                       R7 R7 K12 ["CompositorNodeInput"]
       58 GETTABLEKS                       R7 R7 K17 ["InputPanelPopover"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K6 ["Components"]
       65 GETTABLEKS                       R8 R8 K7 ["NodeView"]
       67 GETTABLEKS                       R8 R8 K12 ["CompositorNodeInput"]
       69 GETTABLEKS                       R8 R8 K18 ["InputPanelTypes"]
       71 CALL                             R7 1 1
       72 GETIMPORT                        R8 K5 [require]
       74 GETTABLEKS                       R9 R0 K15 ["Contexts"]
       76 GETTABLEKS                       R9 R9 K19 ["InputSelectionContext"]
       78 CALL                             R8 1 1
       79 GETIMPORT                        R9 K5 [require]
       81 GETTABLEKS                       R10 R0 K10 ["Parent"]
       83 GETTABLEKS                       R10 R10 K20 ["NodeGraphing"]
       85 CALL                             R9 1 1
       86 GETIMPORT                        R10 K5 [require]
       88 GETTABLEKS                       R11 R0 K15 ["Contexts"]
       90 GETTABLEKS                       R11 R11 K21 ["PlayStateContext"]
       92 CALL                             R10 1 1
       93 GETIMPORT                        R11 K5 [require]
       95 GETTABLEKS                       R12 R0 K10 ["Parent"]
       97 GETTABLEKS                       R12 R12 K22 ["React"]
       99 CALL                             R11 1 1
      100 GETIMPORT                        R12 K5 [require]
      102 GETTABLEKS                       R13 R0 K10 ["Parent"]
      104 GETTABLEKS                       R13 R13 K23 ["ReactUtils"]
      106 CALL                             R12 1 1
      107 GETIMPORT                        R13 K5 [require]
      109 GETTABLEKS                       R14 R0 K10 ["Parent"]
      111 GETTABLEKS                       R14 R14 K24 ["Signals"]
      113 CALL                             R13 1 1
      114 GETIMPORT                        R14 K5 [require]
      116 GETTABLEKS                       R15 R0 K10 ["Parent"]
      118 GETTABLEKS                       R15 R15 K25 ["SignalsReact"]
      120 CALL                             R14 1 1
      121 GETIMPORT                        R15 K5 [require]
      123 GETTABLEKS                       R16 R0 K6 ["Components"]
      125 GETTABLEKS                       R16 R16 K7 ["NodeView"]
      127 GETTABLEKS                       R16 R16 K12 ["CompositorNodeInput"]
      129 GETTABLEKS                       R16 R16 K26 ["SimpleInput"]
      131 CALL                             R15 1 1
      132 GETIMPORT                        R16 K5 [require]
      134 GETTABLEKS                       R17 R0 K27 ["Hooks"]
      136 GETTABLEKS                       R17 R17 K28 ["useAbsoluteSize"]
      138 CALL                             R16 1 1
      139 GETIMPORT                        R17 K5 [require]
      141 GETTABLEKS                       R18 R0 K29 ["Flags"]
      143 GETTABLEKS                       R18 R18 K30 ["getFFlagAnimGraphUIInputIds"]
      145 CALL                             R17 1 1
      146 GETIMPORT                        R18 K5 [require]
      148 GETTABLEKS                       R19 R0 K29 ["Flags"]
      150 GETTABLEKS                       R19 R19 K31 ["getFFlagAnimGraphUI_AccurateInputWeights"]
      152 CALL                             R18 1 1
      153 DUPTABLE                         R19 K39 [{["id"] = "", ["nodeType"] = "", ["inputPinIds"], ["outputPinToConnectionMap"], ["inputPinToConnectionMap"], ["inputLabelPinToConnectionMap"]}]
      154 NEWTABLE                         R20 0 0
      156 SETTABLEKS                       R20 R19 K35 ["inputPinIds"]
      158 NEWTABLE                         R20 0 0
      160 SETTABLEKS                       R20 R19 K36 ["outputPinToConnectionMap"]
      162 NEWTABLE                         R20 0 0
      164 SETTABLEKS                       R20 R19 K37 ["inputPinToConnectionMap"]
      166 NEWTABLE                         R20 0 0
      168 SETTABLEKS                       R20 R19 K38 ["inputLabelPinToConnectionMap"]
      170 DUPCLOSURE                       R20 K40 [PROTO_3]
      171 CAPTURE                          VAL R11
      172 CAPTURE                          VAL R8
      173 CAPTURE                          VAL R9
      174 CAPTURE                          VAL R4
      175 DUPCLOSURE                       R21 K41 [PROTO_17]
      176 CAPTURE                          VAL R11
      177 CAPTURE                          VAL R9
      178 CAPTURE                          VAL R16
      179 CAPTURE                          VAL R4
      180 CAPTURE                          VAL R12
      181 CAPTURE                          VAL R13
      182 CAPTURE                          VAL R10
      183 CAPTURE                          VAL R5
      184 CAPTURE                          VAL R1
      185 CAPTURE                          VAL R18
      186 CAPTURE                          VAL R14
      187 CAPTURE                          VAL R19
      188 CAPTURE                          VAL R2
      189 CAPTURE                          VAL R3
      190 DUPCLOSURE                       R22 K42 [PROTO_19]
      191 CAPTURE                          VAL R11
      192 CAPTURE                          VAL R8
      193 CAPTURE                          VAL R20
      194 CAPTURE                          VAL R17
      195 CAPTURE                          VAL R21
      196 CAPTURE                          VAL R3
      197 CAPTURE                          VAL R4
      198 CAPTURE                          VAL R15
      199 CAPTURE                          VAL R7
      200 CAPTURE                          VAL R6
      201 RETURN                           R22 1
