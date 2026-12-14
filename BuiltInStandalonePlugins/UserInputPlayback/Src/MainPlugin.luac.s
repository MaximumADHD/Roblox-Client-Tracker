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
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"enabled"}]
        2 SETTABLEKS                       R0 R3 K0 ["enabled"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"enabled"}]
        2 GETTABLEKS                       R4 R0 K2 ["Enabled"]
        4 SETTABLEKS                       R4 R3 K0 ["enabled"]
        6 NAMECALL                         R1 R1 K3 ["setState"]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["setRoduxState"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 NEWTABLE                         R0 0 0
        2 RETURN                           R0 1

PROTO_7:
        0 DUPTABLE                         R2 K2 [{[1] = False}]
        1 SETTABLEKS                       R2 R0 K3 ["state"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K4 ["setPluginEnabled"]
        6 LOADB                            R3 0
        7 CALL                             R2 1 0
        8 NEWCLOSURE                       R2 P0
        9 CAPTURE                          VAL R0
       10 SETTABLEKS                       R2 R0 K5 ["toggleEnabled"]
       12 NEWCLOSURE                       R2 P1
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R2 R0 K6 ["onClose"]
       16 NEWCLOSURE                       R2 P2
       17 CAPTURE                          VAL R0
       18 SETTABLEKS                       R2 R0 K7 ["onRestore"]
       20 NEWCLOSURE                       R2 P3
       21 CAPTURE                          VAL R0
       22 SETTABLEKS                       R2 R0 K8 ["onWidgetEnabledChanged"]
       24 GETUPVAL                         R2 1
       25 GETTABLEKS                       R2 R2 K9 ["Store"]
       27 GETTABLEKS                       R2 R2 K10 ["new"]
       29 GETUPVAL                         R3 2
       30 LOADNIL                          R4
       31 NEWTABLE                         R5 0 1
       33 GETUPVAL                         R6 1
       34 GETTABLEKS                       R6 R6 K11 ["thunkMiddleware"]
       36 SETLIST                          R5 R6 1 [1]
       38 LOADNIL                          R6
       39 CALL                             R2 4 1
       40 SETTABLEKS                       R2 R0 K12 ["store"]
       42 GETTABLEKS                       R2 R0 K12 ["store"]
       44 GETTABLEKS                       R2 R2 K13 ["changed"]
       46 DUPCLOSURE                       R4 K14 [PROTO_5]
       47 CAPTURE                          UPVAL U0
       48 NAMECALL                         R2 R2 K15 ["connect"]
       50 CALL                             R2 2 1
       51 SETTABLEKS                       R2 R0 K16 ["roduxStateChangedConnection"]
       53 GETUPVAL                         R2 3
       54 GETTABLEKS                       R2 R2 K17 ["Localization"]
       56 GETTABLEKS                       R2 R2 K10 ["new"]
       58 DUPTABLE                         R3 K22 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "UserInputPlayback"}]
       59 GETUPVAL                         R4 4
       60 SETTABLEKS                       R4 R3 K18 ["stringResourceTable"]
       62 GETUPVAL                         R4 5
       63 SETTABLEKS                       R4 R3 K19 ["translationResourceTable"]
       65 CALL                             R2 1 1
       66 SETTABLEKS                       R2 R0 K23 ["localization"]
       68 GETUPVAL                         R2 3
       69 GETTABLEKS                       R2 R2 K24 ["Analytics"]
       71 GETTABLEKS                       R2 R2 K10 ["new"]
       73 DUPCLOSURE                       R3 K25 [PROTO_6]
       74 NEWTABLE                         R4 0 0
       76 CALL                             R2 2 1
       77 SETTABLEKS                       R2 R0 K26 ["analytics"]
       79 GETUPVAL                         R3 6
       80 CALL                             R3 0 1
       81 JUMPIFNOT                        R3 ; [+12]
       82 GETUPVAL                         R2 3
       83 GETTABLEKS                       R2 R2 K27 ["Design"]
       85 GETTABLEKS                       R2 R2 K10 ["new"]
       87 GETUPVAL                         R3 7
       88 GETTABLEKS                       R4 R1 K28 ["Plugin"]
       90 GETUPVAL                         R5 8
       91 CALL                             R3 2 -1
       92 CALL                             R2 -1 1
       93 JUMP                             ; [+1]
       94 LOADNIL                          R2
       95 SETTABLEKS                       R2 R0 K29 ["design"]
       97 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R2 R0 K0 ["state"]
        2 GETTABLEKS                       R2 R2 K1 ["enabled"]
        4 DUPTABLE                         R3 K3 [{"Toggle"}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K4 ["createElement"]
        8 GETUPVAL                         R5 1
        9 DUPTABLE                         R6 K14 [{["Toolbar"], ["Active"], ["Title"], ["Tooltip"], ["Icon"] = "rbxasset://textures/GameSettings/ToolbarIcon.png", ["OnClick"], ["ClickableWhenViewportHidden"] = True}]
       10 SETTABLEKS                       R1 R6 K5 ["Toolbar"]
       12 SETTABLEKS                       R2 R6 K6 ["Active"]
       14 GETTABLEKS                       R7 R0 K15 ["localization"]
       16 LOADK                            R9 K16 ["Plugin"]
       17 LOADK                            R10 K17 ["Button"]
       18 NAMECALL                         R7 R7 K18 ["getText"]
       20 CALL                             R7 3 1
       21 SETTABLEKS                       R7 R6 K7 ["Title"]
       23 GETTABLEKS                       R7 R0 K15 ["localization"]
       25 LOADK                            R9 K16 ["Plugin"]
       26 LOADK                            R10 K19 ["Description"]
       27 NAMECALL                         R7 R7 K18 ["getText"]
       29 CALL                             R7 3 1
       30 SETTABLEKS                       R7 R6 K8 ["Tooltip"]
       32 GETTABLEKS                       R7 R0 K20 ["toggleEnabled"]
       34 SETTABLEKS                       R7 R6 K11 ["OnClick"]
       36 CALL                             R4 2 1
       37 SETTABLEKS                       R4 R3 K2 ["Toggle"]
       39 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setPluginState"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["PluginState"]
        6 GETTABLEKS                       R2 R2 K2 ["Default"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["setPluginEnabled"]
        3 GETTABLEKS                       R4 R0 K1 ["state"]
        5 GETTABLEKS                       R4 R4 K2 ["enabled"]
        7 CALL                             R3 1 0
        8 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["roduxStateChangedConnection"]
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["roduxStateChangedConnection"]
        5 GETTABLEKS                       R1 R1 K1 ["disconnect"]
        7 CALL                             R1 0 0
        8 GETTABLEKS                       R1 R0 K2 ["design"]
       10 JUMPIFNOT                        R1 ; [+8]
       11 GETTABLEKS                       R1 R0 K2 ["design"]
       13 NAMECALL                         R1 R1 K3 ["destroy"]
       15 CALL                             R1 1 0
       16 LOADNIL                          R1
       17 SETTABLEKS                       R1 R0 K2 ["design"]
       19 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["renderButtons"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Plugin"]
        6 GETTABLEKS                       R4 R2 K3 ["enabled"]
        8 GETUPVAL                         R5 0
        9 GETTABLEKS                       R5 R5 K4 ["provide"]
       11 NEWTABLE                         R6 0 7
       13 GETUPVAL                         R7 1
       14 GETTABLEKS                       R7 R7 K5 ["new"]
       16 MOVE                             R8 R3
       17 CALL                             R7 1 1
       18 GETUPVAL                         R8 2
       19 GETTABLEKS                       R8 R8 K5 ["new"]
       21 GETTABLEKS                       R9 R0 K6 ["store"]
       23 CALL                             R8 1 1
       24 GETUPVAL                         R9 3
       25 GETTABLEKS                       R9 R9 K5 ["new"]
       27 NAMECALL                         R10 R3 K7 ["getMouse"]
       29 CALL                             R10 1 -1
       30 CALL                             R9 -1 1
       31 GETUPVAL                         R10 4
       32 CALL                             R10 0 1
       33 GETTABLEKS                       R11 R0 K8 ["localization"]
       35 GETTABLEKS                       R12 R0 K9 ["analytics"]
       37 GETTABLEKS                       R13 R0 K10 ["design"]
       39 SETLIST                          R6 R7 7 [1]
       41 DUPTABLE                         R7 K13 [{"Toolbar", "MainWidget"}]
       42 GETUPVAL                         R8 5
       43 GETTABLEKS                       R8 R8 K14 ["createElement"]
       45 GETUPVAL                         R9 6
       46 DUPTABLE                         R10 K17 [{"Title", "RenderButtons"}]
       47 GETTABLEKS                       R11 R0 K8 ["localization"]
       49 LOADK                            R13 K2 ["Plugin"]
       50 LOADK                            R14 K11 ["Toolbar"]
       51 NAMECALL                         R11 R11 K18 ["getText"]
       53 CALL                             R11 3 1
       54 SETTABLEKS                       R11 R10 K15 ["Title"]
       56 NEWCLOSURE                       R11 P0
       57 CAPTURE                          VAL R0
       58 SETTABLEKS                       R11 R10 K16 ["RenderButtons"]
       60 CALL                             R8 2 1
       61 SETTABLEKS                       R8 R7 K11 ["Toolbar"]
       63 GETUPVAL                         R8 5
       64 GETTABLEKS                       R8 R8 K14 ["createElement"]
       66 GETUPVAL                         R9 7
       67 NEWTABLE                         R10 16 0
       69 LOADK                            R11 K19 ["UserInputPlayback"]
       70 SETTABLEKS                       R11 R10 K20 ["Id"]
       72 SETTABLEKS                       R4 R10 K21 ["Enabled"]
       74 GETTABLEKS                       R11 R0 K8 ["localization"]
       76 LOADK                            R13 K2 ["Plugin"]
       77 LOADK                            R14 K22 ["Name"]
       78 NAMECALL                         R11 R11 K18 ["getText"]
       80 CALL                             R11 3 1
       81 SETTABLEKS                       R11 R10 K15 ["Title"]
       83 GETIMPORT                        R11 K26 [Enum.ZIndexBehavior.Sibling]
       85 SETTABLEKS                       R11 R10 K24 ["ZIndexBehavior"]
       87 GETIMPORT                        R11 K29 [Enum.InitialDockState.Bottom]
       89 SETTABLEKS                       R11 R10 K27 ["InitialDockState"]
       91 GETIMPORT                        R11 K31 [Vector2.new]
       93 LOADN                            R12 360
       94 LOADN                            R13 480
       95 CALL                             R11 2 1
       96 SETTABLEKS                       R11 R10 K32 ["Size"]
       98 GETIMPORT                        R11 K31 [Vector2.new]
      100 LOADN                            R12 360
      101 LOADN                            R13 200
      102 CALL                             R11 2 1
      103 SETTABLEKS                       R11 R10 K33 ["MinSize"]
      105 GETTABLEKS                       R11 R0 K34 ["onClose"]
      107 SETTABLEKS                       R11 R10 K35 ["OnClose"]
      109 LOADB                            R11 1
      110 SETTABLEKS                       R11 R10 K36 ["ShouldRestore"]
      112 GETTABLEKS                       R11 R0 K37 ["onRestore"]
      114 SETTABLEKS                       R11 R10 K38 ["OnWidgetRestored"]
      116 GETUPVAL                         R11 5
      117 GETTABLEKS                       R11 R11 K39 ["Change"]
      119 GETTABLEKS                       R11 R11 K21 ["Enabled"]
      121 GETTABLEKS                       R12 R0 K40 ["onWidgetEnabledChanged"]
      123 SETTABLE                         R12 R10 R11
      124 DUPTABLE                         R11 K42 [{"MainView"}]
      125 MOVE                             R12 R4
      126 JUMPIFNOT                        R12 ; [+5]
      127 GETUPVAL                         R12 5
      128 GETTABLEKS                       R12 R12 K14 ["createElement"]
      130 GETUPVAL                         R13 8
      131 CALL                             R12 1 1
      132 SETTABLEKS                       R12 R11 K41 ["MainView"]
      134 CALL                             R8 3 1
      135 SETTABLEKS                       R8 R7 K12 ["MainWidget"]
      137 CALL                             R5 2 -1
      138 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Packages"]
       11 GETTABLEKS                       R2 R2 K6 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K5 ["Packages"]
       18 GETTABLEKS                       R3 R3 K7 ["Rodux"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K4 [require]
       23 GETTABLEKS                       R4 R0 K5 ["Packages"]
       25 GETTABLEKS                       R4 R4 K8 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K9 ["UI"]
       30 GETTABLEKS                       R5 R4 K10 ["DockWidget"]
       32 GETTABLEKS                       R6 R4 K11 ["PluginButton"]
       34 GETTABLEKS                       R7 R4 K12 ["PluginToolbar"]
       36 GETTABLEKS                       R8 R3 K13 ["ContextServices"]
       38 GETTABLEKS                       R9 R8 K14 ["Plugin"]
       40 GETTABLEKS                       R10 R8 K15 ["Mouse"]
       42 GETTABLEKS                       R11 R8 K16 ["Store"]
       44 GETTABLEKS                       R12 R3 K17 ["Styling"]
       46 GETTABLEKS                       R12 R12 K18 ["registerPluginStyles"]
       48 GETIMPORT                        R13 K4 [require]
       50 GETTABLEKS                       R14 R0 K19 ["Src"]
       52 GETTABLEKS                       R14 R14 K20 ["Reducers"]
       54 GETTABLEKS                       R14 R14 K21 ["MainReducer"]
       56 CALL                             R13 1 1
       57 GETIMPORT                        R14 K4 [require]
       59 GETTABLEKS                       R15 R0 K19 ["Src"]
       61 GETTABLEKS                       R15 R15 K22 ["Resources"]
       63 GETTABLEKS                       R15 R15 K23 ["MakeTheme"]
       65 CALL                             R14 1 1
       66 GETIMPORT                        R15 K4 [require]
       68 GETTABLEKS                       R16 R0 K19 ["Src"]
       70 GETTABLEKS                       R16 R16 K24 ["Flags"]
       72 GETTABLEKS                       R16 R16 K25 ["getFFlagUserInputPlaybackMigrateStyledDialog"]
       74 CALL                             R15 1 1
       75 GETTABLEKS                       R16 R0 K19 ["Src"]
       77 GETTABLEKS                       R16 R16 K22 ["Resources"]
       79 GETTABLEKS                       R16 R16 K26 ["Localization"]
       81 GETTABLEKS                       R16 R16 K27 ["SourceStrings"]
       83 GETTABLEKS                       R17 R0 K19 ["Src"]
       85 GETTABLEKS                       R17 R17 K22 ["Resources"]
       87 GETTABLEKS                       R17 R17 K26 ["Localization"]
       89 GETTABLEKS                       R17 R17 K28 ["LocalizedStrings"]
       91 GETTABLEKS                       R18 R0 K19 ["Src"]
       93 GETTABLEKS                       R18 R18 K29 ["Components"]
       95 GETIMPORT                        R19 K4 [require]
       97 GETTABLEKS                       R20 R18 K30 ["MainView"]
       99 CALL                             R19 1 1
      100 GETIMPORT                        R20 K4 [require]
      102 GETTABLEKS                       R21 R0 K19 ["Src"]
      104 GETTABLEKS                       R21 R21 K31 ["Util"]
      106 GETTABLEKS                       R21 R21 K32 ["DMBridge"]
      108 CALL                             R20 1 1
      109 GETIMPORT                        R21 K4 [require]
      111 GETTABLEKS                       R22 R0 K19 ["Src"]
      113 GETTABLEKS                       R22 R22 K31 ["Util"]
      115 GETTABLEKS                       R22 R22 K33 ["Enums"]
      117 CALL                             R21 1 1
      118 GETTABLEKS                       R22 R1 K34 ["PureComponent"]
      120 LOADK                            R24 K35 ["MainPlugin"]
      121 NAMECALL                         R22 R22 K36 ["extend"]
      123 CALL                             R22 2 1
      124 DUPCLOSURE                       R23 K37 [PROTO_7]
      125 CAPTURE                          VAL R20
      126 CAPTURE                          VAL R2
      127 CAPTURE                          VAL R13
      128 CAPTURE                          VAL R8
      129 CAPTURE                          VAL R16
      130 CAPTURE                          VAL R17
      131 CAPTURE                          VAL R15
      132 CAPTURE                          VAL R12
      133 CAPTURE                          VAL R0
      134 SETTABLEKS                       R23 R22 K38 ["init"]
      136 DUPCLOSURE                       R23 K39 [PROTO_8]
      137 CAPTURE                          VAL R1
      138 CAPTURE                          VAL R6
      139 SETTABLEKS                       R23 R22 K40 ["renderButtons"]
      141 DUPCLOSURE                       R23 K41 [PROTO_9]
      142 CAPTURE                          VAL R20
      143 CAPTURE                          VAL R21
      144 SETTABLEKS                       R23 R22 K42 ["didMount"]
      146 DUPCLOSURE                       R23 K43 [PROTO_10]
      147 CAPTURE                          VAL R20
      148 SETTABLEKS                       R23 R22 K44 ["didUpdate"]
      150 DUPCLOSURE                       R23 K45 [PROTO_11]
      151 SETTABLEKS                       R23 R22 K46 ["willUnmount"]
      153 DUPCLOSURE                       R23 K47 [PROTO_13]
      154 CAPTURE                          VAL R8
      155 CAPTURE                          VAL R9
      156 CAPTURE                          VAL R11
      157 CAPTURE                          VAL R10
      158 CAPTURE                          VAL R14
      159 CAPTURE                          VAL R1
      160 CAPTURE                          VAL R7
      161 CAPTURE                          VAL R5
      162 CAPTURE                          VAL R19
      163 SETTABLEKS                       R23 R22 K48 ["render"]
      165 RETURN                           R22 1
