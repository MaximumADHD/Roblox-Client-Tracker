PROTO_0:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Plugin"]
        4 LOADK                            R7 K1 ["Toolbar"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_1:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Plugin"]
        4 LOADK                            R7 K1 ["Button"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_2:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Plugin"]
        4 LOADK                            R7 K1 ["Description"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_3:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Plugin"]
        4 LOADK                            R7 K1 ["Name"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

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
       25 LOADK                            R3 K9 ["EventEmulator"]
       26 GETTABLEKS                       R4 R0 K10 ["Src"]
       28 CALL                             R2 2 0
       29 GETTABLEKS                       R2 R1 K11 ["isCli"]
       31 CALL                             R2 0 1
       32 JUMPIFNOT                        R2 ; [+1]
       33 RETURN                           R0 0
       34 GETTABLEKS                       R2 R1 K12 ["hasInternalPermission"]
       36 CALL                             R2 0 1
       37 JUMPIF                           R2 ; [+1]
       38 RETURN                           R0 0
       39 GETIMPORT                        R2 K1 [require]
       41 GETTABLEKS                       R3 R0 K6 ["Packages"]
       43 GETTABLEKS                       R3 R3 K13 ["PluginLoader"]
       45 CALL                             R2 1 1
       46 GETTABLEKS                       R3 R2 K14 ["PluginLoaderBuilder"]
       48 GETTABLEKS                       R4 R0 K10 ["Src"]
       50 GETTABLEKS                       R4 R4 K15 ["Resources"]
       52 GETTABLEKS                       R4 R4 K16 ["Localization"]
       54 GETTABLEKS                       R4 R4 K17 ["SourceStrings"]
       56 GETTABLEKS                       R5 R0 K10 ["Src"]
       58 GETTABLEKS                       R5 R5 K15 ["Resources"]
       60 GETTABLEKS                       R5 R5 K16 ["Localization"]
       62 GETTABLEKS                       R5 R5 K18 ["LocalizedStrings"]
       64 DUPTABLE                         R6 K29 [{["plugin"], ["pluginName"] = "EventEmulator", ["translationResourceTable"], ["fallbackResourceTable"], ["overrideLocaleId"] = , ["localizationNamespace"] = , ["getToolbarName"], ["buttonInfo"], ["dockWidgetInfo"]}]
       65 GETIMPORT                        R7 K30 [plugin]
       67 SETTABLEKS                       R7 R6 K19 ["plugin"]
       69 SETTABLEKS                       R5 R6 K21 ["translationResourceTable"]
       71 SETTABLEKS                       R4 R6 K22 ["fallbackResourceTable"]
       73 DUPCLOSURE                       R7 K31 [PROTO_0]
       74 SETTABLEKS                       R7 R6 K26 ["getToolbarName"]
       76 DUPTABLE                         R7 K39 [{["getName"], ["getDescription"], ["icon"] = "rbxasset://textures/GameSettings/ToolbarIcon.png", ["text"] = , ["clickableWhenViewportHidden"] = True}]
       77 DUPCLOSURE                       R8 K40 [PROTO_1]
       78 SETTABLEKS                       R8 R7 K32 ["getName"]
       80 DUPCLOSURE                       R8 K41 [PROTO_2]
       81 SETTABLEKS                       R8 R7 K33 ["getDescription"]
       83 SETTABLEKS                       R7 R6 K27 ["buttonInfo"]
       85 DUPTABLE                         R7 K46 [{["id"] = "EventEmulator", ["dockWidgetPluginGuiInfo"], ["getDockTitle"], ["zIndexBehavior"]}]
       86 GETIMPORT                        R8 K49 [DockWidgetPluginGuiInfo.new]
       88 GETIMPORT                        R9 K53 [Enum.InitialDockState.Left]
       90 LOADB                            R10 0
       91 LOADB                            R11 0
       92 LOADN                            R12 310
       93 LOADN                            R13 225
       94 LOADN                            R14 310
       95 LOADN                            R15 225
       96 CALL                             R8 7 1
       97 SETTABLEKS                       R8 R7 K43 ["dockWidgetPluginGuiInfo"]
       99 DUPCLOSURE                       R8 K54 [PROTO_3]
      100 SETTABLEKS                       R8 R7 K44 ["getDockTitle"]
      102 GETIMPORT                        R8 K57 [Enum.ZIndexBehavior.Sibling]
      104 SETTABLEKS                       R8 R7 K45 ["zIndexBehavior"]
      106 SETTABLEKS                       R7 R6 K28 ["dockWidgetInfo"]
      108 GETTABLEKS                       R7 R3 K58 ["build"]
      110 MOVE                             R8 R6
      111 CALL                             R7 1 1
      112 GETTABLEKS                       R8 R7 K59 ["pluginLoader"]
      114 NAMECALL                         R8 R8 K60 ["waitForUserInteraction"]
      116 CALL                             R8 1 1
      117 JUMPIF                           R8 ; [+1]
      118 RETURN                           R0 0
      119 GETIMPORT                        R9 K1 [require]
      121 GETIMPORT                        R10 K3 [script]
      123 GETTABLEKS                       R10 R10 K4 ["Parent"]
      125 GETTABLEKS                       R10 R10 K61 ["main"]
      127 CALL                             R9 1 1
      128 MOVE                             R10 R9
      129 GETIMPORT                        R11 K30 [plugin]
      131 MOVE                             R12 R7
      132 CALL                             R10 2 0
      133 RETURN                           R0 0
