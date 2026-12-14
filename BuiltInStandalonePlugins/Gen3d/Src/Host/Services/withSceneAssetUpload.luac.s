PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["publishImageAssets"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["contentsOf"]
        6 GETTABLEKS                       R3 R0 K2 ["images"]
        8 CALL                             R2 1 1
        9 LOADK                            R3 K3 ["Reference image for scene generation"]
       10 GETUPVAL                         R4 1
       11 CALL                             R1 3 1
       12 JUMPIFNOTEQKNIL                  R1 ; [+7]
       14 GETUPVAL                         R2 2
       15 GETTABLEKS                       R2 R2 K4 ["startAsync"]
       17 MOVE                             R3 R0
       18 CALL                             R2 1 -1
       19 RETURN                           R2 -1
       20 GETIMPORT                        R2 K7 [table.clone]
       22 MOVE                             R3 R0
       23 CALL                             R2 1 1
       24 LOADNIL                          R3
       25 SETTABLEKS                       R3 R2 K2 ["images"]
       27 SETTABLEKS                       R1 R2 K8 ["imageAssetIds"]
       29 GETUPVAL                         R3 2
       30 GETTABLEKS                       R3 R3 K4 ["startAsync"]
       32 MOVE                             R4 R2
       33 CALL                             R3 1 -1
       34 RETURN                           R3 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getFFlagGen3dImageAndSceneGenImageAssetUpload"]
        3 CALL                             R2 0 1
        4 JUMPIF                           R2 ; [+1]
        5 RETURN                           R0 1
        6 DUPTABLE                         R2 K3 [{"getStatusAsync", "startAsync"}]
        7 GETTABLEKS                       R3 R0 K1 ["getStatusAsync"]
        9 SETTABLEKS                       R3 R2 K1 ["getStatusAsync"]
       11 NEWCLOSURE                       R3 P0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          VAL R1
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R3 R2 K2 ["startAsync"]
       17 RETURN                           R2 1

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
       16 GETTABLEKS                       R3 R0 K8 ["Bin"]
       18 GETTABLEKS                       R3 R3 K9 ["Common"]
       20 GETTABLEKS                       R3 R3 K10 ["defineLuaFlags"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Src"]
       27 GETTABLEKS                       R4 R4 K12 ["Util"]
       29 GETTABLEKS                       R4 R4 K13 ["publishImageAssets"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K14 [PROTO_1]
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R3
       35 RETURN                           R4 1
