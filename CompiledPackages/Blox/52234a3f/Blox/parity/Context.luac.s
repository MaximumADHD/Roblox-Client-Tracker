PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 GETUPVAL                         R4 2
        4 GETTABLEKS                       R4 R4 K0 ["label"]
        6 CALL                             R2 2 1
        7 SETTABLEKS                       R2 R1 K1 ["Name"]
        9 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 CALL                             R3 1 -1
        4 FASTCALL                         TOSTRING ; [+2]
        5 GETIMPORT                        R2 K1 [tostring]
        7 CALL                             R2 -1 1
        8 SETTABLEKS                       R2 R1 K2 ["Text"]
       10 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["provide"]
        3 GETUPVAL                         R7 1
        4 CALL                             R6 1 1
        5 GETIMPORT                        R7 K3 [Instance.new]
        7 LOADK                            R8 K4 ["TextLabel"]
        8 CALL                             R7 1 1
        9 SETTABLEKS                       R2 R7 K5 ["LayoutOrder"]
       11 GETUPVAL                         R8 2
       12 MOVE                             R9 R3
       13 NEWCLOSURE                       R10 P0
       14 CAPTURE                          VAL R7
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          VAL R0
       17 LOADNIL                          R11
       18 GETTABLEKS                       R12 R0 K6 ["label"]
       20 CALL                             R8 4 0
       21 GETUPVAL                         R8 4
       22 MOVE                             R9 R3
       23 NEWCLOSURE                       R10 P1
       24 CAPTURE                          VAL R7
       25 CAPTURE                          VAL R6
       26 CALL                             R8 2 0
       27 SETTABLEKS                       R1 R7 K7 ["Parent"]
       29 NEWCLOSURE                       R10 P2
       30 CAPTURE                          VAL R7
       31 FASTCALL2                        TABLE_INSERT R4 R10 ; [+4]
       33 MOVE                             R9 R4
       34 GETIMPORT                        R8 K10 [table.insert]
       36 CALL                             R8 2 0
       37 RETURN                           R0 0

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
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K2 [{[1] = "Inside"}]
        5 MOVE                             R6 R0
        6 MOVE                             R7 R1
        7 GETUPVAL                         R8 2
        8 MOVE                             R9 R2
        9 GETUPVAL                         R10 3
       10 LOADB                            R11 0
       11 CALL                             R3 8 0
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          VAL R2
       14 LOADNIL                          R4
       15 RETURN                           R3 2

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R6 K2 [Instance.new]
        2 LOADK                            R7 K3 ["Frame"]
        3 CALL                             R6 1 1
        4 SETTABLEKS                       R2 R6 K4 ["LayoutOrder"]
        6 LOADK                            R7 K5 ["Root"]
        7 SETTABLEKS                       R7 R6 K6 ["Name"]
        9 GETIMPORT                        R7 K2 [Instance.new]
       11 LOADK                            R8 K7 ["UIListLayout"]
       12 CALL                             R7 1 1
       13 LOADK                            R8 K8 ["Layout"]
       14 SETTABLEKS                       R8 R7 K6 ["Name"]
       16 SETTABLEKS                       R6 R7 K9 ["Parent"]
       18 GETIMPORT                        R8 K2 [Instance.new]
       20 LOADK                            R9 K10 ["TextLabel"]
       21 CALL                             R8 1 1
       22 LOADK                            R9 K11 ["Pinned"]
       23 SETTABLEKS                       R9 R8 K6 ["Name"]
       25 LOADN                            R9 1
       26 SETTABLEKS                       R9 R8 K4 ["LayoutOrder"]
       28 SETTABLEKS                       R6 R8 K9 ["Parent"]
       30 GETUPVAL                         R9 0
       31 GETUPVAL                         R10 1
       32 DUPTABLE                         R11 K14 [{["label"] = "Outside"}]
       33 MOVE                             R12 R6
       34 LOADN                            R13 2
       35 MOVE                             R14 R3
       36 MOVE                             R15 R4
       37 MOVE                             R16 R5
       38 LOADB                            R17 0
       39 CALL                             R9 8 0
       40 GETUPVAL                         R9 2
       41 DUPTABLE                         R10 K21 [{["provider"], ["value"], ["childFn"], ["parent"], ["childOrder"] = 3}]
       42 GETUPVAL                         R11 3
       43 SETTABLEKS                       R11 R10 K15 ["provider"]
       45 GETTABLEKS                       R11 R0 K16 ["value"]
       47 SETTABLEKS                       R11 R10 K16 ["value"]
       49 NEWCLOSURE                       R11 P0
       50 CAPTURE                          UPVAL U0
       51 CAPTURE                          UPVAL U1
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R5
       54 SETTABLEKS                       R11 R10 K17 ["childFn"]
       56 SETTABLEKS                       R6 R10 K18 ["parent"]
       58 MOVE                             R11 R3
       59 MOVE                             R12 R4
       60 MOVE                             R13 R5
       61 CALL                             R9 4 0
       62 GETIMPORT                        R9 K2 [Instance.new]
       64 LOADK                            R10 K10 ["TextLabel"]
       65 CALL                             R9 1 1
       66 LOADN                            R10 4
       67 SETTABLEKS                       R10 R9 K4 ["LayoutOrder"]
       69 LOADK                            R10 K22 ["Last"]
       70 SETTABLEKS                       R10 R9 K6 ["Name"]
       72 SETTABLEKS                       R6 R9 K9 ["Parent"]
       74 SETTABLEKS                       R1 R6 K9 ["Parent"]
       76 NEWCLOSURE                       R12 P1
       77 CAPTURE                          VAL R6
       78 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       80 MOVE                             R11 R4
       81 GETIMPORT                        R10 K25 [table.insert]
       83 CALL                             R10 2 0
       84 RETURN                           R0 0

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
       15 GETTABLEKS                       R4 R2 K8 ["mountComponent"]
       17 GETTABLEKS                       R5 R2 K9 ["handleEffect"]
       19 GETTABLEKS                       R6 R2 K10 ["handleReadEffect"]
       21 GETTABLEKS                       R7 R2 K11 ["runProvide"]
       23 GETTABLEKS                       R8 R1 K12 ["use"]
       25 GETTABLEKS                       R9 R1 K13 ["createProvider"]
       27 LOADK                            R10 K14 ["fallback"]
       28 CALL                             R9 1 1
       29 MOVE                             R10 R3
       30 DUPCLOSURE                       R11 K15 [PROTO_3]
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R9
       33 CAPTURE                          VAL R6
       34 CAPTURE                          VAL R8
       35 CAPTURE                          VAL R5
       36 DUPTABLE                         R12 K18 [{["tier"] = 2}]
       37 CALL                             R10 2 1
       38 MOVE                             R11 R3
       39 DUPCLOSURE                       R12 K19 [PROTO_7]
       40 CAPTURE                          VAL R4
       41 CAPTURE                          VAL R10
       42 CAPTURE                          VAL R7
       43 CAPTURE                          VAL R9
       44 DUPTABLE                         R13 K18 [{["tier"] = 2}]
       45 CALL                             R11 2 1
       46 RETURN                           R11 1
