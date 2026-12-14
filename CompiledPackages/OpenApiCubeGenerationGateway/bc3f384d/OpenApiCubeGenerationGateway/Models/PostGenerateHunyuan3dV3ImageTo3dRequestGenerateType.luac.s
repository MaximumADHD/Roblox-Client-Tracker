MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K6 [table.freeze]
        9 DUPTABLE                         R3 K10 [{["Normal"] = "Normal", ["LowPoly"] = "LowPoly", ["Geometry"] = "Geometry"}]
       10 CALL                             R2 1 1
       11 GETTABLEKS                       R3 R1 K11 ["enumOf"]
       13 MOVE                             R4 R2
       14 MOVE                             R5 R2
       15 CALL                             R3 2 -1
       16 RETURN                           R3 -1
