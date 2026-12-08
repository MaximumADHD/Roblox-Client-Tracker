PROTO_0:
        0 GETIMPORT                        R1 K2 [string.upper]
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K3 ["label"]
        7 CALL                             R2 2 -1
        8 CALL                             R1 -1 -1
        9 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["visible"]
        5 CALL                             R2 2 1
        6 JUMPIFNOTEQKB                    R2 FALSE ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 CALL                             R3 1 -1
        4 FASTCALL                         TOSTRING ; [+2]
        5 GETIMPORT                        R2 K1 [tostring]
        7 CALL                             R2 -1 1
        8 SETTABLEKS                       R2 R1 K2 ["Text"]
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 GETUPVAL                         R5 2
        4 GETTABLEKS                       R5 R5 K0 ["label"]
        6 CALL                             R3 2 -1
        7 FASTCALL                         TOSTRING ; [+2]
        8 GETIMPORT                        R2 K2 [tostring]
       10 CALL                             R2 -1 1
       11 SETTABLEKS                       R2 R1 K3 ["Text"]
       13 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K2 [Instance.new]
        4 LOADK                            R4 K3 ["TextLabel"]
        5 CALL                             R3 1 1
        6 SETTABLEKS                       R1 R3 K4 ["LayoutOrder"]
        8 LOADK                            R4 K5 ["Compact"]
        9 SETTABLEKS                       R4 R3 K6 ["Name"]
       11 GETUPVAL                         R4 0
       12 GETUPVAL                         R5 1
       13 MOVE                             R6 R2
       14 NEWCLOSURE                       R7 P0
       15 CAPTURE                          VAL R3
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          UPVAL U3
       18 GETUPVAL                         R8 3
       19 GETTABLEKS                       R8 R8 K7 ["label"]
       21 CALL                             R4 4 0
       22 SETTABLEKS                       R0 R3 K8 ["Parent"]
       24 NEWCLOSURE                       R4 P1
       25 CAPTURE                          VAL R2
       26 NEWTABLE                         R5 0 1
       28 MOVE                             R6 R3
       29 SETLIST                          R5 R6 1 [1]
       31 RETURN                           R4 2

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 CALL                             R3 1 -1
        4 FASTCALL                         TOSTRING ; [+2]
        5 GETIMPORT                        R2 K1 [tostring]
        7 CALL                             R2 -1 1
        8 SETTABLEKS                       R2 R1 K2 ["Text"]
       10 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K2 [Instance.new]
        4 LOADK                            R4 K3 ["TextLabel"]
        5 CALL                             R3 1 1
        6 SETTABLEKS                       R1 R3 K4 ["LayoutOrder"]
        8 LOADK                            R4 K5 ["Full"]
        9 SETTABLEKS                       R4 R3 K6 ["Name"]
       11 GETUPVAL                         R4 0
       12 GETUPVAL                         R5 1
       13 MOVE                             R6 R2
       14 NEWCLOSURE                       R7 P0
       15 CAPTURE                          VAL R3
       16 CAPTURE                          UPVAL U2
       17 GETUPVAL                         R8 2
       18 CALL                             R4 4 0
       19 SETTABLEKS                       R0 R3 K7 ["Parent"]
       21 NEWCLOSURE                       R4 P1
       22 CAPTURE                          VAL R2
       23 NEWTABLE                         R5 0 1
       25 MOVE                             R6 R3
       26 SETLIST                          R5 R6 1 [1]
       28 RETURN                           R4 2

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_10:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K2 [Instance.new]
        4 LOADK                            R4 K3 ["TextLabel"]
        5 CALL                             R3 1 1
        6 SETTABLEKS                       R1 R3 K4 ["LayoutOrder"]
        8 LOADK                            R4 K5 ["Shown"]
        9 SETTABLEKS                       R4 R3 K6 ["Name"]
       11 LOADK                            R4 K7 ["shown"]
       12 SETTABLEKS                       R4 R3 K8 ["Text"]
       14 SETTABLEKS                       R0 R3 K9 ["Parent"]
       16 NEWCLOSURE                       R4 P0
       17 CAPTURE                          VAL R2
       18 NEWTABLE                         R5 0 1
       20 MOVE                             R6 R3
       21 SETLIST                          R5 R6 1 [1]
       23 RETURN                           R4 2

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R6 R0 K0 ["mode"]
        2 JUMPIFEQKS                       R6 K1 ["compact"] ; [+2]
        4 LOADB                            R7 0 +1
        5 LOADB                            R7 1
        6 GETTABLEKS                       R9 R0 K2 ["onPress"]
        8 JUMPIFNOTEQKNIL                  R9 ; [+2]
       10 LOADB                            R8 0 +1
       11 LOADB                            R8 1
       12 GETUPVAL                         R9 0
       13 NEWCLOSURE                       R10 P0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          VAL R0
       16 CALL                             R9 1 1
       17 GETUPVAL                         R10 0
       18 NEWCLOSURE                       R11 P1
       19 CAPTURE                          UPVAL U1
       20 CAPTURE                          VAL R0
       21 CALL                             R10 1 1
       22 GETIMPORT                        R11 K5 [Instance.new]
       24 LOADK                            R12 K6 ["Frame"]
       25 CALL                             R11 1 1
       26 SETTABLEKS                       R2 R11 K7 ["LayoutOrder"]
       28 LOADK                            R12 K8 ["Root"]
       29 SETTABLEKS                       R12 R11 K9 ["Name"]
       31 SETTABLEKS                       R8 R11 K10 ["Active"]
       33 GETIMPORT                        R12 K5 [Instance.new]
       35 LOADK                            R13 K11 ["TextLabel"]
       36 CALL                             R12 1 1
       37 LOADN                            R13 1
       38 SETTABLEKS                       R13 R12 K7 ["LayoutOrder"]
       40 LOADK                            R13 K12 ["Upper"]
       41 SETTABLEKS                       R13 R12 K9 ["Name"]
       43 GETUPVAL                         R13 2
       44 MOVE                             R14 R3
       45 MOVE                             R15 R4
       46 NEWCLOSURE                       R16 P2
       47 CAPTURE                          VAL R12
       48 CAPTURE                          VAL R9
       49 MOVE                             R17 R9
       50 CALL                             R13 4 0
       51 SETTABLEKS                       R11 R12 K13 ["Parent"]
       53 GETUPVAL                         R13 3
       54 DUPTABLE                         R14 K21 [{["when"], ["thenFn"], ["parent"], ["childOrder"] = 2, ["constant"] = True}]
       55 SETTABLEKS                       R7 R14 K14 ["when"]
       57 NEWCLOSURE                       R15 P3
       58 CAPTURE                          UPVAL U2
       59 CAPTURE                          VAL R3
       60 CAPTURE                          UPVAL U1
       61 CAPTURE                          VAL R0
       62 SETTABLEKS                       R15 R14 K15 ["thenFn"]
       64 SETTABLEKS                       R11 R14 K16 ["parent"]
       66 DUPTABLE                         R15 K23 [{"elseFn"}]
       67 NEWCLOSURE                       R16 P4
       68 CAPTURE                          UPVAL U2
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R9
       71 SETTABLEKS                       R16 R15 K22 ["elseFn"]
       73 MOVE                             R16 R3
       74 MOVE                             R17 R4
       75 MOVE                             R18 R5
       76 CALL                             R13 5 0
       77 GETUPVAL                         R13 3
       78 DUPTABLE                         R14 K25 [{["when"], ["thenFn"], ["parent"], ["childOrder"] = 3}]
       79 SETTABLEKS                       R10 R14 K14 ["when"]
       81 DUPCLOSURE                       R15 K26 [PROTO_10]
       82 SETTABLEKS                       R15 R14 K15 ["thenFn"]
       84 SETTABLEKS                       R11 R14 K16 ["parent"]
       86 MOVE                             R15 R3
       87 MOVE                             R16 R4
       88 MOVE                             R17 R5
       89 CALL                             R13 4 0
       90 SETTABLEKS                       R1 R11 K13 ["Parent"]
       92 NEWCLOSURE                       R15 P6
       93 CAPTURE                          VAL R11
       94 FASTCALL2                        TABLE_INSERT R4 R15 ; [+4]
       96 MOVE                             R14 R4
       97 GETIMPORT                        R13 K29 [table.insert]
       99 CALL                             R13 2 0
      100 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Blox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 GETTABLEKS                       R2 R1 K6 ["runtime"]
       13 GETTABLEKS                       R3 R2 K7 ["component"]
       15 GETTABLEKS                       R4 R2 K8 ["scopedReadEffect"]
       17 GETTABLEKS                       R5 R2 K9 ["runIf"]
       19 GETTABLEKS                       R6 R1 K10 ["use"]
       21 GETTABLEKS                       R7 R1 K11 ["memo"]
       23 MOVE                             R8 R3
       24 DUPCLOSURE                       R9 K12 [PROTO_12]
       25 CAPTURE                          VAL R7
       26 CAPTURE                          VAL R6
       27 CAPTURE                          VAL R4
       28 CAPTURE                          VAL R5
       29 DUPTABLE                         R10 K15 [{["tier"] = 1}]
       30 CALL                             R8 2 1
       31 RETURN                           R8 1
