PROTO_0:
        0 JUMPIFNOTEQ                      R0 R1 ; [+3]
        2 LOADB                            R2 1
        3 RETURN                           R2 1
        4 FASTCALL1                        TYPE R0 ; [+3]
        5 MOVE                             R3 R0
        6 GETIMPORT                        R2 K1 [type]
        8 CALL                             R2 1 1
        9 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+8]
       11 FASTCALL1                        TYPE R1 ; [+3]
       12 MOVE                             R3 R1
       13 GETIMPORT                        R2 K1 [type]
       15 CALL                             R2 1 1
       16 JUMPIFEQKS                       R2 K2 ["table"] ; [+3]
       18 LOADB                            R2 0
       19 RETURN                           R2 1
       20 MOVE                             R2 R0
       21 LOADNIL                          R3
       22 LOADNIL                          R4
       23 FORGPREP                         R2
       24 GETUPVAL                         R7 0
       25 MOVE                             R8 R6
       26 GETTABLE                         R9 R1 R5
       27 CALL                             R7 2 1
       28 JUMPIF                           R7 ; [+2]
       29 LOADB                            R7 0
       30 RETURN                           R7 1
       31 FORGLOOP                         R2 2 ; [-8]
       33 MOVE                             R2 R1
       34 LOADNIL                          R3
       35 LOADNIL                          R4
       36 FORGPREP                         R2
       37 GETUPVAL                         R7 0
       38 MOVE                             R8 R6
       39 GETTABLE                         R9 R0 R5
       40 CALL                             R7 2 1
       41 JUMPIF                           R7 ; [+2]
       42 LOADB                            R7 0
       43 RETURN                           R7 1
       44 FORGLOOP                         R2 2 ; [-8]
       46 LOADB                            R2 1
       47 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 LOADN                            R1 0
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETIMPORT                        R1 K2 [table.clone]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K3 ["current"]
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1

PROTO_3:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 DUPCLOSURE                       R2 K1 [PROTO_3]
        7 CALL                             R0 2 -1
        8 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLE                         R1 R2 R0
        4 JUMPIFNOT                        R1 ; [+3]
        5 GETTABLEKS                       R2 R1 K1 ["getter"]
        7 RETURN                           R2 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K2 ["createSignal"]
       11 GETUPVAL                         R4 2
       12 GETTABLEKS                       R4 R4 K0 ["current"]
       14 GETTABLE                         R3 R4 R0
       15 CALL                             R2 1 2
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K0 ["current"]
       19 DUPTABLE                         R5 K4 [{"getter", "setter"}]
       20 SETTABLEKS                       R2 R5 K1 ["getter"]
       22 SETTABLEKS                       R3 R5 K3 ["setter"]
       24 SETTABLE                         R5 R4 R0
       25 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["current"]
        3 GETTABLE                         R2 R3 R0
        4 JUMPIFNOTEQ                      R2 R1 ; [+3]
        6 LOADB                            R2 0
        7 RETURN                           R2 1
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K0 ["current"]
       11 SETTABLE                         R1 R2 R0
       12 LOADB                            R2 1
       13 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["current"]
        3 GETTABLE                         R2 R3 R0
        4 JUMPIF                           R2 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R4 R2 K1 ["getter"]
        9 LOADB                            R5 0
       10 CALL                             R4 1 1
       11 MOVE                             R5 R1
       12 CALL                             R3 2 1
       13 JUMPIFNOT                        R3 ; [+1]
       14 RETURN                           R0 0
       15 GETTABLEKS                       R3 R2 K2 ["setter"]
       17 MOVE                             R4 R1
       18 CALL                             R3 1 0
       19 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 JUMPIF                           R2 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R4 2
        8 LOADB                            R5 0
        9 CALL                             R4 1 1
       10 ADDK                             R3 R4 K0 [1]
       11 CALL                             R2 1 0
       12 GETUPVAL                         R2 3
       13 MOVE                             R3 R0
       14 MOVE                             R4 R1
       15 CALL                             R2 2 0
       16 RETURN                           R0 0

PROTO_9:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETUPVAL                         R8 0
        7 MOVE                             R9 R7
        8 LOADNIL                          R10
        9 CALL                             R8 2 1
       10 JUMPIFNOT                        R8 ; [+7]
       11 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       13 MOVE                             R9 R2
       14 MOVE                             R10 R7
       15 GETIMPORT                        R8 K2 [table.insert]
       17 CALL                             R8 2 0
       18 FORGLOOP                         R3 2 ; [-13]
       20 MOVE                             R3 R0
       21 LOADNIL                          R4
       22 LOADNIL                          R5
       23 FORGPREP                         R3
       24 GETUPVAL                         R8 0
       25 MOVE                             R9 R6
       26 MOVE                             R10 R7
       27 CALL                             R8 2 1
       28 JUMPIFNOT                        R8 ; [+7]
       29 FASTCALL2                        TABLE_INSERT R2 R6 ; [+5]
       31 MOVE                             R9 R2
       32 MOVE                             R10 R6
       33 GETIMPORT                        R8 K2 [table.insert]
       35 CALL                             R8 2 0
       36 FORGLOOP                         R3 2 ; [-13]
       38 LENGTH                           R3 R2
       39 JUMPIFNOTEQKN                    R3 K3 [0] ; [+2]
       41 RETURN                           R0 0
       42 GETUPVAL                         R3 1
       43 GETUPVAL                         R5 2
       44 LOADB                            R6 0
       45 CALL                             R5 1 1
       46 ADDK                             R4 R5 K4 [1]
       47 CALL                             R3 1 0
       48 MOVE                             R3 R2
       49 LOADNIL                          R4
       50 LOADNIL                          R5
       51 FORGPREP                         R3
       52 GETUPVAL                         R8 3
       53 MOVE                             R9 R7
       54 GETUPVAL                         R11 4
       55 GETTABLEKS                       R11 R11 K5 ["current"]
       57 GETTABLE                         R10 R11 R7
       58 CALL                             R8 2 0
       59 FORGLOOP                         R3 2 ; [-8]
       61 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R2 K2 [table.clone]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 SETTABLEKS                       R2 R1 K3 ["current"]
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R3 2
        9 LOADB                            R4 0
       10 CALL                             R3 1 1
       11 ADDK                             R2 R3 K4 [1]
       12 CALL                             R1 1 0
       13 GETIMPORT                        R1 K2 [table.clone]
       15 GETUPVAL                         R2 3
       16 GETTABLEKS                       R2 R2 K3 ["current"]
       18 CALL                             R1 1 1
       19 MOVE                             R2 R0
       20 LOADNIL                          R3
       21 LOADNIL                          R4
       22 FORGPREP                         R2
       23 GETTABLE                         R7 R1 R5
       24 JUMPIFNOT                        R7 ; [+14]
       25 LOADNIL                          R8
       26 SETTABLE                         R8 R1 R5
       27 GETUPVAL                         R8 4
       28 GETTABLEKS                       R9 R7 K5 ["getter"]
       30 LOADB                            R10 0
       31 CALL                             R9 1 1
       32 MOVE                             R10 R6
       33 CALL                             R8 2 1
       34 JUMPIF                           R8 ; [+4]
       35 GETTABLEKS                       R8 R7 K6 ["setter"]
       37 MOVE                             R9 R6
       38 CALL                             R8 1 0
       39 FORGLOOP                         R2 2 ; [-17]
       41 MOVE                             R2 R1
       42 LOADNIL                          R3
       43 LOADNIL                          R4
       44 FORGPREP                         R2
       45 GETTABLEKS                       R7 R6 K6 ["setter"]
       47 LOADNIL                          R8
       48 CALL                             R7 1 0
       49 FORGLOOP                         R2 2 ; [-5]
       51 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLE                         R1 R2 R0
        4 RETURN                           R1 1

PROTO_12:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K3 ["current"]
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_13:
        0 DUPTABLE                         R0 K7 [{"setMap", "observe", "get", "set", "setMany", "getMap", "observeMap"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["setMap"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["observe"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["get"]
       10 GETUPVAL                         R1 3
       11 SETTABLEKS                       R1 R0 K3 ["set"]
       13 GETUPVAL                         R1 4
       14 SETTABLEKS                       R1 R0 K4 ["setMany"]
       16 GETUPVAL                         R1 5
       17 SETTABLEKS                       R1 R0 K5 ["getMap"]
       19 GETUPVAL                         R1 6
       20 SETTABLEKS                       R1 R0 K6 ["observeMap"]
       22 RETURN                           R0 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useRef"]
        3 NEWTABLE                         R1 0 0
        5 CALL                             R0 1 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["useRef"]
        9 NEWTABLE                         R2 0 0
       11 CALL                             R1 1 1
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K1 ["useMemo"]
       15 DUPCLOSURE                       R3 K2 [PROTO_1]
       16 CAPTURE                          UPVAL U1
       17 NEWTABLE                         R4 0 0
       19 CALL                             R2 2 2
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K1 ["useMemo"]
       23 NEWCLOSURE                       R5 P1
       24 CAPTURE                          UPVAL U2
       25 CAPTURE                          VAL R2
       26 CAPTURE                          VAL R0
       27 NEWTABLE                         R6 0 2
       29 MOVE                             R7 R0
       30 MOVE                             R8 R2
       31 SETLIST                          R6 R7 2 [1]
       33 CALL                             R4 2 1
       34 GETUPVAL                         R5 0
       35 GETTABLEKS                       R5 R5 K3 ["useCallback"]
       37 NEWCLOSURE                       R6 P2
       38 CAPTURE                          VAL R1
       39 CAPTURE                          UPVAL U1
       40 CAPTURE                          VAL R0
       41 NEWTABLE                         R7 0 2
       43 MOVE                             R8 R0
       44 MOVE                             R9 R1
       45 SETLIST                          R7 R8 2 [1]
       47 CALL                             R5 2 1
       48 GETUPVAL                         R6 0
       49 GETTABLEKS                       R6 R6 K3 ["useCallback"]
       51 NEWCLOSURE                       R7 P3
       52 CAPTURE                          VAL R0
       53 NEWTABLE                         R8 0 1
       55 MOVE                             R9 R0
       56 SETLIST                          R8 R9 1 [1]
       58 CALL                             R6 2 1
       59 GETUPVAL                         R7 0
       60 GETTABLEKS                       R7 R7 K3 ["useCallback"]
       62 NEWCLOSURE                       R8 P4
       63 CAPTURE                          VAL R1
       64 CAPTURE                          UPVAL U3
       65 NEWTABLE                         R9 0 1
       67 MOVE                             R10 R1
       68 SETLIST                          R9 R10 1 [1]
       70 CALL                             R7 2 1
       71 GETUPVAL                         R8 0
       72 GETTABLEKS                       R8 R8 K3 ["useCallback"]
       74 NEWCLOSURE                       R9 P5
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R3
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R7
       79 NEWTABLE                         R10 0 2
       81 MOVE                             R11 R6
       82 MOVE                             R12 R7
       83 SETLIST                          R10 R11 2 [1]
       85 CALL                             R8 2 1
       86 GETUPVAL                         R9 0
       87 GETTABLEKS                       R9 R9 K3 ["useCallback"]
       89 NEWCLOSURE                       R10 P6
       90 CAPTURE                          VAL R6
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R2
       93 CAPTURE                          VAL R7
       94 CAPTURE                          VAL R0
       95 NEWTABLE                         R11 0 3
       97 MOVE                             R12 R0
       98 MOVE                             R13 R6
       99 MOVE                             R14 R7
      100 SETLIST                          R11 R12 3 [1]
      102 CALL                             R9 2 1
      103 GETUPVAL                         R10 0
      104 GETTABLEKS                       R10 R10 K3 ["useCallback"]
      106 NEWCLOSURE                       R11 P7
      107 CAPTURE                          VAL R0
      108 CAPTURE                          VAL R3
      109 CAPTURE                          VAL R2
      110 CAPTURE                          VAL R1
      111 CAPTURE                          UPVAL U3
      112 NEWTABLE                         R12 0 0
      114 CALL                             R10 2 1
      115 GETUPVAL                         R11 0
      116 GETTABLEKS                       R11 R11 K3 ["useCallback"]
      118 NEWCLOSURE                       R12 P8
      119 CAPTURE                          VAL R0
      120 NEWTABLE                         R13 0 1
      122 MOVE                             R14 R0
      123 SETLIST                          R13 R14 1 [1]
      125 CALL                             R11 2 1
      126 GETUPVAL                         R12 0
      127 GETTABLEKS                       R12 R12 K3 ["useCallback"]
      129 NEWCLOSURE                       R13 P9
      130 CAPTURE                          VAL R0
      131 NEWTABLE                         R14 0 1
      133 MOVE                             R15 R0
      134 SETLIST                          R14 R15 1 [1]
      136 CALL                             R12 2 1
      137 GETUPVAL                         R13 0
      138 GETTABLEKS                       R13 R13 K1 ["useMemo"]
      140 NEWCLOSURE                       R14 P10
      141 CAPTURE                          VAL R10
      142 CAPTURE                          VAL R5
      143 CAPTURE                          VAL R11
      144 CAPTURE                          VAL R8
      145 CAPTURE                          VAL R9
      146 CAPTURE                          VAL R12
      147 CAPTURE                          VAL R4
      148 NEWTABLE                         R15 0 7
      150 MOVE                             R16 R10
      151 MOVE                             R17 R5
      152 MOVE                             R18 R11
      153 MOVE                             R19 R8
      154 MOVE                             R20 R9
      155 MOVE                             R21 R12
      156 MOVE                             R22 R4
      157 SETLIST                          R15 R16 7 [1]
      159 CALL                             R13 2 1
      160 RETURN                           R13 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["Signals"]
       20 GETTABLEKS                       R3 R3 K10 ["Experimental"]
       22 GETTABLEKS                       R3 R3 K11 ["SignalExperimentalUtils"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Parent"]
       29 GETTABLEKS                       R4 R4 K9 ["Signals"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K12 [PROTO_0]
       33 CAPTURE                          VAL R4
       34 DUPCLOSURE                       R5 K13 [PROTO_14]
       35 CAPTURE                          VAL R1
       36 CAPTURE                          VAL R3
       37 CAPTURE                          VAL R2
       38 CAPTURE                          VAL R4
       39 RETURN                           R5 1
