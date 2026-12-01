PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K3 [Enum.CageType.Outer]
        3 NAMECALL                         R0 R0 K4 ["GetVertices"]
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cloneLizard"]
        3 LOADK                            R1 K1 ["SymmetryMapLizard"]
        4 CALL                             R0 1 1
        5 NAMECALL                         R1 R0 K2 ["GetDescendants"]
        7 CALL                             R1 1 3
        8 FORGPREP                         R1
        9 LOADK                            R8 K3 ["WrapTarget"]
       10 NAMECALL                         R6 R5 K4 ["IsA"]
       12 CALL                             R6 2 1
       13 JUMPIFNOT                        R6 ; [+12]
       14 NEWCLOSURE                       R7 P0
       15 CAPTURE                          VAL R5
       16 FASTPCALL                        pcall 1 ; [+2]
       17 GETIMPORT                        R6 K6 [pcall]
       19 CALL                             R6 1 1
       20 JUMPIFNOT                        R6 ; [+1]
       21 JUMP                             ; [+4]
       22 GETIMPORT                        R7 K9 [task.wait]
       24 CALL                             R7 0 0
       25 JUMPBACK                         ; [-12]
       26 FORGLOOP                         R1 2 ; [-18]
       28 MOVE                             R1 R0
       29 GETUPVAL                         R2 1
       30 MOVE                             R3 R0
       31 GETIMPORT                        R4 K11 [error]
       33 CALL                             R2 2 -1
       34 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["LuaMeshEditingModule"]
       13 GETTABLEKS                       R2 R2 K8 ["Types"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Src"]
       20 GETTABLEKS                       R3 R3 K10 ["Testing"]
       22 GETTABLEKS                       R3 R3 K11 ["PreviewerTestHelpers"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K9 ["Src"]
       29 GETTABLEKS                       R4 R4 K8 ["Types"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K9 ["Src"]
       36 GETTABLEKS                       R5 R5 K12 ["Components"]
       38 GETTABLEKS                       R5 R5 K13 ["EditingTools"]
       40 GETTABLEKS                       R5 R5 K14 ["createSymmetryMapAsync"]
       42 CALL                             R4 1 1
       43 NEWTABLE                         R5 1 0
       45 DUPCLOSURE                       R6 K15 [PROTO_1]
       46 CAPTURE                          VAL R2
       47 CAPTURE                          VAL R4
       48 SETTABLEKS                       R6 R5 K16 ["cloneLizardAndSymmetryMapAsync"]
       50 RETURN                           R5 1
