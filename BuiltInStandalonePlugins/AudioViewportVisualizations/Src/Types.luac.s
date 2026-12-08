MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AudioViewportVisualizations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 DUPTABLE                         R2 K11 [{["Playing"] = "Playing", ["Stopped"] = "Stopped", ["Unknown"] = "Unknown"}]
       15 NEWTABLE                         R3 0 2
       17 LOADK                            R4 K12 ["AudioEmitter"]
       18 LOADK                            R5 K13 ["Sound"]
       19 SETLIST                          R3 R4 2 [1]
       21 DUPTABLE                         R4 K16 [{"SupportedTypes", "PlayingState"}]
       22 SETTABLEKS                       R3 R4 K14 ["SupportedTypes"]
       24 SETTABLEKS                       R2 R4 K15 ["PlayingState"]
       26 RETURN                           R4 1
