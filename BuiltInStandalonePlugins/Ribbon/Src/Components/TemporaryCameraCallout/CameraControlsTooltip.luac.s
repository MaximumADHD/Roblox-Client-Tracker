PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["BrowserService"]
        3 JUMPIF                           R0 ; [+1]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R2 2
        6 CALL                             R2 0 -1
        7 NAMECALL                         R0 R0 K1 ["OpenBrowserWindow"]
        9 CALL                             R0 -1 0
       10 GETUPVAL                         R0 0
       11 GETTABLEKS                       R0 R0 K2 ["onDismiss"]
       13 CALL                             R0 0 0
       14 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createPortal"]
        7 GETUPVAL                         R3 2
        8 GETUPVAL                         R4 3
        9 DUPTABLE                         R5 K5 [{["Size"], ["testId"] = "--camera-controls-tooltip-host"}]
       10 GETIMPORT                        R6 K8 [UDim2.new]
       12 CALL                             R6 0 1
       13 SETTABLEKS                       R6 R5 K2 ["Size"]
       15 DUPTABLE                         R6 K10 [{"Provider"}]
       16 GETUPVAL                         R7 2
       17 GETUPVAL                         R8 4
       18 DUPTABLE                         R9 K14 [{"onStyleSheetChange", "overlayGui", "plugin"}]
       19 GETTABLEKS                       R10 R0 K15 ["OnStyleSheetChange"]
       21 SETTABLEKS                       R10 R9 K11 ["onStyleSheetChange"]
       23 GETTABLEKS                       R10 R0 K16 ["Widget"]
       25 SETTABLEKS                       R10 R9 K12 ["overlayGui"]
       27 GETTABLEKS                       R10 R0 K17 ["Plugin"]
       29 SETTABLEKS                       R10 R9 K13 ["plugin"]
       31 DUPTABLE                         R10 K19 [{"Tooltip"}]
       32 GETUPVAL                         R11 2
       33 GETUPVAL                         R12 5
       34 DUPTABLE                         R13 K30 [{["title"], ["isOpen"] = True, ["anchorRef"], ["side"], ["align"], ["hasArrow"] = False, ["onPressedOutside"], ["actions"]}]
       35 LOADK                            R16 K31 ["CameraControlsTooltip"]
       36 LOADK                            R17 K32 ["Title"]
       37 NAMECALL                         R14 R1 K33 ["getText"]
       39 CALL                             R14 3 1
       40 SETTABLEKS                       R14 R13 K20 ["title"]
       42 GETTABLEKS                       R14 R0 K34 ["AnchorUri"]
       44 SETTABLEKS                       R14 R13 K23 ["anchorRef"]
       46 GETUPVAL                         R14 6
       47 GETTABLEKS                       R14 R14 K35 ["PopoverSide"]
       49 GETTABLEKS                       R14 R14 K36 ["Bottom"]
       51 SETTABLEKS                       R14 R13 K24 ["side"]
       53 GETUPVAL                         R14 6
       54 GETTABLEKS                       R14 R14 K37 ["PopoverAlign"]
       56 GETTABLEKS                       R14 R14 K38 ["Center"]
       58 SETTABLEKS                       R14 R13 K25 ["align"]
       60 GETTABLEKS                       R14 R0 K28 ["onPressedOutside"]
       62 SETTABLEKS                       R14 R13 K28 ["onPressedOutside"]
       64 NEWTABLE                         R14 0 2
       66 DUPTABLE                         R15 K42 [{"text", "variant", "onActivated"}]
       67 LOADK                            R18 K31 ["CameraControlsTooltip"]
       68 LOADK                            R19 K43 ["GotIt"]
       69 NAMECALL                         R16 R1 K33 ["getText"]
       71 CALL                             R16 3 1
       72 SETTABLEKS                       R16 R15 K39 ["text"]
       74 GETUPVAL                         R16 6
       75 GETTABLEKS                       R16 R16 K44 ["ButtonVariant"]
       77 GETTABLEKS                       R16 R16 K45 ["Standard"]
       79 SETTABLEKS                       R16 R15 K40 ["variant"]
       81 GETTABLEKS                       R16 R0 K46 ["onDismiss"]
       83 SETTABLEKS                       R16 R15 K41 ["onActivated"]
       85 DUPTABLE                         R16 K42 [{"text", "variant", "onActivated"}]
       86 LOADK                            R19 K31 ["CameraControlsTooltip"]
       87 LOADK                            R20 K47 ["LearnMore"]
       88 NAMECALL                         R17 R1 K33 ["getText"]
       90 CALL                             R17 3 1
       91 SETTABLEKS                       R17 R16 K39 ["text"]
       93 GETUPVAL                         R17 6
       94 GETTABLEKS                       R17 R17 K44 ["ButtonVariant"]
       96 GETTABLEKS                       R17 R17 K48 ["Emphasis"]
       98 SETTABLEKS                       R17 R16 K40 ["variant"]
      100 NEWCLOSURE                       R17 P0
      101 CAPTURE                          VAL R0
      102 CAPTURE                          UPVAL U7
      103 CAPTURE                          UPVAL U8
      104 SETTABLEKS                       R17 R16 K41 ["onActivated"]
      106 SETLIST                          R14 R15 2 [1]
      108 SETTABLEKS                       R14 R13 K29 ["actions"]
      110 CALL                             R11 2 1
      111 SETTABLEKS                       R11 R10 K18 ["Tooltip"]
      113 CALL                             R7 3 1
      114 SETTABLEKS                       R7 R6 K9 ["Provider"]
      116 CALL                             R3 3 1
      117 GETTABLEKS                       R4 R0 K16 ["Widget"]
      119 CALL                             R2 2 -1
      120 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Plugin"]
        3 LOADK                            R3 K1 ["CameraControlsTooltipDismissed"]
        4 NAMECALL                         R1 R1 K2 ["GetSetting"]
        6 CALL                             R1 2 1
        7 JUMPIFEQKB                       R1 TRUE ; [+2]
        9 LOADB                            R0 0 +1
       10 LOADB                            R0 1
       11 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Plugin"]
        3 LOADK                            R2 K1 ["CameraControlsTooltipDismissed"]
        4 LOADB                            R3 1
        5 NAMECALL                         R0 R0 K2 ["SetSetting"]
        7 CALL                             R0 3 0
        8 GETUPVAL                         R0 1
        9 LOADB                            R1 1
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CALL                             R1 1 2
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K0 ["useState"]
        9 LOADB                            R4 0
       10 CALL                             R3 1 2
       11 GETUPVAL                         R5 0
       12 GETTABLEKS                       R5 R5 K1 ["useCallback"]
       14 NEWCLOSURE                       R6 P1
       15 CAPTURE                          VAL R0
       16 CAPTURE                          VAL R2
       17 NEWTABLE                         R7 0 1
       19 GETTABLEKS                       R8 R0 K2 ["Plugin"]
       21 SETLIST                          R7 R8 1 [1]
       23 CALL                             R5 2 1
       24 GETUPVAL                         R6 0
       25 GETTABLEKS                       R6 R6 K1 ["useCallback"]
       27 NEWCLOSURE                       R7 P2
       28 CAPTURE                          VAL R4
       29 NEWTABLE                         R8 0 0
       31 CALL                             R6 2 1
       32 LOADB                            R7 0
       33 GETUPVAL                         R8 1
       34 CALL                             R8 0 1
       35 JUMPIFNOTEQKB                    R8 TRUE ; [+7]
       37 GETUPVAL                         R8 2
       38 CALL                             R8 0 1
       39 JUMPIFNOTEQKS                    R8 K3 [""] ; [+2]
       41 LOADB                            R7 0 +1
       42 LOADB                            R7 1
       43 JUMPIFNOT                        R7 ; [+2]
       44 JUMPIF                           R1 ; [+1]
       45 JUMPIFNOT                        R3 ; [+2]
       46 LOADNIL                          R8
       47 RETURN                           R8 1
       48 GETUPVAL                         R8 3
       49 GETUPVAL                         R9 4
       50 DUPTABLE                         R10 K10 [{"Plugin", "AnchorUri", "Widget", "OnStyleSheetChange", "BrowserService", "onDismiss", "onPressedOutside"}]
       51 GETTABLEKS                       R11 R0 K2 ["Plugin"]
       53 SETTABLEKS                       R11 R10 K2 ["Plugin"]
       55 GETTABLEKS                       R11 R0 K4 ["AnchorUri"]
       57 SETTABLEKS                       R11 R10 K4 ["AnchorUri"]
       59 GETTABLEKS                       R11 R0 K5 ["Widget"]
       61 SETTABLEKS                       R11 R10 K5 ["Widget"]
       63 GETTABLEKS                       R11 R0 K6 ["OnStyleSheetChange"]
       65 SETTABLEKS                       R11 R10 K6 ["OnStyleSheetChange"]
       67 GETTABLEKS                       R11 R0 K7 ["BrowserService"]
       69 SETTABLEKS                       R11 R10 K7 ["BrowserService"]
       71 SETTABLEKS                       R5 R10 K8 ["onDismiss"]
       73 SETTABLEKS                       R6 R10 K9 ["onPressedOutside"]
       75 CALL                             R8 2 -1
       76 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["BrowserService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["Framework"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["React"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R0 K10 ["Packages"]
       38 GETTABLEKS                       R6 R6 K14 ["ReactRoblox"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R0 K10 ["Packages"]
       45 GETTABLEKS                       R7 R7 K15 ["StudioFoundation"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K9 [require]
       50 GETTABLEKS                       R8 R0 K16 ["Src"]
       52 GETTABLEKS                       R8 R8 K17 ["SharedFlags"]
       54 GETTABLEKS                       R8 R8 K18 ["getFeatureNewCameraControls"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K9 [require]
       59 GETTABLEKS                       R9 R0 K16 ["Src"]
       61 GETTABLEKS                       R9 R9 K17 ["SharedFlags"]
       63 GETTABLEKS                       R9 R9 K19 ["getFStringStudioCameraControlsLearnMoreURL"]
       65 CALL                             R8 1 1
       66 GETTABLEKS                       R9 R2 K20 ["EducationalTooltip"]
       68 GETTABLEKS                       R10 R2 K21 ["Enums"]
       70 GETTABLEKS                       R11 R2 K22 ["View"]
       72 GETTABLEKS                       R12 R6 K23 ["Components"]
       74 GETTABLEKS                       R12 R12 K24 ["FoundationProviderAdapter"]
       76 GETTABLEKS                       R13 R3 K25 ["ContextServices"]
       78 GETTABLEKS                       R14 R13 K26 ["Localization"]
       80 GETTABLEKS                       R15 R4 K27 ["createElement"]
       82 DUPCLOSURE                       R16 K28 [PROTO_1]
       83 CAPTURE                          VAL R14
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R15
       86 CAPTURE                          VAL R11
       87 CAPTURE                          VAL R12
       88 CAPTURE                          VAL R9
       89 CAPTURE                          VAL R10
       90 CAPTURE                          VAL R1
       91 CAPTURE                          VAL R8
       92 DUPCLOSURE                       R17 K29 [PROTO_5]
       93 CAPTURE                          VAL R4
       94 CAPTURE                          VAL R7
       95 CAPTURE                          VAL R8
       96 CAPTURE                          VAL R15
       97 CAPTURE                          VAL R16
       98 RETURN                           R17 1
