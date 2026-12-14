PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R4 R0 K1 ["boxState"]
        7 GETTABLEKS                       R4 R4 K2 ["status"]
        9 GETTABLE                         R2 R3 R4
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K3 ["createElement"]
       13 GETUPVAL                         R4 3
       14 GETTABLEKS                       R4 R4 K4 ["View"]
       16 DUPTABLE                         R5 K8 [{["tag"] = "row align-y-center gap-small auto-xy", ["LayoutOrder"]}]
       17 GETTABLEKS                       R6 R0 K7 ["LayoutOrder"]
       19 SETTABLEKS                       R6 R5 K7 ["LayoutOrder"]
       21 DUPTABLE                         R6 K11 [{"Icon", "Text"}]
       22 GETTABLEKS                       R8 R0 K1 ["boxState"]
       24 GETTABLEKS                       R8 R8 K2 ["status"]
       26 JUMPIFNOTEQKS                    R8 K12 ["running"] ; [+23]
       28 GETUPVAL                         R7 2
       29 GETTABLEKS                       R7 R7 K3 ["createElement"]
       31 GETUPVAL                         R8 3
       32 GETTABLEKS                       R8 R8 K13 ["Loading"]
       34 DUPTABLE                         R9 K15 [{"size", "LayoutOrder"}]
       35 GETUPVAL                         R10 3
       36 GETTABLEKS                       R10 R10 K16 ["Enums"]
       38 GETTABLEKS                       R10 R10 K17 ["IconSize"]
       40 GETTABLEKS                       R10 R10 K18 ["Small"]
       42 SETTABLEKS                       R10 R9 K14 ["size"]
       44 MOVE                             R10 R1
       45 CALL                             R10 0 1
       46 SETTABLEKS                       R10 R9 K7 ["LayoutOrder"]
       48 CALL                             R7 2 1
       49 JUMP                             ; [+26]
       50 JUMPIFNOT                        R2 ; [+24]
       51 GETUPVAL                         R7 2
       52 GETTABLEKS                       R7 R7 K3 ["createElement"]
       54 GETUPVAL                         R8 3
       55 GETTABLEKS                       R8 R8 K9 ["Icon"]
       57 DUPTABLE                         R9 K20 [{"name", "size", "LayoutOrder"}]
       58 SETTABLEKS                       R2 R9 K19 ["name"]
       60 GETUPVAL                         R10 3
       61 GETTABLEKS                       R10 R10 K16 ["Enums"]
       63 GETTABLEKS                       R10 R10 K17 ["IconSize"]
       65 GETTABLEKS                       R10 R10 K18 ["Small"]
       67 SETTABLEKS                       R10 R9 K14 ["size"]
       69 MOVE                             R10 R1
       70 CALL                             R10 0 1
       71 SETTABLEKS                       R10 R9 K7 ["LayoutOrder"]
       73 CALL                             R7 2 1
       74 JUMP                             ; [+1]
       75 LOADNIL                          R7
       76 SETTABLEKS                       R7 R6 K9 ["Icon"]
       78 GETUPVAL                         R7 2
       79 GETTABLEKS                       R7 R7 K3 ["createElement"]
       81 GETUPVAL                         R8 3
       82 GETTABLEKS                       R8 R8 K10 ["Text"]
       84 DUPTABLE                         R9 K24 [{["Text"], ["tag"] = "auto-xy text-body-small content-emphasis", ["LayoutOrder"], ["testId"] = "BoxPanelTitle"}]
       85 GETTABLEKS                       R10 R0 K1 ["boxState"]
       87 GETTABLEKS                       R10 R10 K25 ["message"]
       89 SETTABLEKS                       R10 R9 K10 ["Text"]
       91 MOVE                             R10 R1
       92 CALL                             R10 0 1
       93 SETTABLEKS                       R10 R9 K7 ["LayoutOrder"]
       95 CALL                             R7 2 1
       96 SETTABLEKS                       R7 R6 K10 ["Text"]
       98 CALL                             R3 3 -1
       99 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["BoxSessionsViewModel"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["Foundation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K9 ["Packages"]
       27 GETTABLEKS                       R4 R4 K11 ["LoadingSkeleton3D"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Packages"]
       34 GETTABLEKS                       R5 R5 K12 ["React"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K9 ["Packages"]
       41 GETTABLEKS                       R6 R6 K13 ["ReactUtils"]
       43 CALL                             R5 1 1
       44 DUPTABLE                         R6 K17 [{"pending", "succeeded", "failed"}]
       45 GETTABLEKS                       R7 R2 K18 ["Enums"]
       47 GETTABLEKS                       R7 R7 K19 ["IconName"]
       49 GETTABLEKS                       R7 R7 K20 ["Nebula"]
       51 SETTABLEKS                       R7 R6 K14 ["pending"]
       53 GETTABLEKS                       R7 R2 K18 ["Enums"]
       55 GETTABLEKS                       R7 R7 K19 ["IconName"]
       57 GETTABLEKS                       R7 R7 K21 ["Check"]
       59 SETTABLEKS                       R7 R6 K15 ["succeeded"]
       61 GETTABLEKS                       R7 R2 K18 ["Enums"]
       63 GETTABLEKS                       R7 R7 K19 ["IconName"]
       65 GETTABLEKS                       R7 R7 K22 ["TriangleExclamation"]
       67 SETTABLEKS                       R7 R6 K16 ["failed"]
       69 DUPCLOSURE                       R7 K23 [PROTO_0]
       70 CAPTURE                          VAL R5
       71 CAPTURE                          VAL R6
       72 CAPTURE                          VAL R4
       73 CAPTURE                          VAL R2
       74 GETTABLEKS                       R8 R4 K24 ["memo"]
       76 MOVE                             R9 R7
       77 CALL                             R8 1 -1
       78 RETURN                           R8 -1
