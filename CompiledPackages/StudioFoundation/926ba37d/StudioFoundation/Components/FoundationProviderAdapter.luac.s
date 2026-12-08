PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onStyleSheetChange"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+21]
        3 GETIMPORT                        R0 K2 [table.clone]
        5 GETUPVAL                         R1 1
        6 NAMECALL                         R1 R1 K3 ["GetDerives"]
        8 CALL                             R1 1 -1
        9 CALL                             R0 -1 1
       10 LOADN                            R3 1
       11 GETUPVAL                         R4 0
       12 FASTCALL3                        TABLE_INSERT R0 R3 R4
       14 MOVE                             R2 R0
       15 GETIMPORT                        R1 K5 [table.insert]
       17 CALL                             R1 3 0
       18 GETUPVAL                         R1 1
       19 MOVE                             R3 R0
       20 NAMECALL                         R1 R1 K6 ["SetDerives"]
       22 CALL                             R1 2 0
       23 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useStyleSheet"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["Design"]
        9 GETTABLEKS                       R2 R2 K3 ["use"]
       11 CALL                             R2 0 1
       12 NAMECALL                         R2 R2 K4 ["get"]
       14 CALL                             R2 1 1
       15 GETTABLEKS                       R3 R0 K5 ["onStyleSheetChange"]
       17 JUMPIFNOT                        R3 ; [+15]
       18 GETUPVAL                         R3 2
       19 GETTABLEKS                       R3 R3 K6 ["useEffect"]
       21 NEWCLOSURE                       R4 P0
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R1
       24 NEWTABLE                         R5 0 2
       26 MOVE                             R6 R1
       27 GETTABLEKS                       R7 R0 K5 ["onStyleSheetChange"]
       29 SETLIST                          R5 R6 2 [1]
       31 CALL                             R3 2 0
       32 JUMP                             ; [+15]
       33 GETUPVAL                         R3 2
       34 GETTABLEKS                       R3 R3 K6 ["useEffect"]
       36 NEWCLOSURE                       R4 P1
       37 CAPTURE                          VAL R1
       38 CAPTURE                          VAL R2
       39 NEWTABLE                         R5 0 3
       41 MOVE                             R6 R2
       42 MOVE                             R7 R1
       43 GETTABLEKS                       R8 R0 K7 ["themeName"]
       45 SETLIST                          R5 R6 3 [1]
       47 CALL                             R3 2 0
       48 JUMPIF                           R1 ; [+2]
       49 LOADNIL                          R3
       50 RETURN                           R3 1
       51 GETUPVAL                         R3 2
       52 GETTABLEKS                       R3 R3 K8 ["createElement"]
       54 GETUPVAL                         R4 3
       55 DUPTABLE                         R5 K13 [{["tag"] = "size-full", ["testId"] = "--studio-foundation--stylesheet-wrapper"}]
       56 DUPTABLE                         R6 K16 [{"Children", "StyleLink"}]
       57 GETUPVAL                         R7 2
       58 GETTABLEKS                       R7 R7 K8 ["createElement"]
       60 GETUPVAL                         R8 2
       61 GETTABLEKS                       R8 R8 K17 ["Fragment"]
       63 LOADNIL                          R9
       64 GETTABLEKS                       R10 R0 K18 ["children"]
       66 CALL                             R7 3 1
       67 SETTABLEKS                       R7 R6 K14 ["Children"]
       69 GETUPVAL                         R7 2
       70 GETTABLEKS                       R7 R7 K8 ["createElement"]
       72 LOADK                            R8 K15 ["StyleLink"]
       73 DUPTABLE                         R9 K20 [{"StyleSheet"}]
       74 SETTABLEKS                       R2 R9 K19 ["StyleSheet"]
       76 CALL                             R7 2 1
       77 SETTABLEKS                       R7 R6 K15 ["StyleLink"]
       79 CALL                             R3 3 -1
       80 RETURN                           R3 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["device"]
        2 JUMPIF                           R1 ; [+3]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["Desktop"]
        6 GETTABLEKS                       R2 R0 K2 ["overlayGui"]
        8 JUMPIF                           R2 ; [+9]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K3 ["Focus"]
       12 GETTABLEKS                       R2 R2 K4 ["use"]
       14 CALL                             R2 0 1
       15 NAMECALL                         R2 R2 K5 ["get"]
       17 CALL                             R2 1 1
       18 GETUPVAL                         R3 1
       19 GETTABLEKS                       R3 R3 K6 ["Design"]
       21 GETTABLEKS                       R3 R3 K4 ["use"]
       23 CALL                             R3 0 1
       24 NAMECALL                         R3 R3 K5 ["get"]
       26 CALL                             R3 1 1
       27 GETUPVAL                         R4 2
       28 CALL                             R4 0 1
       29 GETTABLEKS                       R6 R0 K7 ["colorMode"]
       31 OR                               R5 R6 R4
       32 JUMPIFNOTEQKNIL                  R2 ; [+8]
       34 GETIMPORT                        R6 K9 [warn]
       36 LOADK                            R7 K10 ["No overlayGui is provided. Foundation will create a ScreenGui to render Toolips/Menus"]
       37 GETIMPORT                        R8 K13 [debug.traceback]
       39 CALL                             R8 0 -1
       40 CALL                             R6 -1 0
       41 GETUPVAL                         R6 3
       42 GETTABLEKS                       R6 R6 K14 ["createElement"]
       44 GETUPVAL                         R7 3
       45 GETTABLEKS                       R7 R7 K15 ["Fragment"]
       47 LOADNIL                          R8
       48 DUPTABLE                         R9 K18 [{"Wrapper", "StyleLink"}]
       49 GETUPVAL                         R10 3
       50 GETTABLEKS                       R10 R10 K14 ["createElement"]
       52 LOADK                            R11 K19 ["Frame"]
       53 DUPTABLE                         R12 K23 [{["Size"], ["BackgroundTransparency"] = 1}]
       54 GETIMPORT                        R13 K26 [UDim2.fromScale]
       56 LOADN                            R14 1
       57 LOADN                            R15 1
       58 CALL                             R13 2 1
       59 SETTABLEKS                       R13 R12 K20 ["Size"]
       61 GETUPVAL                         R13 3
       62 GETTABLEKS                       R13 R13 K14 ["createElement"]
       64 GETUPVAL                         R14 4
       65 DUPTABLE                         R15 K30 [{"device", "colorMode", "theme", "themeName", "overlayGui", "plugin"}]
       66 SETTABLEKS                       R1 R15 K0 ["device"]
       68 SETTABLEKS                       R5 R15 K7 ["colorMode"]
       70 SETTABLEKS                       R5 R15 K27 ["theme"]
       72 GETTABLEKS                       R16 R0 K28 ["themeName"]
       74 SETTABLEKS                       R16 R15 K28 ["themeName"]
       76 SETTABLEKS                       R2 R15 K2 ["overlayGui"]
       78 GETTABLEKS                       R16 R0 K29 ["plugin"]
       80 SETTABLEKS                       R16 R15 K29 ["plugin"]
       82 GETUPVAL                         R16 3
       83 GETTABLEKS                       R16 R16 K14 ["createElement"]
       85 GETUPVAL                         R17 5
       86 DUPTABLE                         R18 K32 [{"themeName", "onStyleSheetChange"}]
       87 SETTABLEKS                       R5 R18 K28 ["themeName"]
       89 GETTABLEKS                       R19 R0 K31 ["onStyleSheetChange"]
       91 SETTABLEKS                       R19 R18 K31 ["onStyleSheetChange"]
       93 GETTABLEKS                       R19 R0 K33 ["children"]
       95 CALL                             R16 3 -1
       96 CALL                             R13 -1 -1
       97 CALL                             R10 -1 1
       98 SETTABLEKS                       R10 R9 K16 ["Wrapper"]
      100 GETUPVAL                         R10 3
      101 GETTABLEKS                       R10 R10 K14 ["createElement"]
      103 LOADK                            R11 K17 ["StyleLink"]
      104 DUPTABLE                         R12 K35 [{"StyleSheet"}]
      105 SETTABLEKS                       R3 R12 K34 ["StyleSheet"]
      107 CALL                             R10 2 1
      108 SETTABLEKS                       R10 R9 K17 ["StyleLink"]
      110 CALL                             R6 3 -1
      111 RETURN                           R6 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["colorMode"]
        2 JUMPIF                           R1 ; [+3]
        3 GETTABLEKS                       R1 R0 K1 ["theme"]
        5 JUMPIFNOT                        R1 ; [+22]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["createElement"]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K3 ["Provider"]
       12 DUPTABLE                         R3 K5 [{"value"}]
       13 GETTABLEKS                       R4 R0 K0 ["colorMode"]
       15 JUMPIF                           R4 ; [+2]
       16 GETTABLEKS                       R4 R0 K1 ["theme"]
       18 SETTABLEKS                       R4 R3 K4 ["value"]
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K2 ["createElement"]
       23 GETUPVAL                         R5 2
       24 MOVE                             R6 R0
       25 CALL                             R4 2 -1
       26 CALL                             R1 -1 -1
       27 RETURN                           R1 -1
       28 GETUPVAL                         R1 0
       29 GETTABLEKS                       R1 R1 K2 ["createElement"]
       31 GETUPVAL                         R2 3
       32 LOADNIL                          R3
       33 GETUPVAL                         R4 0
       34 GETTABLEKS                       R4 R4 K2 ["createElement"]
       36 GETUPVAL                         R5 2
       37 MOVE                             R6 R0
       38 CALL                             R4 2 -1
       39 CALL                             R1 -1 -1
       40 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StudioFoundation"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Framework"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["Foundation"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R4 K10 ["View"]
       26 GETTABLEKS                       R6 R4 K11 ["FoundationProvider"]
       28 GETTABLEKS                       R7 R4 K12 ["Enums"]
       30 GETTABLEKS                       R7 R7 K13 ["Device"]
       32 GETIMPORT                        R8 K6 [require]
       34 GETTABLEKS                       R9 R0 K14 ["Hooks"]
       36 GETTABLEKS                       R9 R9 K15 ["useThemeName"]
       38 CALL                             R8 1 1
       39 GETIMPORT                        R9 K6 [require]
       41 GETTABLEKS                       R10 R0 K16 ["Contexts"]
       43 GETTABLEKS                       R10 R10 K17 ["StudioThemeContextProvider"]
       45 CALL                             R9 1 1
       46 GETIMPORT                        R10 K6 [require]
       48 GETTABLEKS                       R11 R0 K16 ["Contexts"]
       50 GETTABLEKS                       R11 R11 K18 ["ThemeContext"]
       52 CALL                             R10 1 1
       53 GETIMPORT                        R11 K6 [require]
       55 GETTABLEKS                       R12 R0 K19 ["Types"]
       57 CALL                             R11 1 1
       58 GETTABLEKS                       R12 R3 K20 ["ContextServices"]
       60 DUPCLOSURE                       R13 K21 [PROTO_2]
       61 CAPTURE                          VAL R4
       62 CAPTURE                          VAL R12
       63 CAPTURE                          VAL R2
       64 CAPTURE                          VAL R5
       65 DUPCLOSURE                       R14 K22 [PROTO_3]
       66 CAPTURE                          VAL R7
       67 CAPTURE                          VAL R12
       68 CAPTURE                          VAL R8
       69 CAPTURE                          VAL R2
       70 CAPTURE                          VAL R6
       71 CAPTURE                          VAL R13
       72 DUPCLOSURE                       R15 K23 [PROTO_4]
       73 CAPTURE                          VAL R2
       74 CAPTURE                          VAL R10
       75 CAPTURE                          VAL R14
       76 CAPTURE                          VAL R9
       77 RETURN                           R15 1
