PROTO_0:
        0 DUPTABLE                         R0 K2 [{[1] = True}]
        1 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 DUPCLOSURE                       R3 K0 [PROTO_0]
        2 NAMECALL                         R1 R1 K1 ["setState"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R0 K2 [{[1] = False}]
        1 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 DUPCLOSURE                       R3 K0 [PROTO_2]
        2 NAMECALL                         R1 R1 K1 ["setState"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R0 K2 [{[1] = True}]
        1 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["enabled"]
        5 JUMPIFNOTEQ                      R0 R1 ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 0
        9 DUPTABLE                         R3 K2 [{"enabled"}]
       10 SETTABLEKS                       R0 R3 K1 ["enabled"]
       12 NAMECALL                         R1 R1 K3 ["setState"]
       14 CALL                             R1 2 0
       15 GETUPVAL                         R1 1
       16 LOADK                            R3 K4 ["WindowEnabledChanged"]
       17 MOVE                             R4 R0
       18 NAMECALL                         R1 R1 K5 ["Invoke"]
       20 CALL                             R1 3 0
       21 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["enabled"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["state"]
        9 GETTABLEKS                       R1 R1 K1 ["enabled"]
       11 JUMPIFNOTEQ                      R0 R1 ; [+2]
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 0
       15 DUPTABLE                         R3 K2 [{"enabled"}]
       16 SETTABLEKS                       R0 R3 K1 ["enabled"]
       18 NAMECALL                         R1 R1 K3 ["setState"]
       20 CALL                             R1 2 0
       21 GETUPVAL                         R1 1
       22 LOADK                            R3 K4 ["WindowEnabledChanged"]
       23 MOVE                             R4 R0
       24 NAMECALL                         R1 R1 K5 ["Invoke"]
       26 CALL                             R1 3 0
       27 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["enabled"]
        5 JUMPIFNOTEQKB                    R0 FALSE ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R0 0
        9 DUPTABLE                         R2 K3 [{["enabled"] = False}]
       10 NAMECALL                         R0 R0 K4 ["setState"]
       12 CALL                             R0 2 0
       13 GETUPVAL                         R0 1
       14 LOADK                            R2 K5 ["WindowEnabledChanged"]
       15 LOADB                            R3 0
       16 NAMECALL                         R0 R0 K6 ["Invoke"]
       18 CALL                             R0 3 0
       19 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["enabled"]
        5 JUMPIFNOTEQ                      R0 R1 ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 0
        9 DUPTABLE                         R3 K2 [{"enabled"}]
       10 SETTABLEKS                       R0 R3 K1 ["enabled"]
       12 NAMECALL                         R1 R1 K3 ["setState"]
       14 CALL                             R1 2 0
       15 GETUPVAL                         R1 1
       16 LOADK                            R3 K4 ["WindowEnabledChanged"]
       17 MOVE                             R4 R0
       18 NAMECALL                         R1 R1 K5 ["Invoke"]
       20 CALL                             R1 3 0
       21 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["Enabled"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["state"]
        5 GETTABLEKS                       R2 R2 K2 ["enabled"]
        7 JUMPIFNOTEQ                      R1 R2 ; [+2]
        9 RETURN                           R0 0
       10 GETUPVAL                         R2 0
       11 DUPTABLE                         R4 K3 [{"enabled"}]
       12 SETTABLEKS                       R1 R4 K2 ["enabled"]
       14 NAMECALL                         R2 R2 K4 ["setState"]
       16 CALL                             R2 2 0
       17 GETUPVAL                         R2 1
       18 LOADK                            R4 K5 ["WindowEnabledChanged"]
       19 MOVE                             R5 R1
       20 NAMECALL                         R2 R2 K6 ["Invoke"]
       22 CALL                             R2 3 0
       23 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["WindowEnabledChanged"]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K1 ["state"]
        5 GETTABLEKS                       R3 R3 K2 ["enabled"]
        7 NAMECALL                         R0 R0 K3 ["Invoke"]
        9 CALL                             R0 3 0
       10 RETURN                           R0 0

PROTO_11:
        0 NEWTABLE                         R0 0 0
        2 RETURN                           R0 1

PROTO_12:
        0 GETIMPORT                        R0 K1 [print]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["localization"]
        5 LOADK                            R3 K3 ["Info"]
        6 LOADK                            R4 K4 ["CannotModifyInPlayModeMessage"]
        7 NAMECALL                         R1 R1 K5 ["getText"]
        9 CALL                             R1 3 -1
       10 CALL                             R0 -1 0
       11 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R2 R1 K0 ["Plugin"]
        2 DUPTABLE                         R3 K5 [{["enabled"] = False, ["uiDmLoaded"] = False, ["cannotConfigureSelectionDialogVisible"] = False}]
        3 SETTABLEKS                       R3 R0 K6 ["state"]
        5 GETTABLEKS                       R3 R2 K7 ["MultipleDocumentInterfaceInstance"]
        7 GETTABLEKS                       R4 R3 K8 ["DataModelSessionStarted"]
        9 NEWCLOSURE                       R6 P0
       10 CAPTURE                          VAL R0
       11 NAMECALL                         R4 R4 K9 ["Connect"]
       13 CALL                             R4 2 0
       14 GETTABLEKS                       R4 R3 K10 ["DataModelSessionEnded"]
       16 NEWCLOSURE                       R6 P1
       17 CAPTURE                          VAL R0
       18 NAMECALL                         R4 R4 K9 ["Connect"]
       20 CALL                             R4 2 0
       21 GETTABLEKS                       R4 R3 K11 ["FocusedDataModelSession"]
       23 JUMPIFNOT                        R4 ; [+4]
       24 DUPCLOSURE                       R6 K12 [PROTO_4]
       25 NAMECALL                         R4 R0 K13 ["setState"]
       27 CALL                             R4 2 0
       28 NEWCLOSURE                       R4 P3
       29 CAPTURE                          VAL R0
       30 CAPTURE                          VAL R2
       31 NEWCLOSURE                       R5 P4
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R2
       34 SETTABLEKS                       R5 R0 K14 ["toggleEnabled"]
       36 NEWCLOSURE                       R5 P5
       37 CAPTURE                          VAL R0
       38 CAPTURE                          VAL R2
       39 SETTABLEKS                       R5 R0 K15 ["onClose"]
       41 NEWCLOSURE                       R5 P6
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R2
       44 SETTABLEKS                       R5 R0 K16 ["onRestore"]
       46 NEWCLOSURE                       R5 P7
       47 CAPTURE                          VAL R0
       48 CAPTURE                          VAL R2
       49 SETTABLEKS                       R5 R0 K17 ["onWidgetEnabledChanged"]
       51 LOADK                            R7 K18 ["PollGuiEnabled"]
       52 NEWCLOSURE                       R8 P8
       53 CAPTURE                          VAL R2
       54 CAPTURE                          VAL R0
       55 NAMECALL                         R5 R2 K19 ["OnInvoke"]
       57 CALL                             R5 3 1
       58 SETTABLEKS                       R5 R0 K20 ["trackPollGuiEnabled"]
       60 GETUPVAL                         R5 0
       61 GETTABLEKS                       R5 R5 K21 ["Localization"]
       63 GETTABLEKS                       R5 R5 K22 ["new"]
       65 DUPTABLE                         R6 K27 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "CGE"}]
       66 GETUPVAL                         R7 1
       67 SETTABLEKS                       R7 R6 K23 ["stringResourceTable"]
       69 GETUPVAL                         R7 2
       70 SETTABLEKS                       R7 R6 K24 ["translationResourceTable"]
       72 CALL                             R5 1 1
       73 SETTABLEKS                       R5 R0 K28 ["localization"]
       75 GETUPVAL                         R5 0
       76 GETTABLEKS                       R5 R5 K29 ["Analytics"]
       78 GETTABLEKS                       R5 R5 K22 ["new"]
       80 DUPCLOSURE                       R6 K30 [PROTO_11]
       81 NEWTABLE                         R7 0 0
       83 CALL                             R5 2 1
       84 SETTABLEKS                       R5 R0 K31 ["analytics"]
       86 NEWCLOSURE                       R5 P10
       87 CAPTURE                          VAL R0
       88 SETTABLEKS                       R5 R0 K32 ["onAttemptModifyInPlayMode"]
       90 NEWCLOSURE                       R5 P11
       91 CAPTURE                          VAL R0
       92 SETTABLEKS                       R5 R0 K33 ["onCannotConfigureSelection"]
       94 NEWCLOSURE                       R5 P12
       95 CAPTURE                          VAL R0
       96 SETTABLEKS                       R5 R0 K34 ["onCloseCannotConfigureSelectionDialog"]
       98 LOADNIL                          R5
       99 SETTABLEKS                       R5 R0 K35 ["styleSheet"]
      101 GETUPVAL                         R5 3
      102 CALL                             R5 0 1
      103 JUMPIFNOT                        R5 ; [+20]
      104 GETIMPORT                        R5 K37 [Instance.new]
      106 LOADK                            R6 K38 ["StyleSheet"]
      107 CALL                             R5 1 1
      108 SETTABLEKS                       R5 R0 K35 ["styleSheet"]
      110 GETTABLEKS                       R5 R0 K35 ["styleSheet"]
      112 LOADK                            R6 K39 ["CollisionGroupsEditorDesign"]
      113 SETTABLEKS                       R6 R5 K40 ["Name"]
      115 GETUPVAL                         R5 4
      116 GETTABLEKS                       R5 R5 K22 ["new"]
      118 GETTABLEKS                       R6 R0 K35 ["styleSheet"]
      120 CALL                             R5 1 1
      121 SETTABLEKS                       R5 R0 K41 ["design"]
      123 RETURN                           R0 0
      124 LOADNIL                          R5
      125 SETTABLEKS                       R5 R0 K41 ["design"]
      127 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R2 R0 K0 ["state"]
        2 GETTABLEKS                       R2 R2 K1 ["enabled"]
        4 DUPTABLE                         R3 K3 [{"Toggle"}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K4 ["createElement"]
        8 GETUPVAL                         R5 1
        9 DUPTABLE                         R6 K16 [{["Toolbar"], ["Active"], ["Id"] = "collisionGroupsEditorButton", ["Title"], ["Tooltip"], ["Icon"] = "rbxlocaltheme://CollisionGroups", ["OnClick"], ["ClickableWhenViewportHidden"] = True}]
       10 SETTABLEKS                       R1 R6 K5 ["Toolbar"]
       12 SETTABLEKS                       R2 R6 K6 ["Active"]
       14 GETTABLEKS                       R7 R0 K17 ["localization"]
       16 LOADK                            R9 K18 ["Main"]
       17 LOADK                            R10 K9 ["Title"]
       18 NAMECALL                         R7 R7 K19 ["getText"]
       20 CALL                             R7 3 1
       21 SETTABLEKS                       R7 R6 K9 ["Title"]
       23 GETTABLEKS                       R7 R0 K17 ["localization"]
       25 LOADK                            R9 K18 ["Main"]
       26 LOADK                            R10 K9 ["Title"]
       27 NAMECALL                         R7 R7 K19 ["getText"]
       29 CALL                             R7 3 1
       30 SETTABLEKS                       R7 R6 K10 ["Tooltip"]
       32 GETTABLEKS                       R7 R0 K20 ["toggleEnabled"]
       34 SETTABLEKS                       R7 R6 K13 ["OnClick"]
       36 CALL                             R4 2 1
       37 SETTABLEKS                       R4 R3 K2 ["Toggle"]
       39 RETURN                           R3 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["renderButtons"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_18:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Plugin"]
        6 GETTABLEKS                       R4 R2 K3 ["enabled"]
        8 JUMPIFNOT                        R4 ; [+2]
        9 GETTABLEKS                       R4 R2 K4 ["uiDmLoaded"]
       11 GETUPVAL                         R5 0
       12 GETTABLEKS                       R5 R5 K5 ["provide"]
       14 NEWTABLE                         R6 0 6
       16 GETUPVAL                         R7 1
       17 GETTABLEKS                       R7 R7 K6 ["new"]
       19 MOVE                             R8 R3
       20 CALL                             R7 1 1
       21 GETUPVAL                         R8 2
       22 GETTABLEKS                       R8 R8 K6 ["new"]
       24 NAMECALL                         R9 R3 K7 ["getMouse"]
       26 CALL                             R9 1 -1
       27 CALL                             R8 -1 1
       28 GETUPVAL                         R9 3
       29 CALL                             R9 0 1
       30 GETTABLEKS                       R10 R0 K8 ["localization"]
       32 GETTABLEKS                       R11 R0 K9 ["analytics"]
       34 GETTABLEKS                       R12 R0 K10 ["design"]
       36 SETLIST                          R6 R7 6 [1]
       38 DUPTABLE                         R7 K13 [{"Toolbar", "MainWidget"}]
       39 GETUPVAL                         R8 4
       40 GETTABLEKS                       R8 R8 K14 ["createElement"]
       42 GETUPVAL                         R9 5
       43 DUPTABLE                         R10 K18 [{["Title"] = "collisionGroupsEditorToolbar", ["RenderButtons"]}]
       44 NEWCLOSURE                       R11 P0
       45 CAPTURE                          VAL R0
       46 SETTABLEKS                       R11 R10 K17 ["RenderButtons"]
       48 CALL                             R8 2 1
       49 SETTABLEKS                       R8 R7 K11 ["Toolbar"]
       51 GETUPVAL                         R8 4
       52 GETTABLEKS                       R8 R8 K14 ["createElement"]
       54 GETUPVAL                         R9 6
       55 NEWTABLE                         R10 16 0
       57 LOADK                            R11 K19 ["CollisionGroupsEditor"]
       58 SETTABLEKS                       R11 R10 K20 ["Id"]
       60 SETTABLEKS                       R4 R10 K21 ["Enabled"]
       62 GETTABLEKS                       R11 R0 K8 ["localization"]
       64 LOADK                            R13 K22 ["Main"]
       65 LOADK                            R14 K15 ["Title"]
       66 NAMECALL                         R11 R11 K23 ["getText"]
       68 CALL                             R11 3 1
       69 SETTABLEKS                       R11 R10 K15 ["Title"]
       71 GETIMPORT                        R11 K27 [Enum.ZIndexBehavior.Sibling]
       73 SETTABLEKS                       R11 R10 K25 ["ZIndexBehavior"]
       75 GETIMPORT                        R11 K30 [Enum.InitialDockState.Right]
       77 SETTABLEKS                       R11 R10 K28 ["InitialDockState"]
       79 GETIMPORT                        R11 K32 [Vector2.new]
       81 LOADN                            R12 640
       82 LOADN                            R13 480
       83 CALL                             R11 2 1
       84 SETTABLEKS                       R11 R10 K33 ["Size"]
       86 GETIMPORT                        R11 K32 [Vector2.new]
       88 LOADN                            R12 128
       89 LOADN                            R13 200
       90 CALL                             R11 2 1
       91 SETTABLEKS                       R11 R10 K34 ["MinSize"]
       93 GETTABLEKS                       R11 R0 K35 ["onClose"]
       95 SETTABLEKS                       R11 R10 K36 ["OnClose"]
       97 LOADB                            R11 1
       98 SETTABLEKS                       R11 R10 K37 ["ShouldRestore"]
      100 GETTABLEKS                       R11 R0 K38 ["onRestore"]
      102 SETTABLEKS                       R11 R10 K39 ["OnWidgetRestored"]
      104 GETUPVAL                         R11 4
      105 GETTABLEKS                       R11 R11 K40 ["Change"]
      107 GETTABLEKS                       R11 R11 K21 ["Enabled"]
      109 GETTABLEKS                       R12 R0 K41 ["onWidgetEnabledChanged"]
      111 SETTABLE                         R12 R10 R11
      112 DUPTABLE                         R11 K44 [{"Gui", "CannotConfigureSelectionDialog"}]
      113 GETUPVAL                         R12 4
      114 GETTABLEKS                       R12 R12 K14 ["createElement"]
      116 GETUPVAL                         R13 7
      117 DUPTABLE                         R14 K48 [{"plugin", "OnAttemptModifyInPlayMode", "OnCannotConfigureSelection"}]
      118 SETTABLEKS                       R3 R14 K45 ["plugin"]
      120 GETTABLEKS                       R15 R0 K49 ["onAttemptModifyInPlayMode"]
      122 SETTABLEKS                       R15 R14 K46 ["OnAttemptModifyInPlayMode"]
      124 GETTABLEKS                       R15 R0 K50 ["onCannotConfigureSelection"]
      126 SETTABLEKS                       R15 R14 K47 ["OnCannotConfigureSelection"]
      128 CALL                             R12 2 1
      129 SETTABLEKS                       R12 R11 K42 ["Gui"]
      131 GETTABLEKS                       R12 R2 K51 ["cannotConfigureSelectionDialogVisible"]
      133 JUMPIFNOT                        R12 ; [+10]
      134 GETUPVAL                         R12 4
      135 GETTABLEKS                       R12 R12 K14 ["createElement"]
      137 GETUPVAL                         R13 8
      138 DUPTABLE                         R14 K53 [{["Enabled"] = True, ["OnClose"]}]
      139 GETTABLEKS                       R15 R0 K54 ["onCloseCannotConfigureSelectionDialog"]
      141 SETTABLEKS                       R15 R14 K36 ["OnClose"]
      143 CALL                             R12 2 1
      144 SETTABLEKS                       R12 R11 K43 ["CannotConfigureSelectionDialog"]
      146 CALL                             R8 3 1
      147 SETTABLEKS                       R8 R7 K12 ["MainWidget"]
      149 CALL                             R5 2 -1
      150 RETURN                           R5 -1

PROTO_19:
        0 GETTABLEKS                       R1 R0 K0 ["trackPollGuiEnabled"]
        2 NAMECALL                         R1 R1 K1 ["Disconnect"]
        4 CALL                             R1 1 0
        5 GETTABLEKS                       R1 R0 K2 ["design"]
        7 JUMPIFNOT                        R1 ; [+8]
        8 GETTABLEKS                       R1 R0 K2 ["design"]
       10 NAMECALL                         R1 R1 K3 ["destroy"]
       12 CALL                             R1 1 0
       13 LOADNIL                          R1
       14 SETTABLEKS                       R1 R0 K2 ["design"]
       16 GETTABLEKS                       R1 R0 K4 ["styleSheet"]
       18 JUMPIFNOT                        R1 ; [+8]
       19 GETTABLEKS                       R1 R0 K4 ["styleSheet"]
       21 NAMECALL                         R1 R1 K5 ["Destroy"]
       23 CALL                             R1 1 0
       24 LOADNIL                          R1
       25 SETTABLEKS                       R1 R0 K4 ["styleSheet"]
       27 RETURN                           R0 0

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
       18 GETTABLEKS                       R3 R3 K7 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K8 ["UI"]
       23 GETTABLEKS                       R4 R3 K9 ["DockWidget"]
       25 GETTABLEKS                       R5 R3 K10 ["PluginButton"]
       27 GETTABLEKS                       R6 R3 K11 ["PluginToolbar"]
       29 GETTABLEKS                       R7 R2 K12 ["ContextServices"]
       31 GETTABLEKS                       R8 R7 K13 ["Plugin"]
       33 GETTABLEKS                       R9 R7 K14 ["Mouse"]
       35 GETTABLEKS                       R10 R7 K15 ["Design"]
       37 GETIMPORT                        R11 K4 [require]
       39 GETTABLEKS                       R12 R0 K13 ["Plugin"]
       41 GETTABLEKS                       R12 R12 K16 ["Flags"]
       43 GETTABLEKS                       R12 R12 K17 ["getFFlagCollisionGroupsEditorMigrateStyledDialog"]
       45 CALL                             R11 1 1
       46 GETIMPORT                        R12 K4 [require]
       48 GETTABLEKS                       R13 R0 K18 ["Resources"]
       50 GETTABLEKS                       R13 R13 K19 ["MakeTheme"]
       52 CALL                             R12 1 1
       53 GETTABLEKS                       R13 R0 K18 ["Resources"]
       55 GETTABLEKS                       R13 R13 K20 ["SourceStrings"]
       57 GETTABLEKS                       R14 R0 K18 ["Resources"]
       59 GETTABLEKS                       R14 R14 K21 ["LocalizedStrings"]
       61 GETTABLEKS                       R15 R0 K13 ["Plugin"]
       63 GETTABLEKS                       R15 R15 K22 ["Components"]
       65 GETIMPORT                        R16 K4 [require]
       67 GETTABLEKS                       R17 R15 K23 ["Gui"]
       69 CALL                             R16 1 1
       70 GETIMPORT                        R17 K4 [require]
       72 GETTABLEKS                       R18 R15 K24 ["CannotConfigureSelectionDialog"]
       74 CALL                             R17 1 1
       75 GETTABLEKS                       R18 R1 K25 ["PureComponent"]
       77 LOADK                            R20 K26 ["MainPlugin"]
       78 NAMECALL                         R18 R18 K27 ["extend"]
       80 CALL                             R18 2 1
       81 DUPCLOSURE                       R19 K28 [PROTO_15]
       82 CAPTURE                          VAL R7
       83 CAPTURE                          VAL R13
       84 CAPTURE                          VAL R14
       85 CAPTURE                          VAL R11
       86 CAPTURE                          VAL R10
       87 SETTABLEKS                       R19 R18 K29 ["init"]
       89 DUPCLOSURE                       R19 K30 [PROTO_16]
       90 CAPTURE                          VAL R1
       91 CAPTURE                          VAL R5
       92 SETTABLEKS                       R19 R18 K31 ["renderButtons"]
       94 DUPCLOSURE                       R19 K32 [PROTO_18]
       95 CAPTURE                          VAL R7
       96 CAPTURE                          VAL R8
       97 CAPTURE                          VAL R9
       98 CAPTURE                          VAL R12
       99 CAPTURE                          VAL R1
      100 CAPTURE                          VAL R6
      101 CAPTURE                          VAL R4
      102 CAPTURE                          VAL R16
      103 CAPTURE                          VAL R17
      104 SETTABLEKS                       R19 R18 K33 ["render"]
      106 DUPCLOSURE                       R19 K34 [PROTO_19]
      107 SETTABLEKS                       R19 R18 K35 ["willUnmount"]
      109 RETURN                           R18 1
