PROTO_0:
        0 JUMPIFEQ                         R0 R1 ; [+2]
        2 LOADB                            R2 0 +1
        3 LOADB                            R2 1
        4 RETURN                           R2 1

PROTO_1:
        0 PREPVARARGS                      1
        1 JUMPIF                           R0 ; [+5]
        2 GETVARARGS                       R1 1
        3 GETIMPORT                        R2 K1 [error]
        5 MOVE                             R3 R1
        6 CALL                             R2 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 PREPVARARGS                      2
        1 MOVE                             R2 R0
        2 CALL                             R2 0 0
        3 GETUPVAL                         R2 0
        4 MOVE                             R3 R1
        5 GETVARARGS                       R4 -1
        6 CALL                             R2 -1 0
        7 GETVARARGS                       R2 -1
        8 RETURN                           R2 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+4]
        2 GETIMPORT                        R1 K1 [error]
        4 LOADK                            R2 K2 ["attempted to use scope beyond scope's lifetime"]
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1

PROTO_4:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_5:
        0 LOADB                            R2 1
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          REF R2
        3 CAPTURE                          VAL R1
        4 NEWCLOSURE                       R4 P1
        5 CAPTURE                          REF R2
        6 GETUPVAL                         R5 0
        7 MOVE                             R6 R4
        8 GETUPVAL                         R8 1
        9 MOVE                             R9 R0
       10 MOVE                             R10 R3
       11 FASTPCALL                        pcall 3 ; [+2]
       12 GETIMPORT                        R7 K1 [pcall]
       14 CALL                             R7 3 -1
       15 CALL                             R5 -1 -1
       16 CLOSEUPVALS                      R2
       17 RETURN                           R5 -1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 FASTCALL2                        SETMETATABLE R0 R3 ; [+4]
        3 MOVE                             R2 R0
        4 GETIMPORT                        R1 K1 [setmetatable]
        6 CALL                             R1 2 1
        7 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 1
        4 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R5 1
        5 JUMPIF                           R5 ; [+2]
        6 GETUPVAL                         R5 2
        7 CALL                             R5 0 1
        8 JUMPIFNOT                        R5 ; [+3]
        9 GETUPVAL                         R5 3
       10 LOADB                            R6 1
       11 SETTABLE                         R6 R5 R3
       12 MOVE                             R5 R3
       13 CALL                             R5 0 0
       14 FORGLOOP                         R0 1 ; [-11]
       16 GETIMPORT                        R0 K2 [table.clear]
       18 GETUPVAL                         R1 0
       19 CALL                             R0 1 0
       20 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 SETTABLE                         R2 R1 R0
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 SETTABLE                         R2 R1 R0
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLE                         R2 R1 R0
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 SETTABLE                         R2 R1 R0
        6 GETUPVAL                         R1 2
        7 LOADNIL                          R2
        8 SETTABLE                         R2 R1 R0
        9 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R5 1
        5 LOADB                            R6 1
        6 SETTABLE                         R6 R5 R3
        7 FORGLOOP                         R0 1 ; [-4]
        9 RETURN                           R0 0

PROTO_12:
        0 SETUPVAL                         R0 0
        1 GETUPVAL                         R1 2
        2 SETUPVAL                         R1 1
        3 GETUPVAL                         R1 3
        4 LOADNIL                          R2
        5 LOADNIL                          R3
        6 FORGPREP                         R1
        7 GETUPVAL                         R6 4
        8 LOADB                            R7 1
        9 SETTABLE                         R7 R6 R4
       10 FORGLOOP                         R1 1 ; [-4]
       12 RETURN                           R0 0

PROTO_13:
        0 GETIMPORT                        R0 K1 [next]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETIMPORT                        R0 K4 [os.clock]
        7 CALL                             R0 0 1
        8 SETUPVAL                         R0 1
        9 GETUPVAL                         R0 1
       10 RETURN                           R0 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+4]
        2 LOADB                            R0 1
        3 SETUPVAL                         R0 0
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLE                         R2 R1 R0
        3 GETUPVAL                         R1 1
        4 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+48]
        2 LOADB                            R0 1
        3 SETUPVAL                         R0 0
        4 NEWTABLE                         R1 0 0
        6 GETUPVAL                         R4 2
        7 FASTCALL2                        SETMETATABLE R1 R4 ; [+4]
        9 MOVE                             R3 R1
       10 GETIMPORT                        R2 K1 [setmetatable]
       12 CALL                             R2 2 1
       13 MOVE                             R0 R2
       14 SETUPVAL                         R0 1
       15 NEWTABLE                         R0 0 0
       17 SETUPVAL                         R0 3
       18 GETUPVAL                         R0 4
       19 GETUPVAL                         R1 5
       20 GETUPVAL                         R2 6
       21 CALL                             R0 2 1
       22 GETIMPORT                        R1 K4 [os.clock]
       24 CALL                             R1 0 1
       25 SETUPVAL                         R1 7
       26 GETUPVAL                         R1 8
       27 JUMPIFNOT                        R1 ; [+7]
       28 GETUPVAL                         R1 9
       29 GETUPVAL                         R2 10
       30 GETUPVAL                         R3 11
       31 MOVE                             R4 R0
       32 CALL                             R1 3 1
       33 JUMPIFNOT                        R1 ; [+1]
       34 RETURN                           R0 0
       35 SETUPVAL                         R0 11
       36 GETUPVAL                         R1 7
       37 SETUPVAL                         R1 12
       38 GETUPVAL                         R1 13
       39 LOADNIL                          R2
       40 LOADNIL                          R3
       41 FORGPREP                         R1
       42 GETUPVAL                         R6 14
       43 LOADB                            R7 1
       44 SETTABLE                         R7 R6 R4
       45 FORGLOOP                         R1 1 ; [-4]
       47 GETUPVAL                         R1 15
       48 CALL                             R1 0 1
       49 SETUPVAL                         R1 8
       50 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R3
        5 GETUPVAL                         R6 1
        6 LOADB                            R7 1
        7 CALL                             R5 2 0
        8 FORGLOOP                         R0 1 ; [-5]
       10 GETIMPORT                        R0 K2 [table.clear]
       12 GETUPVAL                         R1 0
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+63]
        2 LOADB                            R0 0
        3 SETUPVAL                         R0 0
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 LOADNIL                          R2
        7 FORGPREP                         R0
        8 MOVE                             R5 R3
        9 CALL                             R5 0 1
       10 GETUPVAL                         R6 2
       11 JUMPIFNOTLT                      R6 R5 ; [+42]
       13 GETUPVAL                         R6 1
       14 LOADNIL                          R7
       15 LOADNIL                          R8
       16 FORGPREP                         R6
       17 MOVE                             R11 R9
       18 GETUPVAL                         R12 3
       19 LOADB                            R13 1
       20 CALL                             R11 2 0
       21 FORGLOOP                         R6 1 ; [-5]
       23 GETIMPORT                        R6 K2 [table.clear]
       25 GETUPVAL                         R7 1
       26 CALL                             R6 1 0
       27 GETUPVAL                         R6 4
       28 GETUPVAL                         R7 5
       29 GETUPVAL                         R8 6
       30 CALL                             R6 2 1
       31 GETIMPORT                        R7 K5 [os.clock]
       33 CALL                             R7 0 1
       34 SETUPVAL                         R7 2
       35 GETUPVAL                         R7 7
       36 GETUPVAL                         R8 8
       37 GETUPVAL                         R9 9
       38 MOVE                             R10 R6
       39 CALL                             R7 3 1
       40 JUMPIF                           R7 ; [+12]
       41 SETUPVAL                         R6 9
       42 GETUPVAL                         R7 2
       43 SETUPVAL                         R7 10
       44 GETUPVAL                         R7 11
       45 LOADNIL                          R8
       46 LOADNIL                          R9
       47 FORGPREP                         R7
       48 GETUPVAL                         R12 12
       49 LOADB                            R13 1
       50 SETTABLE                         R13 R12 R10
       51 FORGLOOP                         R7 1 ; [-4]
       53 RETURN                           R0 0
       54 FORGLOOP                         R0 1 ; [-47]
       56 GETUPVAL                         R0 1
       57 LOADNIL                          R1
       58 LOADNIL                          R2
       59 FORGPREP                         R0
       60 MOVE                             R5 R3
       61 GETUPVAL                         R6 3
       62 CALL                             R5 1 0
       63 FORGLOOP                         R0 1 ; [-4]
       65 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R3
        5 GETUPVAL                         R6 1
        6 LOADB                            R7 1
        7 CALL                             R5 2 0
        8 FORGLOOP                         R0 1 ; [-5]
       10 GETIMPORT                        R0 K2 [table.clear]
       12 GETUPVAL                         R1 0
       13 CALL                             R0 1 0
       14 LOADB                            R0 0
       15 SETUPVAL                         R0 2
       16 LOADB                            R0 0
       17 SETUPVAL                         R0 3
       18 GETUPVAL                         R0 4
       19 JUMPIFNOT                        R0 ; [+11]
       20 LOADN                            R0 0
       21 SETUPVAL                         R0 5
       22 GETIMPORT                        R0 K2 [table.clear]
       24 GETUPVAL                         R1 0
       25 CALL                             R0 1 0
       26 GETIMPORT                        R0 K2 [table.clear]
       28 GETUPVAL                         R1 6
       29 CALL                             R0 1 0
       30 RETURN                           R0 0
       31 GETUPVAL                         R0 7
       32 CALL                             R0 0 1
       33 JUMPIFNOT                        R0 ; [+5]
       34 GETIMPORT                        R0 K5 [os.clock]
       36 CALL                             R0 0 1
       37 SETUPVAL                         R0 8
       38 JUMP                             ; [+2]
       39 LOADN                            R0 0
       40 SETUPVAL                         R0 8
       41 LOADN                            R0 0
       42 SETUPVAL                         R0 5
       43 LOADNIL                          R0
       44 SETUPVAL                         R0 9
       45 GETUPVAL                         R0 10
       46 LOADNIL                          R1
       47 LOADNIL                          R2
       48 FORGPREP                         R0
       49 GETUPVAL                         R5 11
       50 LOADB                            R6 1
       51 SETTABLE                         R6 R5 R3
       52 FORGLOOP                         R0 1 ; [-4]
       54 GETIMPORT                        R0 K2 [table.clear]
       56 GETUPVAL                         R1 0
       57 CALL                             R0 1 0
       58 GETIMPORT                        R0 K2 [table.clear]
       60 GETUPVAL                         R1 6
       61 CALL                             R0 1 0
       62 RETURN                           R0 0

PROTO_20:
        0 JUMPIFEQKNIL                     R0 ; [+30]
        2 JUMPIFNOT                        R1 ; [+17]
        3 GETUPVAL                         R2 0
        4 LOADNIL                          R3
        5 SETTABLE                         R3 R2 R0
        6 GETUPVAL                         R2 1
        7 LOADNIL                          R3
        8 SETTABLE                         R3 R2 R0
        9 GETUPVAL                         R2 2
       10 LOADNIL                          R3
       11 SETTABLE                         R3 R2 R0
       12 GETIMPORT                        R2 K1 [next]
       14 GETUPVAL                         R3 0
       15 CALL                             R2 1 1
       16 JUMPIF                           R2 ; [+12]
       17 GETUPVAL                         R2 3
       18 CALL                             R2 0 0
       19 JUMP                             ; [+9]
       20 GETUPVAL                         R2 0
       21 LOADB                            R3 1
       22 SETTABLE                         R3 R2 R0
       23 GETUPVAL                         R2 1
       24 LOADNIL                          R3
       25 SETTABLE                         R3 R2 R0
       26 GETUPVAL                         R2 2
       27 LOADNIL                          R3
       28 SETTABLE                         R3 R2 R0
       29 LOADN                            R2 0
       30 RETURN                           R2 1
       31 GETUPVAL                         R2 4
       32 JUMPIFNOT                        R2 ; [+2]
       33 GETUPVAL                         R2 5
       34 CALL                             R2 0 0
       35 GETUPVAL                         R2 6
       36 CALL                             R2 0 0
       37 GETIMPORT                        R3 K1 [next]
       39 GETUPVAL                         R4 2
       40 CALL                             R3 1 1
       41 JUMPIFNOT                        R3 ; [+4]
       42 GETIMPORT                        R3 K4 [os.clock]
       44 CALL                             R3 0 1
       45 SETUPVAL                         R3 7
       46 GETUPVAL                         R2 7
       47 RETURN                           R2 1

PROTO_21:
        0 JUMPIFNOT                        R0 ; [+12]
        1 MOVE                             R1 R0
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 LOADB                            R3 1
        6 SETTABLE                         R3 R2 R1
        7 GETUPVAL                         R2 2
        8 LOADNIL                          R3
        9 SETTABLE                         R3 R2 R1
       10 GETUPVAL                         R2 3
       11 LOADNIL                          R3
       12 SETTABLE                         R3 R2 R1
       13 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 GETUPVAL                         R1 1
        3 CALL                             R1 0 0
        4 JUMPIFNOT                        R0 ; [+12]
        5 MOVE                             R1 R0
        6 GETUPVAL                         R2 2
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 3
        9 LOADB                            R3 1
       10 SETTABLE                         R3 R2 R1
       11 GETUPVAL                         R2 4
       12 LOADNIL                          R3
       13 SETTABLE                         R3 R2 R1
       14 GETUPVAL                         R2 5
       15 LOADNIL                          R3
       16 SETTABLE                         R3 R2 R1
       17 GETUPVAL                         R1 6
       18 RETURN                           R1 1

PROTO_23:
        0 LOADB                            R2 0
        1 LOADB                            R3 0
        2 LOADN                            R4 0
        3 LOADN                            R5 0
        4 LOADNIL                          R6
        5 LOADB                            R7 0
        6 LOADNIL                          R8
        7 LOADNIL                          R9
        8 NEWTABLE                         R11 0 0
       10 GETUPVAL                         R14 0
       11 FASTCALL2                        SETMETATABLE R11 R14 ; [+4]
       13 MOVE                             R13 R11
       14 GETIMPORT                        R12 K1 [setmetatable]
       16 CALL                             R12 2 1
       17 MOVE                             R10 R12
       18 NEWTABLE                         R12 0 0
       20 GETUPVAL                         R15 0
       21 FASTCALL2                        SETMETATABLE R12 R15 ; [+4]
       23 MOVE                             R14 R12
       24 GETIMPORT                        R13 K1 [setmetatable]
       26 CALL                             R13 2 1
       27 MOVE                             R11 R13
       28 JUMPIFEQKNIL                     R1 ; [+3]
       30 MOVE                             R12 R1
       31 JUMP                             ; [+1]
       32 GETUPVAL                         R12 1
       33 NEWCLOSURE                       R13 P0
       34 CAPTURE                          REF R7
       35 CAPTURE                          UPVAL U2
       36 NEWCLOSURE                       R14 P1
       37 CAPTURE                          REF R9
       38 CAPTURE                          REF R7
       39 CAPTURE                          UPVAL U2
       40 CAPTURE                          VAL R10
       41 NEWCLOSURE                       R15 P2
       42 CAPTURE                          VAL R10
       43 CAPTURE                          VAL R11
       44 NEWCLOSURE                       R16 P3
       45 CAPTURE                          REF R9
       46 CAPTURE                          VAL R10
       47 CAPTURE                          VAL R11
       48 NEWCLOSURE                       R17 P4
       49 CAPTURE                          VAL R10
       50 CAPTURE                          VAL R11
       51 NEWCLOSURE                       R18 P5
       52 CAPTURE                          REF R6
       53 CAPTURE                          REF R4
       54 CAPTURE                          REF R5
       55 CAPTURE                          VAL R10
       56 CAPTURE                          VAL R11
       57 NEWCLOSURE                       R19 P6
       58 CAPTURE                          VAL R11
       59 CAPTURE                          REF R4
       60 NEWCLOSURE                       R20 P7
       61 CAPTURE                          REF R3
       62 CAPTURE                          VAL R14
       63 NEWCLOSURE                       R21 P8
       64 CAPTURE                          REF R8
       65 CAPTURE                          VAL R20
       66 NEWCLOSURE                       R22 P9
       67 CAPTURE                          REF R2
       68 CAPTURE                          REF R9
       69 CAPTURE                          UPVAL U0
       70 CAPTURE                          REF R8
       71 CAPTURE                          UPVAL U3
       72 CAPTURE                          VAL R0
       73 CAPTURE                          VAL R21
       74 CAPTURE                          REF R5
       75 CAPTURE                          REF R7
       76 CAPTURE                          UPVAL U4
       77 CAPTURE                          VAL R12
       78 CAPTURE                          REF R6
       79 CAPTURE                          REF R4
       80 CAPTURE                          VAL R10
       81 CAPTURE                          VAL R11
       82 CAPTURE                          UPVAL U5
       83 NEWCLOSURE                       R23 P10
       84 CAPTURE                          REF R8
       85 CAPTURE                          VAL R20
       86 NEWCLOSURE                       R24 P11
       87 CAPTURE                          REF R3
       88 CAPTURE                          REF R8
       89 CAPTURE                          REF R5
       90 CAPTURE                          VAL R20
       91 CAPTURE                          UPVAL U3
       92 CAPTURE                          VAL R0
       93 CAPTURE                          VAL R21
       94 CAPTURE                          UPVAL U4
       95 CAPTURE                          VAL R12
       96 CAPTURE                          REF R6
       97 CAPTURE                          REF R4
       98 CAPTURE                          VAL R10
       99 CAPTURE                          VAL R11
      100 NEWCLOSURE                       R25 P12
      101 CAPTURE                          REF R8
      102 CAPTURE                          VAL R20
      103 CAPTURE                          REF R2
      104 CAPTURE                          REF R3
      105 CAPTURE                          REF R7
      106 CAPTURE                          REF R5
      107 CAPTURE                          REF R9
      108 CAPTURE                          UPVAL U2
      109 CAPTURE                          REF R4
      110 CAPTURE                          REF R6
      111 CAPTURE                          VAL R10
      112 CAPTURE                          VAL R11
      113 NEWCLOSURE                       R26 P13
      114 CAPTURE                          REF R9
      115 CAPTURE                          VAL R10
      116 CAPTURE                          VAL R11
      117 CAPTURE                          VAL R25
      118 CAPTURE                          REF R7
      119 CAPTURE                          VAL R22
      120 CAPTURE                          VAL R24
      121 CAPTURE                          REF R4
      122 NEWCLOSURE                       R27 P14
      123 CAPTURE                          VAL R26
      124 CAPTURE                          REF R9
      125 CAPTURE                          VAL R10
      126 CAPTURE                          VAL R11
      127 NEWCLOSURE                       R28 P15
      128 CAPTURE                          VAL R22
      129 CAPTURE                          VAL R24
      130 CAPTURE                          VAL R26
      131 CAPTURE                          REF R9
      132 CAPTURE                          VAL R10
      133 CAPTURE                          VAL R11
      134 CAPTURE                          REF R6
      135 CLOSEUPVALS                      R2
      136 RETURN                           R28 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Signals"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K7 ["Signals"]
       20 GETTABLEKS                       R3 R3 K9 ["Experimental"]
       22 GETTABLEKS                       R3 R3 K10 ["callUserSpace"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K11 ["Flags"]
       29 GETTABLEKS                       R4 R4 K12 ["getFFlagAnimGraphUI_ExperimentalComputedKeepsValue"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K11 ["Flags"]
       36 GETTABLEKS                       R5 R5 K13 ["getFFlagAnimGraphUI_ExperimentalComputedKeepsVersion"]
       38 CALL                             R4 1 1
       39 NEWTABLE                         R5 1 0
       41 DUPCLOSURE                       R6 K14 [PROTO_0]
       42 DUPCLOSURE                       R7 K15 [PROTO_1]
       43 DUPCLOSURE                       R8 K16 [PROTO_2]
       44 CAPTURE                          VAL R7
       45 DUPCLOSURE                       R9 K17 [PROTO_5]
       46 CAPTURE                          VAL R8
       47 CAPTURE                          VAL R2
       48 GETIMPORT                        R10 K19 [_G]
       50 GETTABLEKS                       R10 R10 K20 ["__SIGNALS_VALIDATION_ENABLED__"]
       52 JUMPIF                           R10 ; [+4]
       53 GETIMPORT                        R10 K19 [_G]
       55 GETTABLEKS                       R10 R10 K21 ["__DEV__"]
       57 JUMPIFNOT                        R10 ; [+2]
       58 MOVE                             R11 R9
       59 JUMP                             ; [+1]
       60 MOVE                             R11 R2
       61 DUPTABLE                         R12 K24 [{["__mode"] = "k"}]
       62 DUPCLOSURE                       R13 K25 [PROTO_6]
       63 CAPTURE                          VAL R12
       64 DUPCLOSURE                       R14 K26 [PROTO_23]
       65 CAPTURE                          VAL R12
       66 CAPTURE                          VAL R6
       67 CAPTURE                          VAL R4
       68 CAPTURE                          VAL R11
       69 CAPTURE                          VAL R2
       70 CAPTURE                          VAL R3
       71 SETTABLEKS                       R14 R5 K27 ["createComputed"]
       73 RETURN                           R5 1
