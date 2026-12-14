MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Client"]
        7 GETTABLEKS                       R1 R1 K5 ["TeamTestSessionsClient"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K6 ["TeamTestSessionsTypes"]
       16 CALL                             R1 1 1
       17 DUPTABLE                         R2 K7 [{"TeamTestSessionsClient"}]
       18 SETTABLEKS                       R0 R2 K5 ["TeamTestSessionsClient"]
       20 RETURN                           R2 1
