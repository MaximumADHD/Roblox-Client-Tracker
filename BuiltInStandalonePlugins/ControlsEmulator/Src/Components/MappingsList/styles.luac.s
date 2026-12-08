MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Framework"]
       17 CALL                             R1 1 1
       18 GETTABLEKS                       R2 R1 K7 ["Styling"]
       20 GETTABLEKS                       R2 R2 K8 ["createStyleRule"]
       22 MOVE                             R3 R2
       23 LOADK                            R4 K9 [".Component-MappingsList"]
       24 DUPTABLE                         R5 K14 [{"AutomaticSize", "Size", "AnchorPoint", "Position"}]
       25 GETIMPORT                        R6 K17 [Enum.AutomaticSize.Y]
       27 SETTABLEKS                       R6 R5 K10 ["AutomaticSize"]
       29 GETIMPORT                        R6 K20 [UDim2.fromOffset]
       31 LOADN                            R7 280
       32 LOADN                            R8 0
       33 CALL                             R6 2 1
       34 SETTABLEKS                       R6 R5 K11 ["Size"]
       36 GETIMPORT                        R6 K23 [Vector2.new]
       38 LOADN                            R7 1
       39 LOADN                            R8 0
       40 CALL                             R6 2 1
       41 SETTABLEKS                       R6 R5 K12 ["AnchorPoint"]
       43 GETIMPORT                        R6 K25 [UDim2.fromScale]
       45 LOADN                            R7 1
       46 LOADN                            R8 0
       47 CALL                             R6 2 1
       48 SETTABLEKS                       R6 R5 K13 ["Position"]
       50 NEWTABLE                         R6 0 2
       52 MOVE                             R7 R2
       53 LOADK                            R8 K26 ["::UIPadding"]
       54 DUPTABLE                         R9 K30 [{"PaddingTop", "PaddingBottom", "PaddingRight"}]
       55 GETIMPORT                        R10 K32 [UDim.new]
       57 LOADN                            R11 0
       58 LOADN                            R12 20
       59 CALL                             R10 2 1
       60 SETTABLEKS                       R10 R9 K27 ["PaddingTop"]
       62 GETIMPORT                        R10 K32 [UDim.new]
       64 LOADN                            R11 0
       65 LOADN                            R12 20
       66 CALL                             R10 2 1
       67 SETTABLEKS                       R10 R9 K28 ["PaddingBottom"]
       69 GETIMPORT                        R10 K32 [UDim.new]
       71 LOADN                            R11 0
       72 LOADN                            R12 20
       73 CALL                             R10 2 1
       74 SETTABLEKS                       R10 R9 K29 ["PaddingRight"]
       76 CALL                             R7 2 1
       77 MOVE                             R8 R2
       78 LOADK                            R9 K33 ["::UIListLayout"]
       79 DUPTABLE                         R10 K35 [{"Padding"}]
       80 GETIMPORT                        R11 K32 [UDim.new]
       82 LOADN                            R12 0
       83 LOADN                            R13 2
       84 CALL                             R11 2 1
       85 SETTABLEKS                       R11 R10 K34 ["Padding"]
       87 CALL                             R8 2 -1
       88 SETLIST                          R6 R7 -1 [1]
       90 CALL                             R3 3 -1
       91 RETURN                           R3 -1
