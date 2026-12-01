PROTO_0:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R4 K1 [{"Size"}]
        2 SETTABLEKS                       R0 R4 K0 ["Size"]
        4 NAMECALL                         R2 R2 K2 ["CreateEditableImage"]
        6 CALL                             R2 2 1
        7 GETIMPORT                        R5 K5 [Vector2.zero]
        9 MOVE                             R6 R1
       10 GETIMPORT                        R7 K8 [Color3.new]
       12 LOADN                            R8 1
       13 LOADN                            R9 1
       14 LOADN                            R10 1
       15 CALL                             R7 3 1
       16 LOADN                            R8 0
       17 GETIMPORT                        R9 K12 [Enum.ImageCombineType.Overwrite]
       19 NAMECALL                         R3 R2 K13 ["DrawRectangle"]
       21 CALL                             R3 6 0
       22 GETIMPORT                        R3 K16 [Content.fromObject]
       24 MOVE                             R4 R2
       25 CALL                             R3 1 -1
       26 RETURN                           R3 -1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["orientation"]
        2 JUMPIFEQKS                       R2 K1 ["vertical"] ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["createElement"]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K3 ["Image"]
       12 DUPTABLE                         R4 K12 [{"AnchorPoint", "Position", "Size", "imageStyle", "ImageContent", "ResampleMode", "ScaleType", "TileSize"}]
       13 JUMPIFNOT                        R1 ; [+6]
       14 GETIMPORT                        R5 K15 [Vector2.new]
       16 LOADK                            R6 K16 [0.5]
       17 LOADN                            R7 0
       18 CALL                             R5 2 1
       19 JUMP                             ; [+5]
       20 GETIMPORT                        R5 K15 [Vector2.new]
       22 LOADN                            R6 0
       23 LOADK                            R7 K16 [0.5]
       24 CALL                             R5 2 1
       25 SETTABLEKS                       R5 R4 K4 ["AnchorPoint"]
       27 JUMPIFNOT                        R1 ; [+7]
       28 GETIMPORT                        R5 K19 [UDim2.fromScale]
       30 GETTABLEKS                       R6 R0 K20 ["position"]
       32 LOADN                            R7 0
       33 CALL                             R5 2 1
       34 JUMP                             ; [+6]
       35 GETIMPORT                        R5 K19 [UDim2.fromScale]
       37 LOADN                            R6 0
       38 GETTABLEKS                       R7 R0 K20 ["position"]
       40 CALL                             R5 2 1
       41 SETTABLEKS                       R5 R4 K5 ["Position"]
       43 JUMPIFNOT                        R1 ; [+8]
       44 GETIMPORT                        R5 K21 [UDim2.new]
       46 LOADN                            R6 0
       47 LOADN                            R7 1
       48 LOADN                            R8 1
       49 LOADN                            R9 0
       50 CALL                             R5 4 1
       51 JUMP                             ; [+7]
       52 GETIMPORT                        R5 K21 [UDim2.new]
       54 LOADN                            R6 1
       55 LOADN                            R7 0
       56 LOADN                            R8 0
       57 LOADN                            R9 1
       58 CALL                             R5 4 1
       59 SETTABLEKS                       R5 R4 K6 ["Size"]
       61 DUPTABLE                         R5 K23 [{"Color3"}]
       62 GETTABLEKS                       R6 R0 K24 ["color"]
       64 SETTABLEKS                       R6 R5 K22 ["Color3"]
       66 SETTABLEKS                       R5 R4 K7 ["imageStyle"]
       68 JUMPIFNOT                        R1 ; [+2]
       69 GETUPVAL                         R5 2
       70 JUMP                             ; [+1]
       71 GETUPVAL                         R5 3
       72 SETTABLEKS                       R5 R4 K8 ["ImageContent"]
       74 GETIMPORT                        R5 K28 [Enum.ResamplerMode.Pixelated]
       76 SETTABLEKS                       R5 R4 K9 ["ResampleMode"]
       78 GETIMPORT                        R5 K30 [Enum.ScaleType.Tile]
       80 SETTABLEKS                       R5 R4 K10 ["ScaleType"]
       82 JUMPIFNOT                        R1 ; [+6]
       83 GETIMPORT                        R5 K32 [UDim2.fromOffset]
       85 LOADN                            R6 1
       86 LOADN                            R7 16
       87 CALL                             R5 2 1
       88 JUMP                             ; [+5]
       89 GETIMPORT                        R5 K32 [UDim2.fromOffset]
       91 LOADN                            R6 16
       92 LOADN                            R7 1
       93 CALL                             R5 2 1
       94 SETTABLEKS                       R5 R4 K11 ["TileSize"]
       96 CALL                             R2 2 -1
       97 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeSlicerState"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R2 R1 K1 ["grid"]
        7 GETTABLEKS                       R3 R1 K2 ["imageSize"]
        9 GETIMPORT                        R4 K5 [UDim2.fromScale]
       11 GETTABLEKS                       R8 R3 K6 ["X"]
       13 GETTABLEKS                       R9 R2 K6 ["X"]
       15 IDIV                             R7 R8 R9
       16 GETTABLEKS                       R8 R2 K6 ["X"]
       18 MUL                              R6 R7 R8
       19 GETTABLEKS                       R7 R3 K6 ["X"]
       21 DIV                              R5 R6 R7
       22 GETTABLEKS                       R9 R3 K7 ["Y"]
       24 GETTABLEKS                       R10 R2 K7 ["Y"]
       26 IDIV                             R8 R9 R10
       27 GETTABLEKS                       R9 R2 K7 ["Y"]
       29 MUL                              R7 R8 R9
       30 GETTABLEKS                       R8 R3 K7 ["Y"]
       32 DIV                              R6 R7 R8
       33 CALL                             R4 2 -1
       34 RETURN                           R4 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeSlicerState"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R1 R1 K1 ["grid"]
        7 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useSignalBinding"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K3 ["useMemo"]
       12 NEWCLOSURE                       R4 P0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          VAL R0
       15 NEWTABLE                         R5 0 1
       17 GETTABLEKS                       R6 R0 K4 ["observeSlicerState"]
       19 SETLIST                          R5 R6 1 [1]
       21 CALL                             R3 2 -1
       22 CALL                             R2 -1 1
       23 GETUPVAL                         R3 1
       24 GETTABLEKS                       R3 R3 K5 ["useSignalState"]
       26 GETUPVAL                         R4 2
       27 GETTABLEKS                       R4 R4 K3 ["useMemo"]
       29 NEWCLOSURE                       R5 P1
       30 CAPTURE                          UPVAL U3
       31 CAPTURE                          VAL R0
       32 NEWTABLE                         R6 0 1
       34 GETTABLEKS                       R7 R0 K4 ["observeSlicerState"]
       36 SETLIST                          R6 R7 1 [1]
       38 CALL                             R4 2 -1
       39 CALL                             R3 -1 1
       40 GETTABLEKS                       R4 R1 K6 ["Color"]
       42 GETTABLEKS                       R4 R4 K7 ["System"]
       44 GETTABLEKS                       R4 R4 K8 ["Neutral"]
       46 GETTABLEKS                       R4 R4 K9 ["Color3"]
       48 NEWTABLE                         R5 0 0
       50 LOADN                            R8 0
       51 GETTABLEKS                       R6 R3 K10 ["X"]
       53 LOADN                            R7 1
       54 FORNPREP                         R6
       55 LOADK                            R9 K11 ["Column_%*"]
       56 MOVE                             R11 R8
       57 NAMECALL                         R9 R9 K12 ["format"]
       59 CALL                             R9 2 1
       60 GETUPVAL                         R10 2
       61 GETTABLEKS                       R10 R10 K13 ["createElement"]
       63 GETUPVAL                         R11 4
       64 DUPTABLE                         R12 K18 [{["orientation"] = "vertical", ["position"], ["color"]}]
       65 GETTABLEKS                       R14 R3 K10 ["X"]
       67 DIV                              R13 R8 R14
       68 SETTABLEKS                       R13 R12 K16 ["position"]
       70 SETTABLEKS                       R4 R12 K17 ["color"]
       72 CALL                             R10 2 1
       73 SETTABLE                         R10 R5 R9
       74 FORNLOOP                         R6
       75 LOADN                            R8 0
       76 GETTABLEKS                       R6 R3 K19 ["Y"]
       78 LOADN                            R7 1
       79 FORNPREP                         R6
       80 LOADK                            R9 K20 ["Row_%*"]
       81 MOVE                             R11 R8
       82 NAMECALL                         R9 R9 K12 ["format"]
       84 CALL                             R9 2 1
       85 GETUPVAL                         R10 2
       86 GETTABLEKS                       R10 R10 K13 ["createElement"]
       88 GETUPVAL                         R11 4
       89 DUPTABLE                         R12 K22 [{["orientation"] = "horizontal", ["position"], ["color"]}]
       90 GETTABLEKS                       R14 R3 K19 ["Y"]
       92 DIV                              R13 R8 R14
       93 SETTABLEKS                       R13 R12 K16 ["position"]
       95 SETTABLEKS                       R4 R12 K17 ["color"]
       97 CALL                             R10 2 1
       98 SETTABLE                         R10 R5 R9
       99 FORNLOOP                         R6
      100 GETUPVAL                         R6 2
      101 GETTABLEKS                       R6 R6 K13 ["createElement"]
      103 GETUPVAL                         R7 0
      104 GETTABLEKS                       R7 R7 K23 ["View"]
      106 DUPTABLE                         R8 K28 [{["Size"], ["ZIndex"], ["tag"] = "size-full"}]
      107 SETTABLEKS                       R2 R8 K24 ["Size"]
      109 GETTABLEKS                       R9 R0 K29 ["zIndex"]
      111 SETTABLEKS                       R9 R8 K25 ["ZIndex"]
      113 MOVE                             R9 R5
      114 CALL                             R6 3 -1
      115 RETURN                           R6 -1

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
       31 GETTABLEKS                       R5 R5 K13 ["Signals"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K10 ["Packages"]
       38 GETTABLEKS                       R6 R6 K14 ["SignalsReact"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R1 K15 ["Src"]
       45 GETTABLEKS                       R7 R7 K16 ["Types"]
       47 CALL                             R6 1 1
       48 DUPCLOSURE                       R7 K17 [PROTO_0]
       49 CAPTURE                          VAL R0
       50 MOVE                             R8 R7
       51 GETIMPORT                        R9 K20 [Vector2.new]
       53 LOADN                            R10 1
       54 LOADN                            R11 16
       55 CALL                             R9 2 1
       56 GETIMPORT                        R10 K20 [Vector2.new]
       58 LOADN                            R11 1
       59 LOADN                            R12 8
       60 CALL                             R10 2 -1
       61 CALL                             R8 -1 1
       62 MOVE                             R9 R7
       63 GETIMPORT                        R10 K20 [Vector2.new]
       65 LOADN                            R11 16
       66 LOADN                            R12 1
       67 CALL                             R10 2 1
       68 GETIMPORT                        R11 K20 [Vector2.new]
       70 LOADN                            R12 8
       71 LOADN                            R13 1
       72 CALL                             R11 2 -1
       73 CALL                             R9 -1 1
       74 DUPCLOSURE                       R10 K21 [PROTO_1]
       75 CAPTURE                          VAL R3
       76 CAPTURE                          VAL R2
       77 CAPTURE                          VAL R8
       78 CAPTURE                          VAL R9
       79 DUPCLOSURE                       R11 K22 [PROTO_6]
       80 CAPTURE                          VAL R2
       81 CAPTURE                          VAL R5
       82 CAPTURE                          VAL R3
       83 CAPTURE                          VAL R4
       84 CAPTURE                          VAL R10
       85 GETTABLEKS                       R12 R3 K23 ["memo"]
       87 MOVE                             R13 R11
       88 CALL                             R12 1 1
       89 MOVE                             R11 R12
       90 RETURN                           R11 1
