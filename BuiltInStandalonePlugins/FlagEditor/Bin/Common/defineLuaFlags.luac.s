MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["SafeFlags"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Flags"]
       20 GETTABLEKS                       R3 R3 K10 ["getFFlagEnableFlagEditorLuaUI"]
       22 CALL                             R2 1 1
       23 DUPTABLE                         R3 K12 [{"getFFlagDebugStudioAllowFlagEditor", "getFFlagEnableFlagEditorLuaUI"}]
       24 GETTABLEKS                       R4 R1 K13 ["createGetFFlag"]
       26 LOADK                            R5 K14 ["DebugStudioAllowFlagEditor"]
       27 CALL                             R4 1 1
       28 SETTABLEKS                       R4 R3 K11 ["getFFlagDebugStudioAllowFlagEditor"]
       30 SETTABLEKS                       R2 R3 K10 ["getFFlagEnableFlagEditorLuaUI"]
       32 RETURN                           R3 1
