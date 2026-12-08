PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["tutorialData"]
        2 JUMPIF                           R1 ; [+2]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["createElement"]
        8 GETUPVAL                         R3 1
        9 DUPTABLE                         R4 K5 [{["tag"] = "col flex-between align-x-center align-y-center padding-x-medium bg-surface-100", ["Size"]}]
       10 GETIMPORT                        R5 K8 [UDim2.new]
       12 LOADN                            R6 1
       13 LOADN                            R7 0
       14 LOADN                            R8 0
       15 LOADN                            R9 32
       16 CALL                             R5 4 1
       17 SETTABLEKS                       R5 R4 K4 ["Size"]
       19 DUPTABLE                         R5 K11 [{"Content", "Divider"}]
       20 GETUPVAL                         R6 0
       21 GETTABLEKS                       R6 R6 K1 ["createElement"]
       23 GETUPVAL                         R7 1
       24 DUPTABLE                         R8 K13 [{["tag"] = "row flex-between align-x-center align-y-center fill", ["Size"]}]
       25 GETIMPORT                        R9 K15 [UDim2.fromScale]
       27 LOADN                            R10 1
       28 LOADN                            R11 0
       29 CALL                             R9 2 1
       30 SETTABLEKS                       R9 R8 K4 ["Size"]
       32 DUPTABLE                         R9 K18 [{"Title", "TableOfContents"}]
       33 GETUPVAL                         R10 0
       34 GETTABLEKS                       R10 R10 K1 ["createElement"]
       36 GETUPVAL                         R11 2
       37 DUPTABLE                         R12 K23 [{["tag"] = "size-0-full auto-x text-body-medium text-align-x-left", ["Text"], ["LayoutOrder"] = 0}]
       38 GETTABLEKS                       R13 R1 K24 ["info"]
       40 GETTABLEKS                       R13 R13 K25 ["title"]
       42 SETTABLEKS                       R13 R12 K20 ["Text"]
       44 CALL                             R10 2 1
       45 SETTABLEKS                       R10 R9 K16 ["Title"]
       47 GETUPVAL                         R10 0
       48 GETTABLEKS                       R10 R10 K1 ["createElement"]
       50 GETUPVAL                         R11 3
       51 DUPTABLE                         R12 K34 [{["LayoutOrder"] = 1, ["icon"], ["isCircular"] = True, ["size"], ["onActivated"], ["testId"] = "--knowledge-tutorials-TableOfContentsButton"}]
       52 GETTABLEKS                       R14 R0 K35 ["isTableOfContentsOpen"]
       54 JUMPIFNOT                        R14 ; [+2]
       55 LOADK                            R13 K36 ["icons/navigation/close"]
       56 JUMP                             ; [+1]
       57 LOADK                            R13 K37 ["icons/common/hamburgermenu"]
       58 SETTABLEKS                       R13 R12 K27 ["icon"]
       60 GETUPVAL                         R13 4
       61 GETTABLEKS                       R13 R13 K38 ["Enums"]
       63 GETTABLEKS                       R13 R13 K39 ["IconSize"]
       65 GETTABLEKS                       R13 R13 K40 ["Small"]
       67 SETTABLEKS                       R13 R12 K30 ["size"]
       69 GETTABLEKS                       R13 R0 K41 ["onTableOfContentsClicked"]
       71 SETTABLEKS                       R13 R12 K31 ["onActivated"]
       73 CALL                             R10 2 1
       74 SETTABLEKS                       R10 R9 K17 ["TableOfContents"]
       76 CALL                             R6 3 1
       77 SETTABLEKS                       R6 R5 K9 ["Content"]
       79 GETUPVAL                         R6 0
       80 GETTABLEKS                       R6 R6 K1 ["createElement"]
       82 GETUPVAL                         R7 5
       83 DUPTABLE                         R8 K42 [{["LayoutOrder"] = 1}]
       84 CALL                             R6 2 1
       85 SETTABLEKS                       R6 R5 K10 ["Divider"]
       87 CALL                             R2 3 -1
       88 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["KnowledgeTutorials"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Packages"]
       18 GETTABLEKS                       R3 R3 K9 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Packages"]
       25 GETTABLEKS                       R4 R4 K10 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K11 ["View"]
       30 GETTABLEKS                       R5 R3 K12 ["Text"]
       32 GETTABLEKS                       R6 R3 K13 ["IconButton"]
       34 GETTABLEKS                       R7 R3 K14 ["Divider"]
       36 DUPCLOSURE                       R8 K15 [PROTO_0]
       37 CAPTURE                          VAL R2
       38 CAPTURE                          VAL R4
       39 CAPTURE                          VAL R5
       40 CAPTURE                          VAL R6
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R7
       43 RETURN                           R8 1
