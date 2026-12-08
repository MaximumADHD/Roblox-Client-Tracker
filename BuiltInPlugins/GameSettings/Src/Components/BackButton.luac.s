PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["LayoutOrder"]
        2 GETTABLEKS                       R2 R0 K1 ["OnActivated"]
        4 DUPTABLE                         R3 K5 [{"Padding", "BackButton", "Separator"}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K6 ["createElement"]
        8 LOADK                            R5 K7 ["UIPadding"]
        9 DUPTABLE                         R6 K9 [{"PaddingTop"}]
       10 GETIMPORT                        R7 K12 [UDim.new]
       12 LOADN                            R8 0
       13 LOADN                            R9 4
       14 CALL                             R7 2 1
       15 SETTABLEKS                       R7 R6 K8 ["PaddingTop"]
       17 CALL                             R4 2 1
       18 SETTABLEKS                       R4 R3 K2 ["Padding"]
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K6 ["createElement"]
       23 LOADK                            R5 K13 ["ImageButton"]
       24 NEWTABLE                         R6 8 0
       26 LOADN                            R7 1
       27 SETTABLEKS                       R7 R6 K14 ["BackgroundTransparency"]
       29 LOADK                            R7 K15 ["rbxasset://textures/GameSettings/ArrowLeft.png"]
       30 SETTABLEKS                       R7 R6 K16 ["Image"]
       32 GETIMPORT                        R7 K19 [UDim2.fromOffset]
       34 LOADN                            R8 24
       35 LOADN                            R9 24
       36 CALL                             R7 2 1
       37 SETTABLEKS                       R7 R6 K20 ["Size"]
       39 LOADN                            R7 90
       40 SETTABLEKS                       R7 R6 K21 ["Rotation"]
       42 LOADN                            R7 1
       43 SETTABLEKS                       R7 R6 K0 ["LayoutOrder"]
       45 GETUPVAL                         R7 0
       46 GETTABLEKS                       R7 R7 K22 ["Event"]
       48 GETTABLEKS                       R7 R7 K23 ["Activated"]
       50 SETTABLE                         R2 R6 R7
       51 CALL                             R4 2 1
       52 SETTABLEKS                       R4 R3 K3 ["BackButton"]
       54 GETUPVAL                         R4 0
       55 GETTABLEKS                       R4 R4 K6 ["createElement"]
       57 GETUPVAL                         R5 1
       58 DUPTABLE                         R6 K25 [{[1] = 2}]
       59 CALL                             R4 2 1
       60 SETTABLEKS                       R4 R3 K4 ["Separator"]
       62 GETUPVAL                         R4 0
       63 GETTABLEKS                       R4 R4 K6 ["createElement"]
       65 GETUPVAL                         R5 2
       66 DUPTABLE                         R6 K30 [{"AutomaticSize", "HorizontalAlignment", "LayoutOrder", "Layout", "Spacing"}]
       67 GETIMPORT                        R7 K33 [Enum.AutomaticSize.Y]
       69 SETTABLEKS                       R7 R6 K26 ["AutomaticSize"]
       71 GETIMPORT                        R7 K35 [Enum.HorizontalAlignment.Left]
       73 SETTABLEKS                       R7 R6 K27 ["HorizontalAlignment"]
       75 SETTABLEKS                       R1 R6 K0 ["LayoutOrder"]
       77 GETIMPORT                        R7 K38 [Enum.FillDirection.Vertical]
       79 SETTABLEKS                       R7 R6 K28 ["Layout"]
       81 GETIMPORT                        R7 K12 [UDim.new]
       83 LOADN                            R8 0
       84 LOADN                            R9 8
       85 CALL                             R7 2 1
       86 SETTABLEKS                       R7 R6 K29 ["Spacing"]
       88 MOVE                             R7 R3
       89 CALL                             R4 3 -1
       90 RETURN                           R4 -1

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
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["UI"]
       25 GETTABLEKS                       R4 R3 K9 ["Pane"]
       27 GETTABLEKS                       R5 R3 K10 ["Separator"]
       29 DUPCLOSURE                       R6 K11 [PROTO_0]
       30 CAPTURE                          VAL R1
       31 CAPTURE                          VAL R5
       32 CAPTURE                          VAL R4
       33 RETURN                           R6 1
