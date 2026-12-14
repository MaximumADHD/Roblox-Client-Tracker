PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+15]
        2 GETIMPORT                        R0 K2 [Instance.new]
        4 LOADK                            R1 K3 ["StyleSheet"]
        5 CALL                             R0 1 1
        6 LOADK                            R1 K4 ["AnimationClipEditorMockDesign"]
        7 SETTABLEKS                       R1 R0 K5 ["Name"]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K6 ["Design"]
       12 GETTABLEKS                       R1 R1 K7 ["mock"]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 1
       16 SETUPVAL                         R1 0
       17 GETUPVAL                         R0 0
       18 RETURN                           R0 1

PROTO_1:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["CoreGui"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 GETTABLEKS                       R0 R0 K4 ["ViewSelectorScreenGui"]
        8 JUMPIFNOT                        R0 ; [+6]
        9 GETTABLEKS                       R1 R0 K5 ["Enabled"]
       11 LOADB                            R2 0
       12 SETUPVAL                         R1 0
       13 SETTABLEKS                       R2 R0 K5 ["Enabled"]
       15 RETURN                           R0 0

PROTO_2:
        0 LOADNIL                          R0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 0
        7 CLOSEUPVALS                      R0
        8 RETURN                           R0 1

PROTO_3:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["CoreGui"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 GETTABLEKS                       R0 R0 K4 ["ViewSelectorScreenGui"]
        8 GETUPVAL                         R1 0
        9 SETTABLEKS                       R1 R0 K5 ["Enabled"]
       11 RETURN                           R0 0

PROTO_4:
        0 JUMPIFNOTEQKNIL                  R0 ; [+2]
        2 RETURN                           R0 0
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R1 K1 [pcall]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["GenerateGUID"]
        3 CALL                             R1 1 -1
        4 RETURN                           R1 -1

PROTO_6:
        0 NEWTABLE                         R1 0 1
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["thunkMiddleware"]
        5 SETLIST                          R1 R2 1 [1]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K1 ["Store"]
       10 GETTABLEKS                       R2 R2 K2 ["new"]
       12 GETUPVAL                         R3 1
       13 LOADNIL                          R4
       14 MOVE                             R5 R1
       15 CALL                             R2 3 1
       16 GETUPVAL                         R5 2
       17 GETUPVAL                         R6 3
       18 GETTABLEKS                       R6 R6 K3 ["SNAP_MODES"]
       20 GETTABLEKS                       R6 R6 K4 ["None"]
       22 CALL                             R5 1 -1
       23 NAMECALL                         R3 R2 K5 ["dispatch"]
       25 CALL                             R3 -1 0
       26 RETURN                           R2 1

PROTO_7:
        0 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R1 1 0
        2 DUPCLOSURE                       R2 K0 [PROTO_7]
        3 SETTABLEKS                       R2 R1 K1 ["Disconnect"]
        5 RETURN                           R1 1

PROTO_9:
        0 NEWTABLE                         R0 1 0
        2 DUPCLOSURE                       R1 K0 [PROTO_8]
        3 SETTABLEKS                       R1 R0 K1 ["Connect"]
        5 RETURN                           R0 1

PROTO_10:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["ScreenGui"]
        3 GETIMPORT                        R2 K5 [game]
        5 LOADK                            R4 K6 ["CoreGui"]
        6 NAMECALL                         R2 R2 K7 ["GetService"]
        8 CALL                             R2 2 -1
        9 CALL                             R0 -1 1
       10 LOADK                            R1 K8 ["PluginMockGui"]
       11 SETTABLEKS                       R1 R0 K9 ["Name"]
       13 GETIMPORT                        R1 K13 [Enum.ZIndexBehavior.Sibling]
       15 SETTABLEKS                       R1 R0 K11 ["ZIndexBehavior"]
       17 RETURN                           R0 1

PROTO_11:
        0 PREPVARARGS                      1
        1 RETURN                           R0 0

PROTO_12:
        0 RETURN                           R0 0

PROTO_13:
        0 NEWTABLE                         R0 1 0
        2 NEWTABLE                         R1 1 0
        4 DUPCLOSURE                       R2 K0 [PROTO_8]
        5 SETTABLEKS                       R2 R1 K1 ["Connect"]
        7 SETTABLEKS                       R1 R0 K2 ["Button1Down"]
        9 RETURN                           R0 1

PROTO_14:
        0 PREPVARARGS                      1
        1 GETIMPORT                        R1 K2 [Instance.new]
        3 LOADK                            R2 K3 ["ScreenGui"]
        4 GETIMPORT                        R3 K5 [game]
        6 LOADK                            R5 K6 ["CoreGui"]
        7 NAMECALL                         R3 R3 K7 ["GetService"]
        9 CALL                             R3 2 -1
       10 CALL                             R1 -1 1
       11 LOADK                            R2 K8 ["PluginMockGui"]
       12 SETTABLEKS                       R2 R1 K9 ["Name"]
       14 GETIMPORT                        R2 K13 [Enum.ZIndexBehavior.Sibling]
       16 SETTABLEKS                       R2 R1 K11 ["ZIndexBehavior"]
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K14 ["subWindows"]
       21 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       23 MOVE                             R4 R1
       24 GETIMPORT                        R2 K17 [table.insert]
       26 CALL                             R2 2 0
       27 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 CALL                             R0 0 1
        4 DUPTABLE                         R1 K2 [{"Triggered"}]
        5 SETTABLEKS                       R0 R1 K1 ["Triggered"]
        7 RETURN                           R1 1

PROTO_16:
        0 PREPVARARGS                      1
        1 GETIMPORT                        R1 K2 [Instance.new]
        3 LOADK                            R2 K3 ["ScreenGui"]
        4 GETIMPORT                        R3 K5 [game]
        6 LOADK                            R5 K6 ["CoreGui"]
        7 NAMECALL                         R3 R3 K7 ["GetService"]
        9 CALL                             R3 2 -1
       10 CALL                             R1 -1 1
       11 LOADK                            R2 K8 ["PluginMockGui"]
       12 SETTABLEKS                       R2 R1 K9 ["Name"]
       14 GETIMPORT                        R2 K13 [Enum.ZIndexBehavior.Sibling]
       16 SETTABLEKS                       R2 R1 K11 ["ZIndexBehavior"]
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K14 ["subWindows"]
       21 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       23 MOVE                             R4 R1
       24 GETIMPORT                        R2 K17 [table.insert]
       26 CALL                             R2 2 0
       27 RETURN                           R1 1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetUri"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_18:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R1
        2 NAMECALL                         R2 R2 K0 ["GetPluginComponent"]
        4 CALL                             R2 2 -1
        5 RETURN                           R2 -1

PROTO_19:
        0 DUPCLOSURE                       R1 K0 [PROTO_10]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K1 ["new"]
        4 LOADK                            R3 K2 ["AnimationClipEditor"]
        5 CALL                             R2 1 1
        6 DUPTABLE                         R3 K13 [{["Activate"], ["Name"] = "MockPlugin", ["Deactivate"], ["GetMouse"], ["CreateDockWidgetPluginGui"], ["CreatePluginAction"], ["CreateQWidgetPluginGui"], ["GetUri"], ["GetPluginComponent"]}]
        7 DUPCLOSURE                       R4 K14 [PROTO_11]
        8 SETTABLEKS                       R4 R3 K3 ["Activate"]
       10 DUPCLOSURE                       R4 K15 [PROTO_12]
       11 SETTABLEKS                       R4 R3 K6 ["Deactivate"]
       13 DUPCLOSURE                       R4 K16 [PROTO_13]
       14 SETTABLEKS                       R4 R3 K7 ["GetMouse"]
       16 NEWCLOSURE                       R4 P4
       17 CAPTURE                          VAL R0
       18 SETTABLEKS                       R4 R3 K8 ["CreateDockWidgetPluginGui"]
       20 DUPCLOSURE                       R4 K17 [PROTO_15]
       21 CAPTURE                          UPVAL U1
       22 SETTABLEKS                       R4 R3 K9 ["CreatePluginAction"]
       24 NEWCLOSURE                       R4 P6
       25 CAPTURE                          VAL R0
       26 SETTABLEKS                       R4 R3 K10 ["CreateQWidgetPluginGui"]
       28 NEWCLOSURE                       R4 P7
       29 CAPTURE                          VAL R2
       30 SETTABLEKS                       R4 R3 K11 ["GetUri"]
       32 NEWCLOSURE                       R4 P8
       33 CAPTURE                          VAL R2
       34 SETTABLEKS                       R4 R3 K12 ["GetPluginComponent"]
       36 RETURN                           R3 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["MAIN_TEST_SIZE"]
        3 GETIMPORT                        R2 K3 [Instance.new]
        5 LOADK                            R3 K4 ["ScreenGui"]
        6 GETIMPORT                        R4 K6 [game]
        8 LOADK                            R6 K7 ["CoreGui"]
        9 NAMECALL                         R4 R4 K8 ["GetService"]
       11 CALL                             R4 2 -1
       12 CALL                             R2 -1 1
       13 LOADK                            R3 K9 ["PluginMockGui"]
       14 SETTABLEKS                       R3 R2 K10 ["Name"]
       16 GETIMPORT                        R3 K14 [Enum.ZIndexBehavior.Sibling]
       18 SETTABLEKS                       R3 R2 K12 ["ZIndexBehavior"]
       20 GETIMPORT                        R3 K3 [Instance.new]
       22 LOADK                            R4 K15 ["Frame"]
       23 MOVE                             R5 R2
       24 CALL                             R3 2 1
       25 LOADK                            R4 K16 ["IntegrationTest"]
       26 SETTABLEKS                       R4 R3 K10 ["Name"]
       28 LOADN                            R4 1
       29 SETTABLEKS                       R4 R3 K17 ["BackgroundTransparency"]
       31 GETIMPORT                        R4 K20 [UDim2.fromOffset]
       33 GETTABLEKS                       R5 R1 K21 ["X"]
       35 GETTABLEKS                       R6 R1 K22 ["Y"]
       37 CALL                             R4 2 1
       38 SETTABLEKS                       R4 R3 K23 ["Size"]
       40 RETURN                           R3 1

PROTO_21:
        0 GETIMPORT                        R3 K3 [os.clock]
        2 CALL                             R3 0 1
        3 ADDK                             R2 R3 K0 [10]
        4 GETTABLEKS                       R4 R0 K4 ["subWindows"]
        6 GETTABLE                         R3 R4 R1
        7 JUMPIF                           R3 ; [+13]
        8 GETIMPORT                        R3 K7 [task.wait]
       10 CALL                             R3 0 0
       11 GETIMPORT                        R3 K3 [os.clock]
       13 CALL                             R3 0 1
       14 JUMPIFNOTLT                      R2 R3 ; [+5]
       16 GETIMPORT                        R3 K9 [error]
       18 LOADK                            R4 K10 ["Test did not spawn a sub-window."]
       19 CALL                             R3 1 0
       20 JUMPBACK                         ; [-17]
       21 GETTABLEKS                       R4 R0 K4 ["subWindows"]
       23 GETTABLE                         R3 R4 R1
       24 RETURN                           R3 1

PROTO_22:
        0 GETTABLEKS                       R1 R0 K0 ["store"]
        2 RETURN                           R1 1

PROTO_23:
        0 GETTABLEKS                       R1 R0 K0 ["container"]
        2 RETURN                           R1 1

PROTO_24:
        0 DUPTABLE                         R0 K3 [{"localization", "theme", "subWindows"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K4 ["mock"]
        4 CALL                             R1 0 1
        5 SETTABLEKS                       R1 R0 K0 ["localization"]
        7 GETUPVAL                         R1 1
        8 LOADB                            R2 1
        9 CALL                             R1 1 1
       10 SETTABLEKS                       R1 R0 K1 ["theme"]
       12 NEWTABLE                         R1 0 0
       14 SETTABLEKS                       R1 R0 K2 ["subWindows"]
       16 GETUPVAL                         R3 2
       17 FASTCALL2                        SETMETATABLE R0 R3 ; [+4]
       19 MOVE                             R2 R0
       20 GETIMPORT                        R1 K6 [setmetatable]
       22 CALL                             R1 2 0
       23 NAMECALL                         R1 R0 K7 ["createTestStore"]
       25 CALL                             R1 1 1
       26 SETTABLEKS                       R1 R0 K8 ["store"]
       28 NAMECALL                         R1 R0 K9 ["createMockPlugin"]
       30 CALL                             R1 1 1
       31 SETTABLEKS                       R1 R0 K10 ["mockPlugin"]
       33 NAMECALL                         R1 R0 K11 ["makeContainer"]
       35 CALL                             R1 1 1
       36 SETTABLEKS                       R1 R0 K12 ["container"]
       38 GETUPVAL                         R1 3
       39 GETTABLEKS                       R1 R1 K13 ["Analytics"]
       41 GETTABLEKS                       R1 R1 K4 ["mock"]
       43 CALL                             R1 0 1
       44 SETTABLEKS                       R1 R0 K14 ["analytics"]
       46 GETUPVAL                         R1 3
       47 GETTABLEKS                       R1 R1 K15 ["PluginActions"]
       49 GETTABLEKS                       R1 R1 K16 ["new"]
       51 GETTABLEKS                       R2 R0 K10 ["mockPlugin"]
       53 GETUPVAL                         R3 4
       54 GETTABLEKS                       R4 R0 K10 ["mockPlugin"]
       56 GETTABLEKS                       R5 R0 K0 ["localization"]
       58 CALL                             R3 2 -1
       59 CALL                             R1 -1 1
       60 SETTABLEKS                       R1 R0 K17 ["pluginActions"]
       62 GETUPVAL                         R1 5
       63 GETTABLEKS                       R1 R1 K16 ["new"]
       65 GETUPVAL                         R2 6
       66 GETTABLEKS                       R2 R2 K18 ["SIGNAL_KEYS"]
       68 CALL                             R1 1 1
       69 SETTABLEKS                       R1 R0 K19 ["signals"]
       71 GETUPVAL                         R1 7
       72 GETTABLEKS                       R1 R1 K16 ["new"]
       74 GETUPVAL                         R2 8
       75 GETTABLEKS                       R2 R2 K16 ["new"]
       77 LOADK                            R3 K20 ["CalloutService"]
       78 LOADB                            R4 1
       79 CALL                             R2 2 1
       80 NAMECALL                         R2 R2 K21 ["asService"]
       82 CALL                             R2 1 -1
       83 CALL                             R1 -1 1
       84 SETTABLEKS                       R1 R0 K22 ["calloutController"]
       86 RETURN                           R0 1

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createElement"]
        3 GETUPVAL                         R3 1
        4 DUPTABLE                         R4 K12 [{"theme", "localization", "store", "plugin", "focusGui", "pluginActions", "mouse", "analytics", "signals", "calloutController", "design"}]
        5 GETTABLEKS                       R5 R0 K1 ["theme"]
        7 SETTABLEKS                       R5 R4 K1 ["theme"]
        9 GETTABLEKS                       R5 R0 K2 ["localization"]
       11 SETTABLEKS                       R5 R4 K2 ["localization"]
       13 GETTABLEKS                       R5 R0 K3 ["store"]
       15 SETTABLEKS                       R5 R4 K3 ["store"]
       17 GETTABLEKS                       R5 R0 K13 ["mockPlugin"]
       19 SETTABLEKS                       R5 R4 K4 ["plugin"]
       21 GETTABLEKS                       R5 R0 K14 ["container"]
       23 GETTABLEKS                       R5 R5 K15 ["Parent"]
       25 SETTABLEKS                       R5 R4 K5 ["focusGui"]
       27 GETTABLEKS                       R5 R0 K6 ["pluginActions"]
       29 SETTABLEKS                       R5 R4 K6 ["pluginActions"]
       31 GETTABLEKS                       R5 R0 K13 ["mockPlugin"]
       33 NAMECALL                         R5 R5 K16 ["GetMouse"]
       35 CALL                             R5 1 1
       36 SETTABLEKS                       R5 R4 K7 ["mouse"]
       38 GETTABLEKS                       R5 R0 K8 ["analytics"]
       40 SETTABLEKS                       R5 R4 K8 ["analytics"]
       42 GETTABLEKS                       R5 R0 K9 ["signals"]
       44 SETTABLEKS                       R5 R4 K9 ["signals"]
       46 GETTABLEKS                       R5 R0 K10 ["calloutController"]
       48 SETTABLEKS                       R5 R4 K10 ["calloutController"]
       50 GETUPVAL                         R6 2
       51 JUMPIF                           R6 ; [+15]
       52 GETIMPORT                        R6 K19 [Instance.new]
       54 LOADK                            R7 K20 ["StyleSheet"]
       55 CALL                             R6 1 1
       56 LOADK                            R7 K21 ["AnimationClipEditorMockDesign"]
       57 SETTABLEKS                       R7 R6 K22 ["Name"]
       59 GETUPVAL                         R7 3
       60 GETTABLEKS                       R7 R7 K23 ["Design"]
       62 GETTABLEKS                       R7 R7 K24 ["mock"]
       64 MOVE                             R8 R6
       65 CALL                             R7 1 1
       66 SETUPVAL                         R7 2
       67 GETUPVAL                         R5 2
       68 SETTABLEKS                       R5 R4 K11 ["design"]
       70 DUPTABLE                         R5 K26 [{"AnimationClipEditor"}]
       71 GETUPVAL                         R6 0
       72 GETTABLEKS                       R6 R6 K0 ["createElement"]
       74 GETUPVAL                         R7 4
       75 CALL                             R6 1 1
       76 SETTABLEKS                       R6 R5 K25 ["AnimationClipEditor"]
       78 CALL                             R2 3 1
       79 LOADNIL                          R4
       80 NEWCLOSURE                       R6 P0
       81 CAPTURE                          REF R4
       82 FASTPCALL                        pcall 1 ; [+2]
       83 GETIMPORT                        R5 K28 [pcall]
       85 CALL                             R5 1 0
       86 MOVE                             R3 R4
       87 CLOSEUPVALS                      R4
       88 GETUPVAL                         R4 0
       89 GETTABLEKS                       R4 R4 K29 ["mount"]
       91 MOVE                             R5 R2
       92 GETTABLEKS                       R6 R0 K14 ["container"]
       94 CALL                             R4 2 1
       95 NEWCLOSURE                       R6 P1
       96 CAPTURE                          VAL R1
       97 CAPTURE                          VAL R0
       98 FASTPCALL                        pcall 1 ; [+2]
       99 GETIMPORT                        R5 K28 [pcall]
      101 CALL                             R5 1 2
      102 GETIMPORT                        R7 K32 [task.wait]
      104 CALL                             R7 0 0
      105 GETUPVAL                         R7 0
      106 GETTABLEKS                       R7 R7 K33 ["unmount"]
      108 MOVE                             R8 R4
      109 CALL                             R7 1 0
      110 JUMPIFNOTEQKNIL                  R3 ; [+2]
      112 RETURN                           R5 2
      113 NEWCLOSURE                       R8 P2
      114 CAPTURE                          VAL R3
      115 FASTPCALL                        pcall 1 ; [+2]
      116 GETIMPORT                        R7 K28 [pcall]
      118 CALL                             R7 1 0
      119 RETURN                           R5 2

PROTO_27:
        0 GETTABLEKS                       R1 R0 K0 ["container"]
        2 GETTABLEKS                       R1 R1 K1 ["Parent"]
        4 NAMECALL                         R1 R1 K2 ["Destroy"]
        6 CALL                             R1 1 0
        7 GETTABLEKS                       R1 R0 K3 ["theme"]
        9 NAMECALL                         R1 R1 K4 ["destroy"]
       11 CALL                             R1 1 0
       12 GETTABLEKS                       R1 R0 K5 ["store"]
       14 NAMECALL                         R1 R1 K6 ["destruct"]
       16 CALL                             R1 1 0
       17 GETTABLEKS                       R1 R0 K7 ["localization"]
       19 NAMECALL                         R1 R1 K4 ["destroy"]
       21 CALL                             R1 1 0
       22 GETTABLEKS                       R1 R0 K8 ["calloutController"]
       24 NAMECALL                         R1 R1 K4 ["destroy"]
       26 CALL                             R1 1 0
       27 GETIMPORT                        R1 K10 [ipairs]
       29 GETTABLEKS                       R2 R0 K11 ["subWindows"]
       31 CALL                             R1 1 3
       32 FORGPREP_INEXT                   R1
       33 NAMECALL                         R6 R5 K2 ["Destroy"]
       35 CALL                             R6 1 0
       36 FORGLOOP                         R1 2 [inext] ; [-4]
       38 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimationClipEditor"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Framework"]
       19 CALL                             R2 1 1
       20 GETTABLEKS                       R3 R2 K12 ["Util"]
       22 GETTABLEKS                       R3 R3 K13 ["Signal"]
       24 GETIMPORT                        R4 K9 [require]
       26 GETTABLEKS                       R5 R1 K14 ["Src"]
       28 GETTABLEKS                       R5 R5 K15 ["Context"]
       30 GETTABLEKS                       R5 R5 K16 ["Signals"]
       32 CALL                             R4 1 1
       33 GETTABLEKS                       R5 R2 K17 ["TestHelpers"]
       35 GETTABLEKS                       R5 R5 K18 ["ServiceWrapper"]
       37 GETTABLEKS                       R6 R2 K17 ["TestHelpers"]
       39 GETTABLEKS                       R6 R6 K19 ["Instances"]
       41 GETTABLEKS                       R6 R6 K20 ["MockPlugin"]
       43 GETTABLEKS                       R7 R2 K21 ["ContextServices"]
       45 GETIMPORT                        R8 K9 [require]
       47 GETTABLEKS                       R9 R1 K10 ["Packages"]
       49 GETTABLEKS                       R9 R9 K22 ["Roact"]
       51 CALL                             R8 1 1
       52 GETIMPORT                        R9 K9 [require]
       54 GETTABLEKS                       R10 R1 K10 ["Packages"]
       56 GETTABLEKS                       R10 R10 K23 ["Rodux"]
       58 CALL                             R9 1 1
       59 GETIMPORT                        R10 K9 [require]
       61 GETTABLEKS                       R11 R1 K14 ["Src"]
       63 GETTABLEKS                       R11 R11 K12 ["Util"]
       65 GETTABLEKS                       R11 R11 K24 ["Constants"]
       67 CALL                             R10 1 1
       68 GETIMPORT                        R11 K9 [require]
       70 GETTABLEKS                       R12 R1 K14 ["Src"]
       72 GETTABLEKS                       R12 R12 K12 ["Util"]
       74 GETTABLEKS                       R12 R12 K25 ["Theme"]
       76 CALL                             R11 1 1
       77 GETIMPORT                        R12 K9 [require]
       79 GETTABLEKS                       R13 R1 K14 ["Src"]
       81 GETTABLEKS                       R13 R13 K12 ["Util"]
       83 GETTABLEKS                       R13 R13 K26 ["MakePluginActions"]
       85 CALL                             R12 1 1
       86 GETTABLEKS                       R13 R7 K27 ["Localization"]
       88 GETIMPORT                        R14 K9 [require]
       90 GETTABLEKS                       R15 R1 K14 ["Src"]
       92 GETTABLEKS                       R15 R15 K28 ["Reducers"]
       94 GETTABLEKS                       R15 R15 K29 ["MainReducer"]
       96 CALL                             R14 1 1
       97 GETIMPORT                        R15 K9 [require]
       99 GETTABLEKS                       R16 R1 K14 ["Src"]
      101 GETTABLEKS                       R16 R16 K12 ["Util"]
      103 GETTABLEKS                       R16 R16 K30 ["CalloutController"]
      105 CALL                             R15 1 1
      106 GETIMPORT                        R16 K9 [require]
      108 GETTABLEKS                       R17 R1 K14 ["Src"]
      110 GETTABLEKS                       R17 R17 K31 ["Components"]
      112 GETTABLEKS                       R17 R17 K6 ["AnimationClipEditor"]
      114 CALL                             R16 1 1
      115 GETIMPORT                        R17 K9 [require]
      117 GETTABLEKS                       R18 R1 K14 ["Src"]
      119 GETTABLEKS                       R18 R18 K15 ["Context"]
      121 GETTABLEKS                       R18 R18 K32 ["MainProvider"]
      123 CALL                             R17 1 1
      124 GETIMPORT                        R18 K9 [require]
      126 GETTABLEKS                       R19 R1 K14 ["Src"]
      128 GETTABLEKS                       R19 R19 K33 ["Actions"]
      130 GETTABLEKS                       R19 R19 K34 ["SetSnapMode"]
      132 CALL                             R18 1 1
      133 NEWTABLE                         R19 16 0
      135 SETTABLEKS                       R19 R19 K35 ["__index"]
      137 LOADNIL                          R20
      138 NEWCLOSURE                       R21 P0
      139 CAPTURE                          REF R20
      140 CAPTURE                          VAL R7
      141 DUPCLOSURE                       R22 K36 [PROTO_2]
      142 DUPCLOSURE                       R23 K37 [PROTO_4]
      143 DUPCLOSURE                       R24 K38 [PROTO_5]
      144 CAPTURE                          VAL R0
      145 SETTABLEKS                       R24 R19 K39 ["nextTestId"]
      147 DUPCLOSURE                       R24 K40 [PROTO_6]
      148 CAPTURE                          VAL R9
      149 CAPTURE                          VAL R14
      150 CAPTURE                          VAL R18
      151 CAPTURE                          VAL R10
      152 SETTABLEKS                       R24 R19 K41 ["createTestStore"]
      154 DUPCLOSURE                       R24 K42 [PROTO_9]
      155 DUPCLOSURE                       R25 K43 [PROTO_19]
      156 CAPTURE                          VAL R6
      157 CAPTURE                          VAL R3
      158 SETTABLEKS                       R25 R19 K44 ["createMockPlugin"]
      160 DUPCLOSURE                       R25 K45 [PROTO_20]
      161 CAPTURE                          VAL R10
      162 SETTABLEKS                       R25 R19 K46 ["makeContainer"]
      164 DUPCLOSURE                       R25 K47 [PROTO_21]
      165 SETTABLEKS                       R25 R19 K48 ["getSubWindow"]
      167 DUPCLOSURE                       R25 K49 [PROTO_22]
      168 SETTABLEKS                       R25 R19 K50 ["getStore"]
      170 DUPCLOSURE                       R25 K51 [PROTO_23]
      171 SETTABLEKS                       R25 R19 K52 ["getContainer"]
      173 DUPCLOSURE                       R25 K53 [PROTO_24]
      174 CAPTURE                          VAL R13
      175 CAPTURE                          VAL R11
      176 CAPTURE                          VAL R19
      177 CAPTURE                          VAL R7
      178 CAPTURE                          VAL R12
      179 CAPTURE                          VAL R4
      180 CAPTURE                          VAL R10
      181 CAPTURE                          VAL R15
      182 CAPTURE                          VAL R5
      183 SETTABLEKS                       R25 R19 K54 ["new"]
      185 NEWCLOSURE                       R25 P12
      186 CAPTURE                          VAL R8
      187 CAPTURE                          VAL R17
      188 CAPTURE                          REF R20
      189 CAPTURE                          VAL R7
      190 CAPTURE                          VAL R16
      191 SETTABLEKS                       R25 R19 K55 ["run"]
      193 DUPCLOSURE                       R25 K56 [PROTO_27]
      194 SETTABLEKS                       R25 R19 K57 ["destroy"]
      196 CLOSEUPVALS                      R20
      197 RETURN                           R19 1
