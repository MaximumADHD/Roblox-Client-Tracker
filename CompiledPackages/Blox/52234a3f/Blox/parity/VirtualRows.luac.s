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
        4 LOADN                            R6 1
        5 SETTABLEKS                       R6 R5 K4 ["LayoutOrder"]
        7 LOADK                            R6 K5 ["VRow"]
        8 SETTABLEKS                       R6 R5 K6 ["Name"]
       10 GETUPVAL                         R7 0
       11 MOVE                             R8 R1
       12 CALL                             R7 1 -1
       13 FASTCALL                         TOSTRING ; [+2]
       14 GETIMPORT                        R6 K8 [tostring]
       16 CALL                             R6 -1 1
       17 SETTABLEKS                       R6 R5 K9 ["Text"]
       19 SETTABLEKS                       R2 R5 K10 ["Parent"]
       21 NEWCLOSURE                       R6 P0
       22 CAPTURE                          VAL R4
       23 NEWTABLE                         R7 0 1
       25 MOVE                             R8 R5
       26 SETLIST                          R7 R8 1 [1]
       28 RETURN                           R6 2

PROTO_2:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 LOADK                            R3 K3 ["TextLabel"]
        3 CALL                             R2 1 1
        4 LOADN                            R3 1
        5 SETTABLEKS                       R3 R2 K4 ["LayoutOrder"]
        7 LOADK                            R3 K5 ["Empty"]
        8 SETTABLEKS                       R3 R2 K6 ["Name"]
       10 LOADK                            R3 K7 ["nothing here"]
       11 SETTABLEKS                       R3 R2 K8 ["Text"]
       13 SETTABLEKS                       R0 R2 K9 ["Parent"]
       15 LOADNIL                          R3
       16 NEWTABLE                         R4 0 1
       18 MOVE                             R5 R2
       19 SETLIST                          R4 R5 1 [1]
       21 RETURN                           R3 2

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
        6 LOADK                            R7 K5 ["Root"]
        7 SETTABLEKS                       R7 R6 K6 ["Name"]
        9 GETIMPORT                        R7 K9 [UDim2.fromOffset]
       11 LOADN                            R8 200
       12 LOADN                            R9 100
       13 CALL                             R7 2 1
       14 SETTABLEKS                       R7 R6 K10 ["Size"]
       16 GETUPVAL                         R7 0
       17 DUPTABLE                         R8 K21 [{["items"], ["itemSize"] = 30, ["overscan"] = 0, ["each"], ["none"], ["parent"], ["childOrder"] = 1}]
       18 GETTABLEKS                       R9 R0 K11 ["items"]
       20 SETTABLEKS                       R9 R8 K11 ["items"]
       22 DUPCLOSURE                       R9 K22 [PROTO_1]
       23 CAPTURE                          UPVAL U1
       24 SETTABLEKS                       R9 R8 K16 ["each"]
       26 DUPCLOSURE                       R9 K23 [PROTO_2]
       27 SETTABLEKS                       R9 R8 K17 ["none"]
       29 SETTABLEKS                       R6 R8 K18 ["parent"]
       31 MOVE                             R9 R3
       32 MOVE                             R10 R4
       33 MOVE                             R11 R5
       34 CALL                             R7 4 0
       35 SETTABLEKS                       R1 R6 K24 ["Parent"]
       37 NEWCLOSURE                       R9 P2
       38 CAPTURE                          VAL R6
       39 FASTCALL2                        TABLE_INSERT R4 R9 ; [+4]
       41 MOVE                             R8 R4
       42 GETIMPORT                        R7 K27 [table.insert]
       44 CALL                             R7 2 0
       45 RETURN                           R0 0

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
       15 GETTABLEKS                       R4 R2 K8 ["runVirtualList"]
       17 GETTABLEKS                       R5 R1 K9 ["peek"]
       19 MOVE                             R6 R3
       20 DUPCLOSURE                       R7 K10 [PROTO_4]
       21 CAPTURE                          VAL R4
       22 CAPTURE                          VAL R5
       23 DUPTABLE                         R8 K13 [{["tier"] = 1}]
       24 CALL                             R6 2 1
       25 RETURN                           R6 1
