PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isTextureGenPartReplacementEnabled"]
        3 CALL                             R1 0 1
        4 JUMPIFNOT                        R1 ; [+2]
        5 LOADK                            R0 K1 ["BasePart"]
        6 RETURN                           R0 1
        7 LOADK                            R0 K2 ["MeshPart"]
        8 RETURN                           R0 1

PROTO_1:
        0 LENGTH                           R1 R0
        1 JUMPIFNOTEQKN                    R1 K0 [0] ; [+7]
        3 DUPTABLE                         R1 K4 [{["kind"] = "none", ["items"]}]
        4 NEWTABLE                         R2 0 0
        6 SETTABLEKS                       R2 R1 K3 ["items"]
        8 RETURN                           R1 1
        9 LENGTH                           R1 R0
       10 JUMPIFNOTEQKN                    R1 K5 [1] ; [+43]
       12 GETTABLEN                        R1 R0 1
       13 LOADK                            R4 K6 ["MeshPart"]
       14 NAMECALL                         R2 R1 K7 ["IsA"]
       16 CALL                             R2 2 1
       17 JUMPIF                           R2 ; [+18]
       18 LOADK                            R4 K8 ["Model"]
       19 NAMECALL                         R2 R1 K7 ["IsA"]
       21 CALL                             R2 2 1
       22 JUMPIFNOT                        R2 ; [+22]
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K9 ["isTextureGenPartReplacementEnabled"]
       26 CALL                             R5 0 1
       27 JUMPIFNOT                        R5 ; [+2]
       28 LOADK                            R4 K10 ["BasePart"]
       29 JUMP                             ; [+1]
       30 LOADK                            R4 K6 ["MeshPart"]
       31 LOADB                            R5 1
       32 NAMECALL                         R2 R1 K11 ["FindFirstChildWhichIsA"]
       34 CALL                             R2 3 1
       35 JUMPIFNOT                        R2 ; [+9]
       36 DUPTABLE                         R2 K13 [{["kind"] = "single", ["items"]}]
       37 NEWTABLE                         R3 0 1
       39 MOVE                             R4 R1
       40 SETLIST                          R3 R4 1 [1]
       42 SETTABLEKS                       R3 R2 K3 ["items"]
       44 RETURN                           R2 1
       45 DUPTABLE                         R2 K15 [{["kind"] = "invalid", ["items"]}]
       46 NEWTABLE                         R3 0 1
       48 MOVE                             R4 R1
       49 SETLIST                          R3 R4 1 [1]
       51 SETTABLEKS                       R3 R2 K3 ["items"]
       53 RETURN                           R2 1
       54 MOVE                             R1 R0
       55 LOADNIL                          R2
       56 LOADNIL                          R3
       57 FORGPREP                         R1
       58 GETUPVAL                         R6 1
       59 GETTABLEKS                       R6 R6 K16 ["isTextureableInstance"]
       61 MOVE                             R7 R5
       62 CALL                             R6 1 1
       63 JUMPIF                           R6 ; [+4]
       64 DUPTABLE                         R6 K15 [{["kind"] = "invalid", ["items"]}]
       65 SETTABLEKS                       R0 R6 K3 ["items"]
       67 RETURN                           R6 1
       68 FORGLOOP                         R1 2 ; [-11]
       70 DUPTABLE                         R1 K18 [{["kind"] = "multi", ["items"]}]
       71 SETTABLEKS                       R0 R1 K3 ["items"]
       73 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Gen3dCore"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Selection"]
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R0 K9 ["Src"]
       20 GETTABLEKS                       R4 R4 K10 ["Types"]
       22 CALL                             R3 1 1
       23 DUPCLOSURE                       R4 K11 [PROTO_0]
       24 CAPTURE                          VAL R1
       25 DUPCLOSURE                       R5 K12 [PROTO_1]
       26 CAPTURE                          VAL R1
       27 CAPTURE                          VAL R2
       28 RETURN                           R5 1
