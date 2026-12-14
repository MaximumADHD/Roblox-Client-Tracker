PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableGen3dTextureEngineAction"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 1
        6 SETUPVAL                         R0 0
        7 GETIMPORT                        R0 K1 [game]
        9 LOADK                            R2 K4 ["EnableGenerateSceneEngineAction"]
       10 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
       12 CALL                             R0 2 1
       13 SETUPVAL                         R0 1
       14 RETURN                           R0 0

PROTO_1:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["TexturePanel"]
        4 LOADK                            R7 K1 ["Button"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_2:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["TexturePanel"]
        4 LOADK                            R7 K1 ["Description"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_3:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Generate3DPanel"]
        4 LOADK                            R7 K1 ["Button"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_4:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Generate3DPanel"]
        4 LOADK                            R7 K1 ["Description"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_5:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 LOADK                            R5 K0 ["Gen3d"]
        3 LOADK                            R6 K1 ["SceneGen"]
        4 LOADK                            R7 K2 ["Generate"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_6:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 LOADK                            R5 K0 ["Gen3d"]
        3 LOADK                            R6 K1 ["SceneGen"]
        4 LOADK                            R7 K2 ["Description"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_7:
        0 LOADB                            R2 0
        1 LOADB                            R3 0
        2 NEWCLOSURE                       R5 P0
        3 CAPTURE                          REF R2
        4 CAPTURE                          REF R3
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R4 K1 [pcall]
        8 CALL                             R4 1 0
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K2 ["Name"]
       12 SETTABLEKS                       R4 R0 K2 ["Name"]
       14 NEWTABLE                         R4 0 1
       16 DUPTABLE                         R5 K15 [{["uri"], ["isPreexistingAction"], ["getText"], ["getTooltip"], ["icon"] = "MeshTextureTool", ["enabled"] = True, ["visible"] = True, ["checkable"] = True, ["checked"] = False}]
       17 DUPTABLE                         R6 K24 [{["DataModel"] = "Standalone", ["PluginId"] = "Gen3d", ["Category"] = "Actions", ["ItemId"] = "Toggle"}]
       18 SETTABLEKS                       R6 R5 K3 ["uri"]
       20 SETTABLEKS                       R2 R5 K4 ["isPreexistingAction"]
       22 DUPCLOSURE                       R6 K25 [PROTO_1]
       23 SETTABLEKS                       R6 R5 K5 ["getText"]
       25 DUPCLOSURE                       R6 K26 [PROTO_2]
       26 SETTABLEKS                       R6 R5 K6 ["getTooltip"]
       28 SETLIST                          R4 R5 1 [1]
       30 GETUPVAL                         R5 1
       31 JUMPIFNOT                        R5 ; [+16]
       32 DUPTABLE                         R7 K28 [{["uri"], ["isPreexistingAction"] = False, ["getText"], ["getTooltip"], ["icon"] = "Generate3D", ["enabled"] = True, ["visible"] = True, ["checkable"] = False, ["checked"] = False}]
       33 DUPTABLE                         R8 K30 [{["DataModel"] = "Standalone", ["PluginId"] = "Gen3d", ["Category"] = "Actions", ["ItemId"] = "Generate"}]
       34 SETTABLEKS                       R8 R7 K3 ["uri"]
       36 DUPCLOSURE                       R8 K31 [PROTO_3]
       37 SETTABLEKS                       R8 R7 K5 ["getText"]
       39 DUPCLOSURE                       R8 K32 [PROTO_4]
       40 SETTABLEKS                       R8 R7 K6 ["getTooltip"]
       42 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
       44 MOVE                             R6 R4
       45 GETIMPORT                        R5 K35 [table.insert]
       47 CALL                             R5 2 0
       48 DUPTABLE                         R7 K37 [{["uri"], ["isPreexistingAction"], ["getText"], ["getTooltip"], ["icon"] = "", ["enabled"] = True, ["visible"] = True, ["checkable"] = False, ["checked"] = False}]
       49 DUPTABLE                         R8 K39 [{["DataModel"] = "Standalone", ["PluginId"] = "Gen3d", ["Category"] = "Actions", ["ItemId"] = "ToggleSceneGen"}]
       50 SETTABLEKS                       R8 R7 K3 ["uri"]
       52 SETTABLEKS                       R3 R7 K4 ["isPreexistingAction"]
       54 DUPCLOSURE                       R8 K40 [PROTO_5]
       55 SETTABLEKS                       R8 R7 K5 ["getText"]
       57 DUPCLOSURE                       R8 K41 [PROTO_6]
       58 SETTABLEKS                       R8 R7 K6 ["getTooltip"]
       60 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
       62 MOVE                             R6 R4
       63 GETIMPORT                        R5 K35 [table.insert]
       65 CALL                             R5 2 0
       66 DUPTABLE                         R5 K48 [{["plugin"], ["pluginName"] = "Gen3d", ["translationResourceTable"], ["fallbackResourceTable"], ["noToolbar"] = True, ["actionInfos"]}]
       67 SETTABLEKS                       R0 R5 K42 ["plugin"]
       69 GETUPVAL                         R6 2
       70 SETTABLEKS                       R6 R5 K44 ["translationResourceTable"]
       72 GETUPVAL                         R6 3
       73 SETTABLEKS                       R6 R5 K45 ["fallbackResourceTable"]
       75 SETTABLEKS                       R4 R5 K47 ["actionInfos"]
       77 GETUPVAL                         R6 4
       78 GETTABLEKS                       R6 R6 K49 ["build"]
       80 MOVE                             R7 R5
       81 CALL                             R6 1 1
       82 MOVE                             R7 R1
       83 MOVE                             R8 R0
       84 MOVE                             R9 R6
       85 CALL                             R7 2 0
       86 CLOSEUPVALS                      R2
       87 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableGen3dTextureEngineAction"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 1
        6 SETUPVAL                         R0 0
        7 GETIMPORT                        R0 K1 [game]
        9 LOADK                            R2 K4 ["EnableGenerateSceneEngineAction"]
       10 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
       12 CALL                             R0 2 1
       13 SETUPVAL                         R0 1
       14 RETURN                           R0 0

PROTO_9:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["TexturePanel"]
        4 LOADK                            R7 K1 ["Button"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_10:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["TexturePanel"]
        4 LOADK                            R7 K1 ["Description"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_11:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Generate3DPanel"]
        4 LOADK                            R7 K1 ["Button"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_12:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Generate3DPanel"]
        4 LOADK                            R7 K1 ["Description"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_13:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 LOADK                            R5 K0 ["Gen3d"]
        3 LOADK                            R6 K1 ["SceneGen"]
        4 LOADK                            R7 K2 ["Generate"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_14:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 LOADK                            R5 K0 ["Gen3d"]
        3 LOADK                            R6 K1 ["SceneGen"]
        4 LOADK                            R7 K2 ["Description"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_15:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 RETURN                           R2 1

PROTO_16:
        0 MOVE                             R2 R1
        1 MOVE                             R3 R0
        2 RETURN                           R2 2

PROTO_17:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{"Uri", "Icon"}]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K3 ["uri"]
        5 SETTABLEKS                       R3 R2 K0 ["Uri"]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K4 ["icon"]
       10 SETTABLEKS                       R3 R2 K1 ["Icon"]
       12 NAMECALL                         R0 R0 K5 ["UpdateAsync"]
       14 CALL                             R0 2 0
       15 RETURN                           R0 0

PROTO_18:
        0 LOADB                            R2 0
        1 LOADB                            R3 0
        2 NEWCLOSURE                       R5 P0
        3 CAPTURE                          REF R2
        4 CAPTURE                          REF R3
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R4 K1 [pcall]
        8 CALL                             R4 1 0
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K2 ["Name"]
       12 SETTABLEKS                       R4 R0 K2 ["Name"]
       14 DUPTABLE                         R4 K6 [{"Toggle", "Generate", "ToggleSceneGen"}]
       15 DUPTABLE                         R5 K19 [{["uri"], ["isPreexistingAction"], ["getText"], ["getTooltip"], ["icon"] = "RibbonMeshTextureTool", ["enabled"] = True, ["visible"] = True, ["checkable"] = True, ["checked"] = False}]
       16 DUPTABLE                         R6 K27 [{["DataModel"] = "Standalone", ["PluginId"] = "Gen3d", ["Category"] = "Actions", ["ItemId"] = "Toggle"}]
       17 SETTABLEKS                       R6 R5 K7 ["uri"]
       19 SETTABLEKS                       R2 R5 K8 ["isPreexistingAction"]
       21 DUPCLOSURE                       R6 K28 [PROTO_9]
       22 SETTABLEKS                       R6 R5 K9 ["getText"]
       24 DUPCLOSURE                       R6 K29 [PROTO_10]
       25 SETTABLEKS                       R6 R5 K10 ["getTooltip"]
       27 SETTABLEKS                       R5 R4 K3 ["Toggle"]
       29 GETUPVAL                         R6 1
       30 JUMPIFNOT                        R6 ; [+13]
       31 GETUPVAL                         R6 2
       32 JUMPIFNOT                        R6 ; [+11]
       33 DUPTABLE                         R5 K31 [{["uri"], ["isPreexistingAction"] = False, ["getText"], ["getTooltip"], ["icon"] = "RibbonGenerateMesh", ["enabled"] = True, ["visible"] = True, ["checkable"] = False, ["checked"] = False}]
       34 DUPTABLE                         R6 K32 [{["DataModel"] = "Standalone", ["PluginId"] = "Gen3d", ["Category"] = "Actions", ["ItemId"] = "Generate"}]
       35 SETTABLEKS                       R6 R5 K7 ["uri"]
       37 DUPCLOSURE                       R6 K33 [PROTO_11]
       38 SETTABLEKS                       R6 R5 K9 ["getText"]
       40 DUPCLOSURE                       R6 K34 [PROTO_12]
       41 SETTABLEKS                       R6 R5 K10 ["getTooltip"]
       43 JUMP                             ; [+1]
       44 LOADNIL                          R5
       45 SETTABLEKS                       R5 R4 K4 ["Generate"]
       47 DUPTABLE                         R5 K36 [{["uri"], ["isPreexistingAction"], ["getText"], ["getTooltip"], ["icon"] = "RibbonGenerateScene", ["enabled"] = True, ["visible"] = True, ["checkable"] = False, ["checked"] = False}]
       48 DUPTABLE                         R6 K37 [{["DataModel"] = "Standalone", ["PluginId"] = "Gen3d", ["Category"] = "Actions", ["ItemId"] = "ToggleSceneGen"}]
       49 SETTABLEKS                       R6 R5 K7 ["uri"]
       51 SETTABLEKS                       R3 R5 K8 ["isPreexistingAction"]
       53 DUPCLOSURE                       R6 K38 [PROTO_13]
       54 SETTABLEKS                       R6 R5 K9 ["getText"]
       56 DUPCLOSURE                       R6 K39 [PROTO_14]
       57 SETTABLEKS                       R6 R5 K10 ["getTooltip"]
       59 SETTABLEKS                       R5 R4 K5 ["ToggleSceneGen"]
       61 GETUPVAL                         R5 3
       62 GETTABLEKS                       R5 R5 K40 ["keys"]
       64 MOVE                             R6 R4
       65 CALL                             R5 1 1
       66 GETUPVAL                         R6 3
       67 GETTABLEKS                       R6 R6 K41 ["map"]
       69 MOVE                             R7 R5
       70 NEWCLOSURE                       R8 P7
       71 CAPTURE                          VAL R4
       72 CALL                             R6 2 1
       73 GETUPVAL                         R7 3
       74 GETTABLEKS                       R7 R7 K42 ["collect"]
       76 MOVE                             R8 R5
       77 DUPCLOSURE                       R9 K43 [PROTO_16]
       78 CALL                             R7 2 1
       79 DUPTABLE                         R8 K50 [{["plugin"], ["pluginName"] = "Gen3d", ["translationResourceTable"], ["fallbackResourceTable"], ["noToolbar"] = True, ["actionInfos"]}]
       80 SETTABLEKS                       R0 R8 K44 ["plugin"]
       82 GETUPVAL                         R9 4
       83 SETTABLEKS                       R9 R8 K46 ["translationResourceTable"]
       85 GETUPVAL                         R9 5
       86 SETTABLEKS                       R9 R8 K47 ["fallbackResourceTable"]
       88 SETTABLEKS                       R6 R8 K49 ["actionInfos"]
       90 GETUPVAL                         R9 6
       91 GETTABLEKS                       R9 R9 K51 ["build"]
       93 MOVE                             R10 R8
       94 CALL                             R9 1 1
       95 LOADK                            R12 K25 ["Actions"]
       96 NAMECALL                         R10 R0 K52 ["GetPluginComponent"]
       98 CALL                             R10 2 1
       99 MOVE                             R11 R6
      100 LOADNIL                          R12
      101 LOADNIL                          R13
      102 FORGPREP                         R11
      103 GETTABLEKS                       R16 R15 K8 ["isPreexistingAction"]
      105 JUMPIFNOT                        R16 ; [+6]
      106 GETIMPORT                        R16 K55 [task.spawn]
      108 NEWCLOSURE                       R17 P9
      109 CAPTURE                          VAL R10
      110 CAPTURE                          VAL R15
      111 CALL                             R16 1 0
      112 FORGLOOP                         R11 2 ; [-10]
      114 MOVE                             R11 R1
      115 MOVE                             R12 R0
      116 MOVE                             R13 R9
      117 MOVE                             R14 R7
      118 CALL                             R11 3 0
      119 CLOSEUPVALS                      R2
      120 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["PluginLoader"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["PluginLoaderBuilder"]
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R0 K10 ["Bin"]
       27 GETTABLEKS                       R5 R5 K11 ["Common"]
       29 GETTABLEKS                       R5 R5 K12 ["defineLuaFlags"]
       31 CALL                             R4 1 1
       32 GETTABLEKS                       R5 R0 K13 ["Src"]
       34 GETTABLEKS                       R5 R5 K14 ["Resources"]
       36 GETTABLEKS                       R5 R5 K15 ["Localization"]
       38 GETTABLEKS                       R5 R5 K16 ["SourceStrings"]
       40 GETTABLEKS                       R6 R0 K13 ["Src"]
       42 GETTABLEKS                       R6 R6 K14 ["Resources"]
       44 GETTABLEKS                       R6 R6 K15 ["Localization"]
       46 GETTABLEKS                       R6 R6 K17 ["LocalizedStrings"]
       48 GETTABLEKS                       R7 R4 K18 ["getFFlagRibbonEnableGenerateButton"]
       50 CALL                             R7 0 1
       51 GETTABLEKS                       R8 R4 K19 ["getFFlagGen3dMeshGen"]
       53 CALL                             R8 0 1
       54 DUPCLOSURE                       R9 K20 [PROTO_7]
       55 CAPTURE                          VAL R0
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R6
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R3
       60 DUPCLOSURE                       R10 K21 [PROTO_18]
       61 CAPTURE                          VAL R0
       62 CAPTURE                          VAL R7
       63 CAPTURE                          VAL R8
       64 CAPTURE                          VAL R1
       65 CAPTURE                          VAL R6
       66 CAPTURE                          VAL R5
       67 CAPTURE                          VAL R3
       68 GETTABLEKS                       R12 R4 K22 ["getFFlagGen3dUseActionsDirectly"]
       70 CALL                             R12 0 1
       71 JUMPIFNOT                        R12 ; [+2]
       72 MOVE                             R11 R10
       73 RETURN                           R11 1
       74 MOVE                             R11 R9
       75 RETURN                           R11 1
