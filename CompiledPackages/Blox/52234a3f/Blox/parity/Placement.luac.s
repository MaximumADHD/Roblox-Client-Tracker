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
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K2 [Instance.new]
        4 LOADK                            R4 K3 ["TextLabel"]
        5 CALL                             R3 1 1
        6 SETTABLEKS                       R1 R3 K4 ["LayoutOrder"]
        8 LOADK                            R4 K5 ["Placed"]
        9 SETTABLEKS                       R4 R3 K6 ["Name"]
       11 SETTABLEKS                       R0 R3 K7 ["Parent"]
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          VAL R2
       15 NEWTABLE                         R5 0 1
       17 MOVE                             R6 R3
       18 SETLIST                          R5 R6 1 [1]
       20 RETURN                           R4 2

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_3:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K2 [Instance.new]
        4 LOADK                            R4 K3 ["TextLabel"]
        5 CALL                             R3 1 1
        6 LOADN                            R4 1
        7 SETTABLEKS                       R4 R3 K4 ["LayoutOrder"]
        9 LOADK                            R4 K5 ["Portaled"]
       10 SETTABLEKS                       R4 R3 K6 ["Name"]
       12 SETTABLEKS                       R0 R3 K7 ["Parent"]
       14 NEWCLOSURE                       R4 P0
       15 CAPTURE                          VAL R2
       16 NEWTABLE                         R5 0 1
       18 MOVE                             R6 R3
       19 SETLIST                          R5 R6 1 [1]
       21 RETURN                           R4 2

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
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
       25 LOADK                            R9 K11 ["Before"]
       26 SETTABLEKS                       R9 R8 K6 ["Name"]
       28 SETTABLEKS                       R6 R8 K9 ["Parent"]
       30 GETUPVAL                         R9 0
       31 DUPTABLE                         R10 K16 [{["childFn"], ["parent"], ["childOrder"] = 2}]
       32 DUPCLOSURE                       R11 K17 [PROTO_1]
       33 SETTABLEKS                       R11 R10 K12 ["childFn"]
       35 SETTABLEKS                       R6 R10 K13 ["parent"]
       37 MOVE                             R11 R3
       38 MOVE                             R12 R4
       39 MOVE                             R13 R5
       40 CALL                             R9 4 0
       41 GETIMPORT                        R9 K2 [Instance.new]
       43 LOADK                            R10 K10 ["TextLabel"]
       44 CALL                             R9 1 1
       45 LOADN                            R10 3
       46 SETTABLEKS                       R10 R9 K4 ["LayoutOrder"]
       48 LOADK                            R10 K18 ["After"]
       49 SETTABLEKS                       R10 R9 K6 ["Name"]
       51 SETTABLEKS                       R6 R9 K9 ["Parent"]
       53 GETUPVAL                         R10 1
       54 DUPTABLE                         R11 K21 [{["target"], ["childFn"], ["parent"], ["childOrder"] = 4}]
       55 GETTABLEKS                       R12 R0 K19 ["target"]
       57 SETTABLEKS                       R12 R11 K19 ["target"]
       59 DUPCLOSURE                       R12 K22 [PROTO_3]
       60 SETTABLEKS                       R12 R11 K12 ["childFn"]
       62 SETTABLEKS                       R6 R11 K13 ["parent"]
       64 MOVE                             R12 R3
       65 MOVE                             R13 R4
       66 MOVE                             R14 R5
       67 CALL                             R10 4 0
       68 SETTABLEKS                       R1 R6 K9 ["Parent"]
       70 NEWCLOSURE                       R12 P2
       71 CAPTURE                          VAL R6
       72 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       74 MOVE                             R11 R4
       75 GETIMPORT                        R10 K25 [table.insert]
       77 CALL                             R10 2 0
       78 RETURN                           R0 0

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
       15 GETTABLEKS                       R4 R2 K8 ["runPut"]
       17 GETTABLEKS                       R5 R2 K9 ["runPortal"]
       19 MOVE                             R6 R3
       20 DUPCLOSURE                       R7 K10 [PROTO_5]
       21 CAPTURE                          VAL R4
       22 CAPTURE                          VAL R5
       23 DUPTABLE                         R8 K13 [{["tier"] = 1}]
       24 CALL                             R6 2 1
       25 RETURN                           R6 1
