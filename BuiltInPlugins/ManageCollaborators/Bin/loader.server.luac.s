MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["defineLuaFlags"]
        9 CALL                             R0 1 0
       10 GETIMPORT                        R0 K3 [script]
       12 GETTABLEKS                       R0 R0 K4 ["Parent"]
       14 GETTABLEKS                       R0 R0 K4 ["Parent"]
       16 GETIMPORT                        R1 K1 [require]
       18 GETTABLEKS                       R2 R0 K6 ["Packages"]
       20 GETTABLEKS                       R2 R2 K7 ["TestLoader"]
       22 CALL                             R1 1 1
       23 GETTABLEKS                       R2 R1 K8 ["launch"]
       25 LOADK                            R3 K9 ["ManageCollaborators"]
       26 GETTABLEKS                       R4 R0 K10 ["Src"]
       28 CALL                             R2 2 0
       29 GETTABLEKS                       R2 R1 K11 ["isCli"]
       31 CALL                             R2 0 1
       32 JUMPIFNOT                        R2 ; [+1]
       33 RETURN                           R0 0
       34 GETIMPORT                        R2 K13 [game]
       36 LOADK                            R4 K14 ["ImprovePluginSpeed_ManageCollaborators"]
       37 NAMECALL                         R2 R2 K15 ["GetFastFlag"]
       39 CALL                             R2 2 1
       40 JUMPIF                           R2 ; [+1]
       41 RETURN                           R0 0
       42 GETIMPORT                        R2 K1 [require]
       44 GETTABLEKS                       R3 R0 K10 ["Src"]
       46 GETTABLEKS                       R3 R3 K16 ["Util"]
       48 GETTABLEKS                       R3 R3 K17 ["DebugFlags"]
       50 CALL                             R2 1 1
       51 GETTABLEKS                       R3 R2 K18 ["RunningUnderCLI"]
       53 CALL                             R3 0 1
       54 JUMPIFNOT                        R3 ; [+1]
       55 RETURN                           R0 0
       56 GETIMPORT                        R3 K1 [require]
       58 GETTABLEKS                       R4 R0 K6 ["Packages"]
       60 GETTABLEKS                       R4 R4 K19 ["PluginLoader"]
       62 CALL                             R3 1 1
       63 GETTABLEKS                       R4 R3 K20 ["PluginLoaderBuilder"]
       65 GETTABLEKS                       R5 R0 K10 ["Src"]
       67 GETTABLEKS                       R5 R5 K21 ["Resources"]
       69 GETTABLEKS                       R5 R5 K22 ["Localization"]
       71 GETTABLEKS                       R5 R5 K23 ["SourceStrings"]
       73 GETTABLEKS                       R6 R0 K10 ["Src"]
       75 GETTABLEKS                       R6 R6 K21 ["Resources"]
       77 GETTABLEKS                       R6 R6 K22 ["Localization"]
       79 GETTABLEKS                       R6 R6 K24 ["LocalizedStrings"]
       81 DUPTABLE                         R7 K37 [{["plugin"], ["pluginName"] = "ManageCollaborators", ["translationResourceTable"], ["fallbackResourceTable"], ["overrideLocaleId"] = , ["localizationNamespace"] = , ["noToolbar"] = True, ["getToolbarName"] = , ["buttonInfo"] = , ["dockWidgetInfo"] = }]
       82 GETIMPORT                        R8 K38 [plugin]
       84 SETTABLEKS                       R8 R7 K25 ["plugin"]
       86 SETTABLEKS                       R6 R7 K27 ["translationResourceTable"]
       88 SETTABLEKS                       R5 R7 K28 ["fallbackResourceTable"]
       90 GETTABLEKS                       R8 R4 K39 ["build"]
       92 MOVE                             R9 R7
       93 CALL                             R8 1 1
       94 GETTABLEKS                       R9 R8 K40 ["pluginLoader"]
       96 NAMECALL                         R9 R9 K41 ["waitForUserInteraction"]
       98 CALL                             R9 1 0
       99 GETIMPORT                        R9 K1 [require]
      101 GETIMPORT                        R10 K3 [script]
      103 GETTABLEKS                       R10 R10 K4 ["Parent"]
      105 GETTABLEKS                       R10 R10 K42 ["main"]
      107 CALL                             R9 1 1
      108 MOVE                             R10 R9
      109 GETIMPORT                        R11 K38 [plugin]
      111 MOVE                             R12 R8
      112 CALL                             R10 2 0
      113 RETURN                           R0 0
