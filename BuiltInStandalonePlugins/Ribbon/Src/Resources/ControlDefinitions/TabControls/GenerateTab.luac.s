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
       23 DUPTABLE                         R3 K13 [{["Name"] = "Generate", ["Controls"]}]
       24 NEWTABLE                         R4 0 6
       26 DUPTABLE                         R5 K19 [{["Id"] = "Generate", ["Type"] = "IconButton", ["Action"], ["FastFlag"]}]
       27 DUPTABLE                         R6 K27 [{["PluginId"] = "Gen3d", ["DataModel"] = "Standalone", ["ItemId"] = "Generate", ["Category"] = "Actions"}]
       28 SETTABLEKS                       R6 R5 K17 ["Action"]
       30 DUPTABLE                         R6 K29 [{"EnableIfAll"}]
       31 NEWTABLE                         R7 0 1
       33 LOADK                            R8 K30 ["RibbonEnableGenerateTab"]
       34 SETLIST                          R7 R8 1 [1]
       36 SETTABLEKS                       R7 R6 K28 ["EnableIfAll"]
       38 SETTABLEKS                       R6 R5 K18 ["FastFlag"]
       40 DUPTABLE                         R6 K32 [{["Id"] = "SceneGen", ["Type"] = "IconButton", ["Action"], ["FastFlag"]}]
       41 DUPTABLE                         R7 K33 [{["PluginId"] = "Gen3d", ["DataModel"] = "Standalone", ["ItemId"] = "SceneGen", ["Category"] = "Actions"}]
       42 SETTABLEKS                       R7 R6 K17 ["Action"]
       44 DUPTABLE                         R7 K29 [{"EnableIfAll"}]
       45 NEWTABLE                         R8 0 2
       47 LOADK                            R9 K30 ["RibbonEnableGenerateTab"]
       48 LOADK                            R10 K34 ["RibbonEnableSceneGenButton"]
       49 SETLIST                          R8 R9 2 [1]
       51 SETTABLEKS                       R8 R7 K28 ["EnableIfAll"]
       53 SETTABLEKS                       R7 R6 K18 ["FastFlag"]
       55 DUPTABLE                         R7 K38 [{["Size"] = "Large", ["Type"] = "Separator", ["FastFlag"]}]
       56 DUPTABLE                         R8 K29 [{"EnableIfAll"}]
       57 NEWTABLE                         R9 0 2
       59 LOADK                            R10 K30 ["RibbonEnableGenerateTab"]
       60 LOADK                            R11 K39 ["RibbonEnableGenerateTabSeparator"]
       61 SETLIST                          R9 R10 2 [1]
       63 SETTABLEKS                       R9 R8 K28 ["EnableIfAll"]
       65 SETTABLEKS                       R8 R7 K18 ["FastFlag"]
       67 DUPTABLE                         R8 K41 [{["Id"] = "Segment", ["Type"] = "IconButton", ["Action"], ["FastFlag"]}]
       68 DUPTABLE                         R9 K42 [{["PluginId"] = "Gen3d", ["DataModel"] = "Standalone", ["ItemId"] = "Segment", ["Category"] = "Actions"}]
       69 SETTABLEKS                       R9 R8 K17 ["Action"]
       71 DUPTABLE                         R9 K29 [{"EnableIfAll"}]
       72 NEWTABLE                         R10 0 1
       74 LOADK                            R11 K30 ["RibbonEnableGenerateTab"]
       75 SETLIST                          R10 R11 1 [1]
       77 SETTABLEKS                       R10 R9 K28 ["EnableIfAll"]
       79 SETTABLEKS                       R9 R8 K18 ["FastFlag"]
       81 DUPTABLE                         R9 K44 [{["Id"] = "Restyle", ["Type"] = "IconButton", ["Action"], ["FastFlag"]}]
       82 DUPTABLE                         R10 K45 [{["PluginId"] = "Gen3d", ["DataModel"] = "Standalone", ["ItemId"] = "Restyle", ["Category"] = "Actions"}]
       83 SETTABLEKS                       R10 R9 K17 ["Action"]
       85 DUPTABLE                         R10 K29 [{"EnableIfAll"}]
       86 NEWTABLE                         R11 0 1
       88 LOADK                            R12 K30 ["RibbonEnableGenerateTab"]
       89 SETLIST                          R11 R12 1 [1]
       91 SETTABLEKS                       R11 R10 K28 ["EnableIfAll"]
       93 SETTABLEKS                       R10 R9 K18 ["FastFlag"]
       95 DUPTABLE                         R10 K47 [{["Id"] = "UpRezz", ["Type"] = "IconButton", ["Action"], ["FastFlag"]}]
       96 DUPTABLE                         R11 K48 [{["PluginId"] = "Gen3d", ["DataModel"] = "Standalone", ["ItemId"] = "UpRezz", ["Category"] = "Actions"}]
       97 SETTABLEKS                       R11 R10 K17 ["Action"]
       99 DUPTABLE                         R11 K29 [{"EnableIfAll"}]
      100 NEWTABLE                         R12 0 1
      102 LOADK                            R13 K30 ["RibbonEnableGenerateTab"]
      103 SETLIST                          R12 R13 1 [1]
      105 SETTABLEKS                       R12 R11 K28 ["EnableIfAll"]
      107 SETTABLEKS                       R11 R10 K18 ["FastFlag"]
      109 SETLIST                          R4 R5 6 [1]
      111 SETTABLEKS                       R4 R3 K12 ["Controls"]
      113 MOVE                             R4 R1
      114 MOVE                             R5 R3
      115 CALL                             R4 1 -1
      116 RETURN                           R4 -1
