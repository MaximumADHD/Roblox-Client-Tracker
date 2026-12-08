PROTO_0:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R6 R5 K0 ["owner"]
        3 GETTABLEKS                       R7 R5 K1 ["scope"]
        5 GETTABLEKS                       R8 R5 K2 ["disposal"]
        7 GETTABLEKS                       R9 R5 K3 ["publish"]
        9 GETTABLEKS                       R10 R5 K4 ["pending"]
       11 GETTABLEKS                       R11 R5 K5 ["boundary"]
       13 SETTABLEKS                       R0 R5 K0 ["owner"]
       15 SETTABLEKS                       R1 R5 K1 ["scope"]
       17 SETTABLEKS                       R2 R5 K2 ["disposal"]
       19 SETTABLEKS                       R3 R5 K3 ["publish"]
       21 LOADNIL                          R12
       22 SETTABLEKS                       R12 R5 K4 ["pending"]
       24 SETTABLEKS                       R4 R5 K5 ["boundary"]
       26 RETURN                           R6 6

PROTO_1:
        0 GETUPVAL                         R6 0
        1 SETTABLEKS                       R0 R6 K0 ["owner"]
        3 SETTABLEKS                       R1 R6 K1 ["scope"]
        5 SETTABLEKS                       R2 R6 K2 ["disposal"]
        7 SETTABLEKS                       R3 R6 K3 ["publish"]
        9 SETTABLEKS                       R4 R6 K4 ["pending"]
       11 SETTABLEKS                       R5 R6 K5 ["boundary"]
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["DECLARATIVE_SCOPES"]
        3 JUMPIFEQKS                       R2 K1 ["boundary"] ; [+3]
        5 LOADNIL                          R2
        6 RETURN                           R2 1
        7 DUPTABLE                         R2 K6 [{["owner"], ["publish"], ["scope"] = }]
        8 SETTABLEKS                       R0 R2 K2 ["owner"]
       10 SETTABLEKS                       R1 R2 K3 ["publish"]
       12 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETTABLEKS                       R5 R0 K2 ["depth"]
        4 ORK                              R4 R5 K1 [0]
        5 JUMP                             ; [+1]
        6 LOADN                            R4 0
        7 ADDK                             R3 R4 K0 [1]
        8 MOVE                             R4 R1
        9 MOVE                             R5 R0
       10 CALL                             R2 3 -1
       11 RETURN                           R2 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["boundary"]
        3 JUMPIFEQKNIL                     R1 ; [+24]
        5 GETTABLEKS                       R2 R1 K1 ["scope"]
        7 JUMPIFNOTEQKNIL                  R2 ; [+19]
        9 GETTABLEKS                       R3 R1 K2 ["owner"]
       11 GETTABLEKS                       R4 R1 K3 ["publish"]
       13 GETUPVAL                         R5 1
       14 JUMPIFNOT                        R3 ; [+4]
       15 GETTABLEKS                       R8 R3 K6 ["depth"]
       17 ORK                              R7 R8 K5 [0]
       18 JUMP                             ; [+1]
       19 LOADN                            R7 0
       20 ADDK                             R6 R7 K4 [1]
       21 MOVE                             R7 R4
       22 MOVE                             R8 R3
       23 CALL                             R5 3 1
       24 MOVE                             R2 R5
       25 SETTABLEKS                       R2 R1 K1 ["scope"]
       27 RETURN                           R2 1
       28 GETTABLEKS                       R2 R0 K1 ["scope"]
       30 JUMPIFNOTEQKNIL                  R2 ; [+19]
       32 GETTABLEKS                       R3 R0 K2 ["owner"]
       34 GETTABLEKS                       R4 R0 K3 ["publish"]
       36 GETUPVAL                         R5 1
       37 JUMPIFNOT                        R3 ; [+4]
       38 GETTABLEKS                       R8 R3 K6 ["depth"]
       40 ORK                              R7 R8 K5 [0]
       41 JUMP                             ; [+1]
       42 LOADN                            R7 0
       43 ADDK                             R6 R7 K4 [1]
       44 MOVE                             R7 R4
       45 MOVE                             R8 R3
       46 CALL                             R5 3 1
       47 MOVE                             R2 R5
       48 SETTABLEKS                       R2 R0 K1 ["scope"]
       50 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R2 K0 ["boundary"]
        3 JUMPIFNOT                        R3 ; [+3]
        4 GETTABLEKS                       R4 R3 K1 ["scope"]
        6 JUMP                             ; [+1]
        7 LOADNIL                          R4
        8 JUMPIF                           R4 ; [+5]
        9 GETTABLEKS                       R4 R2 K1 ["scope"]
       11 JUMPIF                           R4 ; [+2]
       12 GETTABLEKS                       R4 R2 K2 ["owner"]
       14 GETTABLEKS                       R5 R2 K3 ["disposal"]
       16 JUMPIFEQKNIL                     R4 ; [+17]
       18 GETTABLEKS                       R6 R4 K4 ["lazy"]
       20 JUMPIF                           R6 ; [+3]
       21 GETTABLEKS                       R6 R4 K5 ["deferUpdates"]
       23 JUMPIFNOT                        R6 ; [+10]
       24 GETUPVAL                         R6 1
       25 GETUPVAL                         R7 2
       26 GETTABLEKS                       R7 R7 K6 ["effectTarget"]
       28 CALL                             R7 0 1
       29 MOVE                             R8 R5
       30 MOVE                             R9 R0
       31 MOVE                             R10 R1
       32 CALL                             R6 4 0
       33 RETURN                           R0 0
       34 MOVE                             R7 R5
       35 GETUPVAL                         R8 3
       36 GETTABLEKS                       R8 R8 K7 ["createEffect"]
       38 MOVE                             R9 R0
       39 CALL                             R8 1 -1
       40 FASTCALL                         TABLE_INSERT ; [+2]
       41 GETIMPORT                        R6 K10 [table.insert]
       43 CALL                             R6 -1 0
       44 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["boundary"]
        3 JUMPIFEQKNIL                     R1 ; [+8]
        5 GETTABLEKS                       R2 R1 K1 ["scope"]
        7 JUMPIFEQKNIL                     R2 ; [+4]
        9 GETTABLEKS                       R2 R1 K1 ["scope"]
       11 RETURN                           R2 1
       12 GETTABLEKS                       R2 R0 K1 ["scope"]
       14 JUMPIF                           R2 ; [+2]
       15 GETTABLEKS                       R2 R0 K2 ["owner"]
       17 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["disposal"]
        3 JUMPIFNOT                        R1 ; [+7]
        4 FASTCALL2                        TABLE_INSERT R1 R0 ; [+5]
        6 MOVE                             R3 R1
        7 MOVE                             R4 R0
        8 GETIMPORT                        R2 K3 [table.insert]
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLE                         R2 R1 R0
        3 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+8]
        4 LOADK                            R4 K0 ["GuiObject"]
        5 NAMECALL                         R2 R0 K1 ["IsA"]
        7 CALL                             R2 2 1
        8 JUMPIFNOT                        R2 ; [+2]
        9 SETTABLEKS                       R1 R0 K2 ["LayoutOrder"]
       11 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["pending"]
        3 JUMPIFNOTEQKNIL                  R3 ; [+6]
        5 NEWTABLE                         R3 0 0
        7 GETUPVAL                         R4 0
        8 SETTABLEKS                       R3 R4 K0 ["pending"]
       10 LENGTH                           R4 R3
       11 ADDK                             R5 R4 K1 [1]
       12 SETTABLE                         R0 R3 R5
       13 ADDK                             R5 R4 K2 [2]
       14 SETTABLE                         R1 R3 R5
       15 ADDK                             R5 R4 K3 [3]
       16 SETTABLE                         R2 R3 R5
       17 RETURN                           R0 0

PROTO_11:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 MOVE                             R6 R2
        4 CALL                             R3 3 0
        5 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_14:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R3
        3 RETURN                           R3 1
        4 FASTCALL1                        TYPEOF R0 ; [+3]
        5 MOVE                             R4 R0
        6 GETIMPORT                        R3 K1 [typeof]
        8 CALL                             R3 1 1
        9 JUMPIFNOTEQKS                    R3 K2 ["Instance"] ; [+16]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K3 ["applyLayoutOrder"]
       14 MOVE                             R4 R0
       15 MOVE                             R5 R2
       16 CALL                             R3 2 0
       17 SETTABLEKS                       R1 R0 K4 ["Parent"]
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K5 ["addDisposer"]
       22 NEWCLOSURE                       R4 P0
       23 CAPTURE                          VAL R0
       24 CALL                             R3 1 0
       25 RETURN                           R0 1
       26 GETUPVAL                         R3 0
       27 GETTABLEKS                       R3 R3 K6 ["realize"]
       29 MOVE                             R4 R0
       30 MOVE                             R5 R1
       31 MOVE                             R6 R2
       32 CALL                             R3 3 0
       33 LOADNIL                          R3
       34 RETURN                           R3 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["pending"]
        3 JUMPIFEQKNIL                     R1 ; [+19]
        5 LOADNIL                          R2
        6 SETTABLEKS                       R2 R0 K0 ["pending"]
        8 LOADN                            R4 1
        9 LENGTH                           R2 R1
       10 LOADN                            R3 3
       11 FORNPREP                         R2
       12 GETUPVAL                         R5 1
       13 GETTABLE                         R6 R1 R4
       14 ADDK                             R8 R4 K1 [1]
       15 GETTABLE                         R7 R1 R8
       16 ADDK                             R9 R4 K2 [2]
       17 GETTABLE                         R8 R1 R9
       18 CALL                             R5 3 0
       19 FORNLOOP                         R2
       20 GETTABLEKS                       R1 R0 K0 ["pending"]
       22 JUMPBACK                         ; [-20]
       23 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Debug"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K4 [require]
       14 GETTABLEKS                       R3 R0 K6 ["imperative"]
       16 GETTABLEKS                       R3 R3 K7 ["Scope"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K4 [require]
       21 GETTABLEKS                       R4 R0 K8 ["state"]
       23 GETTABLEKS                       R4 R4 K9 ["FastSignals"]
       25 CALL                             R3 1 1
       26 GETTABLEKS                       R4 R2 K10 ["createScope"]
       28 GETTABLEKS                       R5 R2 K11 ["scopedEffect"]
       30 DUPTABLE                         R6 K19 [{["owner"] = , ["scope"] = , ["disposal"] = , ["publish"] = , ["pending"] = , ["boundary"] = }]
       31 DUPTABLE                         R7 K21 [{"current"}]
       32 SETTABLEKS                       R6 R7 K20 ["current"]
       34 DUPCLOSURE                       R8 K22 [PROTO_0]
       35 CAPTURE                          VAL R6
       36 SETTABLEKS                       R8 R7 K23 ["enter"]
       38 DUPCLOSURE                       R8 K24 [PROTO_1]
       39 CAPTURE                          VAL R6
       40 SETTABLEKS                       R8 R7 K25 ["exit"]
       42 DUPCLOSURE                       R8 K26 [PROTO_2]
       43 CAPTURE                          VAL R1
       44 SETTABLEKS                       R8 R7 K27 ["newBoundary"]
       46 DUPCLOSURE                       R8 K28 [PROTO_3]
       47 CAPTURE                          VAL R4
       48 DUPCLOSURE                       R9 K29 [PROTO_4]
       49 CAPTURE                          VAL R6
       50 CAPTURE                          VAL R4
       51 SETTABLEKS                       R9 R7 K30 ["effectTarget"]
       53 DUPCLOSURE                       R9 K31 [PROTO_5]
       54 CAPTURE                          VAL R6
       55 CAPTURE                          VAL R5
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R3
       58 SETTABLEKS                       R9 R7 K32 ["effect"]
       60 DUPCLOSURE                       R9 K33 [PROTO_6]
       61 CAPTURE                          VAL R6
       62 SETTABLEKS                       R9 R7 K34 ["childOwner"]
       64 DUPCLOSURE                       R9 K35 [PROTO_7]
       65 CAPTURE                          VAL R6
       66 SETTABLEKS                       R9 R7 K36 ["addDisposer"]
       68 NEWTABLE                         R10 0 0
       70 DUPTABLE                         R11 K39 [{["__mode"] = "k"}]
       71 FASTCALL2                        SETMETATABLE R10 R11 ; [+3]
       73 GETIMPORT                        R9 K41 [setmetatable]
       75 CALL                             R9 2 1
       76 DUPCLOSURE                       R10 K42 [PROTO_8]
       77 CAPTURE                          VAL R9
       78 SETTABLEKS                       R10 R7 K43 ["markExplicitLayoutOrder"]
       80 DUPCLOSURE                       R10 K44 [PROTO_9]
       81 CAPTURE                          VAL R9
       82 SETTABLEKS                       R10 R7 K45 ["applyLayoutOrder"]
       84 DUPCLOSURE                       R10 K46 [PROTO_10]
       85 CAPTURE                          VAL R6
       86 SETTABLEKS                       R10 R7 K47 ["queue"]
       88 LOADNIL                          R10
       89 NEWCLOSURE                       R11 P11
       90 CAPTURE                          REF R10
       91 SETTABLEKS                       R11 R7 K48 ["registerRealize"]
       93 NEWCLOSURE                       R11 P12
       94 CAPTURE                          REF R10
       95 SETTABLEKS                       R11 R7 K49 ["realize"]
       97 DUPCLOSURE                       R11 K50 [PROTO_14]
       98 CAPTURE                          VAL R7
       99 SETTABLEKS                       R11 R7 K51 ["attach"]
      101 NEWCLOSURE                       R11 P14
      102 CAPTURE                          VAL R6
      103 CAPTURE                          REF R10
      104 SETTABLEKS                       R11 R7 K52 ["drain"]
      106 CLOSEUPVALS                      R10
      107 RETURN                           R7 1
