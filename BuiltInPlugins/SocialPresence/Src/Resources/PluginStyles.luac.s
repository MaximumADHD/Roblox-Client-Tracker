MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SocialPresence"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Styling"]
       16 GETTABLEKS                       R2 R2 K9 ["createStyleRule"]
       18 GETTABLEKS                       R3 R1 K8 ["Styling"]
       20 GETTABLEKS                       R3 R3 K10 ["createStyleSheet"]
       22 NEWTABLE                         R4 0 2
       24 MOVE                             R5 R2
       25 LOADK                            R6 K11 [".RibbonElement"]
       26 DUPTABLE                         R7 K15 [{["Size"], ["BackgroundTransparency"] = 1}]
       27 GETIMPORT                        R8 K18 [UDim2.fromOffset]
       29 LOADN                            R9 24
       30 LOADN                            R10 24
       31 CALL                             R8 2 1
       32 SETTABLEKS                       R8 R7 K12 ["Size"]
       34 NEWTABLE                         R8 0 1
       36 MOVE                             R9 R2
       37 LOADK                            R10 K19 ["::UICorner"]
       38 DUPTABLE                         R11 K21 [{"CornerRadius"}]
       39 GETIMPORT                        R12 K24 [UDim.new]
       41 LOADK                            R13 K25 [0.5]
       42 LOADN                            R14 0
       43 CALL                             R12 2 1
       44 SETTABLEKS                       R12 R11 K20 ["CornerRadius"]
       46 CALL                             R9 2 -1
       47 SETLIST                          R8 R9 -1 [1]
       49 CALL                             R5 3 1
       50 MOVE                             R6 R2
       51 LOADK                            R7 K26 [".Button"]
       52 DUPTABLE                         R8 K31 [{["AutoButtonColor"] = False, ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
       53 NEWTABLE                         R9 0 2
       55 MOVE                             R10 R2
       56 LOADK                            R11 K32 [":hover"]
       57 DUPTABLE                         R12 K35 [{["BackgroundColor3"] = "$BackgroundPaper", ["BackgroundTransparency"] = 0}]
       58 CALL                             R10 2 1
       59 MOVE                             R11 R2
       60 LOADK                            R12 K36 [":press"]
       61 DUPTABLE                         R13 K38 [{["BackgroundColor3"] = "$ActionActivated", ["BackgroundTransparency"] = 0}]
       62 CALL                             R11 2 -1
       63 SETLIST                          R9 R10 -1 [1]
       65 CALL                             R6 3 -1
       66 SETLIST                          R4 R5 -1 [1]
       68 NEWTABLE                         R5 0 0
       70 MOVE                             R6 R3
       71 LOADK                            R7 K2 ["SocialPresence"]
       72 MOVE                             R8 R4
       73 MOVE                             R9 R5
       74 CALL                             R6 3 -1
       75 RETURN                           R6 -1
