PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useContext"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Context"]
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K2 ["createElement"]
       10 GETUPVAL                         R2 2
       11 DUPTABLE                         R3 K7 [{["tag"] = "auto-xy padding-medium radius-medium bg-surface-100", ["testId"] = "--theme-example"}]
       12 DUPTABLE                         R4 K9 [{"Label"}]
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K2 ["createElement"]
       16 GETUPVAL                         R6 3
       17 DUPTABLE                         R7 K13 [{["Text"], ["tag"] = "auto-xy content-emphasis", ["testId"] = "--theme-example-label"}]
       18 LOADK                            R8 K14 ["Studio theme: %*"]
       19 MOVE                             R10 R0
       20 NAMECALL                         R8 R8 K15 ["format"]
       22 CALL                             R8 2 1
       23 SETTABLEKS                       R8 R7 K10 ["Text"]
       25 CALL                             R5 2 1
       26 SETTABLEKS                       R5 R4 K8 ["Label"]
       28 CALL                             R1 3 -1
       29 RETURN                           R1 -1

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
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K10 ["View"]
       30 GETTABLEKS                       R5 R2 K11 ["Text"]
       32 GETTABLEKS                       R6 R3 K12 ["Contexts"]
       34 GETTABLEKS                       R6 R6 K13 ["ThemeContext"]
       36 DUPCLOSURE                       R7 K14 [PROTO_0]
       37 CAPTURE                          VAL R1
       38 CAPTURE                          VAL R6
       39 CAPTURE                          VAL R4
       40 CAPTURE                          VAL R5
       41 RETURN                           R7 1
