PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["image"]
        2 JUMPIFNOTEQKNIL                  R1 ; [+7]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["startAsync"]
        7 MOVE                             R3 R0
        8 CALL                             R2 1 -1
        9 RETURN                           R2 -1
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K2 ["publishImageAssets"]
       13 NEWTABLE                         R3 0 1
       15 MOVE                             R4 R1
       16 SETLIST                          R3 R4 1 [1]
       18 LOADK                            R4 K3 ["Reference image for texture preview"]
       19 GETUPVAL                         R5 2
       20 CALL                             R2 3 1
       21 JUMPIFNOTEQKNIL                  R2 ; [+7]
       23 GETUPVAL                         R3 0
       24 GETTABLEKS                       R3 R3 K1 ["startAsync"]
       26 MOVE                             R4 R0
       27 CALL                             R3 1 -1
       28 RETURN                           R3 -1
       29 GETIMPORT                        R3 K6 [table.clone]
       31 MOVE                             R4 R0
       32 CALL                             R3 1 1
       33 LOADNIL                          R4
       34 SETTABLEKS                       R4 R3 K0 ["image"]
       36 LOADNIL                          R4
       37 SETTABLEKS                       R4 R3 K7 ["imageContentType"]
       39 GETTABLEN                        R4 R2 1
       40 SETTABLEKS                       R4 R3 K8 ["imageAssetId"]
       42 GETUPVAL                         R4 0
       43 GETTABLEKS                       R4 R4 K1 ["startAsync"]
       45 MOVE                             R5 R3
       46 CALL                             R4 1 -1
       47 RETURN                           R4 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getFFlagGen3dTexturePreviewImageAssetUpload"]
        3 CALL                             R2 0 1
        4 JUMPIF                           R2 ; [+1]
        5 RETURN                           R0 1
        6 DUPTABLE                         R2 K3 [{"getStatusAsync", "startAsync"}]
        7 GETTABLEKS                       R3 R0 K1 ["getStatusAsync"]
        9 SETTABLEKS                       R3 R2 K1 ["getStatusAsync"]
       11 NEWCLOSURE                       R3 P0
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          VAL R1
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
