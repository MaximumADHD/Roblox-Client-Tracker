PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["createNextOrder"]
        9 CALL                             R2 0 1
       10 GETTABLEKS                       R3 R1 K3 ["Typography"]
       12 GETTABLEKS                       R3 R3 K4 ["BodySmall"]
       14 GETTABLEKS                       R4 R1 K5 ["Color"]
       16 GETTABLEKS                       R4 R4 K6 ["Content"]
       18 GETTABLEKS                       R4 R4 K7 ["Emphasis"]
       20 GETUPVAL                         R5 2
       21 GETTABLEKS                       R5 R5 K8 ["createElement"]
       23 GETUPVAL                         R6 3
       24 DUPTABLE                         R7 K11 [{"tag", "LayoutOrder"}]
       25 GETUPVAL                         R9 4
       26 CALL                             R9 0 1
       27 JUMPIFNOT                        R9 ; [+2]
       28 LOADK                            R8 K12 ["col align-x-right gap-small size-full-0 auto-y padding-bottom-large padding-left-large"]
       29 JUMP                             ; [+1]
       30 LOADK                            R8 K13 ["row align-x-right size-full-0 auto-y padding-bottom-large padding-left-large"]
       31 SETTABLEKS                       R8 R7 K9 ["tag"]
       33 GETTABLEKS                       R8 R0 K10 ["LayoutOrder"]
       35 SETTABLEKS                       R8 R7 K10 ["LayoutOrder"]
       37 DUPTABLE                         R8 K16 [{"ReferenceImage", "Bubble"}]
       38 GETTABLEKS                       R10 R0 K17 ["referenceImage"]
       40 JUMPIFEQKNIL                     R10 ; [+25]
       42 GETUPVAL                         R9 2
       43 GETTABLEKS                       R9 R9 K8 ["createElement"]
       45 GETUPVAL                         R10 3
       46 DUPTABLE                         R11 K21 [{["LayoutOrder"], ["tag"] = "auto-xy", ["testId"] = "avatar-chat-turn-reference-image"}]
       47 MOVE                             R12 R2
       48 CALL                             R12 0 1
       49 SETTABLEKS                       R12 R11 K10 ["LayoutOrder"]
       51 DUPTABLE                         R12 K23 [{"Thumbnail"}]
       52 GETUPVAL                         R13 2
       53 GETTABLEKS                       R13 R13 K8 ["createElement"]
       55 GETUPVAL                         R14 5
       56 DUPTABLE                         R15 K25 [{"image"}]
       57 GETTABLEKS                       R16 R0 K17 ["referenceImage"]
       59 SETTABLEKS                       R16 R15 K24 ["image"]
       61 CALL                             R13 2 1
       62 SETTABLEKS                       R13 R12 K22 ["Thumbnail"]
       64 CALL                             R9 3 1
       65 JUMP                             ; [+1]
       66 LOADNIL                          R9
       67 SETTABLEKS                       R9 R8 K14 ["ReferenceImage"]
       69 GETTABLEKS                       R10 R0 K26 ["promptText"]
       71 JUMPIFEQKS                       R10 K27 [""] ; [+79]
       73 GETUPVAL                         R9 2
       74 GETTABLEKS                       R9 R9 K8 ["createElement"]
       76 GETUPVAL                         R10 3
       77 DUPTABLE                         R11 K30 [{["LayoutOrder"], ["tag"] = "col auto-xy padding-medium radius-large bg-shift-300", ["sizeConstraint"]}]
       78 MOVE                             R12 R2
       79 CALL                             R12 0 1
       80 SETTABLEKS                       R12 R11 K10 ["LayoutOrder"]
       82 DUPTABLE                         R12 K32 [{"MaxSize"}]
       83 GETIMPORT                        R13 K35 [Vector2.new]
       85 LOADN                            R14 280
       86 LOADK                            R15 K36 [Infinity]
       87 CALL                             R13 2 1
       88 SETTABLEKS                       R13 R12 K31 ["MaxSize"]
       90 SETTABLEKS                       R12 R11 K29 ["sizeConstraint"]
       92 DUPTABLE                         R12 K38 [{"Prompt"}]
       93 GETUPVAL                         R14 6
       94 CALL                             R14 0 1
       95 JUMPIFNOT                        R14 ; [+41]
       96 GETUPVAL                         R13 2
       97 GETTABLEKS                       R13 R13 K8 ["createElement"]
       99 LOADK                            R14 K39 ["TextBox"]
      100 DUPTABLE                         R15 K57 [{["Text"], ["AutomaticSize"], ["FontFace"], ["TextSize"], ["LineHeight"], ["TextColor3"], ["TextTransparency"], ["TextXAlignment"], ["TextWrapped"] = True, ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ClearTextOnFocus"] = False, ["TextEditable"] = False}]
      101 GETTABLEKS                       R16 R0 K26 ["promptText"]
      103 SETTABLEKS                       R16 R15 K40 ["Text"]
      105 GETIMPORT                        R16 K60 [Enum.AutomaticSize.XY]
      107 SETTABLEKS                       R16 R15 K41 ["AutomaticSize"]
      109 GETUPVAL                         R16 7
      110 GETTABLEKS                       R17 R3 K61 ["Font"]
      112 CALL                             R16 1 1
      113 SETTABLEKS                       R16 R15 K42 ["FontFace"]
      115 GETTABLEKS                       R16 R3 K62 ["FontSize"]
      117 SETTABLEKS                       R16 R15 K43 ["TextSize"]
      119 GETTABLEKS                       R16 R3 K44 ["LineHeight"]
      121 SETTABLEKS                       R16 R15 K44 ["LineHeight"]
      123 GETTABLEKS                       R16 R4 K63 ["Color3"]
      125 SETTABLEKS                       R16 R15 K45 ["TextColor3"]
      127 GETTABLEKS                       R16 R4 K64 ["Transparency"]
      129 SETTABLEKS                       R16 R15 K46 ["TextTransparency"]
      131 GETIMPORT                        R16 K66 [Enum.TextXAlignment.Left]
      133 SETTABLEKS                       R16 R15 K47 ["TextXAlignment"]
      135 CALL                             R13 2 1
      136 JUMP                             ; [+10]
      137 GETUPVAL                         R13 2
      138 GETTABLEKS                       R13 R13 K8 ["createElement"]
      140 GETUPVAL                         R14 8
      141 DUPTABLE                         R15 K68 [{["Text"], ["tag"] = "auto-xy text-body-small text-wrap text-align-x-left content-emphasis"}]
      142 GETTABLEKS                       R16 R0 K26 ["promptText"]
      144 SETTABLEKS                       R16 R15 K40 ["Text"]
      146 CALL                             R13 2 1
      147 SETTABLEKS                       R13 R12 K37 ["Prompt"]
      149 CALL                             R9 3 1
      150 JUMP                             ; [+1]
      151 LOADNIL                          R9
      152 SETTABLEKS                       R9 R8 K15 ["Bubble"]
      154 CALL                             R5 3 -1
      155 RETURN                           R5 -1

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
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["Text"]
       30 GETTABLEKS                       R5 R3 K11 ["View"]
       32 GETTABLEKS                       R6 R3 K12 ["Utility"]
       34 GETTABLEKS                       R6 R6 K13 ["normalizeFontFace"]
       36 GETIMPORT                        R7 K5 [require]
       38 GETTABLEKS                       R8 R0 K14 ["Src"]
       40 GETTABLEKS                       R8 R8 K15 ["Components"]
       42 GETTABLEKS                       R8 R8 K16 ["Screens"]
       44 GETTABLEKS                       R8 R8 K17 ["AvatarChatScreen"]
       46 GETTABLEKS                       R8 R8 K18 ["ReferenceImageThumbnail"]
       48 CALL                             R7 1 1
       49 GETIMPORT                        R8 K5 [require]
       51 GETTABLEKS                       R9 R0 K14 ["Src"]
       53 GETTABLEKS                       R9 R9 K19 ["Flags"]
       55 GETTABLEKS                       R9 R9 K20 ["getFFlagAvatarPreviewerAvatarCreationReferenceImage"]
       57 CALL                             R8 1 1
       58 GETIMPORT                        R9 K5 [require]
       60 GETTABLEKS                       R10 R0 K14 ["Src"]
       62 GETTABLEKS                       R10 R10 K19 ["Flags"]
       64 GETTABLEKS                       R10 R10 K21 ["getFFlagAvatarPreviewerAvatarCreationSelectablePrompt"]
       66 CALL                             R9 1 1
       67 DUPCLOSURE                       R10 K22 [PROTO_0]
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R2
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R5
       72 CAPTURE                          VAL R8
       73 CAPTURE                          VAL R7
       74 CAPTURE                          VAL R9
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R4
       77 RETURN                           R10 1
