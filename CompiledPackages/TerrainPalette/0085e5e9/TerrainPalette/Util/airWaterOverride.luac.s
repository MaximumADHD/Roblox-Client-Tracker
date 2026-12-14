PROTO_0:
        0 JUMPIFNOTEQKN                    R1 K0 [1] ; [+6]
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 JUMPIFNOT                        R2 ; [+2]
        5 LOADNIL                          R2
        6 RETURN                           R2 1
        7 GETIMPORT                        R2 K4 [Enum.Material.Air]
        9 JUMPIFNOTEQ                      R0 R2 ; [+3]
       11 GETUPVAL                         R2 1
       12 RETURN                           R2 1
       13 GETIMPORT                        R2 K6 [Enum.Material.Water]
       15 JUMPIFNOTEQ                      R0 R2 ; [+3]
       17 GETUPVAL                         R2 2
       18 RETURN                           R2 1
       19 LOADNIL                          R2
       20 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Flags"]
       11 GETTABLEKS                       R2 R2 K7 ["getFFlagTerrainPaletteSolidMaterialSlot1"]
       13 CALL                             R1 1 1
       14 DUPTABLE                         R2 K12 [{["material"], ["color"], ["transparency"] = 0.5}]
       15 GETIMPORT                        R3 K16 [Enum.Material.Glass]
       17 SETTABLEKS                       R3 R2 K8 ["material"]
       19 GETIMPORT                        R3 K19 [Color3.fromRGB]
       21 LOADN                            R4 255
       22 LOADN                            R5 255
       23 LOADN                            R6 255
       24 CALL                             R3 3 1
       25 SETTABLEKS                       R3 R2 K9 ["color"]
       27 DUPTABLE                         R3 K21 [{["material"], ["color"], ["transparency"] = }]
       28 GETIMPORT                        R4 K23 [Enum.Material.Glacier]
       30 SETTABLEKS                       R4 R3 K8 ["material"]
       32 GETIMPORT                        R4 K19 [Color3.fromRGB]
       34 LOADN                            R5 33
       35 LOADN                            R6 84
       36 LOADN                            R7 185
       37 CALL                             R4 3 1
       38 SETTABLEKS                       R4 R3 K9 ["color"]
       40 DUPCLOSURE                       R4 K24 [PROTO_0]
       41 CAPTURE                          VAL R1
       42 CAPTURE                          VAL R2
       43 CAPTURE                          VAL R3
       44 RETURN                           R4 1
