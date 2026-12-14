PROTO_0:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["clear"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useEffect"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R1
        7 NEWTABLE                         R4 0 1
        9 MOVE                             R5 R1
       10 SETLIST                          R4 R5 1 [1]
       12 CALL                             R2 2 0
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K2 ["createElement"]
       16 GETTABLEKS                       R3 R0 K3 ["Session"]
       18 DUPTABLE                         R4 K9 [{"sessionId", "attributes", "restoredAttributes", "report", "remove"}]
       19 GETTABLEKS                       R5 R0 K4 ["sessionId"]
       21 SETTABLEKS                       R5 R4 K4 ["sessionId"]
       23 GETTABLEKS                       R5 R0 K5 ["attributes"]
       25 SETTABLEKS                       R5 R4 K5 ["attributes"]
       27 GETTABLEKS                       R5 R0 K6 ["restoredAttributes"]
       29 SETTABLEKS                       R5 R4 K6 ["restoredAttributes"]
       31 GETTABLEKS                       R5 R0 K7 ["report"]
       33 SETTABLEKS                       R5 R4 K7 ["report"]
       35 GETTABLEKS                       R5 R0 K8 ["remove"]
       37 SETTABLEKS                       R5 R4 K8 ["remove"]
       39 CALL                             R2 2 -1
       40 RETURN                           R2 -1

PROTO_2:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R9 R7 K0 ["sessionId"]
        8 GETTABLE                         R8 R1 R9
        9 JUMPIF                           R8 ; [+7]
       10 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       12 MOVE                             R9 R2
       13 MOVE                             R10 R7
       14 GETIMPORT                        R8 K3 [table.insert]
       16 CALL                             R8 2 0
       17 FORGLOOP                         R3 2 ; [-12]
       19 RETURN                           R2 1

PROTO_3:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETTABLEKS                       R6 R5 K0 ["sessionId"]
        8 LOADB                            R7 1
        9 SETTABLE                         R7 R0 R6
       10 FORGLOOP                         R1 2 ; [-5]
       12 GETIMPORT                        R1 K3 [table.clone]
       14 GETUPVAL                         R2 0
       15 CALL                             R1 1 1
       16 GETUPVAL                         R2 1
       17 GETUPVAL                         R3 2
       18 MOVE                             R4 R0
       19 CALL                             R2 2 3
       20 FORGPREP                         R2
       21 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       23 MOVE                             R8 R1
       24 MOVE                             R9 R6
       25 GETIMPORT                        R7 K5 [table.insert]
       27 CALL                             R7 2 0
       28 FORGLOOP                         R2 2 ; [-8]
       30 RETURN                           R1 1

PROTO_4:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETTABLEKS                       R6 R5 K0 ["sessionId"]
        8 LOADB                            R7 1
        9 SETTABLE                         R7 R0 R6
       10 FORGLOOP                         R1 2 ; [-5]
       12 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 0
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K0 ["current"]
        7 GETUPVAL                         R1 2
        8 JUMPIFNOTEQKNIL                  R1 ; [+2]
       10 RETURN                           R0 0
       11 MOVE                             R1 R0
       12 LOADNIL                          R2
       13 LOADNIL                          R3
       14 FORGPREP                         R1
       15 GETUPVAL                         R7 3
       16 GETTABLEKS                       R8 R5 K1 ["sessionId"]
       18 GETTABLE                         R6 R7 R8
       19 JUMPIF                           R6 ; [+6]
       20 GETUPVAL                         R6 2
       21 GETTABLEKS                       R7 R5 K1 ["sessionId"]
       23 GETTABLEKS                       R8 R5 K2 ["attributes"]
       25 CALL                             R6 2 0
       26 FORGLOOP                         R1 2 ; [-12]
       28 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 CALL                             R1 2 1
        4 RETURN                           R1 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["editSessionId"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 0
        6 NEWTABLE                         R1 0 0
        8 GETTABLEKS                       R2 R0 K1 ["boxes"]
       10 LOADNIL                          R3
       11 LOADNIL                          R4
       12 FORGPREP                         R2
       13 GETTABLEKS                       R7 R6 K2 ["sessionId"]
       15 LOADB                            R8 1
       16 SETTABLE                         R8 R1 R7
       17 FORGLOOP                         R2 2 ; [-5]
       19 GETUPVAL                         R2 1
       20 GETTABLEKS                       R3 R0 K1 ["boxes"]
       22 CALL                             R2 1 0
       23 GETUPVAL                         R2 2
       24 NEWCLOSURE                       R3 P0
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          VAL R1
       27 CALL                             R2 1 0
       28 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["Model"]
        8 GETTABLEKS                       R0 R0 K1 ["subscribeBoxes"]
       10 GETUPVAL                         R1 2
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CALL                             R0 2 -1
       17 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 NEWTABLE                         R3 1 0
        4 GETUPVAL                         R4 1
        5 LOADB                            R5 1
        6 SETTABLE                         R5 R3 R4
        7 CALL                             R1 2 1
        8 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Model"]
        3 GETTABLEKS                       R1 R1 K1 ["sendCommand"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["Remove"]
        9 MOVE                             R4 R0
       10 CALL                             R1 3 0
       11 GETUPVAL                         R1 3
       12 NEWCLOSURE                       R2 P0
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          VAL R0
       15 CALL                             R1 1 0
       16 GETIMPORT                        R1 K5 [task.spawn]
       18 GETUPVAL                         R2 5
       19 MOVE                             R3 R0
       20 GETUPVAL                         R4 6
       21 GETTABLEKS                       R4 R4 K6 ["Collapsed"]
       23 CALL                             R1 3 0
       24 RETURN                           R0 0

PROTO_11:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 DUPTABLE                         R4 K5 [{"sessionId", "attributes"}]
        5 GETUPVAL                         R5 0
        6 SETTABLEKS                       R5 R4 K3 ["sessionId"]
        8 GETUPVAL                         R5 1
        9 SETTABLEKS                       R5 R4 K4 ["attributes"]
       11 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       13 MOVE                             R3 R1
       14 GETIMPORT                        R2 K7 [table.insert]
       16 CALL                             R2 2 0
       17 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["GenerateGUID"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["NewAttributes"]
        8 GETUPVAL                         R2 2
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R1
       12 CALL                             R2 1 0
       13 GETIMPORT                        R2 K4 [task.spawn]
       15 GETUPVAL                         R3 3
       16 MOVE                             R4 R0
       17 GETUPVAL                         R5 4
       18 GETTABLEKS                       R5 R5 K5 ["Expanded"]
       20 CALL                             R2 3 0
       21 GETUPVAL                         R2 5
       22 GETTABLEKS                       R2 R2 K6 ["Model"]
       24 GETTABLEKS                       R2 R2 K7 ["sendCommand"]
       26 GETUPVAL                         R3 6
       27 GETUPVAL                         R4 7
       28 GETTABLEKS                       R4 R4 K8 ["Spawn"]
       30 MOVE                             R5 R0
       31 MOVE                             R6 R1
       32 CALL                             R2 4 0
       33 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 NEWTABLE                         R3 1 0
        4 GETUPVAL                         R4 1
        5 LOADB                            R5 1
        6 SETTABLE                         R5 R3 R4
        7 CALL                             R1 2 1
        8 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 0
        5 GETIMPORT                        R1 K2 [task.spawn]
        7 GETUPVAL                         R2 2
        8 MOVE                             R3 R0
        9 GETUPVAL                         R4 3
       10 GETTABLEKS                       R4 R4 K3 ["Collapsed"]
       12 CALL                             R1 3 0
       13 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Model"]
        3 GETTABLEKS                       R0 R0 K1 ["onIntent"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["Unspawned"]
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CAPTURE                          UPVAL U6
       14 CALL                             R0 3 -1
       15 RETURN                           R0 -1

PROTO_16:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETIMPORT                        R3 K2 [table.clone]
        7 GETUPVAL                         R4 1
        8 CALL                             R3 1 1
        9 SETTABLE                         R3 R1 R2
       10 RETURN                           R1 1

PROTO_17:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+8]
        7 FASTCALL1                        TYPEOF R1 ; [+3]
        8 MOVE                             R3 R1
        9 GETIMPORT                        R2 K1 [typeof]
       11 CALL                             R2 1 1
       12 JUMPIFEQKS                       R2 K3 ["table"] ; [+2]
       14 RETURN                           R0 0
       15 GETUPVAL                         R2 0
       16 NEWCLOSURE                       R3 P0
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R1
       19 CALL                             R2 1 0
       20 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Model"]
        3 GETTABLEKS                       R0 R0 K1 ["onIntent"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["Restore"]
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          UPVAL U3
       11 CALL                             R0 3 -1
       12 RETURN                           R0 -1

PROTO_19:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOT                        R2 ; [+4]
        3 GETTABLEKS                       R3 R2 K0 ["onAction"]
        5 MOVE                             R4 R1
        6 CALL                             R3 1 0
        7 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Model"]
        3 GETTABLEKS                       R0 R0 K1 ["onIntent"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["Action"]
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          UPVAL U3
       11 CALL                             R0 3 -1
       12 RETURN                           R0 -1

PROTO_21:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETUPVAL                         R7 1
        7 GETTABLEKS                       R8 R5 K0 ["sessionId"]
        9 GETTABLE                         R6 R7 R8
       10 JUMPIFNOT                        R6 ; [+23]
       11 DUPTABLE                         R9 K5 [{"id", "box", "attributes", "step"}]
       12 GETTABLEKS                       R10 R5 K0 ["sessionId"]
       14 SETTABLEKS                       R10 R9 K1 ["id"]
       16 GETTABLEKS                       R10 R6 K2 ["box"]
       18 SETTABLEKS                       R10 R9 K2 ["box"]
       20 GETTABLEKS                       R10 R6 K3 ["attributes"]
       22 SETTABLEKS                       R10 R9 K3 ["attributes"]
       24 GETTABLEKS                       R10 R6 K4 ["step"]
       26 SETTABLEKS                       R10 R9 K4 ["step"]
       28 FASTCALL2                        TABLE_INSERT R0 R9 ; [+4]
       30 MOVE                             R8 R0
       31 GETIMPORT                        R7 K8 [table.insert]
       33 CALL                             R7 2 0
       34 FORGLOOP                         R1 2 ; [-29]
       36 GETUPVAL                         R1 2
       37 GETTABLEKS                       R1 R1 K9 ["Model"]
       39 GETTABLEKS                       R1 R1 K10 ["publish"]
       41 GETUPVAL                         R2 3
       42 DUPTABLE                         R3 K14 [{"sessions", "expandedSessionId", "editSessionId"}]
       43 SETTABLEKS                       R0 R3 K11 ["sessions"]
       45 GETUPVAL                         R4 4
       46 SETTABLEKS                       R4 R3 K12 ["expandedSessionId"]
       48 GETUPVAL                         R4 5
       49 SETTABLEKS                       R4 R3 K13 ["editSessionId"]
       51 CALL                             R1 2 0
       52 GETUPVAL                         R2 4
       53 JUMPIFNOT                        R2 ; [+4]
       54 GETUPVAL                         R2 1
       55 GETUPVAL                         R3 4
       56 GETTABLE                         R1 R2 R3
       57 JUMP                             ; [+1]
       58 LOADNIL                          R1
       59 GETUPVAL                         R2 6
       60 GETUPVAL                         R3 4
       61 JUMPIFNOT                        R1 ; [+3]
       62 GETTABLEKS                       R4 R1 K15 ["panel"]
       64 JUMP                             ; [+1]
       65 LOADNIL                          R4
       66 CALL                             R2 2 0
       67 RETURN                           R0 0

PROTO_22:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 JUMPIFNOT                        R2 ; [+4]
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 0
        8 SETTABLE                         R3 R1 R2
        9 RETURN                           R1 1
       10 GETUPVAL                         R2 1
       11 LOADNIL                          R3
       12 SETTABLE                         R3 R1 R2
       13 RETURN                           R1 1

PROTO_23:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CALL                             R2 1 0
        6 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R0 R2
        2 JUMPIFNOTEQKNIL                  R1 ; [+2]
        4 RETURN                           R0 1
        5 GETIMPORT                        R1 K2 [table.clone]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 0
       10 LOADNIL                          R3
       11 SETTABLE                         R3 R1 R2
       12 RETURN                           R1 1

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R3
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R3
        5 CAPTURE                          VAL R0
        6 CALL                             R1 1 0
        7 GETUPVAL                         R0 2
        8 NEWCLOSURE                       R1 P1
        9 CAPTURE                          UPVAL U0
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_28:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETTABLEKS                       R2 R0 K1 ["Channel"]
        4 GETTABLEKS                       R3 R0 K2 ["EditSessionId"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["useContext"]
        9 GETUPVAL                         R5 1
       10 GETTABLEKS                       R5 R5 K4 ["Context"]
       12 CALL                             R4 1 1
       13 GETTABLEKS                       R5 R4 K5 ["setBoxPanelStateAsync"]
       15 GETUPVAL                         R6 0
       16 GETTABLEKS                       R6 R6 K6 ["useState"]
       18 GETUPVAL                         R7 2
       19 CALL                             R6 1 2
       20 GETUPVAL                         R8 0
       21 GETTABLEKS                       R8 R8 K6 ["useState"]
       23 GETUPVAL                         R9 2
       24 CALL                             R8 1 2
       25 GETUPVAL                         R10 0
       26 GETTABLEKS                       R10 R10 K6 ["useState"]
       28 NEWTABLE                         R11 0 0
       30 CALL                             R10 1 2
       31 GETUPVAL                         R12 0
       32 GETTABLEKS                       R12 R12 K6 ["useState"]
       34 NEWTABLE                         R13 0 0
       36 CALL                             R12 1 2
       37 GETUPVAL                         R14 0
       38 GETTABLEKS                       R14 R14 K7 ["useRef"]
       40 NEWTABLE                         R15 0 0
       42 CALL                             R14 1 1
       43 GETUPVAL                         R15 0
       44 GETTABLEKS                       R15 R15 K8 ["useMemo"]
       46 NEWCLOSURE                       R16 P0
       47 CAPTURE                          VAL R6
       48 CAPTURE                          UPVAL U3
       49 CAPTURE                          VAL R8
       50 NEWTABLE                         R17 0 2
       52 MOVE                             R18 R6
       53 MOVE                             R19 R8
       54 SETLIST                          R17 R18 2 [1]
       56 CALL                             R15 2 1
       57 GETUPVAL                         R16 0
       58 GETTABLEKS                       R16 R16 K8 ["useMemo"]
       60 NEWCLOSURE                       R17 P1
       61 CAPTURE                          VAL R15
       62 NEWTABLE                         R18 0 1
       64 MOVE                             R19 R15
       65 SETLIST                          R18 R19 1 [1]
       67 CALL                             R16 2 1
       68 GETTABLEKS                       R17 R0 K9 ["SessionEnded"]
       70 GETUPVAL                         R18 0
       71 GETTABLEKS                       R18 R18 K7 ["useRef"]
       73 MOVE                             R19 R15
       74 CALL                             R18 1 1
       75 GETUPVAL                         R19 0
       76 GETTABLEKS                       R19 R19 K10 ["useEffect"]
       78 NEWCLOSURE                       R20 P2
       79 CAPTURE                          VAL R18
       80 CAPTURE                          VAL R15
       81 CAPTURE                          VAL R17
       82 CAPTURE                          VAL R16
       83 NEWTABLE                         R21 0 3
       85 MOVE                             R22 R15
       86 MOVE                             R23 R16
       87 MOVE                             R24 R17
       88 SETLIST                          R21 R22 3 [1]
       90 CALL                             R19 2 0
       91 GETTABLEKS                       R20 R4 K11 ["expandedSessionId"]
       93 JUMPIFNOT                        R20 ; [+7]
       94 GETTABLEKS                       R21 R4 K11 ["expandedSessionId"]
       96 GETTABLE                         R20 R16 R21
       97 JUMPIFNOT                        R20 ; [+3]
       98 GETTABLEKS                       R19 R4 K11 ["expandedSessionId"]
      100 JUMP                             ; [+1]
      101 LOADNIL                          R19
      102 GETUPVAL                         R20 0
      103 GETTABLEKS                       R20 R20 K10 ["useEffect"]
      105 NEWCLOSURE                       R21 P3
      106 CAPTURE                          VAL R3
      107 CAPTURE                          VAL R2
      108 CAPTURE                          VAL R1
      109 CAPTURE                          VAL R7
      110 CAPTURE                          VAL R9
      111 CAPTURE                          UPVAL U3
      112 NEWTABLE                         R22 0 3
      114 MOVE                             R23 R1
      115 MOVE                             R24 R2
      116 MOVE                             R25 R3
      117 SETLIST                          R22 R23 3 [1]
      119 CALL                             R20 2 0
      120 GETUPVAL                         R20 0
      121 GETTABLEKS                       R20 R20 K12 ["useCallback"]
      123 NEWCLOSURE                       R21 P4
      124 CAPTURE                          VAL R2
      125 CAPTURE                          VAL R1
      126 CAPTURE                          UPVAL U4
      127 CAPTURE                          VAL R9
      128 CAPTURE                          UPVAL U3
      129 CAPTURE                          VAL R5
      130 CAPTURE                          UPVAL U5
      131 NEWTABLE                         R22 0 3
      133 MOVE                             R23 R1
      134 MOVE                             R24 R2
      135 MOVE                             R25 R5
      136 SETLIST                          R22 R23 3 [1]
      138 CALL                             R20 2 1
      139 GETUPVAL                         R21 6
      140 GETTABLEKS                       R21 R21 K13 ["useEventConnection"]
      142 GETTABLEKS                       R22 R0 K14 ["StartTriggered"]
      144 NEWCLOSURE                       R23 P5
      145 CAPTURE                          UPVAL U7
      146 CAPTURE                          VAL R0
      147 CAPTURE                          VAL R9
      148 CAPTURE                          VAL R5
      149 CAPTURE                          UPVAL U5
      150 CAPTURE                          VAL R2
      151 CAPTURE                          VAL R1
      152 CAPTURE                          UPVAL U4
      153 NEWTABLE                         R24 0 4
      155 MOVE                             R25 R1
      156 MOVE                             R26 R2
      157 GETTABLEKS                       R27 R0 K15 ["NewAttributes"]
      159 MOVE                             R28 R5
      160 SETLIST                          R24 R25 4 [1]
      162 CALL                             R21 3 0
      163 GETUPVAL                         R21 0
      164 GETTABLEKS                       R21 R21 K10 ["useEffect"]
      166 NEWCLOSURE                       R22 P6
      167 CAPTURE                          VAL R2
      168 CAPTURE                          VAL R1
      169 CAPTURE                          UPVAL U8
      170 CAPTURE                          VAL R9
      171 CAPTURE                          UPVAL U3
      172 CAPTURE                          VAL R5
      173 CAPTURE                          UPVAL U5
      174 NEWTABLE                         R23 0 3
      176 MOVE                             R24 R1
      177 MOVE                             R25 R2
      178 MOVE                             R26 R5
      179 SETLIST                          R23 R24 3 [1]
      181 CALL                             R21 2 0
      182 GETUPVAL                         R21 0
      183 GETTABLEKS                       R21 R21 K10 ["useEffect"]
      185 NEWCLOSURE                       R22 P7
      186 CAPTURE                          VAL R2
      187 CAPTURE                          VAL R1
      188 CAPTURE                          UPVAL U8
      189 CAPTURE                          VAL R13
      190 NEWTABLE                         R23 0 2
      192 MOVE                             R24 R1
      193 MOVE                             R25 R2
      194 SETLIST                          R23 R24 2 [1]
      196 CALL                             R21 2 0
      197 GETUPVAL                         R21 0
      198 GETTABLEKS                       R21 R21 K10 ["useEffect"]
      200 NEWCLOSURE                       R22 P8
      201 CAPTURE                          VAL R2
      202 CAPTURE                          VAL R1
      203 CAPTURE                          UPVAL U8
      204 CAPTURE                          VAL R10
      205 NEWTABLE                         R23 0 3
      207 MOVE                             R24 R1
      208 MOVE                             R25 R2
      209 MOVE                             R26 R10
      210 SETLIST                          R23 R24 3 [1]
      212 CALL                             R21 2 0
      213 GETTABLEKS                       R21 R0 K16 ["PublishPanel"]
      215 GETUPVAL                         R22 0
      216 GETTABLEKS                       R22 R22 K10 ["useEffect"]
      218 NEWCLOSURE                       R23 P9
      219 CAPTURE                          VAL R15
      220 CAPTURE                          VAL R10
      221 CAPTURE                          VAL R2
      222 CAPTURE                          VAL R1
      223 CAPTURE                          VAL R19
      224 CAPTURE                          VAL R3
      225 CAPTURE                          VAL R21
      226 NEWTABLE                         R24 0 7
      228 MOVE                             R25 R1
      229 MOVE                             R26 R2
      230 MOVE                             R27 R15
      231 MOVE                             R28 R10
      232 MOVE                             R29 R19
      233 MOVE                             R30 R3
      234 MOVE                             R31 R21
      235 SETLIST                          R24 R25 7 [1]
      237 CALL                             R22 2 0
      238 NEWCLOSURE                       R22 P10
      239 CAPTURE                          VAL R11
      240 NEWTABLE                         R23 0 0
      242 MOVE                             R24 R15
      243 LOADNIL                          R25
      244 LOADNIL                          R26
      245 FORGPREP                         R24
      246 GETTABLEKS                       R29 R28 K17 ["sessionId"]
      248 GETTABLEKS                       R31 R14 K18 ["current"]
      250 GETTABLE                         R30 R31 R29
      251 JUMPIFNOTEQKNIL                  R30 ; [+22]
      253 DUPTABLE                         R31 K22 [{"report", "remove", "clear"}]
      254 NEWCLOSURE                       R32 P11
      255 CAPTURE                          VAL R29
      256 CAPTURE                          VAL R11
      257 SETTABLEKS                       R32 R31 K19 ["report"]
      259 NEWCLOSURE                       R32 P12
      260 CAPTURE                          VAL R20
      261 CAPTURE                          VAL R29
      262 SETTABLEKS                       R32 R31 K20 ["remove"]
      264 NEWCLOSURE                       R32 P13
      265 CAPTURE                          VAL R29
      266 CAPTURE                          VAL R11
      267 CAPTURE                          VAL R13
      268 SETTABLEKS                       R32 R31 K21 ["clear"]
      270 MOVE                             R30 R31
      271 GETTABLEKS                       R31 R14 K18 ["current"]
      273 SETTABLE                         R30 R31 R29
      274 GETUPVAL                         R31 0
      275 GETTABLEKS                       R31 R31 K23 ["createElement"]
      277 GETUPVAL                         R32 9
      278 DUPTABLE                         R33 K27 [{"Session", "clear", "sessionId", "attributes", "restoredAttributes", "report", "remove"}]
      279 GETTABLEKS                       R34 R0 K24 ["Session"]
      281 SETTABLEKS                       R34 R33 K24 ["Session"]
      283 GETTABLEKS                       R34 R30 K21 ["clear"]
      285 SETTABLEKS                       R34 R33 K21 ["clear"]
      287 SETTABLEKS                       R29 R33 K17 ["sessionId"]
      289 GETTABLEKS                       R34 R28 K25 ["attributes"]
      291 SETTABLEKS                       R34 R33 K25 ["attributes"]
      293 GETTABLE                         R34 R12 R29
      294 SETTABLEKS                       R34 R33 K26 ["restoredAttributes"]
      296 GETTABLEKS                       R34 R30 K19 ["report"]
      298 SETTABLEKS                       R34 R33 K19 ["report"]
      300 GETTABLEKS                       R34 R30 K20 ["remove"]
      302 SETTABLEKS                       R34 R33 K20 ["remove"]
      304 CALL                             R31 2 1
      305 SETTABLE                         R31 R23 R29
      306 FORGLOOP                         R24 2 ; [-61]
      308 GETUPVAL                         R24 0
      309 GETTABLEKS                       R24 R24 K23 ["createElement"]
      311 GETUPVAL                         R25 0
      312 GETTABLEKS                       R25 R25 K28 ["Fragment"]
      314 LOADNIL                          R26
      315 MOVE                             R27 R23
      316 CALL                             R24 3 -1
      317 RETURN                           R24 -1

PROTO_29:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["Fragment"]
        6 DUPTABLE                         R3 K3 [{"key"}]
        7 GETTABLEKS                       R4 R0 K4 ["EditSessionId"]
        9 SETTABLEKS                       R4 R3 K2 ["key"]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K0 ["createElement"]
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K5 ["StandaloneDataModelProvider"]
       17 DUPTABLE                         R6 K8 [{"Plugin", "Channel", "EditSessionId"}]
       18 GETTABLEKS                       R7 R0 K6 ["Plugin"]
       20 SETTABLEKS                       R7 R6 K6 ["Plugin"]
       22 GETTABLEKS                       R7 R0 K7 ["Channel"]
       24 SETTABLEKS                       R7 R6 K7 ["Channel"]
       26 GETTABLEKS                       R7 R0 K4 ["EditSessionId"]
       28 SETTABLEKS                       R7 R6 K4 ["EditSessionId"]
       30 GETUPVAL                         R7 0
       31 GETTABLEKS                       R7 R7 K0 ["createElement"]
       33 GETUPVAL                         R8 2
       34 MOVE                             R9 R0
       35 CALL                             R7 2 -1
       36 CALL                             R4 -1 -1
       37 CALL                             R1 -1 -1
       38 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["ReactUtils"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K13 ["Src"]
       31 GETTABLEKS                       R5 R5 K14 ["Contexts"]
       33 GETTABLEKS                       R5 R5 K15 ["BoxPanelContext"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K13 ["Src"]
       40 GETTABLEKS                       R6 R6 K14 ["Contexts"]
       42 GETTABLEKS                       R6 R6 K15 ["BoxPanelContext"]
       44 GETTABLEKS                       R6 R6 K16 ["Enums"]
       46 GETTABLEKS                       R6 R6 K17 ["BoxPanelState"]
       48 CALL                             R5 1 1
       49 GETIMPORT                        R6 K9 [require]
       51 GETTABLEKS                       R7 R1 K13 ["Src"]
       53 GETTABLEKS                       R7 R7 K18 ["Util"]
       55 GETTABLEKS                       R7 R7 K19 ["BoxSessionsViewModel"]
       57 CALL                             R6 1 1
       58 GETTABLEKS                       R7 R6 K20 ["Commands"]
       60 GETTABLEKS                       R8 R6 K21 ["Intents"]
       62 DUPCLOSURE                       R9 K22 [PROTO_1]
       63 CAPTURE                          VAL R2
       64 GETIMPORT                        R10 K25 [table.freeze]
       66 NEWTABLE                         R11 0 0
       68 CALL                             R10 1 1
       69 DUPCLOSURE                       R11 K26 [PROTO_2]
       70 DUPCLOSURE                       R12 K27 [PROTO_28]
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R4
       73 CAPTURE                          VAL R10
       74 CAPTURE                          VAL R11
       75 CAPTURE                          VAL R7
       76 CAPTURE                          VAL R5
       77 CAPTURE                          VAL R3
       78 CAPTURE                          VAL R0
       79 CAPTURE                          VAL R8
       80 CAPTURE                          VAL R9
       81 DUPCLOSURE                       R13 K28 [PROTO_29]
       82 CAPTURE                          VAL R2
       83 CAPTURE                          VAL R4
       84 CAPTURE                          VAL R12
       85 RETURN                           R13 1
