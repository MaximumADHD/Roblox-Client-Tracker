MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["SmoothVoxelsUpgrade"]
        7 CALL                             R0 1 1
        8 DUPTABLE                         R1 K8 [{"TerrainFormat", "SmoothVoxelsUpgrade", "EditorSwitch", "Flags"}]
        9 GETIMPORT                        R2 K1 [require]
       11 GETIMPORT                        R3 K3 [script]
       13 GETTABLEKS                       R3 R3 K5 ["TerrainFormat"]
       15 CALL                             R2 1 1
       16 SETTABLEKS                       R2 R1 K5 ["TerrainFormat"]
       18 SETTABLEKS                       R0 R1 K4 ["SmoothVoxelsUpgrade"]
       20 GETIMPORT                        R2 K1 [require]
       22 GETIMPORT                        R3 K3 [script]
       24 GETTABLEKS                       R3 R3 K6 ["EditorSwitch"]
       26 CALL                             R2 1 1
       27 SETTABLEKS                       R2 R1 K6 ["EditorSwitch"]
       29 DUPTABLE                         R2 K10 [{"getFFlagTerrainMigrationEditorSwitch"}]
       30 GETIMPORT                        R3 K1 [require]
       32 GETIMPORT                        R4 K3 [script]
       34 GETTABLEKS                       R4 R4 K7 ["Flags"]
       36 GETTABLEKS                       R4 R4 K9 ["getFFlagTerrainMigrationEditorSwitch"]
       38 CALL                             R3 1 1
       39 SETTABLEKS                       R3 R2 K9 ["getFFlagTerrainMigrationEditorSwitch"]
       41 SETTABLEKS                       R2 R1 K7 ["Flags"]
       43 RETURN                           R1 1
