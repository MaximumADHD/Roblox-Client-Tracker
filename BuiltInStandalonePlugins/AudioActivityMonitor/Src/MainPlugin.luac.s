PROTO_0:
        0 DUPTABLE                         R1 K1 [{"enabled"}]
        1 GETTABLEKS                       R3 R0 K0 ["enabled"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["enabled"]
        6 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_0]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["Checked"]
        3 SETTABLEKS                       R2 R1 K1 ["lastCheckedState"]
        5 GETUPVAL                         R1 0
        6 DUPTABLE                         R3 K3 [{"enabled"}]
        7 GETTABLEKS                       R4 R0 K0 ["Checked"]
        9 SETTABLEKS                       R4 R3 K2 ["enabled"]
       11 NAMECALL                         R1 R1 K4 ["setState"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R1 R1 K0 ["BindToChangedAsync"]
        5 CALL                             R1 2 1
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          UPVAL U0
        8 NAMECALL                         R1 R1 K1 ["Connect"]
       10 CALL                             R1 2 1
       11 SETTABLEKS                       R1 R0 K2 ["syncStateWithActionConnection"]
       13 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["lastCheckedState"]
        3 JUMPIFNOTEQ                      R1 R0 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 0
        7 SETTABLEKS                       R0 R1 K0 ["lastCheckedState"]
        9 GETIMPORT                        R1 K3 [task.spawn]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U2
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["requestSetEnabled"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["requestSetEnabled"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["requestSetEnabled"]
        3 GETTABLEKS                       R2 R0 K1 ["Enabled"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["PluginLoaderContext"]
        5 GETTABLEKS                       R1 R1 K2 ["actionTriggeredSignals"]
        7 GETTABLEN                        R0 R1 1
        8 GETUPVAL                         R1 0
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K3 ["toggleEnabled"]
       12 NAMECALL                         R2 R0 K4 ["Connect"]
       14 CALL                             R2 2 1
       15 SETTABLEKS                       R2 R1 K5 ["actionActivatedConnection"]
       17 RETURN                           R0 0

PROTO_10:
        0 NEWTABLE                         R0 0 0
        2 RETURN                           R0 1

PROTO_11:
        0 DUPTABLE                         R2 K2 [{[1] = False}]
        1 SETTABLEKS                       R2 R0 K3 ["state"]
        3 LOADB                            R2 0
        4 SETTABLEKS                       R2 R0 K4 ["lastCheckedState"]
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R2 R0 K5 ["toggleEnabled"]
       10 GETTABLEKS                       R2 R1 K6 ["Plugin"]
       12 LOADK                            R4 K7 ["Actions"]
       13 NAMECALL                         R2 R2 K8 ["GetPluginComponent"]
       15 CALL                             R2 2 1
       16 GETIMPORT                        R3 K11 [task.spawn]
       18 NEWCLOSURE                       R4 P1
       19 CAPTURE                          VAL R0
       20 CAPTURE                          VAL R2
       21 CAPTURE                          UPVAL U0
       22 CALL                             R3 1 0
       23 NEWCLOSURE                       R3 P2
       24 CAPTURE                          VAL R0
       25 CAPTURE                          VAL R2
       26 CAPTURE                          UPVAL U0
       27 SETTABLEKS                       R3 R0 K12 ["requestSetEnabled"]
       29 NEWCLOSURE                       R3 P3
       30 CAPTURE                          VAL R0
       31 SETTABLEKS                       R3 R0 K13 ["onClose"]
       33 NEWCLOSURE                       R3 P4
       34 CAPTURE                          VAL R0
       35 SETTABLEKS                       R3 R0 K14 ["onRestore"]
       37 NEWCLOSURE                       R3 P5
       38 CAPTURE                          VAL R0
       39 SETTABLEKS                       R3 R0 K15 ["onWidgetEnabledChanged"]
       41 NEWCLOSURE                       R3 P6
       42 CAPTURE                          VAL R0
       43 SETTABLEKS                       R3 R0 K16 ["onDockWidgetCreated"]
       45 GETUPVAL                         R3 1
       46 GETTABLEKS                       R3 R3 K17 ["Localization"]
       48 GETTABLEKS                       R3 R3 K18 ["new"]
       50 DUPTABLE                         R4 K23 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "AudioActivityMonitor"}]
       51 GETUPVAL                         R5 2
       52 SETTABLEKS                       R5 R4 K19 ["stringResourceTable"]
       54 GETUPVAL                         R5 3
       55 SETTABLEKS                       R5 R4 K20 ["translationResourceTable"]
       57 CALL                             R3 1 1
       58 SETTABLEKS                       R3 R0 K24 ["localizationLEGACY"]
       60 GETUPVAL                         R3 4
       61 GETTABLEKS                       R3 R3 K17 ["Localization"]
       63 GETTABLEKS                       R3 R3 K18 ["new"]
       65 DUPTABLE                         R4 K23 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "AudioActivityMonitor"}]
       66 GETUPVAL                         R5 2
       67 SETTABLEKS                       R5 R4 K19 ["stringResourceTable"]
       69 GETUPVAL                         R5 3
       70 SETTABLEKS                       R5 R4 K20 ["translationResourceTable"]
       72 CALL                             R3 1 1
       73 SETTABLEKS                       R3 R0 K25 ["localization"]
       75 GETUPVAL                         R3 1
       76 GETTABLEKS                       R3 R3 K26 ["Analytics"]
       78 GETTABLEKS                       R3 R3 K18 ["new"]
       80 DUPCLOSURE                       R4 K27 [PROTO_10]
       81 NEWTABLE                         R5 0 0
       83 CALL                             R3 2 1
       84 SETTABLEKS                       R3 R0 K28 ["analytics"]
       86 GETUPVAL                         R3 5
       87 GETTABLEKS                       R3 R3 K18 ["new"]
       89 CALL                             R3 0 1
       90 SETTABLEKS                       R3 R0 K29 ["DEPRECATED_stylizer"]
       92 GETUPVAL                         R3 6
       93 GETTABLEKS                       R3 R3 K30 ["Util"]
       95 GETTABLEKS                       R3 R3 K31 ["createFoundationDesignBinding"]
       97 CALL                             R3 0 2
       98 SETTABLEKS                       R4 R0 K32 ["onFoundationStyleSheetChange"]
      100 GETUPVAL                         R5 7
      101 GETTABLEKS                       R6 R1 K6 ["Plugin"]
      103 LOADNIL                          R7
      104 LOADNIL                          R8
      105 NEWTABLE                         R9 0 1
      107 MOVE                             R10 R3
      108 SETLIST                          R9 R10 1 [1]
      110 CALL                             R5 4 1
      111 SETTABLEKS                       R5 R0 K33 ["design"]
      113 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R3 R0 K0 ["state"]
        2 GETTABLEKS                       R3 R3 K1 ["enabled"]
        4 GETTABLEKS                       R4 R2 K1 ["enabled"]
        6 JUMPIFEQ                         R3 R4 ; [+7]
        8 GETTABLEKS                       R3 R0 K0 ["state"]
       10 GETTABLEKS                       R3 R3 K1 ["enabled"]
       12 SETTABLEKS                       R3 R0 K2 ["lastCheckedState"]
       14 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Plugin"]
        6 GETTABLEKS                       R4 R2 K3 ["enabled"]
        8 GETUPVAL                         R5 0
        9 GETTABLEKS                       R5 R5 K4 ["provide"]
       11 NEWTABLE                         R6 0 4
       13 GETUPVAL                         R7 1
       14 GETTABLEKS                       R7 R7 K5 ["new"]
       16 MOVE                             R8 R3
       17 CALL                             R7 1 1
       18 GETUPVAL                         R8 2
       19 GETTABLEKS                       R8 R8 K5 ["new"]
       21 NAMECALL                         R9 R3 K6 ["getMouse"]
       23 CALL                             R9 1 -1
       24 CALL                             R8 -1 1
       25 GETUPVAL                         R9 3
       26 GETTABLEKS                       R9 R9 K5 ["new"]
       28 GETTABLEKS                       R10 R0 K7 ["design"]
       30 CALL                             R9 1 1
       31 GETTABLEKS                       R10 R0 K8 ["localizationLEGACY"]
       33 SETLIST                          R6 R7 4 [1]
       35 DUPTABLE                         R7 K10 [{"MainWidget"}]
       36 GETUPVAL                         R8 4
       37 GETTABLEKS                       R8 R8 K11 ["createElement"]
       39 GETUPVAL                         R9 5
       40 NEWTABLE                         R10 16 0
       42 LOADK                            R11 K12 ["AudioActivityMonitor"]
       43 SETTABLEKS                       R11 R10 K13 ["Id"]
       45 SETTABLEKS                       R4 R10 K14 ["Enabled"]
       47 GETTABLEKS                       R11 R0 K15 ["localization"]
       49 LOADK                            R13 K2 ["Plugin"]
       50 LOADK                            R14 K16 ["Name"]
       51 NAMECALL                         R11 R11 K17 ["getText"]
       53 CALL                             R11 3 1
       54 SETTABLEKS                       R11 R10 K18 ["Title"]
       56 GETIMPORT                        R11 K22 [Enum.ZIndexBehavior.Sibling]
       58 SETTABLEKS                       R11 R10 K20 ["ZIndexBehavior"]
       60 GETIMPORT                        R11 K25 [Enum.InitialDockState.Bottom]
       62 SETTABLEKS                       R11 R10 K23 ["InitialDockState"]
       64 GETIMPORT                        R11 K27 [Vector2.new]
       66 LOADN                            R12 640
       67 LOADN                            R13 480
       68 CALL                             R11 2 1
       69 SETTABLEKS                       R11 R10 K28 ["Size"]
       71 GETIMPORT                        R11 K27 [Vector2.new]
       73 LOADN                            R12 250
       74 LOADN                            R13 200
       75 CALL                             R11 2 1
       76 SETTABLEKS                       R11 R10 K29 ["MinSize"]
       78 GETTABLEKS                       R11 R0 K30 ["onClose"]
       80 SETTABLEKS                       R11 R10 K31 ["OnClose"]
       82 LOADB                            R11 1
       83 SETTABLEKS                       R11 R10 K32 ["ShouldRestore"]
       85 GETTABLEKS                       R11 R0 K33 ["onRestore"]
       87 SETTABLEKS                       R11 R10 K34 ["OnWidgetRestored"]
       89 GETTABLEKS                       R11 R1 K35 ["PluginLoaderContext"]
       91 GETTABLEKS                       R11 R11 K36 ["mainDockWidget"]
       93 SETTABLEKS                       R11 R10 K37 ["Widget"]
       95 GETTABLEKS                       R11 R0 K38 ["onDockWidgetCreated"]
       97 SETTABLEKS                       R11 R10 K39 ["OnWidgetCreated"]
       99 GETTABLEKS                       R11 R0 K7 ["design"]
      101 SETTABLEKS                       R11 R10 K40 ["PluginDesign"]
      103 GETUPVAL                         R11 4
      104 GETTABLEKS                       R11 R11 K41 ["Change"]
      106 GETTABLEKS                       R11 R11 K14 ["Enabled"]
      108 GETTABLEKS                       R12 R0 K42 ["onWidgetEnabledChanged"]
      110 SETTABLE                         R12 R10 R11
      111 DUPTABLE                         R11 K44 [{"FoundationProvider"}]
      112 GETUPVAL                         R12 4
      113 GETTABLEKS                       R12 R12 K11 ["createElement"]
      115 GETUPVAL                         R13 6
      116 DUPTABLE                         R14 K48 [{["onStyleSheetChange"], ["plugin"] = }]
      117 GETTABLEKS                       R15 R0 K49 ["onFoundationStyleSheetChange"]
      119 SETTABLEKS                       R15 R14 K45 ["onStyleSheetChange"]
      121 NEWTABLE                         R15 0 1
      123 GETUPVAL                         R16 4
      124 GETTABLEKS                       R16 R16 K11 ["createElement"]
      126 GETUPVAL                         R17 7
      127 GETTABLEKS                       R17 R17 K50 ["Provider"]
      129 DUPTABLE                         R18 K51 [{"localization"}]
      130 GETTABLEKS                       R19 R0 K15 ["localization"]
      132 SETTABLEKS                       R19 R18 K15 ["localization"]
      134 DUPTABLE                         R19 K53 [{"MainView"}]
      135 MOVE                             R20 R4
      136 JUMPIFNOT                        R20 ; [+12]
      137 GETUPVAL                         R20 4
      138 GETTABLEKS                       R20 R20 K11 ["createElement"]
      140 GETUPVAL                         R21 8
      141 DUPTABLE                         R22 K54 [{"Widget"}]
      142 GETTABLEKS                       R23 R1 K35 ["PluginLoaderContext"]
      144 GETTABLEKS                       R23 R23 K36 ["mainDockWidget"]
      146 SETTABLEKS                       R23 R22 K37 ["Widget"]
      148 CALL                             R20 2 1
      149 SETTABLEKS                       R20 R19 K52 ["MainView"]
      151 CALL                             R16 3 -1
      152 SETLIST                          R15 R16 -1 [1]
      154 CALL                             R12 3 1
      155 SETTABLEKS                       R12 R11 K43 ["FoundationProvider"]
      157 CALL                             R8 3 1
      158 SETTABLEKS                       R8 R7 K9 ["MainWidget"]
      160 CALL                             R5 2 -1
      161 RETURN                           R5 -1

PROTO_14:
        0 GETTABLEKS                       R1 R0 K0 ["actionActivatedConnection"]
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["actionActivatedConnection"]
        5 NAMECALL                         R1 R1 K1 ["Disconnect"]
        7 CALL                             R1 1 0
        8 GETTABLEKS                       R1 R0 K2 ["syncStateWithActionConnection"]
       10 JUMPIFNOT                        R1 ; [+5]
       11 GETTABLEKS                       R1 R0 K2 ["syncStateWithActionConnection"]
       13 NAMECALL                         R1 R1 K1 ["Disconnect"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AudioActivityMonitor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["Components"]
       30 GETTABLEKS                       R4 R4 K11 ["FoundationProviderAdapter"]
       32 GETTABLEKS                       R5 R3 K12 ["Contexts"]
       34 GETTABLEKS                       R5 R5 K13 ["Localization"]
       36 GETTABLEKS                       R6 R2 K14 ["UI"]
       38 GETTABLEKS                       R6 R6 K15 ["DockWidget"]
       40 GETTABLEKS                       R7 R2 K16 ["ContextServices"]
       42 GETTABLEKS                       R8 R7 K17 ["Plugin"]
       44 GETTABLEKS                       R9 R7 K18 ["Mouse"]
       46 GETTABLEKS                       R10 R7 K19 ["Design"]
       48 GETTABLEKS                       R11 R2 K20 ["Style"]
       50 GETTABLEKS                       R11 R11 K21 ["Themes"]
       52 GETTABLEKS                       R11 R11 K22 ["StudioTheme"]
       54 GETTABLEKS                       R12 R3 K23 ["Util"]
       56 GETTABLEKS                       R12 R12 K24 ["StudioUri"]
       58 GETTABLEKS                       R13 R2 K25 ["Styling"]
       60 GETTABLEKS                       R13 R13 K26 ["registerPluginStyles"]
       62 GETTABLEKS                       R14 R0 K27 ["Src"]
       64 GETTABLEKS                       R14 R14 K28 ["Resources"]
       66 GETTABLEKS                       R14 R14 K13 ["Localization"]
       68 GETTABLEKS                       R14 R14 K29 ["SourceStrings"]
       70 GETTABLEKS                       R15 R0 K27 ["Src"]
       72 GETTABLEKS                       R15 R15 K28 ["Resources"]
       74 GETTABLEKS                       R15 R15 K13 ["Localization"]
       76 GETTABLEKS                       R15 R15 K30 ["LocalizedStrings"]
       78 GETTABLEKS                       R16 R0 K27 ["Src"]
       80 GETTABLEKS                       R16 R16 K10 ["Components"]
       82 GETIMPORT                        R17 K5 [require]
       84 GETTABLEKS                       R18 R16 K31 ["MainView"]
       86 CALL                             R17 1 1
       87 GETTABLEKS                       R18 R1 K32 ["PureComponent"]
       89 LOADK                            R20 K33 ["MainPlugin"]
       90 NAMECALL                         R18 R18 K34 ["extend"]
       92 CALL                             R18 2 1
       93 GETTABLEKS                       R19 R12 K35 ["fromAction"]
       95 LOADK                            R20 K2 ["AudioActivityMonitor"]
       96 LOADK                            R21 K36 ["Toggle"]
       97 CALL                             R19 2 1
       98 DUPCLOSURE                       R20 K37 [PROTO_11]
       99 CAPTURE                          VAL R19
      100 CAPTURE                          VAL R7
      101 CAPTURE                          VAL R14
      102 CAPTURE                          VAL R15
      103 CAPTURE                          VAL R5
      104 CAPTURE                          VAL R11
      105 CAPTURE                          VAL R3
      106 CAPTURE                          VAL R13
      107 SETTABLEKS                       R20 R18 K38 ["init"]
      109 DUPCLOSURE                       R20 K39 [PROTO_12]
      110 SETTABLEKS                       R20 R18 K40 ["didUpdate"]
      112 DUPCLOSURE                       R20 K41 [PROTO_13]
      113 CAPTURE                          VAL R7
      114 CAPTURE                          VAL R8
      115 CAPTURE                          VAL R9
      116 CAPTURE                          VAL R10
      117 CAPTURE                          VAL R1
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R4
      120 CAPTURE                          VAL R5
      121 CAPTURE                          VAL R17
      122 SETTABLEKS                       R20 R18 K42 ["render"]
      124 DUPCLOSURE                       R20 K43 [PROTO_14]
      125 SETTABLEKS                       R20 R18 K44 ["willUnmount"]
      127 RETURN                           R18 1
