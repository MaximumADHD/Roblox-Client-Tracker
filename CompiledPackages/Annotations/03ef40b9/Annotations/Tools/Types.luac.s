MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Tools"]
       11 GETTABLEKS                       R2 R2 K7 ["Comment"]
       13 GETTABLEKS                       R2 R2 K8 ["Types"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Tools"]
       20 GETTABLEKS                       R3 R3 K9 ["Selection"]
       22 GETTABLEKS                       R3 R3 K8 ["Types"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Tools"]
       29 GETTABLEKS                       R4 R4 K10 ["Draw"]
       31 GETTABLEKS                       R4 R4 K8 ["Types"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K11 ["Viewport"]
       38 GETTABLEKS                       R5 R5 K8 ["Types"]
       40 CALL                             R4 1 1
       41 NEWTABLE                         R5 0 0
       43 RETURN                           R5 1
