PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 CALL                             R2 0 -1
        3 NAMECALL                         R0 R0 K0 ["openLink"]
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["openLink"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["use"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 2
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 3
        9 CALL                             R3 0 1
       10 GETUPVAL                         R4 3
       11 CALL                             R4 0 1
       12 GETUPVAL                         R5 3
       13 CALL                             R5 0 1
       14 GETUPVAL                         R6 4
       15 GETTABLEKS                       R6 R6 K1 ["createElement"]
       17 GETUPVAL                         R7 5
       18 DUPTABLE                         R8 K9 [{["ClipsDescendants"] = True, ["tag"] = "size-full-0 auto-y stroke-default radius-medium", ["stateLayer"], ["testId"] = "--start-page-PublishEligibilityBanner"}]
       19 DUPTABLE                         R9 K11 [{"affordance"}]
       20 GETUPVAL                         R10 6
       21 GETTABLEKS                       R10 R10 K12 ["None"]
       23 SETTABLEKS                       R10 R9 K10 ["affordance"]
       25 SETTABLEKS                       R9 R8 K6 ["stateLayer"]
       27 DUPTABLE                         R9 K14 [{"CityImage"}]
       28 GETUPVAL                         R10 4
       29 GETTABLEKS                       R10 R10 K1 ["createElement"]
       31 GETUPVAL                         R11 7
       32 DUPTABLE                         R12 K18 [{["ZIndex"] = 1, ["tag"] = "size-full-0 auto-y"}]
       33 DUPTABLE                         R13 K21 [{"BackgroundImage", "Container"}]
       34 GETUPVAL                         R14 4
       35 GETTABLEKS                       R14 R14 K1 ["createElement"]
       37 GETUPVAL                         R15 8
       38 DUPTABLE                         R16 K26 [{["Image"] = "rbxassetid://139623189013485", ["ScaleType"], ["tag"] = "align-x-right size-full padding-medium radius-medium bg-over-media-0"}]
       39 GETIMPORT                        R17 K29 [Enum.ScaleType.Crop]
       41 SETTABLEKS                       R17 R16 K24 ["ScaleType"]
       43 DUPTABLE                         R17 K31 [{"Gradient"}]
       44 GETUPVAL                         R18 4
       45 GETTABLEKS                       R18 R18 K1 ["createElement"]
       47 LOADK                            R19 K32 ["UIGradient"]
       48 DUPTABLE                         R20 K34 [{"Transparency"}]
       49 GETUPVAL                         R21 9
       50 SETTABLEKS                       R21 R20 K33 ["Transparency"]
       52 CALL                             R18 2 1
       53 SETTABLEKS                       R18 R17 K30 ["Gradient"]
       55 CALL                             R14 3 1
       56 SETTABLEKS                       R14 R13 K19 ["BackgroundImage"]
       58 GETUPVAL                         R14 4
       59 GETTABLEKS                       R14 R14 K1 ["createElement"]
       61 GETUPVAL                         R15 5
       62 DUPTABLE                         R16 K39 [{["ZIndex"] = 2, ["padding"], ["Size"], ["tag"] = "col gap-xlarge auto-y"}]
       63 DUPTABLE                         R17 K43 [{"left", "top", "bottom"}]
       64 GETIMPORT                        R18 K46 [UDim.new]
       66 LOADN                            R19 0
       67 GETTABLEKS                       R20 R1 K37 ["Size"]
       69 GETTABLEKS                       R20 R20 K47 ["Size_800"]
       71 CALL                             R18 2 1
       72 SETTABLEKS                       R18 R17 K40 ["left"]
       74 GETIMPORT                        R18 K46 [UDim.new]
       76 LOADN                            R19 0
       77 GETTABLEKS                       R20 R1 K37 ["Size"]
       79 GETTABLEKS                       R20 R20 K47 ["Size_800"]
       81 CALL                             R18 2 1
       82 SETTABLEKS                       R18 R17 K41 ["top"]
       84 GETIMPORT                        R18 K46 [UDim.new]
       86 LOADN                            R19 0
       87 GETTABLEKS                       R20 R1 K37 ["Size"]
       89 GETTABLEKS                       R20 R20 K47 ["Size_800"]
       91 CALL                             R18 2 1
       92 SETTABLEKS                       R18 R17 K42 ["bottom"]
       94 SETTABLEKS                       R17 R16 K36 ["padding"]
       96 GETIMPORT                        R17 K50 [UDim2.fromScale]
       98 LOADK                            R18 K51 [0.5]
       99 LOADN                            R19 0
      100 CALL                             R17 2 1
      101 SETTABLEKS                       R17 R16 K37 ["Size"]
      103 DUPTABLE                         R17 K54 [{"Text", "Buttons"}]
      104 GETUPVAL                         R18 4
      105 GETTABLEKS                       R18 R18 K1 ["createElement"]
      107 GETUPVAL                         R19 7
      108 DUPTABLE                         R20 K57 [{["LayoutOrder"], ["tag"] = "col gap-small size-full-0 auto-y"}]
      109 MOVE                             R21 R3
      110 CALL                             R21 0 1
      111 SETTABLEKS                       R21 R20 K55 ["LayoutOrder"]
      113 DUPTABLE                         R21 K60 [{"Title", "Description"}]
      114 GETUPVAL                         R22 4
      115 GETTABLEKS                       R22 R22 K1 ["createElement"]
      117 GETUPVAL                         R23 10
      118 DUPTABLE                         R24 K62 [{["Text"], ["LayoutOrder"], ["tag"] = "size-full-0 auto-y text-heading-medium text-align-x-left content-emphasis"}]
      119 LOADK                            R27 K63 ["Plugin"]
      120 LOADK                            R28 K64 ["PublishEligibilityBanner.Title"]
      121 NAMECALL                         R25 R0 K65 ["getText"]
      123 CALL                             R25 3 1
      124 SETTABLEKS                       R25 R24 K52 ["Text"]
      126 MOVE                             R25 R4
      127 CALL                             R25 0 1
      128 SETTABLEKS                       R25 R24 K55 ["LayoutOrder"]
      130 CALL                             R22 2 1
      131 SETTABLEKS                       R22 R21 K58 ["Title"]
      133 GETUPVAL                         R22 4
      134 GETTABLEKS                       R22 R22 K1 ["createElement"]
      136 GETUPVAL                         R23 10
      137 DUPTABLE                         R24 K68 [{["Text"], ["TextWrapped"] = True, ["LayoutOrder"], ["tag"] = "size-full-0 auto-y text-body-medium text-align-x-left content-emphasis"}]
      138 LOADK                            R27 K63 ["Plugin"]
      139 LOADK                            R28 K69 ["PublishEligibilityBanner.Description"]
      140 NAMECALL                         R25 R0 K65 ["getText"]
      142 CALL                             R25 3 1
      143 SETTABLEKS                       R25 R24 K52 ["Text"]
      145 MOVE                             R25 R4
      146 CALL                             R25 0 1
      147 SETTABLEKS                       R25 R24 K55 ["LayoutOrder"]
      149 CALL                             R22 2 1
      150 SETTABLEKS                       R22 R21 K59 ["Description"]
      152 CALL                             R18 3 1
      153 SETTABLEKS                       R18 R17 K52 ["Text"]
      155 GETUPVAL                         R18 4
      156 GETTABLEKS                       R18 R18 K1 ["createElement"]
      158 GETUPVAL                         R19 7
      159 DUPTABLE                         R20 K71 [{["LayoutOrder"], ["tag"] = "row gap-small auto-xy"}]
      160 MOVE                             R21 R3
      161 CALL                             R21 0 1
      162 SETTABLEKS                       R21 R20 K55 ["LayoutOrder"]
      164 DUPTABLE                         R21 K74 [{"CheckEligibilityButton", "LearnMoreButton"}]
      165 GETUPVAL                         R22 4
      166 GETTABLEKS                       R22 R22 K1 ["createElement"]
      168 GETUPVAL                         R23 11
      169 DUPTABLE                         R24 K79 [{"size", "variant", "LayoutOrder", "onActivated", "text"}]
      170 GETUPVAL                         R25 12
      171 GETTABLEKS                       R25 R25 K80 ["Medium"]
      173 SETTABLEKS                       R25 R24 K75 ["size"]
      175 GETUPVAL                         R25 13
      176 GETTABLEKS                       R25 R25 K81 ["Emphasis"]
      178 SETTABLEKS                       R25 R24 K76 ["variant"]
      180 MOVE                             R25 R5
      181 CALL                             R25 0 1
      182 SETTABLEKS                       R25 R24 K55 ["LayoutOrder"]
      184 DUPCLOSURE                       R25 K82 [PROTO_0]
      185 CAPTURE                          UPVAL U14
      186 CAPTURE                          UPVAL U15
      187 SETTABLEKS                       R25 R24 K77 ["onActivated"]
      189 LOADK                            R27 K63 ["Plugin"]
      190 LOADK                            R28 K83 ["PublishEligibilityBanner.CheckEligibilityAction"]
      191 NAMECALL                         R25 R0 K65 ["getText"]
      193 CALL                             R25 3 1
      194 SETTABLEKS                       R25 R24 K78 ["text"]
      196 CALL                             R22 2 1
      197 SETTABLEKS                       R22 R21 K72 ["CheckEligibilityButton"]
      199 JUMPIFEQKS                       R2 K84 [""] ; [+34]
      201 GETUPVAL                         R22 4
      202 GETTABLEKS                       R22 R22 K1 ["createElement"]
      204 GETUPVAL                         R23 11
      205 DUPTABLE                         R24 K79 [{"size", "variant", "LayoutOrder", "onActivated", "text"}]
      206 GETUPVAL                         R25 12
      207 GETTABLEKS                       R25 R25 K80 ["Medium"]
      209 SETTABLEKS                       R25 R24 K75 ["size"]
      211 GETUPVAL                         R25 13
      212 GETTABLEKS                       R25 R25 K85 ["Standard"]
      214 SETTABLEKS                       R25 R24 K76 ["variant"]
      216 MOVE                             R25 R5
      217 CALL                             R25 0 1
      218 SETTABLEKS                       R25 R24 K55 ["LayoutOrder"]
      220 NEWCLOSURE                       R25 P1
      221 CAPTURE                          UPVAL U14
      222 CAPTURE                          VAL R2
      223 SETTABLEKS                       R25 R24 K77 ["onActivated"]
      225 LOADK                            R27 K63 ["Plugin"]
      226 LOADK                            R28 K86 ["PublishEligibilityBanner.LearnMoreAction"]
      227 NAMECALL                         R25 R0 K65 ["getText"]
      229 CALL                             R25 3 1
      230 SETTABLEKS                       R25 R24 K78 ["text"]
      232 CALL                             R22 2 1
      233 JUMP                             ; [+1]
      234 LOADNIL                          R22
      235 SETTABLEKS                       R22 R21 K73 ["LearnMoreButton"]
      237 CALL                             R18 3 1
      238 SETTABLEKS                       R18 R17 K53 ["Buttons"]
      240 CALL                             R14 3 1
      241 SETTABLEKS                       R14 R13 K20 ["Container"]
      243 CALL                             R10 3 1
      244 SETTABLEKS                       R10 R9 K13 ["CityImage"]
      246 CALL                             R6 3 -1
      247 RETURN                           R6 -1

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
       21 GETTABLEKS                       R3 R2 K9 ["Util"]
       23 GETTABLEKS                       R3 R3 K10 ["counter"]
       25 GETTABLEKS                       R4 R2 K11 ["ContextServices"]
       27 GETTABLEKS                       R4 R4 K12 ["Localization"]
       29 GETIMPORT                        R5 K5 [require]
       31 GETTABLEKS                       R6 R0 K13 ["Src"]
       33 GETTABLEKS                       R6 R6 K9 ["Util"]
       35 GETTABLEKS                       R6 R6 K14 ["Services"]
       37 CALL                             R5 1 1
       38 GETTABLEKS                       R6 R5 K15 ["StartPageManager"]
       40 GETIMPORT                        R7 K5 [require]
       42 GETTABLEKS                       R8 R0 K13 ["Src"]
       44 GETTABLEKS                       R8 R8 K9 ["Util"]
       46 GETTABLEKS                       R8 R8 K16 ["Foundation"]
       48 CALL                             R7 1 1
       49 GETTABLEKS                       R8 R7 K17 ["Text"]
       51 GETTABLEKS                       R9 R7 K18 ["Image"]
       53 GETTABLEKS                       R10 R7 K19 ["Button"]
       55 GETTABLEKS                       R11 R7 K20 ["View"]
       57 GETTABLEKS                       R12 R7 K21 ["Hooks"]
       59 GETTABLEKS                       R12 R12 K22 ["useTokens"]
       61 GETTABLEKS                       R13 R7 K23 ["Enums"]
       63 GETTABLEKS                       R13 R13 K24 ["ButtonVariant"]
       65 GETTABLEKS                       R14 R7 K23 ["Enums"]
       67 GETTABLEKS                       R14 R14 K25 ["InputSize"]
       69 GETTABLEKS                       R15 R7 K23 ["Enums"]
       71 GETTABLEKS                       R15 R15 K26 ["StateLayerAffordance"]
       73 GETIMPORT                        R16 K5 [require]
       75 GETTABLEKS                       R17 R0 K13 ["Src"]
       77 GETTABLEKS                       R17 R17 K16 ["Foundation"]
       79 GETTABLEKS                       R17 R17 K27 ["Components"]
       81 GETTABLEKS                       R17 R17 K28 ["Frame"]
       83 CALL                             R16 1 1
       84 GETIMPORT                        R17 K5 [require]
       86 GETTABLEKS                       R18 R0 K13 ["Src"]
       88 GETTABLEKS                       R18 R18 K29 ["SharedFlags"]
       90 GETTABLEKS                       R18 R18 K30 ["getFStringStartPagePublishEligibilityCheckLink"]
       92 CALL                             R17 1 1
       93 GETIMPORT                        R18 K5 [require]
       95 GETTABLEKS                       R19 R0 K13 ["Src"]
       97 GETTABLEKS                       R19 R19 K29 ["SharedFlags"]
       99 GETTABLEKS                       R19 R19 K31 ["getFStringStartPagePublishEligibilityLearnMoreLink"]
      101 CALL                             R18 1 1
      102 GETIMPORT                        R19 K34 [NumberSequence.new]
      104 NEWTABLE                         R20 0 3
      106 GETIMPORT                        R21 K36 [NumberSequenceKeypoint.new]
      108 LOADN                            R22 0
      109 LOADK                            R23 K37 [0.95]
      110 CALL                             R21 2 1
      111 GETIMPORT                        R22 K36 [NumberSequenceKeypoint.new]
      113 LOADK                            R23 K38 [0.7235]
      114 LOADK                            R24 K39 [0.1]
      115 CALL                             R22 2 1
      116 GETIMPORT                        R23 K36 [NumberSequenceKeypoint.new]
      118 LOADN                            R24 1
      119 LOADN                            R25 0
      120 CALL                             R23 2 -1
      121 SETLIST                          R20 R21 -1 [1]
      123 CALL                             R19 1 1
      124 DUPCLOSURE                       R20 K40 [PROTO_2]
      125 CAPTURE                          VAL R4
      126 CAPTURE                          VAL R12
      127 CAPTURE                          VAL R18
      128 CAPTURE                          VAL R3
      129 CAPTURE                          VAL R1
      130 CAPTURE                          VAL R11
      131 CAPTURE                          VAL R15
      132 CAPTURE                          VAL R16
      133 CAPTURE                          VAL R9
      134 CAPTURE                          VAL R19
      135 CAPTURE                          VAL R8
      136 CAPTURE                          VAL R10
      137 CAPTURE                          VAL R14
      138 CAPTURE                          VAL R13
      139 CAPTURE                          VAL R6
      140 CAPTURE                          VAL R17
      141 RETURN                           R20 1
