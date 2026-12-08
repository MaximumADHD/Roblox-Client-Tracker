PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R5 K2 [Instance.new]
        2 LOADK                            R6 K3 ["TextLabel"]
        3 CALL                             R5 1 1
        4 LOADK                            R6 K4 ["Row_%*"]
        5 GETUPVAL                         R8 0
        6 MOVE                             R9 R1
        7 CALL                             R8 1 1
        8 GETTABLEKS                       R8 R8 K5 ["id"]
       10 NAMECALL                         R6 R6 K6 ["format"]
       12 CALL                             R6 2 1
       13 SETTABLEKS                       R6 R5 K7 ["Name"]
       15 SETTABLEKS                       R0 R5 K8 ["LayoutOrder"]
       17 SETTABLEKS                       R2 R5 K9 ["Parent"]
       19 NEWCLOSURE                       R6 P0
       20 CAPTURE                          VAL R4
       21 NEWTABLE                         R7 0 1
       23 MOVE                             R8 R5
       24 SETLIST                          R7 R8 1 [1]
       26 LOADNIL                          R8
       27 RETURN                           R6 3

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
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
       19 DUPTABLE                         R9 K19 [{["items"], ["keyBy"] = "id", ["directIndexOrder"] = True, ["each"], ["parent"], ["childOrder"] = 1}]
       20 GETTABLEKS                       R10 R0 K10 ["items"]
       22 SETTABLEKS                       R10 R9 K10 ["items"]
       24 DUPCLOSURE                       R10 K20 [PROTO_1]
       25 CAPTURE                          UPVAL U1
       26 SETTABLEKS                       R10 R9 K15 ["each"]
       28 SETTABLEKS                       R6 R9 K16 ["parent"]
       30 MOVE                             R10 R3
       31 MOVE                             R11 R4
       32 MOVE                             R12 R5
       33 CALL                             R8 4 0
       34 SETTABLEKS                       R1 R6 K9 ["Parent"]
       36 NEWCLOSURE                       R10 P1
       37 CAPTURE                          VAL R6
       38 FASTCALL2                        TABLE_INSERT R4 R10 ; [+4]
       40 MOVE                             R9 R4
       41 GETIMPORT                        R8 K23 [table.insert]
       43 CALL                             R8 2 0
       44 RETURN                           R0 0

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
       15 GETTABLEKS                       R4 R2 K8 ["runFor"]
       17 GETTABLEKS                       R5 R1 K9 ["peek"]
       19 MOVE                             R6 R3
       20 DUPCLOSURE                       R7 K10 [PROTO_3]
       21 CAPTURE                          VAL R4
       22 CAPTURE                          VAL R5
       23 DUPTABLE                         R8 K13 [{["tier"] = 1}]
       24 CALL                             R6 2 1
       25 RETURN                           R6 1
