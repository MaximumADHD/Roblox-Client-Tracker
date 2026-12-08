PROTO_0:
        0 LOADK                            R0 K0 ["draftsToolbar"]
        1 RETURN                           R0 1

PROTO_1:
        0 LOADK                            R0 K0 ["draftsButton"]
        1 RETURN                           R0 1

PROTO_2:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Meta"]
        4 LOADK                            R7 K1 ["PluginButtonTooltip"]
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
       25 LOADK                            R3 K9 ["DraftsWidget"]
       26 GETTABLEKS                       R4 R0 K10 ["Src"]
       28 CALL                             R2 2 0
       29 GETTABLEKS                       R2 R1 K11 ["isCli"]
       31 CALL                             R2 0 1
       32 JUMPIFNOT                        R2 ; [+1]
       33 RETURN                           R0 0
       34 GETIMPORT                        R2 K1 [require]
       36 GETIMPORT                        R3 K3 [script]
       38 GETTABLEKS                       R3 R3 K4 ["Parent"]
       40 GETTABLEKS                       R3 R3 K12 ["main"]
       42 CALL                             R2 1 1
       43 GETIMPORT                        R3 K14 [game]
       45 LOADK                            R5 K15 ["RunService"]
       46 NAMECALL                         R3 R3 K16 ["GetService"]
       48 CALL                             R3 2 1
       49 NAMECALL                         R4 R3 K17 ["IsEdit"]
       51 CALL                             R4 1 1
       52 JUMPIFNOT                        R4 ; [+5]
       53 MOVE                             R4 R2
       54 GETIMPORT                        R5 K19 [plugin]
       56 CALL                             R4 1 0
       57 RETURN                           R0 0
       58 GETIMPORT                        R4 K1 [require]
       60 GETTABLEKS                       R5 R0 K6 ["Packages"]
       62 GETTABLEKS                       R5 R5 K20 ["PluginLoader"]
       64 CALL                             R4 1 1
       65 GETTABLEKS                       R5 R4 K21 ["PluginLoaderBuilder"]
       67 GETTABLEKS                       R6 R0 K10 ["Src"]
       69 GETTABLEKS                       R6 R6 K22 ["Resources"]
       71 GETTABLEKS                       R6 R6 K23 ["SourceStrings"]
       73 GETTABLEKS                       R7 R0 K10 ["Src"]
       75 GETTABLEKS                       R7 R7 K22 ["Resources"]
       77 GETTABLEKS                       R7 R7 K24 ["LocalizedStrings"]
       79 DUPTABLE                         R8 K35 [{["plugin"], ["pluginName"] = "Drafts", ["translationResourceTable"], ["fallbackResourceTable"], ["overrideLocaleId"] = , ["localizationNamespace"] = , ["getToolbarName"], ["buttonInfo"], ["dockWidgetInfo"] = }]
       80 GETIMPORT                        R9 K19 [plugin]
       82 SETTABLEKS                       R9 R8 K18 ["plugin"]
       84 SETTABLEKS                       R7 R8 K27 ["translationResourceTable"]
       86 SETTABLEKS                       R6 R8 K28 ["fallbackResourceTable"]
       88 DUPCLOSURE                       R9 K36 [PROTO_0]
       89 SETTABLEKS                       R9 R8 K32 ["getToolbarName"]
       91 DUPTABLE                         R9 K44 [{["getName"], ["getDescription"], ["icon"] = "", ["text"] = , ["enabled"] = False}]
       92 DUPCLOSURE                       R10 K45 [PROTO_1]
       93 SETTABLEKS                       R10 R9 K37 ["getName"]
       95 DUPCLOSURE                       R10 K46 [PROTO_2]
       96 SETTABLEKS                       R10 R9 K38 ["getDescription"]
       98 SETTABLEKS                       R9 R8 K33 ["buttonInfo"]
      100 GETTABLEKS                       R9 R5 K47 ["build"]
      102 MOVE                             R10 R8
      103 CALL                             R9 1 0
      104 RETURN                           R0 0
