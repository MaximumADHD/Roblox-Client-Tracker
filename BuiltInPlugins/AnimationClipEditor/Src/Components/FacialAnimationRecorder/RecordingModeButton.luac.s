PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ToggleRecordingAndEndReview"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Localization"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R2 K2 ["Stylizer"]
        8 GETTABLEKS                       R4 R3 K3 ["button"]
       10 GETTABLEKS                       R5 R2 K4 ["Analytics"]
       12 GETTABLEKS                       R6 R2 K5 ["ReadOnly"]
       14 NEWCLOSURE                       R7 P0
       15 CAPTURE                          VAL R2
       16 CAPTURE                          VAL R5
       17 GETUPVAL                         R8 0
       18 GETTABLEKS                       R8 R8 K6 ["canUseFaceControlsEditor"]
       20 GETTABLEKS                       R9 R2 K7 ["RootInstance"]
       22 CALL                             R8 1 1
       23 LOADK                            R11 K8 ["FaceCapture"]
       24 LOADK                            R12 K9 ["MainButtonTitle"]
       25 NAMECALL                         R9 R1 K10 ["getText"]
       27 CALL                             R9 3 1
       28 GETTABLEKS                       R10 R3 K11 ["ikTheme"]
       30 GETTABLEKS                       R10 R10 K12 ["textSize"]
       32 GETTABLEKS                       R11 R3 K13 ["font"]
       34 GETUPVAL                         R12 1
       35 MOVE                             R13 R9
       36 MOVE                             R14 R10
       37 MOVE                             R15 R11
       38 GETIMPORT                        R16 K16 [Vector2.new]
       40 LOADN                            R17 1000
       41 LOADN                            R18 1000
       42 CALL                             R16 2 -1
       43 CALL                             R12 -1 1
       44 GETTABLEKS                       R14 R12 K18 ["X"]
       46 ADDK                             R13 R14 K17 [10]
       47 GETTABLEKS                       R14 R0 K0 ["props"]
       49 GETTABLEKS                       R14 R14 K7 ["RootInstance"]
       51 JUMPIFNOT                        R14 ; [+118]
       52 GETUPVAL                         R14 2
       53 GETTABLEKS                       R14 R14 K19 ["createElement"]
       55 LOADK                            R15 K20 ["Frame"]
       56 DUPTABLE                         R16 K28 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["AnchorPoint"], ["LayoutOrder"] = 3}]
       57 GETTABLEKS                       R17 R2 K21 ["Position"]
       59 SETTABLEKS                       R17 R16 K21 ["Position"]
       61 GETIMPORT                        R17 K31 [UDim2.fromOffset]
       63 MOVE                             R18 R13
       64 LOADN                            R19 18
       65 CALL                             R17 2 1
       66 SETTABLEKS                       R17 R16 K22 ["Size"]
       68 GETIMPORT                        R17 K16 [Vector2.new]
       70 LOADN                            R18 0
       71 LOADK                            R19 K32 [0.5]
       72 CALL                             R17 2 1
       73 SETTABLEKS                       R17 R16 K25 ["AnchorPoint"]
       75 DUPTABLE                         R17 K34 [{"FaceControlsEditorButton"}]
       76 GETTABLEKS                       R18 R2 K7 ["RootInstance"]
       78 JUMPIFNOT                        R18 ; [+88]
       79 MOVE                             R18 R8
       80 JUMPIFNOT                        R18 ; [+86]
       81 GETUPVAL                         R18 2
       82 GETTABLEKS                       R18 R18 K19 ["createElement"]
       84 GETUPVAL                         R19 3
       85 DUPTABLE                         R20 K40 [{["Style"], ["StyleModifier"], ["Size"], ["IsDisabled"] = True, ["OnClick"]}]
       86 GETTABLEKS                       R22 R2 K41 ["inReviewState"]
       88 JUMPIFNOT                        R22 ; [+2]
       89 LOADK                            R21 K42 ["RoundPrimary"]
       90 JUMP                             ; [+2]
       91 GETTABLEKS                       R21 R4 K43 ["FaceControlsEditorDefault"]
       93 SETTABLEKS                       R21 R20 K35 ["Style"]
       95 JUMPIFNOT                        R6 ; [+4]
       96 GETUPVAL                         R21 4
       97 GETTABLEKS                       R21 R21 K44 ["Disabled"]
       99 JUMP                             ; [+1]
      100 LOADNIL                          R21
      101 SETTABLEKS                       R21 R20 K36 ["StyleModifier"]
      103 GETIMPORT                        R21 K46 [UDim2.fromScale]
      105 LOADN                            R22 1
      106 LOADN                            R23 1
      107 CALL                             R21 2 1
      108 SETTABLEKS                       R21 R20 K22 ["Size"]
      110 SETTABLEKS                       R7 R20 K39 ["OnClick"]
      112 DUPTABLE                         R21 K48 [{"Label"}]
      113 GETUPVAL                         R22 2
      114 GETTABLEKS                       R22 R22 K19 ["createElement"]
      116 LOADK                            R23 K49 ["TextLabel"]
      117 DUPTABLE                         R24 K55 [{["BackgroundTransparency"] = 1, ["Size"], ["TextYAlignment"], ["TextSize"], ["Text"], ["Font"], ["TextColor3"]}]
      118 GETIMPORT                        R25 K46 [UDim2.fromScale]
      120 LOADN                            R26 1
      121 LOADN                            R27 1
      122 CALL                             R25 2 1
      123 SETTABLEKS                       R25 R24 K22 ["Size"]
      125 GETIMPORT                        R25 K58 [Enum.TextYAlignment.Center]
      127 SETTABLEKS                       R25 R24 K50 ["TextYAlignment"]
      129 SETTABLEKS                       R10 R24 K51 ["TextSize"]
      131 SETTABLEKS                       R9 R24 K52 ["Text"]
      133 SETTABLEKS                       R11 R24 K53 ["Font"]
      135 GETTABLEKS                       R25 R3 K11 ["ikTheme"]
      137 GETTABLEKS                       R25 R25 K59 ["textColor"]
      139 SETTABLEKS                       R25 R24 K54 ["TextColor3"]
      141 DUPTABLE                         R25 K61 [{"TeachingCallout"}]
      142 GETTABLEKS                       R27 R2 K7 ["RootInstance"]
      144 JUMPIFNOT                        R27 ; [+15]
      145 JUMPIFNOT                        R8 ; [+14]
      146 GETUPVAL                         R26 2
      147 GETTABLEKS                       R26 R26 K19 ["createElement"]
      149 GETUPVAL                         R27 5
      150 DUPTABLE                         R28 K67 [{["Offset"], ["DefinitionId"] = "FaceRecorderCallout", ["LocationId"] = "RecordingModeButton"}]
      151 GETIMPORT                        R29 K16 [Vector2.new]
      153 LOADN                            R30 0
      154 LOADN                            R31 6
      155 CALL                             R29 2 1
      156 SETTABLEKS                       R29 R28 K62 ["Offset"]
      158 CALL                             R26 2 1
      159 JUMP                             ; [+1]
      160 LOADNIL                          R26
      161 SETTABLEKS                       R26 R25 K60 ["TeachingCallout"]
      163 CALL                             R22 3 1
      164 SETTABLEKS                       R22 R21 K47 ["Label"]
      166 CALL                             R18 3 1
      167 SETTABLEKS                       R18 R17 K33 ["FaceControlsEditorButton"]
      169 CALL                             R14 3 1
      170 RETURN                           R14 1

PROTO_3:
        0 DUPTABLE                         R2 K3 [{"inReviewState", "ReadOnly", "RootInstance"}]
        1 GETTABLEKS                       R3 R0 K4 ["Status"]
        3 GETTABLEKS                       R3 R3 K0 ["inReviewState"]
        5 SETTABLEKS                       R3 R2 K0 ["inReviewState"]
        7 GETTABLEKS                       R3 R0 K4 ["Status"]
        9 GETTABLEKS                       R3 R3 K1 ["ReadOnly"]
       11 SETTABLEKS                       R3 R2 K1 ["ReadOnly"]
       13 GETTABLEKS                       R3 R0 K4 ["Status"]
       15 GETTABLEKS                       R3 R3 K2 ["RootInstance"]
       17 SETTABLEKS                       R3 R2 K2 ["RootInstance"]
       19 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R1 K1 [{"ToggleRecordingAndEndReview"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["ToggleRecordingAndEndReview"]
        6 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["RoactRodux"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["UI"]
       30 GETTABLEKS                       R4 R4 K11 ["Button"]
       32 GETTABLEKS                       R5 R3 K12 ["Util"]
       34 GETTABLEKS                       R6 R5 K13 ["StyleModifier"]
       36 GETTABLEKS                       R7 R3 K12 ["Util"]
       38 GETTABLEKS                       R7 R7 K14 ["GetTextSize"]
       40 GETTABLEKS                       R8 R3 K15 ["ContextServices"]
       42 GETTABLEKS                       R9 R8 K16 ["withContext"]
       44 GETIMPORT                        R10 K5 [require]
       46 GETTABLEKS                       R11 R0 K17 ["Src"]
       48 GETTABLEKS                       R11 R11 K12 ["Util"]
       50 GETTABLEKS                       R11 R11 K18 ["RigUtils"]
       52 CALL                             R10 1 1
       53 GETIMPORT                        R11 K5 [require]
       55 GETTABLEKS                       R12 R0 K17 ["Src"]
       57 GETTABLEKS                       R12 R12 K19 ["Thunks"]
       59 GETTABLEKS                       R12 R12 K20 ["Recording"]
       61 GETTABLEKS                       R12 R12 K21 ["ToggleRecordingAndEndReview"]
       63 CALL                             R11 1 1
       64 GETIMPORT                        R12 K5 [require]
       66 GETTABLEKS                       R13 R0 K17 ["Src"]
       68 GETTABLEKS                       R13 R13 K22 ["Components"]
       70 GETTABLEKS                       R13 R13 K23 ["TeachingCallout"]
       72 CALL                             R12 1 1
       73 GETTABLEKS                       R13 R1 K24 ["PureComponent"]
       75 LOADK                            R15 K25 ["RecordingModeButton"]
       76 NAMECALL                         R13 R13 K26 ["extend"]
       78 CALL                             R13 2 1
       79 DUPCLOSURE                       R14 K27 [PROTO_0]
       80 SETTABLEKS                       R14 R13 K28 ["init"]
       82 DUPCLOSURE                       R14 K29 [PROTO_2]
       83 CAPTURE                          VAL R10
       84 CAPTURE                          VAL R7
       85 CAPTURE                          VAL R1
       86 CAPTURE                          VAL R4
       87 CAPTURE                          VAL R6
       88 CAPTURE                          VAL R12
       89 SETTABLEKS                       R14 R13 K30 ["render"]
       91 MOVE                             R14 R9
       92 DUPTABLE                         R15 K34 [{"Stylizer", "Localization", "Analytics"}]
       93 GETTABLEKS                       R16 R8 K31 ["Stylizer"]
       95 SETTABLEKS                       R16 R15 K31 ["Stylizer"]
       97 GETTABLEKS                       R16 R8 K32 ["Localization"]
       99 SETTABLEKS                       R16 R15 K32 ["Localization"]
      101 GETTABLEKS                       R16 R8 K33 ["Analytics"]
      103 SETTABLEKS                       R16 R15 K33 ["Analytics"]
      105 CALL                             R14 1 1
      106 MOVE                             R15 R13
      107 CALL                             R14 1 1
      108 MOVE                             R13 R14
      109 DUPCLOSURE                       R14 K35 [PROTO_3]
      110 DUPCLOSURE                       R15 K36 [PROTO_5]
      111 CAPTURE                          VAL R11
      112 GETTABLEKS                       R16 R2 K37 ["connect"]
      114 MOVE                             R17 R14
      115 MOVE                             R18 R15
      116 CALL                             R16 2 1
      117 MOVE                             R17 R13
      118 CALL                             R16 1 -1
      119 RETURN                           R16 -1
