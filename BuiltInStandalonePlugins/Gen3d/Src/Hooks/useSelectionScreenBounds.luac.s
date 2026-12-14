PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+3]
        5 GETTABLEKS                       R1 R0 K1 ["ViewportSize"]
        7 JUMP                             ; [+5]
        8 GETIMPORT                        R1 K4 [Vector2.new]
       10 LOADN                            R2 0
       11 LOADN                            R3 0
       12 CALL                             R1 2 1
       13 GETUPVAL                         R2 1
       14 NAMECALL                         R2 R2 K5 ["Get"]
       16 CALL                             R2 1 1
       17 GETUPVAL                         R3 2
       18 MOVE                             R4 R2
       19 CALL                             R3 1 1
       20 LENGTH                           R4 R3
       21 JUMPIFEQKN                       R4 K6 [0] ; [+3]
       23 JUMPIFNOTEQKNIL                  R0 ; [+8]
       25 DIVK                             R4 R1 K7 [2]
       26 DUPTABLE                         R5 K10 [{"min", "max"}]
       27 SETTABLEKS                       R4 R5 K8 ["min"]
       29 SETTABLEKS                       R4 R5 K9 ["max"]
       31 RETURN                           R5 1
       32 GETIMPORT                        R4 K4 [Vector2.new]
       34 LOADK                            R5 K11 [Infinity]
       35 LOADK                            R6 K11 [Infinity]
       36 CALL                             R4 2 1
       37 GETIMPORT                        R5 K4 [Vector2.new]
       39 LOADK                            R6 K12 [-Infinity]
       40 LOADK                            R7 K12 [-Infinity]
       41 CALL                             R5 2 1
       42 MOVE                             R6 R3
       43 LOADNIL                          R7
       44 LOADNIL                          R8
       45 FORGPREP                         R6
       46 MOVE                             R13 R10
       47 NAMECALL                         R11 R0 K13 ["WorldToViewportPoint"]
       49 CALL                             R11 2 1
       50 GETIMPORT                        R12 K4 [Vector2.new]
       52 GETTABLEKS                       R14 R4 K14 ["X"]
       54 GETTABLEKS                       R15 R11 K14 ["X"]
       56 FASTCALL2                        MATH_MIN R14 R15 ; [+3]
       58 GETIMPORT                        R13 K16 [math.min]
       60 CALL                             R13 2 1
       61 GETTABLEKS                       R15 R4 K17 ["Y"]
       63 GETTABLEKS                       R16 R11 K17 ["Y"]
       65 FASTCALL2                        MATH_MIN R15 R16 ; [+3]
       67 GETIMPORT                        R14 K16 [math.min]
       69 CALL                             R14 2 1
       70 CALL                             R12 2 1
       71 MOVE                             R4 R12
       72 GETIMPORT                        R12 K4 [Vector2.new]
       74 GETTABLEKS                       R14 R5 K14 ["X"]
       76 GETTABLEKS                       R15 R11 K14 ["X"]
       78 FASTCALL2                        MATH_MAX R14 R15 ; [+3]
       80 GETIMPORT                        R13 K18 [math.max]
       82 CALL                             R13 2 1
       83 GETTABLEKS                       R15 R5 K17 ["Y"]
       85 GETTABLEKS                       R16 R11 K17 ["Y"]
       87 FASTCALL2                        MATH_MAX R15 R16 ; [+3]
       89 GETIMPORT                        R14 K18 [math.max]
       91 CALL                             R14 2 1
       92 CALL                             R12 2 1
       93 MOVE                             R5 R12
       94 FORGLOOP                         R6 2 ; [-49]
       96 DUPTABLE                         R6 K10 [{"min", "max"}]
       97 SETTABLEKS                       R4 R6 K8 ["min"]
       99 SETTABLEKS                       R5 R6 K9 ["max"]
      101 RETURN                           R6 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["getFFlagGen3dTextureGenKeepPopupOnInvalidSelection"]
        7 CALL                             R2 0 1
        8 JUMPIFNOT                        R2 ; [+6]
        9 LENGTH                           R2 R0
       10 JUMPIFEQKN                       R2 K2 [0] ; [+2]
       12 LOADB                            R1 0 +1
       13 LOADB                            R1 1
       14 JUMP                             ; [+8]
       15 GETUPVAL                         R3 2
       16 MOVE                             R4 R0
       17 CALL                             R3 1 1
       18 LENGTH                           R2 R3
       19 JUMPIFEQKN                       R2 K2 [0] ; [+2]
       21 LOADB                            R1 0 +1
       22 LOADB                            R1 1
       23 JUMPIFNOT                        R1 ; [+1]
       24 RETURN                           R0 0
       25 GETUPVAL                         R2 3
       26 GETUPVAL                         R3 4
       27 CALL                             R3 0 1
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 1
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K0 ["Disconnect"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 1
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 2
        5 GETTABLEKS                       R0 R0 K0 ["SelectionChanged"]
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          UPVAL U1
       13 NAMECALL                         R0 R0 K1 ["Connect"]
       15 CALL                             R0 2 1
       16 GETUPVAL                         R1 5
       17 GETTABLEKS                       R1 R1 K2 ["get"]
       19 CALL                             R1 0 1
       20 JUMPIFNOT                        R1 ; [+11]
       21 LOADK                            R4 K3 ["ViewportSize"]
       22 NAMECALL                         R2 R1 K4 ["GetPropertyChangedSignal"]
       24 CALL                             R2 2 1
       25 NEWCLOSURE                       R4 P1
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          UPVAL U1
       28 NAMECALL                         R2 R2 K1 ["Connect"]
       30 CALL                             R2 2 1
       31 JUMP                             ; [+1]
       32 LOADNIL                          R2
       33 NEWCLOSURE                       R3 P2
       34 CAPTURE                          VAL R0
       35 CAPTURE                          VAL R2
       36 RETURN                           R3 1

PROTO_5:
        0 DUPCLOSURE                       R0 K0 [PROTO_0]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 GETUPVAL                         R1 3
        5 GETTABLEKS                       R1 R1 K1 ["useState"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 2
        9 GETUPVAL                         R3 3
       10 GETTABLEKS                       R3 R3 K2 ["useEffect"]
       12 NEWCLOSURE                       R4 P1
       13 CAPTURE                          VAL R2
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          UPVAL U4
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          UPVAL U0
       19 NEWTABLE                         R5 0 0
       21 CALL                             R3 2 0
       22 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Selection"]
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
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Util"]
       26 GETTABLEKS                       R4 R4 K14 ["CurrentCamera"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K12 ["Src"]
       33 GETTABLEKS                       R5 R5 K13 ["Util"]
       35 GETTABLEKS                       R5 R5 K15 ["getSelectionWorldCorners"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K9 [require]
       40 GETTABLEKS                       R6 R1 K16 ["Bin"]
       42 GETTABLEKS                       R6 R6 K17 ["Common"]
       44 GETTABLEKS                       R6 R6 K18 ["defineLuaFlags"]
       46 CALL                             R5 1 1
       47 DUPCLOSURE                       R6 K19 [PROTO_5]
       48 CAPTURE                          VAL R3
       49 CAPTURE                          VAL R0
       50 CAPTURE                          VAL R4
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R5
       53 RETURN                           R6 1
