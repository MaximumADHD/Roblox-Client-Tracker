MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K6 [table.freeze]
        9 NEWTABLE                         R3 16 0
       11 LOADK                            R4 K7 ["gemini"]
       12 SETTABLEKS                       R4 R3 K7 ["gemini"]
       14 LOADK                            R4 K8 ["qwen"]
       15 SETTABLEKS                       R4 R3 K8 ["qwen"]
       17 LOADK                            R4 K9 ["cube-mesh-image"]
       18 SETTABLEKS                       R4 R3 K9 ["cube-mesh-image"]
       20 LOADK                            R4 K10 ["cube-layout-image"]
       21 SETTABLEKS                       R4 R3 K10 ["cube-layout-image"]
       23 LOADK                            R4 K11 ["cube-layout-gen-topdown-from-text"]
       24 SETTABLEKS                       R4 R3 K11 ["cube-layout-gen-topdown-from-text"]
       26 LOADK                            R4 K12 ["cube-layout-gen-topdown-from-topdown"]
       27 SETTABLEKS                       R4 R3 K12 ["cube-layout-gen-topdown-from-topdown"]
       29 LOADK                            R4 K13 ["cube-layout-gen-isometric-from-text-topdown"]
       30 SETTABLEKS                       R4 R3 K13 ["cube-layout-gen-isometric-from-text-topdown"]
       32 LOADK                            R4 K14 ["cube-layout-gen-isometric-from-isometric-topdown"]
       33 SETTABLEKS                       R4 R3 K14 ["cube-layout-gen-isometric-from-isometric-topdown"]
       35 LOADK                            R4 K15 ["build-asset-image"]
       36 SETTABLEKS                       R4 R3 K15 ["build-asset-image"]
       38 LOADK                            R4 K16 ["build-asset-spritesheet"]
       39 SETTABLEKS                       R4 R3 K16 ["build-asset-spritesheet"]
       41 LOADK                            R4 K17 ["avatar-background-image"]
       42 SETTABLEKS                       R4 R3 K17 ["avatar-background-image"]
       44 CALL                             R2 1 1
       45 GETTABLEKS                       R3 R1 K18 ["enumOf"]
       47 MOVE                             R4 R2
       48 MOVE                             R5 R2
       49 CALL                             R3 2 -1
       50 RETURN                           R3 -1
