MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K1 [{"data"}]
        2 DUPTABLE                         R1 K4 [{"labels", "layoutWire"}]
        3 GETIMPORT                        R2 K6 [require]
        5 GETIMPORT                        R3 K8 [script]
        7 GETTABLEKS                       R3 R3 K0 ["data"]
        9 GETTABLEKS                       R3 R3 K2 ["labels"]
       11 CALL                             R2 1 1
       12 SETTABLEKS                       R2 R1 K2 ["labels"]
       14 GETIMPORT                        R2 K6 [require]
       16 GETIMPORT                        R3 K8 [script]
       18 GETTABLEKS                       R3 R3 K0 ["data"]
       20 GETTABLEKS                       R3 R3 K3 ["layoutWire"]
       22 CALL                             R2 1 1
       23 SETTABLEKS                       R2 R1 K3 ["layoutWire"]
       25 SETTABLEKS                       R1 R0 K0 ["data"]
       27 RETURN                           R0 1
