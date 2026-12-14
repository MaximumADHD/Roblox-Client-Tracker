PROTO_0:
        0 DUPTABLE                         R1 K1 [{"catalogRefreshKey"}]
        1 GETTABLEKS                       R3 R0 K0 ["catalogRefreshKey"]
        3 ADDK                             R2 R3 K2 [1]
        4 SETTABLEKS                       R2 R1 K0 ["catalogRefreshKey"]
        6 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["telemetry"]
        3 MOVE                             R3 R0
        4 NAMECALL                         R1 R1 K1 ["onEvent"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["TerrainMaterialPickerProtocol"]
        3 GETTABLEKS                       R2 R2 K1 ["isValidSlotIndex"]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 JUMPIF                           R2 ; [+10]
        8 JUMPIFNOTEQKS                    R1 K2 ["externalRequest"] ; [+7]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K3 ["telemetry"]
       13 NAMECALL                         R2 R2 K4 ["reportInvalidExternalSelection"]
       15 CALL                             R2 1 0
       16 LOADB                            R2 0
       17 RETURN                           R2 1
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R2 R2 K5 ["selectedSlotIndex"]
       21 JUMPIFNOTEQ                      R0 R2 ; [+3]
       23 LOADB                            R2 1
       24 RETURN                           R2 1
       25 DUPTABLE                         R2 K8 [{"id", "slotIndex"}]
       26 GETUPVAL                         R3 1
       27 GETTABLEKS                       R3 R3 K9 ["nextSelectionRequestId"]
       29 SETTABLEKS                       R3 R2 K6 ["id"]
       31 SETTABLEKS                       R0 R2 K7 ["slotIndex"]
       33 GETUPVAL                         R3 1
       34 GETTABLEKS                       R4 R3 K9 ["nextSelectionRequestId"]
       36 ADDK                             R4 R4 K10 [1]
       37 SETTABLEKS                       R4 R3 K9 ["nextSelectionRequestId"]
       39 JUMPIFNOTEQKS                    R1 K2 ["externalRequest"] ; [+10]
       41 GETUPVAL                         R3 1
       42 GETTABLEKS                       R3 R3 K3 ["telemetry"]
       44 GETTABLEKS                       R5 R2 K6 ["id"]
       46 NAMECALL                         R3 R3 K11 ["beginExternalSelection"]
       48 CALL                             R3 2 0
       49 JUMP                             ; [+6]
       50 GETUPVAL                         R3 1
       51 GETTABLEKS                       R3 R3 K3 ["telemetry"]
       53 NAMECALL                         R3 R3 K12 ["clearPendingExternalSelection"]
       55 CALL                             R3 1 0
       56 GETUPVAL                         R3 1
       57 DUPTABLE                         R5 K14 [{"selectionRequest"}]
       58 SETTABLEKS                       R2 R5 K13 ["selectionRequest"]
       60 NAMECALL                         R3 R3 K15 ["setState"]
       62 CALL                             R3 2 0
       63 LOADB                            R3 1
       64 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADK                            R3 K0 ["externalRequest"]
        3 CALL                             R1 2 1
        4 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADK                            R3 K0 ["sourceSync"]
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["selectedSlotIndex"]
        3 JUMPIFEQKNIL                     R0 ; [+13]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["communication"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K2 ["CPC_EVENTS"]
       11 GETTABLEKS                       R3 R3 K3 ["TERRAIN_PALETTE_SELECTION_CHANGED"]
       13 MOVE                             R4 R0
       14 NAMECALL                         R1 R1 K4 ["Fire"]
       16 CALL                             R1 3 0
       17 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["selectedSlotIndex"]
        3 JUMPIFEQKNIL                     R0 ; [+8]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K1 ["onSelectionChanged"]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K0 ["selectedSlotIndex"]
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 1
        3 GETUPVAL                         R3 1
        4 SETLIST                          R2 R3 1 [1]
        6 NAMECALL                         R0 R0 K0 ["GetAsync"]
        8 CALL                             R0 2 1
        9 GETTABLEN                        R1 R0 1
       10 GETUPVAL                         R2 2
       11 DUPTABLE                         R4 K2 [{"enabled"}]
       12 GETTABLEKS                       R5 R1 K3 ["Checked"]
       14 SETTABLEKS                       R5 R4 K1 ["enabled"]
       16 NAMECALL                         R2 R2 K4 ["setState"]
       18 CALL                             R2 2 0
       19 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R1 K2 [task.cancel]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 0
        4 GETUPVAL                         R1 1
        5 DUPTABLE                         R3 K4 [{"enabled"}]
        6 GETTABLEKS                       R4 R0 K5 ["Checked"]
        8 SETTABLEKS                       R4 R3 K3 ["enabled"]
       10 NAMECALL                         R1 R1 K6 ["setState"]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R0 K2 [task.defer]
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 2
        8 GETUPVAL                         R2 0
        9 GETUPVAL                         R4 1
       10 NAMECALL                         R2 R2 K3 ["BindToChangedAsync"]
       12 CALL                             R2 2 1
       13 NEWCLOSURE                       R4 P1
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U2
       16 NAMECALL                         R2 R2 K4 ["Connect"]
       18 CALL                             R2 2 1
       19 SETTABLEKS                       R2 R1 K5 ["syncStateWithActionConnection"]
       21 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["enabled"]
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETIMPORT                        R0 K4 [task.spawn]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["enabled"]
        5 JUMPIFEQ                         R0 R1 ; [+7]
        7 GETIMPORT                        R1 K4 [task.spawn]
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U2
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["Enabled"]
        2 JUMPIFNOT                        R1 ; [+12]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["state"]
        6 GETTABLEKS                       R1 R1 K2 ["enabled"]
        8 JUMPIF                           R1 ; [+6]
        9 GETIMPORT                        R1 K5 [task.spawn]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U2
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_17:
        0 GETTABLEKS                       R2 R1 K0 ["Plugin"]
        2 GETTABLEKS                       R3 R1 K1 ["PluginLoaderContext"]
        4 GETTABLEKS                       R3 R3 K2 ["mainDockWidget"]
        6 LOADK                            R6 K3 ["Actions"]
        7 NAMECALL                         R4 R2 K4 ["GetPluginComponent"]
        9 CALL                             R4 2 1
       10 DUPTABLE                         R5 K10 [{["catalogRefreshKey"] = 0, ["enabled"], ["selectionRequest"] = }]
       11 LOADB                            R6 0
       12 JUMPIFEQKNIL                     R3 ; [+3]
       14 GETTABLEKS                       R6 R3 K11 ["Enabled"]
       16 SETTABLEKS                       R6 R5 K7 ["enabled"]
       18 SETTABLEKS                       R5 R0 K12 ["state"]
       20 GETUPVAL                         R5 0
       21 CALL                             R5 0 1
       22 JUMPIFNOT                        R5 ; [+8]
       23 GETUPVAL                         R5 1
       24 GETTABLEKS                       R5 R5 K13 ["TerrainPalettePreferences"]
       26 GETTABLEKS                       R5 R5 K14 ["new"]
       28 CALL                             R5 0 1
       29 SETTABLEKS                       R5 R0 K15 ["preferences"]
       31 LOADN                            R5 1
       32 SETTABLEKS                       R5 R0 K16 ["nextSelectionRequestId"]
       34 GETUPVAL                         R5 2
       35 GETTABLEKS                       R5 R5 K14 ["new"]
       37 GETTABLEKS                       R6 R1 K17 ["Telemetry"]
       39 JUMPIF                           R6 ; [+3]
       40 GETUPVAL                         R6 3
       41 GETTABLEKS                       R6 R6 K18 ["TelemetryServiceInterface"]
       43 GETTABLEKS                       R7 R0 K12 ["state"]
       45 GETTABLEKS                       R7 R7 K7 ["enabled"]
       47 CALL                             R5 2 1
       48 SETTABLEKS                       R5 R0 K19 ["telemetry"]
       50 NEWCLOSURE                       R5 P0
       51 CAPTURE                          VAL R0
       52 SETTABLEKS                       R5 R0 K20 ["onTerrainPaletteEvent"]
       54 GETUPVAL                         R5 4
       55 GETTABLEKS                       R5 R5 K14 ["new"]
       57 GETUPVAL                         R6 5
       58 GETTABLEKS                       R6 R6 K21 ["EDITOR_CPC_ID"]
       60 CALL                             R5 1 1
       61 SETTABLEKS                       R5 R0 K22 ["communication"]
       63 NEWCLOSURE                       R5 P1
       64 CAPTURE                          UPVAL U1
       65 CAPTURE                          VAL R0
       66 NEWCLOSURE                       R6 P2
       67 CAPTURE                          VAL R5
       68 SETTABLEKS                       R6 R0 K23 ["selectSlot"]
       70 GETTABLEKS                       R6 R0 K22 ["communication"]
       72 GETUPVAL                         R8 5
       73 GETTABLEKS                       R8 R8 K24 ["CPC_CALLBACKS"]
       75 GETTABLEKS                       R8 R8 K25 ["SELECT_SLOT"]
       77 GETTABLEKS                       R9 R0 K23 ["selectSlot"]
       79 NAMECALL                         R6 R6 K26 ["OnInvoke"]
       81 CALL                             R6 3 0
       82 GETTABLEKS                       R6 R0 K22 ["communication"]
       84 GETUPVAL                         R8 5
       85 GETTABLEKS                       R8 R8 K24 ["CPC_CALLBACKS"]
       87 GETTABLEKS                       R8 R8 K25 ["SELECT_SLOT"]
       89 NAMECALL                         R6 R6 K27 ["getFunction"]
       91 CALL                             R6 2 1
       92 SETTABLEKS                       R6 R0 K28 ["selectSlotFunction"]
       94 GETTABLEKS                       R6 R0 K22 ["communication"]
       96 GETUPVAL                         R8 5
       97 GETTABLEKS                       R8 R8 K29 ["CPC_EVENTS"]
       99 GETTABLEKS                       R8 R8 K30 ["TERRAIN_EDITOR_SOURCE_MATERIAL_CHANGED"]
      101 NEWCLOSURE                       R9 P3
      102 CAPTURE                          VAL R5
      103 NAMECALL                         R6 R6 K31 ["Connect"]
      105 CALL                             R6 3 1
      106 SETTABLEKS                       R6 R0 K32 ["sourceMaterialChangedConnection"]
      108 NEWCLOSURE                       R6 P4
      109 CAPTURE                          VAL R0
      110 CAPTURE                          UPVAL U5
      111 SETTABLEKS                       R6 R0 K33 ["onSelectionChanged"]
      113 GETTABLEKS                       R6 R0 K22 ["communication"]
      115 GETUPVAL                         R8 5
      116 GETTABLEKS                       R8 R8 K29 ["CPC_EVENTS"]
      118 GETTABLEKS                       R8 R8 K34 ["TERRAIN_EDITOR_READY"]
      120 NEWCLOSURE                       R9 P5
      121 CAPTURE                          VAL R0
      122 NAMECALL                         R6 R6 K31 ["Connect"]
      124 CALL                             R6 3 1
      125 SETTABLEKS                       R6 R0 K35 ["terrainEditorReadyConnection"]
      127 GETTABLEKS                       R6 R0 K22 ["communication"]
      129 GETUPVAL                         R8 5
      130 GETTABLEKS                       R8 R8 K29 ["CPC_EVENTS"]
      132 GETTABLEKS                       R8 R8 K36 ["TERRAIN_PALETTE_EDITOR_READY"]
      134 NAMECALL                         R6 R6 K37 ["Fire"]
      136 CALL                             R6 2 0
      137 GETIMPORT                        R6 K40 [task.spawn]
      139 NEWCLOSURE                       R7 P6
      140 CAPTURE                          VAL R4
      141 CAPTURE                          UPVAL U6
      142 CAPTURE                          VAL R0
      143 CALL                             R6 1 0
      144 NEWCLOSURE                       R6 P7
      145 CAPTURE                          VAL R0
      146 CAPTURE                          VAL R4
      147 CAPTURE                          UPVAL U6
      148 SETTABLEKS                       R6 R0 K41 ["onClose"]
      150 NEWCLOSURE                       R6 P8
      151 CAPTURE                          VAL R0
      152 CAPTURE                          VAL R4
      153 CAPTURE                          UPVAL U6
      154 SETTABLEKS                       R6 R0 K42 ["onRestore"]
      156 NEWCLOSURE                       R6 P9
      157 CAPTURE                          VAL R0
      158 CAPTURE                          VAL R4
      159 CAPTURE                          UPVAL U6
      160 SETTABLEKS                       R6 R0 K43 ["onWidgetEnabledChanged"]
      162 GETUPVAL                         R6 7
      163 GETTABLEKS                       R6 R6 K44 ["Localization"]
      165 GETTABLEKS                       R6 R6 K14 ["new"]
      167 DUPTABLE                         R7 K49 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "TerrainPaletteEditor"}]
      168 GETUPVAL                         R8 8
      169 SETTABLEKS                       R8 R7 K45 ["stringResourceTable"]
      171 GETUPVAL                         R8 9
      172 SETTABLEKS                       R8 R7 K46 ["translationResourceTable"]
      174 CALL                             R6 1 1
      175 SETTABLEKS                       R6 R0 K50 ["localizationLEGACY"]
      177 GETUPVAL                         R6 1
      178 GETTABLEKS                       R6 R6 K44 ["Localization"]
      180 GETTABLEKS                       R6 R6 K51 ["createLocalization"]
      182 CALL                             R6 0 1
      183 SETTABLEKS                       R6 R0 K52 ["localization"]
      185 GETUPVAL                         R6 10
      186 GETTABLEKS                       R6 R6 K53 ["Util"]
      188 GETTABLEKS                       R6 R6 K54 ["createFoundationDesignBinding"]
      190 CALL                             R6 0 2
      191 SETTABLEKS                       R7 R0 K55 ["onFoundationStyleSheetChange"]
      193 GETUPVAL                         R8 11
      194 MOVE                             R9 R2
      195 LOADNIL                          R10
      196 LOADNIL                          R11
      197 NEWTABLE                         R12 0 1
      199 MOVE                             R13 R6
      200 SETLIST                          R12 R13 1 [1]
      202 CALL                             R8 4 1
      203 SETTABLEKS                       R8 R0 K56 ["design"]
      205 GETUPVAL                         R8 12
      206 GETTABLEKS                       R8 R8 K14 ["new"]
      208 CALL                             R8 0 1
      209 SETTABLEKS                       R8 R0 K57 ["catalogChangePublisher"]
      211 GETUPVAL                         R8 13
      212 GETTABLEKS                       R8 R8 K14 ["new"]
      214 NEWCLOSURE                       R9 P10
      215 CAPTURE                          VAL R0
      216 CAPTURE                          UPVAL U14
      217 CALL                             R8 1 1
      218 SETTABLEKS                       R8 R0 K58 ["catalogChangeSubscriber"]
      220 RETURN                           R0 0

PROTO_18:
        0 GETTABLEKS                       R3 R2 K0 ["enabled"]
        2 GETTABLEKS                       R4 R0 K1 ["state"]
        4 GETTABLEKS                       R4 R4 K0 ["enabled"]
        6 JUMPIFNOTEQ                      R3 R4 ; [+2]
        8 RETURN                           R0 0
        9 GETTABLEKS                       R3 R0 K2 ["telemetry"]
       11 GETTABLEKS                       R5 R0 K1 ["state"]
       13 GETTABLEKS                       R5 R5 K0 ["enabled"]
       15 NAMECALL                         R3 R3 K3 ["setEditorEnabled"]
       17 CALL                             R3 2 0
       18 RETURN                           R0 0

PROTO_19:
        0 RETURN                           R0 0

PROTO_20:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Plugin"]
        4 GETTABLEKS                       R3 R0 K2 ["state"]
        6 GETTABLEKS                       R3 R3 K3 ["enabled"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K4 ["provide"]
       11 NEWTABLE                         R5 0 4
       13 GETUPVAL                         R6 1
       14 GETTABLEKS                       R6 R6 K5 ["new"]
       16 MOVE                             R7 R2
       17 CALL                             R6 1 1
       18 GETUPVAL                         R7 2
       19 GETTABLEKS                       R7 R7 K5 ["new"]
       21 NAMECALL                         R8 R2 K6 ["getMouse"]
       23 CALL                             R8 1 -1
       24 CALL                             R7 -1 1
       25 GETUPVAL                         R8 3
       26 GETTABLEKS                       R8 R8 K5 ["new"]
       28 GETTABLEKS                       R9 R0 K7 ["design"]
       30 CALL                             R8 1 1
       31 GETTABLEKS                       R9 R0 K8 ["localizationLEGACY"]
       33 SETLIST                          R5 R6 4 [1]
       35 DUPTABLE                         R6 K10 [{"MainWidget"}]
       36 GETUPVAL                         R7 4
       37 GETTABLEKS                       R7 R7 K11 ["createElement"]
       39 GETUPVAL                         R8 5
       40 NEWTABLE                         R9 16 0
       42 LOADK                            R10 K12 ["TerrainPaletteEditor"]
       43 SETTABLEKS                       R10 R9 K13 ["Id"]
       45 SETTABLEKS                       R3 R9 K14 ["Enabled"]
       47 GETTABLEKS                       R10 R0 K15 ["localization"]
       49 LOADK                            R12 K1 ["Plugin"]
       50 LOADK                            R13 K16 ["MenuItem"]
       51 NAMECALL                         R10 R10 K17 ["getText"]
       53 CALL                             R10 3 1
       54 SETTABLEKS                       R10 R9 K18 ["Title"]
       56 GETIMPORT                        R10 K22 [Enum.ZIndexBehavior.Sibling]
       58 SETTABLEKS                       R10 R9 K20 ["ZIndexBehavior"]
       60 GETIMPORT                        R10 K25 [Enum.InitialDockState.Float]
       62 SETTABLEKS                       R10 R9 K23 ["InitialDockState"]
       64 GETIMPORT                        R10 K27 [Vector2.new]
       66 LOADN                            R11 900
       67 LOADN                            R12 600
       68 CALL                             R10 2 1
       69 SETTABLEKS                       R10 R9 K28 ["Size"]
       71 GETIMPORT                        R10 K27 [Vector2.new]
       73 LOADN                            R11 250
       74 LOADN                            R12 400
       75 CALL                             R10 2 1
       76 SETTABLEKS                       R10 R9 K29 ["MinSize"]
       78 GETTABLEKS                       R10 R0 K30 ["onClose"]
       80 SETTABLEKS                       R10 R9 K31 ["OnClose"]
       82 LOADB                            R10 1
       83 SETTABLEKS                       R10 R9 K32 ["ShouldRestore"]
       85 GETTABLEKS                       R10 R0 K33 ["onRestore"]
       87 SETTABLEKS                       R10 R9 K34 ["OnWidgetRestored"]
       89 GETTABLEKS                       R10 R1 K35 ["PluginLoaderContext"]
       91 GETTABLEKS                       R10 R10 K36 ["mainDockWidget"]
       93 SETTABLEKS                       R10 R9 K37 ["Widget"]
       95 DUPCLOSURE                       R10 K38 [PROTO_19]
       96 SETTABLEKS                       R10 R9 K39 ["OnWidgetCreated"]
       98 GETTABLEKS                       R10 R0 K7 ["design"]
      100 SETTABLEKS                       R10 R9 K40 ["PluginDesign"]
      102 GETUPVAL                         R10 4
      103 GETTABLEKS                       R10 R10 K41 ["Change"]
      105 GETTABLEKS                       R10 R10 K14 ["Enabled"]
      107 GETTABLEKS                       R11 R0 K42 ["onWidgetEnabledChanged"]
      109 SETTABLE                         R11 R9 R10
      110 DUPTABLE                         R10 K44 [{"Content"}]
      111 GETUPVAL                         R11 4
      112 GETTABLEKS                       R11 R11 K11 ["createElement"]
      114 GETUPVAL                         R12 6
      115 DUPTABLE                         R13 K54 [{"preferences", "isVisible", "localization", "refreshKey", "selectionRequest", "onEvent", "onStyleSheetChange", "onCatalogChanged", "onSelectionChanged", "plugin"}]
      116 GETTABLEKS                       R14 R0 K45 ["preferences"]
      118 SETTABLEKS                       R14 R13 K45 ["preferences"]
      120 SETTABLEKS                       R3 R13 K46 ["isVisible"]
      122 GETTABLEKS                       R14 R0 K15 ["localization"]
      124 SETTABLEKS                       R14 R13 K15 ["localization"]
      126 GETTABLEKS                       R14 R0 K2 ["state"]
      128 GETTABLEKS                       R14 R14 K55 ["catalogRefreshKey"]
      130 SETTABLEKS                       R14 R13 K47 ["refreshKey"]
      132 GETTABLEKS                       R14 R0 K2 ["state"]
      134 GETTABLEKS                       R14 R14 K48 ["selectionRequest"]
      136 SETTABLEKS                       R14 R13 K48 ["selectionRequest"]
      138 GETTABLEKS                       R14 R0 K56 ["onTerrainPaletteEvent"]
      140 SETTABLEKS                       R14 R13 K49 ["onEvent"]
      142 GETTABLEKS                       R14 R0 K57 ["onFoundationStyleSheetChange"]
      144 SETTABLEKS                       R14 R13 K50 ["onStyleSheetChange"]
      146 GETTABLEKS                       R14 R0 K58 ["catalogChangePublisher"]
      148 GETTABLEKS                       R14 R14 K59 ["publish"]
      150 SETTABLEKS                       R14 R13 K51 ["onCatalogChanged"]
      152 GETTABLEKS                       R14 R0 K52 ["onSelectionChanged"]
      154 SETTABLEKS                       R14 R13 K52 ["onSelectionChanged"]
      156 SETTABLEKS                       R2 R13 K53 ["plugin"]
      158 CALL                             R11 2 1
      159 SETTABLEKS                       R11 R10 K43 ["Content"]
      161 CALL                             R7 3 1
      162 SETTABLEKS                       R7 R6 K9 ["MainWidget"]
      164 CALL                             R4 2 -1
      165 RETURN                           R4 -1

PROTO_21:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_22:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["preferences"]
        5 GETTABLEKS                       R1 R1 K1 ["destroy"]
        7 CALL                             R1 0 0
        8 GETTABLEKS                       R1 R0 K2 ["syncStateWithActionConnection"]
       10 JUMPIFNOT                        R1 ; [+5]
       11 GETTABLEKS                       R1 R0 K2 ["syncStateWithActionConnection"]
       13 NAMECALL                         R1 R1 K3 ["Disconnect"]
       15 CALL                             R1 1 0
       16 GETTABLEKS                       R1 R0 K4 ["selectSlotFunction"]
       18 GETTABLEKS                       R1 R1 K5 ["Parent"]
       20 JUMPIFEQKNIL                     R1 ; [+6]
       22 GETTABLEKS                       R1 R0 K4 ["selectSlotFunction"]
       24 DUPCLOSURE                       R2 K6 [PROTO_21]
       25 SETTABLEKS                       R2 R1 K7 ["OnInvoke"]
       27 LOADNIL                          R1
       28 SETTABLEKS                       R1 R0 K4 ["selectSlotFunction"]
       30 GETTABLEKS                       R1 R0 K8 ["sourceMaterialChangedConnection"]
       32 JUMPIFNOT                        R1 ; [+5]
       33 GETTABLEKS                       R1 R0 K8 ["sourceMaterialChangedConnection"]
       35 NAMECALL                         R1 R1 K3 ["Disconnect"]
       37 CALL                             R1 1 0
       38 GETTABLEKS                       R1 R0 K9 ["terrainEditorReadyConnection"]
       40 JUMPIFNOT                        R1 ; [+5]
       41 GETTABLEKS                       R1 R0 K9 ["terrainEditorReadyConnection"]
       43 NAMECALL                         R1 R1 K3 ["Disconnect"]
       45 CALL                             R1 1 0
       46 GETTABLEKS                       R1 R0 K10 ["localization"]
       48 NAMECALL                         R1 R1 K1 ["destroy"]
       50 CALL                             R1 1 0
       51 GETTABLEKS                       R1 R0 K11 ["catalogChangeSubscriber"]
       53 GETTABLEKS                       R1 R1 K12 ["cleanup"]
       55 CALL                             R1 0 0
       56 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPaletteEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Analytics"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["SharedPluginConstants"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R6 R2 K12 ["UI"]
       44 GETTABLEKS                       R6 R6 K13 ["DockWidget"]
       46 GETTABLEKS                       R7 R2 K14 ["ContextServices"]
       48 GETTABLEKS                       R8 R7 K15 ["Plugin"]
       50 GETTABLEKS                       R9 R7 K16 ["Mouse"]
       52 GETTABLEKS                       R10 R7 K17 ["Design"]
       54 GETTABLEKS                       R11 R5 K18 ["Util"]
       56 GETTABLEKS                       R11 R11 K19 ["StudioUri"]
       58 GETTABLEKS                       R12 R2 K20 ["Styling"]
       60 GETTABLEKS                       R12 R12 K21 ["registerPluginStyles"]
       62 GETTABLEKS                       R13 R2 K18 ["Util"]
       64 GETTABLEKS                       R13 R13 K22 ["CrossPluginCommunication"]
       66 GETIMPORT                        R14 K5 [require]
       68 GETTABLEKS                       R15 R0 K6 ["Packages"]
       70 GETTABLEKS                       R15 R15 K23 ["TerrainPalette"]
       72 CALL                             R14 1 1
       73 GETTABLEKS                       R15 R14 K24 ["Components"]
       75 GETTABLEKS                       R15 R15 K25 ["TerrainPaletteApp"]
       77 GETIMPORT                        R16 K5 [require]
       79 GETTABLEKS                       R17 R0 K26 ["Src"]
       81 GETTABLEKS                       R17 R17 K27 ["TerrainMaterialCatalogPublisher"]
       83 CALL                             R16 1 1
       84 GETIMPORT                        R17 K5 [require]
       86 GETTABLEKS                       R18 R0 K26 ["Src"]
       88 GETTABLEKS                       R18 R18 K28 ["TerrainMaterialCatalogSubscriber"]
       90 CALL                             R17 1 1
       91 GETIMPORT                        R18 K5 [require]
       93 GETTABLEKS                       R19 R0 K26 ["Src"]
       95 GETTABLEKS                       R19 R19 K18 ["Util"]
       97 GETTABLEKS                       R19 R19 K29 ["TerrainPaletteTelemetry"]
       99 CALL                             R18 1 1
      100 GETIMPORT                        R19 K5 [require]
      102 GETTABLEKS                       R20 R0 K26 ["Src"]
      104 GETTABLEKS                       R20 R20 K30 ["Types"]
      106 CALL                             R19 1 1
      107 GETIMPORT                        R20 K5 [require]
      109 GETTABLEKS                       R21 R0 K26 ["Src"]
      111 GETTABLEKS                       R21 R21 K31 ["Flags"]
      113 GETTABLEKS                       R21 R21 K32 ["getFFlagTerrainPaletteViewSort"]
      115 CALL                             R20 1 1
      116 GETTABLEKS                       R21 R14 K33 ["Localization"]
      118 GETTABLEKS                       R21 R21 K34 ["SourceStrings"]
      120 GETTABLEKS                       R22 R14 K33 ["Localization"]
      122 GETTABLEKS                       R22 R22 K35 ["LocalizedStrings"]
      124 GETTABLEKS                       R23 R11 K36 ["fromAction"]
      126 LOADK                            R24 K2 ["TerrainPaletteEditor"]
      127 LOADK                            R25 K37 ["Toggle"]
      128 CALL                             R23 2 1
      129 GETTABLEKS                       R24 R4 K38 ["TERRAIN"]
      131 DUPCLOSURE                       R25 K39 [PROTO_0]
      132 GETTABLEKS                       R26 R3 K40 ["PureComponent"]
      134 LOADK                            R28 K41 ["MainPlugin"]
      135 NAMECALL                         R26 R26 K42 ["extend"]
      137 CALL                             R26 2 1
      138 DUPCLOSURE                       R27 K43 [PROTO_17]
      139 CAPTURE                          VAL R20
      140 CAPTURE                          VAL R14
      141 CAPTURE                          VAL R18
      142 CAPTURE                          VAL R1
      143 CAPTURE                          VAL R13
      144 CAPTURE                          VAL R24
      145 CAPTURE                          VAL R23
      146 CAPTURE                          VAL R7
      147 CAPTURE                          VAL R21
      148 CAPTURE                          VAL R22
      149 CAPTURE                          VAL R5
      150 CAPTURE                          VAL R12
      151 CAPTURE                          VAL R16
      152 CAPTURE                          VAL R17
      153 CAPTURE                          VAL R25
      154 SETTABLEKS                       R27 R26 K44 ["init"]
      156 DUPCLOSURE                       R27 K45 [PROTO_18]
      157 SETTABLEKS                       R27 R26 K46 ["didUpdate"]
      159 DUPCLOSURE                       R27 K47 [PROTO_20]
      160 CAPTURE                          VAL R7
      161 CAPTURE                          VAL R8
      162 CAPTURE                          VAL R9
      163 CAPTURE                          VAL R10
      164 CAPTURE                          VAL R3
      165 CAPTURE                          VAL R6
      166 CAPTURE                          VAL R15
      167 SETTABLEKS                       R27 R26 K48 ["render"]
      169 DUPCLOSURE                       R27 K49 [PROTO_22]
      170 CAPTURE                          VAL R20
      171 SETTABLEKS                       R27 R26 K50 ["willUnmount"]
      173 RETURN                           R26 1
