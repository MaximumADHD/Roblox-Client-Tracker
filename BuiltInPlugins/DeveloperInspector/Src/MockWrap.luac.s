PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 CALL                             R0 0 1
        4 GETIMPORT                        R1 K2 [Instance.new]
        6 LOADK                            R2 K3 ["ScreenGui"]
        7 CALL                             R1 1 1
        8 DUPTABLE                         R2 K9 [{"plugin", "mouse", "store", "inspector", "focusTarget"}]
        9 SETTABLEKS                       R0 R2 K4 ["plugin"]
       11 NAMECALL                         R3 R0 K10 ["GetMouse"]
       13 CALL                             R3 1 1
       14 SETTABLEKS                       R3 R2 K5 ["mouse"]
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K11 ["Store"]
       19 GETTABLEKS                       R3 R3 K0 ["new"]
       21 GETUPVAL                         R4 2
       22 CALL                             R3 1 1
       23 SETTABLEKS                       R3 R2 K6 ["store"]
       25 GETUPVAL                         R3 3
       26 GETTABLEKS                       R3 R3 K12 ["forInspector"]
       28 NEWTABLE                         R4 0 0
       30 CALL                             R3 1 1
       31 SETTABLEKS                       R3 R2 K7 ["inspector"]
       33 SETTABLEKS                       R1 R2 K8 ["focusTarget"]
       35 RETURN                           R2 1

PROTO_1:
        0 DUPTABLE                         R1 K9 [{"plugin", "mouse", "store", "analytics", "theme", "localization", "pluginActions", "inspector", "focus"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K10 ["Plugin"]
        4 GETTABLEKS                       R2 R2 K11 ["new"]
        6 GETTABLEKS                       R3 R0 K0 ["plugin"]
        8 CALL                             R2 1 1
        9 SETTABLEKS                       R2 R1 K0 ["plugin"]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K12 ["Mouse"]
       14 GETTABLEKS                       R2 R2 K11 ["new"]
       16 GETTABLEKS                       R3 R0 K1 ["mouse"]
       18 CALL                             R2 1 1
       19 SETTABLEKS                       R2 R1 K1 ["mouse"]
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K13 ["Store"]
       24 GETTABLEKS                       R2 R2 K11 ["new"]
       26 GETTABLEKS                       R3 R0 K2 ["store"]
       28 CALL                             R2 1 1
       29 SETTABLEKS                       R2 R1 K2 ["store"]
       31 GETUPVAL                         R2 0
       32 GETTABLEKS                       R2 R2 K14 ["Analytics"]
       34 GETTABLEKS                       R2 R2 K15 ["mock"]
       36 CALL                             R2 0 1
       37 SETTABLEKS                       R2 R1 K3 ["analytics"]
       39 GETUPVAL                         R2 1
       40 LOADB                            R3 1
       41 CALL                             R2 1 1
       42 SETTABLEKS                       R2 R1 K4 ["theme"]
       44 GETUPVAL                         R2 0
       45 GETTABLEKS                       R2 R2 K16 ["Localization"]
       47 GETTABLEKS                       R2 R2 K15 ["mock"]
       49 CALL                             R2 0 1
       50 SETTABLEKS                       R2 R1 K5 ["localization"]
       52 GETUPVAL                         R2 0
       53 GETTABLEKS                       R2 R2 K17 ["PluginActions"]
       55 GETTABLEKS                       R2 R2 K11 ["new"]
       57 GETTABLEKS                       R3 R0 K0 ["plugin"]
       59 DUPTABLE                         R4 K19 [{"ToggleProfileRoact"}]
       60 DUPTABLE                         R5 K27 [{["id"] = "ToggleProfileRoact", ["text"] = "Toggle Roact Profiler", ["defaultShortcut"] = "Ctrl+Shift+R", ["allowBinding"] = False}]
       61 SETTABLEKS                       R5 R4 K18 ["ToggleProfileRoact"]
       63 CALL                             R2 2 1
       64 SETTABLEKS                       R2 R1 K6 ["pluginActions"]
       66 GETUPVAL                         R2 2
       67 GETTABLEKS                       R2 R2 K11 ["new"]
       69 GETTABLEKS                       R3 R0 K7 ["inspector"]
       71 CALL                             R2 1 1
       72 SETTABLEKS                       R2 R1 K7 ["inspector"]
       74 GETUPVAL                         R2 0
       75 GETTABLEKS                       R2 R2 K28 ["Focus"]
       77 GETTABLEKS                       R2 R2 K11 ["new"]
       79 GETTABLEKS                       R3 R0 K29 ["focusTarget"]
       81 CALL                             R2 1 1
       82 SETTABLEKS                       R2 R1 K8 ["focus"]
       84 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R2 R1 K0 ["theme"]
        2 NAMECALL                         R2 R2 K1 ["destroy"]
        4 CALL                             R2 1 0
        5 GETTABLEKS                       R2 R0 K2 ["store"]
        7 NAMECALL                         R2 R2 K3 ["destruct"]
        9 CALL                             R2 1 0
       10 GETTABLEKS                       R2 R0 K4 ["inspector"]
       12 NAMECALL                         R2 R2 K1 ["destroy"]
       14 CALL                             R2 1 0
       15 GETTABLEKS                       R2 R0 K5 ["focusTarget"]
       17 NAMECALL                         R2 R2 K6 ["Destroy"]
       19 CALL                             R2 1 0
       20 GETTABLEKS                       R2 R0 K7 ["plugin"]
       22 NAMECALL                         R2 R2 K6 ["Destroy"]
       24 CALL                             R2 1 0
       25 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createMocks"]
        3 CALL                             R1 0 1
        4 SETTABLEKS                       R1 R0 K1 ["mocks"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["createMockContextItems"]
        9 GETTABLEKS                       R2 R0 K1 ["mocks"]
       11 CALL                             R1 1 1
       12 SETTABLEKS                       R1 R0 K3 ["mockItems"]
       14 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["cleanupMocks"]
        3 GETTABLEKS                       R2 R0 K1 ["mocks"]
        5 GETTABLEKS                       R3 R0 K2 ["mockItems"]
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["provide"]
        3 NEWTABLE                         R2 0 9
        5 GETTABLEKS                       R3 R0 K1 ["mockItems"]
        7 GETTABLEKS                       R3 R3 K2 ["plugin"]
        9 GETTABLEKS                       R4 R0 K1 ["mockItems"]
       11 GETTABLEKS                       R4 R4 K3 ["mouse"]
       13 GETTABLEKS                       R5 R0 K1 ["mockItems"]
       15 GETTABLEKS                       R5 R5 K4 ["store"]
       17 GETTABLEKS                       R6 R0 K1 ["mockItems"]
       19 GETTABLEKS                       R6 R6 K5 ["theme"]
       21 GETTABLEKS                       R7 R0 K1 ["mockItems"]
       23 GETTABLEKS                       R7 R7 K6 ["analytics"]
       25 GETTABLEKS                       R8 R0 K1 ["mockItems"]
       27 GETTABLEKS                       R8 R8 K7 ["localization"]
       29 GETTABLEKS                       R9 R0 K1 ["mockItems"]
       31 GETTABLEKS                       R9 R9 K8 ["pluginActions"]
       33 GETTABLEKS                       R10 R0 K1 ["mockItems"]
       35 GETTABLEKS                       R10 R10 K9 ["inspector"]
       37 GETTABLEKS                       R11 R0 K1 ["mockItems"]
       39 GETTABLEKS                       R11 R11 K10 ["focus"]
       41 SETLIST                          R2 R3 9 [1]
       43 DUPTABLE                         R3 K12 [{"WrappedComponent"}]
       44 GETUPVAL                         R4 1
       45 GETTABLEKS                       R4 R4 K13 ["createElement"]
       47 LOADK                            R5 K14 ["Frame"]
       48 LOADNIL                          R6
       49 DUPTABLE                         R7 K16 [{"MyComponent"}]
       50 GETTABLEKS                       R8 R0 K17 ["props"]
       52 GETTABLEKS                       R8 R8 K15 ["MyComponent"]
       54 SETTABLEKS                       R8 R7 K15 ["MyComponent"]
       56 CALL                             R4 3 1
       57 SETTABLEKS                       R4 R3 K11 ["WrappedComponent"]
       59 CALL                             R1 2 -1
       60 RETURN                           R1 -1

PROTO_6:
        0 LOADB                            R4 1
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R6 R0
        3 GETIMPORT                        R5 K1 [type]
        5 CALL                             R5 1 1
        6 JUMPIFEQKS                       R5 K2 ["function"] ; [+19]
        8 LOADB                            R4 0
        9 FASTCALL1                        TYPE R0 ; [+3]
       10 MOVE                             R6 R0
       11 GETIMPORT                        R5 K1 [type]
       13 CALL                             R5 1 1
       14 JUMPIFNOTEQKS                    R5 K3 ["table"] ; [+11]
       16 GETTABLEKS                       R6 R0 K4 ["render"]
       18 FASTCALL1                        TYPE R6 ; [+2]
       19 GETIMPORT                        R5 K1 [type]
       21 CALL                             R5 1 1
       22 JUMPIFEQKS                       R5 K2 ["function"] ; [+2]
       24 LOADB                            R4 0 +1
       25 LOADB                            R4 1
       26 FASTCALL2K                       ASSERT R4 K5 ; [+4]
       28 LOADK                            R5 K5 ["MockWrapper.createElementWithMockContext passed invalid component"]
       29 GETIMPORT                        R3 K7 [assert]
       31 CALL                             R3 2 0
       32 GETUPVAL                         R3 0
       33 GETTABLEKS                       R3 R3 K8 ["createElement"]
       35 GETUPVAL                         R4 1
       36 DUPTABLE                         R5 K10 [{"MyComponent"}]
       37 GETUPVAL                         R6 0
       38 GETTABLEKS                       R6 R6 K8 ["createElement"]
       40 MOVE                             R7 R0
       41 MOVE                             R8 R1
       42 MOVE                             R9 R2
       43 CALL                             R6 3 1
       44 SETTABLEKS                       R6 R5 K9 ["MyComponent"]
       46 CALL                             R3 2 -1
       47 RETURN                           R3 -1

PROTO_7:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["createElementWithMockContext"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 MOVE                             R6 R2
        6 CALL                             R3 3 -1
        7 RETURN                           R3 -1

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
       28 GETTABLEKS                       R4 R3 K9 ["ContextServices"]
       30 GETTABLEKS                       R5 R3 K10 ["TestHelpers"]
       32 GETTABLEKS                       R6 R5 K11 ["Instances"]
       34 GETTABLEKS                       R6 R6 K12 ["MockPlugin"]
       36 GETIMPORT                        R7 K4 [require]
       38 GETTABLEKS                       R8 R0 K5 ["Packages"]
       40 GETTABLEKS                       R8 R8 K13 ["DeveloperTools"]
       42 CALL                             R7 1 1
       43 GETIMPORT                        R8 K4 [require]
       45 GETTABLEKS                       R9 R0 K14 ["Src"]
       47 GETTABLEKS                       R9 R9 K15 ["Reducers"]
       49 GETTABLEKS                       R9 R9 K16 ["MainReducer"]
       51 CALL                             R8 1 1
       52 GETIMPORT                        R9 K4 [require]
       54 GETTABLEKS                       R10 R0 K14 ["Src"]
       56 GETTABLEKS                       R10 R10 K17 ["Resources"]
       58 GETTABLEKS                       R10 R10 K18 ["MakeTheme"]
       60 CALL                             R9 1 1
       61 GETIMPORT                        R10 K4 [require]
       63 GETTABLEKS                       R11 R0 K14 ["Src"]
       65 GETTABLEKS                       R11 R11 K19 ["Util"]
       67 GETTABLEKS                       R11 R11 K20 ["InspectorContext"]
       69 CALL                             R10 1 1
       70 GETTABLEKS                       R11 R1 K21 ["PureComponent"]
       72 LOADK                            R13 K22 ["MockProvider"]
       73 NAMECALL                         R11 R11 K23 ["extend"]
       75 CALL                             R11 2 1
       76 DUPCLOSURE                       R12 K24 [PROTO_0]
       77 CAPTURE                          VAL R6
       78 CAPTURE                          VAL R2
       79 CAPTURE                          VAL R8
       80 CAPTURE                          VAL R7
       81 SETTABLEKS                       R12 R11 K25 ["createMocks"]
       83 DUPCLOSURE                       R12 K26 [PROTO_1]
       84 CAPTURE                          VAL R4
       85 CAPTURE                          VAL R9
       86 CAPTURE                          VAL R10
       87 SETTABLEKS                       R12 R11 K27 ["createMockContextItems"]
       89 DUPCLOSURE                       R12 K28 [PROTO_2]
       90 SETTABLEKS                       R12 R11 K29 ["cleanupMocks"]
       92 DUPCLOSURE                       R12 K30 [PROTO_3]
       93 CAPTURE                          VAL R11
       94 SETTABLEKS                       R12 R11 K31 ["init"]
       96 DUPCLOSURE                       R12 K32 [PROTO_4]
       97 CAPTURE                          VAL R11
       98 SETTABLEKS                       R12 R11 K33 ["willUnmount"]
      100 DUPCLOSURE                       R12 K34 [PROTO_5]
      101 CAPTURE                          VAL R4
      102 CAPTURE                          VAL R1
      103 SETTABLEKS                       R12 R11 K35 ["render"]
      105 DUPCLOSURE                       R12 K36 [PROTO_6]
      106 CAPTURE                          VAL R1
      107 CAPTURE                          VAL R11
      108 SETTABLEKS                       R12 R11 K37 ["createElementWithMockContext"]
      110 DUPCLOSURE                       R12 K38 [PROTO_7]
      111 CAPTURE                          VAL R11
      112 SETGLOBAL                        R12 K39 ["mockWrap"]
      114 GETGLOBAL                        R12 K39 ["mockWrap"]
      116 RETURN                           R12 1
