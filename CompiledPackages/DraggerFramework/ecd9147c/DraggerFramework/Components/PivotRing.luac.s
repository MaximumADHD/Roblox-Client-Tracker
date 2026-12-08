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
       21 GETTABLEKS                       R7 R1 K8 ["Position"]
       23 NAMECALL                         R5 R2 K9 ["worldToViewportPoint"]
       25 CALL                             R5 2 2
       26 JUMPIFNOT                        R6 ; [+62]
       27 GETUPVAL                         R7 1
       28 GETTABLEKS                       R7 R7 K10 ["createElement"]
       30 GETUPVAL                         R8 1
       31 GETTABLEKS                       R8 R8 K11 ["Portal"]
       33 DUPTABLE                         R9 K13 [{"target"}]
       34 NAMECALL                         R10 R2 K14 ["getGuiParent"]
       36 CALL                             R10 1 1
       37 SETTABLEKS                       R10 R9 K12 ["target"]
       39 DUPTABLE                         R10 K16 [{"PivotHoverHighlight"}]
       40 GETUPVAL                         R11 1
       41 GETTABLEKS                       R11 R11 K10 ["createElement"]
       43 LOADK                            R12 K17 ["ScreenGui"]
       44 NEWTABLE                         R13 0 0
       46 DUPTABLE                         R14 K19 [{"PivotHoverImage"}]
       47 GETUPVAL                         R15 1
       48 GETTABLEKS                       R15 R15 K10 ["createElement"]
       50 LOADK                            R16 K20 ["ImageLabel"]
       51 DUPTABLE                         R17 K27 [{["Image"], ["ImageColor3"], ["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
       52 SETTABLEKS                       R3 R17 K21 ["Image"]
       54 SETTABLEKS                       R4 R17 K22 ["ImageColor3"]
       56 GETIMPORT                        R18 K30 [UDim2.fromOffset]
       58 LOADN                            R19 32
       59 LOADN                            R20 32
       60 CALL                             R18 2 1
       61 SETTABLEKS                       R18 R17 K23 ["Size"]
       63 GETIMPORT                        R18 K33 [Vector2.new]
       65 LOADK                            R19 K34 [0.5]
       66 LOADK                            R20 K34 [0.5]
       67 CALL                             R18 2 1
       68 SETTABLEKS                       R18 R17 K24 ["AnchorPoint"]
       70 GETIMPORT                        R18 K30 [UDim2.fromOffset]
       72 GETTABLEKS                       R20 R5 K35 ["X"]
       74 ADDK                             R19 R20 K34 [0.5]
       75 GETTABLEKS                       R21 R5 K36 ["Y"]
       77 ADDK                             R20 R21 K34 [0.5]
       78 CALL                             R18 2 1
       79 SETTABLEKS                       R18 R17 K8 ["Position"]
       81 CALL                             R15 2 1
       82 SETTABLEKS                       R15 R14 K18 ["PivotHoverImage"]
       84 CALL                             R11 3 1
       85 SETTABLEKS                       R11 R10 K15 ["PivotHoverHighlight"]
       87 CALL                             R7 3 -1
       88 RETURN                           R7 -1
       89 LOADNIL                          R7
       90 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K2 ["Parent"]
       11 GETTABLEKS                       R2 R2 K5 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Utility"]
       18 GETTABLEKS                       R3 R3 K7 ["Colors"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R1 K8 ["Component"]
       23 LOADK                            R5 K9 ["PivotRing"]
       24 NAMECALL                         R3 R3 K10 ["extend"]
       26 CALL                             R3 2 1
       27 LOADN                            R4 15
       28 SETTABLEKS                       R4 R3 K11 ["HitTestRadius"]
       30 DUPCLOSURE                       R4 K12 [PROTO_0]
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R1
       33 SETTABLEKS                       R4 R3 K13 ["render"]
       35 RETURN                           R3 1
