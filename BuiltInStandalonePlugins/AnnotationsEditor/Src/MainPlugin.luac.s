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
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["useState"]
       11 GETIMPORT                        R4 K5 [settings]
       13 CALL                             R4 0 1
       14 GETTABLEKS                       R4 R4 K6 ["Studio"]
       16 GETTABLEKS                       R4 R4 K7 ["Theme"]
       18 GETTABLEKS                       R4 R4 K8 ["Name"]
       20 JUMPIFNOTEQKS                    R4 K9 ["Light"] ; [+9]
       22 GETUPVAL                         R3 2
       23 GETTABLEKS                       R3 R3 K10 ["Enums"]
       25 GETTABLEKS                       R3 R3 K11 ["ColorMode"]
       27 GETTABLEKS                       R3 R3 K9 ["Light"]
       29 JUMP                             ; [+7]
       30 GETUPVAL                         R3 2
       31 GETTABLEKS                       R3 R3 K10 ["Enums"]
       33 GETTABLEKS                       R3 R3 K11 ["ColorMode"]
       35 GETTABLEKS                       R3 R3 K12 ["Dark"]
       37 CALL                             R2 1 2
       38 GETUPVAL                         R4 1
       39 GETTABLEKS                       R4 R4 K13 ["useEffect"]
       41 NEWCLOSURE                       R5 P0
       42 CAPTURE                          VAL R3
       43 CAPTURE                          UPVAL U2
       44 NEWTABLE                         R6 0 0
       46 CALL                             R4 2 0
       47 GETUPVAL                         R4 3
       48 GETUPVAL                         R5 2
       49 GETTABLEKS                       R5 R5 K14 ["FoundationProvider"]
       51 DUPTABLE                         R6 K18 [{"device", "colorMode", "overlayGui"}]
       52 GETUPVAL                         R7 2
       53 GETTABLEKS                       R7 R7 K10 ["Enums"]
       55 GETTABLEKS                       R7 R7 K19 ["Device"]
       57 GETTABLEKS                       R7 R7 K20 ["Desktop"]
       59 SETTABLEKS                       R7 R6 K15 ["device"]
       61 SETTABLEKS                       R2 R6 K16 ["colorMode"]
       63 GETTABLEKS                       R7 R0 K2 ["gui"]
       65 SETTABLEKS                       R7 R6 K17 ["overlayGui"]
       67 DUPTABLE                         R7 K22 [{"AnnotationsApp"}]
       68 GETUPVAL                         R8 3
       69 GETUPVAL                         R9 4
       70 DUPTABLE                         R10 K25 [{"plugin", "onSaveNote"}]
       71 GETTABLEKS                       R11 R0 K23 ["plugin"]
       73 SETTABLEKS                       R11 R10 K23 ["plugin"]
       75 SETTABLEKS                       R1 R10 K24 ["onSaveNote"]
       77 CALL                             R8 2 1
       78 SETTABLEKS                       R8 R7 K21 ["AnnotationsApp"]
       80 CALL                             R4 3 -1
       81 RETURN                           R4 -1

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
       32 GETTABLEKS                       R5 R2 K12 ["createElement"]
       34 DUPCLOSURE                       R6 K13 [PROTO_0]
       35 CAPTURE                          VAL R1
       36 DUPCLOSURE                       R7 K14 [PROTO_4]
       37 CAPTURE                          VAL R3
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R5
       41 CAPTURE                          VAL R4
       42 RETURN                           R7 1
