PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 NEWTABLE                         R2 0 0
        6 DUPTABLE                         R3 K2 [{"Frame"}]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K0 ["createElement"]
       10 LOADK                            R5 K1 ["Frame"]
       11 DUPTABLE                         R6 K6 [{"AutomaticSize", "BackgroundColor3", "Size"}]
       12 GETIMPORT                        R7 K9 [Enum.AutomaticSize.Y]
       14 SETTABLEKS                       R7 R6 K3 ["AutomaticSize"]
       16 GETIMPORT                        R7 K12 [Color3.fromRGB]
       18 LOADN                            R8 255
       19 LOADN                            R9 255
       20 LOADN                            R10 255
       21 CALL                             R7 3 1
       22 SETTABLEKS                       R7 R6 K4 ["BackgroundColor3"]
       24 GETIMPORT                        R7 K15 [UDim2.new]
       26 LOADN                            R8 1
       27 LOADN                            R9 0
       28 LOADN                            R10 0
       29 LOADN                            R11 0
       30 CALL                             R7 4 1
       31 SETTABLEKS                       R7 R6 K5 ["Size"]
       33 DUPTABLE                         R7 K18 [{"List", "Padding"}]
       34 GETUPVAL                         R8 0
       35 GETTABLEKS                       R8 R8 K0 ["createElement"]
       37 GETUPVAL                         R9 2
       38 DUPTABLE                         R10 K20 [{"AssetInfo"}]
       39 GETUPVAL                         R11 3
       40 SETTABLEKS                       R11 R10 K19 ["AssetInfo"]
       42 CALL                             R8 2 1
       43 SETTABLEKS                       R8 R7 K16 ["List"]
       45 GETUPVAL                         R8 0
       46 GETTABLEKS                       R8 R8 K0 ["createElement"]
       48 LOADK                            R9 K21 ["UIPadding"]
       49 DUPTABLE                         R10 K26 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
       50 GETIMPORT                        R11 K28 [UDim.new]
       52 LOADN                            R12 0
       53 LOADN                            R13 10
       54 CALL                             R11 2 1
       55 SETTABLEKS                       R11 R10 K22 ["PaddingTop"]
       57 GETIMPORT                        R11 K28 [UDim.new]
       59 LOADN                            R12 0
       60 LOADN                            R13 10
       61 CALL                             R11 2 1
       62 SETTABLEKS                       R11 R10 K23 ["PaddingBottom"]
       64 GETIMPORT                        R11 K28 [UDim.new]
       66 LOADN                            R12 0
       67 LOADN                            R13 10
       68 CALL                             R11 2 1
       69 SETTABLEKS                       R11 R10 K24 ["PaddingLeft"]
       71 GETIMPORT                        R11 K28 [UDim.new]
       73 LOADN                            R12 0
       74 LOADN                            R13 10
       75 CALL                             R11 2 1
       76 SETTABLEKS                       R11 R10 K25 ["PaddingRight"]
       78 CALL                             R8 2 1
       79 SETTABLEKS                       R8 R7 K17 ["Padding"]
       81 CALL                             R4 3 1
       82 SETTABLEKS                       R4 R3 K1 ["Frame"]
       84 CALL                             R0 3 -1
       85 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Src"]
       11 GETTABLEKS                       R2 R2 K6 ["Components"]
       13 GETTABLEKS                       R2 R2 K7 ["Font"]
       15 GETTABLEKS                       R2 R2 K8 ["FontTile"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K9 ["TestUtils"]
       22 GETTABLEKS                       R3 R3 K10 ["MockItems"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K11 ["Packages"]
       29 GETTABLEKS                       R4 R4 K12 ["Roact"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K13 ["Stories"]
       36 GETTABLEKS                       R5 R5 K14 ["ToolboxStoryWrapper"]
       38 CALL                             R4 1 1
       39 GETTABLEKS                       R5 R2 K15 ["getSimpleAsset"]
       41 LOADK                            R6 K16 [11322590111]
       42 LOADK                            R7 K17 ["Roboto"]
       43 CALL                             R5 2 1
       44 DUPTABLE                         R6 K22 [{["name"] = "FontTile", ["summary"] = "A FontTile component used in the grid view", ["story"]}]
       45 DUPCLOSURE                       R7 K23 [PROTO_0]
       46 CAPTURE                          VAL R3
       47 CAPTURE                          VAL R4
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R5
       50 SETTABLEKS                       R7 R6 K21 ["story"]
       52 RETURN                           R6 1
