MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K2 [{"Hooks", "Components"}]
        2 DUPTABLE                         R1 K4 [{"useSaveNote"}]
        3 GETIMPORT                        R2 K6 [require]
        5 GETIMPORT                        R3 K8 [script]
        7 GETTABLEKS                       R3 R3 K9 ["Adapters"]
        9 GETTABLEKS                       R3 R3 K10 ["Studio"]
       11 GETTABLEKS                       R3 R3 K3 ["useSaveNote"]
       13 CALL                             R2 1 1
       14 SETTABLEKS                       R2 R1 K3 ["useSaveNote"]
       16 SETTABLEKS                       R1 R0 K0 ["Hooks"]
       18 DUPTABLE                         R1 K12 [{"AnnotationsApp"}]
       19 GETIMPORT                        R2 K6 [require]
       21 GETIMPORT                        R3 K8 [script]
       23 GETTABLEKS                       R3 R3 K13 ["App"]
       25 GETTABLEKS                       R3 R3 K11 ["AnnotationsApp"]
       27 CALL                             R2 1 1
       28 SETTABLEKS                       R2 R1 K11 ["AnnotationsApp"]
       30 SETTABLEKS                       R1 R0 K1 ["Components"]
       32 RETURN                           R0 1
