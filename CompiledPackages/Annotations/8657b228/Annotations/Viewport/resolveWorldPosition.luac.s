PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["kind"]
        2 JUMPIFEQKS                       R3 K1 ["world"] ; [+2]
        4 LOADB                            R2 0 +1
        5 LOADB                            R2 1
        6 FASTCALL2K                       ASSERT R2 K2 ; [+4]
        8 LOADK                            R3 K2 ["A world anchor is required"]
        9 GETIMPORT                        R1 K4 [assert]
       11 CALL                             R1 2 0
       12 GETTABLEKS                       R1 R0 K5 ["part"]
       14 GETTABLEKS                       R2 R0 K6 ["localPosition"]
       16 JUMPIFNOT                        R1 ; [+13]
       17 JUMPIFNOT                        R2 ; [+12]
       18 GETUPVAL                         R5 0
       19 NAMECALL                         R3 R1 K7 ["IsDescendantOf"]
       21 CALL                             R3 2 1
       22 JUMPIFNOT                        R3 ; [+7]
       23 GETTABLEKS                       R3 R1 K8 ["CFrame"]
       25 MOVE                             R5 R2
       26 NAMECALL                         R3 R3 K9 ["PointToWorldSpace"]
       28 CALL                             R3 2 -1
       29 RETURN                           R3 -1
       30 GETTABLEKS                       R3 R0 K10 ["position"]
       32 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Workspace"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Viewport"]
       17 GETTABLEKS                       R3 R3 K11 ["Types"]
       19 CALL                             R2 1 1
       20 DUPCLOSURE                       R3 K12 [PROTO_0]
       21 CAPTURE                          VAL R0
       22 RETURN                           R3 1
