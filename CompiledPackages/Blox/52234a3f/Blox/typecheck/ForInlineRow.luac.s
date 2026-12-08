PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 GETUPVAL                         R5 2
        4 LOADK                            R6 K0 ["label"]
        5 CALL                             R3 3 -1
        6 FASTCALL                         TOSTRING ; [+2]
        7 GETIMPORT                        R2 K2 [tostring]
        9 CALL                             R2 -1 1
       10 SETTABLEKS                       R2 R1 K3 ["Text"]
       12 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R5 K2 [Instance.new]
        2 LOADK                            R6 K3 ["TextLabel"]
        3 CALL                             R5 1 1
        4 SETTABLEKS                       R3 R5 K4 ["LayoutOrder"]
        6 GETUPVAL                         R6 0
        7 GETUPVAL                         R7 1
        8 MOVE                             R8 R4
        9 NEWCLOSURE                       R9 P0
       10 CAPTURE                          VAL R5
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          VAL R1
       13 MOVE                             R10 R1
       14 LOADK                            R11 K5 ["label"]
       15 CALL                             R6 5 0
       16 SETTABLEKS                       R2 R5 K6 ["Parent"]
       18 NEWCLOSURE                       R6 P1
       19 CAPTURE                          VAL R4
       20 NEWTABLE                         R7 0 1
       22 MOVE                             R8 R5
       23 SETLIST                          R7 R8 1 [1]
       25 LOADNIL                          R8
       26 RETURN                           R6 3

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R6 K2 [Instance.new]
        2 LOADK                            R7 K3 ["Frame"]
        3 CALL                             R6 1 1
        4 SETTABLEKS                       R2 R6 K4 ["LayoutOrder"]
        6 GETIMPORT                        R7 K2 [Instance.new]
        8 LOADK                            R8 K5 ["UIListLayout"]
        9 CALL                             R7 1 1
       10 SETTABLEKS                       R6 R7 K6 ["Parent"]
       12 GETUPVAL                         R8 0
       13 DUPTABLE                         R9 K14 [{["items"], ["keyBy"] = "id", ["each"], ["parent"], ["childOrder"] = 1}]
       14 GETTABLEKS                       R10 R0 K15 ["entries"]
       16 SETTABLEKS                       R10 R9 K7 ["items"]
       18 NEWCLOSURE                       R10 P0
       19 CAPTURE                          UPVAL U1
       20 CAPTURE                          VAL R3
       21 CAPTURE                          UPVAL U2
       22 SETTABLEKS                       R10 R9 K10 ["each"]
       24 SETTABLEKS                       R6 R9 K11 ["parent"]
       26 MOVE                             R10 R3
       27 MOVE                             R11 R4
       28 MOVE                             R12 R5
       29 CALL                             R8 4 0
       30 SETTABLEKS                       R1 R6 K6 ["Parent"]
       32 NEWCLOSURE                       R10 P1
       33 CAPTURE                          VAL R6
       34 FASTCALL2                        TABLE_INSERT R4 R10 ; [+4]
       36 MOVE                             R9 R4
       37 GETIMPORT                        R8 K18 [table.insert]
       39 CALL                             R8 2 0
       40 RETURN                           R0 0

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
       17 GETTABLEKS                       R5 R2 K9 ["runFor"]
       19 GETTABLEKS                       R6 R1 K10 ["use"]
       21 MOVE                             R7 R3
       22 DUPCLOSURE                       R8 K11 [PROTO_4]
       23 CAPTURE                          VAL R5
       24 CAPTURE                          VAL R4
       25 CAPTURE                          VAL R6
       26 DUPTABLE                         R9 K14 [{["tier"] = 1}]
       27 CALL                             R7 2 1
       28 RETURN                           R7 1
