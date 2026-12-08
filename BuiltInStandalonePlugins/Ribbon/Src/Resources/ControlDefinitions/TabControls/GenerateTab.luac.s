MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["deepFreeze"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Types"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K11 [game]
       25 LOADK                            R5 K12 ["RibbonEnableGenerateTabSceneGenButton"]
       26 LOADB                            R6 0
       27 NAMECALL                         R3 R3 K13 ["DefineFastFlag"]
       29 CALL                             R3 3 0
       30 GETIMPORT                        R3 K11 [game]
       32 LOADK                            R5 K14 ["RibbonEnableGenerateTabSeparator"]
       33 LOADB                            R6 0
       34 NAMECALL                         R3 R3 K13 ["DefineFastFlag"]
       36 CALL                             R3 3 0
       37 GETIMPORT                        R3 K11 [game]
       39 LOADK                            R5 K15 ["RibbonEnableGenerateTabRestyleButton"]
       40 LOADB                            R6 0
       41 NAMECALL                         R3 R3 K13 ["DefineFastFlag"]
       43 CALL                             R3 3 0
       44 DUPTABLE                         R3 K19 [{["Name"] = "Generate", ["Controls"]}]
       45 NEWTABLE                         R4 0 6
       47 DUPTABLE                         R5 K25 [{["Id"] = "Generate", ["Type"] = "IconButton", ["Action"], ["FastFlag"]}]
       48 DUPTABLE                         R6 K33 [{["PluginId"] = "Gen3d", ["DataModel"] = "Standalone", ["ItemId"] = "Generate", ["Category"] = "Actions"}]
       49 SETTABLEKS                       R6 R5 K23 ["Action"]
       51 DUPTABLE                         R6 K35 [{"EnableIfAll"}]
       52 NEWTABLE                         R7 0 1
       54 LOADK                            R8 K36 ["RibbonEnableGenerateTab"]
       55 SETLIST                          R7 R8 1 [1]
       57 SETTABLEKS                       R7 R6 K34 ["EnableIfAll"]
       59 SETTABLEKS                       R6 R5 K24 ["FastFlag"]
       61 DUPTABLE                         R6 K38 [{["Id"] = "SceneGen", ["Type"] = "IconButton", ["Action"], ["FastFlag"]}]
       62 DUPTABLE                         R7 K40 [{["PluginId"] = "Gen3d", ["DataModel"] = "Standalone", ["ItemId"] = "ToggleSceneGen", ["Category"] = "Actions"}]
       63 SETTABLEKS                       R7 R6 K23 ["Action"]
       65 DUPTABLE                         R7 K35 [{"EnableIfAll"}]
       66 NEWTABLE                         R8 0 2
       68 LOADK                            R9 K36 ["RibbonEnableGenerateTab"]
       69 LOADK                            R10 K12 ["RibbonEnableGenerateTabSceneGenButton"]
       70 SETLIST                          R8 R9 2 [1]
       72 SETTABLEKS                       R8 R7 K34 ["EnableIfAll"]
       74 SETTABLEKS                       R7 R6 K24 ["FastFlag"]
       76 DUPTABLE                         R7 K44 [{["Size"] = "Large", ["Type"] = "Separator", ["FastFlag"]}]
       77 DUPTABLE                         R8 K35 [{"EnableIfAll"}]
       78 NEWTABLE                         R9 0 2
       80 LOADK                            R10 K36 ["RibbonEnableGenerateTab"]
       81 LOADK                            R11 K14 ["RibbonEnableGenerateTabSeparator"]
       82 SETLIST                          R9 R10 2 [1]
       84 SETTABLEKS                       R9 R8 K34 ["EnableIfAll"]
       86 SETTABLEKS                       R8 R7 K24 ["FastFlag"]
       88 DUPTABLE                         R8 K46 [{["Id"] = "Segment", ["Type"] = "IconButton", ["Action"], ["FastFlag"]}]
       89 DUPTABLE                         R9 K47 [{["PluginId"] = "Gen3d", ["DataModel"] = "Standalone", ["ItemId"] = "Segment", ["Category"] = "Actions"}]
       90 SETTABLEKS                       R9 R8 K23 ["Action"]
       92 DUPTABLE                         R9 K35 [{"EnableIfAll"}]
       93 NEWTABLE                         R10 0 1
       95 LOADK                            R11 K36 ["RibbonEnableGenerateTab"]
       96 SETLIST                          R10 R11 1 [1]
       98 SETTABLEKS                       R10 R9 K34 ["EnableIfAll"]
      100 SETTABLEKS                       R9 R8 K24 ["FastFlag"]
      102 DUPTABLE                         R9 K49 [{["Id"] = "Restyle", ["Type"] = "IconButton", ["Action"], ["FastFlag"]}]
      103 DUPTABLE                         R10 K51 [{["PluginId"] = "Gen3d", ["DataModel"] = "Standalone", ["ItemId"] = "Toggle", ["Category"] = "Actions"}]
      104 SETTABLEKS                       R10 R9 K23 ["Action"]
      106 DUPTABLE                         R10 K35 [{"EnableIfAll"}]
      107 NEWTABLE                         R11 0 2
      109 LOADK                            R12 K36 ["RibbonEnableGenerateTab"]
      110 LOADK                            R13 K15 ["RibbonEnableGenerateTabRestyleButton"]
      111 SETLIST                          R11 R12 2 [1]
      113 SETTABLEKS                       R11 R10 K34 ["EnableIfAll"]
      115 SETTABLEKS                       R10 R9 K24 ["FastFlag"]
      117 DUPTABLE                         R10 K53 [{["Id"] = "UpRezz", ["Type"] = "IconButton", ["Action"], ["FastFlag"]}]
      118 DUPTABLE                         R11 K54 [{["PluginId"] = "Gen3d", ["DataModel"] = "Standalone", ["ItemId"] = "UpRezz", ["Category"] = "Actions"}]
      119 SETTABLEKS                       R11 R10 K23 ["Action"]
      121 DUPTABLE                         R11 K35 [{"EnableIfAll"}]
      122 NEWTABLE                         R12 0 1
      124 LOADK                            R13 K36 ["RibbonEnableGenerateTab"]
      125 SETLIST                          R12 R13 1 [1]
      127 SETTABLEKS                       R12 R11 K34 ["EnableIfAll"]
      129 SETTABLEKS                       R11 R10 K24 ["FastFlag"]
      131 SETLIST                          R4 R5 6 [1]
      133 SETTABLEKS                       R4 R3 K18 ["Controls"]
      135 MOVE                             R4 R1
      136 MOVE                             R5 R3
      137 CALL                             R4 1 -1
      138 RETURN                           R4 -1
