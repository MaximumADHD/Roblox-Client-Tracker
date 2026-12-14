PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["image"]
        2 JUMPIFEQKNIL                     R1 ; [+5]
        4 GETTABLEKS                       R2 R0 K1 ["imageAssetId"]
        6 JUMPIFEQKNIL                     R2 ; [+7]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K2 ["startAsync"]
       11 MOVE                             R3 R0
       12 CALL                             R2 1 -1
       13 RETURN                           R2 -1
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K3 ["publishImageAssets"]
       17 NEWTABLE                         R3 0 1
       19 MOVE                             R4 R1
       20 SETLIST                          R3 R4 1 [1]
       22 LOADK                            R4 K4 ["Hint image for texture generation"]
       23 GETUPVAL                         R5 2
       24 CALL                             R2 3 1
       25 JUMPIFNOTEQKNIL                  R2 ; [+7]
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K2 ["startAsync"]
       30 MOVE                             R4 R0
       31 CALL                             R3 1 -1
       32 RETURN                           R3 -1
       33 GETIMPORT                        R3 K7 [table.clone]
       35 MOVE                             R4 R0
       36 CALL                             R3 1 1
       37 LOADNIL                          R4
       38 SETTABLEKS                       R4 R3 K0 ["image"]
       40 LOADNIL                          R4
       41 SETTABLEKS                       R4 R3 K8 ["imageContentType"]
       43 GETTABLEN                        R4 R2 1
       44 SETTABLEKS                       R4 R3 K1 ["imageAssetId"]
       46 GETUPVAL                         R4 0
       47 GETTABLEKS                       R4 R4 K2 ["startAsync"]
       49 MOVE                             R5 R3
       50 CALL                             R4 1 -1
       51 RETURN                           R4 -1

PROTO_1:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          VAL R1
        8 SETTABLEKS                       R3 R2 K3 ["startAsync"]
       10 RETURN                           R2 1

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
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["publishImageAssets"]
       22 CALL                             R2 1 1
       23 DUPCLOSURE                       R3 K11 [PROTO_1]
       24 CAPTURE                          VAL R2
       25 RETURN                           R3 1
