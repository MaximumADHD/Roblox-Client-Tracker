PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETTABLEKS                       R3 R0 K2 ["isSelected"]
        8 JUMPIFNOT                        R3 ; [+2]
        9 LOADK                            R2 K3 ["bg-content-emphasis"]
       10 JUMP                             ; [+1]
       11 LOADK                            R2 K4 [""]
       12 GETTABLEKS                       R4 R0 K6 ["isToggleDisabled"]
       14 ORK                              R3 R4 K5 [False]
       15 GETUPVAL                         R4 1
       16 GETUPVAL                         R5 2
       17 DUPTABLE                         R6 K11 [{"tag", "testId", "onActivated", "LayoutOrder"}]
       18 LOADK                            R7 K12 ["row align-y-center gap-small size-full-0 auto-y padding-x-small padding-y-xsmall %*"]
       19 MOVE                             R9 R2
       20 NAMECALL                         R7 R7 K13 ["format"]
       22 CALL                             R7 2 1
       23 SETTABLEKS                       R7 R6 K7 ["tag"]
       25 GETUPVAL                         R7 3
       26 GETTABLEKS                       R7 R7 K14 ["Skills"]
       28 GETTABLEKS                       R7 R7 K15 ["Row"]
       30 GETTABLEKS                       R8 R0 K16 ["skill"]
       32 GETTABLEKS                       R8 R8 K17 ["name"]
       34 CALL                             R7 1 1
       35 SETTABLEKS                       R7 R6 K8 ["testId"]
       37 GETTABLEKS                       R7 R0 K18 ["onSelected"]
       39 SETTABLEKS                       R7 R6 K9 ["onActivated"]
       41 GETTABLEKS                       R7 R0 K10 ["LayoutOrder"]
       43 SETTABLEKS                       R7 R6 K10 ["LayoutOrder"]
       45 DUPTABLE                         R7 K22 [{"Name", "ShadowWarning", "Toggle"}]
       46 GETUPVAL                         R8 1
       47 GETUPVAL                         R9 4
       48 DUPTABLE                         R10 K26 [{["tag"] = "fill auto-y text-body-small text-align-x-left content-default", ["Text"], ["LayoutOrder"] = 1}]
       49 GETTABLEKS                       R11 R0 K16 ["skill"]
       51 GETTABLEKS                       R11 R11 K17 ["name"]
       53 SETTABLEKS                       R11 R10 K24 ["Text"]
       55 CALL                             R8 2 1
       56 SETTABLEKS                       R8 R7 K19 ["Name"]
       58 JUMPIFNOT                        R3 ; [+54]
       59 GETUPVAL                         R8 1
       60 GETUPVAL                         R9 5
       61 DUPTABLE                         R10 K30 [{["text"], ["title"], ["LayoutOrder"] = 2}]
       62 GETUPVAL                         R11 6
       63 LOADK                            R13 K14 ["Skills"]
       64 LOADK                            R14 K31 ["ShadowedTooltipBody"]
       65 NAMECALL                         R11 R11 K32 ["getText"]
       67 CALL                             R11 3 1
       68 SETTABLEKS                       R11 R10 K27 ["text"]
       70 GETUPVAL                         R11 6
       71 LOADK                            R13 K14 ["Skills"]
       72 LOADK                            R14 K33 ["ShadowedTooltipTitle"]
       73 NAMECALL                         R11 R11 K32 ["getText"]
       75 CALL                             R11 3 1
       76 SETTABLEKS                       R11 R10 K28 ["title"]
       78 DUPTABLE                         R11 K35 [{"Anchor"}]
       79 GETUPVAL                         R12 1
       80 GETUPVAL                         R13 7
       81 DUPTABLE                         R14 K38 [{"name", "size", "style"}]
       82 GETUPVAL                         R15 0
       83 GETTABLEKS                       R15 R15 K39 ["Enums"]
       85 GETTABLEKS                       R15 R15 K40 ["IconName"]
       87 GETTABLEKS                       R15 R15 K41 ["CircleI"]
       89 SETTABLEKS                       R15 R14 K17 ["name"]
       91 GETUPVAL                         R15 0
       92 GETTABLEKS                       R15 R15 K39 ["Enums"]
       94 GETTABLEKS                       R15 R15 K42 ["IconSize"]
       96 GETTABLEKS                       R15 R15 K43 ["XSmall"]
       98 SETTABLEKS                       R15 R14 K36 ["size"]
      100 GETTABLEKS                       R15 R1 K44 ["Color"]
      102 GETTABLEKS                       R15 R15 K45 ["Content"]
      104 GETTABLEKS                       R15 R15 K46 ["Default"]
      106 SETTABLEKS                       R15 R14 K37 ["style"]
      108 CALL                             R12 2 1
      109 SETTABLEKS                       R12 R11 K34 ["Anchor"]
      111 CALL                             R8 3 1
      112 JUMP                             ; [+1]
      113 LOADNIL                          R8
      114 SETTABLEKS                       R8 R7 K20 ["ShadowWarning"]
      116 GETUPVAL                         R8 1
      117 GETUPVAL                         R9 8
      118 DUPTABLE                         R10 K51 [{["label"] = "", ["isChecked"], ["isDisabled"], ["onActivated"], ["size"], ["testId"], ["LayoutOrder"] = 3}]
      119 GETTABLEKS                       R11 R0 K52 ["isEnabled"]
      121 SETTABLEKS                       R11 R10 K48 ["isChecked"]
      123 SETTABLEKS                       R3 R10 K49 ["isDisabled"]
      125 GETTABLEKS                       R11 R0 K53 ["onToggled"]
      127 JUMPIF                           R11 ; [+1]
      128 DUPCLOSURE                       R11 K54 [PROTO_0]
      129 SETTABLEKS                       R11 R10 K9 ["onActivated"]
      131 GETUPVAL                         R12 9
      132 GETTABLEKS                       R12 R12 K55 ["FFlagStudioAssistantPermissionsXSmallControls"]
      134 JUMPIFNOT                        R12 ; [+4]
      135 GETUPVAL                         R11 10
      136 GETTABLEKS                       R11 R11 K43 ["XSmall"]
      138 JUMP                             ; [+3]
      139 GETUPVAL                         R11 10
      140 GETTABLEKS                       R11 R11 K56 ["Small"]
      142 SETTABLEKS                       R11 R10 K36 ["size"]
      144 GETUPVAL                         R11 3
      145 GETTABLEKS                       R11 R11 K14 ["Skills"]
      147 GETTABLEKS                       R11 R11 K21 ["Toggle"]
      149 GETTABLEKS                       R12 R0 K16 ["skill"]
      151 GETTABLEKS                       R12 R12 K17 ["name"]
      153 CALL                             R11 1 1
      154 SETTABLEKS                       R11 R10 K8 ["testId"]
      156 CALL                             R8 2 1
      157 SETTABLEKS                       R8 R7 K21 ["Toggle"]
      159 CALL                             R4 3 -1
      160 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Flags"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Parent"]
       16 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K7 ["Parent"]
       23 GETTABLEKS                       R4 R4 K9 ["React"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K10 ["Skills"]
       30 GETTABLEKS                       R5 R5 K11 ["SkillDefinition"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K12 ["Util"]
       37 GETTABLEKS                       R6 R6 K13 ["TestIds"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETTABLEKS                       R7 R0 K14 ["Resources"]
       44 GETTABLEKS                       R7 R7 K15 ["Localization"]
       46 GETTABLEKS                       R7 R7 K16 ["Translator"]
       48 CALL                             R6 1 1
       49 GETTABLEKS                       R7 R2 K17 ["Icon"]
       51 GETTABLEKS                       R8 R2 K18 ["Text"]
       53 GETTABLEKS                       R9 R2 K19 ["Toggle"]
       55 GETTABLEKS                       R10 R2 K20 ["Tooltip"]
       57 GETTABLEKS                       R11 R2 K21 ["View"]
       59 GETTABLEKS                       R12 R2 K22 ["Enums"]
       61 GETTABLEKS                       R12 R12 K23 ["InputSize"]
       63 GETTABLEKS                       R13 R3 K24 ["createElement"]
       65 DUPCLOSURE                       R14 K25 [PROTO_1]
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R13
       68 CAPTURE                          VAL R11
       69 CAPTURE                          VAL R5
       70 CAPTURE                          VAL R8
       71 CAPTURE                          VAL R10
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R7
       74 CAPTURE                          VAL R9
       75 CAPTURE                          VAL R1
       76 CAPTURE                          VAL R12
       77 RETURN                           R14 1
