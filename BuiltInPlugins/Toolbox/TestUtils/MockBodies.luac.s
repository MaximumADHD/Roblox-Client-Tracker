PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["UGCTestBody"]
        3 NAMECALL                         R1 R0 K1 ["Clone"]
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getMockUGCBody"]
        3 CALL                             R0 0 1
        4 GETIMPORT                        R1 K3 [Instance.new]
        6 LOADK                            R2 K4 ["MeshPart"]
        7 CALL                             R1 1 1
        8 LOADK                            R2 K5 ["unknownPart"]
        9 SETTABLEKS                       R2 R1 K6 ["Name"]
       11 SETTABLEKS                       R0 R1 K7 ["Parent"]
       13 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Workspace"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 NEWTABLE                         R1 2 0
        9 DUPCLOSURE                       R2 K4 [PROTO_0]
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R2 R1 K5 ["getMockUGCBody"]
       13 DUPCLOSURE                       R2 K6 [PROTO_1]
       14 CAPTURE                          VAL R1
       15 SETTABLEKS                       R2 R1 K7 ["getMockBodyWithUnknown"]
       17 RETURN                           R1 1
