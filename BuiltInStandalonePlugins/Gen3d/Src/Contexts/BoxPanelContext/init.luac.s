PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Expanded"]
        4 JUMPIFNOTEQ                      R1 R2 ; [+3]
        6 GETUPVAL                         R1 2
        7 RETURN                           R1 1
        8 GETUPVAL                         R2 2
        9 JUMPIFNOTEQ                      R0 R2 ; [+3]
       11 LOADNIL                          R1
       12 RETURN                           R1 1
       13 MOVE                             R1 R0
       14 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Expanded"]
        3 JUMPIFNOTEQ                      R1 R2 ; [+11]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["current"]
        8 GETTABLE                         R2 R3 R0
        9 JUMPIF                           R2 ; [+5]
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K1 ["current"]
       13 LOADB                            R3 1
       14 SETTABLE                         R3 R2 R0
       15 GETUPVAL                         R2 3
       16 NEWCLOSURE                       R3 P0
       17 CAPTURE                          VAL R1
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          VAL R0
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_2:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+12]
        3 LOADB                            R1 0
        4 GETUPVAL                         R3 0
        5 GETTABLE                         R2 R3 R0
        6 JUMPIFNOTEQKB                    R2 TRUE ; [+7]
        8 GETUPVAL                         R3 1
        9 GETTABLE                         R2 R3 R0
       10 JUMPIFEQKNIL                     R2 ; [+2]
       12 LOADB                            R1 0 +1
       13 LOADB                            R1 1
       14 JUMPIFNOT                        R1 ; [+2]
       15 LOADNIL                          R2
       16 RETURN                           R2 1
       17 MOVE                             R2 R0
       18 RETURN                           R2 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["editSessionId"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["current"]
        9 NEWTABLE                         R2 0 0
       11 GETTABLEKS                       R3 R0 K2 ["boxes"]
       13 LOADNIL                          R4
       14 LOADNIL                          R5
       15 FORGPREP                         R3
       16 GETTABLEKS                       R8 R7 K3 ["sessionId"]
       18 LOADB                            R9 1
       19 SETTABLE                         R9 R2 R8
       20 FORGLOOP                         R3 2 ; [-5]
       22 GETUPVAL                         R3 1
       23 SETTABLEKS                       R2 R3 K1 ["current"]
       25 MOVE                             R3 R2
       26 LOADNIL                          R4
       27 LOADNIL                          R5
       28 FORGPREP                         R3
       29 GETUPVAL                         R8 2
       30 GETTABLEKS                       R8 R8 K1 ["current"]
       32 LOADNIL                          R9
       33 SETTABLE                         R9 R8 R6
       34 FORGLOOP                         R3 1 ; [-6]
       36 GETUPVAL                         R3 3
       37 NEWCLOSURE                       R4 P0
       38 CAPTURE                          VAL R1
       39 CAPTURE                          VAL R2
       40 CALL                             R3 1 0
       41 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLE                         R1 R2 R0
        4 JUMPIF                           R1 ; [+5]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K0 ["current"]
        8 GETTABLE                         R1 R2 R0
        9 JUMPIFNOT                        R1 ; [+6]
       10 GETUPVAL                         R1 2
       11 MOVE                             R2 R0
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K1 ["Expanded"]
       15 CALL                             R1 2 0
       16 RETURN                           R0 0

PROTO_5:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 MOVE                             R2 R0
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["Collapsed"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 2
        9 LOADNIL                          R2
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 NEWTABLE                         R0 0 3
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K0 ["Model"]
       10 GETTABLEKS                       R1 R1 K1 ["subscribeBoxes"]
       12 GETUPVAL                         R2 2
       13 NEWCLOSURE                       R3 P0
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 CAPTURE                          UPVAL U5
       18 CALL                             R1 2 1
       19 GETUPVAL                         R2 1
       20 GETTABLEKS                       R2 R2 K0 ["Model"]
       22 GETTABLEKS                       R2 R2 K2 ["onIntent"]
       24 GETUPVAL                         R3 2
       25 GETUPVAL                         R4 6
       26 GETTABLEKS                       R4 R4 K3 ["Intents"]
       28 GETTABLEKS                       R4 R4 K4 ["Focus"]
       30 NEWCLOSURE                       R5 P1
       31 CAPTURE                          UPVAL U3
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          UPVAL U7
       34 CAPTURE                          UPVAL U8
       35 CALL                             R2 3 1
       36 GETUPVAL                         R3 1
       37 GETTABLEKS                       R3 R3 K0 ["Model"]
       39 GETTABLEKS                       R3 R3 K2 ["onIntent"]
       41 GETUPVAL                         R4 2
       42 GETUPVAL                         R5 6
       43 GETTABLEKS                       R5 R5 K3 ["Intents"]
       45 GETTABLEKS                       R5 R5 K5 ["Close"]
       47 NEWCLOSURE                       R6 P2
       48 CAPTURE                          UPVAL U7
       49 CAPTURE                          UPVAL U8
       50 CAPTURE                          UPVAL U5
       51 CALL                             R3 3 -1
       52 SETLIST                          R0 R1 -1 [1]
       54 NEWCLOSURE                       R1 P3
       55 CAPTURE                          VAL R0
       56 RETURN                           R1 1

PROTO_8:
        0 DUPTABLE                         R0 K2 [{"expandedSessionId", "setBoxPanelStateAsync"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["expandedSessionId"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["setBoxPanelStateAsync"]
        7 RETURN                           R0 1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETTABLEKS                       R2 R0 K1 ["Channel"]
        4 GETTABLEKS                       R3 R0 K2 ["EditSessionId"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["useState"]
        9 LOADNIL                          R5
       10 CALL                             R4 1 2
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K4 ["useRef"]
       14 NEWTABLE                         R7 0 0
       16 CALL                             R6 1 1
       17 GETUPVAL                         R7 0
       18 GETTABLEKS                       R7 R7 K4 ["useRef"]
       20 NEWTABLE                         R8 0 0
       22 CALL                             R7 1 1
       23 GETUPVAL                         R8 0
       24 GETTABLEKS                       R8 R8 K5 ["useCallback"]
       26 NEWCLOSURE                       R9 P0
       27 CAPTURE                          UPVAL U1
       28 CAPTURE                          VAL R6
       29 CAPTURE                          VAL R7
       30 CAPTURE                          VAL R5
       31 NEWTABLE                         R10 0 0
       33 CALL                             R8 2 1
       34 GETUPVAL                         R9 0
       35 GETTABLEKS                       R9 R9 K6 ["useEffect"]
       37 NEWCLOSURE                       R10 P1
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R1
       41 CAPTURE                          VAL R6
       42 CAPTURE                          VAL R7
       43 CAPTURE                          VAL R5
       44 CAPTURE                          UPVAL U2
       45 CAPTURE                          VAL R8
       46 CAPTURE                          UPVAL U1
       47 NEWTABLE                         R11 0 4
       49 MOVE                             R12 R1
       50 MOVE                             R13 R2
       51 MOVE                             R14 R3
       52 MOVE                             R15 R8
       53 SETLIST                          R11 R12 4 [1]
       55 CALL                             R9 2 0
       56 GETUPVAL                         R9 0
       57 GETTABLEKS                       R9 R9 K7 ["useMemo"]
       59 NEWCLOSURE                       R10 P2
       60 CAPTURE                          VAL R4
       61 CAPTURE                          VAL R8
       62 NEWTABLE                         R11 0 2
       64 MOVE                             R12 R4
       65 MOVE                             R13 R8
       66 SETLIST                          R11 R12 2 [1]
       68 CALL                             R9 2 1
       69 GETUPVAL                         R10 0
       70 GETTABLEKS                       R10 R10 K8 ["createElement"]
       72 GETUPVAL                         R11 3
       73 GETTABLEKS                       R11 R11 K9 ["Provider"]
       75 DUPTABLE                         R12 K11 [{"value"}]
       76 SETTABLEKS                       R9 R12 K10 ["value"]
       78 GETTABLEKS                       R13 R0 K12 ["children"]
       80 CALL                             R10 3 -1
       81 RETURN                           R10 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R0 K0 ["editSessionId"]
        3 GETUPVAL                         R4 1
        4 JUMPIFNOTEQ                      R3 R4 ; [+4]
        6 GETTABLEKS                       R2 R0 K1 ["expandedSessionId"]
        8 JUMP                             ; [+1]
        9 LOADNIL                          R2
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Edit"]
        3 GETTABLEKS                       R0 R0 K1 ["subscribe"]
        5 GETUPVAL                         R1 1
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CALL                             R0 2 -1
       10 RETURN                           R0 -1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Edit"]
        3 GETTABLEKS                       R2 R2 K1 ["sendIntent"]
        5 GETUPVAL                         R3 1
        6 GETUPVAL                         R5 2
        7 GETTABLEKS                       R5 R5 K2 ["Expanded"]
        9 JUMPIFNOTEQ                      R1 R5 ; [+7]
       11 GETUPVAL                         R4 3
       12 GETTABLEKS                       R4 R4 K3 ["Intents"]
       14 GETTABLEKS                       R4 R4 K4 ["Focus"]
       16 JUMP                             ; [+5]
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K3 ["Intents"]
       20 GETTABLEKS                       R4 R4 K5 ["Close"]
       22 MOVE                             R5 R0
       23 CALL                             R2 3 0
       24 RETURN                           R0 0

PROTO_13:
        0 DUPTABLE                         R0 K2 [{"expandedSessionId", "setBoxPanelStateAsync"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["expandedSessionId"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["setBoxPanelStateAsync"]
        7 RETURN                           R0 1

PROTO_14:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETTABLEKS                       R2 R0 K1 ["Channel"]
        4 GETTABLEKS                       R3 R0 K2 ["EditSessionId"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["useState"]
        9 LOADNIL                          R5
       10 CALL                             R4 1 2
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K4 ["useEffect"]
       14 NEWCLOSURE                       R7 P0
       15 CAPTURE                          VAL R2
       16 CAPTURE                          VAL R1
       17 CAPTURE                          VAL R5
       18 CAPTURE                          VAL R3
       19 NEWTABLE                         R8 0 3
       21 MOVE                             R9 R1
       22 MOVE                             R10 R2
       23 MOVE                             R11 R3
       24 SETLIST                          R8 R9 3 [1]
       26 CALL                             R6 2 0
       27 GETUPVAL                         R6 0
       28 GETTABLEKS                       R6 R6 K5 ["useCallback"]
       30 NEWCLOSURE                       R7 P1
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R1
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          UPVAL U2
       35 NEWTABLE                         R8 0 2
       37 MOVE                             R9 R1
       38 MOVE                             R10 R2
       39 SETLIST                          R8 R9 2 [1]
       41 CALL                             R6 2 1
       42 GETUPVAL                         R7 0
       43 GETTABLEKS                       R7 R7 K6 ["useMemo"]
       45 NEWCLOSURE                       R8 P2
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R6
       48 NEWTABLE                         R9 0 2
       50 MOVE                             R10 R4
       51 MOVE                             R11 R6
       52 SETLIST                          R9 R10 2 [1]
       54 CALL                             R7 2 1
       55 GETUPVAL                         R8 0
       56 GETTABLEKS                       R8 R8 K7 ["createElement"]
       58 GETUPVAL                         R9 3
       59 GETTABLEKS                       R9 R9 K8 ["Provider"]
       61 DUPTABLE                         R10 K10 [{"value"}]
       62 SETTABLEKS                       R7 R10 K9 ["value"]
       64 GETTABLEKS                       R11 R0 K11 ["children"]
       66 CALL                             R8 3 -1
       67 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K1 [script]
       11 GETTABLEKS                       R2 R2 K6 ["Enums"]
       13 GETTABLEKS                       R2 R2 K7 ["BoxPanelState"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K8 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Util"]
       22 GETTABLEKS                       R3 R3 K10 ["BoxSessionsViewModel"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K11 ["Packages"]
       29 GETTABLEKS                       R4 R4 K12 ["React"]
       31 CALL                             R3 1 1
       32 GETTABLEKS                       R4 R3 K13 ["createContext"]
       34 LOADNIL                          R5
       35 CALL                             R4 1 1
       36 DUPCLOSURE                       R5 K14 [PROTO_9]
       37 CAPTURE                          VAL R3
       38 CAPTURE                          VAL R1
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R4
       41 DUPCLOSURE                       R6 K15 [PROTO_14]
       42 CAPTURE                          VAL R3
       43 CAPTURE                          VAL R1
       44 CAPTURE                          VAL R2
       45 CAPTURE                          VAL R4
       46 DUPTABLE                         R7 K19 [{"Context", "StandaloneDataModelProvider", "EditDataModelProvider"}]
       47 SETTABLEKS                       R4 R7 K16 ["Context"]
       49 SETTABLEKS                       R5 R7 K17 ["StandaloneDataModelProvider"]
       51 SETTABLEKS                       R6 R7 K18 ["EditDataModelProvider"]
       53 RETURN                           R7 1
