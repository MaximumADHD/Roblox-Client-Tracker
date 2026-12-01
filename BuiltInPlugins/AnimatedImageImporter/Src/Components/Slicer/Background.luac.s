PROTO_0:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R4 K1 [{"Size"}]
        2 GETIMPORT                        R5 K4 [Vector2.new]
        4 LOADN                            R6 16
        5 LOADN                            R7 16
        6 CALL                             R5 2 1
        7 SETTABLEKS                       R5 R4 K0 ["Size"]
        9 NAMECALL                         R2 R2 K5 ["CreateEditableImage"]
       11 CALL                             R2 2 1
       12 NEWTABLE                         R3 0 2
       14 MOVE                             R6 R0
       15 MOVE                             R7 R1
       16 SETLIST                          R3 R6 2 [1]
       18 LOADNIL                          R4
       19 LOADNIL                          R5
       20 FORGPREP                         R3
       21 MULK                             R10 R7 K6 [8]
       22 GETIMPORT                        R11 K4 [Vector2.new]
       24 LOADN                            R12 8
       25 LOADN                            R13 8
       26 CALL                             R11 2 1
       27 GETIMPORT                        R12 K8 [Color3.new]
       29 LOADN                            R13 1
       30 LOADN                            R14 1
       31 LOADN                            R15 1
       32 CALL                             R12 3 1
       33 LOADN                            R13 0
       34 GETIMPORT                        R14 K12 [Enum.ImageCombineType.Overwrite]
       36 NAMECALL                         R8 R2 K13 ["DrawRectangle"]
       38 CALL                             R8 6 0
       39 FORGLOOP                         R3 2 ; [-19]
       41 GETIMPORT                        R3 K16 [Content.fromObject]
       43 MOVE                             R4 R2
       44 CALL                             R3 1 -1
       45 RETURN                           R3 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Image"]
        6 DUPTABLE                         R3 K10 [{["tag"] = "size-full", ["imageStyle"], ["ImageContent"], ["ResampleMode"], ["ScaleType"], ["TileSize"], ["ZIndex"]}]
        7 DUPTABLE                         R4 K14 [{["Color3"], ["Transparency"] = 0.84}]
        8 GETTABLEKS                       R5 R0 K15 ["color"]
       10 SETTABLEKS                       R5 R4 K11 ["Color3"]
       12 SETTABLEKS                       R4 R3 K4 ["imageStyle"]
       14 GETTABLEKS                       R4 R0 K16 ["content"]
       16 SETTABLEKS                       R4 R3 K5 ["ImageContent"]
       18 GETIMPORT                        R4 K20 [Enum.ResamplerMode.Pixelated]
       20 SETTABLEKS                       R4 R3 K6 ["ResampleMode"]
       22 GETIMPORT                        R4 K22 [Enum.ScaleType.Tile]
       24 SETTABLEKS                       R4 R3 K7 ["ScaleType"]
       26 GETIMPORT                        R4 K25 [UDim2.fromOffset]
       28 LOADN                            R5 16
       29 LOADN                            R6 16
       30 CALL                             R4 2 1
       31 SETTABLEKS                       R4 R3 K8 ["TileSize"]
       33 GETTABLEKS                       R4 R0 K26 ["zIndex"]
       35 SETTABLEKS                       R4 R3 K9 ["ZIndex"]
       37 CALL                             R1 2 -1
       38 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["createNextOrder"]
        9 CALL                             R2 0 1
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K3 ["createElement"]
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K4 ["View"]
       16 DUPTABLE                         R5 K8 [{["tag"] = "size-full", ["ZIndex"]}]
       17 GETTABLEKS                       R6 R0 K9 ["zIndex"]
       19 SETTABLEKS                       R6 R5 K7 ["ZIndex"]
       21 DUPTABLE                         R6 K12 [{"Primary", "Secondary"}]
       22 GETUPVAL                         R7 2
       23 GETTABLEKS                       R7 R7 K3 ["createElement"]
       25 GETUPVAL                         R8 3
       26 DUPTABLE                         R9 K15 [{"content", "color", "zIndex"}]
       27 GETUPVAL                         R10 4
       28 SETTABLEKS                       R10 R9 K13 ["content"]
       30 GETTABLEKS                       R10 R1 K16 ["Color"]
       32 GETTABLEKS                       R10 R10 K17 ["Surface"]
       34 GETTABLEKS                       R10 R10 K18 ["Surface_300"]
       36 GETTABLEKS                       R10 R10 K19 ["Color3"]
       38 SETTABLEKS                       R10 R9 K14 ["color"]
       40 MOVE                             R10 R2
       41 CALL                             R10 0 1
       42 SETTABLEKS                       R10 R9 K9 ["zIndex"]
       44 CALL                             R7 2 1
       45 SETTABLEKS                       R7 R6 K10 ["Primary"]
       47 GETUPVAL                         R7 2
       48 GETTABLEKS                       R7 R7 K3 ["createElement"]
       50 GETUPVAL                         R8 3
       51 DUPTABLE                         R9 K15 [{"content", "color", "zIndex"}]
       52 GETUPVAL                         R10 5
       53 SETTABLEKS                       R10 R9 K13 ["content"]
       55 GETTABLEKS                       R10 R1 K16 ["Color"]
       57 GETTABLEKS                       R10 R10 K17 ["Surface"]
       59 GETTABLEKS                       R10 R10 K20 ["Surface_200"]
       61 GETTABLEKS                       R10 R10 K19 ["Color3"]
       63 SETTABLEKS                       R10 R9 K14 ["color"]
       65 MOVE                             R10 R2
       66 CALL                             R10 0 1
       67 SETTABLEKS                       R10 R9 K9 ["zIndex"]
       69 CALL                             R7 2 1
       70 SETTABLEKS                       R7 R6 K11 ["Secondary"]
       72 CALL                             R3 3 -1
       73 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AssetService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimatedImageImporter"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["React"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["ReactUtils"]
       33 CALL                             R4 1 1
       34 DUPCLOSURE                       R5 K14 [PROTO_0]
       35 CAPTURE                          VAL R0
       36 MOVE                             R6 R5
       37 GETIMPORT                        R7 K17 [Vector2.new]
       39 LOADN                            R8 0
       40 LOADN                            R9 0
       41 CALL                             R7 2 1
       42 GETIMPORT                        R8 K17 [Vector2.new]
       44 LOADN                            R9 1
       45 LOADN                            R10 1
       46 CALL                             R8 2 -1
       47 CALL                             R6 -1 1
       48 MOVE                             R7 R5
       49 GETIMPORT                        R8 K17 [Vector2.new]
       51 LOADN                            R9 1
       52 LOADN                            R10 0
       53 CALL                             R8 2 1
       54 GETIMPORT                        R9 K17 [Vector2.new]
       56 LOADN                            R10 0
       57 LOADN                            R11 1
       58 CALL                             R9 2 -1
       59 CALL                             R7 -1 1
       60 DUPCLOSURE                       R8 K18 [PROTO_1]
       61 CAPTURE                          VAL R3
       62 CAPTURE                          VAL R2
       63 DUPCLOSURE                       R9 K19 [PROTO_2]
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R3
       67 CAPTURE                          VAL R8
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R7
       70 RETURN                           R9 1
