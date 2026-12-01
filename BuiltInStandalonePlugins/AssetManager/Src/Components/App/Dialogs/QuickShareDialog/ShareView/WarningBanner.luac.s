PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["Hooks"]
        7 GETTABLEKS                       R2 R2 K2 ["useTokens"]
        9 CALL                             R2 0 1
       10 GETUPVAL                         R3 2
       11 CALL                             R3 0 1
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K3 ["createElement"]
       15 GETUPVAL                         R5 1
       16 GETTABLEKS                       R5 R5 K4 ["View"]
       18 DUPTABLE                         R6 K9 [{["LayoutOrder"], ["tag"], ["testId"] = "permissions-warning-banner"}]
       19 GETTABLEKS                       R7 R0 K5 ["LayoutOrder"]
       21 SETTABLEKS                       R7 R6 K5 ["LayoutOrder"]
       23 NEWTABLE                         R7 4 0
       25 LOADB                            R8 1
       26 SETTABLEKS                       R8 R7 K10 ["row align-y-center gap-small size-full-0 auto-y stroke-system-warning radius-medium bg-surface-200"]
       28 SETTABLEKS                       R3 R7 K11 ["padding-xsmall"]
       30 NOT                              R8 R3
       31 SETTABLEKS                       R8 R7 K12 ["padding-small"]
       33 SETTABLEKS                       R7 R6 K6 ["tag"]
       35 DUPTABLE                         R7 K16 [{"Icon", "Text", "ViewButton"}]
       36 GETUPVAL                         R8 3
       37 GETTABLEKS                       R8 R8 K3 ["createElement"]
       39 GETUPVAL                         R9 1
       40 GETTABLEKS                       R9 R9 K13 ["Icon"]
       42 DUPTABLE                         R10 K22 [{["LayoutOrder"] = 1, ["name"], ["size"], ["style"], ["variant"]}]
       43 GETUPVAL                         R11 1
       44 GETTABLEKS                       R11 R11 K23 ["Enums"]
       46 GETTABLEKS                       R11 R11 K24 ["IconName"]
       48 GETTABLEKS                       R11 R11 K25 ["TriangleExclamation"]
       50 SETTABLEKS                       R11 R10 K18 ["name"]
       52 JUMPIFNOT                        R3 ; [+8]
       53 GETUPVAL                         R11 1
       54 GETTABLEKS                       R11 R11 K23 ["Enums"]
       56 GETTABLEKS                       R11 R11 K26 ["IconSize"]
       58 GETTABLEKS                       R11 R11 K27 ["Medium"]
       60 JUMP                             ; [+7]
       61 GETUPVAL                         R11 1
       62 GETTABLEKS                       R11 R11 K23 ["Enums"]
       64 GETTABLEKS                       R11 R11 K26 ["IconSize"]
       66 GETTABLEKS                       R11 R11 K28 ["Large"]
       68 SETTABLEKS                       R11 R10 K19 ["size"]
       70 GETTABLEKS                       R11 R2 K29 ["Color"]
       72 GETTABLEKS                       R11 R11 K30 ["System"]
       74 GETTABLEKS                       R11 R11 K31 ["Warning"]
       76 SETTABLEKS                       R11 R10 K20 ["style"]
       78 GETUPVAL                         R11 1
       79 GETTABLEKS                       R11 R11 K23 ["Enums"]
       81 GETTABLEKS                       R11 R11 K32 ["IconVariant"]
       83 GETTABLEKS                       R11 R11 K33 ["Filled"]
       85 SETTABLEKS                       R11 R10 K21 ["variant"]
       87 CALL                             R8 2 1
       88 SETTABLEKS                       R8 R7 K13 ["Icon"]
       90 GETUPVAL                         R8 3
       91 GETTABLEKS                       R8 R8 K3 ["createElement"]
       93 GETUPVAL                         R9 1
       94 GETTABLEKS                       R9 R9 K14 ["Text"]
       96 DUPTABLE                         R10 K35 [{["LayoutOrder"] = 2, ["Text"], ["tag"]}]
       97 LOADK                            R13 K36 ["QuickShare"]
       98 LOADK                            R14 K37 ["PermissionBannerTitle"]
       99 NAMECALL                         R11 R1 K38 ["getText"]
      101 CALL                             R11 3 1
      102 SETTABLEKS                       R11 R10 K14 ["Text"]
      104 NEWTABLE                         R11 4 0
      106 LOADB                            R12 1
      107 SETTABLEKS                       R12 R11 K39 ["fill auto-y text-align-x-left"]
      109 SETTABLEKS                       R3 R11 K40 ["text-title-small"]
      111 NOT                              R12 R3
      112 SETTABLEKS                       R12 R11 K41 ["text-title-medium"]
      114 SETTABLEKS                       R11 R10 K6 ["tag"]
      116 CALL                             R8 2 1
      117 SETTABLEKS                       R8 R7 K14 ["Text"]
      119 GETUPVAL                         R8 3
      120 GETTABLEKS                       R8 R8 K3 ["createElement"]
      122 GETUPVAL                         R9 1
      123 GETTABLEKS                       R9 R9 K42 ["Button"]
      125 DUPTABLE                         R10 K46 [{["LayoutOrder"] = 3, ["text"], ["variant"], ["size"], ["onActivated"]}]
      126 LOADK                            R13 K36 ["QuickShare"]
      127 LOADK                            R14 K47 ["PermissionBannerButton"]
      128 NAMECALL                         R11 R1 K38 ["getText"]
      130 CALL                             R11 3 1
      131 SETTABLEKS                       R11 R10 K44 ["text"]
      133 GETUPVAL                         R11 1
      134 GETTABLEKS                       R11 R11 K23 ["Enums"]
      136 GETTABLEKS                       R11 R11 K48 ["ButtonVariant"]
      138 GETTABLEKS                       R11 R11 K49 ["Utility"]
      140 SETTABLEKS                       R11 R10 K21 ["variant"]
      142 JUMPIFNOT                        R3 ; [+8]
      143 GETUPVAL                         R11 1
      144 GETTABLEKS                       R11 R11 K23 ["Enums"]
      146 GETTABLEKS                       R11 R11 K50 ["InputSize"]
      148 GETTABLEKS                       R11 R11 K51 ["XSmall"]
      150 JUMP                             ; [+7]
      151 GETUPVAL                         R11 1
      152 GETTABLEKS                       R11 R11 K23 ["Enums"]
      154 GETTABLEKS                       R11 R11 K50 ["InputSize"]
      156 GETTABLEKS                       R11 R11 K52 ["Small"]
      158 SETTABLEKS                       R11 R10 K19 ["size"]
      160 GETTABLEKS                       R11 R0 K53 ["OnViewErrors"]
      162 SETTABLEKS                       R11 R10 K45 ["onActivated"]
      164 CALL                             R8 2 1
      165 SETTABLEKS                       R8 R7 K15 ["ViewButton"]
      167 CALL                             R4 3 -1
      168 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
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
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["ContextServices"]
       30 GETTABLEKS                       R5 R4 K11 ["Localization"]
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R0 K12 ["Src"]
       36 GETTABLEKS                       R7 R7 K13 ["Flags"]
       38 GETTABLEKS                       R7 R7 K14 ["getFFlagAmrShareUseOnlyAssets"]
       40 CALL                             R6 1 1
       41 DUPCLOSURE                       R7 K15 [PROTO_0]
       42 CAPTURE                          VAL R5
       43 CAPTURE                          VAL R2
       44 CAPTURE                          VAL R6
       45 CAPTURE                          VAL R1
       46 RETURN                           R7 1
