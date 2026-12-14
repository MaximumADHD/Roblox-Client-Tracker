PROTO_0:
        0 SUB                              R6 R3 R1
        1 SUB                              R7 R0 R2
        2 FASTCALL2                        MATH_MAX R6 R7 ; [+3]
        4 GETIMPORT                        R5 K3 [math.max]
        6 CALL                             R5 2 1
        7 SUBK                             R4 R5 K0 [21]
        8 LOADN                            R7 120
        9 LOADN                            R8 420
       10 FASTCALL3                        MATH_CLAMP R4 R7 R8
       12 MOVE                             R6 R4
       13 GETIMPORT                        R5 K5 [math.clamp]
       15 CALL                             R5 3 1
       16 RETURN                           R5 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["AbsolutePosition"]
        3 GETTABLEKS                       R0 R0 K1 ["Y"]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K0 ["AbsolutePosition"]
        8 GETTABLEKS                       R1 R1 K1 ["Y"]
       10 GETUPVAL                         R2 2
       11 GETUPVAL                         R5 0
       12 GETTABLEKS                       R5 R5 K2 ["AbsoluteSize"]
       14 GETTABLEKS                       R5 R5 K1 ["Y"]
       16 ADD                              R4 R0 R5
       17 GETUPVAL                         R6 1
       18 GETTABLEKS                       R6 R6 K2 ["AbsoluteSize"]
       20 GETTABLEKS                       R6 R6 K1 ["Y"]
       22 ADD                              R5 R1 R6
       23 SUB                              R8 R5 R4
       24 SUB                              R9 R0 R1
       25 FASTCALL2                        MATH_MAX R8 R9 ; [+3]
       27 GETIMPORT                        R7 K6 [math.max]
       29 CALL                             R7 2 1
       30 SUBK                             R6 R7 K3 [21]
       31 LOADN                            R9 120
       32 LOADN                            R10 420
       33 FASTCALL3                        MATH_CLAMP R6 R9 R10
       35 MOVE                             R8 R6
       36 GETIMPORT                        R7 K8 [math.clamp]
       38 CALL                             R7 3 1
       39 MOVE                             R3 R7
       40 CALL                             R2 1 0
       41 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R0 0
        3 LOADK                            R2 K0 ["LayerCollector"]
        4 NAMECALL                         R0 R0 K1 ["FindFirstAncestorWhichIsA"]
        6 CALL                             R0 2 1
        7 JUMP                             ; [+1]
        8 LOADNIL                          R0
        9 GETUPVAL                         R1 0
       10 JUMPIFNOT                        R1 ; [+1]
       11 JUMPIF                           R0 ; [+2]
       12 LOADNIL                          R1
       13 RETURN                           R1 1
       14 NEWCLOSURE                       R1 P0
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U1
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K2 ["AbsolutePosition"]
       21 GETTABLEKS                       R2 R2 K3 ["Y"]
       23 GETTABLEKS                       R3 R0 K2 ["AbsolutePosition"]
       25 GETTABLEKS                       R3 R3 K3 ["Y"]
       27 GETUPVAL                         R4 1
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K4 ["AbsoluteSize"]
       31 GETTABLEKS                       R7 R7 K3 ["Y"]
       33 ADD                              R6 R2 R7
       34 GETTABLEKS                       R8 R0 K4 ["AbsoluteSize"]
       36 GETTABLEKS                       R8 R8 K3 ["Y"]
       38 ADD                              R7 R3 R8
       39 SUB                              R10 R7 R6
       40 SUB                              R11 R2 R3
       41 FASTCALL2                        MATH_MAX R10 R11 ; [+3]
       43 GETIMPORT                        R9 K8 [math.max]
       45 CALL                             R9 2 1
       46 SUBK                             R8 R9 K5 [21]
       47 LOADN                            R11 120
       48 LOADN                            R12 420
       49 FASTCALL3                        MATH_CLAMP R8 R11 R12
       51 MOVE                             R10 R8
       52 GETIMPORT                        R9 K10 [math.clamp]
       54 CALL                             R9 3 1
       55 MOVE                             R5 R9
       56 CALL                             R4 1 0
       57 NEWTABLE                         R2 0 3
       59 GETUPVAL                         R3 0
       60 LOADK                            R5 K2 ["AbsolutePosition"]
       61 NAMECALL                         R3 R3 K11 ["GetPropertyChangedSignal"]
       63 CALL                             R3 2 1
       64 MOVE                             R5 R1
       65 NAMECALL                         R3 R3 K12 ["Connect"]
       67 CALL                             R3 2 1
       68 GETUPVAL                         R4 0
       69 LOADK                            R6 K4 ["AbsoluteSize"]
       70 NAMECALL                         R4 R4 K11 ["GetPropertyChangedSignal"]
       72 CALL                             R4 2 1
       73 MOVE                             R6 R1
       74 NAMECALL                         R4 R4 K12 ["Connect"]
       76 CALL                             R4 2 1
       77 LOADK                            R7 K4 ["AbsoluteSize"]
       78 NAMECALL                         R5 R0 K11 ["GetPropertyChangedSignal"]
       80 CALL                             R5 2 1
       81 MOVE                             R7 R1
       82 NAMECALL                         R5 R5 K12 ["Connect"]
       84 CALL                             R5 2 -1
       85 SETLIST                          R2 R3 -1 [1]
       87 NEWCLOSURE                       R3 P1
       88 CAPTURE                          VAL R2
       89 RETURN                           R3 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useState"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 2
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["useBinding"]
        8 LOADN                            R3 420
        9 CALL                             R2 1 2
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K2 ["useEffect"]
       13 NEWCLOSURE                       R5 P0
       14 CAPTURE                          VAL R0
       15 CAPTURE                          VAL R3
       16 NEWTABLE                         R6 0 1
       18 MOVE                             R7 R0
       19 SETLIST                          R6 R7 1 [1]
       21 CALL                             R4 2 0
       22 RETURN                           R1 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K8 [PROTO_0]
       15 DUPCLOSURE                       R3 K9 [PROTO_4]
       16 CAPTURE                          VAL R1
       17 DUPTABLE                         R4 K18 [{["MAX_HEIGHT"] = 420, ["MIN_HEIGHT"] = 120, ["EDGE_MARGIN"] = 21, ["fit"], ["use"]}]
       18 SETTABLEKS                       R2 R4 K16 ["fit"]
       20 SETTABLEKS                       R3 R4 K17 ["use"]
       22 RETURN                           R4 1
