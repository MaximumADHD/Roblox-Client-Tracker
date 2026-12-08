PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["createElement"]
       10 GETUPVAL                         R3 2
       11 DUPTABLE                         R4 K7 [{"colorMode", "device", "overlayGui", "plugin"}]
       12 SETTABLEKS                       R1 R4 K3 ["colorMode"]
       14 GETUPVAL                         R5 3
       15 GETTABLEKS                       R5 R5 K8 ["Desktop"]
       17 SETTABLEKS                       R5 R4 K4 ["device"]
       19 GETTABLEKS                       R5 R0 K5 ["overlayGui"]
       21 SETTABLEKS                       R5 R4 K5 ["overlayGui"]
       23 GETTABLEKS                       R5 R0 K6 ["plugin"]
       25 SETTABLEKS                       R5 R4 K6 ["plugin"]
       27 GETTABLEKS                       R5 R0 K9 ["children"]
       29 CALL                             R2 3 -1
       30 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Localization"]
        3 GETTABLEKS                       R0 R0 K1 ["new"]
        5 DUPTABLE                         R1 K6 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "SuperTemplate"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["stringResourceTable"]
        9 GETUPVAL                         R2 2
       10 SETTABLEKS                       R2 R1 K3 ["translationResourceTable"]
       12 CALL                             R0 1 -1
       13 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETTABLEKS                       R2 R0 K1 ["PluginLoaderContext"]
        4 GETTABLEKS                       R2 R2 K2 ["mainDockWidget"]
        6 GETUPVAL                         R3 0
        7 MOVE                             R4 R1
        8 MOVE                             R5 R2
        9 GETUPVAL                         R6 1
       10 CALL                             R3 3 1
       11 GETUPVAL                         R4 2
       12 GETTABLEKS                       R4 R4 K3 ["useMemo"]
       14 DUPCLOSURE                       R5 K4 [PROTO_1]
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 CAPTURE                          UPVAL U5
       18 NEWTABLE                         R6 0 0
       20 CALL                             R4 2 1
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K5 ["useEffect"]
       24 NEWCLOSURE                       R6 P1
       25 CAPTURE                          VAL R4
       26 NEWTABLE                         R7 0 1
       28 MOVE                             R8 R4
       29 SETLIST                          R7 R8 1 [1]
       31 CALL                             R5 2 0
       32 GETUPVAL                         R5 2
       33 GETTABLEKS                       R5 R5 K6 ["createElement"]
       35 GETUPVAL                         R6 6
       36 DUPTABLE                         R7 K8 [{"providers"}]
       37 NEWTABLE                         R8 0 3
       39 GETUPVAL                         R9 2
       40 GETTABLEKS                       R9 R9 K6 ["createElement"]
       42 GETUPVAL                         R10 7
       43 CALL                             R9 1 1
       44 GETUPVAL                         R10 2
       45 GETTABLEKS                       R10 R10 K6 ["createElement"]
       47 GETUPVAL                         R11 8
       48 DUPTABLE                         R12 K11 [{"plugin", "overlayGui"}]
       49 SETTABLEKS                       R1 R12 K9 ["plugin"]
       51 SETTABLEKS                       R2 R12 K10 ["overlayGui"]
       53 CALL                             R10 2 1
       54 GETUPVAL                         R11 2
       55 GETTABLEKS                       R11 R11 K6 ["createElement"]
       57 GETUPVAL                         R12 3
       58 GETTABLEKS                       R12 R12 K12 ["Provider"]
       60 DUPTABLE                         R13 K14 [{"localization"}]
       61 SETTABLEKS                       R4 R13 K13 ["localization"]
       63 CALL                             R11 2 -1
       64 SETLIST                          R8 R9 -1 [1]
       66 SETTABLEKS                       R8 R7 K7 ["providers"]
       68 DUPTABLE                         R8 K16 [{"BasicExample"}]
       69 JUMPIFNOT                        R3 ; [+7]
       70 GETUPVAL                         R9 2
       71 GETTABLEKS                       R9 R9 K6 ["createElement"]
       73 GETUPVAL                         R10 9
       74 DUPTABLE                         R11 K19 [{["showContent"] = True}]
       75 CALL                             R9 2 1
       76 JUMP                             ; [+1]
       77 LOADNIL                          R9
       78 SETTABLEKS                       R9 R8 K15 ["BasicExample"]
       80 CALL                             R5 3 -1
       81 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["PluginLoader"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R6 R2 K12 ["ContextStack"]
       44 GETTABLEKS                       R7 R3 K13 ["FoundationProvider"]
       46 GETTABLEKS                       R8 R3 K14 ["Enums"]
       48 GETTABLEKS                       R8 R8 K15 ["Device"]
       50 GETTABLEKS                       R9 R5 K16 ["Contexts"]
       52 GETTABLEKS                       R9 R9 K17 ["Localization"]
       54 GETTABLEKS                       R10 R5 K16 ["Contexts"]
       56 GETTABLEKS                       R10 R10 K18 ["StudioThemeContextProvider"]
       58 GETTABLEKS                       R11 R5 K16 ["Contexts"]
       60 GETTABLEKS                       R11 R11 K19 ["ThemeContext"]
       62 GETTABLEKS                       R12 R5 K20 ["Util"]
       64 GETTABLEKS                       R12 R12 K21 ["StudioUri"]
       66 GETIMPORT                        R13 K5 [require]
       68 GETTABLEKS                       R14 R0 K22 ["Src"]
       70 GETTABLEKS                       R14 R14 K23 ["Hooks"]
       72 GETTABLEKS                       R14 R14 K24 ["useToggleAction"]
       74 CALL                             R13 1 1
       75 GETIMPORT                        R14 K5 [require]
       77 GETTABLEKS                       R15 R0 K22 ["Src"]
       79 GETTABLEKS                       R15 R15 K25 ["Components"]
       81 GETTABLEKS                       R15 R15 K26 ["BasicExample_Foundation"]
       83 CALL                             R14 1 1
       84 GETTABLEKS                       R15 R0 K22 ["Src"]
       86 GETTABLEKS                       R15 R15 K27 ["Resources"]
       88 GETTABLEKS                       R15 R15 K17 ["Localization"]
       90 GETTABLEKS                       R15 R15 K28 ["SourceStrings"]
       92 GETTABLEKS                       R16 R0 K22 ["Src"]
       94 GETTABLEKS                       R16 R16 K27 ["Resources"]
       96 GETTABLEKS                       R16 R16 K17 ["Localization"]
       98 GETTABLEKS                       R16 R16 K29 ["LocalizedStrings"]
      100 GETTABLEKS                       R17 R12 K30 ["fromAction"]
      102 LOADK                            R18 K2 ["SuperTemplate"]
      103 LOADK                            R19 K31 ["Toggle"]
      104 CALL                             R17 2 1
      105 DUPCLOSURE                       R18 K32 [PROTO_0]
      106 CAPTURE                          VAL R1
      107 CAPTURE                          VAL R11
      108 CAPTURE                          VAL R7
      109 CAPTURE                          VAL R8
      110 DUPCLOSURE                       R19 K33 [PROTO_4]
      111 CAPTURE                          VAL R13
      112 CAPTURE                          VAL R17
      113 CAPTURE                          VAL R1
      114 CAPTURE                          VAL R9
      115 CAPTURE                          VAL R15
      116 CAPTURE                          VAL R16
      117 CAPTURE                          VAL R6
      118 CAPTURE                          VAL R10
      119 CAPTURE                          VAL R18
      120 CAPTURE                          VAL R14
      121 RETURN                           R19 1
