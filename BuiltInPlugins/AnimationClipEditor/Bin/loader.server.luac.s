PROTO_0:
        0 LOADK                            R3 K0 ["Animations"]
        1 RETURN                           R3 1

PROTO_1:
        0 LOADK                            R3 K0 ["Animation Editor"]
        1 RETURN                           R3 1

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
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["DebugFlags"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K9 ["RunUnitTests"]
       18 CALL                             R2 0 1
       19 JUMPIFNOT                        R2 ; [+1]
       20 RETURN                           R0 0
       21 GETIMPORT                        R2 K5 [require]
       23 GETTABLEKS                       R3 R0 K6 ["Src"]
       25 GETTABLEKS                       R3 R3 K7 ["Util"]
       27 GETTABLEKS                       R3 R3 K10 ["Constants"]
       29 CALL                             R2 1 1
       30 GETTABLEKS                       R3 R0 K6 ["Src"]
       32 GETTABLEKS                       R3 R3 K11 ["Resources"]
       34 GETTABLEKS                       R3 R3 K12 ["SourceStrings"]
       36 GETTABLEKS                       R4 R0 K6 ["Src"]
       38 GETTABLEKS                       R4 R4 K11 ["Resources"]
       40 GETTABLEKS                       R4 R4 K13 ["LocalizedStrings"]
       42 GETIMPORT                        R5 K5 [require]
       44 GETTABLEKS                       R6 R0 K14 ["Packages"]
       46 GETTABLEKS                       R6 R6 K15 ["PluginLoader"]
       48 CALL                             R5 1 1
       49 GETTABLEKS                       R6 R5 K16 ["PluginLoaderBuilder"]
       51 DUPTABLE                         R7 K27 [{["plugin"], ["pluginName"], ["translationResourceTable"], ["fallbackResourceTable"], ["overrideLocaleId"] = , ["localizationNamespace"] = , ["getToolbarName"], ["buttonInfo"], ["dockWidgetInfo"]}]
       52 GETIMPORT                        R8 K28 [plugin]
       54 SETTABLEKS                       R8 R7 K17 ["plugin"]
       56 GETTABLEKS                       R8 R2 K29 ["PLUGIN_NAME"]
       58 SETTABLEKS                       R8 R7 K18 ["pluginName"]
       60 SETTABLEKS                       R4 R7 K19 ["translationResourceTable"]
       62 SETTABLEKS                       R3 R7 K20 ["fallbackResourceTable"]
       64 DUPCLOSURE                       R8 K30 [PROTO_0]
       65 SETTABLEKS                       R8 R7 K24 ["getToolbarName"]
       67 DUPTABLE                         R8 K35 [{["getName"], ["getDescription"], ["icon"], ["text"] = }]
       68 DUPCLOSURE                       R9 K36 [PROTO_1]
       69 SETTABLEKS                       R9 R8 K31 ["getName"]
       71 DUPCLOSURE                       R9 K37 [PROTO_2]
       72 SETTABLEKS                       R9 R8 K32 ["getDescription"]
       74 GETTABLEKS                       R9 R2 K38 ["PLUGIN_ICON"]
       76 SETTABLEKS                       R9 R8 K33 ["icon"]
       78 SETTABLEKS                       R8 R7 K25 ["buttonInfo"]
       80 DUPTABLE                         R8 K44 [{["id"] = "AnimationClipEditor", ["dockWidgetPluginGuiInfo"], ["getDockTitle"], ["name"] = "AnimationClipEditor", ["zIndexBehavior"]}]
       81 GETIMPORT                        R9 K47 [DockWidgetPluginGuiInfo.new]
       83 GETIMPORT                        R10 K51 [Enum.InitialDockState.Bottom]
       85 LOADB                            R11 0
       86 LOADB                            R12 1
       87 GETTABLEKS                       R13 R2 K52 ["MAIN_FLOATING_SIZE"]
       89 GETTABLEKS                       R13 R13 K53 ["X"]
       91 GETTABLEKS                       R14 R2 K52 ["MAIN_FLOATING_SIZE"]
       93 GETTABLEKS                       R14 R14 K54 ["Y"]
       95 GETTABLEKS                       R15 R2 K55 ["MAIN_MINIMUM_SIZE"]
       97 GETTABLEKS                       R15 R15 K53 ["X"]
       99 GETTABLEKS                       R16 R2 K55 ["MAIN_MINIMUM_SIZE"]
      101 GETTABLEKS                       R16 R16 K54 ["Y"]
      103 CALL                             R9 7 1
      104 SETTABLEKS                       R9 R8 K40 ["dockWidgetPluginGuiInfo"]
      106 DUPCLOSURE                       R9 K56 [PROTO_3]
      107 SETTABLEKS                       R9 R8 K41 ["getDockTitle"]
      109 GETIMPORT                        R9 K59 [Enum.ZIndexBehavior.Sibling]
      111 SETTABLEKS                       R9 R8 K43 ["zIndexBehavior"]
      113 SETTABLEKS                       R8 R7 K26 ["dockWidgetInfo"]
      115 GETTABLEKS                       R8 R6 K60 ["build"]
      117 MOVE                             R9 R7
      118 CALL                             R8 1 1
      119 GETTABLEKS                       R9 R8 K61 ["pluginLoader"]
      121 NAMECALL                         R9 R9 K62 ["waitForUserInteraction"]
      123 CALL                             R9 1 1
      124 JUMPIF                           R9 ; [+1]
      125 RETURN                           R0 0
      126 GETIMPORT                        R10 K5 [require]
      128 GETIMPORT                        R11 K1 [script]
      130 GETTABLEKS                       R11 R11 K63 ["Parent"]
      132 GETTABLEKS                       R11 R11 K64 ["main"]
      134 CALL                             R10 1 1
      135 MOVE                             R11 R10
      136 GETIMPORT                        R12 K28 [plugin]
      138 MOVE                             R13 R8
      139 CALL                             R11 2 0
      140 RETURN                           R0 0
