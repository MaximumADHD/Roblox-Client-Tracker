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
        3 GETUPVAL                         R5 2
        4 GETTABLEKS                       R5 R5 K0 ["label"]
        6 CALL                             R3 2 -1
        7 FASTCALL                         TOSTRING ; [+2]
        8 GETIMPORT                        R2 K2 [tostring]
       10 CALL                             R2 -1 1
       11 SETTABLEKS                       R2 R1 K3 ["Text"]
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R6 K2 [Instance.new]
        2 LOADK                            R7 K3 ["TextLabel"]
        3 CALL                             R6 1 1
        4 SETTABLEKS                       R2 R6 K4 ["LayoutOrder"]
        6 GETUPVAL                         R7 0
        7 MOVE                             R8 R3
        8 MOVE                             R9 R4
        9 NEWCLOSURE                       R10 P0
       10 CAPTURE                          VAL R6
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R0
       13 GETTABLEKS                       R11 R0 K5 ["label"]
       15 CALL                             R7 4 0
       16 GETUPVAL                         R7 0
       17 MOVE                             R8 R3
       18 MOVE                             R9 R4
       19 NEWCLOSURE                       R10 P1
       20 CAPTURE                          VAL R6
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          VAL R0
       23 GETTABLEKS                       R11 R0 K5 ["label"]
       25 CALL                             R7 4 0
       26 SETTABLEKS                       R1 R6 K6 ["Parent"]
       28 NEWCLOSURE                       R9 P2
       29 CAPTURE                          VAL R6
       30 FASTCALL2                        TABLE_INSERT R4 R9 ; [+4]
       32 MOVE                             R8 R4
       33 GETIMPORT                        R7 K9 [table.insert]
       35 CALL                             R7 2 0
       36 RETURN                           R0 0

PROTO_4:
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
       22 LOADN                            R9 1
       23 SETTABLEKS                       R9 R8 K4 ["LayoutOrder"]
       25 LOADK                            R9 K11 ["First"]
       26 SETTABLEKS                       R9 R8 K6 ["Name"]
       28 LOADK                            R9 K12 ["first"]
       29 SETTABLEKS                       R9 R8 K13 ["Text"]
       31 SETTABLEKS                       R6 R8 K9 ["Parent"]
       33 GETIMPORT                        R9 K2 [Instance.new]
       35 LOADK                            R10 K14 ["UIPadding"]
       36 CALL                             R9 1 1
       37 LOADK                            R10 K15 ["Padding"]
       38 SETTABLEKS                       R10 R9 K6 ["Name"]
       40 SETTABLEKS                       R6 R9 K9 ["Parent"]
       42 GETIMPORT                        R10 K2 [Instance.new]
       44 LOADK                            R11 K10 ["TextLabel"]
       45 CALL                             R10 1 1
       46 LOADK                            R11 K16 ["Pinned"]
       47 SETTABLEKS                       R11 R10 K6 ["Name"]
       49 LOADK                            R11 K17 ["pinned"]
       50 SETTABLEKS                       R11 R10 K13 ["Text"]
       52 LOADN                            R11 99
       53 SETTABLEKS                       R11 R10 K4 ["LayoutOrder"]
       55 SETTABLEKS                       R6 R10 K9 ["Parent"]
       57 GETUPVAL                         R11 0
       58 GETUPVAL                         R12 1
       59 DUPTABLE                         R13 K20 [{["label"] = "Third"}]
       60 MOVE                             R14 R6
       61 LOADN                            R15 3
       62 MOVE                             R16 R3
       63 MOVE                             R17 R4
       64 MOVE                             R18 R5
       65 LOADB                            R19 0
       66 CALL                             R11 8 0
       67 SETTABLEKS                       R1 R6 K9 ["Parent"]
       69 RETURN                           R0 0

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
       17 GETTABLEKS                       R5 R2 K9 ["scopedReadEffect"]
       19 GETTABLEKS                       R6 R1 K10 ["use"]
       21 MOVE                             R7 R3
       22 DUPCLOSURE                       R8 K11 [PROTO_3]
       23 CAPTURE                          VAL R5
       24 CAPTURE                          VAL R6
       25 DUPTABLE                         R9 K14 [{["tier"] = 1}]
       26 CALL                             R7 2 1
       27 MOVE                             R8 R3
       28 DUPCLOSURE                       R9 K15 [PROTO_4]
       29 CAPTURE                          VAL R4
       30 CAPTURE                          VAL R7
       31 DUPTABLE                         R10 K17 [{["tier"] = 0}]
       32 CALL                             R8 2 1
       33 RETURN                           R8 1
