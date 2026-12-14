PROTO_0:
        0 GETTABLE                         R2 R0 R1
        1 JUMPIFNOTEQKNIL                  R2 ; [+2]
        3 RETURN                           R0 1
        4 GETIMPORT                        R2 K2 [table.clone]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 LOADNIL                          R3
        9 SETTABLE                         R3 R2 R1
       10 RETURN                           R2 1

PROTO_1:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["sessionId"]
        6 JUMPIFNOTEQ                      R7 R1 ; [+6]
        8 GETTABLEKS                       R7 R6 K1 ["joinServer"]
       10 JUMPIFEQKNIL                     R7 ; [+2]
       12 RETURN                           R6 1
       13 FORGLOOP                         R2 2 ; [-10]
       15 LOADNIL                          R2
       16 RETURN                           R2 1

PROTO_2:
        0 MOVE                             R1 R0
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["current"]
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["current"]
        8 JUMPIFEQ                         R1 R2 ; [+7]
       10 GETUPVAL                         R2 0
       11 SETTABLEKS                       R1 R2 K0 ["current"]
       13 GETUPVAL                         R2 1
       14 MOVE                             R3 R1
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 NEWCLOSURE                       R0 P0
        5 CAPTURE                          UPVAL U0
        6 RETURN                           R0 1

PROTO_5:
        0 LOADB                            R1 1
        1 SETUPVAL                         R1 0
        2 GETUPVAL                         R1 1
        3 SETTABLEKS                       R0 R1 K0 ["current"]
        5 GETUPVAL                         R1 2
        6 MOVE                             R2 R0
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R3 R0 R2
        2 JUMPIFNOTEQKNIL                  R3 ; [+3]
        4 MOVE                             R1 R0
        5 RETURN                           R1 1
        6 GETIMPORT                        R3 K2 [table.clone]
        8 MOVE                             R4 R0
        9 CALL                             R3 1 1
       10 LOADNIL                          R4
       11 SETTABLE                         R4 R3 R2
       12 MOVE                             R1 R3
       13 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R3 R0 R2
        2 JUMPIFNOTEQKNIL                  R3 ; [+3]
        4 MOVE                             R1 R0
        5 RETURN                           R1 1
        6 GETIMPORT                        R3 K2 [table.clone]
        8 MOVE                             R4 R0
        9 CALL                             R3 1 1
       10 LOADNIL                          R4
       11 SETTABLE                         R4 R3 R2
       12 MOVE                             R1 R3
       13 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 LOADB                            R2 1
        4 SETTABLE                         R2 R1 R0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K0 ["current"]
        8 LOADNIL                          R2
        9 SETTABLE                         R2 R1 R0
       10 GETUPVAL                         R1 2
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          VAL R0
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 3
       15 NEWCLOSURE                       R2 P1
       16 CAPTURE                          VAL R0
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R2 K1 [next]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 JUMPIFNOTEQKNIL                  R2 ; [+3]
        6 MOVE                             R1 R0
        7 RETURN                           R1 1
        8 NEWTABLE                         R1 0 0
       10 RETURN                           R1 1

PROTO_10:
        0 JUMPIF                           R0 ; [+3]
        1 GETUPVAL                         R1 0
        2 DUPCLOSURE                       R2 K0 [PROTO_9]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getFocusedPlaceSessionIdAsync"]
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K2 [pcall]
        6 CALL                             R0 1 2
        7 JUMPIFNOT                        R0 ; [+7]
        8 GETUPVAL                         R2 1
        9 JUMPIFNOT                        R2 ; [+5]
       10 GETUPVAL                         R2 2
       11 JUMPIF                           R2 ; [+3]
       12 GETUPVAL                         R2 3
       13 MOVE                             R3 R1
       14 CALL                             R2 1 0
       15 RETURN                           R0 0

PROTO_12:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 2
        5 CALL                             R0 0 0
        6 GETUPVAL                         R0 3
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 LOADB                            R0 1
        5 LOADB                            R1 0
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["onFocusedPlaceSessionChanged"]
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          REF R1
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          UPVAL U2
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K1 ["onPlaceSessionEnded"]
       17 NEWCLOSURE                       R4 P1
       18 CAPTURE                          UPVAL U3
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          UPVAL U5
       21 CAPTURE                          UPVAL U6
       22 CALL                             R3 1 1
       23 GETUPVAL                         R4 0
       24 GETTABLEKS                       R4 R4 K2 ["onTestModeChanged"]
       26 NEWCLOSURE                       R5 P2
       27 CAPTURE                          UPVAL U6
       28 CALL                             R4 1 1
       29 GETIMPORT                        R5 K5 [task.spawn]
       31 NEWCLOSURE                       R6 P3
       32 CAPTURE                          UPVAL U0
       33 CAPTURE                          REF R0
       34 CAPTURE                          REF R1
       35 CAPTURE                          UPVAL U2
       36 CALL                             R5 1 0
       37 NEWCLOSURE                       R5 P4
       38 CAPTURE                          REF R0
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R3
       41 CAPTURE                          VAL R4
       42 CLOSEUPVALS                      R0
       43 RETURN                           R5 1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R0 R2
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 1
        4 GETIMPORT                        R2 K2 [table.clone]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R5 R1 K3 ["sessionId"]
       11 MOVE                             R6 R4
       12 LOADNIL                          R7
       13 LOADNIL                          R8
       14 FORGPREP                         R6
       15 GETTABLEKS                       R11 R10 K3 ["sessionId"]
       17 JUMPIFNOTEQ                      R11 R5 ; [+7]
       19 GETTABLEKS                       R11 R10 K4 ["joinServer"]
       21 JUMPIFEQKNIL                     R11 ; [+3]
       23 MOVE                             R3 R10
       24 JUMP                             ; [+3]
       25 FORGLOOP                         R6 2 ; [-11]
       27 LOADNIL                          R3
       28 JUMPIFNOT                        R3 ; [+3]
       29 GETUPVAL                         R4 0
       30 SETTABLE                         R3 R2 R4
       31 RETURN                           R2 1
       32 GETUPVAL                         R4 0
       33 LOADNIL                          R5
       34 SETTABLE                         R5 R2 R4
       35 RETURN                           R2 1

PROTO_15:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETUPVAL                         R3 1
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["listSessionsAsync"]
        3 GETUPVAL                         R2 1
        4 FASTPCALL                        pcall 2 ; [+2]
        5 GETIMPORT                        R0 K2 [pcall]
        7 CALL                             R0 2 2
        8 JUMPIFNOT                        R0 ; [+27]
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K3 ["current"]
       12 JUMPIFNOT                        R2 ; [+23]
       13 GETUPVAL                         R3 3
       14 GETTABLEKS                       R3 R3 K3 ["current"]
       16 GETUPVAL                         R4 1
       17 GETTABLE                         R2 R3 R4
       18 GETUPVAL                         R3 4
       19 JUMPIFNOTEQ                      R2 R3 ; [+16]
       21 GETUPVAL                         R2 5
       22 NEWCLOSURE                       R3 P0
       23 CAPTURE                          UPVAL U1
       24 CAPTURE                          VAL R1
       25 CALL                             R2 1 0
       26 GETUPVAL                         R2 6
       27 NEWCLOSURE                       R3 P1
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          VAL R1
       30 CALL                             R2 1 0
       31 GETUPVAL                         R2 7
       32 JUMPIFNOT                        R2 ; [+3]
       33 GETUPVAL                         R2 7
       34 MOVE                             R3 R1
       35 CALL                             R2 1 0
       36 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+5]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["current"]
        5 GETTABLE                         R2 R3 R0
        6 JUMPIFNOT                        R2 ; [+1]
        7 RETURN                           R0 0
        8 GETUPVAL                         R2 2
        9 GETTABLEKS                       R3 R2 K0 ["current"]
       11 ADDK                             R3 R3 K1 [1]
       12 SETTABLEKS                       R3 R2 K0 ["current"]
       14 GETUPVAL                         R2 2
       15 GETTABLEKS                       R2 R2 K0 ["current"]
       17 GETUPVAL                         R3 3
       18 GETTABLEKS                       R3 R3 K0 ["current"]
       20 SETTABLE                         R2 R3 R0
       21 GETIMPORT                        R3 K4 [task.spawn]
       23 NEWCLOSURE                       R4 P0
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          VAL R0
       26 CAPTURE                          UPVAL U4
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          VAL R2
       29 CAPTURE                          UPVAL U5
       30 CAPTURE                          UPVAL U6
       31 CAPTURE                          VAL R1
       32 CALL                             R3 1 0
       33 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R0 R2
        2 GETUPVAL                         R2 1
        3 JUMPIFNOTEQ                      R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETIMPORT                        R1 K2 [table.clone]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 GETUPVAL                         R2 1
       11 JUMPIFNOT                        R2 ; [+4]
       12 GETUPVAL                         R2 0
       13 GETUPVAL                         R3 1
       14 SETTABLE                         R3 R1 R2
       15 RETURN                           R1 1
       16 GETUPVAL                         R2 0
       17 LOADNIL                          R3
       18 SETTABLE                         R3 R1 R2
       19 RETURN                           R1 1

PROTO_19:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R3 R0 R2
        2 JUMPIFNOTEQKNIL                  R3 ; [+3]
        4 MOVE                             R1 R0
        5 RETURN                           R1 1
        6 GETIMPORT                        R3 K2 [table.clone]
        8 MOVE                             R4 R0
        9 CALL                             R3 1 1
       10 LOADNIL                          R4
       11 SETTABLE                         R4 R3 R2
       12 MOVE                             R1 R3
       13 RETURN                           R1 1

PROTO_21:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["joinSessionAsync"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 FASTPCALL                        pcall 3 ; [+2]
        6 GETIMPORT                        R0 K2 [pcall]
        8 CALL                             R0 3 2
        9 GETUPVAL                         R2 3
       10 LOADB                            R3 0
       11 SETTABLEKS                       R3 R2 K3 ["current"]
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K4 ["telemetry"]
       16 JUMPIFNOT                        R2 ; [+7]
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K4 ["telemetry"]
       20 GETTABLEKS                       R2 R2 K5 ["logJoin"]
       22 MOVE                             R3 R0
       23 CALL                             R2 1 0
       24 GETUPVAL                         R2 4
       25 GETTABLEKS                       R2 R2 K3 ["current"]
       27 JUMPIF                           R2 ; [+1]
       28 RETURN                           R0 0
       29 JUMPIF                           R0 ; [+12]
       30 GETIMPORT                        R2 K7 [warn]
       32 LOADK                            R3 K8 ["Couldn't join the Team Test: %*"]
       33 MOVE                             R5 R1
       34 NAMECALL                         R3 R3 K9 ["format"]
       36 CALL                             R3 2 1
       37 CALL                             R2 1 0
       38 GETUPVAL                         R2 5
       39 NEWCLOSURE                       R3 P0
       40 CAPTURE                          UPVAL U1
       41 CALL                             R2 1 0
       42 GETUPVAL                         R2 6
       43 GETUPVAL                         R3 1
       44 CALL                             R2 1 0
       45 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+5]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["current"]
        7 GETTABLE                         R1 R2 R0
        8 JUMP                             ; [+1]
        9 LOADNIL                          R1
       10 GETUPVAL                         R2 2
       11 JUMPIFNOT                        R2 ; [+2]
       12 JUMPIFNOT                        R0 ; [+1]
       13 JUMPIF                           R1 ; [+2]
       14 LOADB                            R2 0
       15 RETURN                           R2 1
       16 GETUPVAL                         R2 3
       17 GETTABLEKS                       R2 R2 K0 ["current"]
       19 JUMPIFNOT                        R2 ; [+2]
       20 LOADB                            R2 1
       21 RETURN                           R2 1
       22 GETUPVAL                         R2 3
       23 LOADB                            R3 1
       24 SETTABLEKS                       R3 R2 K0 ["current"]
       26 GETIMPORT                        R2 K3 [task.spawn]
       28 NEWCLOSURE                       R3 P0
       29 CAPTURE                          UPVAL U2
       30 CAPTURE                          VAL R0
       31 CAPTURE                          VAL R1
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          UPVAL U4
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          UPVAL U6
       36 CALL                             R2 1 0
       37 LOADB                            R2 1
       38 RETURN                           R2 1

PROTO_23:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 DUPTABLE                         R0 K6 [{"api", "placeSessionId", "rows", "refresh", "selectedSession", "selectSession"}]
        5 GETUPVAL                         R1 0
        6 SETTABLEKS                       R1 R0 K0 ["api"]
        8 GETUPVAL                         R1 1
        9 SETTABLEKS                       R1 R0 K1 ["placeSessionId"]
       11 GETUPVAL                         R1 2
       12 SETTABLEKS                       R1 R0 K2 ["rows"]
       14 GETUPVAL                         R1 3
       15 SETTABLEKS                       R1 R0 K3 ["refresh"]
       17 GETUPVAL                         R1 4
       18 SETTABLEKS                       R1 R0 K4 ["selectedSession"]
       20 GETUPVAL                         R1 5
       21 SETTABLEKS                       R1 R0 K5 ["selectSession"]
       23 RETURN                           R0 1

PROTO_24:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 DUPTABLE                         R0 K1 [{"tryJoinSelected"}]
        5 GETUPVAL                         R1 1
        6 SETTABLEKS                       R1 R0 K0 ["tryJoinSelected"]
        8 RETURN                           R0 1

PROTO_25:
        0 GETTABLEKS                       R1 R0 K0 ["Api"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useState"]
        5 LOADNIL                          R3
        6 CALL                             R2 1 2
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K1 ["useState"]
       10 NEWTABLE                         R5 0 0
       12 CALL                             R4 1 2
       13 GETUPVAL                         R6 0
       14 GETTABLEKS                       R6 R6 K1 ["useState"]
       16 NEWTABLE                         R7 0 0
       18 CALL                             R6 1 2
       19 GETUPVAL                         R8 0
       20 GETTABLEKS                       R8 R8 K2 ["useRef"]
       22 MOVE                             R9 R6
       23 CALL                             R8 1 1
       24 GETUPVAL                         R9 0
       25 GETTABLEKS                       R9 R9 K2 ["useRef"]
       27 MOVE                             R10 R2
       28 CALL                             R9 1 1
       29 SETTABLEKS                       R2 R9 K3 ["current"]
       31 GETUPVAL                         R10 0
       32 GETTABLEKS                       R10 R10 K2 ["useRef"]
       34 LOADB                            R11 1
       35 CALL                             R10 1 1
       36 GETUPVAL                         R11 0
       37 GETTABLEKS                       R11 R11 K2 ["useRef"]
       39 LOADB                            R12 0
       40 CALL                             R11 1 1
       41 GETUPVAL                         R12 0
       42 GETTABLEKS                       R12 R12 K2 ["useRef"]
       44 NEWTABLE                         R13 0 0
       46 CALL                             R12 1 1
       47 GETUPVAL                         R13 0
       48 GETTABLEKS                       R13 R13 K2 ["useRef"]
       50 LOADN                            R14 0
       51 CALL                             R13 1 1
       52 GETUPVAL                         R14 0
       53 GETTABLEKS                       R14 R14 K2 ["useRef"]
       55 NEWTABLE                         R15 0 0
       57 CALL                             R14 1 1
       58 GETUPVAL                         R15 0
       59 GETTABLEKS                       R15 R15 K4 ["useCallback"]
       61 NEWCLOSURE                       R16 P0
       62 CAPTURE                          VAL R8
       63 CAPTURE                          VAL R7
       64 NEWTABLE                         R17 0 0
       66 CALL                             R15 2 1
       67 GETUPVAL                         R16 0
       68 GETTABLEKS                       R16 R16 K5 ["useEffect"]
       70 NEWCLOSURE                       R17 P1
       71 CAPTURE                          VAL R10
       72 NEWTABLE                         R18 0 0
       74 CALL                             R16 2 0
       75 GETUPVAL                         R16 0
       76 GETTABLEKS                       R16 R16 K5 ["useEffect"]
       78 NEWCLOSURE                       R17 P2
       79 CAPTURE                          VAL R1
       80 CAPTURE                          VAL R9
       81 CAPTURE                          VAL R3
       82 CAPTURE                          VAL R14
       83 CAPTURE                          VAL R12
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R15
       86 NEWTABLE                         R18 0 2
       88 MOVE                             R19 R1
       89 MOVE                             R20 R15
       90 SETLIST                          R18 R19 2 [1]
       92 CALL                             R16 2 0
       93 GETUPVAL                         R16 0
       94 GETTABLEKS                       R16 R16 K4 ["useCallback"]
       96 NEWCLOSURE                       R17 P3
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R14
       99 CAPTURE                          VAL R13
      100 CAPTURE                          VAL R12
      101 CAPTURE                          VAL R10
      102 CAPTURE                          VAL R15
      103 CAPTURE                          VAL R5
      104 NEWTABLE                         R18 0 2
      106 MOVE                             R19 R1
      107 MOVE                             R20 R15
      108 SETLIST                          R18 R19 2 [1]
      110 CALL                             R16 2 1
      111 GETUPVAL                         R17 0
      112 GETTABLEKS                       R17 R17 K4 ["useCallback"]
      114 NEWCLOSURE                       R18 P4
      115 CAPTURE                          VAL R15
      116 NEWTABLE                         R19 0 1
      118 MOVE                             R20 R15
      119 SETLIST                          R19 R20 1 [1]
      121 CALL                             R17 2 1
      122 GETUPVAL                         R18 0
      123 GETTABLEKS                       R18 R18 K4 ["useCallback"]
      125 NEWCLOSURE                       R19 P5
      126 CAPTURE                          VAL R9
      127 CAPTURE                          VAL R8
      128 CAPTURE                          VAL R1
      129 CAPTURE                          VAL R11
      130 CAPTURE                          VAL R10
      131 CAPTURE                          VAL R15
      132 CAPTURE                          VAL R16
      133 NEWTABLE                         R20 0 3
      135 MOVE                             R21 R1
      136 MOVE                             R22 R15
      137 MOVE                             R23 R16
      138 SETLIST                          R20 R21 3 [1]
      140 CALL                             R18 2 1
      141 JUMPIFNOT                        R2 ; [+4]
      142 GETTABLE                         R19 R4 R2
      143 JUMPIF                           R19 ; [+3]
      144 GETUPVAL                         R19 1
      145 JUMP                             ; [+1]
      146 GETUPVAL                         R19 1
      147 JUMPIFNOT                        R2 ; [+2]
      148 GETTABLE                         R20 R6 R2
      149 JUMP                             ; [+1]
      150 LOADNIL                          R20
      151 GETUPVAL                         R21 0
      152 GETTABLEKS                       R21 R21 K6 ["useMemo"]
      154 NEWCLOSURE                       R22 P6
      155 CAPTURE                          VAL R1
      156 CAPTURE                          VAL R2
      157 CAPTURE                          VAL R19
      158 CAPTURE                          VAL R16
      159 CAPTURE                          VAL R20
      160 CAPTURE                          VAL R17
      161 NEWTABLE                         R23 0 6
      163 MOVE                             R24 R1
      164 MOVE                             R25 R2
      165 MOVE                             R26 R19
      166 MOVE                             R27 R16
      167 MOVE                             R28 R20
      168 MOVE                             R29 R17
      169 SETLIST                          R23 R24 6 [1]
      171 CALL                             R21 2 1
      172 GETUPVAL                         R22 0
      173 GETTABLEKS                       R22 R22 K6 ["useMemo"]
      175 NEWCLOSURE                       R23 P7
      176 CAPTURE                          VAL R1
      177 CAPTURE                          VAL R18
      178 NEWTABLE                         R24 0 2
      180 MOVE                             R25 R1
      181 MOVE                             R26 R18
      182 SETLIST                          R24 R25 2 [1]
      184 CALL                             R22 2 1
      185 GETUPVAL                         R23 0
      186 GETTABLEKS                       R23 R23 K7 ["createElement"]
      188 GETUPVAL                         R24 2
      189 GETTABLEKS                       R24 R24 K8 ["Provider"]
      191 DUPTABLE                         R25 K10 [{"value"}]
      192 SETTABLEKS                       R22 R25 K9 ["value"]
      194 GETUPVAL                         R26 0
      195 GETTABLEKS                       R26 R26 K7 ["createElement"]
      197 GETUPVAL                         R27 3
      198 GETTABLEKS                       R27 R27 K8 ["Provider"]
      200 DUPTABLE                         R28 K10 [{"value"}]
      201 SETTABLEKS                       R21 R28 K9 ["value"]
      203 GETTABLEKS                       R29 R0 K11 ["children"]
      205 CALL                             R26 3 -1
      206 CALL                             R23 -1 -1
      207 RETURN                           R23 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Contexts"]
       20 GETTABLEKS                       R3 R3 K10 ["TeamTestsActionsContext"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Contexts"]
       29 GETTABLEKS                       R4 R4 K11 ["TeamTestsContext"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K12 ["Util"]
       38 GETTABLEKS                       R5 R5 K13 ["TeamTests"]
       40 GETTABLEKS                       R5 R5 K14 ["TeamTestsApi"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K17 [table.freeze]
       45 NEWTABLE                         R6 0 0
       47 CALL                             R5 1 1
       48 DUPCLOSURE                       R6 K18 [PROTO_0]
       49 DUPCLOSURE                       R7 K19 [PROTO_1]
       50 DUPCLOSURE                       R8 K20 [PROTO_25]
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R2
       54 CAPTURE                          VAL R3
       55 RETURN                           R8 1
