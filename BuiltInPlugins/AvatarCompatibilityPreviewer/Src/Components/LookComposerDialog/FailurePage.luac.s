PROTO_0:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["new"]
        9 CALL                             R3 0 1
       10 GETUPVAL                         R4 3
       11 GETTABLEKS                       R4 R4 K2 ["createElement"]
       13 GETUPVAL                         R5 4
       14 DUPTABLE                         R6 K5 [{["tag"] = "col align-x-center align-y-center gap-medium size-full padding-large"}]
       15 DUPTABLE                         R7 K9 [{"WarningIcon", "Title", "Subtitle"}]
       16 GETUPVAL                         R8 3
       17 GETTABLEKS                       R8 R8 K2 ["createElement"]
       19 GETUPVAL                         R9 4
       20 DUPTABLE                         R10 K13 [{["tag"] = "col align-x-center align-y-center", ["Size"], ["LayoutOrder"]}]
       21 GETIMPORT                        R11 K16 [UDim2.fromOffset]
       23 LOADN                            R12 150
       24 LOADN                            R13 150
       25 CALL                             R11 2 1
       26 SETTABLEKS                       R11 R10 K11 ["Size"]
       28 NAMECALL                         R11 R3 K17 ["getNextOrder"]
       30 CALL                             R11 1 1
       31 SETTABLEKS                       R11 R10 K12 ["LayoutOrder"]
       33 DUPTABLE                         R11 K19 [{"Icon"}]
       34 GETUPVAL                         R12 3
       35 GETTABLEKS                       R12 R12 K2 ["createElement"]
       37 GETUPVAL                         R13 5
       38 DUPTABLE                         R14 K22 [{"name", "size"}]
       39 GETUPVAL                         R15 6
       40 GETTABLEKS                       R15 R15 K23 ["Enums"]
       42 GETTABLEKS                       R15 R15 K24 ["IconName"]
       44 GETTABLEKS                       R15 R15 K25 ["TriangleExclamation"]
       46 SETTABLEKS                       R15 R14 K20 ["name"]
       48 GETTABLEKS                       R15 R2 K11 ["Size"]
       50 GETTABLEKS                       R15 R15 K26 ["Size_1500"]
       52 SETTABLEKS                       R15 R14 K21 ["size"]
       54 CALL                             R12 2 1
       55 SETTABLEKS                       R12 R11 K18 ["Icon"]
       57 CALL                             R8 3 1
       58 SETTABLEKS                       R8 R7 K6 ["WarningIcon"]
       60 GETUPVAL                         R8 3
       61 GETTABLEKS                       R8 R8 K2 ["createElement"]
       63 GETUPVAL                         R9 7
       64 DUPTABLE                         R10 K29 [{["Text"], ["tag"] = "auto-xy text-heading-small content-default", ["LayoutOrder"]}]
       65 LOADK                            R13 K30 ["LookComposerDialog"]
       66 LOADK                            R14 K31 ["CreateLookFailedTitle"]
       67 NAMECALL                         R11 R1 K32 ["getText"]
       69 CALL                             R11 3 1
       70 SETTABLEKS                       R11 R10 K27 ["Text"]
       72 NAMECALL                         R11 R3 K17 ["getNextOrder"]
       74 CALL                             R11 1 1
       75 SETTABLEKS                       R11 R10 K12 ["LayoutOrder"]
       77 CALL                             R8 2 1
       78 SETTABLEKS                       R8 R7 K7 ["Title"]
       80 GETUPVAL                         R8 3
       81 GETTABLEKS                       R8 R8 K2 ["createElement"]
       83 GETUPVAL                         R9 7
       84 DUPTABLE                         R10 K34 [{["Text"], ["tag"] = "auto-xy text-body-medium content-muted", ["LayoutOrder"]}]
       85 GETTABLEKS                       R11 R0 K35 ["errorMessage"]
       87 SETTABLEKS                       R11 R10 K27 ["Text"]
       89 NAMECALL                         R11 R3 K17 ["getNextOrder"]
       91 CALL                             R11 1 1
       92 SETTABLEKS                       R11 R10 K12 ["LayoutOrder"]
       94 CALL                             R8 2 1
       95 SETTABLEKS                       R8 R7 K8 ["Subtitle"]
       97 CALL                             R4 3 -1
       98 RETURN                           R4 -1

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
       27 GETTABLEKS                       R6 R2 K12 ["Hooks"]
       29 GETTABLEKS                       R6 R6 K13 ["useTokens"]
       31 GETIMPORT                        R7 K5 [require]
       33 GETTABLEKS                       R8 R0 K6 ["Packages"]
       35 GETTABLEKS                       R8 R8 K14 ["Framework"]
       37 CALL                             R7 1 1
       38 GETTABLEKS                       R8 R7 K15 ["ContextServices"]
       40 GETTABLEKS                       R8 R8 K16 ["Localization"]
       42 GETTABLEKS                       R9 R7 K17 ["Util"]
       44 GETTABLEKS                       R9 R9 K18 ["LayoutOrderIterator"]
       46 DUPCLOSURE                       R10 K19 [PROTO_0]
       47 CAPTURE                          VAL R8
       48 CAPTURE                          VAL R6
       49 CAPTURE                          VAL R9
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R2
       54 CAPTURE                          VAL R4
       55 RETURN                           R10 1
