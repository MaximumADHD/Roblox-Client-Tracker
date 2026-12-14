PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["plugin"]
        3 GETTABLEKS                       R3 R0 K1 ["localization"]
        5 GETUPVAL                         R4 1
        6 DUPTABLE                         R5 K3 [{"Text"}]
        7 GETTABLEKS                       R6 R0 K1 ["localization"]
        9 LOADK                            R8 K4 ["EditorErrors"]
       10 LOADK                            R9 K5 ["OpenedWhileRunning"]
       11 NAMECALL                         R6 R6 K6 ["getText"]
       13 CALL                             R6 3 1
       14 SETTABLEKS                       R6 R5 K2 ["Text"]
       16 LOADK                            R6 K7 ["LayeredClothingEditorPluginConfirm"]
       17 CALL                             R1 5 0
       18 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["design"]
        3 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["enabled"]
        5 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K4 ["store"]
        8 GETUPVAL                         R2 1
        9 GETUPVAL                         R3 2
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K5 ["analytics"]
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K6 ["meshEditingContext"]
       16 CALL                             R2 3 -1
       17 NAMECALL                         R0 R0 K7 ["dispatch"]
       19 CALL                             R0 -1 0
       20 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["IsEdit"]
        3 CALL                             R0 1 1
        4 JUMPIF                           R0 ; [+16]
        5 GETUPVAL                         R0 1
        6 CALL                             R0 0 1
        7 JUMPIFNOT                        R0 ; [+8]
        8 GETUPVAL                         R0 2
        9 GETUPVAL                         R1 3
       10 GETTABLEKS                       R1 R1 K1 ["toolbarButton"]
       12 GETUPVAL                         R2 3
       13 GETTABLEKS                       R2 R2 K2 ["isWidgetEnabled"]
       15 CALL                             R0 2 0
       16 GETUPVAL                         R0 3
       17 NAMECALL                         R0 R0 K3 ["showEditorInPlayModeError"]
       19 CALL                             R0 1 0
       20 RETURN                           R0 0
       21 GETUPVAL                         R1 3
       22 GETTABLEKS                       R1 R1 K4 ["state"]
       24 GETTABLEKS                       R1 R1 K5 ["enabled"]
       26 NOT                              R0 R1
       27 JUMPIFNOT                        R0 ; [+13]
       28 GETUPVAL                         R1 4
       29 LOADB                            R3 1
       30 NAMECALL                         R1 R1 K6 ["Activate"]
       32 CALL                             R1 2 0
       33 GETUPVAL                         R1 3
       34 GETTABLEKS                       R1 R1 K7 ["analytics"]
       36 LOADK                            R3 K8 ["PluginOpened"]
       37 NAMECALL                         R1 R1 K9 ["getHandler"]
       39 CALL                             R1 2 1
       40 CALL                             R1 0 0
       41 GETUPVAL                         R1 3
       42 DUPTABLE                         R3 K10 [{"enabled"}]
       43 SETTABLEKS                       R0 R3 K5 ["enabled"]
       45 NAMECALL                         R1 R1 K11 ["setState"]
       47 CALL                             R1 2 0
       48 JUMPIF                           R0 ; [+15]
       49 GETUPVAL                         R1 3
       50 GETTABLEKS                       R1 R1 K12 ["store"]
       52 GETUPVAL                         R3 5
       53 GETUPVAL                         R4 4
       54 GETUPVAL                         R5 3
       55 GETTABLEKS                       R5 R5 K7 ["analytics"]
       57 GETUPVAL                         R6 3
       58 GETTABLEKS                       R6 R6 K13 ["meshEditingContext"]
       60 CALL                             R3 3 -1
       61 NAMECALL                         R1 R1 K14 ["dispatch"]
       63 CALL                             R1 -1 0
       64 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+9]
        3 GETUPVAL                         R0 1
        4 GETUPVAL                         R1 2
        5 GETTABLEKS                       R1 R1 K0 ["toolbarButton"]
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K1 ["isWidgetEnabled"]
       10 CALL                             R0 2 0
       11 JUMP                             ; [+7]
       12 GETUPVAL                         R0 2
       13 GETTABLEKS                       R0 R0 K0 ["toolbarButton"]
       15 LOADB                            R2 1
       16 NAMECALL                         R0 R0 K2 ["SetActive"]
       18 CALL                             R0 2 0
       19 GETUPVAL                         R0 2
       20 GETTABLEKS                       R0 R0 K3 ["signals"]
       22 GETUPVAL                         R2 3
       23 GETTABLEKS                       R2 R2 K4 ["SIGNAL_KEYS"]
       25 GETTABLEKS                       R2 R2 K5 ["PluginWindowFocused"]
       27 NAMECALL                         R0 R0 K6 ["get"]
       29 CALL                             R0 2 1
       30 NAMECALL                         R0 R0 K7 ["Fire"]
       32 CALL                             R0 1 0
       33 RETURN                           R0 0

PROTO_6:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["Selection"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 NEWTABLE                         R3 0 0
        8 NAMECALL                         R1 R0 K4 ["Set"]
       10 CALL                             R1 2 0
       11 GETUPVAL                         R1 0
       12 NAMECALL                         R1 R1 K5 ["IsActivatedWithExclusiveMouse"]
       14 CALL                             R1 1 1
       15 JUMPIF                           R1 ; [+5]
       16 GETUPVAL                         R1 0
       17 LOADB                            R3 1
       18 NAMECALL                         R1 R1 K6 ["Activate"]
       20 CALL                             R1 2 0
       21 GETIMPORT                        R1 K9 [task.delay]
       23 LOADN                            R2 0
       24 NEWCLOSURE                       R3 P0
       25 CAPTURE                          UPVAL U1
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          UPVAL U4
       29 CALL                             R1 2 0
       30 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["Enabled"]
        2 JUMPIFNOT                        R1 ; [+15]
        3 GETUPVAL                         R1 0
        4 NAMECALL                         R1 R1 K1 ["IsEdit"]
        6 CALL                             R1 1 1
        7 JUMPIF                           R1 ; [+10]
        8 GETUPVAL                         R1 1
        9 DUPTABLE                         R3 K4 [{["enabled"] = False}]
       10 NAMECALL                         R1 R1 K5 ["setState"]
       12 CALL                             R1 2 0
       13 GETUPVAL                         R1 1
       14 NAMECALL                         R1 R1 K6 ["showEditorInPlayModeError"]
       16 CALL                             R1 1 0
       17 RETURN                           R0 0
       18 GETUPVAL                         R1 1
       19 DUPTABLE                         R3 K7 [{"enabled"}]
       20 GETTABLEKS                       R4 R0 K0 ["Enabled"]
       22 SETTABLEKS                       R4 R3 K2 ["enabled"]
       24 NAMECALL                         R1 R1 K5 ["setState"]
       26 CALL                             R1 2 0
       27 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["plugin"]
        4 LOADK                            R2 K2 ["LayeredClothingEditor"]
        5 SETTABLEKS                       R2 R1 K3 ["Name"]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K4 ["Plugin"]
       10 GETTABLEKS                       R2 R2 K5 ["new"]
       12 MOVE                             R3 R1
       13 CALL                             R2 1 1
       14 SETTABLEKS                       R2 R0 K1 ["plugin"]
       16 GETUPVAL                         R3 1
       17 CALL                             R3 0 1
       18 JUMPIFNOT                        R3 ; [+11]
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K6 ["Design"]
       22 GETTABLEKS                       R2 R2 K5 ["new"]
       24 GETUPVAL                         R3 2
       25 MOVE                             R4 R1
       26 GETUPVAL                         R5 3
       27 CALL                             R3 2 -1
       28 CALL                             R2 -1 1
       29 JUMP                             ; [+1]
       30 LOADNIL                          R2
       31 SETTABLEKS                       R2 R0 K7 ["design"]
       33 GETTABLEKS                       R2 R0 K1 ["plugin"]
       35 NEWCLOSURE                       R3 P0
       36 CAPTURE                          VAL R0
       37 SETTABLEKS                       R3 R2 K8 ["getDesign"]
       39 DUPTABLE                         R2 K11 [{["enabled"] = False}]
       40 SETTABLEKS                       R2 R0 K12 ["state"]
       42 GETUPVAL                         R2 4
       43 GETTABLEKS                       R2 R2 K13 ["Store"]
       45 GETTABLEKS                       R2 R2 K5 ["new"]
       47 GETUPVAL                         R3 5
       48 NEWTABLE                         R4 0 0
       50 GETUPVAL                         R5 6
       51 CALL                             R2 3 1
       52 SETTABLEKS                       R2 R0 K14 ["store"]
       54 GETUPVAL                         R2 7
       55 GETTABLEKS                       R2 R2 K15 ["makePluginTheme"]
       57 CALL                             R2 0 1
       58 SETTABLEKS                       R2 R0 K16 ["theme"]
       60 GETUPVAL                         R2 0
       61 GETTABLEKS                       R2 R2 K17 ["Analytics"]
       63 GETTABLEKS                       R2 R2 K5 ["new"]
       65 GETUPVAL                         R3 8
       66 CALL                             R2 1 1
       67 SETTABLEKS                       R2 R0 K18 ["analytics"]
       69 GETUPVAL                         R2 0
       70 GETTABLEKS                       R2 R2 K19 ["Localization"]
       72 GETTABLEKS                       R2 R2 K5 ["new"]
       74 DUPTABLE                         R3 K24 [{["pluginName"] = "LayeredClothingEditor", ["stringResourceTable"], ["translationResourceTable"], ["libraries"]}]
       75 GETUPVAL                         R4 9
       76 SETTABLEKS                       R4 R3 K21 ["stringResourceTable"]
       78 GETUPVAL                         R4 10
       79 SETTABLEKS                       R4 R3 K22 ["translationResourceTable"]
       81 NEWTABLE                         R4 1 0
       83 GETUPVAL                         R5 11
       84 GETTABLEKS                       R5 R5 K25 ["Resources"]
       86 GETTABLEKS                       R5 R5 K26 ["LOCALIZATION_PROJECT_NAME"]
       88 DUPTABLE                         R6 K27 [{"stringResourceTable", "translationResourceTable"}]
       89 GETUPVAL                         R7 11
       90 GETTABLEKS                       R7 R7 K25 ["Resources"]
       92 GETTABLEKS                       R7 R7 K28 ["SourceStrings"]
       94 SETTABLEKS                       R7 R6 K21 ["stringResourceTable"]
       96 GETUPVAL                         R7 11
       97 GETTABLEKS                       R7 R7 K25 ["Resources"]
       99 GETTABLEKS                       R7 R7 K29 ["LocalizedStrings"]
      101 SETTABLEKS                       R7 R6 K22 ["translationResourceTable"]
      103 SETTABLE                         R6 R4 R5
      104 SETTABLEKS                       R4 R3 K23 ["libraries"]
      106 CALL                             R2 1 1
      107 SETTABLEKS                       R2 R0 K30 ["localization"]
      109 LOADK                            R4 K31 ["Avatar"]
      110 NAMECALL                         R2 R1 K32 ["CreateToolbar"]
      112 CALL                             R2 2 1
      113 LOADK                            R5 K33 ["LayeredClothingEditorButton"]
      114 GETTABLEKS                       R6 R0 K30 ["localization"]
      116 LOADK                            R8 K34 ["Main"]
      117 LOADK                            R9 K35 ["Tooltip"]
      118 NAMECALL                         R6 R6 K36 ["getText"]
      120 CALL                             R6 3 1
      121 LOADK                            R7 K37 [""]
      122 GETTABLEKS                       R8 R0 K30 ["localization"]
      124 LOADK                            R10 K34 ["Main"]
      125 LOADK                            R11 K38 ["ToolbarButton"]
      126 NAMECALL                         R8 R8 K36 ["getText"]
      128 CALL                             R8 3 -1
      129 NAMECALL                         R3 R2 K39 ["CreateButton"]
      131 CALL                             R3 -1 1
      132 SETTABLEKS                       R3 R0 K40 ["toolbarButton"]
      134 GETUPVAL                         R3 12
      135 GETTABLEKS                       R5 R0 K1 ["plugin"]
      137 MOVE                             R6 R2
      138 GETTABLEKS                       R7 R0 K30 ["localization"]
      140 GETTABLEKS                       R8 R0 K18 ["analytics"]
      142 NAMECALL                         R3 R3 K41 ["init"]
      144 CALL                             R3 5 0
      145 NEWCLOSURE                       R3 P1
      146 CAPTURE                          VAL R0
      147 SETTABLEKS                       R3 R0 K42 ["isWidgetEnabled"]
      149 NEWCLOSURE                       R3 P2
      150 CAPTURE                          VAL R0
      151 CAPTURE                          UPVAL U13
      152 CAPTURE                          VAL R1
      153 SETTABLEKS                       R3 R0 K43 ["onClose"]
      155 GETTABLEKS                       R3 R0 K0 ["props"]
      157 GETTABLEKS                       R3 R3 K44 ["RunService"]
      159 JUMPIF                           R3 ; [+1]
      160 GETUPVAL                         R3 14
      161 NEWCLOSURE                       R4 P3
      162 CAPTURE                          VAL R3
      163 CAPTURE                          UPVAL U15
      164 CAPTURE                          UPVAL U16
      165 CAPTURE                          VAL R0
      166 CAPTURE                          VAL R1
      167 CAPTURE                          UPVAL U13
      168 SETTABLEKS                       R4 R0 K45 ["onToggleWidget"]
      170 GETUPVAL                         R4 0
      171 GETTABLEKS                       R4 R4 K46 ["PluginActions"]
      173 GETTABLEKS                       R4 R4 K5 ["new"]
      175 MOVE                             R5 R1
      176 GETUPVAL                         R6 17
      177 MOVE                             R7 R1
      178 GETTABLEKS                       R8 R0 K30 ["localization"]
      180 CALL                             R6 2 -1
      181 CALL                             R4 -1 1
      182 SETTABLEKS                       R4 R0 K47 ["pluginActions"]
      184 GETUPVAL                         R4 18
      185 GETTABLEKS                       R4 R4 K5 ["new"]
      187 GETUPVAL                         R5 19
      188 GETTABLEKS                       R5 R5 K48 ["SIGNAL_KEYS"]
      190 CALL                             R4 1 1
      191 SETTABLEKS                       R4 R0 K49 ["signals"]
      193 GETUPVAL                         R4 20
      194 GETTABLEKS                       R4 R4 K5 ["new"]
      196 CALL                             R4 0 1
      197 SETTABLEKS                       R4 R0 K50 ["editingItemContext"]
      199 GETUPVAL                         R4 21
      200 GETTABLEKS                       R4 R4 K5 ["new"]
      202 CALL                             R4 0 1
      203 GETUPVAL                         R7 19
      204 GETTABLEKS                       R7 R7 K51 ["DEFAULT_FALLOFF"]
      206 NAMECALL                         R5 R4 K52 ["setFalloff"]
      208 CALL                             R5 2 0
      209 GETUPVAL                         R5 22
      210 GETTABLEKS                       R5 R5 K5 ["new"]
      212 NEWTABLE                         R6 1 0
      214 GETUPVAL                         R7 19
      215 GETTABLEKS                       R7 R7 K53 ["TOOL_MODE"]
      217 GETTABLEKS                       R7 R7 K54 ["Point"]
      219 SETTABLE                         R4 R6 R7
      220 CALL                             R5 1 1
      221 SETTABLEKS                       R5 R0 K55 ["meshEditingContext"]
      223 GETTABLEKS                       R5 R0 K40 ["toolbarButton"]
      225 GETTABLEKS                       R5 R5 K56 ["Click"]
      227 GETTABLEKS                       R7 R0 K45 ["onToggleWidget"]
      229 NAMECALL                         R5 R5 K57 ["connect"]
      231 CALL                             R5 2 0
      232 NEWCLOSURE                       R5 P4
      233 CAPTURE                          VAL R1
      234 CAPTURE                          UPVAL U15
      235 CAPTURE                          UPVAL U16
      236 CAPTURE                          VAL R0
      237 CAPTURE                          UPVAL U19
      238 SETTABLEKS                       R5 R0 K58 ["onFocus"]
      240 NEWCLOSURE                       R5 P5
      241 CAPTURE                          UPVAL U14
      242 CAPTURE                          VAL R0
      243 SETTABLEKS                       R5 R0 K59 ["onWidgetEnabledChanged"]
      245 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["design"]
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETTABLEKS                       R1 R0 K0 ["design"]
        5 NAMECALL                         R1 R1 K1 ["destroy"]
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETTABLEKS                       R1 R0 K0 ["design"]
       11 RETURN                           R0 0

PROTO_10:
        0 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["toolbarButton"]
        2 GETTABLEKS                       R3 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R3 K2 ["enabled"]
        6 NAMECALL                         R1 R1 K3 ["SetActive"]
        8 CALL                             R1 2 0
        9 GETTABLEKS                       R1 R0 K1 ["state"]
       11 GETTABLEKS                       R1 R1 K2 ["enabled"]
       13 JUMPIF                           R1 ; [+7]
       14 GETTABLEKS                       R1 R0 K4 ["store"]
       16 GETUPVAL                         R3 0
       17 CALL                             R3 0 -1
       18 NAMECALL                         R1 R1 K5 ["dispatch"]
       20 CALL                             R1 -1 0
       21 GETUPVAL                         R1 1
       22 GETTABLEKS                       R1 R1 K6 ["createElement"]
       24 GETUPVAL                         R2 2
       25 DUPTABLE                         R3 K16 [{"plugin", "analytics", "localization", "theme", "store", "pluginActions", "mouse", "signals", "editingItemContext", "meshEditingContext"}]
       26 GETTABLEKS                       R4 R0 K7 ["plugin"]
       28 SETTABLEKS                       R4 R3 K7 ["plugin"]
       30 GETTABLEKS                       R4 R0 K8 ["analytics"]
       32 SETTABLEKS                       R4 R3 K8 ["analytics"]
       34 GETTABLEKS                       R4 R0 K9 ["localization"]
       36 SETTABLEKS                       R4 R3 K9 ["localization"]
       38 GETTABLEKS                       R4 R0 K10 ["theme"]
       40 SETTABLEKS                       R4 R3 K10 ["theme"]
       42 GETTABLEKS                       R4 R0 K4 ["store"]
       44 SETTABLEKS                       R4 R3 K4 ["store"]
       46 GETTABLEKS                       R4 R0 K11 ["pluginActions"]
       48 SETTABLEKS                       R4 R3 K11 ["pluginActions"]
       50 GETTABLEKS                       R4 R0 K17 ["props"]
       52 GETTABLEKS                       R4 R4 K7 ["plugin"]
       54 NAMECALL                         R4 R4 K18 ["getMouse"]
       56 CALL                             R4 1 1
       57 SETTABLEKS                       R4 R3 K12 ["mouse"]
       59 GETTABLEKS                       R4 R0 K13 ["signals"]
       61 SETTABLEKS                       R4 R3 K13 ["signals"]
       63 GETTABLEKS                       R4 R0 K14 ["editingItemContext"]
       65 SETTABLEKS                       R4 R3 K14 ["editingItemContext"]
       67 GETTABLEKS                       R4 R0 K15 ["meshEditingContext"]
       69 SETTABLEKS                       R4 R3 K15 ["meshEditingContext"]
       71 DUPTABLE                         R4 K20 [{"Widget"}]
       72 GETUPVAL                         R5 1
       73 GETTABLEKS                       R5 R5 K6 ["createElement"]
       75 GETUPVAL                         R6 3
       76 NEWTABLE                         R7 16 0
       78 LOADK                            R8 K21 ["LayeredClothingEditor"]
       79 SETTABLEKS                       R8 R7 K22 ["Id"]
       81 GETTABLEKS                       R8 R0 K9 ["localization"]
       83 LOADK                            R10 K23 ["Main"]
       84 LOADK                            R11 K24 ["Title"]
       85 NAMECALL                         R8 R8 K25 ["getText"]
       87 CALL                             R8 3 1
       88 SETTABLEKS                       R8 R7 K24 ["Title"]
       90 GETTABLEKS                       R8 R0 K1 ["state"]
       92 GETTABLEKS                       R8 R8 K2 ["enabled"]
       94 SETTABLEKS                       R8 R7 K26 ["Enabled"]
       96 GETUPVAL                         R8 4
       97 SETTABLEKS                       R8 R7 K27 ["Size"]
       99 GETIMPORT                        R8 K31 [Enum.InitialDockState.Left]
      101 SETTABLEKS                       R8 R7 K29 ["InitialDockState"]
      103 GETUPVAL                         R8 4
      104 SETTABLEKS                       R8 R7 K32 ["MinSize"]
      106 GETIMPORT                        R8 K35 [Enum.ZIndexBehavior.Sibling]
      108 SETTABLEKS                       R8 R7 K33 ["ZIndexBehavior"]
      110 LOADB                            R8 1
      111 SETTABLEKS                       R8 R7 K36 ["ShouldRestore"]
      113 GETTABLEKS                       R8 R0 K7 ["plugin"]
      115 SETTABLEKS                       R8 R7 K37 ["Plugin"]
      117 GETTABLEKS                       R8 R0 K38 ["onClose"]
      119 SETTABLEKS                       R8 R7 K39 ["OnClose"]
      121 DUPCLOSURE                       R8 K40 [PROTO_10]
      122 SETTABLEKS                       R8 R7 K41 ["OnWidgetRestored"]
      124 GETTABLEKS                       R8 R0 K42 ["onFocus"]
      126 SETTABLEKS                       R8 R7 K43 ["OnWidgetFocused"]
      128 GETUPVAL                         R8 1
      129 GETTABLEKS                       R8 R8 K44 ["Change"]
      131 GETTABLEKS                       R8 R8 K26 ["Enabled"]
      133 GETTABLEKS                       R9 R0 K45 ["onWidgetEnabledChanged"]
      135 SETTABLE                         R9 R7 R8
      136 DUPTABLE                         R8 K46 [{"LayeredClothingEditor"}]
      137 GETTABLEKS                       R9 R0 K1 ["state"]
      139 GETTABLEKS                       R9 R9 K2 ["enabled"]
      141 JUMPIFNOT                        R9 ; [+5]
      142 GETUPVAL                         R9 1
      143 GETTABLEKS                       R9 R9 K6 ["createElement"]
      145 GETUPVAL                         R10 5
      146 CALL                             R9 1 1
      147 SETTABLEKS                       R9 R8 K21 ["LayeredClothingEditor"]
      149 CALL                             R5 3 1
      150 SETTABLEKS                       R5 R4 K19 ["Widget"]
      152 CALL                             R1 3 -1
      153 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Rodux"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["Framework"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K4 [require]
       32 GETTABLEKS                       R5 R0 K5 ["Packages"]
       34 GETTABLEKS                       R5 R5 K9 ["AvatarToolsShared"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R0 K5 ["Packages"]
       39 GETTABLEKS                       R5 R5 K10 ["LuaMeshEditingModule"]
       41 GETIMPORT                        R6 K4 [require]
       43 GETTABLEKS                       R7 R5 K11 ["Tools"]
       45 GETTABLEKS                       R7 R7 K12 ["PointTool"]
       47 CALL                             R6 1 1
       48 GETTABLEKS                       R7 R4 K13 ["Components"]
       50 GETTABLEKS                       R8 R7 K14 ["ConfirmDialog"]
       52 GETTABLEKS                       R9 R4 K15 ["Contexts"]
       54 GETTABLEKS                       R9 R9 K16 ["LuaMeshEditingModuleContext"]
       56 GETTABLEKS                       R10 R4 K15 ["Contexts"]
       58 GETTABLEKS                       R10 R10 K17 ["EditingItemContext"]
       60 GETTABLEKS                       R11 R4 K15 ["Contexts"]
       62 GETTABLEKS                       R11 R11 K18 ["Signals"]
       64 GETIMPORT                        R12 K20 [game]
       66 LOADK                            R14 K21 ["RunService"]
       67 NAMECALL                         R12 R12 K22 ["GetService"]
       69 CALL                             R12 2 1
       70 GETTABLEKS                       R13 R3 K23 ["UI"]
       72 GETTABLEKS                       R14 R13 K24 ["DockWidget"]
       74 GETTABLEKS                       R15 R3 K25 ["ContextServices"]
       76 GETIMPORT                        R16 K4 [require]
       78 GETTABLEKS                       R17 R0 K26 ["Src"]
       80 GETTABLEKS                       R17 R17 K13 ["Components"]
       82 GETTABLEKS                       R17 R17 K27 ["ServiceWrapper"]
       84 CALL                             R16 1 1
       85 GETIMPORT                        R17 K4 [require]
       87 GETTABLEKS                       R18 R0 K26 ["Src"]
       89 GETTABLEKS                       R18 R18 K28 ["Reducers"]
       91 GETTABLEKS                       R18 R18 K29 ["MainReducer"]
       93 CALL                             R17 1 1
       94 GETIMPORT                        R18 K4 [require]
       96 GETTABLEKS                       R19 R0 K26 ["Src"]
       98 GETTABLEKS                       R19 R19 K30 ["Middleware"]
      100 GETTABLEKS                       R19 R19 K31 ["MainMiddleware"]
      102 CALL                             R18 1 1
      103 GETIMPORT                        R19 K4 [require]
      105 GETTABLEKS                       R20 R0 K26 ["Src"]
      107 GETTABLEKS                       R20 R20 K32 ["Resources"]
      109 GETTABLEKS                       R20 R20 K33 ["AnalyticsHandlers"]
      111 CALL                             R19 1 1
      112 GETIMPORT                        R20 K4 [require]
      114 GETTABLEKS                       R21 R0 K26 ["Src"]
      116 GETTABLEKS                       R21 R21 K32 ["Resources"]
      118 GETTABLEKS                       R21 R21 K34 ["PluginTheme"]
      120 CALL                             R20 1 1
      121 GETTABLEKS                       R21 R0 K26 ["Src"]
      123 GETTABLEKS                       R21 R21 K32 ["Resources"]
      125 GETTABLEKS                       R21 R21 K35 ["SourceStrings"]
      127 GETTABLEKS                       R22 R0 K26 ["Src"]
      129 GETTABLEKS                       R22 R22 K32 ["Resources"]
      131 GETTABLEKS                       R22 R22 K36 ["LocalizedStrings"]
      133 GETIMPORT                        R23 K4 [require]
      135 GETTABLEKS                       R24 R0 K26 ["Src"]
      137 GETTABLEKS                       R24 R24 K13 ["Components"]
      139 GETTABLEKS                       R24 R24 K37 ["LayeredClothingEditor"]
      141 CALL                             R23 1 1
      142 GETIMPORT                        R24 K4 [require]
      144 GETTABLEKS                       R25 R0 K26 ["Src"]
      146 GETTABLEKS                       R25 R25 K38 ["Thunks"]
      148 GETTABLEKS                       R25 R25 K39 ["CloseEditor"]
      150 CALL                             R24 1 1
      151 GETIMPORT                        R25 K4 [require]
      153 GETTABLEKS                       R26 R0 K26 ["Src"]
      155 GETTABLEKS                       R26 R26 K40 ["Util"]
      157 GETTABLEKS                       R26 R26 K41 ["makePluginActions"]
      159 CALL                             R25 1 1
      160 GETIMPORT                        R26 K4 [require]
      162 GETTABLEKS                       R27 R0 K26 ["Src"]
      164 GETTABLEKS                       R27 R27 K40 ["Util"]
      166 GETTABLEKS                       R27 R27 K42 ["syncToolbarButtonActive"]
      168 CALL                             R26 1 1
      169 GETIMPORT                        R27 K4 [require]
      171 GETTABLEKS                       R28 R0 K26 ["Src"]
      173 GETTABLEKS                       R28 R28 K40 ["Util"]
      175 GETTABLEKS                       R28 R28 K43 ["Constants"]
      177 CALL                             R27 1 1
      178 GETIMPORT                        R28 K4 [require]
      180 GETTABLEKS                       R29 R0 K26 ["Src"]
      182 GETTABLEKS                       R29 R29 K40 ["Util"]
      184 GETTABLEKS                       R29 R29 K44 ["ShowDialog"]
      186 CALL                             R28 1 1
      187 GETIMPORT                        R29 K4 [require]
      189 GETTABLEKS                       R30 R0 K45 ["Bin"]
      191 GETTABLEKS                       R30 R30 K46 ["ClothesHelper"]
      193 CALL                             R29 1 1
      194 GETIMPORT                        R30 K4 [require]
      196 GETTABLEKS                       R31 R0 K26 ["Src"]
      198 GETTABLEKS                       R31 R31 K38 ["Thunks"]
      200 GETTABLEKS                       R31 R31 K47 ["FinishSelectingFromExplorer"]
      202 CALL                             R30 1 1
      203 GETIMPORT                        R31 K4 [require]
      205 GETTABLEKS                       R32 R0 K26 ["Src"]
      207 GETTABLEKS                       R32 R32 K48 ["Flags"]
      209 GETTABLEKS                       R32 R32 K49 ["getFFlagLayeredClothingEditorSyncToolbarButtonState"]
      211 CALL                             R31 1 1
      212 GETIMPORT                        R32 K4 [require]
      214 GETTABLEKS                       R33 R0 K26 ["Src"]
      216 GETTABLEKS                       R33 R33 K48 ["Flags"]
      218 GETTABLEKS                       R33 R33 K50 ["getFFlagLayeredClothingEditorMigrateStyledDialog"]
      220 CALL                             R32 1 1
      221 GETTABLEKS                       R33 R3 K51 ["Styling"]
      223 GETTABLEKS                       R33 R33 K52 ["registerPluginStyles"]
      225 GETTABLEKS                       R34 R1 K53 ["PureComponent"]
      227 LOADK                            R36 K54 ["LayeredClothingEditorPlugin"]
      228 NAMECALL                         R34 R34 K55 ["extend"]
      230 CALL                             R34 2 1
      231 GETIMPORT                        R35 K58 [Vector2.new]
      233 LOADN                            R36 380
      234 LOADN                            R37 550
      235 CALL                             R35 2 1
      236 DUPCLOSURE                       R36 K59 [PROTO_0]
      237 CAPTURE                          VAL R28
      238 CAPTURE                          VAL R8
      239 SETTABLEKS                       R36 R34 K60 ["showEditorInPlayModeError"]
      241 DUPCLOSURE                       R36 K61 [PROTO_8]
      242 CAPTURE                          VAL R15
      243 CAPTURE                          VAL R32
      244 CAPTURE                          VAL R33
      245 CAPTURE                          VAL R0
      246 CAPTURE                          VAL R2
      247 CAPTURE                          VAL R17
      248 CAPTURE                          VAL R18
      249 CAPTURE                          VAL R20
      250 CAPTURE                          VAL R19
      251 CAPTURE                          VAL R21
      252 CAPTURE                          VAL R22
      253 CAPTURE                          VAL R4
      254 CAPTURE                          VAL R29
      255 CAPTURE                          VAL R24
      256 CAPTURE                          VAL R12
      257 CAPTURE                          VAL R31
      258 CAPTURE                          VAL R26
      259 CAPTURE                          VAL R25
      260 CAPTURE                          VAL R11
      261 CAPTURE                          VAL R27
      262 CAPTURE                          VAL R10
      263 CAPTURE                          VAL R6
      264 CAPTURE                          VAL R9
      265 SETTABLEKS                       R36 R34 K62 ["init"]
      267 DUPCLOSURE                       R36 K63 [PROTO_9]
      268 SETTABLEKS                       R36 R34 K64 ["willUnmount"]
      270 DUPCLOSURE                       R36 K65 [PROTO_11]
      271 CAPTURE                          VAL R30
      272 CAPTURE                          VAL R1
      273 CAPTURE                          VAL R16
      274 CAPTURE                          VAL R14
      275 CAPTURE                          VAL R35
      276 CAPTURE                          VAL R23
      277 SETTABLEKS                       R36 R34 K66 ["render"]
      279 RETURN                           R34 1
