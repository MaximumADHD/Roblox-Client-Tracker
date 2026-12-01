PROTO_0:
        0 GETUPVAL                         R3 0
        1 RETURN                           R3 1

PROTO_1:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Plugin"]
        4 LOADK                            R7 K1 ["Description"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_2:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Plugin"]
        4 LOADK                            R7 K1 ["Button"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 RETURN                           R3 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["DataModelSessionStarted"]
        5 RETURN                           R0 1

PROTO_5:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Plugin"]
        4 LOADK                            R7 K1 ["Name"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Name"]
        3 SETTABLEKS                       R2 R0 K0 ["Name"]
        5 DUPTABLE                         R2 K8 [{["getName"], ["getDescription"], ["icon"], ["text"], ["clickableWhenViewportHidden"], ["enabled"] = False}]
        6 DUPCLOSURE                       R3 K9 [PROTO_0]
        7 CAPTURE                          UPVAL U1
        8 SETTABLEKS                       R3 R2 K1 ["getName"]
       10 DUPCLOSURE                       R3 K10 [PROTO_1]
       11 SETTABLEKS                       R3 R2 K2 ["getDescription"]
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K11 ["BUTTON_ICON"]
       16 SETTABLEKS                       R3 R2 K3 ["icon"]
       18 DUPCLOSURE                       R3 K12 [PROTO_2]
       19 SETTABLEKS                       R3 R2 K4 ["text"]
       21 GETUPVAL                         R3 2
       22 GETTABLEKS                       R3 R3 K13 ["CLICKABLE_WHEN_VIEWPORT_HIDDEN"]
       24 SETTABLEKS                       R3 R2 K5 ["clickableWhenViewportHidden"]
       26 GETTABLEKS                       R3 R0 K14 ["MultipleDocumentInterfaceInstance"]
       28 DUPTABLE                         R4 K23 [{["plugin"], ["pluginName"] = "ControlsEmulator", ["translationResourceTable"], ["fallbackResourceTable"], ["getToolbarName"], ["buttonInfo"], ["extraTriggers"]}]
       29 SETTABLEKS                       R0 R4 K15 ["plugin"]
       31 GETUPVAL                         R5 3
       32 SETTABLEKS                       R5 R4 K18 ["translationResourceTable"]
       34 GETUPVAL                         R5 4
       35 SETTABLEKS                       R5 R4 K19 ["fallbackResourceTable"]
       37 DUPCLOSURE                       R5 K24 [PROTO_3]
       38 CAPTURE                          UPVAL U5
       39 SETTABLEKS                       R5 R4 K20 ["getToolbarName"]
       41 SETTABLEKS                       R2 R4 K21 ["buttonInfo"]
       43 DUPTABLE                         R5 K26 [{"SessionStarted"}]
       44 NEWCLOSURE                       R6 P4
       45 CAPTURE                          VAL R3
       46 SETTABLEKS                       R6 R5 K25 ["SessionStarted"]
       48 SETTABLEKS                       R5 R4 K22 ["extraTriggers"]
       50 GETIMPORT                        R5 K28 [game]
       52 LOADK                            R7 K29 ["RunService"]
       53 NAMECALL                         R5 R5 K30 ["GetService"]
       55 CALL                             R5 2 1
       56 GETUPVAL                         R7 6
       57 GETTABLEKS                       R7 R7 K31 ["get"]
       59 CALL                             R7 0 1
       60 GETUPVAL                         R8 6
       61 GETTABLEKS                       R8 R8 K32 ["Standalone"]
       63 JUMPIFEQ                         R7 R8 ; [+2]
       65 LOADB                            R6 0 +1
       66 LOADB                            R6 1
       67 NAMECALL                         R7 R5 K33 ["IsEdit"]
       69 CALL                             R7 1 1
       70 JUMPIF                           R6 ; [+1]
       71 JUMPIFNOT                        R7 ; [+42]
       72 LOADB                            R8 1
       73 SETTABLEKS                       R8 R2 K6 ["enabled"]
       75 DUPTABLE                         R8 K38 [{"id", "dockWidgetPluginGuiInfo", "getDockTitle", "zIndexBehavior"}]
       76 GETUPVAL                         R9 2
       77 GETTABLEKS                       R9 R9 K39 ["DOCK_WIDGET_ID"]
       79 SETTABLEKS                       R9 R8 K34 ["id"]
       81 GETUPVAL                         R9 2
       82 GETTABLEKS                       R9 R9 K40 ["newDockWidgetGuiInfo"]
       84 CALL                             R9 0 1
       85 SETTABLEKS                       R9 R8 K35 ["dockWidgetPluginGuiInfo"]
       87 DUPCLOSURE                       R9 K41 [PROTO_5]
       88 SETTABLEKS                       R9 R8 K36 ["getDockTitle"]
       90 GETUPVAL                         R9 2
       91 GETTABLEKS                       R9 R9 K42 ["Z_INDEX_BEHAVIOR"]
       93 SETTABLEKS                       R9 R8 K37 ["zIndexBehavior"]
       95 SETTABLEKS                       R8 R4 K43 ["dockWidgetInfo"]
       97 GETUPVAL                         R8 7
       98 GETTABLEKS                       R8 R8 K44 ["build"]
      100 MOVE                             R9 R4
      101 CALL                             R8 1 1
      102 GETTABLEKS                       R9 R8 K45 ["pluginLoader"]
      104 NAMECALL                         R9 R9 K46 ["waitForUserInteraction"]
      106 CALL                             R9 1 1
      107 JUMPIF                           R9 ; [+1]
      108 RETURN                           R0 0
      109 MOVE                             R10 R1
      110 MOVE                             R11 R0
      111 MOVE                             R12 R8
      112 CALL                             R10 2 0
      113 RETURN                           R0 0
      114 GETUPVAL                         R8 7
      115 GETTABLEKS                       R8 R8 K44 ["build"]
      117 MOVE                             R9 R4
      118 CALL                             R8 1 0
      119 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ControlsEmulator"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["PluginLoader"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["PluginLoaderBuilder"]
       16 GETTABLEKS                       R3 R0 K9 ["Src"]
       18 GETTABLEKS                       R3 R3 K10 ["Resources"]
       20 GETTABLEKS                       R3 R3 K11 ["Localization"]
       22 GETTABLEKS                       R3 R3 K12 ["SourceStrings"]
       24 GETTABLEKS                       R4 R0 K9 ["Src"]
       26 GETTABLEKS                       R4 R4 K10 ["Resources"]
       28 GETTABLEKS                       R4 R4 K11 ["Localization"]
       30 GETTABLEKS                       R4 R4 K13 ["LocalizedStrings"]
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K14 ["Bin"]
       36 GETTABLEKS                       R6 R6 K15 ["Common"]
       38 GETTABLEKS                       R6 R6 K16 ["pluginType"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K14 ["Bin"]
       45 GETTABLEKS                       R7 R7 K15 ["Common"]
       47 GETTABLEKS                       R7 R7 K17 ["preinitConstants"]
       49 CALL                             R6 1 1
       50 GETTABLEKS                       R7 R6 K18 ["BUTTON_NAME"]
       52 GETTABLEKS                       R8 R6 K19 ["TOOLBAR_NAME"]
       54 DUPCLOSURE                       R9 K20 [PROTO_6]
       55 CAPTURE                          VAL R0
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R6
       58 CAPTURE                          VAL R4
       59 CAPTURE                          VAL R3
       60 CAPTURE                          VAL R8
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R2
       63 RETURN                           R9 1
