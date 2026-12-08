PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R2 K2 ["scrollBarTheme"]
        6 GETTABLEKS                       R4 R1 K3 ["Rotation"]
        8 GETTABLEKS                       R5 R1 K4 ["Position"]
       10 GETTABLEKS                       R6 R1 K5 ["AnchorPoint"]
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R7 R7 K6 ["createElement"]
       15 LOADK                            R8 K7 ["ImageButton"]
       16 NEWTABLE                         R9 8 0
       18 GETIMPORT                        R10 K10 [UDim2.fromOffset]
       20 GETUPVAL                         R11 1
       21 GETTABLEKS                       R11 R11 K11 ["SCROLL_BAR_SIZE"]
       23 GETUPVAL                         R12 1
       24 GETTABLEKS                       R12 R12 K11 ["SCROLL_BAR_SIZE"]
       26 CALL                             R10 2 1
       27 SETTABLEKS                       R10 R9 K12 ["Size"]
       29 SETTABLEKS                       R5 R9 K4 ["Position"]
       31 SETTABLEKS                       R6 R9 K5 ["AnchorPoint"]
       33 LOADB                            R10 0
       34 SETTABLEKS                       R10 R9 K13 ["AutoButtonColor"]
       36 GETTABLEKS                       R10 R3 K14 ["controlColor"]
       38 SETTABLEKS                       R10 R9 K15 ["BackgroundColor3"]
       40 GETTABLEKS                       R10 R3 K16 ["borderColor"]
       42 SETTABLEKS                       R10 R9 K17 ["BorderColor3"]
       44 LOADN                            R10 1
       45 SETTABLEKS                       R10 R9 K18 ["ImageTransparency"]
       47 GETUPVAL                         R10 0
       48 GETTABLEKS                       R10 R10 K19 ["Event"]
       50 GETTABLEKS                       R10 R10 K20 ["Activated"]
       52 GETTABLEKS                       R11 R1 K21 ["OnActivated"]
       54 SETTABLE                         R11 R9 R10
       55 DUPTABLE                         R10 K23 [{"Arrow"}]
       56 GETUPVAL                         R11 0
       57 GETTABLEKS                       R11 R11 K6 ["createElement"]
       59 LOADK                            R12 K24 ["ImageLabel"]
       60 DUPTABLE                         R13 K29 [{["Size"], ["Rotation"], ["Position"], ["AnchorPoint"], ["Image"], ["ImageColor3"], ["BackgroundTransparency"] = 1}]
       61 GETUPVAL                         R14 2
       62 SETTABLEKS                       R14 R13 K12 ["Size"]
       64 SETTABLEKS                       R4 R13 K3 ["Rotation"]
       66 GETIMPORT                        R14 K31 [UDim2.fromScale]
       68 LOADK                            R15 K32 [0.5]
       69 LOADK                            R16 K32 [0.5]
       70 CALL                             R14 2 1
       71 SETTABLEKS                       R14 R13 K4 ["Position"]
       73 GETIMPORT                        R14 K35 [Vector2.new]
       75 LOADK                            R15 K32 [0.5]
       76 LOADK                            R16 K32 [0.5]
       77 CALL                             R14 2 1
       78 SETTABLEKS                       R14 R13 K5 ["AnchorPoint"]
       80 GETTABLEKS                       R14 R3 K36 ["arrowImage"]
       82 SETTABLEKS                       R14 R13 K25 ["Image"]
       84 GETTABLEKS                       R14 R3 K37 ["imageColor"]
       86 SETTABLEKS                       R14 R13 K26 ["ImageColor3"]
       88 CALL                             R11 2 1
       89 SETTABLEKS                       R11 R10 K22 ["Arrow"]
       91 CALL                             R7 3 -1
       92 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K2 [UDim2.fromOffset]
        3 LOADN                            R1 9
        4 LOADN                            R2 5
        5 CALL                             R0 2 1
        6 GETIMPORT                        R1 K4 [script]
        8 LOADK                            R3 K5 ["AnimationClipEditor"]
        9 NAMECALL                         R1 R1 K6 ["FindFirstAncestor"]
       11 CALL                             R1 2 1
       12 GETIMPORT                        R2 K8 [require]
       14 GETTABLEKS                       R3 R1 K9 ["Packages"]
       16 GETTABLEKS                       R3 R3 K10 ["Framework"]
       18 CALL                             R2 1 1
       19 GETTABLEKS                       R3 R2 K11 ["ContextServices"]
       21 GETTABLEKS                       R4 R3 K12 ["withContext"]
       23 GETIMPORT                        R5 K8 [require]
       25 GETTABLEKS                       R6 R1 K9 ["Packages"]
       27 GETTABLEKS                       R6 R6 K13 ["Roact"]
       29 CALL                             R5 1 1
       30 GETIMPORT                        R6 K8 [require]
       32 GETTABLEKS                       R7 R1 K14 ["Src"]
       34 GETTABLEKS                       R7 R7 K15 ["Util"]
       36 GETTABLEKS                       R7 R7 K16 ["Constants"]
       38 CALL                             R6 1 1
       39 GETTABLEKS                       R7 R5 K17 ["PureComponent"]
       41 LOADK                            R9 K18 ["ArrowButton"]
       42 NAMECALL                         R7 R7 K19 ["extend"]
       44 CALL                             R7 2 1
       45 DUPCLOSURE                       R8 K20 [PROTO_0]
       46 CAPTURE                          VAL R5
       47 CAPTURE                          VAL R6
       48 CAPTURE                          VAL R0
       49 SETTABLEKS                       R8 R7 K21 ["render"]
       51 MOVE                             R8 R4
       52 DUPTABLE                         R9 K23 [{"Stylizer"}]
       53 GETTABLEKS                       R10 R3 K22 ["Stylizer"]
       55 SETTABLEKS                       R10 R9 K22 ["Stylizer"]
       57 CALL                             R8 1 1
       58 MOVE                             R9 R7
       59 CALL                             R8 1 1
       60 MOVE                             R7 R8
       61 RETURN                           R7 1
