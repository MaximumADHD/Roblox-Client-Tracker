MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Framework"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K6 ["Style"]
       18 GETTABLEKS                       R2 R2 K7 ["StyleKey"]
       20 DUPTABLE                         R3 K18 [{["TileSize"], ["TileInnerBorder"], ["ImageFrameSize"], ["ImageSize"], ["TextLabelSize"], ["ButtonBackgroundColor"], ["ButtonPressedColor"], ["TextSize"] = 18, ["ImageBackgroundColor"]}]
       21 GETIMPORT                        R4 K21 [UDim2.fromOffset]
       23 LOADN                            R5 140
       24 LOADN                            R6 160
       25 CALL                             R4 2 1
       26 SETTABLEKS                       R4 R3 K8 ["TileSize"]
       28 GETIMPORT                        R4 K24 [Vector2.new]
       30 LOADN                            R5 10
       31 LOADN                            R6 10
       32 CALL                             R4 2 1
       33 SETTABLEKS                       R4 R3 K9 ["TileInnerBorder"]
       35 GETIMPORT                        R4 K21 [UDim2.fromOffset]
       37 LOADN                            R5 120
       38 LOADN                            R6 118
       39 CALL                             R4 2 1
       40 SETTABLEKS                       R4 R3 K10 ["ImageFrameSize"]
       42 GETIMPORT                        R4 K21 [UDim2.fromOffset]
       44 LOADN                            R5 100
       45 LOADN                            R6 98
       46 CALL                             R4 2 1
       47 SETTABLEKS                       R4 R3 K11 ["ImageSize"]
       49 GETIMPORT                        R4 K21 [UDim2.fromOffset]
       51 LOADN                            R5 120
       52 LOADN                            R6 22
       53 CALL                             R4 2 1
       54 SETTABLEKS                       R4 R3 K12 ["TextLabelSize"]
       56 GETTABLEKS                       R4 R2 K25 ["Button"]
       58 SETTABLEKS                       R4 R3 K13 ["ButtonBackgroundColor"]
       60 GETTABLEKS                       R4 R2 K26 ["ButtonHover"]
       62 SETTABLEKS                       R4 R3 K14 ["ButtonPressedColor"]
       64 GETTABLEKS                       R4 R2 K27 ["CategoryItem"]
       66 SETTABLEKS                       R4 R3 K17 ["ImageBackgroundColor"]
       68 RETURN                           R3 1
