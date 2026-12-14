PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createElement"]
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K2 ["View"]
       10 DUPTABLE                         R4 K6 [{["LayoutOrder"], ["tag"] = "row auto-xy align-x-left align-y-center gap-xsmall padding-left-small"}]
       11 GETTABLEKS                       R5 R0 K3 ["LayoutOrder"]
       13 SETTABLEKS                       R5 R4 K3 ["LayoutOrder"]
       15 DUPTABLE                         R5 K9 [{"Icon", "Label"}]
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K1 ["createElement"]
       19 GETUPVAL                         R7 3
       20 DUPTABLE                         R8 K11 [{["LayoutOrder"] = 1}]
       21 CALL                             R6 2 1
       22 SETTABLEKS                       R6 R5 K7 ["Icon"]
       24 GETUPVAL                         R6 1
       25 GETTABLEKS                       R6 R6 K1 ["createElement"]
       27 GETUPVAL                         R7 2
       28 GETTABLEKS                       R7 R7 K12 ["Text"]
       30 DUPTABLE                         R8 K17 [{["LayoutOrder"] = 2, ["Text"], ["tag"] = "auto-xy text-body-small", ["testId"] = "--asset-manager-MainBranchLabel"}]
       31 LOADK                            R11 K18 ["PlaceBranches"]
       32 LOADK                            R12 K19 ["Main"]
       33 NAMECALL                         R9 R1 K20 ["getText"]
       35 CALL                             R9 3 1
       36 SETTABLEKS                       R9 R8 K12 ["Text"]
       38 CALL                             R6 2 1
       39 SETTABLEKS                       R6 R5 K8 ["Label"]
       41 CALL                             R2 3 -1
       42 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K10 ["ContextServices"]
       30 GETTABLEKS                       R5 R4 K11 ["Localization"]
       32 GETIMPORT                        R6 K5 [require]
       34 GETIMPORT                        R7 K1 [script]
       36 GETTABLEKS                       R7 R7 K12 ["Parent"]
       38 GETTABLEKS                       R7 R7 K13 ["BranchIcon"]
       40 CALL                             R6 1 1
       41 DUPCLOSURE                       R7 K14 [PROTO_0]
       42 CAPTURE                          VAL R5
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R6
       46 RETURN                           R7 1
