PROTO_0:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETTABLEKS                       R4 R0 K1 ["isSelected"]
        8 JUMPIFNOT                        R4 ; [+2]
        9 LOADK                            R3 K2 ["content-emphasis"]
       10 JUMP                             ; [+1]
       11 LOADK                            R3 K3 ["content-default"]
       12 GETTABLEKS                       R4 R0 K1 ["isSelected"]
       14 JUMPIFNOT                        R4 ; [+3]
       15 GETTABLEKS                       R5 R0 K4 ["isCompleted"]
       17 NOT                              R4 R5
       18 GETTABLEKS                       R6 R0 K4 ["isCompleted"]
       20 JUMPIFNOT                        R6 ; [+30]
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K5 ["createElement"]
       24 GETUPVAL                         R6 3
       25 DUPTABLE                         R7 K9 [{"name", "size", "style"}]
       26 GETUPVAL                         R8 4
       27 GETTABLEKS                       R8 R8 K10 ["Check"]
       29 SETTABLEKS                       R8 R7 K6 ["name"]
       31 GETUPVAL                         R8 5
       32 GETTABLEKS                       R8 R8 K11 ["Medium"]
       34 SETTABLEKS                       R8 R7 K7 ["size"]
       36 DUPTABLE                         R8 K15 [{["Color3"], ["Transparency"] = 0}]
       37 GETTABLEKS                       R9 R2 K16 ["Color"]
       39 GETTABLEKS                       R9 R9 K17 ["Surface"]
       41 GETTABLEKS                       R9 R9 K18 ["Surface_0"]
       43 GETTABLEKS                       R9 R9 K12 ["Color3"]
       45 SETTABLEKS                       R9 R8 K12 ["Color3"]
       47 SETTABLEKS                       R8 R7 K8 ["style"]
       49 CALL                             R5 2 1
       50 JUMP                             ; [+21]
       51 GETUPVAL                         R5 2
       52 GETTABLEKS                       R5 R5 K5 ["createElement"]
       54 GETUPVAL                         R6 6
       55 DUPTABLE                         R7 K21 [{"Text", "tag"}]
       56 GETTABLEKS                       R9 R0 K22 ["stageNumber"]
       58 FASTCALL1                        TOSTRING R9 ; [+2]
       59 GETIMPORT                        R8 K24 [tostring]
       61 CALL                             R8 1 1
       62 SETTABLEKS                       R8 R7 K19 ["Text"]
       64 LOADK                            R8 K25 ["text-label-medium %*"]
       65 MOVE                             R10 R3
       66 NAMECALL                         R8 R8 K26 ["format"]
       68 CALL                             R8 2 1
       69 SETTABLEKS                       R8 R7 K20 ["tag"]
       71 CALL                             R5 2 1
       72 GETUPVAL                         R6 2
       73 GETTABLEKS                       R6 R6 K5 ["createElement"]
       75 GETUPVAL                         R7 7
       76 DUPTABLE                         R8 K29 [{["tag"] = "row align-y-center gap-medium auto-xy", ["LayoutOrder"]}]
       77 GETTABLEKS                       R9 R0 K28 ["LayoutOrder"]
       79 SETTABLEKS                       R9 R8 K28 ["LayoutOrder"]
       81 DUPTABLE                         R9 K32 [{"Circle", "Label"}]
       82 GETUPVAL                         R10 2
       83 GETTABLEKS                       R10 R10 K5 ["createElement"]
       85 GETUPVAL                         R11 7
       86 DUPTABLE                         R12 K35 [{["tag"], ["Size"], ["LayoutOrder"] = 1}]
       87 NEWTABLE                         R13 8 0
       89 LOADB                            R14 1
       90 SETTABLEKS                       R14 R13 K36 ["align-x-center align-y-center radius-circle"]
       92 GETTABLEKS                       R14 R0 K4 ["isCompleted"]
       94 SETTABLEKS                       R14 R13 K37 ["bg-system-contrast"]
       96 GETTABLEKS                       R15 R0 K4 ["isCompleted"]
       98 NOT                              R14 R15
       99 SETTABLEKS                       R14 R13 K38 ["bg-surface-200"]
      101 SETTABLEKS                       R4 R13 K39 ["stroke-system-contrast"]
      103 NOT                              R14 R4
      104 SETTABLEKS                       R14 R13 K40 ["stroke-muted"]
      106 SETTABLEKS                       R13 R12 K20 ["tag"]
      108 GETIMPORT                        R13 K43 [UDim2.fromOffset]
      110 LOADN                            R14 24
      111 LOADN                            R15 24
      112 CALL                             R13 2 1
      113 SETTABLEKS                       R13 R12 K33 ["Size"]
      115 DUPTABLE                         R13 K45 [{"Content"}]
      116 SETTABLEKS                       R5 R13 K44 ["Content"]
      118 CALL                             R10 3 1
      119 SETTABLEKS                       R10 R9 K30 ["Circle"]
      121 GETUPVAL                         R10 2
      122 GETTABLEKS                       R10 R10 K5 ["createElement"]
      124 GETUPVAL                         R11 6
      125 DUPTABLE                         R12 K47 [{["Text"], ["tag"], ["LayoutOrder"] = 2}]
      126 LOADK                            R15 K48 ["LookComposerDialog"]
      127 GETTABLEKS                       R16 R0 K49 ["labelKey"]
      129 NAMECALL                         R13 R1 K50 ["getText"]
      131 CALL                             R13 3 1
      132 SETTABLEKS                       R13 R12 K19 ["Text"]
      134 LOADK                            R13 K51 ["auto-xy text-label-medium %*"]
      135 MOVE                             R15 R3
      136 NAMECALL                         R13 R13 K26 ["format"]
      138 CALL                             R13 2 1
      139 SETTABLEKS                       R13 R12 K20 ["tag"]
      141 CALL                             R10 2 1
      142 SETTABLEKS                       R10 R9 K31 ["Label"]
      144 CALL                             R6 3 -1
      145 RETURN                           R6 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K4 [{["tag"] = "col gap-medium size-full-0 auto-y", ["LayoutOrder"]}]
        5 GETTABLEKS                       R4 R0 K3 ["LayoutOrder"]
        7 SETTABLEKS                       R4 R3 K3 ["LayoutOrder"]
        9 DUPTABLE                         R4 K7 [{"StagesRow", "DividerContainer"}]
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K0 ["createElement"]
       13 GETUPVAL                         R6 1
       14 DUPTABLE                         R7 K10 [{["tag"] = "row align-y-center size-full-0 auto-y", ["LayoutOrder"] = 1}]
       15 DUPTABLE                         R8 K13 [{"LeftHalf", "RightHalf"}]
       16 GETUPVAL                         R9 0
       17 GETTABLEKS                       R9 R9 K0 ["createElement"]
       19 GETUPVAL                         R10 1
       20 DUPTABLE                         R11 K16 [{["tag"] = "row align-x-left align-y-center auto-y", ["Size"], ["LayoutOrder"] = 1}]
       21 GETIMPORT                        R12 K19 [UDim2.fromScale]
       23 LOADK                            R13 K20 [0.5]
       24 LOADN                            R14 0
       25 CALL                             R12 2 1
       26 SETTABLEKS                       R12 R11 K15 ["Size"]
       28 DUPTABLE                         R12 K22 [{"ConfirmItemsStage"}]
       29 GETUPVAL                         R13 0
       30 GETTABLEKS                       R13 R13 K0 ["createElement"]
       32 GETUPVAL                         R14 2
       33 DUPTABLE                         R15 K28 [{["stageNumber"] = 1, ["labelKey"] = "ConfirmItems", ["isSelected"], ["isCompleted"], ["LayoutOrder"] = 1}]
       34 GETTABLEKS                       R17 R0 K29 ["dialogStage"]
       36 JUMPIFEQKS                       R17 K25 ["ConfirmItems"] ; [+2]
       38 LOADB                            R16 0 +1
       39 LOADB                            R16 1
       40 SETTABLEKS                       R16 R15 K26 ["isSelected"]
       42 GETTABLEKS                       R17 R0 K29 ["dialogStage"]
       44 JUMPIFEQKS                       R17 K30 ["EditInfo"] ; [+2]
       46 LOADB                            R16 0 +1
       47 LOADB                            R16 1
       48 SETTABLEKS                       R16 R15 K27 ["isCompleted"]
       50 CALL                             R13 2 1
       51 SETTABLEKS                       R13 R12 K21 ["ConfirmItemsStage"]
       53 CALL                             R9 3 1
       54 SETTABLEKS                       R9 R8 K11 ["LeftHalf"]
       56 GETUPVAL                         R9 0
       57 GETTABLEKS                       R9 R9 K0 ["createElement"]
       59 GETUPVAL                         R10 1
       60 DUPTABLE                         R11 K32 [{["tag"] = "row align-x-left align-y-center auto-y", ["Size"], ["LayoutOrder"] = 2}]
       61 GETIMPORT                        R12 K19 [UDim2.fromScale]
       63 LOADK                            R13 K20 [0.5]
       64 LOADN                            R14 0
       65 CALL                             R12 2 1
       66 SETTABLEKS                       R12 R11 K15 ["Size"]
       68 DUPTABLE                         R12 K34 [{"EditInfoStage"}]
       69 GETUPVAL                         R13 0
       70 GETTABLEKS                       R13 R13 K0 ["createElement"]
       72 GETUPVAL                         R14 2
       73 DUPTABLE                         R15 K35 [{["stageNumber"] = 2, ["labelKey"] = "EditInfo", ["isSelected"], ["LayoutOrder"] = 1}]
       74 GETTABLEKS                       R17 R0 K29 ["dialogStage"]
       76 JUMPIFEQKS                       R17 K30 ["EditInfo"] ; [+2]
       78 LOADB                            R16 0 +1
       79 LOADB                            R16 1
       80 SETTABLEKS                       R16 R15 K26 ["isSelected"]
       82 CALL                             R13 2 1
       83 SETTABLEKS                       R13 R12 K33 ["EditInfoStage"]
       85 CALL                             R9 3 1
       86 SETTABLEKS                       R9 R8 K12 ["RightHalf"]
       88 CALL                             R5 3 1
       89 SETTABLEKS                       R5 R4 K5 ["StagesRow"]
       91 GETUPVAL                         R5 0
       92 GETTABLEKS                       R5 R5 K0 ["createElement"]
       94 GETUPVAL                         R6 1
       95 DUPTABLE                         R7 K36 [{["Size"], ["LayoutOrder"] = 2}]
       96 GETIMPORT                        R8 K38 [UDim2.new]
       98 LOADN                            R9 1
       99 LOADN                            R10 0
      100 LOADN                            R11 0
      101 LOADN                            R12 1
      102 CALL                             R8 4 1
      103 SETTABLEKS                       R8 R7 K15 ["Size"]
      105 DUPTABLE                         R8 K41 [{"LeftDivider", "RightDivider"}]
      106 GETUPVAL                         R9 0
      107 GETTABLEKS                       R9 R9 K0 ["createElement"]
      109 GETUPVAL                         R10 1
      110 DUPTABLE                         R11 K45 [{["tag"], ["Size"], ["Position"], ["BackgroundTransparency"] = 0}]
      111 GETTABLEKS                       R13 R0 K29 ["dialogStage"]
      113 JUMPIFNOTEQKS                    R13 K25 ["ConfirmItems"] ; [+3]
      115 LOADK                            R12 K46 ["bg-system-contrast"]
      116 JUMP                             ; [+1]
      117 LOADK                            R12 K47 ["bg-surface-300"]
      118 SETTABLEKS                       R12 R11 K1 ["tag"]
      120 GETIMPORT                        R12 K19 [UDim2.fromScale]
      122 LOADK                            R13 K20 [0.5]
      123 LOADN                            R14 1
      124 CALL                             R12 2 1
      125 SETTABLEKS                       R12 R11 K15 ["Size"]
      127 GETIMPORT                        R12 K19 [UDim2.fromScale]
      129 LOADN                            R13 0
      130 LOADN                            R14 0
      131 CALL                             R12 2 1
      132 SETTABLEKS                       R12 R11 K42 ["Position"]
      134 CALL                             R9 2 1
      135 SETTABLEKS                       R9 R8 K39 ["LeftDivider"]
      137 GETUPVAL                         R9 0
      138 GETTABLEKS                       R9 R9 K0 ["createElement"]
      140 GETUPVAL                         R10 1
      141 DUPTABLE                         R11 K45 [{["tag"], ["Size"], ["Position"], ["BackgroundTransparency"] = 0}]
      142 GETTABLEKS                       R13 R0 K29 ["dialogStage"]
      144 JUMPIFNOTEQKS                    R13 K30 ["EditInfo"] ; [+3]
      146 LOADK                            R12 K46 ["bg-system-contrast"]
      147 JUMP                             ; [+1]
      148 LOADK                            R12 K47 ["bg-surface-300"]
      149 SETTABLEKS                       R12 R11 K1 ["tag"]
      151 GETIMPORT                        R12 K19 [UDim2.fromScale]
      153 LOADK                            R13 K20 [0.5]
      154 LOADN                            R14 1
      155 CALL                             R12 2 1
      156 SETTABLEKS                       R12 R11 K15 ["Size"]
      158 GETIMPORT                        R12 K19 [UDim2.fromScale]
      160 LOADK                            R13 K20 [0.5]
      161 LOADN                            R14 0
      162 CALL                             R12 2 1
      163 SETTABLEKS                       R12 R11 K42 ["Position"]
      165 CALL                             R9 2 1
      166 SETTABLEKS                       R9 R8 K40 ["RightDivider"]
      168 CALL                             R5 3 1
      169 SETTABLEKS                       R5 R4 K6 ["DividerContainer"]
      171 CALL                             R1 3 -1
      172 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["Text"]
       25 GETTABLEKS                       R5 R2 K11 ["Icon"]
       27 GETTABLEKS                       R6 R2 K12 ["Enums"]
       29 GETTABLEKS                       R6 R6 K13 ["IconName"]
       31 GETTABLEKS                       R7 R2 K12 ["Enums"]
       33 GETTABLEKS                       R7 R7 K14 ["IconSize"]
       35 GETTABLEKS                       R8 R2 K15 ["Hooks"]
       37 GETTABLEKS                       R8 R8 K16 ["useTokens"]
       39 GETIMPORT                        R9 K5 [require]
       41 GETTABLEKS                       R10 R0 K6 ["Packages"]
       43 GETTABLEKS                       R10 R10 K17 ["Framework"]
       45 CALL                             R9 1 1
       46 GETTABLEKS                       R10 R9 K18 ["ContextServices"]
       48 GETTABLEKS                       R10 R10 K19 ["Localization"]
       50 GETIMPORT                        R11 K5 [require]
       52 GETTABLEKS                       R12 R0 K20 ["Src"]
       54 GETTABLEKS                       R12 R12 K21 ["Types"]
       56 CALL                             R11 1 1
       57 DUPCLOSURE                       R12 K22 [PROTO_0]
       58 CAPTURE                          VAL R10
       59 CAPTURE                          VAL R8
       60 CAPTURE                          VAL R1
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R6
       63 CAPTURE                          VAL R7
       64 CAPTURE                          VAL R4
       65 CAPTURE                          VAL R3
       66 DUPCLOSURE                       R13 K23 [PROTO_1]
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R12
       70 RETURN                           R13 1
