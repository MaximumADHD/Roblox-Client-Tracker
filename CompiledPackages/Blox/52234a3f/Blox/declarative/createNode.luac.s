PROTO_0:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 GETTABLEKS                       R3 R1 K3 ["LayoutOrder"]
        6 JUMPIFEQKNIL                     R3 ; [+6]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K4 ["markExplicitLayoutOrder"]
       11 MOVE                             R4 R2
       12 CALL                             R3 1 0
       13 JUMPIFEQKS                       R0 K5 ["StyleSheet"] ; [+2]
       15 LOADB                            R3 0 +1
       16 LOADB                            R3 1
       17 LOADNIL                          R4
       18 MOVE                             R5 R1
       19 LOADNIL                          R6
       20 LOADNIL                          R7
       21 FORGPREP                         R5
       22 FASTCALL1                        TYPE R8 ; [+3]
       23 MOVE                             R11 R8
       24 GETIMPORT                        R10 K7 [type]
       26 CALL                             R10 1 1
       27 JUMPIFEQKS                       R10 K8 ["number"] ; [+16]
       29 JUMPIFNOT                        R3 ; [+9]
       30 GETUPVAL                         R11 1
       31 GETTABLE                         R10 R11 R8
       32 JUMPIFNOT                        R10 ; [+6]
       33 JUMPIFNOTEQKNIL                  R4 ; [+3]
       35 NEWTABLE                         R4 0 0
       37 SETTABLE                         R9 R4 R8
       38 JUMP                             ; [+5]
       39 GETUPVAL                         R10 2
       40 MOVE                             R11 R2
       41 MOVE                             R12 R8
       42 MOVE                             R13 R9
       43 CALL                             R10 3 0
       44 FORGLOOP                         R5 2 ; [-23]
       46 JUMPIFNOT                        R3 ; [+7]
       47 GETUPVAL                         R5 3
       48 MOVE                             R6 R2
       49 MOVE                             R7 R4
       50 JUMPIF                           R7 ; [+2]
       51 NEWTABLE                         R7 0 0
       53 CALL                             R5 2 0
       54 LOADN                            R5 0
       55 LOADN                            R8 1
       56 LENGTH                           R6 R1
       57 LOADN                            R7 1
       58 FORNPREP                         R6
       59 GETTABLE                         R9 R1 R8
       60 FASTCALL1                        TYPEOF R9 ; [+3]
       61 MOVE                             R11 R9
       62 GETIMPORT                        R10 K10 [typeof]
       64 CALL                             R10 1 1
       65 JUMPIFNOTEQKS                    R10 K0 ["Instance"] ; [+16]
       67 LOADK                            R12 K11 ["GuiObject"]
       68 NAMECALL                         R10 R9 K12 ["IsA"]
       70 CALL                             R10 2 1
       71 JUMPIFNOT                        R10 ; [+7]
       72 ADDK                             R5 R5 K13 [1]
       73 GETUPVAL                         R10 0
       74 GETTABLEKS                       R10 R10 K14 ["applyLayoutOrder"]
       76 MOVE                             R11 R9
       77 MOVE                             R12 R5
       78 CALL                             R10 2 0
       79 SETTABLEKS                       R2 R9 K15 ["Parent"]
       81 JUMP                             ; [+10]
       82 JUMPIFEQKNIL                     R9 ; [+9]
       84 ADDK                             R5 R5 K13 [1]
       85 GETUPVAL                         R10 0
       86 GETTABLEKS                       R10 R10 K16 ["queue"]
       88 MOVE                             R11 R9
       89 MOVE                             R12 R2
       90 MOVE                             R13 R5
       91 CALL                             R10 3 0
       92 FORNLOOP                         R6
       93 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["applyProps"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K4 ["Parent"]
       16 GETTABLEKS                       R2 R2 K4 ["Parent"]
       18 GETTABLEKS                       R2 R2 K6 ["runtime"]
       20 GETTABLEKS                       R2 R2 K7 ["applyStyleSheet"]
       22 CALL                             R1 1 1
       23 GETIMPORT                        R2 K1 [require]
       25 GETIMPORT                        R3 K3 [script]
       27 GETTABLEKS                       R3 R3 K4 ["Parent"]
       29 GETTABLEKS                       R3 R3 K8 ["Env"]
       31 CALL                             R2 1 1
       32 GETTABLEKS                       R3 R0 K9 ["applyProp"]
       34 DUPTABLE                         R4 K14 [{["tokens"] = True, ["rules"] = True, ["derives"] = True}]
       35 DUPCLOSURE                       R5 K15 [PROTO_0]
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R4
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R1
       40 RETURN                           R5 1
