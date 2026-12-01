PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["ProcessService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["ImportAction"]
        4 LOADK                            R7 K1 ["Text"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_2:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["ImportAction"]
        4 LOADK                            R7 K1 ["Tooltip"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQKNIL                     R1 ; [+5]
        3 GETUPVAL                         R1 0
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0
        7 SETUPVAL                         R0 1
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K0 ["pluginLoader"]
       11 NAMECALL                         R1 R1 K1 ["markUserInteracted"]
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R2 K4 [PROTO_0]
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R1 K6 [pcall]
       11 CALL                             R1 1 1
       12 JUMPIFNOT                        R1 ; [+1]
       13 RETURN                           R0 0
       14 GETIMPORT                        R2 K8 [game]
       16 LOADK                            R4 K9 ["EnableAnimationPlayer"]
       17 NAMECALL                         R2 R2 K10 ["GetEngineFeature"]
       19 CALL                             R2 2 1
       20 JUMPIF                           R2 ; [+1]
       21 RETURN                           R0 0
       22 GETIMPORT                        R2 K8 [game]
       24 LOADK                            R4 K2 ["AnimatedImageImporter"]
       25 LOADB                            R5 0
       26 NAMECALL                         R2 R2 K11 ["DefineFastFlag"]
       28 CALL                             R2 3 1
       29 JUMPIF                           R2 ; [+1]
       30 RETURN                           R0 0
       31 GETIMPORT                        R2 K8 [game]
       33 LOADK                            R4 K12 ["AssetImportServicePickAnimatedImageFileWithPrompt"]
       34 NAMECALL                         R2 R2 K10 ["GetEngineFeature"]
       36 CALL                             R2 2 1
       37 JUMPIF                           R2 ; [+1]
       38 RETURN                           R0 0
       39 GETIMPORT                        R2 K8 [game]
       41 LOADK                            R4 K13 ["MemStorageService"]
       42 NAMECALL                         R2 R2 K14 ["GetService"]
       44 CALL                             R2 2 1
       45 GETIMPORT                        R3 K8 [game]
       47 LOADK                            R5 K15 ["RunService"]
       48 NAMECALL                         R3 R3 K14 ["GetService"]
       50 CALL                             R3 2 1
       51 GETIMPORT                        R4 K17 [require]
       53 GETTABLEKS                       R5 R0 K18 ["Packages"]
       55 GETTABLEKS                       R5 R5 K19 ["PluginLoader"]
       57 CALL                             R4 1 1
       58 GETIMPORT                        R5 K17 [require]
       60 GETTABLEKS                       R6 R0 K18 ["Packages"]
       62 GETTABLEKS                       R6 R6 K20 ["SharedPluginConstants"]
       64 CALL                             R5 1 1
       65 GETTABLEKS                       R6 R4 K21 ["PluginLoaderBuilder"]
       67 GETTABLEKS                       R6 R6 K22 ["build"]
       69 DUPTABLE                         R7 K30 [{["plugin"], ["pluginName"] = "AnimatedImageImporter", ["translationResourceTable"], ["fallbackResourceTable"], ["noToolbar"] = True, ["actionInfos"]}]
       70 GETIMPORT                        R8 K31 [plugin]
       72 SETTABLEKS                       R8 R7 K23 ["plugin"]
       74 GETTABLEKS                       R8 R0 K32 ["Src"]
       76 GETTABLEKS                       R8 R8 K33 ["Resources"]
       78 GETTABLEKS                       R8 R8 K34 ["Localization"]
       80 GETTABLEKS                       R8 R8 K35 ["LocalizedStrings"]
       82 SETTABLEKS                       R8 R7 K25 ["translationResourceTable"]
       84 GETTABLEKS                       R8 R0 K32 ["Src"]
       86 GETTABLEKS                       R8 R8 K33 ["Resources"]
       88 GETTABLEKS                       R8 R8 K34 ["Localization"]
       90 GETTABLEKS                       R8 R8 K36 ["SourceStrings"]
       92 SETTABLEKS                       R8 R7 K26 ["fallbackResourceTable"]
       94 NEWTABLE                         R8 0 1
       96 DUPTABLE                         R9 K46 [{["uri"], ["isPreexistingAction"] = False, ["icon"] = "AnimatedImage", ["getText"], ["getTooltip"], ["enabled"] = True, ["visible"] = True}]
       97 DUPTABLE                         R10 K54 [{["DataModel"] = "Standalone", ["PluginId"] = "AnimatedImageImporter", ["Category"] = "Actions", ["ItemId"] = "Import"}]
       98 SETTABLEKS                       R10 R9 K37 ["uri"]
      100 DUPCLOSURE                       R10 K55 [PROTO_1]
      101 SETTABLEKS                       R10 R9 K42 ["getText"]
      103 DUPCLOSURE                       R10 K56 [PROTO_2]
      104 SETTABLEKS                       R10 R9 K43 ["getTooltip"]
      106 SETLIST                          R8 R9 1 [1]
      108 SETTABLEKS                       R8 R7 K29 ["actionInfos"]
      110 CALL                             R6 1 1
      111 LOADNIL                          R7
      112 LOADNIL                          R8
      113 NAMECALL                         R9 R3 K57 ["IsEdit"]
      115 CALL                             R9 1 1
      116 JUMPIFNOT                        R9 ; [+22]
      117 GETTABLEKS                       R11 R5 K58 ["ANIMATED_IMAGE_IMPORTER"]
      119 GETTABLEKS                       R11 R11 K59 ["MEMSTORAGE_EVENTS"]
      121 GETTABLEKS                       R11 R11 K60 ["OPEN_WITH_ASSETS"]
      123 NEWCLOSURE                       R12 P3
      124 CAPTURE                          REF R7
      125 CAPTURE                          REF R8
      126 CAPTURE                          VAL R6
      127 NAMECALL                         R9 R2 K61 ["Bind"]
      129 CALL                             R9 3 1
      130 GETIMPORT                        R10 K31 [plugin]
      132 GETTABLEKS                       R10 R10 K62 ["Unloading"]
      134 DUPCLOSURE                       R12 K63 [PROTO_4]
      135 CAPTURE                          VAL R9
      136 NAMECALL                         R10 R10 K64 ["Connect"]
      138 CALL                             R10 2 0
      139 GETTABLEKS                       R9 R6 K65 ["pluginLoader"]
      141 NAMECALL                         R9 R9 K66 ["waitForUserInteraction"]
      143 CALL                             R9 1 1
      144 JUMPIF                           R9 ; [+2]
      145 CLOSEUPVALS                      R7
      146 RETURN                           R0 0
      147 GETIMPORT                        R9 K17 [require]
      149 GETTABLEKS                       R10 R0 K67 ["Bin"]
      151 GETTABLEKS                       R10 R10 K68 ["createOpenWithAssets"]
      153 CALL                             R9 1 1
      154 GETIMPORT                        R10 K17 [require]
      156 GETTABLEKS                       R11 R0 K67 ["Bin"]
      158 GETTABLEKS                       R11 R11 K69 ["createStartImportAsync"]
      160 CALL                             R10 1 1
      161 MOVE                             R11 R10
      162 CALL                             R11 0 1
      163 GETTABLEKS                       R13 R6 K70 ["actionTriggeredSignals"]
      165 GETTABLEN                        R12 R13 1
      166 DUPCLOSURE                       R14 K71 [PROTO_5]
      167 CAPTURE                          VAL R11
      168 NAMECALL                         R12 R12 K64 ["Connect"]
      170 CALL                             R12 2 0
      171 MOVE                             R12 R9
      172 MOVE                             R13 R11
      173 CALL                             R12 1 1
      174 MOVE                             R7 R12
      175 JUMPIFEQKNIL                     R8 ; [+5]
      177 MOVE                             R13 R12
      178 MOVE                             R14 R8
      179 CALL                             R13 1 0
      180 LOADNIL                          R8
      181 CLOSEUPVALS                      R7
      182 RETURN                           R0 0
