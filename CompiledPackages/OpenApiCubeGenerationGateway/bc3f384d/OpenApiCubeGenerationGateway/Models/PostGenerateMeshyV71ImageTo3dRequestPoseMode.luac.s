MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K6 [table.freeze]
        9 NEWTABLE                         R3 4 0
       11 LOADK                            R4 K7 [""]
       12 SETTABLEKS                       R4 R3 K7 [""]
       14 LOADK                            R4 K8 ["a-pose"]
       15 SETTABLEKS                       R4 R3 K8 ["a-pose"]
       17 LOADK                            R4 K9 ["t-pose"]
       18 SETTABLEKS                       R4 R3 K9 ["t-pose"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R1 K10 ["enumOf"]
       23 MOVE                             R4 R2
       24 MOVE                             R5 R2
       25 CALL                             R3 2 -1
       26 RETURN                           R3 -1
