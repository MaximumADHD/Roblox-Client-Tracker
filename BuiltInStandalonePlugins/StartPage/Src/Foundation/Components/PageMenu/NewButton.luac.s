PROTO_0:
        0 DUPTABLE                         R1 K1 [{"Transparency"}]
        1 SETTABLEKS                       R0 R1 K0 ["Transparency"]
        3 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 0
        6 DUPCLOSURE                       R2 K0 [PROTO_0]
        7 NAMECALL                         R0 R0 K1 ["map"]
        9 CALL                             R0 2 -1
       10 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 LOADN                            R3 0
        3 LOADB                            R4 0
        4 LOADB                            R5 0
        5 LOADB                            R6 0
        6 GETUPVAL                         R7 2
        7 GETTABLEKS                       R7 R7 K0 ["get"]
        9 CALL                             R7 0 -1
       10 NAMECALL                         R0 R0 K1 ["openPlace"]
       12 CALL                             R0 -1 0
       13 GETUPVAL                         R0 3
       14 JUMPIFNOT                        R0 ; [+6]
       15 GETUPVAL                         R0 4
       16 GETUPVAL                         R2 5
       17 DUPTABLE                         R3 K8 [{["telemetryType"] = "interaction", ["telemetrySubtype"] = "place_open", ["action"] = "new_file"}]
       18 NAMECALL                         R0 R0 K9 ["log"]
       20 CALL                             R0 3 0
       21 RETURN                           R0 0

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
       11 CALL                             R4 0 1
       12 GETTABLEKS                       R5 R0 K1 ["labelTransparency"]
       14 GETUPVAL                         R6 4
       15 GETTABLEKS                       R6 R6 K2 ["useMemo"]
       17 NEWCLOSURE                       R7 P0
       18 CAPTURE                          VAL R5
       19 NEWTABLE                         R8 0 1
       21 MOVE                             R9 R5
       22 SETLIST                          R8 R9 1 [1]
       24 CALL                             R6 2 1
       25 GETUPVAL                         R7 5
       26 LOADK                            R8 K3 ["PointingHand"]
       27 CALL                             R7 1 1
       28 LOADK                            R10 K4 ["Plugin"]
       29 LOADK                            R11 K5 ["NewExperience"]
       30 NAMECALL                         R8 R2 K6 ["getText"]
       32 CALL                             R8 3 1
       33 GETUPVAL                         R9 4
       34 GETTABLEKS                       R9 R9 K7 ["createElement"]
       36 GETUPVAL                         R10 6
       37 DUPTABLE                         R11 K12 [{"LayoutOrder", "onActivated", "onStateChanged", "tag"}]
       38 GETTABLEKS                       R12 R0 K8 ["LayoutOrder"]
       40 SETTABLEKS                       R12 R11 K8 ["LayoutOrder"]
       42 NEWCLOSURE                       R12 P1
       43 CAPTURE                          UPVAL U7
       44 CAPTURE                          UPVAL U8
       45 CAPTURE                          UPVAL U9
       46 CAPTURE                          UPVAL U10
       47 CAPTURE                          VAL R1
       48 CAPTURE                          UPVAL U11
       49 SETTABLEKS                       R12 R11 K9 ["onActivated"]
       51 SETTABLEKS                       R7 R11 K10 ["onStateChanged"]
       53 LOADK                            R12 K13 ["row align-x-left align-y-center radius-medium %*"]
       54 GETUPVAL                         R15 12
       55 JUMPIFNOT                        R15 ; [+7]
       56 GETTABLEKS                       R15 R0 K14 ["isCollapsed"]
       58 JUMPIFNOT                        R15 ; [+2]
       59 LOADK                            R14 K15 ["auto-xy gap-large padding-x-medium padding-y-small"]
       60 JUMP                             ; [+3]
       61 LOADK                            R14 K16 ["size-full-0 auto-y gap-large padding-x-medium padding-y-small"]
       62 JUMP                             ; [+1]
       63 LOADK                            R14 K17 ["auto-xy gap-medium padding-medium"]
       64 NAMECALL                         R12 R12 K18 ["format"]
       66 CALL                             R12 2 1
       67 SETTABLEKS                       R12 R11 K11 ["tag"]
       69 DUPTABLE                         R12 K21 [{"PlusIcon", "Text"}]
       70 GETUPVAL                         R13 4
       71 GETTABLEKS                       R13 R13 K7 ["createElement"]
       73 GETUPVAL                         R14 6
       74 DUPTABLE                         R15 K23 [{["LayoutOrder"], ["tag"] = "row align-x-center align-y-center size-600 radius-circle bg-system-emphasis"}]
       75 MOVE                             R16 R3
       76 CALL                             R16 0 1
       77 SETTABLEKS                       R16 R15 K8 ["LayoutOrder"]
       79 GETUPVAL                         R16 4
       80 GETTABLEKS                       R16 R16 K7 ["createElement"]
       82 GETUPVAL                         R17 13
       83 DUPTABLE                         R18 K28 [{"name", "size", "variant", "style"}]
       84 GETUPVAL                         R19 14
       85 GETTABLEKS                       R19 R19 K29 ["PlusSmall"]
       87 SETTABLEKS                       R19 R18 K24 ["name"]
       89 GETUPVAL                         R19 15
       90 GETTABLEKS                       R19 R19 K30 ["Small"]
       92 SETTABLEKS                       R19 R18 K25 ["size"]
       94 GETUPVAL                         R19 16
       95 GETTABLEKS                       R19 R19 K31 ["Filled"]
       97 SETTABLEKS                       R19 R18 K26 ["variant"]
       99 GETTABLEKS                       R19 R4 K32 ["Color"]
      101 GETTABLEKS                       R19 R19 K33 ["ActionEmphasis"]
      103 GETTABLEKS                       R19 R19 K34 ["Foreground"]
      105 SETTABLEKS                       R19 R18 K27 ["style"]
      107 CALL                             R16 2 -1
      108 CALL                             R13 -1 1
      109 SETTABLEKS                       R13 R12 K19 ["PlusIcon"]
      111 GETTABLEKS                       R14 R0 K14 ["isCollapsed"]
      113 JUMPIFNOT                        R14 ; [+2]
      114 LOADNIL                          R13
      115 JUMP                             ; [+25]
      116 GETUPVAL                         R13 4
      117 GETTABLEKS                       R13 R13 K7 ["createElement"]
      119 GETUPVAL                         R14 17
      120 DUPTABLE                         R15 K36 [{"Text", "LayoutOrder", "textStyle", "tag"}]
      121 SETTABLEKS                       R8 R15 K20 ["Text"]
      123 MOVE                             R16 R3
      124 CALL                             R16 0 1
      125 SETTABLEKS                       R16 R15 K8 ["LayoutOrder"]
      127 SETTABLEKS                       R6 R15 K35 ["textStyle"]
      129 LOADK                            R16 K37 ["auto-xy text-align-x-left %*"]
      130 GETUPVAL                         R19 12
      131 JUMPIFNOT                        R19 ; [+2]
      132 LOADK                            R18 K38 ["text-label-medium text-truncate-end content-default"]
      133 JUMP                             ; [+1]
      134 LOADK                            R18 K39 ["text-title-medium content-emphasis"]
      135 NAMECALL                         R16 R16 K18 ["format"]
      137 CALL                             R16 2 1
      138 SETTABLEKS                       R16 R15 K11 ["tag"]
      140 CALL                             R13 2 1
      141 SETTABLEKS                       R13 R12 K20 ["Text"]
      143 CALL                             R9 3 1
      144 GETTABLEKS                       R10 R0 K14 ["isCollapsed"]
      146 JUMPIFNOT                        R10 ; [+19]
      147 GETUPVAL                         R10 4
      148 GETTABLEKS                       R10 R10 K7 ["createElement"]
      150 GETUPVAL                         R11 18
      151 DUPTABLE                         R12 K42 [{"title", "align", "LayoutOrder"}]
      152 SETTABLEKS                       R8 R12 K40 ["title"]
      154 GETUPVAL                         R13 19
      155 GETTABLEKS                       R13 R13 K43 ["Center"]
      157 SETTABLEKS                       R13 R12 K41 ["align"]
      159 GETTABLEKS                       R13 R0 K8 ["LayoutOrder"]
      161 SETTABLEKS                       R13 R12 K8 ["LayoutOrder"]
      163 MOVE                             R13 R9
      164 CALL                             R10 3 -1
      165 RETURN                           R10 -1
      166 RETURN                           R9 1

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
       29 GETIMPORT                        R5 K5 [require]
       31 GETTABLEKS                       R6 R0 K13 ["Src"]
       33 GETTABLEKS                       R6 R6 K11 ["Util"]
       35 GETTABLEKS                       R6 R6 K14 ["Foundation"]
       37 CALL                             R5 1 1
       38 GETTABLEKS                       R6 R5 K15 ["View"]
       40 GETTABLEKS                       R7 R5 K16 ["Text"]
       42 GETTABLEKS                       R8 R5 K17 ["Icon"]
       44 GETTABLEKS                       R9 R5 K18 ["Tooltip"]
       46 GETTABLEKS                       R10 R5 K19 ["Enums"]
       48 GETTABLEKS                       R10 R10 K20 ["PopoverAlign"]
       50 GETTABLEKS                       R11 R5 K19 ["Enums"]
       52 GETTABLEKS                       R11 R11 K21 ["IconName"]
       54 GETTABLEKS                       R12 R5 K19 ["Enums"]
       56 GETTABLEKS                       R12 R12 K22 ["IconVariant"]
       58 GETTABLEKS                       R13 R5 K19 ["Enums"]
       60 GETTABLEKS                       R13 R13 K23 ["IconSize"]
       62 GETTABLEKS                       R14 R5 K24 ["Hooks"]
       64 GETTABLEKS                       R14 R14 K25 ["useTokens"]
       66 GETIMPORT                        R15 K5 [require]
       68 GETTABLEKS                       R16 R0 K13 ["Src"]
       70 GETTABLEKS                       R16 R16 K24 ["Hooks"]
       72 GETTABLEKS                       R16 R16 K26 ["useOnStateChangedCursor"]
       74 CALL                             R15 1 1
       75 GETIMPORT                        R16 K5 [require]
       77 GETTABLEKS                       R17 R0 K13 ["Src"]
       79 GETTABLEKS                       R17 R17 K11 ["Util"]
       81 GETTABLEKS                       R17 R17 K27 ["Services"]
       83 CALL                             R16 1 1
       84 GETTABLEKS                       R17 R16 K28 ["StartPageManager"]
       86 GETIMPORT                        R18 K5 [require]
       88 GETTABLEKS                       R19 R0 K13 ["Src"]
       90 GETTABLEKS                       R19 R19 K11 ["Util"]
       92 GETTABLEKS                       R19 R19 K29 ["SessionChannel"]
       94 CALL                             R18 1 1
       95 GETIMPORT                        R19 K5 [require]
       97 GETTABLEKS                       R20 R0 K13 ["Src"]
       99 GETTABLEKS                       R20 R20 K30 ["SharedFlags"]
      101 GETTABLEKS                       R20 R20 K31 ["getFFlagLuaStartPagePlaceOpenAttributionTelemetry"]
      103 CALL                             R19 1 1
      104 CALL                             R19 0 1
      105 GETIMPORT                        R20 K5 [require]
      107 GETTABLEKS                       R21 R0 K13 ["Src"]
      109 GETTABLEKS                       R21 R21 K11 ["Util"]
      111 GETTABLEKS                       R21 R21 K32 ["Telemetry"]
      113 GETTABLEKS                       R21 R21 K33 ["TelemetryContext"]
      115 CALL                             R20 1 1
      116 GETIMPORT                        R21 K5 [require]
      118 GETTABLEKS                       R22 R0 K13 ["Src"]
      120 GETTABLEKS                       R22 R22 K11 ["Util"]
      122 GETTABLEKS                       R22 R22 K32 ["Telemetry"]
      124 GETTABLEKS                       R22 R22 K34 ["StartPageTelemetryEvent"]
      126 CALL                             R21 1 1
      127 GETIMPORT                        R22 K5 [require]
      129 GETTABLEKS                       R23 R0 K13 ["Src"]
      131 GETTABLEKS                       R23 R23 K30 ["SharedFlags"]
      133 GETTABLEKS                       R23 R23 K35 ["getFStringStudioDefaultNewTemplatePlaceId"]
      135 CALL                             R22 1 1
      136 CALL                             R22 0 1
      137 GETIMPORT                        R23 K5 [require]
      139 GETTABLEKS                       R24 R0 K13 ["Src"]
      141 GETTABLEKS                       R24 R24 K30 ["SharedFlags"]
      143 GETTABLEKS                       R24 R24 K36 ["getFFlagLuaStartPageNavigationRail"]
      145 CALL                             R23 1 1
      146 CALL                             R23 0 1
      147 DUPCLOSURE                       R24 K37 [PROTO_3]
      148 CAPTURE                          VAL R20
      149 CAPTURE                          VAL R3
      150 CAPTURE                          VAL R4
      151 CAPTURE                          VAL R14
      152 CAPTURE                          VAL R1
      153 CAPTURE                          VAL R15
      154 CAPTURE                          VAL R6
      155 CAPTURE                          VAL R17
      156 CAPTURE                          VAL R22
      157 CAPTURE                          VAL R18
      158 CAPTURE                          VAL R19
      159 CAPTURE                          VAL R21
      160 CAPTURE                          VAL R23
      161 CAPTURE                          VAL R8
      162 CAPTURE                          VAL R11
      163 CAPTURE                          VAL R13
      164 CAPTURE                          VAL R12
      165 CAPTURE                          VAL R7
      166 CAPTURE                          VAL R9
      167 CAPTURE                          VAL R10
      168 RETURN                           R24 1
