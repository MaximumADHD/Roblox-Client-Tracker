PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["unmount"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R2 K1 [require]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K2 ["Packages"]
        5 GETTABLEKS                       R3 R3 K3 ["React"]
        7 CALL                             R2 1 1
        8 GETIMPORT                        R3 K1 [require]
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K2 ["Packages"]
       13 GETTABLEKS                       R4 R4 K4 ["ReactRoblox"]
       15 CALL                             R3 1 1
       16 GETIMPORT                        R4 K1 [require]
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R5 R5 K5 ["Src"]
       21 GETTABLEKS                       R5 R5 K6 ["MainPlugin"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R2 K7 ["createElement"]
       26 MOVE                             R6 R4
       27 DUPTABLE                         R7 K10 [{"Plugin", "PluginLoaderContext"}]
       28 SETTABLEKS                       R0 R7 K8 ["Plugin"]
       30 SETTABLEKS                       R1 R7 K9 ["PluginLoaderContext"]
       32 CALL                             R5 2 1
       33 GETTABLEKS                       R6 R1 K11 ["mainDockWidget"]
       35 FASTCALL2K                       ASSERT R6 K12 ; [+5]
       37 MOVE                             R8 R6
       38 LOADK                            R9 K12 ["PluginLoader did not create a dock widget"]
       39 GETIMPORT                        R7 K14 [assert]
       41 CALL                             R7 2 0
       42 GETTABLEKS                       R7 R3 K15 ["createRoot"]
       44 MOVE                             R8 R6
       45 CALL                             R7 1 1
       46 MOVE                             R10 R5
       47 NAMECALL                         R8 R7 K16 ["render"]
       49 CALL                             R8 2 0
       50 GETTABLEKS                       R8 R0 K17 ["Unloading"]
       52 NEWCLOSURE                       R10 P0
       53 CAPTURE                          VAL R7
       54 NAMECALL                         R8 R8 K18 ["Connect"]
       56 CALL                             R8 2 0
       57 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_1]
        8 CAPTURE                          VAL R0
        9 RETURN                           R1 1
