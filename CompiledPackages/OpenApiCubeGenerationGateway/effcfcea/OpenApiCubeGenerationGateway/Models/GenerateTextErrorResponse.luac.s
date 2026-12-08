MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 DUPTABLE                         R3 K9 [{"responseId", "message", "details", "developerMessage"}]
       10 GETTABLEKS                       R4 R1 K10 ["String"]
       12 SETTABLEKS                       R4 R3 K5 ["responseId"]
       14 GETTABLEKS                       R4 R1 K10 ["String"]
       16 SETTABLEKS                       R4 R3 K6 ["message"]
       18 GETTABLEKS                       R4 R1 K10 ["String"]
       20 SETTABLEKS                       R4 R3 K7 ["details"]
       22 GETTABLEKS                       R4 R1 K10 ["String"]
       24 SETTABLEKS                       R4 R3 K8 ["developerMessage"]
       26 CALL                             R2 1 -1
       27 RETURN                           R2 -1
