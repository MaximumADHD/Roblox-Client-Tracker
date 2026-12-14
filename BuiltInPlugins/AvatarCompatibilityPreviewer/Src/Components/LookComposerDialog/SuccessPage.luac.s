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
       12 DUPTABLE                         R5 K5 [{["tag"] = "col align-x-center align-y-center gap-medium size-full padding-large"}]
       13 DUPTABLE                         R6 K9 [{"Thumbnail", "Title", "Subtitle"}]
       14 GETUPVAL                         R7 2
       15 GETTABLEKS                       R7 R7 K2 ["createElement"]
       17 GETUPVAL                         R8 3
       18 DUPTABLE                         R9 K12 [{"LayoutOrder", "AutomaticSize"}]
       19 NAMECALL                         R10 R2 K13 ["getNextOrder"]
       21 CALL                             R10 1 1
       22 SETTABLEKS                       R10 R9 K10 ["LayoutOrder"]
       24 GETIMPORT                        R10 K16 [Enum.AutomaticSize.XY]
       26 SETTABLEKS                       R10 R9 K11 ["AutomaticSize"]
       28 DUPTABLE                         R10 K18 [{"ThumbnailContent"}]
       29 GETTABLEKS                       R11 R0 K19 ["lookPreview"]
       31 SETTABLEKS                       R11 R10 K17 ["ThumbnailContent"]
       33 CALL                             R7 3 1
       34 SETTABLEKS                       R7 R6 K6 ["Thumbnail"]
       36 GETUPVAL                         R7 2
       37 GETTABLEKS                       R7 R7 K2 ["createElement"]
       39 GETUPVAL                         R8 4
       40 DUPTABLE                         R9 K22 [{["Text"], ["tag"] = "auto-xy text-heading-small content-default", ["LayoutOrder"]}]
       41 LOADK                            R12 K23 ["LookComposerDialog"]
       42 LOADK                            R13 K24 ["CreateLookSuccessTitle"]
       43 NAMECALL                         R10 R1 K25 ["getText"]
       45 CALL                             R10 3 1
       46 SETTABLEKS                       R10 R9 K20 ["Text"]
       48 NAMECALL                         R10 R2 K13 ["getNextOrder"]
       50 CALL                             R10 1 1
       51 SETTABLEKS                       R10 R9 K10 ["LayoutOrder"]
       53 CALL                             R7 2 1
       54 SETTABLEKS                       R7 R6 K7 ["Title"]
       56 GETUPVAL                         R7 2
       57 GETTABLEKS                       R7 R7 K2 ["createElement"]
       59 GETUPVAL                         R8 4
       60 DUPTABLE                         R9 K27 [{["Text"], ["tag"] = "auto-xy text-body-medium content-muted", ["LayoutOrder"]}]
       61 LOADK                            R12 K23 ["LookComposerDialog"]
       62 LOADK                            R13 K28 ["CreateLookSuccessSubtitle"]
       63 NAMECALL                         R10 R1 K25 ["getText"]
       65 CALL                             R10 3 1
       66 SETTABLEKS                       R10 R9 K20 ["Text"]
       68 NAMECALL                         R10 R2 K13 ["getNextOrder"]
       70 CALL                             R10 1 1
       71 SETTABLEKS                       R10 R9 K10 ["LayoutOrder"]
       73 CALL                             R7 2 1
       74 SETTABLEKS                       R7 R6 K8 ["Subtitle"]
       76 CALL                             R3 3 -1
       77 RETURN                           R3 -1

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
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K6 ["Packages"]
       29 GETTABLEKS                       R6 R6 K11 ["Framework"]
       31 CALL                             R5 1 1
       32 GETTABLEKS                       R6 R5 K12 ["ContextServices"]
       34 GETTABLEKS                       R6 R6 K13 ["Localization"]
       36 GETTABLEKS                       R7 R5 K14 ["Util"]
       38 GETTABLEKS                       R7 R7 K15 ["LayoutOrderIterator"]
       40 DUPCLOSURE                       R8 K16 [PROTO_0]
       41 CAPTURE                          VAL R6
       42 CAPTURE                          VAL R7
       43 CAPTURE                          VAL R1
       44 CAPTURE                          VAL R3
       45 CAPTURE                          VAL R4
       46 RETURN                           R8 1
