MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./LabelSet"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./SafetyEvent"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R1 K6 ["object"]
       17 DUPTABLE                         R5 K8 [{"labelSet"}]
       18 SETTABLEKS                       R2 R5 K7 ["labelSet"]
       20 DUPTABLE                         R6 K10 [{"safetyEvent"}]
       21 SETTABLEKS                       R3 R6 K9 ["safetyEvent"]
       23 CALL                             R4 2 -1
       24 RETURN                           R4 -1
