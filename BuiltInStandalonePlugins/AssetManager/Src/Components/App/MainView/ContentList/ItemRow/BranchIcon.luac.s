PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Icon"]
        6 DUPTABLE                         R3 K8 [{["name"], ["variant"], ["size"], ["testId"] = "--asset-manager-BranchIcon", ["LayoutOrder"]}]
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K9 ["Enums"]
       10 GETTABLEKS                       R4 R4 K10 ["IconName"]
       12 GETTABLEKS                       R4 R4 K11 ["TwoArrowsBranchRight"]
       14 SETTABLEKS                       R4 R3 K2 ["name"]
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K9 ["Enums"]
       19 GETTABLEKS                       R4 R4 K12 ["IconVariant"]
       21 GETTABLEKS                       R4 R4 K13 ["Regular"]
       23 SETTABLEKS                       R4 R3 K3 ["variant"]
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K9 ["Enums"]
       28 GETTABLEKS                       R4 R4 K14 ["IconSize"]
       30 GETTABLEKS                       R4 R4 K15 ["Small"]
       32 SETTABLEKS                       R4 R3 K4 ["size"]
       34 GETTABLEKS                       R4 R0 K7 ["LayoutOrder"]
       36 SETTABLEKS                       R4 R3 K7 ["LayoutOrder"]
       38 CALL                             R1 2 -1
       39 RETURN                           R1 -1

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
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 DUPCLOSURE                       R3 K9 [PROTO_0]
       22 CAPTURE                          VAL R2
       23 CAPTURE                          VAL R1
       24 RETURN                           R3 1
