PROTO_0:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 MOVE                             R5 R1
        4 NAMECALL                         R3 R3 K0 ["JSONDecode"]
        6 CALL                             R3 2 1
        7 MOVE                             R4 R3
        8 LOADNIL                          R5
        9 LOADNIL                          R6
       10 FORGPREP                         R4
       11 GETUPVAL                         R9 1
       12 GETTABLEKS                       R9 R9 K1 ["append"]
       14 MOVE                             R10 R2
       15 GETUPVAL                         R11 2
       16 MOVE                             R12 R8
       17 CALL                             R11 1 -1
       18 CALL                             R9 -1 0
       19 FORGLOOP                         R4 2 ; [-9]
       21 LENGTH                           R4 R2
       22 JUMPIFNOTEQKN                    R4 K2 [0] ; [+7]
       24 LOADK                            R6 K3 ["ShowToast"]
       25 DUPTABLE                         R7 K8 [{["Key"] = "Toast", ["SubKey"] = "FindInExplorerNotFound"}]
       26 NAMECALL                         R4 R0 K9 ["Invoke"]
       28 CALL                             R4 3 0
       29 RETURN                           R0 0
       30 GETUPVAL                         R4 3
       31 MOVE                             R6 R2
       32 NAMECALL                         R4 R4 K10 ["Set"]
       34 CALL                             R4 2 0
       35 GETUPVAL                         R4 4
       36 GETTABLEKS                       R4 R4 K11 ["CurrentCamera"]
       38 JUMPIFEQKNIL                     R4 ; [+17]
       40 GETUPVAL                         R5 5
       41 CALL                             R5 0 1
       42 JUMPIFNOT                        R5 ; [+9]
       43 GETUPVAL                         R5 6
       44 GETTABLEKS                       R5 R5 K12 ["Utils"]
       46 GETTABLEKS                       R5 R5 K13 ["cameraZoomToExtents"]
       48 MOVE                             R6 R4
       49 MOVE                             R7 R2
       50 CALL                             R5 2 0
       51 RETURN                           R0 0
       52 GETUPVAL                         R5 7
       53 MOVE                             R6 R4
       54 MOVE                             R7 R2
       55 CALL                             R5 2 0
       56 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["Selection"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["Workspace"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K7 [script]
       21 LOADK                            R5 K8 ["AssetManager"]
       22 NAMECALL                         R3 R3 K9 ["FindFirstAncestor"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K11 [require]
       27 GETTABLEKS                       R5 R3 K12 ["Packages"]
       29 GETTABLEKS                       R5 R5 K13 ["AssetInsertFramework"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K11 [require]
       34 GETTABLEKS                       R6 R3 K12 ["Packages"]
       36 GETTABLEKS                       R6 R6 K14 ["Dash"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K11 [require]
       41 GETTABLEKS                       R7 R3 K15 ["Src"]
       43 GETTABLEKS                       R7 R7 K16 ["Types"]
       45 CALL                             R6 1 1
       46 GETIMPORT                        R7 K11 [require]
       48 GETTABLEKS                       R8 R3 K15 ["Src"]
       50 GETTABLEKS                       R8 R8 K17 ["Asset"]
       52 GETTABLEKS                       R8 R8 K18 ["Util"]
       54 GETTABLEKS                       R8 R8 K19 ["cameraZoomToExtents"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K11 [require]
       59 GETTABLEKS                       R9 R3 K15 ["Src"]
       61 GETTABLEKS                       R9 R9 K17 ["Asset"]
       63 GETTABLEKS                       R9 R9 K18 ["Util"]
       65 GETTABLEKS                       R9 R9 K20 ["getAssetInstancesById"]
       67 CALL                             R8 1 1
       68 GETIMPORT                        R9 K11 [require]
       70 GETTABLEKS                       R10 R3 K15 ["Src"]
       72 GETTABLEKS                       R10 R10 K21 ["Flags"]
       74 GETTABLEKS                       R10 R10 K22 ["getFFlagAmrMigrateToUseLibraries"]
       76 CALL                             R9 1 1
       77 DUPCLOSURE                       R10 K23 [PROTO_0]
       78 CAPTURE                          VAL R0
       79 CAPTURE                          VAL R5
       80 CAPTURE                          VAL R8
       81 CAPTURE                          VAL R1
       82 CAPTURE                          VAL R2
       83 CAPTURE                          VAL R9
       84 CAPTURE                          VAL R4
       85 CAPTURE                          VAL R7
       86 RETURN                           R10 1
