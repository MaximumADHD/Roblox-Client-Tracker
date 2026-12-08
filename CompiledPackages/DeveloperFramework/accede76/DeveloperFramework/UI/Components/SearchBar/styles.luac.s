MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K7 ["Styling"]
       13 GETTABLEKS                       R2 R2 K8 ["createStyleRule"]
       15 CALL                             R1 1 1
       16 MOVE                             R2 R1
       17 LOADK                            R3 K9 [".Component-SearchBar"]
       18 NEWTABLE                         R4 0 0
       20 NEWTABLE                         R5 0 2
       22 MOVE                             R6 R1
       23 LOADK                            R7 K10 ["> .Input > .Buttons"]
       24 DUPTABLE                         R8 K13 [{"AnchorPoint", "Position"}]
       25 GETIMPORT                        R9 K16 [Vector2.new]
       27 LOADN                            R10 1
       28 LOADN                            R11 0
       29 CALL                             R9 2 1
       30 SETTABLEKS                       R9 R8 K11 ["AnchorPoint"]
       32 GETIMPORT                        R9 K19 [UDim2.fromScale]
       34 LOADN                            R10 1
       35 LOADN                            R11 0
       36 CALL                             R9 2 1
       37 SETTABLEKS                       R9 R8 K12 ["Position"]
       39 NEWTABLE                         R9 0 3
       41 MOVE                             R10 R1
       42 LOADK                            R11 K20 ["> .ClearButton >> ImageLabel"]
       43 DUPTABLE                         R12 K24 [{["Image"] = "rbxasset://textures/DeveloperFramework/StudioTheme/clear.png", ["Size"]}]
       44 GETIMPORT                        R13 K26 [UDim2.fromOffset]
       46 LOADN                            R14 12
       47 LOADN                            R15 12
       48 CALL                             R13 2 1
       49 SETTABLEKS                       R13 R12 K23 ["Size"]
       51 CALL                             R10 2 1
       52 MOVE                             R11 R1
       53 LOADK                            R12 K27 ["> .SearchButton >> ImageLabel"]
       54 DUPTABLE                         R13 K29 [{["Image"] = "$SearchIcon", ["Size"]}]
       55 GETIMPORT                        R14 K26 [UDim2.fromOffset]
       57 LOADN                            R15 13
       58 LOADN                            R16 13
       59 CALL                             R14 2 1
       60 SETTABLEKS                       R14 R13 K23 ["Size"]
       62 CALL                             R11 2 1
       63 MOVE                             R12 R1
       64 LOADK                            R13 K30 ["> .FilterButton >> ImageLabel"]
       65 NEWTABLE                         R14 0 0
       67 CALL                             R12 2 -1
       68 SETLIST                          R9 R10 -1 [1]
       70 CALL                             R6 3 1
       71 MOVE                             R7 R1
       72 LOADK                            R8 K31 ["> .Input > .SearchIcon"]
       73 DUPTABLE                         R9 K32 [{["Image"] = "$SearchIcon"}]
       74 CALL                             R7 2 -1
       75 SETLIST                          R5 R6 -1 [1]
       77 NEWTABLE                         R6 0 0
       79 CALL                             R2 4 -1
       80 RETURN                           R2 -1
