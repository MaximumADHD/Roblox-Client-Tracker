MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["pointer"]
        7 CALL                             R0 1 1
        8 GETIMPORT                        R1 K1 [require]
       10 GETIMPORT                        R2 K3 [script]
       12 GETTABLEKS                       R2 R2 K5 ["keyboard"]
       14 CALL                             R1 1 1
       15 GETIMPORT                        R2 K1 [require]
       17 GETIMPORT                        R3 K3 [script]
       19 GETTABLEKS                       R3 R3 K6 ["types"]
       21 CALL                             R2 1 1
       22 DUPTABLE                         R3 K15 [{"hoverElement", "moveMouse", "mouseUpAt", "dragElementBy", "scrollWheel", "pressKey", "releaseKey", "hitKey"}]
       23 GETTABLEKS                       R4 R0 K7 ["hoverElement"]
       25 SETTABLEKS                       R4 R3 K7 ["hoverElement"]
       27 GETTABLEKS                       R4 R0 K8 ["moveMouse"]
       29 SETTABLEKS                       R4 R3 K8 ["moveMouse"]
       31 GETTABLEKS                       R4 R0 K9 ["mouseUpAt"]
       33 SETTABLEKS                       R4 R3 K9 ["mouseUpAt"]
       35 GETTABLEKS                       R4 R0 K10 ["dragElementBy"]
       37 SETTABLEKS                       R4 R3 K10 ["dragElementBy"]
       39 GETTABLEKS                       R4 R0 K11 ["scrollWheel"]
       41 SETTABLEKS                       R4 R3 K11 ["scrollWheel"]
       43 GETTABLEKS                       R4 R1 K12 ["pressKey"]
       45 SETTABLEKS                       R4 R3 K12 ["pressKey"]
       47 GETTABLEKS                       R4 R1 K13 ["releaseKey"]
       49 SETTABLEKS                       R4 R3 K13 ["releaseKey"]
       51 GETTABLEKS                       R4 R1 K14 ["hitKey"]
       53 SETTABLEKS                       R4 R3 K14 ["hitKey"]
       55 RETURN                           R3 1
