MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K6 [table.freeze]
        9 NEWTABLE                         R3 16 0
       11 LOADK                            R4 K7 ["1:1"]
       12 SETTABLEKS                       R4 R3 K7 ["1:1"]
       14 LOADK                            R4 K8 ["2:3"]
       15 SETTABLEKS                       R4 R3 K8 ["2:3"]
       17 LOADK                            R4 K9 ["3:2"]
       18 SETTABLEKS                       R4 R3 K9 ["3:2"]
       20 LOADK                            R4 K10 ["3:4"]
       21 SETTABLEKS                       R4 R3 K10 ["3:4"]
       23 LOADK                            R4 K11 ["4:3"]
       24 SETTABLEKS                       R4 R3 K11 ["4:3"]
       26 LOADK                            R4 K12 ["4:5"]
       27 SETTABLEKS                       R4 R3 K12 ["4:5"]
       29 LOADK                            R4 K13 ["5:4"]
       30 SETTABLEKS                       R4 R3 K13 ["5:4"]
       32 LOADK                            R4 K14 ["9:16"]
       33 SETTABLEKS                       R4 R3 K14 ["9:16"]
       35 LOADK                            R4 K15 ["16:9"]
       36 SETTABLEKS                       R4 R3 K15 ["16:9"]
       38 LOADK                            R4 K16 ["21:9"]
       39 SETTABLEKS                       R4 R3 K16 ["21:9"]
       41 CALL                             R2 1 1
       42 GETTABLEKS                       R3 R1 K17 ["enumOf"]
       44 MOVE                             R4 R2
       45 MOVE                             R5 R2
       46 CALL                             R3 2 -1
       47 RETURN                           R3 -1
