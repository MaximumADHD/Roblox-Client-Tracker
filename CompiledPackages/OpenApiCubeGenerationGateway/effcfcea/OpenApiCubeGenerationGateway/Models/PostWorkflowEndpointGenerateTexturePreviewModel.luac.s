MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K6 [table.freeze]
        9 NEWTABLE                         R3 1 0
       11 LOADK                            R4 K7 ["rbx-texture-2"]
       12 SETTABLEKS                       R4 R3 K7 ["rbx-texture-2"]
       14 CALL                             R2 1 1
       15 GETTABLEKS                       R3 R1 K8 ["enumOf"]
       17 MOVE                             R4 R2
       18 MOVE                             R5 R2
       19 CALL                             R3 2 -1
       20 RETURN                           R3 -1
