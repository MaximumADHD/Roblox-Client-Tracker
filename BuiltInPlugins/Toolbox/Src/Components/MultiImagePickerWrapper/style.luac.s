MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Style"]
       16 GETTABLEKS                       R2 R2 K9 ["StyleKey"]
       18 DUPTABLE                         R3 K12 [{"FontStyle", "ImageTypes"}]
       19 DUPTABLE                         R4 K14 [{"SemiBold"}]
       20 DUPTABLE                         R5 K19 [{["Font"], ["TextSize"] = 22, ["TextColor"]}]
       21 GETIMPORT                        R6 K22 [Enum.Font.SourceSansSemibold]
       23 SETTABLEKS                       R6 R5 K15 ["Font"]
       25 GETTABLEKS                       R6 R2 K23 ["MainText"]
       27 SETTABLEKS                       R6 R5 K18 ["TextColor"]
       29 SETTABLEKS                       R5 R4 K13 ["SemiBold"]
       31 SETTABLEKS                       R4 R3 K10 ["FontStyle"]
       33 NEWTABLE                         R4 0 3
       35 LOADK                            R5 K24 ["jpg"]
       36 LOADK                            R6 K25 ["jpeg"]
       37 LOADK                            R7 K26 ["png"]
       38 SETLIST                          R4 R5 3 [1]
       40 SETTABLEKS                       R4 R3 K11 ["ImageTypes"]
       42 RETURN                           R3 1
