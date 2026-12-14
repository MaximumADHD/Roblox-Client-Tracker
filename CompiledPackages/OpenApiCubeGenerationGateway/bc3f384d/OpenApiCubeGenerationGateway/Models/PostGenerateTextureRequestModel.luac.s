MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K6 [table.freeze]
        9 NEWTABLE                         R3 2 0
       11 LOADK                            R4 K7 ["rbx-texture-1"]
       12 SETTABLEKS                       R4 R3 K7 ["rbx-texture-1"]
       14 LOADK                            R4 K8 ["rbx-texture-2"]
       15 SETTABLEKS                       R4 R3 K8 ["rbx-texture-2"]
       17 CALL                             R2 1 1
       18 GETTABLEKS                       R3 R1 K9 ["enumOf"]
       20 MOVE                             R4 R2
       21 MOVE                             R5 R2
       22 CALL                             R3 2 -1
       23 RETURN                           R3 -1
