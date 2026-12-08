PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["NormalizeFlags"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["GetFFlags"]
        6 CALL                             R1 0 -1
        7 CALL                             R0 -1 -1
        8 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["GetFFlagOverrides"]
        3 CALL                             R0 0 -1
        4 RETURN                           R0 -1

PROTO_2:
        0 GETIMPORT                        R3 K1 [next]
        2 MOVE                             R4 R0
        3 CALL                             R3 1 1
        4 JUMPIFNOTEQKNIL                  R3 ; [+3]
        6 LOADK                            R2 K2 ["{}"]
        7 JUMP                             ; [+5]
        8 GETUPVAL                         R2 0
        9 MOVE                             R4 R0
       10 NAMECALL                         R2 R2 K3 ["JSONEncode"]
       12 CALL                             R2 2 1
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K4 ["SetFFlagOverrides"]
       16 MOVE                             R4 R2
       17 MOVE                             R5 R1
       18 CALL                             R3 2 2
       19 JUMPIF                           R3 ; [+4]
       20 GETIMPORT                        R5 K6 [error]
       22 LOADK                            R6 K7 ["SetFFlagOverrides returned false"]
       23 CALL                             R5 1 0
       24 JUMPIFEQKB                       R4 TRUE ; [+2]
       26 LOADB                            R5 0 +1
       27 LOADB                            R5 1
       28 RETURN                           R5 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K1 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R1
        8 CALL                             R2 1 0
        9 RETURN                           R0 0
       10 GETIMPORT                        R2 K3 [warn]
       12 LOADK                            R3 K4 ["Flag Editor failed to load flags:"]
       13 MOVE                             R4 R1
       14 CALL                             R2 2 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K1 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R1
        8 CALL                             R2 1 0
        9 RETURN                           R0 0
       10 GETIMPORT                        R2 K3 [warn]
       12 LOADK                            R3 K4 ["Flag Editor failed to load overrides:"]
       13 MOVE                             R4 R1
       14 CALL                             R2 2 0
       15 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 FASTPCALL                        pcall 3 ; [+2]
        4 GETIMPORT                        R2 K1 [pcall]
        6 CALL                             R2 3 2
        7 JUMPIFNOT                        R2 ; [+6]
        8 GETUPVAL                         R4 1
        9 MOVE                             R5 R0
       10 CALL                             R4 1 0
       11 LOADB                            R4 1
       12 MOVE                             R5 R3
       13 RETURN                           R4 2
       14 GETIMPORT                        R4 K3 [warn]
       16 LOADK                            R5 K4 ["Flag Editor failed to save overrides:"]
       17 MOVE                             R6 R3
       18 CALL                             R4 2 0
       19 LOADB                            R4 0
       20 LOADB                            R5 0
       21 RETURN                           R4 2

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 NEWTABLE                         R2 0 0
        5 CALL                             R1 1 2
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K0 ["useState"]
        9 NEWTABLE                         R4 0 0
       11 CALL                             R3 1 2
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K1 ["useCallback"]
       15 NEWCLOSURE                       R6 P0
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          VAL R2
       18 NEWTABLE                         R7 0 0
       20 CALL                             R5 2 1
       21 GETUPVAL                         R6 0
       22 GETTABLEKS                       R6 R6 K2 ["useEffect"]
       24 NEWCLOSURE                       R7 P1
       25 CAPTURE                          VAL R5
       26 NEWTABLE                         R8 0 2
       28 MOVE                             R9 R0
       29 MOVE                             R10 R5
       30 SETLIST                          R8 R9 2 [1]
       32 CALL                             R6 2 0
       33 GETUPVAL                         R6 0
       34 GETTABLEKS                       R6 R6 K2 ["useEffect"]
       36 NEWCLOSURE                       R7 P2
       37 CAPTURE                          UPVAL U2
       38 CAPTURE                          VAL R4
       39 NEWTABLE                         R8 0 0
       41 CALL                             R6 2 0
       42 GETUPVAL                         R6 0
       43 GETTABLEKS                       R6 R6 K1 ["useCallback"]
       45 NEWCLOSURE                       R7 P3
       46 CAPTURE                          UPVAL U3
       47 CAPTURE                          VAL R4
       48 NEWTABLE                         R8 0 0
       50 CALL                             R6 2 1
       51 DUPTABLE                         R7 K7 [{"flags", "overrides", "reload", "saveOverrides"}]
       52 SETTABLEKS                       R1 R7 K3 ["flags"]
       54 SETTABLEKS                       R3 R7 K4 ["overrides"]
       56 SETTABLEKS                       R5 R7 K5 ["reload"]
       58 SETTABLEKS                       R6 R7 K6 ["saveOverrides"]
       60 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [game]
       11 LOADK                            R4 K7 ["HttpService"]
       12 NAMECALL                         R2 R2 K8 ["GetService"]
       14 CALL                             R2 2 1
       15 GETIMPORT                        R3 K10 [require]
       17 GETTABLEKS                       R4 R1 K11 ["React"]
       19 CALL                             R3 1 1
       20 GETIMPORT                        R4 K10 [require]
       22 GETTABLEKS                       R5 R0 K12 ["FlagUtils"]
       24 CALL                             R4 1 1
       25 GETIMPORT                        R5 K10 [require]
       27 GETTABLEKS                       R6 R0 K13 ["Settings"]
       29 CALL                             R5 1 1
       30 DUPCLOSURE                       R6 K14 [PROTO_0]
       31 CAPTURE                          VAL R4
       32 CAPTURE                          VAL R5
       33 DUPCLOSURE                       R7 K15 [PROTO_1]
       34 CAPTURE                          VAL R5
       35 DUPCLOSURE                       R8 K16 [PROTO_2]
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R5
       38 DUPCLOSURE                       R9 K17 [PROTO_7]
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R6
       41 CAPTURE                          VAL R7
       42 CAPTURE                          VAL R8
       43 RETURN                           R9 1
