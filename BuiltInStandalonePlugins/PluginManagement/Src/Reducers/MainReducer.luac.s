MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["PluginManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Rodux"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Flags"]
       20 GETTABLEKS                       R3 R3 K10 ["getFFlagVirtualFileSystem"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Reducers"]
       29 GETTABLEKS                       R4 R4 K12 ["PluginPermissions"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K11 ["Reducers"]
       38 GETTABLEKS                       R5 R5 K13 ["Management"]
       40 CALL                             R4 1 1
       41 DUPTABLE                         R5 K14 [{"PluginPermissions", "Management"}]
       42 SETTABLEKS                       R3 R5 K12 ["PluginPermissions"]
       44 SETTABLEKS                       R4 R5 K13 ["Management"]
       46 MOVE                             R6 R2
       47 CALL                             R6 0 1
       48 JUMPIFNOT                        R6 ; [+11]
       49 GETIMPORT                        R6 K5 [require]
       51 GETTABLEKS                       R7 R0 K8 ["Src"]
       53 GETTABLEKS                       R7 R7 K11 ["Reducers"]
       55 GETTABLEKS                       R7 R7 K15 ["FileAccessGrants"]
       57 CALL                             R6 1 1
       58 SETTABLEKS                       R6 R5 K15 ["FileAccessGrants"]
       60 GETTABLEKS                       R6 R1 K16 ["combineReducers"]
       62 MOVE                             R7 R5
       63 CALL                             R6 1 1
       64 RETURN                           R6 1
