MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K3 [{"FormLocalization", "StudioFormProvider", "createSettingsPageClient"}]
        2 GETIMPORT                        R1 K5 [require]
        4 GETIMPORT                        R2 K7 [script]
        6 GETTABLEKS                       R2 R2 K8 ["localization"]
        8 GETTABLEKS                       R2 R2 K0 ["FormLocalization"]
       10 CALL                             R1 1 1
       11 SETTABLEKS                       R1 R0 K0 ["FormLocalization"]
       13 GETIMPORT                        R1 K5 [require]
       15 GETIMPORT                        R2 K7 [script]
       17 GETTABLEKS                       R2 R2 K9 ["components"]
       19 GETTABLEKS                       R2 R2 K1 ["StudioFormProvider"]
       21 CALL                             R1 1 1
       22 SETTABLEKS                       R1 R0 K1 ["StudioFormProvider"]
       24 GETIMPORT                        R1 K5 [require]
       26 GETIMPORT                        R2 K7 [script]
       28 GETTABLEKS                       R2 R2 K10 ["network"]
       30 GETTABLEKS                       R2 R2 K2 ["createSettingsPageClient"]
       32 CALL                             R1 1 1
       33 SETTABLEKS                       R1 R0 K2 ["createSettingsPageClient"]
       35 RETURN                           R0 1
