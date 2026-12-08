PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K6 [{[1] = "interaction", ["telemetrySubtype"] = "tutorial_popup", ["action"] = "close"}]
        3 NAMECALL                         R0 R0 K7 ["log"]
        5 CALL                             R0 3 0
        6 GETUPVAL                         R0 2
        7 GETTABLEKS                       R0 R0 K8 ["onClose"]
        9 JUMPIFNOT                        R0 ; [+4]
       10 GETUPVAL                         R0 2
       11 GETTABLEKS                       R0 R0 K8 ["onClose"]
       13 CALL                             R0 0 0
       14 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K6 [{[1] = "interaction", ["telemetrySubtype"] = "tutorial_popup", ["action"] = "go_home"}]
        3 NAMECALL                         R0 R0 K7 ["log"]
        5 CALL                             R0 3 0
        6 GETUPVAL                         R0 2
        7 GETTABLEKS                       R0 R0 K8 ["onClose"]
        9 JUMPIFNOT                        R0 ; [+4]
       10 GETUPVAL                         R0 2
       11 GETTABLEKS                       R0 R0 K8 ["onClose"]
       13 CALL                             R0 0 0
       14 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K6 [{[1] = "interaction", ["telemetrySubtype"] = "tutorial_popup", ["action"] = "start_tour"}]
        3 NAMECALL                         R0 R0 K7 ["log"]
        5 CALL                             R0 3 0
        6 GETUPVAL                         R0 2
        7 NAMECALL                         R0 R0 K8 ["startTutorial"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K0 ["use"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 CALL                             R3 0 1
       10 GETUPVAL                         R4 3
       11 GETTABLEKS                       R4 R4 K1 ["createElement"]
       13 GETUPVAL                         R5 4
       14 DUPTABLE                         R6 K9 [{["Size"], ["ClipsDescendants"] = True, ["tag"] = "col radius-medium bg-surface-100", ["testId"] = "--start-page-TutorialPopup"}]
       15 GETIMPORT                        R7 K12 [UDim2.fromOffset]
       17 LOADN                            R8 640
       18 LOADN                            R9 546
       19 CALL                             R7 2 1
       20 SETTABLEKS                       R7 R6 K2 ["Size"]
       22 DUPTABLE                         R7 K15 [{"CityImage", "Content"}]
       23 GETUPVAL                         R8 3
       24 GETTABLEKS                       R8 R8 K1 ["createElement"]
       26 GETUPVAL                         R9 5
       27 DUPTABLE                         R10 K19 [{["Image"] = "rbxasset://textures/StartPage/Tour2Screenshot.png", ["Size"], ["tag"] = "align-x-right padding-medium"}]
       28 GETIMPORT                        R11 K21 [UDim2.new]
       30 LOADN                            R12 1
       31 LOADN                            R13 0
       32 LOADN                            R14 0
       33 LOADN                            R15 257
       34 CALL                             R11 4 1
       35 SETTABLEKS                       R11 R10 K2 ["Size"]
       37 GETUPVAL                         R11 3
       38 GETTABLEKS                       R11 R11 K1 ["createElement"]
       40 GETUPVAL                         R12 6
       41 DUPTABLE                         R13 K23 [{"onActivated"}]
       42 NEWCLOSURE                       R14 P0
       43 CAPTURE                          VAL R1
       44 CAPTURE                          UPVAL U7
       45 CAPTURE                          VAL R0
       46 SETTABLEKS                       R14 R13 K22 ["onActivated"]
       48 CALL                             R11 2 -1
       49 CALL                             R8 -1 1
       50 SETTABLEKS                       R8 R7 K13 ["CityImage"]
       52 GETUPVAL                         R8 3
       53 GETTABLEKS                       R8 R8 K1 ["createElement"]
       55 GETUPVAL                         R9 4
       56 DUPTABLE                         R10 K25 [{["tag"] = "col fill size-full-0 auto-y padding-xxlarge"}]
       57 DUPTABLE                         R11 K28 [{"Text", "Actions"}]
       58 GETUPVAL                         R12 3
       59 GETTABLEKS                       R12 R12 K1 ["createElement"]
       61 GETUPVAL                         R13 4
       62 DUPTABLE                         R14 K31 [{["LayoutOrder"], ["tag"] = "col fill gap-medium size-full-0 auto-y"}]
       63 MOVE                             R15 R3
       64 CALL                             R15 0 1
       65 SETTABLEKS                       R15 R14 K29 ["LayoutOrder"]
       67 DUPTABLE                         R15 K34 [{"Heading", "Body"}]
       68 GETUPVAL                         R16 3
       69 GETTABLEKS                       R16 R16 K1 ["createElement"]
       71 GETUPVAL                         R17 8
       72 DUPTABLE                         R18 K36 [{["Text"], ["LayoutOrder"], ["tag"] = "size-full-0 auto-y text-heading-medium"}]
       73 LOADK                            R21 K37 ["Plugin"]
       74 LOADK                            R22 K38 ["TutorialPopup.Heading"]
       75 NAMECALL                         R19 R2 K39 ["getText"]
       77 CALL                             R19 3 1
       78 SETTABLEKS                       R19 R18 K26 ["Text"]
       80 MOVE                             R19 R3
       81 CALL                             R19 0 1
       82 SETTABLEKS                       R19 R18 K29 ["LayoutOrder"]
       84 CALL                             R16 2 1
       85 SETTABLEKS                       R16 R15 K32 ["Heading"]
       87 GETUPVAL                         R16 3
       88 GETTABLEKS                       R16 R16 K1 ["createElement"]
       90 GETUPVAL                         R17 8
       91 DUPTABLE                         R18 K43 [{["Text"], ["TextWrapped"] = True, ["TextYAlignment"], ["LayoutOrder"], ["tag"] = "size-full-0 auto-y text-body-medium"}]
       92 LOADK                            R21 K37 ["Plugin"]
       93 LOADK                            R22 K44 ["TutorialPopup.Body"]
       94 NAMECALL                         R19 R2 K39 ["getText"]
       96 CALL                             R19 3 1
       97 SETTABLEKS                       R19 R18 K26 ["Text"]
       99 GETIMPORT                        R19 K47 [Enum.TextYAlignment.Top]
      101 SETTABLEKS                       R19 R18 K41 ["TextYAlignment"]
      103 MOVE                             R19 R3
      104 CALL                             R19 0 1
      105 SETTABLEKS                       R19 R18 K29 ["LayoutOrder"]
      107 CALL                             R16 2 1
      108 SETTABLEKS                       R16 R15 K33 ["Body"]
      110 CALL                             R12 3 1
      111 SETTABLEKS                       R12 R11 K26 ["Text"]
      113 GETUPVAL                         R12 3
      114 GETTABLEKS                       R12 R12 K1 ["createElement"]
      116 GETUPVAL                         R13 4
      117 DUPTABLE                         R14 K49 [{["LayoutOrder"], ["tag"] = "row gap-medium size-full-0 auto-y"}]
      118 MOVE                             R15 R3
      119 CALL                             R15 0 1
      120 SETTABLEKS                       R15 R14 K29 ["LayoutOrder"]
      122 DUPTABLE                         R15 K52 [{"GoHome", "TakeTour"}]
      123 GETUPVAL                         R16 3
      124 GETTABLEKS                       R16 R16 K1 ["createElement"]
      126 GETUPVAL                         R17 9
      127 DUPTABLE                         R18 K57 [{["LayoutOrder"], ["variant"], ["fillBehavior"], ["text"], ["onActivated"], ["testId"] = "--start-page-TutorialPopup-go-home"}]
      128 MOVE                             R19 R3
      129 CALL                             R19 0 1
      130 SETTABLEKS                       R19 R18 K29 ["LayoutOrder"]
      132 GETUPVAL                         R19 10
      133 GETTABLEKS                       R19 R19 K26 ["Text"]
      135 SETTABLEKS                       R19 R18 K53 ["variant"]
      137 GETUPVAL                         R19 11
      138 GETTABLEKS                       R19 R19 K58 ["Fill"]
      140 SETTABLEKS                       R19 R18 K54 ["fillBehavior"]
      142 LOADK                            R21 K37 ["Plugin"]
      143 LOADK                            R22 K59 ["TutorialPopup.BackButton"]
      144 NAMECALL                         R19 R2 K39 ["getText"]
      146 CALL                             R19 3 1
      147 SETTABLEKS                       R19 R18 K55 ["text"]
      149 NEWCLOSURE                       R19 P1
      150 CAPTURE                          VAL R1
      151 CAPTURE                          UPVAL U7
      152 CAPTURE                          VAL R0
      153 SETTABLEKS                       R19 R18 K22 ["onActivated"]
      155 CALL                             R16 2 1
      156 SETTABLEKS                       R16 R15 K50 ["GoHome"]
      158 GETUPVAL                         R16 3
      159 GETTABLEKS                       R16 R16 K1 ["createElement"]
      161 GETUPVAL                         R17 9
      162 DUPTABLE                         R18 K60 [{"LayoutOrder", "variant", "fillBehavior", "text", "onActivated"}]
      163 MOVE                             R19 R3
      164 CALL                             R19 0 1
      165 SETTABLEKS                       R19 R18 K29 ["LayoutOrder"]
      167 GETUPVAL                         R19 10
      168 GETTABLEKS                       R19 R19 K61 ["Emphasis"]
      170 SETTABLEKS                       R19 R18 K53 ["variant"]
      172 GETUPVAL                         R19 11
      173 GETTABLEKS                       R19 R19 K58 ["Fill"]
      175 SETTABLEKS                       R19 R18 K54 ["fillBehavior"]
      177 LOADK                            R21 K37 ["Plugin"]
      178 LOADK                            R22 K62 ["TutorialPopup.StartButton"]
      179 NAMECALL                         R19 R2 K39 ["getText"]
      181 CALL                             R19 3 1
      182 SETTABLEKS                       R19 R18 K55 ["text"]
      184 NEWCLOSURE                       R19 P2
      185 CAPTURE                          VAL R1
      186 CAPTURE                          UPVAL U7
      187 CAPTURE                          UPVAL U12
      188 SETTABLEKS                       R19 R18 K22 ["onActivated"]
      190 CALL                             R16 2 1
      191 SETTABLEKS                       R16 R15 K51 ["TakeTour"]
      193 CALL                             R12 3 1
      194 SETTABLEKS                       R12 R11 K27 ["Actions"]
      196 CALL                             R8 3 1
      197 SETTABLEKS                       R8 R7 K14 ["Content"]
      199 CALL                             R4 3 -1
      200 RETURN                           R4 -1

PROTO_4:
        0 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 LOADNIL                          R3
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K0 ["createElement"]
        8 GETUPVAL                         R5 2
        9 DUPTABLE                         R6 K2 [{"OnFocusLost"}]
       10 DUPCLOSURE                       R7 K3 [PROTO_4]
       11 SETTABLEKS                       R7 R6 K1 ["OnFocusLost"]
       13 DUPTABLE                         R7 K6 [{"DarkBackground", "PopupContainer"}]
       14 GETUPVAL                         R8 0
       15 GETTABLEKS                       R8 R8 K0 ["createElement"]
       17 GETUPVAL                         R9 3
       18 DUPTABLE                         R10 K9 [{["tag"] = "size-full bg-over-media-0"}]
       19 CALL                             R8 2 1
       20 SETTABLEKS                       R8 R7 K4 ["DarkBackground"]
       22 GETUPVAL                         R8 0
       23 GETTABLEKS                       R8 R8 K0 ["createElement"]
       25 GETUPVAL                         R9 3
       26 DUPTABLE                         R10 K11 [{["tag"] = "align-x-center align-y-center size-full"}]
       27 GETUPVAL                         R11 0
       28 GETTABLEKS                       R11 R11 K0 ["createElement"]
       30 GETUPVAL                         R12 4
       31 MOVE                             R13 R0
       32 CALL                             R11 2 -1
       33 CALL                             R8 -1 1
       34 SETTABLEKS                       R8 R7 K5 ["PopupContainer"]
       36 CALL                             R4 3 -1
       37 CALL                             R1 -1 -1
       38 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R3 R3 K10 ["Localization"]
       25 GETTABLEKS                       R4 R2 K11 ["Util"]
       27 GETTABLEKS                       R4 R4 K12 ["counter"]
       29 GETTABLEKS                       R5 R2 K13 ["UI"]
       31 GETTABLEKS                       R6 R5 K14 ["CaptureFocus"]
       33 GETIMPORT                        R7 K5 [require]
       35 GETTABLEKS                       R8 R0 K15 ["Src"]
       37 GETTABLEKS                       R8 R8 K11 ["Util"]
       39 GETTABLEKS                       R8 R8 K16 ["Foundation"]
       41 CALL                             R7 1 1
       42 GETTABLEKS                       R8 R7 K17 ["Image"]
       44 GETTABLEKS                       R9 R7 K18 ["Text"]
       46 GETTABLEKS                       R10 R7 K19 ["Button"]
       48 GETTABLEKS                       R11 R7 K20 ["Enums"]
       50 GETTABLEKS                       R11 R11 K21 ["ButtonVariant"]
       52 GETTABLEKS                       R12 R7 K20 ["Enums"]
       54 GETTABLEKS                       R12 R12 K22 ["FillBehavior"]
       56 GETIMPORT                        R13 K5 [require]
       58 GETTABLEKS                       R14 R0 K15 ["Src"]
       60 GETTABLEKS                       R14 R14 K23 ["Components"]
       62 GETTABLEKS                       R14 R14 K24 ["CursorScope"]
       64 CALL                             R13 1 1
       65 GETIMPORT                        R14 K5 [require]
       67 GETTABLEKS                       R15 R0 K15 ["Src"]
       69 GETTABLEKS                       R15 R15 K16 ["Foundation"]
       71 GETTABLEKS                       R15 R15 K23 ["Components"]
       73 GETTABLEKS                       R15 R15 K25 ["Frame"]
       75 CALL                             R14 1 1
       76 GETIMPORT                        R15 K5 [require]
       78 GETTABLEKS                       R16 R0 K15 ["Src"]
       80 GETTABLEKS                       R16 R16 K16 ["Foundation"]
       82 GETTABLEKS                       R16 R16 K23 ["Components"]
       84 GETTABLEKS                       R16 R16 K26 ["OverMediaCloseButton"]
       86 CALL                             R15 1 1
       87 GETIMPORT                        R16 K5 [require]
       89 GETTABLEKS                       R17 R0 K15 ["Src"]
       91 GETTABLEKS                       R17 R17 K11 ["Util"]
       93 GETTABLEKS                       R17 R17 K27 ["Telemetry"]
       95 GETTABLEKS                       R17 R17 K28 ["TelemetryContext"]
       97 CALL                             R16 1 1
       98 GETIMPORT                        R17 K5 [require]
      100 GETTABLEKS                       R18 R0 K15 ["Src"]
      102 GETTABLEKS                       R18 R18 K11 ["Util"]
      104 GETTABLEKS                       R18 R18 K27 ["Telemetry"]
      106 GETTABLEKS                       R18 R18 K29 ["StartPageTelemetryEvent"]
      108 CALL                             R17 1 1
      109 GETIMPORT                        R18 K5 [require]
      111 GETTABLEKS                       R19 R0 K15 ["Src"]
      113 GETTABLEKS                       R19 R19 K11 ["Util"]
      115 GETTABLEKS                       R19 R19 K30 ["Services"]
      117 CALL                             R18 1 1
      118 GETTABLEKS                       R19 R18 K31 ["StartPageManager"]
      120 DUPCLOSURE                       R20 K32 [PROTO_3]
      121 CAPTURE                          VAL R16
      122 CAPTURE                          VAL R3
      123 CAPTURE                          VAL R4
      124 CAPTURE                          VAL R1
      125 CAPTURE                          VAL R14
      126 CAPTURE                          VAL R8
      127 CAPTURE                          VAL R15
      128 CAPTURE                          VAL R17
      129 CAPTURE                          VAL R9
      130 CAPTURE                          VAL R10
      131 CAPTURE                          VAL R11
      132 CAPTURE                          VAL R12
      133 CAPTURE                          VAL R19
      134 DUPCLOSURE                       R21 K33 [PROTO_5]
      135 CAPTURE                          VAL R1
      136 CAPTURE                          VAL R13
      137 CAPTURE                          VAL R6
      138 CAPTURE                          VAL R14
      139 CAPTURE                          VAL R20
      140 RETURN                           R21 1
