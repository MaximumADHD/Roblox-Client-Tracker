MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K2 [table.freeze]
        3 NEWTABLE                         R1 4 0
        5 GETIMPORT                        R2 K6 [Enum.Material.CorrodedMetal]
        7 LOADB                            R3 1
        8 SETTABLE                         R3 R1 R2
        9 GETIMPORT                        R2 K8 [Enum.Material.DiamondPlate]
       11 LOADB                            R3 1
       12 SETTABLE                         R3 R1 R2
       13 GETIMPORT                        R2 K10 [Enum.Material.Foil]
       15 LOADB                            R3 1
       16 SETTABLE                         R3 R1 R2
       17 GETIMPORT                        R2 K12 [Enum.Material.Metal]
       19 LOADB                            R3 1
       20 SETTABLE                         R3 R1 R2
       21 CALL                             R0 1 1
       22 GETIMPORT                        R1 K15 [Color3.new]
       24 LOADN                            R2 1
       25 LOADN                            R3 1
       26 LOADN                            R4 1
       27 CALL                             R1 3 1
       28 GETIMPORT                        R2 K2 [table.freeze]
       30 DUPTABLE                         R3 K18 [{"BASE_MATERIALS_WITH_METALNESS", "DEFAULT_COLOR"}]
       31 SETTABLEKS                       R0 R3 K16 ["BASE_MATERIALS_WITH_METALNESS"]
       33 SETTABLEKS                       R1 R3 K17 ["DEFAULT_COLOR"]
       35 CALL                             R2 1 -1
       36 RETURN                           R2 -1
