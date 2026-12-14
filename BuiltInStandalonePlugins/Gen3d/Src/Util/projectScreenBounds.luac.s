PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["get"]
        3 CALL                             R1 0 1
        4 JUMPIFNOTEQKNIL                  R1 ; [+3]
        6 LOADNIL                          R2
        7 RETURN                           R2 1
        8 GETUPVAL                         R2 1
        9 MOVE                             R3 R0
       10 CALL                             R2 1 1
       11 LENGTH                           R3 R2
       12 JUMPIFNOTEQKN                    R3 K1 [0] ; [+3]
       14 LOADNIL                          R3
       15 RETURN                           R3 1
       16 GETIMPORT                        R3 K4 [Vector2.new]
       18 LOADK                            R4 K5 [Infinity]
       19 LOADK                            R5 K5 [Infinity]
       20 CALL                             R3 2 1
       21 GETIMPORT                        R4 K4 [Vector2.new]
       23 LOADK                            R5 K6 [-Infinity]
       24 LOADK                            R6 K6 [-Infinity]
       25 CALL                             R4 2 1
       26 LOADB                            R5 0
       27 MOVE                             R6 R2
       28 LOADNIL                          R7
       29 LOADNIL                          R8
       30 FORGPREP                         R6
       31 MOVE                             R13 R10
       32 NAMECALL                         R11 R1 K7 ["WorldToViewportPoint"]
       34 CALL                             R11 2 1
       35 MOVE                             R12 R5
       36 JUMPIF                           R12 ; [+7]
       37 GETTABLEKS                       R13 R11 K8 ["Z"]
       39 LOADN                            R14 0
       40 JUMPIFLT                         R14 R13 ; [+2]
       42 LOADB                            R12 0 +1
       43 LOADB                            R12 1
       44 MOVE                             R5 R12
       45 GETIMPORT                        R12 K4 [Vector2.new]
       47 GETTABLEKS                       R14 R3 K9 ["X"]
       49 GETTABLEKS                       R15 R11 K9 ["X"]
       51 FASTCALL2                        MATH_MIN R14 R15 ; [+3]
       53 GETIMPORT                        R13 K12 [math.min]
       55 CALL                             R13 2 1
       56 GETTABLEKS                       R15 R3 K13 ["Y"]
       58 GETTABLEKS                       R16 R11 K13 ["Y"]
       60 FASTCALL2                        MATH_MIN R15 R16 ; [+3]
       62 GETIMPORT                        R14 K12 [math.min]
       64 CALL                             R14 2 1
       65 CALL                             R12 2 1
       66 MOVE                             R3 R12
       67 GETIMPORT                        R12 K4 [Vector2.new]
       69 GETTABLEKS                       R14 R4 K9 ["X"]
       71 GETTABLEKS                       R15 R11 K9 ["X"]
       73 FASTCALL2                        MATH_MAX R14 R15 ; [+3]
       75 GETIMPORT                        R13 K15 [math.max]
       77 CALL                             R13 2 1
       78 GETTABLEKS                       R15 R4 K13 ["Y"]
       80 GETTABLEKS                       R16 R11 K13 ["Y"]
       82 FASTCALL2                        MATH_MAX R15 R16 ; [+3]
       84 GETIMPORT                        R14 K15 [math.max]
       86 CALL                             R14 2 1
       87 CALL                             R12 2 1
       88 MOVE                             R4 R12
       89 FORGLOOP                         R6 2 ; [-59]
       91 JUMPIF                           R5 ; [+2]
       92 LOADNIL                          R6
       93 RETURN                           R6 1
       94 DUPTABLE                         R6 K16 [{"min", "max"}]
       95 SETTABLEKS                       R3 R6 K11 ["min"]
       97 SETTABLEKS                       R4 R6 K14 ["max"]
       99 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["CurrentCamera"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Util"]
       22 GETTABLEKS                       R3 R3 K9 ["getSelectionWorldCorners"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K10 ["Hooks"]
       31 GETTABLEKS                       R4 R4 K11 ["useSelectionScreenBounds"]
       33 CALL                             R3 1 1
       34 DUPCLOSURE                       R4 K12 [PROTO_0]
       35 CAPTURE                          VAL R1
       36 CAPTURE                          VAL R2
       37 RETURN                           R4 1
