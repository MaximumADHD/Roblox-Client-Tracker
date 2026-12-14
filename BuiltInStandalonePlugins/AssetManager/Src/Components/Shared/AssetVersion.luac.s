PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R3 R0 K1 ["VersionNumber"]
        6 JUMPIFNOT                        R3 ; [+7]
        7 LOADK                            R2 K2 ["v%*"]
        8 GETTABLEKS                       R4 R0 K1 ["VersionNumber"]
       10 NAMECALL                         R2 R2 K3 ["format"]
       12 CALL                             R2 2 1
       13 JUMP                             ; [+5]
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K4 ["Constants"]
       17 GETTABLEKS                       R2 R2 K5 ["PlaceholderText"]
       19 GETUPVAL                         R3 2
       20 GETTABLEKS                       R3 R3 K6 ["createElement"]
       22 GETUPVAL                         R4 3
       23 GETTABLEKS                       R4 R4 K7 ["View"]
       25 DUPTABLE                         R5 K12 [{["LayoutOrder"], ["tag"], ["testId"] = "asset-version"}]
       26 GETTABLEKS                       R6 R0 K8 ["LayoutOrder"]
       28 SETTABLEKS                       R6 R5 K8 ["LayoutOrder"]
       30 GETTABLEKS                       R7 R0 K13 ["IsGrid"]
       32 JUMPIFNOT                        R7 ; [+2]
       33 LOADK                            R6 K14 ["row align-y-center gap-xsmall auto-xy"]
       34 JUMP                             ; [+1]
       35 LOADK                            R6 K15 ["row align-y-center gap-xsmall size-full"]
       36 SETTABLEKS                       R6 R5 K9 ["tag"]
       38 DUPTABLE                         R6 K18 [{"VersionText", "DraftText"}]
       39 GETUPVAL                         R7 2
       40 GETTABLEKS                       R7 R7 K6 ["createElement"]
       42 GETUPVAL                         R8 3
       43 GETTABLEKS                       R8 R8 K19 ["Text"]
       45 DUPTABLE                         R9 K21 [{["LayoutOrder"] = 1, ["Text"], ["tag"]}]
       46 SETTABLEKS                       R2 R9 K19 ["Text"]
       48 GETTABLEKS                       R11 R0 K13 ["IsGrid"]
       50 JUMPIFNOT                        R11 ; [+2]
       51 LOADK                            R10 K22 ["auto-xy text-caption-small content-muted"]
       52 JUMP                             ; [+1]
       53 LOADK                            R10 K23 ["shrink size-0-full auto-x text-body-small text-align-x-left text-truncate-end"]
       54 SETTABLEKS                       R10 R9 K9 ["tag"]
       56 CALL                             R7 2 1
       57 SETTABLEKS                       R7 R6 K16 ["VersionText"]
       59 GETTABLEKS                       R8 R0 K24 ["IsDraft"]
       61 JUMPIFNOT                        R8 ; [+33]
       62 GETUPVAL                         R7 2
       63 GETTABLEKS                       R7 R7 K6 ["createElement"]
       65 GETUPVAL                         R8 3
       66 GETTABLEKS                       R8 R8 K19 ["Text"]
       68 DUPTABLE                         R9 K28 [{["LayoutOrder"] = 2, ["Text"], ["size"], ["tag"], ["testId"] = "asset-version-draft-text"}]
       69 LOADK                            R12 K29 ["AssetStatus"]
       70 LOADK                            R13 K30 ["Draft"]
       71 NAMECALL                         R10 R1 K31 ["getText"]
       73 CALL                             R10 3 1
       74 SETTABLEKS                       R10 R9 K19 ["Text"]
       76 GETUPVAL                         R10 3
       77 GETTABLEKS                       R10 R10 K32 ["Enums"]
       79 GETTABLEKS                       R10 R10 K33 ["InputSize"]
       81 GETTABLEKS                       R10 R10 K34 ["XSmall"]
       83 SETTABLEKS                       R10 R9 K26 ["size"]
       85 GETTABLEKS                       R11 R0 K13 ["IsGrid"]
       87 JUMPIFNOT                        R11 ; [+2]
       88 LOADK                            R10 K35 ["auto-xy text-body-small content-muted"]
       89 JUMP                             ; [+1]
       90 LOADK                            R10 K36 ["shrink size-0-full auto-x text-body-small text-truncate-end content-muted"]
       91 SETTABLEKS                       R10 R9 K9 ["tag"]
       93 CALL                             R7 2 1
       94 JUMP                             ; [+1]
       95 LOADNIL                          R7
       96 SETTABLEKS                       R7 R6 K17 ["DraftText"]
       98 CALL                             R3 3 -1
       99 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetManagement"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["React"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R3 K11 ["ContextServices"]
       37 GETTABLEKS                       R6 R5 K12 ["Localization"]
       39 DUPCLOSURE                       R7 K13 [PROTO_0]
       40 CAPTURE                          VAL R6
       41 CAPTURE                          VAL R1
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R2
       44 RETURN                           R7 1
