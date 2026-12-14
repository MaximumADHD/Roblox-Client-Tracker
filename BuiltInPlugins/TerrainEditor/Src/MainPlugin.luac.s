PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["enabled"]
        5 JUMPIFNOT                        R0 ; [+5]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K2 ["onClose"]
        9 CALL                             R0 0 0
       10 RETURN                           R0 0
       11 GETUPVAL                         R0 0
       12 GETTABLEKS                       R0 R0 K3 ["onRestore"]
       14 LOADB                            R1 1
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K4 ["toolController"]
        8 JUMPIFNOT                        R0 ; [+43]
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K4 ["toolController"]
       12 NAMECALL                         R0 R0 K5 ["getTool"]
       14 CALL                             R0 1 1
       15 GETTABLEKS                       R0 R0 K6 ["_name"]
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K7 ["Empty"]
       20 JUMPIFEQ                         R0 R1 ; [+31]
       22 GETUPVAL                         R0 0
       23 GETUPVAL                         R1 0
       24 GETTABLEKS                       R1 R1 K4 ["toolController"]
       26 NAMECALL                         R1 R1 K8 ["getToolIndex"]
       28 CALL                             R1 1 1
       29 SETTABLEKS                       R1 R0 K9 ["toolIndex"]
       31 GETUPVAL                         R0 0
       32 GETUPVAL                         R1 0
       33 GETTABLEKS                       R1 R1 K4 ["toolController"]
       35 NAMECALL                         R1 R1 K10 ["getTabIndex"]
       37 CALL                             R1 1 1
       38 SETTABLEKS                       R1 R0 K11 ["tabIndex"]
       40 GETUPVAL                         R0 0
       41 GETTABLEKS                       R0 R0 K4 ["toolController"]
       43 GETUPVAL                         R2 0
       44 GETTABLEKS                       R2 R2 K11 ["tabIndex"]
       46 GETUPVAL                         R3 0
       47 GETTABLEKS                       R3 R3 K9 ["toolIndex"]
       49 NAMECALL                         R0 R0 K12 ["setTabAndToolIndex"]
       51 CALL                             R0 3 0
       52 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["PluginLoaderContext"]
        5 JUMPIFNOT                        R0 ; [+28]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K1 ["PluginLoaderContext"]
       11 GETTABLEKS                       R0 R0 K2 ["mainButton"]
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K3 ["state"]
       16 GETTABLEKS                       R2 R2 K4 ["enabled"]
       18 NAMECALL                         R0 R0 K5 ["SetActive"]
       20 CALL                             R0 2 0
       21 GETUPVAL                         R0 0
       22 GETTABLEKS                       R0 R0 K0 ["props"]
       24 GETTABLEKS                       R0 R0 K1 ["PluginLoaderContext"]
       26 GETTABLEKS                       R0 R0 K6 ["mainButtonClickedSignal"]
       28 GETUPVAL                         R2 0
       29 GETTABLEKS                       R2 R2 K7 ["toggleEnabled"]
       31 NAMECALL                         R0 R0 K8 ["Connect"]
       33 CALL                             R0 2 0
       34 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"enabled"}]
        2 SETTABLEKS                       R0 R3 K0 ["enabled"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K3 ["toolController"]
       10 JUMPIFNOT                        R1 ; [+28]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K4 ["tabIndex"]
       14 JUMPIFNOT                        R1 ; [+24]
       15 GETUPVAL                         R1 0
       16 GETTABLEKS                       R1 R1 K5 ["toolIndex"]
       18 JUMPIFNOT                        R1 ; [+20]
       19 GETUPVAL                         R1 0
       20 GETTABLEKS                       R1 R1 K3 ["toolController"]
       22 GETUPVAL                         R3 0
       23 GETTABLEKS                       R3 R3 K4 ["tabIndex"]
       25 GETUPVAL                         R4 0
       26 GETTABLEKS                       R4 R4 K5 ["toolIndex"]
       28 NAMECALL                         R1 R1 K6 ["setTabAndToolIndex"]
       30 CALL                             R1 3 0
       31 GETUPVAL                         R1 0
       32 LOADNIL                          R2
       33 SETTABLEKS                       R2 R1 K5 ["toolIndex"]
       35 GETUPVAL                         R1 0
       36 LOADNIL                          R2
       37 SETTABLEKS                       R2 R1 K4 ["tabIndex"]
       39 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["Enabled"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["onRestore"]
        6 GETTABLEKS                       R2 R0 K0 ["Enabled"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K2 ["onClose"]
       13 CALL                             R1 0 0
       14 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["terrainMaterialTelemetry"]
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pluginController"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["MaterialSettings"]
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["SourceMaterialSlot"]
        9 GETUPVAL                         R4 3
       10 GETTABLEKS                       R4 R4 K3 ["PlacePersistent"]
       12 NAMECALL                         R0 R0 K4 ["getGlobal"]
       14 CALL                             R0 4 1
       15 GETUPVAL                         R1 4
       16 GETTABLEKS                       R1 R1 K5 ["isValidSlotIndex"]
       18 MOVE                             R2 R0
       19 CALL                             R1 1 1
       20 JUMPIFNOT                        R1 ; [+12]
       21 GETUPVAL                         R1 0
       22 GETTABLEKS                       R1 R1 K6 ["terrainPaletteCommunication"]
       24 GETUPVAL                         R3 5
       25 GETTABLEKS                       R3 R3 K7 ["CPC_EVENTS"]
       27 GETTABLEKS                       R3 R3 K8 ["TERRAIN_EDITOR_SOURCE_MATERIAL_CHANGED"]
       29 MOVE                             R4 R0
       30 NAMECALL                         R1 R1 K9 ["Fire"]
       32 CALL                             R1 3 0
       33 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnInternalsChanged"]
        3 NAMECALL                         R0 R0 K1 ["Fire"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isValidSlotIndex"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["pluginController"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K2 ["MaterialSettings"]
       13 GETUPVAL                         R4 3
       14 GETTABLEKS                       R4 R4 K3 ["SourceMaterialSlot"]
       16 GETUPVAL                         R5 4
       17 GETTABLEKS                       R5 R5 K4 ["PlacePersistent"]
       19 NAMECALL                         R1 R1 K5 ["getGlobal"]
       21 CALL                             R1 4 1
       22 JUMPIFNOTEQ                      R1 R0 ; [+2]
       24 RETURN                           R0 0
       25 GETUPVAL                         R2 1
       26 GETTABLEKS                       R2 R2 K6 ["toolController"]
       28 NAMECALL                         R2 R2 K7 ["getTool"]
       30 CALL                             R2 1 1
       31 GETUPVAL                         R3 1
       32 GETTABLEKS                       R3 R3 K1 ["pluginController"]
       34 GETUPVAL                         R5 2
       35 GETTABLEKS                       R5 R5 K2 ["MaterialSettings"]
       37 GETUPVAL                         R6 3
       38 GETTABLEKS                       R6 R6 K3 ["SourceMaterialSlot"]
       40 MOVE                             R7 R0
       41 GETUPVAL                         R8 4
       42 GETTABLEKS                       R8 R8 K4 ["PlacePersistent"]
       44 NAMECALL                         R3 R3 K8 ["setGlobal"]
       46 CALL                             R3 5 0
       47 NEWTABLE                         R5 1 0
       49 GETUPVAL                         R6 2
       50 GETTABLEKS                       R6 R6 K2 ["MaterialSettings"]
       52 NEWTABLE                         R7 1 0
       54 GETUPVAL                         R8 3
       55 GETTABLEKS                       R8 R8 K9 ["InvalidSourceMode"]
       57 LOADB                            R9 0
       58 SETTABLE                         R9 R7 R8
       59 SETTABLE                         R7 R5 R6
       60 NAMECALL                         R3 R2 K10 ["setPayload"]
       62 CALL                             R3 2 0
       63 GETIMPORT                        R3 K13 [task.spawn]
       65 NEWCLOSURE                       R4 P0
       66 CAPTURE                          VAL R2
       67 CALL                             R3 1 0
       68 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["MaterialSettings"]
        3 JUMPIFNOTEQ                      R0 R4 ; [+21]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K1 ["SourceMaterialSlot"]
        8 JUMPIFNOTEQ                      R1 R4 ; [+16]
       10 GETUPVAL                         R4 2
       11 GETTABLEKS                       R4 R4 K2 ["PlacePersistent"]
       13 JUMPIFNOTEQ                      R3 R4 ; [+11]
       15 GETUPVAL                         R4 3
       16 GETTABLEKS                       R4 R4 K3 ["isValidSlotIndex"]
       18 MOVE                             R5 R2
       19 CALL                             R4 1 1
       20 JUMPIFNOT                        R4 ; [+4]
       21 GETUPVAL                         R4 4
       22 GETTABLEKS                       R4 R4 K4 ["publishSourceMaterial"]
       24 CALL                             R4 0 0
       25 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pluginController"]
        3 NAMECALL                         R0 R0 K1 ["resume"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pluginController"]
        3 NAMECALL                         R0 R0 K1 ["pause"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R2 R1 K0 ["Plugin"]
        2 LOADB                            R3 0
        3 GETTABLEKS                       R4 R1 K1 ["PluginLoaderContext"]
        5 JUMPIFNOT                        R4 ; [+10]
        6 GETTABLEKS                       R4 R1 K1 ["PluginLoaderContext"]
        8 GETTABLEKS                       R4 R4 K2 ["mainDockWidget"]
       10 LOADB                            R5 0
       11 JUMPIFEQKNIL                     R4 ; [+3]
       13 GETTABLEKS                       R5 R4 K3 ["Enabled"]
       15 MOVE                             R3 R5
       16 DUPTABLE                         R6 K5 [{"enabled"}]
       17 SETTABLEKS                       R3 R6 K4 ["enabled"]
       19 NAMECALL                         R4 R0 K6 ["setState"]
       21 CALL                             R4 2 0
       22 GETIMPORT                        R5 K8 [workspace]
       24 GETTABLEKS                       R5 R5 K9 ["Terrain"]
       26 FASTCALL2K                       ASSERT R5 K10 ; [+4]
       28 LOADK                            R6 K10 ["Workspace must contain Terrain"]
       29 GETIMPORT                        R4 K12 [assert]
       31 CALL                             R4 2 1
       32 GETTABLEKS                       R6 R1 K1 ["PluginLoaderContext"]
       34 JUMPIFNOT                        R6 ; [+7]
       35 GETTABLEKS                       R5 R1 K1 ["PluginLoaderContext"]
       37 GETTABLEKS                       R5 R5 K13 ["signals"]
       39 GETTABLEKS                       R5 R5 K14 ["GridBackendReloadRequired"]
       41 JUMP                             ; [+2]
       42 GETTABLEKS                       R5 R4 K14 ["GridBackendReloadRequired"]
       44 SETTABLEKS                       R5 R0 K15 ["gridBackendReloadRequiredSignal"]
       46 GETUPVAL                         R5 0
       47 CALL                             R5 0 1
       48 JUMPIFNOT                        R5 ; [+18]
       49 GETTABLEKS                       R6 R1 K1 ["PluginLoaderContext"]
       51 JUMPIFNOT                        R6 ; [+7]
       52 GETTABLEKS                       R5 R1 K1 ["PluginLoaderContext"]
       54 GETTABLEKS                       R5 R5 K13 ["signals"]
       56 GETTABLEKS                       R5 R5 K16 ["ExpandedTerrainRestartAnnounced"]
       58 JUMP                             ; [+2]
       59 GETTABLEKS                       R5 R4 K16 ["ExpandedTerrainRestartAnnounced"]
       61 SETTABLEKS                       R5 R0 K17 ["sessionRestartAnnouncedSignal"]
       63 GETTABLEKS                       R5 R4 K18 ["ExpandedTerrainRestartCancelled"]
       65 SETTABLEKS                       R5 R0 K19 ["sessionRestartCancelledSignal"]
       67 NEWCLOSURE                       R5 P0
       68 CAPTURE                          VAL R0
       69 SETTABLEKS                       R5 R0 K20 ["toggleEnabled"]
       71 NEWCLOSURE                       R5 P1
       72 CAPTURE                          VAL R0
       73 CAPTURE                          UPVAL U1
       74 SETTABLEKS                       R5 R0 K21 ["onClose"]
       76 NEWCLOSURE                       R5 P2
       77 CAPTURE                          VAL R0
       78 SETTABLEKS                       R5 R0 K22 ["onCreated"]
       80 NEWCLOSURE                       R5 P3
       81 CAPTURE                          VAL R0
       82 SETTABLEKS                       R5 R0 K23 ["onRestore"]
       84 NEWCLOSURE                       R5 P4
       85 CAPTURE                          VAL R0
       86 SETTABLEKS                       R5 R0 K24 ["onWidgetEnabledChanged"]
       88 GETUPVAL                         R5 2
       89 GETTABLEKS                       R5 R5 K25 ["Localization"]
       91 GETTABLEKS                       R5 R5 K26 ["new"]
       93 DUPTABLE                         R6 K33 [{["overrideLocaleId"], ["libraries"], ["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "TerrainEditor"}]
       94 GETTABLEKS                       R7 R1 K34 ["LocaleId"]
       96 SETTABLEKS                       R7 R6 K27 ["overrideLocaleId"]
       98 NEWTABLE                         R7 2 0
      100 GETUPVAL                         R8 3
      101 GETTABLEKS                       R8 R8 K35 ["Resources"]
      103 GETTABLEKS                       R8 R8 K36 ["LOCALIZATION_PROJECT_NAME"]
      105 DUPTABLE                         R9 K37 [{"stringResourceTable", "translationResourceTable"}]
      106 GETUPVAL                         R10 3
      107 GETTABLEKS                       R10 R10 K35 ["Resources"]
      109 GETTABLEKS                       R10 R10 K38 ["SourceStrings"]
      111 SETTABLEKS                       R10 R9 K29 ["stringResourceTable"]
      113 GETUPVAL                         R10 3
      114 GETTABLEKS                       R10 R10 K35 ["Resources"]
      116 GETTABLEKS                       R10 R10 K39 ["LocalizedStrings"]
      118 SETTABLEKS                       R10 R9 K30 ["translationResourceTable"]
      120 SETTABLE                         R9 R7 R8
      121 GETUPVAL                         R8 4
      122 GETTABLEKS                       R8 R8 K35 ["Resources"]
      124 GETTABLEKS                       R8 R8 K36 ["LOCALIZATION_PROJECT_NAME"]
      126 DUPTABLE                         R9 K37 [{"stringResourceTable", "translationResourceTable"}]
      127 GETUPVAL                         R10 4
      128 GETTABLEKS                       R10 R10 K35 ["Resources"]
      130 GETTABLEKS                       R10 R10 K38 ["SourceStrings"]
      132 SETTABLEKS                       R10 R9 K29 ["stringResourceTable"]
      134 GETUPVAL                         R10 4
      135 GETTABLEKS                       R10 R10 K35 ["Resources"]
      137 GETTABLEKS                       R10 R10 K39 ["LocalizedStrings"]
      139 SETTABLEKS                       R10 R9 K30 ["translationResourceTable"]
      141 SETTABLE                         R9 R7 R8
      142 SETTABLEKS                       R7 R6 K28 ["libraries"]
      144 GETUPVAL                         R7 5
      145 SETTABLEKS                       R7 R6 K29 ["stringResourceTable"]
      147 GETUPVAL                         R7 6
      148 SETTABLEKS                       R7 R6 K30 ["translationResourceTable"]
      150 CALL                             R5 1 1
      151 SETTABLEKS                       R5 R0 K40 ["localization"]
      153 GETUPVAL                         R5 7
      154 GETTABLEKS                       R5 R5 K26 ["new"]
      156 GETTABLEKS                       R6 R1 K41 ["Telemetry"]
      158 JUMPIF                           R6 ; [+3]
      159 GETUPVAL                         R6 8
      160 GETTABLEKS                       R6 R6 K42 ["TelemetryServiceInterface"]
      162 CALL                             R5 1 1
      163 SETTABLEKS                       R5 R0 K43 ["terrainMaterialTelemetry"]
      165 GETUPVAL                         R5 2
      166 GETTABLEKS                       R5 R5 K44 ["Analytics"]
      168 GETTABLEKS                       R5 R5 K26 ["new"]
      170 NEWCLOSURE                       R6 P5
      171 CAPTURE                          UPVAL U9
      172 CAPTURE                          VAL R0
      173 GETTABLEKS                       R7 R1 K45 ["AnalyticsService"]
      175 CALL                             R5 2 1
      176 SETTABLEKS                       R5 R0 K46 ["analytics"]
      178 GETUPVAL                         R5 10
      179 GETTABLEKS                       R5 R5 K26 ["new"]
      181 MOVE                             R6 R2
      182 GETTABLEKS                       R7 R0 K40 ["localization"]
      184 CALL                             R5 2 1
      185 SETTABLEKS                       R5 R0 K47 ["shortcutController"]
      187 GETUPVAL                         R5 11
      188 GETTABLEKS                       R5 R5 K26 ["new"]
      190 MOVE                             R6 R2
      191 CALL                             R5 1 1
      192 SETTABLEKS                       R5 R0 K48 ["pluginController"]
      194 GETUPVAL                         R5 12
      195 GETTABLEKS                       R5 R5 K26 ["new"]
      197 CALL                             R5 0 1
      198 SETTABLEKS                       R5 R0 K49 ["studioServices"]
      200 GETUPVAL                         R5 13
      201 CALL                             R5 0 1
      202 SETTABLEKS                       R5 R0 K50 ["stylizer"]
      204 GETUPVAL                         R5 14
      205 GETTABLEKS                       R5 R5 K26 ["new"]
      207 GETTABLEKS                       R6 R0 K48 ["pluginController"]
      209 GETTABLEKS                       R7 R0 K47 ["shortcutController"]
      211 GETTABLEKS                       R8 R0 K46 ["analytics"]
      213 GETTABLEKS                       R9 R0 K40 ["localization"]
      215 GETTABLEKS                       R10 R0 K50 ["stylizer"]
      217 CALL                             R5 5 1
      218 SETTABLEKS                       R5 R0 K51 ["toolController"]
      220 GETUPVAL                         R5 15
      221 CALL                             R5 0 1
      222 JUMPIFNOT                        R5 ; [+78]
      223 GETUPVAL                         R5 16
      224 GETTABLEKS                       R5 R5 K26 ["new"]
      226 GETUPVAL                         R6 17
      227 GETTABLEKS                       R6 R6 K52 ["EDITOR_CPC_ID"]
      229 CALL                             R5 1 1
      230 SETTABLEKS                       R5 R0 K53 ["terrainPaletteCommunication"]
      232 NEWCLOSURE                       R5 P6
      233 CAPTURE                          VAL R0
      234 CAPTURE                          UPVAL U18
      235 CAPTURE                          UPVAL U19
      236 CAPTURE                          UPVAL U20
      237 CAPTURE                          UPVAL U21
      238 CAPTURE                          UPVAL U17
      239 SETTABLEKS                       R5 R0 K54 ["publishSourceMaterial"]
      241 GETTABLEKS                       R5 R0 K53 ["terrainPaletteCommunication"]
      243 GETUPVAL                         R7 17
      244 GETTABLEKS                       R7 R7 K55 ["CPC_EVENTS"]
      246 GETTABLEKS                       R7 R7 K56 ["TERRAIN_PALETTE_SELECTION_CHANGED"]
      248 NEWCLOSURE                       R8 P7
      249 CAPTURE                          UPVAL U21
      250 CAPTURE                          VAL R0
      251 CAPTURE                          UPVAL U18
      252 CAPTURE                          UPVAL U19
      253 CAPTURE                          UPVAL U20
      254 NAMECALL                         R5 R5 K57 ["Connect"]
      256 CALL                             R5 3 1
      257 SETTABLEKS                       R5 R0 K58 ["terrainPaletteSelectionChangedConnection"]
      259 GETTABLEKS                       R5 R0 K48 ["pluginController"]
      261 GETTABLEKS                       R5 R5 K59 ["GlobalChanged"]
      263 NEWCLOSURE                       R7 P8
      264 CAPTURE                          UPVAL U18
      265 CAPTURE                          UPVAL U19
      266 CAPTURE                          UPVAL U20
      267 CAPTURE                          UPVAL U21
      268 CAPTURE                          VAL R0
      269 NAMECALL                         R5 R5 K57 ["Connect"]
      271 CALL                             R5 2 1
      272 SETTABLEKS                       R5 R0 K60 ["sourceMaterialChangedConnection"]
      274 GETTABLEKS                       R5 R0 K53 ["terrainPaletteCommunication"]
      276 GETUPVAL                         R7 17
      277 GETTABLEKS                       R7 R7 K55 ["CPC_EVENTS"]
      279 GETTABLEKS                       R7 R7 K61 ["TERRAIN_PALETTE_EDITOR_READY"]
      281 GETTABLEKS                       R8 R0 K54 ["publishSourceMaterial"]
      283 NAMECALL                         R5 R5 K57 ["Connect"]
      285 CALL                             R5 3 1
      286 SETTABLEKS                       R5 R0 K62 ["terrainPaletteEditorReadyConnection"]
      288 GETTABLEKS                       R5 R0 K54 ["publishSourceMaterial"]
      290 CALL                             R5 0 0
      291 GETTABLEKS                       R5 R0 K53 ["terrainPaletteCommunication"]
      293 GETUPVAL                         R7 17
      294 GETTABLEKS                       R7 R7 K55 ["CPC_EVENTS"]
      296 GETTABLEKS                       R7 R7 K63 ["TERRAIN_EDITOR_READY"]
      298 NAMECALL                         R5 R5 K64 ["Fire"]
      300 CALL                             R5 2 0
      301 NEWCLOSURE                       R5 P9
      302 CAPTURE                          VAL R0
      303 SETTABLEKS                       R5 R0 K65 ["onFocused"]
      305 NEWCLOSURE                       R5 P10
      306 CAPTURE                          VAL R0
      307 SETTABLEKS                       R5 R0 K66 ["onUnfocused"]
      309 GETTABLEKS                       R6 R0 K67 ["props"]
      311 GETTABLEKS                       R6 R6 K1 ["PluginLoaderContext"]
      313 JUMPIFNOT                        R6 ; [+7]
      314 GETTABLEKS                       R5 R0 K67 ["props"]
      316 GETTABLEKS                       R5 R5 K1 ["PluginLoaderContext"]
      318 GETTABLEKS                       R5 R5 K68 ["mainButton"]
      320 JUMP                             ; [+1]
      321 LOADNIL                          R5
      322 SETTABLEKS                       R5 R0 K69 ["button"]
      324 GETUPVAL                         R5 22
      325 GETTABLEKS                       R5 R5 K70 ["Util"]
      327 GETTABLEKS                       R5 R5 K71 ["createFoundationDesignBinding"]
      329 CALL                             R5 0 2
      330 SETTABLEKS                       R6 R0 K72 ["onFoundationStyleSheetChange"]
      332 GETUPVAL                         R7 23
      333 GETTABLEKS                       R8 R1 K0 ["Plugin"]
      335 LOADNIL                          R9
      336 LOADNIL                          R10
      337 NEWTABLE                         R11 0 1
      339 MOVE                             R12 R5
      340 SETLIST                          R11 R12 1 [1]
      342 CALL                             R7 4 1
      343 SETTABLEKS                       R7 R0 K73 ["design"]
      345 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+10]
        3 GETTABLEKS                       R1 R0 K0 ["state"]
        5 GETTABLEKS                       R1 R1 K1 ["enabled"]
        7 JUMPIFNOT                        R1 ; [+5]
        8 GETTABLEKS                       R1 R0 K2 ["terrainMaterialTelemetry"]
       10 NAMECALL                         R1 R1 K3 ["reportEditorOpened"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R3 R0 K0 ["button"]
        2 GETTABLEKS                       R5 R0 K1 ["state"]
        4 GETTABLEKS                       R5 R5 K2 ["enabled"]
        6 NAMECALL                         R3 R3 K3 ["SetActive"]
        8 CALL                             R3 2 0
        9 GETUPVAL                         R3 0
       10 CALL                             R3 0 1
       11 JUMPIFNOT                        R3 ; [+13]
       12 GETTABLEKS                       R3 R2 K2 ["enabled"]
       14 JUMPIF                           R3 ; [+10]
       15 GETTABLEKS                       R3 R0 K1 ["state"]
       17 GETTABLEKS                       R3 R3 K2 ["enabled"]
       19 JUMPIFNOT                        R3 ; [+5]
       20 GETTABLEKS                       R3 R0 K4 ["terrainMaterialTelemetry"]
       22 NAMECALL                         R3 R3 K5 ["reportEditorOpened"]
       24 CALL                             R3 1 0
       25 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["sourceMaterialChangedConnection"]
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["sourceMaterialChangedConnection"]
        5 NAMECALL                         R1 R1 K1 ["Disconnect"]
        7 CALL                             R1 1 0
        8 GETTABLEKS                       R1 R0 K2 ["terrainPaletteSelectionChangedConnection"]
       10 JUMPIFNOT                        R1 ; [+5]
       11 GETTABLEKS                       R1 R0 K2 ["terrainPaletteSelectionChangedConnection"]
       13 NAMECALL                         R1 R1 K1 ["Disconnect"]
       15 CALL                             R1 1 0
       16 GETTABLEKS                       R1 R0 K3 ["terrainPaletteEditorReadyConnection"]
       18 JUMPIFNOT                        R1 ; [+5]
       19 GETTABLEKS                       R1 R0 K3 ["terrainPaletteEditorReadyConnection"]
       21 NAMECALL                         R1 R1 K1 ["Disconnect"]
       23 CALL                             R1 1 0
       24 GETTABLEKS                       R1 R0 K4 ["pluginController"]
       26 NAMECALL                         R1 R1 K5 ["destroy"]
       28 CALL                             R1 1 0
       29 GETTABLEKS                       R1 R0 K6 ["toolController"]
       31 NAMECALL                         R1 R1 K5 ["destroy"]
       33 CALL                             R1 1 0
       34 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Plugin"]
        6 GETTABLEKS                       R4 R2 K3 ["enabled"]
        8 NEWTABLE                         R5 0 9
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K4 ["new"]
       13 MOVE                             R7 R3
       14 CALL                             R6 1 1
       15 GETUPVAL                         R7 1
       16 GETTABLEKS                       R7 R7 K4 ["new"]
       18 NAMECALL                         R8 R3 K5 ["getMouse"]
       20 CALL                             R8 1 -1
       21 CALL                             R7 -1 1
       22 GETTABLEKS                       R8 R0 K6 ["stylizer"]
       24 GETTABLEKS                       R9 R0 K7 ["localization"]
       26 GETTABLEKS                       R10 R0 K8 ["analytics"]
       28 GETTABLEKS                       R11 R0 K9 ["shortcutController"]
       30 GETTABLEKS                       R12 R0 K10 ["pluginController"]
       32 GETTABLEKS                       R13 R0 K11 ["studioServices"]
       34 GETTABLEKS                       R14 R0 K12 ["toolController"]
       36 SETLIST                          R5 R6 9 [1]
       38 MOVE                             R7 R5
       39 GETUPVAL                         R8 2
       40 GETTABLEKS                       R8 R8 K4 ["new"]
       42 GETTABLEKS                       R9 R0 K13 ["design"]
       44 CALL                             R8 1 -1
       45 FASTCALL                         TABLE_INSERT ; [+2]
       46 GETIMPORT                        R6 K16 [table.insert]
       48 CALL                             R6 -1 0
       49 GETUPVAL                         R6 3
       50 GETTABLEKS                       R6 R6 K17 ["provide"]
       52 MOVE                             R7 R5
       53 DUPTABLE                         R8 K20 [{"ExpandedTerrainRestartDialog", "MainWidget"}]
       54 GETUPVAL                         R9 4
       55 GETTABLEKS                       R9 R9 K21 ["createElement"]
       57 GETUPVAL                         R10 5
       58 DUPTABLE                         R11 K26 [{"reloadRequiredSignal", "sessionRestartAnnouncedSignal", "sessionRestartCancelledSignal", "overlayGui"}]
       59 GETTABLEKS                       R12 R0 K27 ["gridBackendReloadRequiredSignal"]
       61 SETTABLEKS                       R12 R11 K22 ["reloadRequiredSignal"]
       63 GETTABLEKS                       R12 R0 K23 ["sessionRestartAnnouncedSignal"]
       65 SETTABLEKS                       R12 R11 K23 ["sessionRestartAnnouncedSignal"]
       67 GETTABLEKS                       R12 R0 K24 ["sessionRestartCancelledSignal"]
       69 SETTABLEKS                       R12 R11 K24 ["sessionRestartCancelledSignal"]
       71 GETTABLEKS                       R13 R1 K28 ["PluginLoaderContext"]
       73 JUMPIFNOT                        R13 ; [+5]
       74 GETTABLEKS                       R12 R1 K28 ["PluginLoaderContext"]
       76 GETTABLEKS                       R12 R12 K29 ["mainDockWidget"]
       78 JUMP                             ; [+1]
       79 LOADNIL                          R12
       80 SETTABLEKS                       R12 R11 K25 ["overlayGui"]
       82 CALL                             R9 2 1
       83 SETTABLEKS                       R9 R8 K18 ["ExpandedTerrainRestartDialog"]
       85 GETUPVAL                         R9 4
       86 GETTABLEKS                       R9 R9 K21 ["createElement"]
       88 GETUPVAL                         R10 6
       89 NEWTABLE                         R11 16 0
       91 LOADK                            R12 K30 ["TerrainEditor"]
       92 SETTABLEKS                       R12 R11 K31 ["Id"]
       94 SETTABLEKS                       R4 R11 K32 ["Enabled"]
       96 GETTABLEKS                       R12 R0 K7 ["localization"]
       98 LOADK                            R14 K2 ["Plugin"]
       99 LOADK                            R15 K33 ["Name"]
      100 NAMECALL                         R12 R12 K34 ["getText"]
      102 CALL                             R12 3 1
      103 SETTABLEKS                       R12 R11 K35 ["Title"]
      105 GETIMPORT                        R12 K39 [Enum.ZIndexBehavior.Sibling]
      107 SETTABLEKS                       R12 R11 K37 ["ZIndexBehavior"]
      109 GETIMPORT                        R12 K42 [Enum.InitialDockState.Left]
      111 SETTABLEKS                       R12 R11 K40 ["InitialDockState"]
      113 GETIMPORT                        R12 K44 [Vector2.new]
      115 LOADN                            R13 640
      116 LOADN                            R14 480
      117 CALL                             R12 2 1
      118 SETTABLEKS                       R12 R11 K45 ["Size"]
      120 GETIMPORT                        R12 K44 [Vector2.new]
      122 LOADN                            R13 350
      123 LOADN                            R14 200
      124 CALL                             R12 2 1
      125 SETTABLEKS                       R12 R11 K46 ["MinSize"]
      127 GETTABLEKS                       R12 R0 K47 ["onClose"]
      129 SETTABLEKS                       R12 R11 K48 ["OnClose"]
      131 LOADB                            R12 1
      132 SETTABLEKS                       R12 R11 K49 ["ShouldRestore"]
      134 GETTABLEKS                       R12 R0 K50 ["onCreated"]
      136 SETTABLEKS                       R12 R11 K51 ["OnWidgetCreated"]
      138 GETTABLEKS                       R12 R0 K52 ["onFocused"]
      140 SETTABLEKS                       R12 R11 K53 ["OnWidgetFocused"]
      142 GETTABLEKS                       R12 R0 K54 ["onUnfocused"]
      144 SETTABLEKS                       R12 R11 K55 ["OnWidgetFocusReleased"]
      146 GETTABLEKS                       R12 R0 K56 ["onRestore"]
      148 SETTABLEKS                       R12 R11 K57 ["OnWidgetRestored"]
      150 GETTABLEKS                       R13 R0 K0 ["props"]
      152 GETTABLEKS                       R13 R13 K28 ["PluginLoaderContext"]
      154 JUMPIFNOT                        R13 ; [+7]
      155 GETTABLEKS                       R12 R0 K0 ["props"]
      157 GETTABLEKS                       R12 R12 K28 ["PluginLoaderContext"]
      159 GETTABLEKS                       R12 R12 K29 ["mainDockWidget"]
      161 JUMP                             ; [+1]
      162 LOADNIL                          R12
      163 SETTABLEKS                       R12 R11 K58 ["Widget"]
      165 GETUPVAL                         R12 7
      166 GETTABLEKS                       R12 R12 K59 ["Change"]
      168 GETTABLEKS                       R12 R12 K32 ["Enabled"]
      170 GETTABLEKS                       R13 R0 K60 ["onWidgetEnabledChanged"]
      172 SETTABLE                         R13 R11 R12
      173 GETUPVAL                         R13 8
      174 CALL                             R13 0 1
      175 JUMPIF                           R13 ; [+3]
      176 GETUPVAL                         R13 9
      177 CALL                             R13 0 1
      178 JUMPIFNOT                        R13 ; [+22]
      179 DUPTABLE                         R12 K62 [{"Provider"}]
      180 GETUPVAL                         R13 4
      181 GETTABLEKS                       R13 R13 K21 ["createElement"]
      183 GETUPVAL                         R14 10
      184 DUPTABLE                         R15 K64 [{"onStyleSheetChange"}]
      185 GETTABLEKS                       R16 R0 K65 ["onFoundationStyleSheetChange"]
      187 SETTABLEKS                       R16 R15 K63 ["onStyleSheetChange"]
      189 DUPTABLE                         R16 K67 [{"App"}]
      190 GETUPVAL                         R17 4
      191 GETTABLEKS                       R17 R17 K21 ["createElement"]
      193 GETUPVAL                         R18 11
      194 CALL                             R17 1 1
      195 SETTABLEKS                       R17 R16 K66 ["App"]
      197 CALL                             R13 3 1
      198 SETTABLEKS                       R13 R12 K61 ["Provider"]
      200 JUMP                             ; [+8]
      201 DUPTABLE                         R12 K67 [{"App"}]
      202 GETUPVAL                         R13 4
      203 GETTABLEKS                       R13 R13 K21 ["createElement"]
      205 GETUPVAL                         R14 11
      206 CALL                             R13 1 1
      207 SETTABLEKS                       R13 R12 K66 ["App"]
      209 CALL                             R9 3 1
      210 SETTABLEKS                       R9 R8 K19 ["MainWidget"]
      212 LOADB                            R9 1
      213 CALL                             R6 3 -1
      214 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Packages"]
       11 GETTABLEKS                       R2 R2 K6 ["Analytics"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K5 ["Packages"]
       18 GETTABLEKS                       R3 R3 K7 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K4 [require]
       23 GETTABLEKS                       R4 R0 K5 ["Packages"]
       25 GETTABLEKS                       R4 R4 K8 ["ReactRoblox"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K4 [require]
       30 GETTABLEKS                       R5 R0 K5 ["Packages"]
       32 GETTABLEKS                       R5 R5 K9 ["SharedPluginConstants"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K4 [require]
       37 GETTABLEKS                       R6 R0 K5 ["Packages"]
       39 GETTABLEKS                       R6 R6 K10 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K4 [require]
       44 GETTABLEKS                       R7 R0 K5 ["Packages"]
       46 GETTABLEKS                       R7 R7 K11 ["TerrainPalette"]
       48 CALL                             R6 1 1
       49 GETTABLEKS                       R7 R5 K12 ["Components"]
       51 GETTABLEKS                       R7 R7 K13 ["FoundationProviderAdapter"]
       53 GETIMPORT                        R8 K4 [require]
       55 GETTABLEKS                       R9 R0 K5 ["Packages"]
       57 GETTABLEKS                       R9 R9 K14 ["Framework"]
       59 CALL                             R8 1 1
       60 GETIMPORT                        R9 K4 [require]
       62 GETTABLEKS                       R10 R0 K5 ["Packages"]
       64 GETTABLEKS                       R10 R10 K15 ["MaterialFramework"]
       66 CALL                             R9 1 1
       67 GETTABLEKS                       R10 R8 K16 ["UI"]
       69 GETTABLEKS                       R11 R10 K17 ["DockWidget"]
       71 GETTABLEKS                       R12 R8 K18 ["ContextServices"]
       73 GETTABLEKS                       R13 R12 K19 ["Plugin"]
       75 GETTABLEKS                       R14 R12 K20 ["Mouse"]
       77 GETTABLEKS                       R15 R12 K21 ["Design"]
       79 GETTABLEKS                       R16 R8 K22 ["Styling"]
       81 GETTABLEKS                       R16 R16 K23 ["registerPluginStyles"]
       83 GETTABLEKS                       R17 R8 K24 ["Util"]
       85 GETTABLEKS                       R17 R17 K25 ["CrossPluginCommunication"]
       87 GETTABLEKS                       R18 R9 K26 ["Context"]
       89 GETTABLEKS                       R18 R18 K27 ["StudioServices"]
       91 GETIMPORT                        R19 K4 [require]
       93 GETTABLEKS                       R20 R0 K28 ["Src"]
       95 GETTABLEKS                       R20 R20 K29 ["Resources"]
       97 GETTABLEKS                       R20 R20 K30 ["MakeTheme"]
       99 CALL                             R19 1 1
      100 GETTABLEKS                       R20 R0 K28 ["Src"]
      102 GETTABLEKS                       R20 R20 K29 ["Resources"]
      104 GETTABLEKS                       R20 R20 K31 ["Localization"]
      106 GETTABLEKS                       R20 R20 K32 ["SourceStrings"]
      108 GETTABLEKS                       R21 R0 K28 ["Src"]
      110 GETTABLEKS                       R21 R21 K29 ["Resources"]
      112 GETTABLEKS                       R21 R21 K31 ["Localization"]
      114 GETTABLEKS                       R21 R21 K33 ["LocalizedStrings"]
      116 GETTABLEKS                       R22 R0 K28 ["Src"]
      118 GETTABLEKS                       R22 R22 K12 ["Components"]
      120 GETIMPORT                        R23 K4 [require]
      122 GETTABLEKS                       R24 R22 K34 ["App"]
      124 CALL                             R23 1 1
      125 GETIMPORT                        R24 K4 [require]
      127 GETTABLEKS                       R25 R22 K35 ["ExpandedTerrainRestartDialog"]
      129 GETTABLEKS                       R25 R25 K36 ["Controller"]
      131 CALL                             R24 1 1
      132 GETTABLEKS                       R25 R0 K28 ["Src"]
      134 GETTABLEKS                       R25 R25 K37 ["Controllers"]
      136 GETIMPORT                        R26 K4 [require]
      138 GETTABLEKS                       R27 R25 K38 ["ShortcutController"]
      140 CALL                             R26 1 1
      141 GETIMPORT                        R27 K4 [require]
      143 GETTABLEKS                       R28 R25 K39 ["PluginController"]
      145 CALL                             R27 1 1
      146 GETIMPORT                        R28 K4 [require]
      148 GETTABLEKS                       R29 R25 K40 ["ToolController"]
      150 CALL                             R28 1 1
      151 GETIMPORT                        R29 K4 [require]
      153 GETTABLEKS                       R30 R0 K28 ["Src"]
      155 GETTABLEKS                       R30 R30 K29 ["Resources"]
      157 GETTABLEKS                       R30 R30 K41 ["AnalyticsHandlers"]
      159 CALL                             R29 1 1
      160 GETIMPORT                        R30 K4 [require]
      162 GETTABLEKS                       R31 R0 K28 ["Src"]
      164 GETTABLEKS                       R31 R31 K24 ["Util"]
      166 GETTABLEKS                       R31 R31 K42 ["TerrainMaterialTelemetry"]
      168 CALL                             R30 1 1
      169 GETIMPORT                        R31 K4 [require]
      171 GETTABLEKS                       R32 R0 K28 ["Src"]
      173 GETTABLEKS                       R32 R32 K43 ["Types"]
      175 CALL                             R31 1 1
      176 GETTABLEKS                       R32 R31 K44 ["Category"]
      178 GETTABLEKS                       R33 R31 K45 ["MaterialSettings"]
      180 GETTABLEKS                       R34 R31 K46 ["Storage"]
      182 GETTABLEKS                       R35 R31 K47 ["Tool"]
      184 GETTABLEKS                       R36 R4 K48 ["TERRAIN"]
      186 GETTABLEKS                       R37 R6 K49 ["TerrainMaterialPickerProtocol"]
      188 GETIMPORT                        R38 K4 [require]
      190 GETTABLEKS                       R39 R0 K28 ["Src"]
      192 GETTABLEKS                       R39 R39 K50 ["Flags"]
      194 GETTABLEKS                       R39 R39 K51 ["getEngineFeatureTerrainTeamCreateNewRestartFlow"]
      196 CALL                             R38 1 1
      197 GETIMPORT                        R39 K4 [require]
      199 GETTABLEKS                       R40 R0 K28 ["Src"]
      201 GETTABLEKS                       R40 R40 K50 ["Flags"]
      203 GETTABLEKS                       R40 R40 K52 ["getFFlagEnableTerrainPalette"]
      205 CALL                             R39 1 1
      206 GETIMPORT                        R40 K4 [require]
      208 GETTABLEKS                       R41 R0 K28 ["Src"]
      210 GETTABLEKS                       R41 R41 K50 ["Flags"]
      212 GETTABLEKS                       R41 R41 K53 ["getFFlagMigrateTerrainEditorTelemetryToV2"]
      214 CALL                             R40 1 1
      215 GETIMPORT                        R41 K4 [require]
      217 GETTABLEKS                       R42 R0 K28 ["Src"]
      219 GETTABLEKS                       R42 R42 K50 ["Flags"]
      221 GETTABLEKS                       R42 R42 K54 ["getFFlagTerrainEditorMigrateFoundationFonts"]
      223 CALL                             R41 1 1
      224 GETTABLEKS                       R42 R2 K55 ["PureComponent"]
      226 LOADK                            R44 K56 ["MainPlugin"]
      227 NAMECALL                         R42 R42 K57 ["extend"]
      229 CALL                             R42 2 1
      230 DUPCLOSURE                       R43 K58 [PROTO_12]
      231 CAPTURE                          VAL R38
      232 CAPTURE                          VAL R35
      233 CAPTURE                          VAL R12
      234 CAPTURE                          VAL R9
      235 CAPTURE                          VAL R8
      236 CAPTURE                          VAL R20
      237 CAPTURE                          VAL R21
      238 CAPTURE                          VAL R30
      239 CAPTURE                          VAL R1
      240 CAPTURE                          VAL R29
      241 CAPTURE                          VAL R26
      242 CAPTURE                          VAL R27
      243 CAPTURE                          VAL R18
      244 CAPTURE                          VAL R19
      245 CAPTURE                          VAL R28
      246 CAPTURE                          VAL R39
      247 CAPTURE                          VAL R17
      248 CAPTURE                          VAL R36
      249 CAPTURE                          VAL R32
      250 CAPTURE                          VAL R33
      251 CAPTURE                          VAL R34
      252 CAPTURE                          VAL R37
      253 CAPTURE                          VAL R5
      254 CAPTURE                          VAL R16
      255 SETTABLEKS                       R43 R42 K59 ["init"]
      257 DUPCLOSURE                       R43 K60 [PROTO_13]
      258 CAPTURE                          VAL R40
      259 SETTABLEKS                       R43 R42 K61 ["didMount"]
      261 DUPCLOSURE                       R43 K62 [PROTO_14]
      262 CAPTURE                          VAL R40
      263 SETTABLEKS                       R43 R42 K63 ["didUpdate"]
      265 DUPCLOSURE                       R43 K64 [PROTO_15]
      266 SETTABLEKS                       R43 R42 K65 ["willUnmount"]
      268 DUPCLOSURE                       R43 K66 [PROTO_16]
      269 CAPTURE                          VAL R13
      270 CAPTURE                          VAL R14
      271 CAPTURE                          VAL R15
      272 CAPTURE                          VAL R12
      273 CAPTURE                          VAL R2
      274 CAPTURE                          VAL R24
      275 CAPTURE                          VAL R11
      276 CAPTURE                          VAL R3
      277 CAPTURE                          VAL R39
      278 CAPTURE                          VAL R41
      279 CAPTURE                          VAL R7
      280 CAPTURE                          VAL R23
      281 SETTABLEKS                       R43 R42 K67 ["render"]
      283 RETURN                           R42 1
