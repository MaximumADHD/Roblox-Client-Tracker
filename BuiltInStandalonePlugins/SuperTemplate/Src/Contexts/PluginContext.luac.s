MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["createContext"]
       16 LOADNIL                          R3
       17 CALL                             R2 1 1
       18 DUPTABLE                         R3 K11 [{"Context", "Provider"}]
       19 SETTABLEKS                       R2 R3 K9 ["Context"]
       21 GETTABLEKS                       R4 R2 K10 ["Provider"]
       23 SETTABLEKS                       R4 R3 K10 ["Provider"]
       25 RETURN                           R3 1
