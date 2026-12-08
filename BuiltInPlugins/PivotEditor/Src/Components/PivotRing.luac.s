PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["DraggerContext"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 GETTABLEKS                       R5 R1 K2 ["Hovered"]
        8 JUMPIFNOT                        R5 ; [+8]
        9 LOADK                            R3 K3 ["rbxasset://Textures/PivotEditor/HoveredPivot.png"]
       10 GETTABLEKS                       R7 R1 K4 ["IsActive"]
       12 NAMECALL                         R5 R2 K5 ["getSelectionBoxColor"]
       14 CALL                             R5 2 1
       15 MOVE                             R4 R5
       16 JUMP                             ; [+4]
       17 LOADK                            R3 K6 ["rbxasset://Textures/PivotEditor/SelectedPivot.png"]
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R4 R5 K7 ["WHITE"]
       21 GETTABLEKS                       R7 R1 K8 ["Pivot"]
       23 GETTABLEKS                       R7 R7 K9 ["Position"]
       25 NAMECALL                         R5 R2 K10 ["worldToViewportPoint"]
       27 CALL                             R5 2 2
       28 JUMPIFNOT                        R6 ; [+62]
       29 GETUPVAL                         R7 1
       30 GETTABLEKS                       R7 R7 K11 ["createElement"]
       32 GETUPVAL                         R8 1
       33 GETTABLEKS                       R8 R8 K12 ["Portal"]
       35 DUPTABLE                         R9 K14 [{"target"}]
       36 NAMECALL                         R10 R2 K15 ["getGuiParent"]
       38 CALL                             R10 1 1
       39 SETTABLEKS                       R10 R9 K13 ["target"]
       41 DUPTABLE                         R10 K17 [{"PivotHoverHighlight"}]
       42 GETUPVAL                         R11 1
       43 GETTABLEKS                       R11 R11 K11 ["createElement"]
       45 LOADK                            R12 K18 ["ScreenGui"]
       46 NEWTABLE                         R13 0 0
       48 DUPTABLE                         R14 K20 [{"PivotHoverImage"}]
       49 GETUPVAL                         R15 1
       50 GETTABLEKS                       R15 R15 K11 ["createElement"]
       52 LOADK                            R16 K21 ["ImageLabel"]
       53 DUPTABLE                         R17 K28 [{["Image"], ["ImageColor3"], ["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
       54 SETTABLEKS                       R3 R17 K22 ["Image"]
       56 SETTABLEKS                       R4 R17 K23 ["ImageColor3"]
       58 GETIMPORT                        R18 K31 [UDim2.fromOffset]
       60 LOADN                            R19 32
       61 LOADN                            R20 32
       62 CALL                             R18 2 1
       63 SETTABLEKS                       R18 R17 K24 ["Size"]
       65 GETIMPORT                        R18 K34 [Vector2.new]
       67 LOADK                            R19 K35 [0.5]
       68 LOADK                            R20 K35 [0.5]
       69 CALL                             R18 2 1
       70 SETTABLEKS                       R18 R17 K25 ["AnchorPoint"]
       72 GETIMPORT                        R18 K31 [UDim2.fromOffset]
       74 GETTABLEKS                       R20 R5 K36 ["X"]
       76 ADDK                             R19 R20 K35 [0.5]
       77 GETTABLEKS                       R21 R5 K37 ["Y"]
       79 ADDK                             R20 R21 K35 [0.5]
       80 CALL                             R18 2 1
       81 SETTABLEKS                       R18 R17 K9 ["Position"]
       83 CALL                             R15 2 1
       84 SETTABLEKS                       R15 R14 K19 ["PivotHoverImage"]
       86 CALL                             R11 3 1
       87 SETTABLEKS                       R11 R10 K16 ["PivotHoverHighlight"]
       89 CALL                             R7 3 -1
       90 RETURN                           R7 -1
       91 LOADNIL                          R7
       92 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["DraggerFramework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R2 R2 K8 ["Utility"]
       25 GETTABLEKS                       R2 R2 K9 ["Colors"]
       27 GETTABLEKS                       R3 R1 K10 ["Component"]
       29 LOADK                            R5 K11 ["PivotRing"]
       30 NAMECALL                         R3 R3 K12 ["extend"]
       32 CALL                             R3 2 1
       33 LOADN                            R4 15
       34 SETTABLEKS                       R4 R3 K13 ["HitTestRadius"]
       36 DUPCLOSURE                       R4 K14 [PROTO_0]
       37 CAPTURE                          VAL R2
       38 CAPTURE                          VAL R1
       39 SETTABLEKS                       R4 R3 K15 ["render"]
       41 RETURN                           R3 1
