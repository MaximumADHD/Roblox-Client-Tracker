PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["ProcessService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 LOADK                            R3 K0 ["AvatarPreviewer"]
        1 RETURN                           R3 1

PROTO_2:
        0 LOADK                            R3 K0 ["previewAvatar"]
        1 RETURN                           R3 1

PROTO_3:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 MOVE                             R5 R2
        3 LOADK                            R6 K0 ["Plugin"]
        4 LOADK                            R7 K1 ["Description"]
        5 CALL                             R3 4 -1
        6 RETURN                           R3 -1

PROTO_4:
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
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [game]
        9 LOADK                            R3 K5 ["TestService"]
       10 NAMECALL                         R1 R1 K6 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K8 [require]
       15 GETTABLEKS                       R3 R0 K9 ["Packages"]
       17 GETTABLEKS                       R3 R3 K10 ["TestLoader"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K12 [plugin]
       22 JUMPIF                           R3 ; [+1]
       23 RETURN                           R0 0
       24 DUPCLOSURE                       R4 K13 [PROTO_0]
       25 FASTPCALL                        pcall 1 ; [+2]
       26 GETIMPORT                        R3 K15 [pcall]
       28 CALL                             R3 1 2
       29 JUMPIFNOT                        R3 ; [+94]
       30 GETIMPORT                        R5 K8 [require]
       32 GETTABLEKS                       R6 R0 K9 ["Packages"]
       34 GETTABLEKS                       R6 R6 K16 ["Dev"]
       36 GETTABLEKS                       R6 R6 K17 ["Jest"]
       38 CALL                             R5 1 1
       39 GETTABLEKS                       R5 R5 K18 ["runCLI"]
       41 GETIMPORT                        R6 K20 [_G]
       43 LOADB                            R7 1
       44 SETTABLEKS                       R7 R6 K21 ["__ROACT_17_MOCK_SCHEDULER__"]
       46 GETIMPORT                        R6 K20 [_G]
       48 LOADB                            R7 1
       49 SETTABLEKS                       R7 R6 K22 ["__ROACT_17_INLINE_ACT__"]
       51 GETIMPORT                        R6 K4 [game]
       53 LOADK                            R8 K23 ["DebugAvatarPreviewerUpdateSnapshots"]
       54 LOADB                            R9 0
       55 NAMECALL                         R6 R6 K24 ["DefineFastFlag"]
       57 CALL                             R6 3 1
       58 GETIMPORT                        R7 K4 [game]
       60 LOADK                            R9 K25 ["DebugAvatarPreviewerTestPathPattern"]
       61 LOADK                            R10 K26 [""]
       62 NAMECALL                         R7 R7 K27 ["DefineFastString"]
       64 CALL                             R7 3 1
       65 MOVE                             R8 R5
       66 GETTABLEKS                       R9 R0 K28 ["Src"]
       68 DUPTABLE                         R10 K34 [{["verbose"] = True, ["ci"] = True, ["updateSnapshot"], ["testPathPattern"]}]
       69 SETTABLEKS                       R6 R10 K32 ["updateSnapshot"]
       71 JUMPIFNOTEQKS                    R7 K26 [""] ; [+3]
       73 LOADNIL                          R11
       74 JUMP                             ; [+1]
       75 MOVE                             R11 R7
       76 SETTABLEKS                       R11 R10 K33 ["testPathPattern"]
       78 NEWTABLE                         R11 0 1
       80 GETTABLEKS                       R12 R0 K28 ["Src"]
       82 SETLIST                          R11 R12 1 [1]
       84 CALL                             R8 3 1
       85 NAMECALL                         R8 R8 K35 ["awaitStatus"]
       87 CALL                             R8 1 2
       88 JUMPIFNOTEQKS                    R8 K36 ["Resolved"] ; [+15]
       90 GETTABLEKS                       R10 R9 K37 ["results"]
       92 GETTABLEKS                       R10 R10 K38 ["numFailedTestSuites"]
       94 LOADN                            R11 0
       95 JUMPIFLT                         R11 R10 ; [+8]
       97 GETTABLEKS                       R10 R9 K37 ["results"]
       99 GETTABLEKS                       R10 R10 K39 ["numFailedTests"]
      101 LOADN                            R11 0
      102 JUMPIFNOTLT                      R11 R10 ; [+16]
      104 JUMPIFNOTEQKS                    R8 K40 ["Rejected"] ; [+5]
      106 GETIMPORT                        R10 K42 [print]
      108 MOVE                             R11 R9
      109 CALL                             R10 1 0
      110 LOADK                            R12 K43 ["Jest 3 test run failed"]
      111 NAMECALL                         R10 R1 K44 ["Error"]
      113 CALL                             R10 2 0
      114 LOADN                            R12 1
      115 NAMECALL                         R10 R4 K45 ["ExitAsync"]
      117 CALL                             R10 2 0
      118 RETURN                           R0 0
      119 LOADN                            R12 0
      120 NAMECALL                         R10 R4 K45 ["ExitAsync"]
      122 CALL                             R10 2 0
      123 RETURN                           R0 0
      124 GETTABLEKS                       R5 R2 K46 ["launch"]
      126 LOADK                            R6 K47 ["AvatarCompatibilityPreviewer"]
      127 GETTABLEKS                       R7 R0 K28 ["Src"]
      129 CALL                             R5 2 0
      130 GETTABLEKS                       R5 R2 K48 ["isCli"]
      132 CALL                             R5 0 1
      133 JUMPIFNOT                        R5 ; [+1]
      134 RETURN                           R0 0
      135 GETIMPORT                        R5 K8 [require]
      137 GETTABLEKS                       R6 R0 K9 ["Packages"]
      139 GETTABLEKS                       R6 R6 K49 ["PluginLoader"]
      141 CALL                             R5 1 1
      142 GETTABLEKS                       R6 R5 K50 ["PluginLoaderBuilder"]
      144 GETTABLEKS                       R7 R0 K28 ["Src"]
      146 GETTABLEKS                       R7 R7 K51 ["Resources"]
      148 GETTABLEKS                       R7 R7 K52 ["Localization"]
      150 GETTABLEKS                       R7 R7 K53 ["SourceStrings"]
      152 GETTABLEKS                       R8 R0 K28 ["Src"]
      154 GETTABLEKS                       R8 R8 K51 ["Resources"]
      156 GETTABLEKS                       R8 R8 K52 ["Localization"]
      158 GETTABLEKS                       R8 R8 K54 ["LocalizedStrings"]
      160 DUPTABLE                         R9 K64 [{["plugin"], ["pluginName"] = "AvatarCompatibilityPreviewer", ["translationResourceTable"], ["fallbackResourceTable"], ["overrideLocaleId"] = , ["localizationNamespace"] = , ["getToolbarName"], ["buttonInfo"], ["dockWidgetInfo"]}]
      161 GETIMPORT                        R10 K12 [plugin]
      163 SETTABLEKS                       R10 R9 K11 ["plugin"]
      165 SETTABLEKS                       R8 R9 K56 ["translationResourceTable"]
      167 SETTABLEKS                       R7 R9 K57 ["fallbackResourceTable"]
      169 DUPCLOSURE                       R10 K65 [PROTO_1]
      170 SETTABLEKS                       R10 R9 K61 ["getToolbarName"]
      172 DUPTABLE                         R10 K70 [{["getName"], ["getDescription"], ["icon"] = "", ["text"] = }]
      173 DUPCLOSURE                       R11 K71 [PROTO_2]
      174 SETTABLEKS                       R11 R10 K66 ["getName"]
      176 DUPCLOSURE                       R11 K72 [PROTO_3]
      177 SETTABLEKS                       R11 R10 K67 ["getDescription"]
      179 SETTABLEKS                       R10 R9 K62 ["buttonInfo"]
      181 DUPTABLE                         R10 K77 [{["id"] = "AvatarCompatibilityPreviewer", ["dockWidgetPluginGuiInfo"], ["getDockTitle"], ["zIndexBehavior"]}]
      182 GETIMPORT                        R11 K80 [DockWidgetPluginGuiInfo.new]
      184 GETIMPORT                        R12 K84 [Enum.InitialDockState.Left]
      186 LOADB                            R13 0
      187 LOADB                            R14 0
      188 LOADN                            R15 450
      189 LOADN                            R16 600
      190 LOADN                            R17 240
      191 LOADN                            R18 250
      192 CALL                             R11 7 1
      193 SETTABLEKS                       R11 R10 K74 ["dockWidgetPluginGuiInfo"]
      195 DUPCLOSURE                       R11 K85 [PROTO_4]
      196 SETTABLEKS                       R11 R10 K75 ["getDockTitle"]
      198 GETIMPORT                        R11 K88 [Enum.ZIndexBehavior.Sibling]
      200 SETTABLEKS                       R11 R10 K76 ["zIndexBehavior"]
      202 SETTABLEKS                       R10 R9 K63 ["dockWidgetInfo"]
      204 GETTABLEKS                       R10 R6 K89 ["build"]
      206 MOVE                             R11 R9
      207 CALL                             R10 1 1
      208 GETTABLEKS                       R11 R10 K90 ["pluginLoader"]
      210 NAMECALL                         R11 R11 K91 ["waitForUserInteraction"]
      212 CALL                             R11 1 1
      213 JUMPIF                           R11 ; [+1]
      214 RETURN                           R0 0
      215 GETIMPORT                        R12 K8 [require]
      217 GETIMPORT                        R13 K1 [script]
      219 GETTABLEKS                       R13 R13 K2 ["Parent"]
      221 GETTABLEKS                       R13 R13 K92 ["main"]
      223 CALL                             R12 1 1
      224 MOVE                             R13 R12
      225 GETIMPORT                        R14 K12 [plugin]
      227 MOVE                             R15 R10
      228 CALL                             R13 2 0
      229 RETURN                           R0 0
