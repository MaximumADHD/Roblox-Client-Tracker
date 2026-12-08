PROTO_0:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["new"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["createElement"]
       11 GETUPVAL                         R4 3
       12 DUPTABLE                         R5 K9 [{["tag"] = "row align-x-right gap-small size-full-0 auto-y padding-right-large", ["Size"], ["LayoutOrder"], ["ZIndex"] = 50}]
       13 GETIMPORT                        R6 K11 [UDim2.new]
       15 LOADN                            R7 1
       16 LOADN                            R8 0
       17 LOADN                            R9 0
       18 LOADN                            R10 60
       19 CALL                             R6 4 1
       20 SETTABLEKS                       R6 R5 K5 ["Size"]
       22 GETTABLEKS                       R6 R0 K12 ["layoutOrder"]
       24 SETTABLEKS                       R6 R5 K6 ["LayoutOrder"]
       26 DUPTABLE                         R6 K15 [{"SaveButton", "CancelButton"}]
       27 GETUPVAL                         R7 2
       28 GETTABLEKS                       R7 R7 K2 ["createElement"]
       30 GETUPVAL                         R8 4
       31 DUPTABLE                         R9 K21 [{"text", "variant", "onActivated", "isDisabled", "size", "LayoutOrder"}]
       32 LOADK                            R12 K22 ["DisambiguationMenu"]
       33 LOADK                            R13 K23 ["Save"]
       34 NAMECALL                         R10 R1 K24 ["getText"]
       36 CALL                             R10 3 1
       37 SETTABLEKS                       R10 R9 K16 ["text"]
       39 GETUPVAL                         R10 5
       40 GETTABLEKS                       R10 R10 K25 ["Emphasis"]
       42 SETTABLEKS                       R10 R9 K17 ["variant"]
       44 GETTABLEKS                       R10 R0 K26 ["onSave"]
       46 SETTABLEKS                       R10 R9 K18 ["onActivated"]
       48 GETTABLEKS                       R11 R0 K27 ["allSelectionsMade"]
       50 NOT                              R10 R11
       51 SETTABLEKS                       R10 R9 K19 ["isDisabled"]
       53 GETUPVAL                         R10 6
       54 GETTABLEKS                       R10 R10 K28 ["Small"]
       56 SETTABLEKS                       R10 R9 K20 ["size"]
       58 NAMECALL                         R10 R2 K29 ["getNextOrder"]
       60 CALL                             R10 1 1
       61 SETTABLEKS                       R10 R9 K6 ["LayoutOrder"]
       63 CALL                             R7 2 1
       64 SETTABLEKS                       R7 R6 K13 ["SaveButton"]
       66 GETUPVAL                         R7 2
       67 GETTABLEKS                       R7 R7 K2 ["createElement"]
       69 GETUPVAL                         R8 4
       70 DUPTABLE                         R9 K31 [{["text"], ["variant"], ["onActivated"], ["isDisabled"] = False, ["size"], ["LayoutOrder"]}]
       71 LOADK                            R12 K22 ["DisambiguationMenu"]
       72 LOADK                            R13 K32 ["Cancel"]
       73 NAMECALL                         R10 R1 K24 ["getText"]
       75 CALL                             R10 3 1
       76 SETTABLEKS                       R10 R9 K16 ["text"]
       78 GETUPVAL                         R10 5
       79 GETTABLEKS                       R10 R10 K33 ["Standard"]
       81 SETTABLEKS                       R10 R9 K17 ["variant"]
       83 GETTABLEKS                       R10 R0 K34 ["onCancel"]
       85 SETTABLEKS                       R10 R9 K18 ["onActivated"]
       87 GETUPVAL                         R10 6
       88 GETTABLEKS                       R10 R10 K28 ["Small"]
       90 SETTABLEKS                       R10 R9 K20 ["size"]
       92 NAMECALL                         R10 R2 K29 ["getNextOrder"]
       94 CALL                             R10 1 1
       95 SETTABLEKS                       R10 R9 K6 ["LayoutOrder"]
       97 CALL                             R7 2 1
       98 SETTABLEKS                       R7 R6 K14 ["CancelButton"]
      100 CALL                             R3 3 -1
      101 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R1 K9 ["Util"]
       23 GETTABLEKS                       R3 R3 K10 ["LayoutOrderIterator"]
       25 GETTABLEKS                       R4 R1 K11 ["ContextServices"]
       27 GETTABLEKS                       R4 R4 K12 ["Localization"]
       29 GETIMPORT                        R5 K5 [require]
       31 GETTABLEKS                       R6 R0 K6 ["Packages"]
       33 GETTABLEKS                       R6 R6 K13 ["Foundation"]
       35 CALL                             R5 1 1
       36 GETTABLEKS                       R6 R5 K14 ["Button"]
       38 GETTABLEKS                       R7 R5 K15 ["Enums"]
       40 GETTABLEKS                       R7 R7 K16 ["ButtonVariant"]
       42 GETTABLEKS                       R8 R5 K15 ["Enums"]
       44 GETTABLEKS                       R8 R8 K17 ["InputSize"]
       46 GETTABLEKS                       R9 R5 K18 ["View"]
       48 DUPCLOSURE                       R10 K19 [PROTO_0]
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R3
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R9
       53 CAPTURE                          VAL R6
       54 CAPTURE                          VAL R7
       55 CAPTURE                          VAL R8
       56 RETURN                           R10 1
