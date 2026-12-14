PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["ProcessService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 LOADK                            R0 K0 ["TerrainEditorLuaToolbarName"]
        1 RETURN                           R0 1

PROTO_2:
        0 LOADK                            R0 K0 ["Editor"]
        1 RETURN                           R0 1

PROTO_3:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Main"]
        4 LOADK                            R7 K1 ["PluginButtonEditorTooltip"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_4:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Main"]
        4 LOADK                            R7 K1 ["Title"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_5:
        0 GETIMPORT                        R1 K1 [workspace]
        2 GETTABLEKS                       R1 R1 K2 ["Terrain"]
        4 FASTCALL2K                       ASSERT R1 K3 ; [+4]
        6 LOADK                            R2 K3 ["Workspace must contain Terrain"]
        7 GETIMPORT                        R0 K5 [assert]
        9 CALL                             R0 2 1
       10 GETTABLEKS                       R1 R0 K6 ["GridBackendReloadRequired"]
       12 RETURN                           R1 1

PROTO_6:
        0 GETIMPORT                        R1 K1 [workspace]
        2 GETTABLEKS                       R1 R1 K2 ["Terrain"]
        4 FASTCALL2K                       ASSERT R1 K3 ; [+4]
        6 LOADK                            R2 K3 ["Workspace must contain Terrain"]
        7 GETIMPORT                        R0 K5 [assert]
        9 CALL                             R0 2 1
       10 GETTABLEKS                       R1 R0 K6 ["ExpandedTerrainRestartAnnounced"]
       12 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["mainButton"]
        3 JUMPIFNOT                        R1 ; [+2]
        4 SETTABLEKS                       R0 R1 K1 ["Enabled"]
        6 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["main"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K7 [game]
       12 LOADK                            R3 K8 ["TestService"]
       13 NAMECALL                         R1 R1 K9 ["GetService"]
       15 CALL                             R1 2 1
       16 GETIMPORT                        R2 K3 [script]
       18 LOADK                            R4 K10 ["TerrainEditor"]
       19 NAMECALL                         R2 R2 K11 ["FindFirstAncestor"]
       21 CALL                             R2 2 1
       22 DUPCLOSURE                       R4 K12 [PROTO_0]
       23 FASTPCALL                        pcall 1 ; [+2]
       24 GETIMPORT                        R3 K14 [pcall]
       26 CALL                             R3 1 2
       27 JUMPIFNOT                        R3 ; [+97]
       28 GETIMPORT                        R5 K1 [require]
       30 GETTABLEKS                       R6 R2 K15 ["Packages"]
       32 GETTABLEKS                       R6 R6 K16 ["Dev"]
       34 GETTABLEKS                       R6 R6 K17 ["Jest"]
       36 CALL                             R5 1 1
       37 GETTABLEKS                       R5 R5 K18 ["runCLI"]
       39 GETIMPORT                        R6 K20 [_G]
       41 LOADB                            R7 1
       42 SETTABLEKS                       R7 R6 K21 ["__ROACT_17_MOCK_SCHEDULER__"]
       44 GETIMPORT                        R6 K20 [_G]
       46 LOADB                            R7 1
       47 SETTABLEKS                       R7 R6 K22 ["__ROACT_17_INLINE_ACT__"]
       49 GETIMPORT                        R6 K7 [game]
       51 LOADK                            R8 K23 ["DebugTerrainEditorTestPathPattern"]
       52 LOADK                            R9 K24 [""]
       53 NAMECALL                         R6 R6 K25 ["DefineFastString"]
       55 CALL                             R6 3 1
       56 MOVE                             R7 R5
       57 GETTABLEKS                       R8 R2 K26 ["Src"]
       59 DUPTABLE                         R9 K32 [{["verbose"] = True, ["ci"] = True, ["setupFilesAfterEnv"], ["testPathPattern"]}]
       60 NEWTABLE                         R10 0 1
       62 GETTABLEKS                       R11 R2 K33 ["Tests"]
       64 GETTABLEKS                       R11 R11 K30 ["setupFilesAfterEnv"]
       66 SETLIST                          R10 R11 1 [1]
       68 SETTABLEKS                       R10 R9 K30 ["setupFilesAfterEnv"]
       70 JUMPIFNOTEQKS                    R6 K24 [""] ; [+3]
       72 LOADNIL                          R10
       73 JUMP                             ; [+1]
       74 MOVE                             R10 R6
       75 SETTABLEKS                       R10 R9 K31 ["testPathPattern"]
       77 NEWTABLE                         R10 0 2
       79 GETTABLEKS                       R11 R2 K26 ["Src"]
       81 GETTABLEKS                       R12 R2 K33 ["Tests"]
       83 SETLIST                          R10 R11 2 [1]
       85 CALL                             R7 3 1
       86 NAMECALL                         R7 R7 K34 ["awaitStatus"]
       88 CALL                             R7 1 2
       89 JUMPIFNOTEQKS                    R7 K35 ["Resolved"] ; [+15]
       91 GETTABLEKS                       R9 R8 K36 ["results"]
       93 GETTABLEKS                       R9 R9 K37 ["numFailedTestSuites"]
       95 LOADN                            R10 0
       96 JUMPIFLT                         R10 R9 ; [+8]
       98 GETTABLEKS                       R9 R8 K36 ["results"]
      100 GETTABLEKS                       R9 R9 K38 ["numFailedTests"]
      102 LOADN                            R10 0
      103 JUMPIFNOTLT                      R10 R9 ; [+16]
      105 JUMPIFNOTEQKS                    R7 K39 ["Rejected"] ; [+5]
      107 GETIMPORT                        R9 K41 [print]
      109 MOVE                             R10 R8
      110 CALL                             R9 1 0
      111 LOADK                            R11 K42 ["Jest 3 test run failed"]
      112 NAMECALL                         R9 R1 K43 ["Error"]
      114 CALL                             R9 2 0
      115 LOADN                            R11 1
      116 NAMECALL                         R9 R4 K44 ["ExitAsync"]
      118 CALL                             R9 2 0
      119 RETURN                           R0 0
      120 LOADN                            R11 0
      121 NAMECALL                         R9 R4 K44 ["ExitAsync"]
      123 CALL                             R9 2 0
      124 RETURN                           R0 0
      125 GETIMPORT                        R5 K1 [require]
      127 GETTABLEKS                       R6 R2 K15 ["Packages"]
      129 GETTABLEKS                       R6 R6 K45 ["PluginLoader"]
      131 CALL                             R5 1 1
      132 GETTABLEKS                       R6 R5 K46 ["PluginLoaderBuilder"]
      134 GETTABLEKS                       R7 R2 K26 ["Src"]
      136 GETTABLEKS                       R7 R7 K47 ["Resources"]
      138 GETTABLEKS                       R7 R7 K48 ["Localization"]
      140 GETTABLEKS                       R7 R7 K49 ["SourceStrings"]
      142 GETTABLEKS                       R8 R2 K26 ["Src"]
      144 GETTABLEKS                       R8 R8 K47 ["Resources"]
      146 GETTABLEKS                       R8 R8 K48 ["Localization"]
      148 GETTABLEKS                       R8 R8 K50 ["LocalizedStrings"]
      150 GETIMPORT                        R9 K7 [game]
      152 LOADK                            R11 K51 ["RaiseAssistantVisibility"]
      153 NAMECALL                         R9 R9 K52 ["GetEngineFeature"]
      155 CALL                             R9 2 1
      156 GETIMPORT                        R10 K7 [game]
      158 LOADK                            R12 K53 ["TerrainTeamCreateNewRestartFlow"]
      159 NAMECALL                         R10 R10 K52 ["GetEngineFeature"]
      161 CALL                             R10 2 1
      162 DUPTABLE                         R11 K65 [{["plugin"], ["pluginName"] = "TerrainEditor", ["translationResourceTable"], ["fallbackResourceTable"], ["overrideLocaleId"] = , ["localizationNamespace"] = , ["getToolbarName"], ["buttonInfo"], ["dockWidgetInfo"], ["extraTriggers"]}]
      163 GETIMPORT                        R12 K66 [plugin]
      165 SETTABLEKS                       R12 R11 K54 ["plugin"]
      167 SETTABLEKS                       R8 R11 K56 ["translationResourceTable"]
      169 SETTABLEKS                       R7 R11 K57 ["fallbackResourceTable"]
      171 DUPCLOSURE                       R12 K67 [PROTO_1]
      172 SETTABLEKS                       R12 R11 K61 ["getToolbarName"]
      174 DUPTABLE                         R12 K73 [{["getName"], ["getDescription"], ["icon"] = "", ["text"] = , ["clickableWhenViewportHidden"] = True}]
      175 DUPCLOSURE                       R13 K74 [PROTO_2]
      176 SETTABLEKS                       R13 R12 K68 ["getName"]
      178 DUPCLOSURE                       R13 K75 [PROTO_3]
      179 SETTABLEKS                       R13 R12 K69 ["getDescription"]
      181 SETTABLEKS                       R12 R11 K62 ["buttonInfo"]
      183 DUPTABLE                         R12 K80 [{["id"] = "TerrainEditor", ["dockWidgetPluginGuiInfo"], ["getDockTitle"], ["zIndexBehavior"]}]
      184 GETIMPORT                        R13 K83 [DockWidgetPluginGuiInfo.new]
      186 GETIMPORT                        R14 K87 [Enum.InitialDockState.Left]
      188 JUMPIFNOT                        R9 ; [+2]
      189 LOADB                            R15 0
      190 JUMP                             ; [+1]
      191 LOADB                            R15 1
      192 LOADB                            R16 0
      193 LOADN                            R17 350
      194 LOADN                            R18 600
      195 LOADN                            R19 350
      196 LOADN                            R20 200
      197 CALL                             R13 7 1
      198 SETTABLEKS                       R13 R12 K77 ["dockWidgetPluginGuiInfo"]
      200 DUPCLOSURE                       R13 K88 [PROTO_4]
      201 SETTABLEKS                       R13 R12 K78 ["getDockTitle"]
      203 GETIMPORT                        R13 K91 [Enum.ZIndexBehavior.Sibling]
      205 SETTABLEKS                       R13 R12 K79 ["zIndexBehavior"]
      207 SETTABLEKS                       R12 R11 K63 ["dockWidgetInfo"]
      209 DUPTABLE                         R12 K94 [{"GridBackendReloadRequired", "ExpandedTerrainRestartAnnounced"}]
      210 DUPCLOSURE                       R13 K95 [PROTO_5]
      211 SETTABLEKS                       R13 R12 K92 ["GridBackendReloadRequired"]
      213 JUMPIFNOT                        R10 ; [+2]
      214 DUPCLOSURE                       R13 K96 [PROTO_6]
      215 JUMP                             ; [+1]
      216 LOADNIL                          R13
      217 SETTABLEKS                       R13 R12 K93 ["ExpandedTerrainRestartAnnounced"]
      219 SETTABLEKS                       R12 R11 K64 ["extraTriggers"]
      221 GETTABLEKS                       R12 R6 K97 ["build"]
      223 MOVE                             R13 R11
      224 CALL                             R12 1 1
      225 GETIMPORT                        R13 K1 [require]
      227 GETTABLEKS                       R14 R2 K15 ["Packages"]
      229 GETTABLEKS                       R14 R14 K98 ["TerrainMigration"]
      231 CALL                             R13 1 1
      232 GETTABLEKS                       R14 R13 K99 ["Flags"]
      234 GETTABLEKS                       R14 R14 K100 ["getFFlagTerrainMigrationEditorSwitch"]
      236 CALL                             R14 0 1
      237 JUMPIFNOT                        R14 ; [+24]
      238 GETTABLEKS                       R14 R13 K101 ["EditorSwitch"]
      240 GETTABLEKS                       R14 R14 K102 ["connect"]
      242 DUPTABLE                         R15 K106 [{"plugin", "format", "widget", "setAvailable"}]
      243 GETIMPORT                        R16 K66 [plugin]
      245 SETTABLEKS                       R16 R15 K54 ["plugin"]
      247 GETTABLEKS                       R16 R13 K107 ["TerrainFormat"]
      249 GETTABLEKS                       R16 R16 K108 ["Legacy"]
      251 SETTABLEKS                       R16 R15 K103 ["format"]
      253 GETTABLEKS                       R16 R12 K109 ["mainDockWidget"]
      255 SETTABLEKS                       R16 R15 K104 ["widget"]
      257 DUPCLOSURE                       R16 K110 [PROTO_7]
      258 CAPTURE                          VAL R12
      259 SETTABLEKS                       R16 R15 K105 ["setAvailable"]
      261 CALL                             R14 1 0
      262 GETTABLEKS                       R14 R12 K111 ["pluginLoader"]
      264 NAMECALL                         R14 R14 K112 ["waitForUserInteraction"]
      266 CALL                             R14 1 1
      267 JUMPIF                           R14 ; [+1]
      268 RETURN                           R0 0
      269 MOVE                             R15 R0
      270 GETIMPORT                        R16 K66 [plugin]
      272 MOVE                             R17 R12
      273 CALL                             R15 2 0
      274 RETURN                           R0 0
