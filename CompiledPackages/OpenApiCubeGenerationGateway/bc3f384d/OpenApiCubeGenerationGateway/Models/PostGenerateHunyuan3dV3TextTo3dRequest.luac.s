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
       17 DUPTABLE                         R5 K13 [{"texture", "faceCount", "enablePbr", "generateType", "polygonType", "adminOptions"}]
       18 GETTABLEKS                       R6 R1 K14 ["Boolean"]
       20 SETTABLEKS                       R6 R5 K7 ["texture"]
       22 GETTABLEKS                       R6 R1 K15 ["constrain"]
       24 GETTABLEKS                       R7 R1 K16 ["Integer"]
       26 DUPTABLE                         R8 K21 [{["maximum"] = 500000, ["minimum"] = 40000}]
       27 CALL                             R6 2 1
       28 SETTABLEKS                       R6 R5 K8 ["faceCount"]
       30 GETTABLEKS                       R6 R1 K14 ["Boolean"]
       32 SETTABLEKS                       R6 R5 K9 ["enablePbr"]
       34 SETTABLEKS                       R2 R5 K10 ["generateType"]
       36 SETTABLEKS                       R3 R5 K11 ["polygonType"]
       38 GETTABLEKS                       R6 R1 K22 ["dictOf"]
       40 GETTABLEKS                       R7 R1 K23 ["String"]
       42 CALL                             R6 1 1
       43 SETTABLEKS                       R6 R5 K12 ["adminOptions"]
       45 DUPTABLE                         R6 K25 [{"textPrompt"}]
       46 GETTABLEKS                       R7 R1 K15 ["constrain"]
       48 GETTABLEKS                       R8 R1 K23 ["String"]
       50 DUPTABLE                         R9 K30 [{["maxLength"] = 1024, ["minLength"] = 1}]
       51 CALL                             R7 2 1
       52 SETTABLEKS                       R7 R6 K24 ["textPrompt"]
       54 CALL                             R4 2 -1
       55 RETURN                           R4 -1
