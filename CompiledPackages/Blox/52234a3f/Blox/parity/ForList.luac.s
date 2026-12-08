PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Row_%*"]
        2 GETUPVAL                         R4 1
        3 MOVE                             R5 R0
        4 GETUPVAL                         R6 2
        5 GETTABLEKS                       R6 R6 K1 ["id"]
        7 CALL                             R4 2 1
        8 NAMECALL                         R2 R2 K2 ["format"]
       10 CALL                             R2 2 1
       11 SETTABLEKS                       R2 R1 K3 ["Name"]
       13 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 GETUPVAL                         R5 2
        4 GETTABLEKS                       R5 R5 K0 ["suffix"]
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
       13 GETTABLEKS                       R11 R0 K5 ["id"]
       15 CALL                             R7 4 0
       16 GETUPVAL                         R7 0
       17 MOVE                             R8 R3
       18 MOVE                             R9 R4
       19 NEWCLOSURE                       R10 P1
       20 CAPTURE                          VAL R6
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          VAL R0
       23 GETTABLEKS                       R11 R0 K6 ["suffix"]
       25 CALL                             R7 4 0
       26 SETTABLEKS                       R1 R6 K7 ["Parent"]
       28 NEWCLOSURE                       R9 P2
       29 CAPTURE                          VAL R6
       30 FASTCALL2                        TABLE_INSERT R4 R9 ; [+4]
       32 MOVE                             R8 R4
       33 GETIMPORT                        R7 K10 [table.insert]
       35 CALL                             R7 2 0
       36 RETURN                           R0 0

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
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K2 [{"id", "suffix"}]
        3 GETUPVAL                         R8 2
        4 MOVE                             R9 R1
        5 CALL                             R8 1 1
        6 GETTABLEKS                       R8 R8 K0 ["id"]
        8 SETTABLEKS                       R8 R7 K0 ["id"]
       10 GETUPVAL                         R8 3
       11 GETTABLEKS                       R8 R8 K1 ["suffix"]
       13 SETTABLEKS                       R8 R7 K1 ["suffix"]
       15 MOVE                             R8 R2
       16 MOVE                             R9 R3
       17 GETUPVAL                         R10 4
       18 MOVE                             R11 R4
       19 GETUPVAL                         R12 5
       20 LOADB                            R13 0
       21 CALL                             R5 8 0
       22 NEWCLOSURE                       R5 P0
       23 CAPTURE                          VAL R4
       24 LOADNIL                          R6
       25 LOADNIL                          R7
       26 RETURN                           R5 3

PROTO_6:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 LOADK                            R3 K3 ["TextLabel"]
        3 CALL                             R2 1 1
        4 SETTABLEKS                       R1 R2 K4 ["LayoutOrder"]
        6 LOADK                            R3 K5 ["Empty"]
        7 SETTABLEKS                       R3 R2 K6 ["Name"]
        9 LOADK                            R3 K7 ["nothing here"]
       10 SETTABLEKS                       R3 R2 K8 ["Text"]
       12 SETTABLEKS                       R0 R2 K9 ["Parent"]
       14 LOADNIL                          R3
       15 NEWTABLE                         R4 0 1
       17 MOVE                             R5 R2
       18 SETLIST                          R4 R5 1 [1]
       20 RETURN                           R3 2

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R6 K2 [Instance.new]
        2 LOADK                            R7 K3 ["Frame"]
        3 CALL                             R6 1 1
        4 SETTABLEKS                       R2 R6 K4 ["LayoutOrder"]
        6 LOADK                            R7 K5 ["List"]
        7 SETTABLEKS                       R7 R6 K6 ["Name"]
        9 GETIMPORT                        R7 K2 [Instance.new]
       11 LOADK                            R8 K7 ["UIListLayout"]
       12 CALL                             R7 1 1
       13 LOADK                            R8 K8 ["Layout"]
       14 SETTABLEKS                       R8 R7 K6 ["Name"]
       16 SETTABLEKS                       R6 R7 K9 ["Parent"]
       18 GETUPVAL                         R8 0
       19 DUPTABLE                         R9 K18 [{["items"], ["keyBy"] = "id", ["each"], ["none"], ["parent"], ["childOrder"] = 1}]
       20 GETTABLEKS                       R10 R0 K10 ["items"]
       22 SETTABLEKS                       R10 R9 K10 ["items"]
       24 NEWCLOSURE                       R10 P0
       25 CAPTURE                          UPVAL U1
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          VAL R0
       29 CAPTURE                          VAL R3
       30 CAPTURE                          VAL R5
       31 SETTABLEKS                       R10 R9 K13 ["each"]
       33 DUPCLOSURE                       R10 K19 [PROTO_6]
       34 SETTABLEKS                       R10 R9 K14 ["none"]
       36 SETTABLEKS                       R6 R9 K15 ["parent"]
       38 MOVE                             R10 R3
       39 MOVE                             R11 R4
       40 MOVE                             R12 R5
       41 CALL                             R8 4 0
       42 SETTABLEKS                       R1 R6 K9 ["Parent"]
       44 NEWCLOSURE                       R10 P2
       45 CAPTURE                          VAL R6
       46 FASTCALL2                        TABLE_INSERT R4 R10 ; [+4]
       48 MOVE                             R9 R4
       49 GETIMPORT                        R8 K22 [table.insert]
       51 CALL                             R8 2 0
       52 RETURN                           R0 0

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
       19 GETTABLEKS                       R6 R2 K10 ["runFor"]
       21 GETTABLEKS                       R7 R1 K11 ["use"]
       23 GETTABLEKS                       R8 R1 K12 ["peek"]
       25 MOVE                             R9 R3
       26 DUPCLOSURE                       R10 K13 [PROTO_3]
       27 CAPTURE                          VAL R5
       28 CAPTURE                          VAL R7
       29 DUPTABLE                         R11 K16 [{["tier"] = 1}]
       30 CALL                             R9 2 1
       31 MOVE                             R10 R3
       32 DUPCLOSURE                       R11 K17 [PROTO_8]
       33 CAPTURE                          VAL R6
       34 CAPTURE                          VAL R4
       35 CAPTURE                          VAL R9
       36 CAPTURE                          VAL R8
       37 DUPTABLE                         R12 K16 [{["tier"] = 1}]
       38 CALL                             R10 2 1
       39 RETURN                           R10 1
