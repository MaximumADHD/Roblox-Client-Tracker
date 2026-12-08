PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioWidgetsService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 SETUPVAL                         R0 0
        7 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R2 K3 [{"_plugin", "_localization", "_store"}]
        1 GETTABLEKS                       R3 R0 K4 ["plugin"]
        3 SETTABLEKS                       R3 R2 K0 ["_plugin"]
        5 GETTABLEKS                       R3 R0 K5 ["localization"]
        7 SETTABLEKS                       R3 R2 K1 ["_localization"]
        9 GETTABLEKS                       R3 R0 K6 ["store"]
       11 SETTABLEKS                       R3 R2 K2 ["_store"]
       13 GETUPVAL                         R3 0
       14 FASTCALL2                        SETMETATABLE R2 R3 ; [+3]
       16 GETIMPORT                        R1 K8 [setmetatable]
       18 CALL                             R1 2 1
       19 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 -1
        2 FASTCALL                         ASSERT ; [+2]
        3 GETIMPORT                        R2 K1 [assert]
        5 CALL                             R2 -1 0
        6 LOADN                            R2 0
        7 JUMPIFNOTLE                      R1 R2 ; [+3]
        9 LOADB                            R2 0
       10 RETURN                           R2 1
       11 GETTABLEKS                       R3 R0 K2 ["_plugin"]
       13 GETUPVAL                         R5 1
       14 GETTABLEKS                       R5 R5 K3 ["getDontShowAgainSettingKey"]
       16 MOVE                             R6 R1
       17 CALL                             R5 1 -1
       18 NAMECALL                         R3 R3 K4 ["GetSetting"]
       20 CALL                             R3 -1 1
       21 JUMPIFEQKB                       R3 TRUE ; [+2]
       23 LOADB                            R2 0 +1
       24 LOADB                            R2 1
       25 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R4 0
        1 CALL                             R4 0 -1
        2 FASTCALL                         ASSERT ; [+2]
        3 GETIMPORT                        R3 K1 [assert]
        5 CALL                             R3 -1 0
        6 LOADN                            R3 0
        7 JUMPIFNOTLE                      R1 R3 ; [+2]
        9 RETURN                           R0 0
       10 GETTABLEKS                       R3 R0 K2 ["_plugin"]
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K3 ["getDontShowAgainSettingKey"]
       15 MOVE                             R6 R1
       16 CALL                             R5 1 1
       17 MOVE                             R6 R2
       18 NAMECALL                         R3 R3 K4 ["SetSetting"]
       20 CALL                             R3 3 0
       21 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 -1
        2 FASTCALL                         ASSERT ; [+2]
        3 GETIMPORT                        R2 K1 [assert]
        5 CALL                             R2 -1 0
        6 LOADN                            R2 0
        7 JUMPIFNOTLE                      R1 R2 ; [+3]
        9 LOADNIL                          R2
       10 RETURN                           R2 1
       11 GETTABLEKS                       R2 R0 K2 ["_plugin"]
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R4 R4 K3 ["getLastAutoOpenedAtSettingKey"]
       16 MOVE                             R5 R1
       17 CALL                             R4 1 -1
       18 NAMECALL                         R2 R2 K4 ["GetSetting"]
       20 CALL                             R2 -1 1
       21 FASTCALL1                        TYPE R2 ; [+3]
       22 MOVE                             R5 R2
       23 GETIMPORT                        R4 K6 [type]
       25 CALL                             R4 1 1
       26 JUMPIFNOTEQKS                    R4 K7 ["number"] ; [+3]
       28 MOVE                             R3 R2
       29 RETURN                           R3 1
       30 LOADNIL                          R3
       31 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R4 0
        1 CALL                             R4 0 -1
        2 FASTCALL                         ASSERT ; [+2]
        3 GETIMPORT                        R3 K1 [assert]
        5 CALL                             R3 -1 0
        6 LOADN                            R3 0
        7 JUMPIFNOTLE                      R1 R3 ; [+2]
        9 RETURN                           R0 0
       10 GETTABLEKS                       R3 R0 K2 ["_plugin"]
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K3 ["getLastAutoOpenedAtSettingKey"]
       15 MOVE                             R6 R1
       16 CALL                             R5 1 1
       17 MOVE                             R6 R2
       18 NAMECALL                         R3 R3 K4 ["SetSetting"]
       20 CALL                             R3 3 0
       21 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+6]
        3 GETTABLEKS                       R3 R1 K0 ["universeId"]
        5 JUMPIFNOT                        R3 ; [+3]
        6 GETTABLEKS                       R2 R1 K0 ["universeId"]
        8 JUMP                             ; [+4]
        9 GETIMPORT                        R2 K2 [game]
       11 GETTABLEKS                       R2 R2 K3 ["GameId"]
       13 JUMPIFNOTEQKN                    R2 K4 [0] ; [+3]
       15 LOADB                            R3 0
       16 RETURN                           R3 1
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K5 ["log"]
       20 CALL                             R3 0 0
       21 NAMECALL                         R3 R0 K6 ["_createWidget"]
       23 CALL                             R3 1 0
       24 GETTABLEKS                       R3 R0 K7 ["_widget"]
       26 GETTABLEKS                       R3 R3 K8 ["Enabled"]
       28 JUMPIF                           R3 ; [+3]
       29 NAMECALL                         R3 R0 K9 ["_resetWindow"]
       31 CALL                             R3 1 0
       32 GETUPVAL                         R3 2
       33 CALL                             R3 0 1
       34 JUMPIFNOT                        R3 ; [+18]
       35 MOVE                             R5 R2
       36 DUPTABLE                         R6 K13 [{"entryPoint", "showDontShowAgain", "dontShowAgainVariant"}]
       37 GETTABLEKS                       R7 R1 K10 ["entryPoint"]
       39 SETTABLEKS                       R7 R6 K10 ["entryPoint"]
       41 GETTABLEKS                       R7 R1 K11 ["showDontShowAgain"]
       43 SETTABLEKS                       R7 R6 K11 ["showDontShowAgain"]
       45 GETTABLEKS                       R7 R1 K12 ["dontShowAgainVariant"]
       47 SETTABLEKS                       R7 R6 K12 ["dontShowAgainVariant"]
       49 NAMECALL                         R3 R0 K14 ["_mount"]
       51 CALL                             R3 3 0
       52 JUMP                             ; [+5]
       53 MOVE                             R5 R2
       54 LOADNIL                          R6
       55 NAMECALL                         R3 R0 K14 ["_mount"]
       57 CALL                             R3 3 0
       58 GETUPVAL                         R4 0
       59 CALL                             R4 0 1
       60 JUMPIFNOT                        R4 ; [+3]
       61 GETTABLEKS                       R3 R1 K15 ["onClose"]
       63 JUMP                             ; [+1]
       64 LOADNIL                          R3
       65 SETTABLEKS                       R3 R0 K16 ["_onClose"]
       67 GETTABLEKS                       R3 R0 K7 ["_widget"]
       69 LOADB                            R4 1
       70 SETTABLEKS                       R4 R3 K8 ["Enabled"]
       72 LOADB                            R3 1
       73 RETURN                           R3 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["_unmount"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+2]
        6 GETUPVAL                         R0 1
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["_widget"]
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 GETTABLEKS                       R1 R0 K0 ["_widget"]
        6 LOADB                            R2 0
        7 SETTABLEKS                       R2 R1 K1 ["Enabled"]
        9 GETUPVAL                         R2 0
       10 CALL                             R2 0 1
       11 JUMPIFNOT                        R2 ; [+3]
       12 GETTABLEKS                       R1 R0 K2 ["_onClose"]
       14 JUMP                             ; [+1]
       15 LOADNIL                          R1
       16 LOADNIL                          R2
       17 SETTABLEKS                       R2 R0 K2 ["_onClose"]
       19 GETIMPORT                        R2 K5 [task.defer]
       21 NEWCLOSURE                       R3 P0
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R1
       24 CALL                             R2 1 0
       25 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_plugin"]
        3 LOADK                            R2 K1 ["Actions"]
        4 NAMECALL                         R0 R0 K2 ["GetPluginComponent"]
        6 CALL                             R0 2 1
        7 GETUPVAL                         R3 1
        8 NAMECALL                         R1 R0 K3 ["ActivateAsync"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_10:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K1 [pcall]
        6 CALL                             R0 1 2
        7 JUMPIF                           R0 ; [+8]
        8 GETIMPORT                        R2 K3 [warn]
       10 LOADK                            R3 K4 ["Failed to activate Studio action: %*"]
       11 MOVE                             R5 R1
       12 NAMECALL                         R3 R3 K5 ["format"]
       14 CALL                             R3 2 1
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_11:
        0 NAMECALL                         R2 R0 K0 ["close"]
        2 CALL                             R2 1 0
        3 GETIMPORT                        R2 K3 [task.spawn]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R0
        7 CAPTURE                          VAL R1
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["_widget"]
        4 NAMECALL                         R0 R0 K1 ["GetWidgetFromPluginGui"]
        6 CALL                             R0 2 1
        7 GETUPVAL                         R2 2
        8 GETUPVAL                         R3 3
        9 NAMECALL                         R0 R0 K2 ["SetFixedSize"]
       11 CALL                             R0 3 0
       12 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R3 R0 K0 ["_widget"]
        2 JUMPIFNOT                        R3 ; [+2]
        3 GETUPVAL                         R3 0
        4 JUMPIF                           R3 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["getMinContentSize"]
        9 CALL                             R3 0 1
       10 GETTABLEKS                       R6 R3 K2 ["X"]
       12 FASTCALL2                        MATH_MAX R1 R6 ; [+4]
       14 MOVE                             R5 R1
       15 GETIMPORT                        R4 K5 [math.max]
       17 CALL                             R4 2 1
       18 GETTABLEKS                       R7 R3 K6 ["Y"]
       20 FASTCALL2                        MATH_MAX R2 R7 ; [+4]
       22 MOVE                             R6 R2
       23 GETIMPORT                        R5 K5 [math.max]
       25 CALL                             R5 2 1
       26 NEWCLOSURE                       R7 P0
       27 CAPTURE                          UPVAL U0
       28 CAPTURE                          VAL R0
       29 CAPTURE                          VAL R4
       30 CAPTURE                          VAL R5
       31 FASTPCALL                        pcall 1 ; [+2]
       32 GETIMPORT                        R6 K8 [pcall]
       34 CALL                             R6 1 2
       35 JUMPIF                           R6 ; [+8]
       36 GETIMPORT                        R8 K10 [warn]
       38 LOADK                            R9 K11 ["Failed to resize the Publish Status widget: %*"]
       39 MOVE                             R11 R7
       40 NAMECALL                         R9 R9 K12 ["format"]
       42 CALL                             R9 2 1
       43 CALL                             R8 1 0
       44 RETURN                           R0 0

PROTO_14:
        0 LOADNIL                          R1
        1 SETTABLEKS                       R1 R0 K0 ["_onClose"]
        3 NAMECALL                         R1 R0 K1 ["_unmount"]
        5 CALL                             R1 1 0
        6 GETTABLEKS                       R1 R0 K2 ["_widget"]
        8 JUMPIFNOT                        R1 ; [+14]
        9 GETTABLEKS                       R1 R0 K2 ["_widget"]
       11 LOADNIL                          R3
       12 NAMECALL                         R1 R1 K3 ["BindToClose"]
       14 CALL                             R1 2 0
       15 GETTABLEKS                       R1 R0 K2 ["_widget"]
       17 NAMECALL                         R1 R1 K4 ["Destroy"]
       19 CALL                             R1 1 0
       20 LOADNIL                          R1
       21 SETTABLEKS                       R1 R0 K2 ["_widget"]
       23 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["close"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["_widget"]
        2 JUMPIFNOT                        R1 ; [+1]
        3 RETURN                           R0 0
        4 GETTABLEKS                       R1 R0 K1 ["_plugin"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K2 ["WidgetId"]
        9 DUPTABLE                         R4 K10 [{["Size"], ["Resizable"] = False, ["Modal"] = True, ["InitialEnabled"] = False, ["KeepCenterOnResize"] = True}]
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K11 ["getDefaultContentSize"]
       13 CALL                             R5 0 1
       14 SETTABLEKS                       R5 R4 K3 ["Size"]
       16 NAMECALL                         R1 R1 K12 ["CreateQWidgetPluginGui"]
       18 CALL                             R1 3 1
       19 SETTABLEKS                       R1 R0 K0 ["_widget"]
       21 GETTABLEKS                       R1 R0 K0 ["_widget"]
       23 GETUPVAL                         R2 0
       24 GETTABLEKS                       R2 R2 K2 ["WidgetId"]
       26 SETTABLEKS                       R2 R1 K13 ["Name"]
       28 GETTABLEKS                       R1 R0 K0 ["_widget"]
       30 GETIMPORT                        R2 K17 [Enum.ZIndexBehavior.Sibling]
       32 SETTABLEKS                       R2 R1 K15 ["ZIndexBehavior"]
       34 GETTABLEKS                       R1 R0 K0 ["_widget"]
       36 NEWCLOSURE                       R3 P0
       37 CAPTURE                          VAL R0
       38 NAMECALL                         R1 R1 K18 ["BindToClose"]
       40 CALL                             R1 2 0
       41 GETUPVAL                         R1 1
       42 GETTABLEKS                       R1 R1 K19 ["new"]
       44 DUPTABLE                         R2 K22 [{"namespace", "plugin"}]
       45 GETUPVAL                         R3 0
       46 GETTABLEKS                       R3 R3 K23 ["MessageBusNamespace"]
       48 SETTABLEKS                       R3 R2 K20 ["namespace"]
       50 GETTABLEKS                       R3 R0 K1 ["_plugin"]
       52 SETTABLEKS                       R3 R2 K21 ["plugin"]
       54 CALL                             R1 1 1
       55 SETTABLEKS                       R1 R0 K24 ["_webViewManagerContext"]
       57 RETURN                           R0 0

PROTO_17:
        0 GETTABLEKS                       R1 R0 K0 ["_widget"]
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 GETTABLEKS                       R1 R0 K0 ["_widget"]
        6 LOADK                            R2 K1 [""]
        7 SETTABLEKS                       R2 R1 K2 ["Title"]
        9 GETTABLEKS                       R1 R0 K0 ["_widget"]
       11 GETTABLEKS                       R2 R0 K3 ["_localization"]
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K4 ["LocalizationNamespace"]
       16 LOADK                            R5 K2 ["Title"]
       17 NAMECALL                         R2 R2 K5 ["getText"]
       19 CALL                             R2 3 1
       20 SETTABLEKS                       R2 R1 K2 ["Title"]
       22 GETUPVAL                         R1 0
       23 GETTABLEKS                       R1 R1 K6 ["getDefaultContentSize"]
       25 CALL                             R1 0 1
       26 GETTABLEKS                       R4 R1 K7 ["X"]
       28 GETTABLEKS                       R5 R1 K8 ["Y"]
       30 NAMECALL                         R2 R0 K9 ["setContentSize"]
       32 CALL                             R2 3 0
       33 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["close"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["setContentSize"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["setDoNotShowAgain"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["activateStudioAction"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_22:
        0 GETTABLEKS                       R3 R0 K0 ["_handle"]
        2 JUMPIFNOT                        R3 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["createElement"]
        7 GETUPVAL                         R4 1
        8 DUPTABLE                         R5 K8 [{"focusGui", "localization", "mouse", "plugin", "store", "theme"}]
        9 GETTABLEKS                       R6 R0 K9 ["_widget"]
       11 SETTABLEKS                       R6 R5 K2 ["focusGui"]
       13 GETTABLEKS                       R6 R0 K10 ["_localization"]
       15 SETTABLEKS                       R6 R5 K3 ["localization"]
       17 GETTABLEKS                       R6 R0 K11 ["_plugin"]
       19 NAMECALL                         R6 R6 K12 ["getMouse"]
       21 CALL                             R6 1 1
       22 SETTABLEKS                       R6 R5 K4 ["mouse"]
       24 GETTABLEKS                       R6 R0 K11 ["_plugin"]
       26 SETTABLEKS                       R6 R5 K5 ["plugin"]
       28 GETTABLEKS                       R6 R0 K13 ["_store"]
       30 SETTABLEKS                       R6 R5 K6 ["store"]
       32 GETUPVAL                         R6 2
       33 CALL                             R6 0 1
       34 SETTABLEKS                       R6 R5 K7 ["theme"]
       36 NEWTABLE                         R6 0 1
       38 GETUPVAL                         R7 0
       39 GETTABLEKS                       R7 R7 K1 ["createElement"]
       41 GETUPVAL                         R8 3
       42 DUPTABLE                         R9 K23 [{"Plugin", "WebViewManagerContext", "UniverseId", "EntryPoint", "DontShowAgainVariant", "OnCloseRequested", "OnContentSizeRequested", "OnDoNotShowPublishingModalAgainChanged", "OnStudioActionRequested"}]
       43 GETTABLEKS                       R10 R0 K11 ["_plugin"]
       45 SETTABLEKS                       R10 R9 K14 ["Plugin"]
       47 GETTABLEKS                       R10 R0 K24 ["_webViewManagerContext"]
       49 SETTABLEKS                       R10 R9 K15 ["WebViewManagerContext"]
       51 GETUPVAL                         R11 4
       52 CALL                             R11 0 1
       53 JUMPIFNOT                        R11 ; [+2]
       54 MOVE                             R10 R1
       55 JUMP                             ; [+1]
       56 LOADNIL                          R10
       57 SETTABLEKS                       R10 R9 K16 ["UniverseId"]
       59 GETUPVAL                         R11 5
       60 CALL                             R11 0 1
       61 JUMPIFNOT                        R11 ; [+3]
       62 GETTABLEKS                       R10 R2 K25 ["entryPoint"]
       64 JUMP                             ; [+1]
       65 LOADNIL                          R10
       66 SETTABLEKS                       R10 R9 K17 ["EntryPoint"]
       68 GETUPVAL                         R11 5
       69 CALL                             R11 0 1
       70 JUMPIFNOT                        R11 ; [+3]
       71 GETTABLEKS                       R10 R2 K26 ["dontShowAgainVariant"]
       73 JUMP                             ; [+1]
       74 LOADNIL                          R10
       75 SETTABLEKS                       R10 R9 K18 ["DontShowAgainVariant"]
       77 NEWCLOSURE                       R10 P0
       78 CAPTURE                          VAL R0
       79 SETTABLEKS                       R10 R9 K19 ["OnCloseRequested"]
       81 NEWCLOSURE                       R10 P1
       82 CAPTURE                          VAL R0
       83 SETTABLEKS                       R10 R9 K20 ["OnContentSizeRequested"]
       85 GETUPVAL                         R11 5
       86 CALL                             R11 0 1
       87 JUMPIFNOT                        R11 ; [+6]
       88 GETTABLEKS                       R11 R2 K27 ["showDontShowAgain"]
       90 JUMPIFNOT                        R11 ; [+3]
       91 NEWCLOSURE                       R10 P2
       92 CAPTURE                          VAL R0
       93 JUMP                             ; [+1]
       94 LOADNIL                          R10
       95 SETTABLEKS                       R10 R9 K21 ["OnDoNotShowPublishingModalAgainChanged"]
       97 NEWCLOSURE                       R10 P3
       98 CAPTURE                          VAL R0
       99 SETTABLEKS                       R10 R9 K22 ["OnStudioActionRequested"]
      101 CALL                             R7 2 -1
      102 SETLIST                          R6 R7 -1 [1]
      104 CALL                             R3 3 1
      105 GETUPVAL                         R4 0
      106 GETTABLEKS                       R4 R4 K28 ["mount"]
      108 MOVE                             R5 R3
      109 GETTABLEKS                       R6 R0 K9 ["_widget"]
      111 GETUPVAL                         R7 6
      112 GETTABLEKS                       R7 R7 K29 ["WidgetId"]
      114 CALL                             R4 3 1
      115 SETTABLEKS                       R4 R0 K0 ["_handle"]
      117 RETURN                           R0 0

PROTO_23:
        0 GETTABLEKS                       R1 R0 K0 ["_handle"]
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K1 ["unmount"]
        7 GETTABLEKS                       R2 R0 K0 ["_handle"]
        9 CALL                             R1 1 0
       10 LOADNIL                          R1
       11 SETTABLEKS                       R1 R0 K0 ["_handle"]
       13 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 LOADNIL                          R1
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          REF R1
       12 FASTPCALL                        pcall 1 ; [+2]
       13 GETIMPORT                        R2 K4 [pcall]
       15 CALL                             R2 1 0
       16 GETIMPORT                        R2 K6 [require]
       18 GETTABLEKS                       R3 R0 K7 ["Packages"]
       20 GETTABLEKS                       R3 R3 K8 ["Roact"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K6 [require]
       25 GETTABLEKS                       R4 R0 K7 ["Packages"]
       27 GETTABLEKS                       R4 R4 K9 ["Framework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K10 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K11 ["ContextItem"]
       34 GETIMPORT                        R6 K6 [require]
       36 GETTABLEKS                       R7 R0 K7 ["Packages"]
       38 GETTABLEKS                       R7 R7 K12 ["WebView"]
       40 CALL                             R6 1 1
       41 GETTABLEKS                       R6 R6 K13 ["WebViewManagerContext"]
       43 GETIMPORT                        R7 K6 [require]
       45 GETTABLEKS                       R8 R0 K14 ["Src"]
       47 GETTABLEKS                       R8 R8 K15 ["Flags"]
       49 GETTABLEKS                       R8 R8 K16 ["getEngineFeatureStudioUnifiedPublishAction"]
       51 CALL                             R7 1 1
       52 GETIMPORT                        R8 K6 [require]
       54 GETTABLEKS                       R9 R0 K14 ["Src"]
       56 GETTABLEKS                       R9 R9 K15 ["Flags"]
       58 GETTABLEKS                       R9 R9 K17 ["getFFlagSTUDIOPLAT45880PublishStatusDontShowAgain"]
       60 CALL                             R8 1 1
       61 GETIMPORT                        R9 K6 [require]
       63 GETTABLEKS                       R10 R0 K14 ["Src"]
       65 GETTABLEKS                       R10 R10 K18 ["Resources"]
       67 GETTABLEKS                       R10 R10 K19 ["MakeTheme"]
       69 CALL                             R9 1 1
       70 GETIMPORT                        R10 K6 [require]
       72 GETTABLEKS                       R11 R0 K14 ["Src"]
       74 GETTABLEKS                       R11 R11 K20 ["Util"]
       76 GETTABLEKS                       R11 R11 K21 ["PublishExposure"]
       78 CALL                             R10 1 1
       79 GETIMPORT                        R11 K6 [require]
       81 GETTABLEKS                       R12 R0 K14 ["Src"]
       83 GETTABLEKS                       R12 R12 K20 ["Util"]
       85 GETTABLEKS                       R12 R12 K22 ["PublishStatusInfo"]
       87 CALL                             R11 1 1
       88 GETIMPORT                        R12 K6 [require]
       90 GETTABLEKS                       R13 R0 K14 ["Src"]
       92 GETTABLEKS                       R13 R13 K23 ["Components"]
       94 GETTABLEKS                       R13 R13 K24 ["PublishStatusWebView"]
       96 CALL                             R12 1 1
       97 GETIMPORT                        R13 K6 [require]
       99 GETTABLEKS                       R14 R0 K14 ["Src"]
      101 GETTABLEKS                       R14 R14 K23 ["Components"]
      103 GETTABLEKS                       R14 R14 K25 ["ServiceWrapper"]
      105 CALL                             R13 1 1
      106 LOADK                            R16 K26 ["PublishStatusPanel"]
      107 NAMECALL                         R14 R5 K27 ["extend"]
      109 CALL                             R14 2 1
      110 DUPCLOSURE                       R15 K28 [PROTO_1]
      111 CAPTURE                          VAL R14
      112 SETTABLEKS                       R15 R14 K29 ["new"]
      114 DUPCLOSURE                       R15 K30 [PROTO_2]
      115 CAPTURE                          VAL R8
      116 CAPTURE                          VAL R11
      117 SETTABLEKS                       R15 R14 K31 ["getDoNotShowAgain"]
      119 DUPCLOSURE                       R15 K32 [PROTO_3]
      120 CAPTURE                          VAL R8
      121 CAPTURE                          VAL R11
      122 SETTABLEKS                       R15 R14 K33 ["setDoNotShowAgain"]
      124 DUPCLOSURE                       R15 K34 [PROTO_4]
      125 CAPTURE                          VAL R8
      126 CAPTURE                          VAL R11
      127 SETTABLEKS                       R15 R14 K35 ["getLastAutoOpenedAt"]
      129 DUPCLOSURE                       R15 K36 [PROTO_5]
      130 CAPTURE                          VAL R8
      131 CAPTURE                          VAL R11
      132 SETTABLEKS                       R15 R14 K37 ["setLastAutoOpenedAt"]
      134 DUPCLOSURE                       R15 K38 [PROTO_6]
      135 CAPTURE                          VAL R7
      136 CAPTURE                          VAL R10
      137 CAPTURE                          VAL R8
      138 SETTABLEKS                       R15 R14 K39 ["open"]
      140 DUPCLOSURE                       R15 K40 [PROTO_8]
      141 CAPTURE                          VAL R7
      142 SETTABLEKS                       R15 R14 K41 ["close"]
      144 DUPCLOSURE                       R15 K42 [PROTO_11]
      145 SETTABLEKS                       R15 R14 K43 ["activateStudioAction"]
      147 NEWCLOSURE                       R15 P9
      148 CAPTURE                          REF R1
      149 CAPTURE                          VAL R11
      150 SETTABLEKS                       R15 R14 K44 ["setContentSize"]
      152 DUPCLOSURE                       R15 K45 [PROTO_14]
      153 SETTABLEKS                       R15 R14 K46 ["destroy"]
      155 DUPCLOSURE                       R15 K47 [PROTO_16]
      156 CAPTURE                          VAL R11
      157 CAPTURE                          VAL R6
      158 SETTABLEKS                       R15 R14 K48 ["_createWidget"]
      160 DUPCLOSURE                       R15 K49 [PROTO_17]
      161 CAPTURE                          VAL R11
      162 SETTABLEKS                       R15 R14 K50 ["_resetWindow"]
      164 DUPCLOSURE                       R15 K51 [PROTO_22]
      165 CAPTURE                          VAL R2
      166 CAPTURE                          VAL R13
      167 CAPTURE                          VAL R9
      168 CAPTURE                          VAL R12
      169 CAPTURE                          VAL R7
      170 CAPTURE                          VAL R8
      171 CAPTURE                          VAL R11
      172 SETTABLEKS                       R15 R14 K52 ["_mount"]
      174 DUPCLOSURE                       R15 K53 [PROTO_23]
      175 CAPTURE                          VAL R2
      176 SETTABLEKS                       R15 R14 K54 ["_unmount"]
      178 CLOSEUPVALS                      R1
      179 RETURN                           R14 1
