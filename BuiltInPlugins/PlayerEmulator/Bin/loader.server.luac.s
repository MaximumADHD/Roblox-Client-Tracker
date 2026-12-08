PROTO_0:
        0 LOADK                            R0 K0 ["luaPlayerEmulatorToolbar"]
        1 RETURN                           R0 1

PROTO_1:
        0 LOADK                            R0 K0 ["luaPlayerEmulatorButton"]
        1 RETURN                           R0 1

PROTO_2:
        0 LOADK                            R0 K0 [""]
        1 RETURN                           R0 1

PROTO_3:
        0 GETIMPORT                        R0 K1 [plugin]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["PLUGIN_WIDGET_STATE"]
        5 NAMECALL                         R0 R0 K3 ["GetSetting"]
        7 CALL                             R0 2 -1
        8 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Src"]
       11 GETTABLEKS                       R2 R2 K6 ["Util"]
       13 GETTABLEKS                       R2 R2 K7 ["DebugFlags"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K8 ["RunningUnderCLI"]
       18 CALL                             R2 0 1
       19 JUMPIFNOT                        R2 ; [+1]
       20 RETURN                           R0 0
       21 GETIMPORT                        R2 K10 [game]
       23 LOADK                            R4 K11 ["RunService"]
       24 NAMECALL                         R2 R2 K12 ["GetService"]
       26 CALL                             R2 2 1
       27 GETIMPORT                        R3 K4 [require]
       29 GETIMPORT                        R4 K1 [script]
       31 GETTABLEKS                       R4 R4 K2 ["Parent"]
       33 GETTABLEKS                       R4 R4 K13 ["defineLuaFlags"]
       35 CALL                             R3 1 0
       36 GETIMPORT                        R3 K4 [require]
       38 GETTABLEKS                       R4 R0 K5 ["Src"]
       40 GETTABLEKS                       R4 R4 K6 ["Util"]
       42 GETTABLEKS                       R4 R4 K14 ["Constants"]
       44 CALL                             R3 1 1
       45 GETIMPORT                        R4 K4 [require]
       47 GETTABLEKS                       R5 R0 K5 ["Src"]
       49 GETTABLEKS                       R5 R5 K15 ["Flags"]
       51 GETTABLEKS                       R5 R5 K16 ["getEngineFeatureStudioPrerollAdSimulation"]
       53 CALL                             R4 1 1
       54 GETIMPORT                        R5 K4 [require]
       56 GETTABLEKS                       R6 R0 K5 ["Src"]
       58 GETTABLEKS                       R6 R6 K15 ["Flags"]
       60 GETTABLEKS                       R6 R6 K17 ["getFFlagPlayerEmulatorPrerollAdDefaultOn"]
       62 CALL                             R5 1 1
       63 GETIMPORT                        R6 K4 [require]
       65 GETTABLEKS                       R7 R0 K5 ["Src"]
       67 GETTABLEKS                       R7 R7 K6 ["Util"]
       69 GETTABLEKS                       R7 R7 K18 ["PrerollAdEnabledProperty"]
       71 CALL                             R6 1 1
       72 GETIMPORT                        R7 K4 [require]
       74 GETTABLEKS                       R8 R0 K5 ["Src"]
       76 GETTABLEKS                       R8 R8 K6 ["Util"]
       78 GETTABLEKS                       R8 R8 K19 ["PrerollAdPreference"]
       80 CALL                             R7 1 1
       81 GETIMPORT                        R8 K4 [require]
       83 GETTABLEKS                       R9 R0 K20 ["Packages"]
       85 GETTABLEKS                       R9 R9 K21 ["PluginLoader"]
       87 CALL                             R8 1 1
       88 GETTABLEKS                       R9 R8 K22 ["PluginLoaderBuilder"]
       90 GETTABLEKS                       R10 R0 K5 ["Src"]
       92 GETTABLEKS                       R10 R10 K23 ["Resources"]
       94 GETTABLEKS                       R10 R10 K24 ["SourceStrings"]
       96 GETTABLEKS                       R11 R0 K5 ["Src"]
       98 GETTABLEKS                       R11 R11 K23 ["Resources"]
      100 GETTABLEKS                       R11 R11 K25 ["LocalizedStrings"]
      102 DUPTABLE                         R12 K38 [{["plugin"], ["pluginName"] = "PlayerEmulator", ["translationResourceTable"], ["fallbackResourceTable"], ["overrideLocaleId"] = , ["localizationNamespace"] = , ["getToolbarName"], ["buttonInfo"], ["dockWidgetInfo"] = , ["shouldImmediatelyOpen"]}]
      103 GETIMPORT                        R13 K39 [plugin]
      105 SETTABLEKS                       R13 R12 K26 ["plugin"]
      107 SETTABLEKS                       R11 R12 K29 ["translationResourceTable"]
      109 SETTABLEKS                       R10 R12 K30 ["fallbackResourceTable"]
      111 DUPCLOSURE                       R13 K40 [PROTO_0]
      112 SETTABLEKS                       R13 R12 K34 ["getToolbarName"]
      114 DUPTABLE                         R13 K49 [{["getName"], ["getDescription"], ["icon"] = "rbxlocaltheme://Player", ["text"] = , ["clickableWhenViewportHidden"] = True, ["enabled"]}]
      115 DUPCLOSURE                       R14 K50 [PROTO_1]
      116 SETTABLEKS                       R14 R13 K41 ["getName"]
      118 DUPCLOSURE                       R14 K51 [PROTO_2]
      119 SETTABLEKS                       R14 R13 K42 ["getDescription"]
      121 NAMECALL                         R14 R2 K52 ["IsEdit"]
      123 CALL                             R14 1 1
      124 SETTABLEKS                       R14 R13 K48 ["enabled"]
      126 SETTABLEKS                       R13 R12 K35 ["buttonInfo"]
      128 DUPCLOSURE                       R13 K53 [PROTO_3]
      129 CAPTURE                          VAL R3
      130 SETTABLEKS                       R13 R12 K37 ["shouldImmediatelyOpen"]
      132 MOVE                             R13 R5
      133 CALL                             R13 0 1
      134 JUMPIFNOT                        R13 ; [+13]
      135 NAMECALL                         R13 R2 K52 ["IsEdit"]
      137 CALL                             R13 1 1
      138 JUMPIFNOT                        R13 ; [+9]
      139 MOVE                             R13 R4
      140 CALL                             R13 0 1
      141 JUMPIFNOT                        R13 ; [+6]
      142 GETTABLEKS                       R13 R7 K54 ["apply"]
      144 GETIMPORT                        R14 K39 [plugin]
      146 MOVE                             R15 R6
      147 CALL                             R13 2 0
      148 GETTABLEKS                       R13 R9 K55 ["build"]
      150 MOVE                             R14 R12
      151 CALL                             R13 1 1
      152 GETTABLEKS                       R14 R13 K56 ["pluginLoader"]
      154 NAMECALL                         R14 R14 K57 ["waitForUserInteraction"]
      156 CALL                             R14 1 1
      157 JUMPIF                           R14 ; [+1]
      158 RETURN                           R0 0
      159 GETIMPORT                        R15 K4 [require]
      161 GETIMPORT                        R16 K1 [script]
      163 GETTABLEKS                       R16 R16 K2 ["Parent"]
      165 GETTABLEKS                       R16 R16 K58 ["main"]
      167 CALL                             R15 1 1
      168 MOVE                             R16 R15
      169 GETIMPORT                        R17 K39 [plugin]
      171 MOVE                             R18 R13
      172 CALL                             R16 2 0
      173 RETURN                           R0 0
