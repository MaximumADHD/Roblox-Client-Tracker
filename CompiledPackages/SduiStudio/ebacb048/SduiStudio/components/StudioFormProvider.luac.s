PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 LOADNIL                          R2
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["createElement"]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K2 ["FoundationProvider"]
       11 DUPTABLE                         R5 K8 [{"colorMode", "theme", "device", "overlayGui", "plugin"}]
       12 GETTABLEKS                       R6 R0 K9 ["themeName"]
       14 SETTABLEKS                       R6 R5 K3 ["colorMode"]
       16 GETTABLEKS                       R6 R0 K9 ["themeName"]
       18 SETTABLEKS                       R6 R5 K4 ["theme"]
       20 GETUPVAL                         R6 1
       21 GETTABLEKS                       R6 R6 K10 ["Enums"]
       23 GETTABLEKS                       R6 R6 K11 ["Device"]
       25 GETTABLEKS                       R6 R6 K12 ["Desktop"]
       27 SETTABLEKS                       R6 R5 K5 ["device"]
       29 SETTABLEKS                       R1 R5 K6 ["overlayGui"]
       31 GETTABLEKS                       R6 R0 K7 ["plugin"]
       33 SETTABLEKS                       R6 R5 K7 ["plugin"]
       35 DUPTABLE                         R6 K14 [{"Localization"}]
       36 GETUPVAL                         R7 0
       37 GETTABLEKS                       R7 R7 K1 ["createElement"]
       39 GETTABLEKS                       R8 R0 K15 ["LocalizationProvider"]
       41 DUPTABLE                         R9 K17 [{"localization"}]
       42 GETTABLEKS                       R10 R0 K16 ["localization"]
       44 SETTABLEKS                       R10 R9 K16 ["localization"]
       46 DUPTABLE                         R10 K20 [{"Page", "Overlay"}]
       47 GETUPVAL                         R11 0
       48 GETTABLEKS                       R11 R11 K1 ["createElement"]
       50 GETUPVAL                         R12 1
       51 GETTABLEKS                       R12 R12 K21 ["View"]
       53 DUPTABLE                         R13 K23 [{"tag"}]
       54 GETTABLEKS                       R15 R0 K25 ["contentTag"]
       56 ORK                              R14 R15 K24 ["col size-full-full padding-medium"]
       57 SETTABLEKS                       R14 R13 K22 ["tag"]
       59 GETTABLEKS                       R14 R0 K26 ["children"]
       61 CALL                             R11 3 1
       62 SETTABLEKS                       R11 R10 K18 ["Page"]
       64 GETUPVAL                         R11 0
       65 GETTABLEKS                       R11 R11 K1 ["createElement"]
       67 LOADK                            R12 K27 ["Frame"]
       68 DUPTABLE                         R13 K36 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ZIndex"] = 10, ["ref"]}]
       69 GETIMPORT                        R14 K39 [UDim2.fromScale]
       71 LOADN                            R15 1
       72 LOADN                            R16 1
       73 CALL                             R14 2 1
       74 SETTABLEKS                       R14 R13 K28 ["Size"]
       76 SETTABLEKS                       R2 R13 K35 ["ref"]
       78 CALL                             R11 2 1
       79 SETTABLEKS                       R11 R10 K19 ["Overlay"]
       81 CALL                             R7 3 1
       82 SETTABLEKS                       R7 R6 K13 ["Localization"]
       84 CALL                             R3 3 -1
       85 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiStudio"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 DUPCLOSURE                       R3 K9 [PROTO_0]
       22 CAPTURE                          VAL R2
       23 CAPTURE                          VAL R1
       24 RETURN                           R3 1
