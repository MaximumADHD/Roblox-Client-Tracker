MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./TagValue"]
       10 CALL                             R2 1 1
       11 GETTABLEKS                       R3 R1 K5 ["object"]
       13 NEWTABLE                         R4 0 0
       15 DUPTABLE                         R5 K7 [{"valueList"}]
       16 GETTABLEKS                       R6 R1 K8 ["arrayOf"]
       18 MOVE                             R7 R2
       19 CALL                             R6 1 1
       20 SETTABLEKS                       R6 R5 K6 ["valueList"]
       22 CALL                             R3 2 -1
       23 RETURN                           R3 -1
