PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 2
        8 DUPTABLE                         R4 K5 [{"title", "text", "LayoutOrder"}]
        9 GETUPVAL                         R5 3
       10 LOADK                            R7 K6 ["Permissions"]
       11 LOADK                            R8 K7 ["WildcardScopeTitle"]
       12 NAMECALL                         R5 R5 K8 ["getText"]
       14 CALL                             R5 3 1
       15 SETTABLEKS                       R5 R4 K2 ["title"]
       17 GETUPVAL                         R5 3
       18 LOADK                            R7 K6 ["Permissions"]
       19 LOADK                            R8 K9 ["WildcardScopeBody"]
       20 NAMECALL                         R5 R5 K8 ["getText"]
       22 CALL                             R5 3 1
       23 SETTABLEKS                       R5 R4 K3 ["text"]
       25 GETTABLEKS                       R5 R0 K4 ["LayoutOrder"]
       27 SETTABLEKS                       R5 R4 K4 ["LayoutOrder"]
       29 DUPTABLE                         R5 K11 [{"Anchor"}]
       30 GETUPVAL                         R6 1
       31 GETUPVAL                         R7 4
       32 DUPTABLE                         R8 K16 [{"name", "size", "style", "testId"}]
       33 GETUPVAL                         R9 0
       34 GETTABLEKS                       R9 R9 K17 ["Enums"]
       36 GETTABLEKS                       R9 R9 K18 ["IconName"]
       38 GETTABLEKS                       R9 R9 K19 ["TriangleExclamation"]
       40 SETTABLEKS                       R9 R8 K12 ["name"]
       42 GETUPVAL                         R9 0
       43 GETTABLEKS                       R9 R9 K17 ["Enums"]
       45 GETTABLEKS                       R9 R9 K20 ["IconSize"]
       47 GETTABLEKS                       R9 R9 K21 ["XSmall"]
       49 SETTABLEKS                       R9 R8 K13 ["size"]
       51 GETTABLEKS                       R9 R1 K22 ["Color"]
       53 GETTABLEKS                       R9 R9 K23 ["System"]
       55 GETTABLEKS                       R9 R9 K24 ["Warning"]
       57 SETTABLEKS                       R9 R8 K14 ["style"]
       59 GETUPVAL                         R9 5
       60 GETTABLEKS                       R9 R9 K25 ["ScopePermissions"]
       62 GETTABLEKS                       R9 R9 K26 ["WildcardScopeIcon"]
       64 GETTABLEKS                       R10 R0 K27 ["scopeKey"]
       66 CALL                             R9 1 1
       67 SETTABLEKS                       R9 R8 K15 ["testId"]
       69 CALL                             R6 2 1
       70 SETTABLEKS                       R6 R5 K10 ["Anchor"]
       72 CALL                             R2 3 -1
       73 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onToggle"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["entry"]
        6 GETTABLEKS                       R2 R2 K2 ["key"]
        8 MOVE                             R3 R0
        9 CALL                             R1 2 0
       10 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["entry"]
        2 GETTABLEKS                       R2 R2 K1 ["appliesToAllExperiences"]
        4 JUMPIFEQKB                       R2 TRUE ; [+2]
        6 LOADB                            R1 0 +1
        7 LOADB                            R1 1
        8 GETUPVAL                         R2 0
        9 GETUPVAL                         R3 1
       10 DUPTABLE                         R4 K6 [{["tag"] = "row gap-medium size-full-0 auto-y padding-y-xsmall", ["testId"], ["LayoutOrder"]}]
       11 GETTABLEKS                       R5 R0 K4 ["testId"]
       13 SETTABLEKS                       R5 R4 K4 ["testId"]
       15 GETTABLEKS                       R5 R0 K5 ["LayoutOrder"]
       17 SETTABLEKS                       R5 R4 K5 ["LayoutOrder"]
       19 DUPTABLE                         R5 K9 [{"Details", "PermissionControl"}]
       20 GETUPVAL                         R6 0
       21 GETUPVAL                         R7 1
       22 DUPTABLE                         R8 K12 [{["tag"] = "col grow gap-xxsmall size-0-0 auto-y", ["LayoutOrder"] = 1}]
       23 DUPTABLE                         R9 K15 [{"PermissionName", "PermissionDescription"}]
       24 GETTABLEKS                       R11 R0 K16 ["categoryName"]
       26 JUMPIF                           R11 ; [+1]
       27 JUMPIFNOT                        R1 ; [+55]
       28 GETUPVAL                         R10 0
       29 GETUPVAL                         R11 1
       30 DUPTABLE                         R12 K18 [{["tag"] = "row wrap align-y-center gap-xsmall size-full-0 auto-y", ["LayoutOrder"] = 1}]
       31 DUPTABLE                         R13 K22 [{"Name", "WildcardScopeIcon", "Category"}]
       32 GETUPVAL                         R14 0
       33 GETUPVAL                         R15 2
       34 DUPTABLE                         R16 K26 [{["tag"] = "shrink auto-xy text-label-small text-wrap text-align-x-left", ["fontStyle"], ["Text"], ["LayoutOrder"] = 1}]
       35 DUPTABLE                         R17 K28 [{"Font"}]
       36 GETIMPORT                        R18 K31 [Enum.Font.BuilderSansBold]
       38 SETTABLEKS                       R18 R17 K27 ["Font"]
       40 SETTABLEKS                       R17 R16 K24 ["fontStyle"]
       42 GETTABLEKS                       R17 R0 K0 ["entry"]
       44 GETTABLEKS                       R17 R17 K32 ["name"]
       46 SETTABLEKS                       R17 R16 K25 ["Text"]
       48 CALL                             R14 2 1
       49 SETTABLEKS                       R14 R13 K19 ["Name"]
       51 JUMPIFNOT                        R1 ; [+11]
       52 GETUPVAL                         R14 0
       53 GETUPVAL                         R15 3
       54 DUPTABLE                         R16 K35 [{["scopeKey"], ["LayoutOrder"] = 2}]
       55 GETTABLEKS                       R17 R0 K0 ["entry"]
       57 GETTABLEKS                       R17 R17 K36 ["key"]
       59 SETTABLEKS                       R17 R16 K33 ["scopeKey"]
       61 CALL                             R14 2 1
       62 JUMP                             ; [+1]
       63 LOADNIL                          R14
       64 SETTABLEKS                       R14 R13 K20 ["WildcardScopeIcon"]
       66 GETTABLEKS                       R15 R0 K16 ["categoryName"]
       68 JUMPIFNOT                        R15 ; [+9]
       69 GETUPVAL                         R14 0
       70 GETUPVAL                         R15 2
       71 DUPTABLE                         R16 K39 [{["tag"] = "shrink auto-xy text-body-small text-wrap text-align-x-left content-muted", ["Text"], ["LayoutOrder"] = 3}]
       72 GETTABLEKS                       R17 R0 K16 ["categoryName"]
       74 SETTABLEKS                       R17 R16 K25 ["Text"]
       76 CALL                             R14 2 1
       77 JUMP                             ; [+1]
       78 LOADNIL                          R14
       79 SETTABLEKS                       R14 R13 K21 ["Category"]
       81 CALL                             R10 3 1
       82 JUMP                             ; [+17]
       83 GETUPVAL                         R10 0
       84 GETUPVAL                         R11 2
       85 DUPTABLE                         R12 K41 [{["tag"] = "size-full-0 auto-y text-label-small text-wrap text-align-x-left", ["fontStyle"], ["Text"], ["LayoutOrder"] = 1}]
       86 DUPTABLE                         R13 K28 [{"Font"}]
       87 GETIMPORT                        R14 K31 [Enum.Font.BuilderSansBold]
       89 SETTABLEKS                       R14 R13 K27 ["Font"]
       91 SETTABLEKS                       R13 R12 K24 ["fontStyle"]
       93 GETTABLEKS                       R13 R0 K0 ["entry"]
       95 GETTABLEKS                       R13 R13 K32 ["name"]
       97 SETTABLEKS                       R13 R12 K25 ["Text"]
       99 CALL                             R10 2 1
      100 SETTABLEKS                       R10 R9 K13 ["PermissionName"]
      102 GETTABLEKS                       R11 R0 K0 ["entry"]
      104 GETTABLEKS                       R11 R11 K42 ["description"]
      106 JUMPIFEQKS                       R11 K43 [""] ; [+12]
      108 GETUPVAL                         R10 0
      109 GETUPVAL                         R11 2
      110 DUPTABLE                         R12 K45 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["Text"], ["LayoutOrder"] = 2}]
      111 GETTABLEKS                       R13 R0 K0 ["entry"]
      113 GETTABLEKS                       R13 R13 K42 ["description"]
      115 SETTABLEKS                       R13 R12 K25 ["Text"]
      117 CALL                             R10 2 1
      118 JUMP                             ; [+1]
      119 LOADNIL                          R10
      120 SETTABLEKS                       R10 R9 K14 ["PermissionDescription"]
      122 CALL                             R6 3 1
      123 SETTABLEKS                       R6 R5 K7 ["Details"]
      125 GETUPVAL                         R6 0
      126 GETUPVAL                         R7 4
      127 DUPTABLE                         R8 K51 [{["label"] = "", ["isChecked"], ["isDisabled"], ["onActivated"], ["size"], ["testId"], ["LayoutOrder"] = 2}]
      128 GETTABLEKS                       R9 R0 K0 ["entry"]
      130 GETTABLEKS                       R9 R9 K52 ["enabled"]
      132 SETTABLEKS                       R9 R8 K47 ["isChecked"]
      134 GETTABLEKS                       R9 R0 K48 ["isDisabled"]
      136 SETTABLEKS                       R9 R8 K48 ["isDisabled"]
      138 NEWCLOSURE                       R9 P0
      139 CAPTURE                          VAL R0
      140 SETTABLEKS                       R9 R8 K49 ["onActivated"]
      142 GETUPVAL                         R10 5
      143 GETTABLEKS                       R10 R10 K53 ["FFlagStudioAssistantPermissionsXSmallControls"]
      145 JUMPIFNOT                        R10 ; [+4]
      146 GETUPVAL                         R9 6
      147 GETTABLEKS                       R9 R9 K54 ["XSmall"]
      149 JUMP                             ; [+3]
      150 GETUPVAL                         R9 6
      151 GETTABLEKS                       R9 R9 K55 ["Small"]
      153 SETTABLEKS                       R9 R8 K50 ["size"]
      155 GETUPVAL                         R9 7
      156 GETTABLEKS                       R9 R9 K56 ["ScopePermissions"]
      158 GETTABLEKS                       R9 R9 K57 ["ScopeCheckbox"]
      160 GETTABLEKS                       R10 R0 K0 ["entry"]
      162 GETTABLEKS                       R10 R10 K36 ["key"]
      164 CALL                             R9 1 1
      165 SETTABLEKS                       R9 R8 K4 ["testId"]
      167 CALL                             R6 2 1
      168 SETTABLEKS                       R6 R5 K8 ["PermissionControl"]
      170 CALL                             R2 3 -1
      171 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K1 [script]
       11 GETTABLEKS                       R2 R2 K6 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["ExecutionPermissionsModel"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K8 ["Flags"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Util"]
       25 GETTABLEKS                       R4 R4 K10 ["TestIds"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["Resources"]
       32 GETTABLEKS                       R5 R5 K12 ["Localization"]
       34 GETTABLEKS                       R5 R5 K13 ["Translator"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Parent"]
       41 GETTABLEKS                       R6 R6 K14 ["Foundation"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K6 ["Parent"]
       48 GETTABLEKS                       R7 R7 K15 ["React"]
       50 CALL                             R6 1 1
       51 GETTABLEKS                       R7 R5 K16 ["Icon"]
       53 GETTABLEKS                       R8 R5 K17 ["Text"]
       55 GETTABLEKS                       R9 R5 K18 ["Toggle"]
       57 GETTABLEKS                       R10 R5 K19 ["Tooltip"]
       59 GETTABLEKS                       R11 R5 K20 ["View"]
       61 GETTABLEKS                       R12 R5 K21 ["Enums"]
       63 GETTABLEKS                       R12 R12 K22 ["InputSize"]
       65 GETTABLEKS                       R13 R6 K23 ["createElement"]
       67 DUPCLOSURE                       R14 K24 [PROTO_0]
       68 CAPTURE                          VAL R5
       69 CAPTURE                          VAL R13
       70 CAPTURE                          VAL R10
       71 CAPTURE                          VAL R4
       72 CAPTURE                          VAL R7
       73 CAPTURE                          VAL R3
       74 DUPCLOSURE                       R15 K25 [PROTO_2]
       75 CAPTURE                          VAL R13
       76 CAPTURE                          VAL R11
       77 CAPTURE                          VAL R8
       78 CAPTURE                          VAL R14
       79 CAPTURE                          VAL R9
       80 CAPTURE                          VAL R2
       81 CAPTURE                          VAL R12
       82 CAPTURE                          VAL R3
       83 GETTABLEKS                       R17 R2 K26 ["FFlagStudioAssistantPermissionsFilterInput"]
       85 JUMPIFNOT                        R17 ; [+5]
       86 GETTABLEKS                       R16 R6 K27 ["memo"]
       88 MOVE                             R17 R15
       89 CALL                             R16 1 1
       90 RETURN                           R16 1
       91 MOVE                             R16 R15
       92 RETURN                           R16 1
