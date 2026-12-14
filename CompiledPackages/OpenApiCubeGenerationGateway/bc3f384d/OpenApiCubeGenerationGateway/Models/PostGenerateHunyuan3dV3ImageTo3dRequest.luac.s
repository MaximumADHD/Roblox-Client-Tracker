MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateHunyuan3dV3ImageTo3dRequestGenerateType"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./PostGenerateHunyuan3dV3ImageTo3dRequestPolygonType"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R1 K6 ["object"]
       17 DUPTABLE                         R5 K14 [{"adminOptions", "imageAssetId", "texture", "faceCount", "enablePbr", "generateType", "polygonType"}]
       18 GETTABLEKS                       R6 R1 K15 ["dictOf"]
       20 GETTABLEKS                       R7 R1 K16 ["String"]
       22 CALL                             R6 1 1
       23 SETTABLEKS                       R6 R5 K7 ["adminOptions"]
       25 GETTABLEKS                       R6 R1 K17 ["constrain"]
       27 GETTABLEKS                       R7 R1 K18 ["Integer"]
       29 DUPTABLE                         R8 K21 [{["minimum"] = 1}]
       30 CALL                             R6 2 1
       31 SETTABLEKS                       R6 R5 K8 ["imageAssetId"]
       33 GETTABLEKS                       R6 R1 K22 ["Boolean"]
       35 SETTABLEKS                       R6 R5 K9 ["texture"]
       37 GETTABLEKS                       R6 R1 K17 ["constrain"]
       39 GETTABLEKS                       R7 R1 K18 ["Integer"]
       41 DUPTABLE                         R8 K26 [{["maximum"] = 500000, ["minimum"] = 40000}]
       42 CALL                             R6 2 1
       43 SETTABLEKS                       R6 R5 K10 ["faceCount"]
       45 GETTABLEKS                       R6 R1 K22 ["Boolean"]
       47 SETTABLEKS                       R6 R5 K11 ["enablePbr"]
       49 SETTABLEKS                       R2 R5 K12 ["generateType"]
       51 SETTABLEKS                       R3 R5 K13 ["polygonType"]
       53 CALL                             R4 1 -1
       54 RETURN                           R4 -1
