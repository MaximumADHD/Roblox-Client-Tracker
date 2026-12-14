PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Contexts"]
        6 GETTABLEKS                       R2 R2 K2 ["Localization"]
        8 GETTABLEKS                       R2 R2 K3 ["Context"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K4 ["createNextOrder"]
       14 CALL                             R2 0 1
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K5 ["createElement"]
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K6 ["View"]
       21 DUPTABLE                         R5 K10 [{["tag"] = "col gap-xlarge size-full-0 auto-y padding-top-medium", ["LayoutOrder"]}]
       22 GETTABLEKS                       R6 R0 K9 ["LayoutOrder"]
       24 SETTABLEKS                       R6 R5 K9 ["LayoutOrder"]
       26 DUPTABLE                         R6 K13 [{"Message", "TryAgain"}]
       27 GETUPVAL                         R7 0
       28 GETTABLEKS                       R7 R7 K5 ["createElement"]
       30 GETUPVAL                         R8 3
       31 GETTABLEKS                       R8 R8 K14 ["Text"]
       33 DUPTABLE                         R9 K18 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default", ["LayoutOrder"], ["testId"] = "MeshGenErrorMessage"}]
       34 GETTABLEKS                       R10 R0 K19 ["errorMessage"]
       36 SETTABLEKS                       R10 R9 K14 ["Text"]
       38 MOVE                             R10 R2
       39 CALL                             R10 0 1
       40 SETTABLEKS                       R10 R9 K9 ["LayoutOrder"]
       42 CALL                             R7 2 1
       43 SETTABLEKS                       R7 R6 K11 ["Message"]
       45 GETUPVAL                         R7 0
       46 GETTABLEKS                       R7 R7 K5 ["createElement"]
       48 GETUPVAL                         R8 3
       49 GETTABLEKS                       R8 R8 K20 ["Button"]
       51 DUPTABLE                         R9 K26 [{["text"], ["onActivated"], ["size"], ["variant"], ["LayoutOrder"], ["testId"] = "MeshGenTryAgain"}]
       52 LOADK                            R12 K27 ["Common"]
       53 LOADK                            R13 K12 ["TryAgain"]
       54 NAMECALL                         R10 R1 K28 ["getText"]
       56 CALL                             R10 3 1
       57 SETTABLEKS                       R10 R9 K21 ["text"]
       59 GETTABLEKS                       R10 R0 K29 ["onRetry"]
       61 SETTABLEKS                       R10 R9 K22 ["onActivated"]
       63 GETUPVAL                         R10 3
       64 GETTABLEKS                       R10 R10 K30 ["Enums"]
       66 GETTABLEKS                       R10 R10 K31 ["InputSize"]
       68 GETTABLEKS                       R10 R10 K32 ["Small"]
       70 SETTABLEKS                       R10 R9 K23 ["size"]
       72 GETUPVAL                         R10 3
       73 GETTABLEKS                       R10 R10 K30 ["Enums"]
       75 GETTABLEKS                       R10 R10 K33 ["ButtonVariant"]
       77 GETTABLEKS                       R10 R10 K34 ["Standard"]
       79 SETTABLEKS                       R10 R9 K24 ["variant"]
       81 MOVE                             R10 R2
       82 CALL                             R10 0 1
       83 SETTABLEKS                       R10 R9 K9 ["LayoutOrder"]
       85 CALL                             R7 2 1
       86 SETTABLEKS                       R7 R6 K12 ["TryAgain"]
       88 CALL                             R3 3 -1
       89 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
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
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 DUPCLOSURE                       R5 K11 [PROTO_0]
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R4
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R1
       40 GETTABLEKS                       R6 R2 K12 ["memo"]
       42 MOVE                             R7 R5
       43 CALL                             R6 1 -1
       44 RETURN                           R6 -1
