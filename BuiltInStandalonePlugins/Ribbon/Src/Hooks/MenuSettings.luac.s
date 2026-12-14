MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["ContextServices"]
       16 GETTABLEKS                       R2 R2 K9 ["ContextItem"]
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R0 K6 ["Packages"]
       22 GETTABLEKS                       R4 R4 K10 ["ReactRoblox"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K11 ["Src"]
       29 GETTABLEKS                       R5 R5 K12 ["Types"]
       31 CALL                             R4 1 1
       32 DUPTABLE                         R5 K16 [{"menus", "tooltipMenus", "MenuContext"}]
       33 NEWTABLE                         R6 0 0
       35 SETTABLEKS                       R6 R5 K13 ["menus"]
       37 NEWTABLE                         R6 0 0
       39 SETTABLEKS                       R6 R5 K14 ["tooltipMenus"]
       41 LOADK                            R8 K17 ["Menu"]
       42 NAMECALL                         R6 R2 K18 ["createSimple"]
       44 CALL                             R6 2 1
       45 SETTABLEKS                       R6 R5 K15 ["MenuContext"]
       47 RETURN                           R5 1
