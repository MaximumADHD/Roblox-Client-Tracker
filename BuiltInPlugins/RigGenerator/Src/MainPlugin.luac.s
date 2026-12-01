PROTO_0:
        0 DUPTABLE                         R1 K1 [{"enabled"}]
        1 GETTABLEKS                       R3 R0 K0 ["enabled"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["enabled"]
        6 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["enabled"]
        5 JUMPIFNOT                        R0 ; [+15]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K2 ["analytics"]
        9 LOADK                            R2 K3 ["menuClose"]
       10 NAMECALL                         R0 R0 K4 ["report"]
       12 CALL                             R0 2 0
       13 GETUPVAL                         R0 0
       14 GETTABLEKS                       R0 R0 K2 ["analytics"]
       16 LOADK                            R2 K5 ["menuCloseManual"]
       17 NAMECALL                         R0 R0 K4 ["report"]
       19 CALL                             R0 2 0
       20 JUMP                             ; [+7]
       21 GETUPVAL                         R0 0
       22 GETTABLEKS                       R0 R0 K2 ["analytics"]
       24 LOADK                            R2 K6 ["menuOpen"]
       25 NAMECALL                         R0 R0 K4 ["report"]
       27 CALL                             R0 2 0
       28 GETUPVAL                         R0 0
       29 DUPCLOSURE                       R2 K7 [PROTO_0]
       30 NAMECALL                         R0 R0 K8 ["setState"]
       32 CALL                             R0 2 0
       33 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["analytics"]
        3 LOADK                            R2 K1 ["menuClose"]
        4 NAMECALL                         R0 R0 K2 ["report"]
        6 CALL                             R0 2 0
        7 GETUPVAL                         R0 0
        8 DUPTABLE                         R2 K5 [{["enabled"] = False}]
        9 NAMECALL                         R0 R0 K6 ["setState"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"enabled"}]
        2 GETTABLEKS                       R4 R0 K2 ["Enabled"]
        4 SETTABLEKS                       R4 R3 K0 ["enabled"]
        6 NAMECALL                         R1 R1 K3 ["setState"]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R4 K2 [{[1] = False}]
        1 NAMECALL                         R2 R0 K3 ["setState"]
        3 CALL                             R2 2 0
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R0
        6 SETTABLEKS                       R2 R0 K4 ["toggleEnabled"]
        8 NEWCLOSURE                       R2 P1
        9 CAPTURE                          VAL R0
       10 SETTABLEKS                       R2 R0 K5 ["onClose"]
       12 NEWCLOSURE                       R2 P2
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R2 R0 K6 ["onWidgetEnabledChanged"]
       16 GETUPVAL                         R2 0
       17 GETTABLEKS                       R2 R2 K7 ["Localization"]
       19 GETTABLEKS                       R2 R2 K8 ["new"]
       21 DUPTABLE                         R3 K13 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "RigGenerator"}]
       22 GETUPVAL                         R4 1
       23 SETTABLEKS                       R4 R3 K9 ["stringResourceTable"]
       25 GETUPVAL                         R4 2
       26 SETTABLEKS                       R4 R3 K10 ["translationResourceTable"]
       28 CALL                             R2 1 1
       29 SETTABLEKS                       R2 R0 K14 ["localization"]
       31 GETUPVAL                         R2 0
       32 GETTABLEKS                       R2 R2 K15 ["Analytics"]
       34 GETTABLEKS                       R2 R2 K8 ["new"]
       36 GETUPVAL                         R3 3
       37 CALL                             R2 1 1
       38 SETTABLEKS                       R2 R0 K16 ["analytics"]
       40 MOVE                             R4 R1
       41 NAMECALL                         R2 R0 K17 ["initToolbarAndButton"]
       43 CALL                             R2 2 0
       44 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R2 R1 K0 ["PluginLoaderContext"]
        2 GETTABLEKS                       R2 R2 K1 ["toolbar"]
        4 SETTABLEKS                       R2 R0 K1 ["toolbar"]
        6 GETTABLEKS                       R2 R1 K0 ["PluginLoaderContext"]
        8 GETTABLEKS                       R2 R2 K2 ["mainButton"]
       10 SETTABLEKS                       R2 R0 K2 ["mainButton"]
       12 GETTABLEKS                       R2 R0 K2 ["mainButton"]
       14 GETTABLEKS                       R4 R0 K3 ["state"]
       16 GETTABLEKS                       R4 R4 K4 ["enabled"]
       18 NAMECALL                         R2 R2 K5 ["SetActive"]
       20 CALL                             R2 2 0
       21 GETTABLEKS                       R2 R1 K0 ["PluginLoaderContext"]
       23 GETTABLEKS                       R2 R2 K6 ["mainButtonClickedSignal"]
       25 GETTABLEKS                       R4 R0 K7 ["toggleEnabled"]
       27 NAMECALL                         R2 R2 K8 ["Connect"]
       29 CALL                             R2 2 0
       30 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["onClose"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Plugin"]
        6 GETTABLEKS                       R4 R2 K3 ["enabled"]
        8 GETUPVAL                         R5 0
        9 GETTABLEKS                       R5 R5 K4 ["provide"]
       11 NEWTABLE                         R6 0 5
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
       26 CALL                             R9 0 1
       27 GETTABLEKS                       R10 R0 K7 ["localization"]
       29 GETTABLEKS                       R11 R0 K8 ["analytics"]
       31 SETLIST                          R6 R7 5 [1]
       33 DUPTABLE                         R7 K10 [{"MainWidget"}]
       34 GETUPVAL                         R8 4
       35 GETTABLEKS                       R8 R8 K11 ["createPortal"]
       37 DUPTABLE                         R9 K13 [{"RigGenerator"}]
       38 GETUPVAL                         R10 5
       39 GETTABLEKS                       R10 R10 K14 ["createElement"]
       41 LOADK                            R11 K15 ["ScreenGui"]
       42 NEWTABLE                         R12 4 0
       44 SETTABLEKS                       R4 R12 K16 ["Enabled"]
       46 GETIMPORT                        R13 K20 [Enum.ZIndexBehavior.Sibling]
       48 SETTABLEKS                       R13 R12 K18 ["ZIndexBehavior"]
       50 GETUPVAL                         R13 4
       51 GETTABLEKS                       R13 R13 K21 ["Change"]
       53 GETTABLEKS                       R13 R13 K16 ["Enabled"]
       55 GETTABLEKS                       R14 R0 K22 ["onWidgetEnabledChanged"]
       57 SETTABLE                         R14 R12 R13
       58 DUPTABLE                         R13 K24 [{"RigSelector"}]
       59 GETUPVAL                         R14 5
       60 GETTABLEKS                       R14 R14 K14 ["createElement"]
       62 GETUPVAL                         R15 6
       63 DUPTABLE                         R16 K26 [{"MenuCompleted"}]
       64 NEWCLOSURE                       R17 P0
       65 CAPTURE                          VAL R0
       66 SETTABLEKS                       R17 R16 K25 ["MenuCompleted"]
       68 CALL                             R14 2 1
       69 SETTABLEKS                       R14 R13 K23 ["RigSelector"]
       71 CALL                             R10 3 1
       72 SETTABLEKS                       R10 R9 K12 ["RigGenerator"]
       74 GETUPVAL                         R10 7
       75 CALL                             R8 2 1
       76 SETTABLEKS                       R8 R7 K9 ["MainWidget"]
       78 CALL                             R5 2 -1
       79 RETURN                           R5 -1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["mainButton"]
        2 GETTABLEKS                       R3 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R3 K2 ["enabled"]
        6 NAMECALL                         R1 R1 K3 ["SetActive"]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Packages"]
       11 GETTABLEKS                       R2 R2 K6 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K5 ["Packages"]
       18 GETTABLEKS                       R3 R3 K7 ["ReactRoblox"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K4 [require]
       23 GETTABLEKS                       R4 R0 K5 ["Packages"]
       25 GETTABLEKS                       R4 R4 K8 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K9 ["ContextServices"]
       30 GETTABLEKS                       R5 R4 K10 ["Plugin"]
       32 GETTABLEKS                       R6 R4 K11 ["Mouse"]
       34 GETIMPORT                        R7 K4 [require]
       36 GETTABLEKS                       R8 R0 K12 ["Src"]
       38 GETTABLEKS                       R8 R8 K13 ["Resources"]
       40 GETTABLEKS                       R8 R8 K14 ["AnalyticsHandlers"]
       42 CALL                             R7 1 1
       43 GETIMPORT                        R8 K4 [require]
       45 GETTABLEKS                       R9 R0 K12 ["Src"]
       47 GETTABLEKS                       R9 R9 K13 ["Resources"]
       49 GETTABLEKS                       R9 R9 K15 ["MakeTheme"]
       51 CALL                             R8 1 1
       52 GETTABLEKS                       R9 R0 K12 ["Src"]
       54 GETTABLEKS                       R9 R9 K13 ["Resources"]
       56 GETTABLEKS                       R9 R9 K16 ["Localization"]
       58 GETTABLEKS                       R9 R9 K17 ["SourceStrings"]
       60 GETTABLEKS                       R10 R0 K12 ["Src"]
       62 GETTABLEKS                       R10 R10 K13 ["Resources"]
       64 GETTABLEKS                       R10 R10 K16 ["Localization"]
       66 GETTABLEKS                       R10 R10 K18 ["LocalizedStrings"]
       68 GETTABLEKS                       R11 R0 K12 ["Src"]
       70 GETTABLEKS                       R11 R11 K19 ["Components"]
       72 GETIMPORT                        R12 K4 [require]
       74 GETTABLEKS                       R13 R11 K20 ["RigSelector"]
       76 CALL                             R12 1 1
       77 GETIMPORT                        R13 K22 [game]
       79 LOADK                            R15 K23 ["CoreGui"]
       80 NAMECALL                         R13 R13 K24 ["GetService"]
       82 CALL                             R13 2 1
       83 GETTABLEKS                       R14 R1 K25 ["PureComponent"]
       85 LOADK                            R16 K26 ["MainPlugin"]
       86 NAMECALL                         R14 R14 K27 ["extend"]
       88 CALL                             R14 2 1
       89 DUPCLOSURE                       R15 K28 [PROTO_4]
       90 CAPTURE                          VAL R4
       91 CAPTURE                          VAL R9
       92 CAPTURE                          VAL R10
       93 CAPTURE                          VAL R7
       94 SETTABLEKS                       R15 R14 K29 ["init"]
       96 DUPCLOSURE                       R15 K30 [PROTO_5]
       97 SETTABLEKS                       R15 R14 K31 ["initToolbarAndButton"]
       99 DUPCLOSURE                       R15 K32 [PROTO_7]
      100 CAPTURE                          VAL R4
      101 CAPTURE                          VAL R5
      102 CAPTURE                          VAL R6
      103 CAPTURE                          VAL R8
      104 CAPTURE                          VAL R2
      105 CAPTURE                          VAL R1
      106 CAPTURE                          VAL R12
      107 CAPTURE                          VAL R13
      108 SETTABLEKS                       R15 R14 K33 ["render"]
      110 DUPCLOSURE                       R15 K34 [PROTO_8]
      111 SETTABLEKS                       R15 R14 K35 ["didUpdate"]
      113 RETURN                           R14 1
