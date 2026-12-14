PROTO_0:
        0 GETIMPORT                        R1 K1 [settings]
        2 CALL                             R1 0 1
        3 GETTABLEKS                       R1 R1 K2 ["Studio"]
        5 GETTABLEKS                       R1 R1 K3 ["Theme"]
        7 GETTABLEKS                       R1 R1 K4 ["Name"]
        9 JUMPIFNOTEQKS                    R1 K5 ["Light"] ; [+9]
       11 GETUPVAL                         R0 0
       12 GETTABLEKS                       R0 R0 K6 ["Enums"]
       14 GETTABLEKS                       R0 R0 K7 ["ColorMode"]
       16 GETTABLEKS                       R0 R0 K5 ["Light"]
       18 RETURN                           R0 1
       19 GETUPVAL                         R0 0
       20 GETTABLEKS                       R0 R0 K6 ["Enums"]
       22 GETTABLEKS                       R0 R0 K7 ["ColorMode"]
       24 GETTABLEKS                       R0 R0 K8 ["Dark"]
       26 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K1 [settings]
        3 CALL                             R2 0 1
        4 GETTABLEKS                       R2 R2 K2 ["Studio"]
        6 GETTABLEKS                       R2 R2 K3 ["Theme"]
        8 GETTABLEKS                       R2 R2 K4 ["Name"]
       10 JUMPIFNOTEQKS                    R2 K5 ["Light"] ; [+9]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K6 ["Enums"]
       15 GETTABLEKS                       R1 R1 K7 ["ColorMode"]
       17 GETTABLEKS                       R1 R1 K5 ["Light"]
       19 JUMP                             ; [+7]
       20 GETUPVAL                         R1 1
       21 GETTABLEKS                       R1 R1 K6 ["Enums"]
       23 GETTABLEKS                       R1 R1 K7 ["ColorMode"]
       25 GETTABLEKS                       R1 R1 K8 ["Dark"]
       27 CALL                             R0 1 0
       28 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R0 K1 [settings]
        2 CALL                             R0 0 1
        3 GETTABLEKS                       R0 R0 K2 ["Studio"]
        5 GETTABLEKS                       R0 R0 K3 ["ThemeChanged"]
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 NAMECALL                         R0 R0 K4 ["Connect"]
       12 CALL                             R0 2 1
       13 NEWCLOSURE                       R1 P1
       14 CAPTURE                          VAL R0
       15 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useSaveNote"]
        5 GETTABLEKS                       R2 R0 K2 ["gui"]
        7 GETTABLEKS                       R3 R0 K3 ["playtestSave"]
        9 CALL                             R1 2 1
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K4 ["useState"]
       13 GETIMPORT                        R4 K6 [settings]
       15 CALL                             R4 0 1
       16 GETTABLEKS                       R4 R4 K7 ["Studio"]
       18 GETTABLEKS                       R4 R4 K8 ["Theme"]
       20 GETTABLEKS                       R4 R4 K9 ["Name"]
       22 JUMPIFNOTEQKS                    R4 K10 ["Light"] ; [+9]
       24 GETUPVAL                         R3 2
       25 GETTABLEKS                       R3 R3 K11 ["Enums"]
       27 GETTABLEKS                       R3 R3 K12 ["ColorMode"]
       29 GETTABLEKS                       R3 R3 K10 ["Light"]
       31 JUMP                             ; [+7]
       32 GETUPVAL                         R3 2
       33 GETTABLEKS                       R3 R3 K11 ["Enums"]
       35 GETTABLEKS                       R3 R3 K12 ["ColorMode"]
       37 GETTABLEKS                       R3 R3 K13 ["Dark"]
       39 CALL                             R2 1 2
       40 GETUPVAL                         R4 1
       41 GETTABLEKS                       R4 R4 K14 ["useEffect"]
       43 NEWCLOSURE                       R5 P0
       44 CAPTURE                          VAL R3
       45 CAPTURE                          UPVAL U2
       46 NEWTABLE                         R6 0 0
       48 CALL                             R4 2 0
       49 GETUPVAL                         R4 3
       50 GETUPVAL                         R5 2
       51 GETTABLEKS                       R5 R5 K15 ["FoundationProvider"]
       53 DUPTABLE                         R6 K19 [{"device", "colorMode", "overlayGui"}]
       54 GETUPVAL                         R7 2
       55 GETTABLEKS                       R7 R7 K11 ["Enums"]
       57 GETTABLEKS                       R7 R7 K20 ["Device"]
       59 GETTABLEKS                       R7 R7 K21 ["Desktop"]
       61 SETTABLEKS                       R7 R6 K16 ["device"]
       63 SETTABLEKS                       R2 R6 K17 ["colorMode"]
       65 GETTABLEKS                       R7 R0 K2 ["gui"]
       67 SETTABLEKS                       R7 R6 K18 ["overlayGui"]
       69 DUPTABLE                         R7 K23 [{"AnnotationsApp"}]
       70 GETUPVAL                         R8 3
       71 GETUPVAL                         R9 4
       72 DUPTABLE                         R10 K29 [{"plugin", "onSaveNote", "availableTools", "acquirePointer", "areSavedNotesReadOnly"}]
       73 GETTABLEKS                       R11 R0 K24 ["plugin"]
       75 SETTABLEKS                       R11 R10 K24 ["plugin"]
       77 SETTABLEKS                       R1 R10 K25 ["onSaveNote"]
       79 GETUPVAL                         R11 5
       80 SETTABLEKS                       R11 R10 K26 ["availableTools"]
       82 GETUPVAL                         R11 6
       83 GETTABLEKS                       R12 R0 K30 ["dataModel"]
       85 CALL                             R11 1 1
       86 SETTABLEKS                       R11 R10 K27 ["acquirePointer"]
       88 GETTABLEKS                       R12 R0 K30 ["dataModel"]
       90 JUMPIFNOTEQKS                    R12 K31 ["Edit"] ; [+2]
       92 LOADB                            R11 0 +1
       93 LOADB                            R11 1
       94 SETTABLEKS                       R11 R10 K28 ["areSavedNotesReadOnly"]
       96 CALL                             R8 2 1
       97 SETTABLEKS                       R8 R7 K22 ["AnnotationsApp"]
       99 CALL                             R4 3 -1
      100 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnnotationsEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Annotations"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["Components"]
       30 GETTABLEKS                       R4 R4 K11 ["AnnotationsApp"]
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Src"]
       36 GETTABLEKS                       R6 R6 K13 ["Util"]
       38 GETTABLEKS                       R6 R6 K14 ["DataModel"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K12 ["Src"]
       45 GETTABLEKS                       R7 R7 K13 ["Util"]
       47 GETTABLEKS                       R7 R7 K15 ["pointerForDataModel"]
       49 CALL                             R6 1 1
       50 GETTABLEKS                       R7 R2 K16 ["createElement"]
       52 NEWTABLE                         R8 0 3
       54 LOADK                            R9 K17 ["select"]
       55 LOADK                            R10 K18 ["comment"]
       56 LOADK                            R11 K19 ["draw"]
       57 SETLIST                          R8 R9 3 [1]
       59 DUPCLOSURE                       R9 K20 [PROTO_0]
       60 CAPTURE                          VAL R1
       61 DUPCLOSURE                       R10 K21 [PROTO_4]
       62 CAPTURE                          VAL R3
       63 CAPTURE                          VAL R2
       64 CAPTURE                          VAL R1
       65 CAPTURE                          VAL R7
       66 CAPTURE                          VAL R4
       67 CAPTURE                          VAL R8
       68 CAPTURE                          VAL R6
       69 RETURN                           R10 1
