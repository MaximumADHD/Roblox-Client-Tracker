MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 NEWTABLE                         R3 0 0
       11 DUPTABLE                         R4 K8 [{"x", "y", "z"}]
       12 GETTABLEKS                       R5 R1 K9 ["Number"]
       14 SETTABLEKS                       R5 R4 K5 ["x"]
       16 GETTABLEKS                       R5 R1 K9 ["Number"]
       18 SETTABLEKS                       R5 R4 K6 ["y"]
       20 GETTABLEKS                       R5 R1 K9 ["Number"]
       22 SETTABLEKS                       R5 R4 K7 ["z"]
       24 CALL                             R2 2 -1
       25 RETURN                           R2 -1
