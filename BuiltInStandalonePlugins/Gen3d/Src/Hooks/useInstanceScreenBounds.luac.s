PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["get"]
        3 CALL                             R1 0 1
        4 JUMPIFEQKNIL                     R0 ; [+3]
        6 JUMPIFNOTEQKNIL                  R1 ; [+3]
        8 LOADNIL                          R2
        9 RETURN                           R2 1
       10 GETUPVAL                         R2 1
       11 NEWTABLE                         R3 0 1
       13 MOVE                             R4 R0
       14 SETLIST                          R3 R4 1 [1]
       16 CALL                             R2 1 1
       17 LENGTH                           R3 R2
       18 JUMPIFNOTEQKN                    R3 K1 [0] ; [+3]
       20 LOADNIL                          R3
       21 RETURN                           R3 1
       22 GETIMPORT                        R3 K4 [Vector2.new]
       24 LOADK                            R4 K5 [Infinity]
       25 LOADK                            R5 K5 [Infinity]
       26 CALL                             R3 2 1
       27 GETIMPORT                        R4 K4 [Vector2.new]
       29 LOADK                            R5 K6 [-Infinity]
       30 LOADK                            R6 K6 [-Infinity]
       31 CALL                             R4 2 1
       32 MOVE                             R5 R2
       33 LOADNIL                          R6
       34 LOADNIL                          R7
       35 FORGPREP                         R5
       36 MOVE                             R12 R9
       37 NAMECALL                         R10 R1 K7 ["WorldToViewportPoint"]
       39 CALL                             R10 2 1
       40 GETIMPORT                        R11 K4 [Vector2.new]
       42 GETTABLEKS                       R13 R3 K8 ["X"]
       44 GETTABLEKS                       R14 R10 K8 ["X"]
       46 FASTCALL2                        MATH_MIN R13 R14 ; [+3]
       48 GETIMPORT                        R12 K11 [math.min]
       50 CALL                             R12 2 1
       51 GETTABLEKS                       R14 R3 K12 ["Y"]
       53 GETTABLEKS                       R15 R10 K12 ["Y"]
       55 FASTCALL2                        MATH_MIN R14 R15 ; [+3]
       57 GETIMPORT                        R13 K11 [math.min]
       59 CALL                             R13 2 1
       60 CALL                             R11 2 1
       61 MOVE                             R3 R11
       62 GETIMPORT                        R11 K4 [Vector2.new]
       64 GETTABLEKS                       R13 R4 K8 ["X"]
       66 GETTABLEKS                       R14 R10 K8 ["X"]
       68 FASTCALL2                        MATH_MAX R13 R14 ; [+3]
       70 GETIMPORT                        R12 K14 [math.max]
       72 CALL                             R12 2 1
       73 GETTABLEKS                       R14 R4 K12 ["Y"]
       75 GETTABLEKS                       R15 R10 K12 ["Y"]
       77 FASTCALL2                        MATH_MAX R14 R15 ; [+3]
       79 GETIMPORT                        R13 K14 [math.max]
       81 CALL                             R13 2 1
       82 CALL                             R11 2 1
       83 MOVE                             R4 R11
       84 FORGLOOP                         R5 2 ; [-49]
       86 DUPTABLE                         R5 K15 [{"min", "max"}]
       87 SETTABLEKS                       R3 R5 K10 ["min"]
       89 SETTABLEKS                       R4 R5 K13 ["max"]
       91 RETURN                           R5 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R1 1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 GETUPVAL                         R0 1
       10 JUMPIFNOT                        R0 ; [+4]
       11 GETUPVAL                         R0 1
       12 NAMECALL                         R0 R0 K0 ["Disconnect"]
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_4:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 GETUPVAL                         R1 0
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 CALL                             R2 1 1
        8 CALL                             R1 1 0
        9 NEWTABLE                         R1 0 0
       11 GETUPVAL                         R2 2
       12 JUMPIFNOT                        R2 ; [+28]
       13 MOVE                             R3 R1
       14 GETUPVAL                         R4 2
       15 LOADK                            R6 K0 ["CFrame"]
       16 NAMECALL                         R4 R4 K1 ["GetPropertyChangedSignal"]
       18 CALL                             R4 2 1
       19 MOVE                             R6 R0
       20 NAMECALL                         R4 R4 K2 ["Connect"]
       22 CALL                             R4 2 -1
       23 FASTCALL                         TABLE_INSERT ; [+2]
       24 GETIMPORT                        R2 K5 [table.insert]
       26 CALL                             R2 -1 0
       27 MOVE                             R3 R1
       28 GETUPVAL                         R4 2
       29 LOADK                            R6 K6 ["Size"]
       30 NAMECALL                         R4 R4 K1 ["GetPropertyChangedSignal"]
       32 CALL                             R4 2 1
       33 MOVE                             R6 R0
       34 NAMECALL                         R4 R4 K2 ["Connect"]
       36 CALL                             R4 2 -1
       37 FASTCALL                         TABLE_INSERT ; [+2]
       38 GETIMPORT                        R2 K5 [table.insert]
       40 CALL                             R2 -1 0
       41 GETUPVAL                         R2 3
       42 GETTABLEKS                       R2 R2 K7 ["get"]
       44 CALL                             R2 0 1
       45 JUMPIFNOT                        R2 ; [+9]
       46 LOADK                            R5 K8 ["ViewportSize"]
       47 NAMECALL                         R3 R2 K1 ["GetPropertyChangedSignal"]
       49 CALL                             R3 2 1
       50 MOVE                             R5 R0
       51 NAMECALL                         R3 R3 K2 ["Connect"]
       53 CALL                             R3 2 1
       54 JUMP                             ; [+1]
       55 LOADNIL                          R3
       56 NEWCLOSURE                       R4 P1
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R3
       59 RETURN                           R4 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CALL                             R1 1 2
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["useEffect"]
       10 NEWCLOSURE                       R4 P1
       11 CAPTURE                          VAL R2
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U2
       15 NEWTABLE                         R5 0 1
       17 MOVE                             R6 R0
       18 SETLIST                          R5 R6 1 [1]
       20 CALL                             R3 2 0
       21 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["CurrentCamera"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Util"]
       29 GETTABLEKS                       R4 R4 K11 ["getSelectionWorldCorners"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K12 ["Hooks"]
       38 GETTABLEKS                       R5 R5 K13 ["useSelectionScreenBounds"]
       40 CALL                             R4 1 1
       41 DUPCLOSURE                       R5 K14 [PROTO_0]
       42 CAPTURE                          VAL R2
       43 CAPTURE                          VAL R3
       44 DUPCLOSURE                       R6 K15 [PROTO_5]
       45 CAPTURE                          VAL R1
       46 CAPTURE                          VAL R5
       47 CAPTURE                          VAL R2
       48 RETURN                           R6 1
