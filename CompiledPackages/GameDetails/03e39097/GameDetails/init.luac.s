MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K1 [{"data"}]
        2 DUPTABLE                         R1 K3 [{"labels"}]
        3 GETIMPORT                        R2 K5 [require]
        5 GETIMPORT                        R3 K7 [script]
        7 GETTABLEKS                       R3 R3 K8 ["luau"]
        9 GETTABLEKS                       R3 R3 K0 ["data"]
       11 GETTABLEKS                       R3 R3 K2 ["labels"]
       13 CALL                             R2 1 1
       14 SETTABLEKS                       R2 R1 K2 ["labels"]
       16 SETTABLEKS                       R1 R0 K0 ["data"]
       18 RETURN                           R0 1
