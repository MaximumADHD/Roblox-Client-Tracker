PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["createElement"]
        5 GETUPVAL                         R3 2
        6 DUPTABLE                         R4 K8 [{["name"], ["variant"], ["size"], ["style"], ["testId"] = "--start-page-BranchIcon", ["LayoutOrder"]}]
        7 GETUPVAL                         R5 3
        8 GETTABLEKS                       R5 R5 K9 ["TwoArrowsBranchRight"]
       10 SETTABLEKS                       R5 R4 K1 ["name"]
       12 GETUPVAL                         R5 4
       13 GETTABLEKS                       R5 R5 K10 ["Regular"]
       15 SETTABLEKS                       R5 R4 K2 ["variant"]
       17 GETUPVAL                         R5 5
       18 GETTABLEKS                       R5 R5 K11 ["Small"]
       20 SETTABLEKS                       R5 R4 K3 ["size"]
       22 GETTABLEKS                       R5 R1 K12 ["Color"]
       24 GETTABLEKS                       R5 R5 K13 ["Content"]
       26 GETTABLEKS                       R5 R5 K14 ["Emphasis"]
       28 SETTABLEKS                       R5 R4 K4 ["style"]
       30 GETTABLEKS                       R5 R0 K7 ["LayoutOrder"]
       32 SETTABLEKS                       R5 R4 K7 ["LayoutOrder"]
       34 CALL                             R2 2 -1
       35 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["isSource"]
        6 JUMPIFNOT                        R2 ; [+56]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["createElement"]
       10 GETUPVAL                         R3 2
       11 DUPTABLE                         R4 K6 [{["LayoutOrder"], ["tag"] = "col align-y-center size-0-full grow"}]
       12 GETTABLEKS                       R5 R0 K3 ["LayoutOrder"]
       14 SETTABLEKS                       R5 R4 K3 ["LayoutOrder"]
       16 DUPTABLE                         R5 K9 [{"Name", "Branch"}]
       17 GETUPVAL                         R6 1
       18 GETTABLEKS                       R6 R6 K2 ["createElement"]
       20 GETUPVAL                         R7 3
       21 DUPTABLE                         R8 K14 [{["text"], ["tag"] = "text-body-small content-emphasis text-align-x-left text-truncate-end size-full-0 auto-y", ["layoutOrder"] = 1}]
       22 GETTABLEKS                       R9 R0 K15 ["name"]
       24 SETTABLEKS                       R9 R8 K10 ["text"]
       26 CALL                             R6 2 1
       27 SETTABLEKS                       R6 R5 K7 ["Name"]
       29 GETUPVAL                         R6 1
       30 GETTABLEKS                       R6 R6 K2 ["createElement"]
       32 GETUPVAL                         R7 2
       33 DUPTABLE                         R8 K18 [{["LayoutOrder"] = 2, ["tag"] = "row align-y-center gap-xsmall auto-xy"}]
       34 DUPTABLE                         R9 K21 [{"Icon", "Label"}]
       35 GETUPVAL                         R10 1
       36 GETTABLEKS                       R10 R10 K2 ["createElement"]
       38 GETUPVAL                         R11 4
       39 DUPTABLE                         R12 K22 [{["LayoutOrder"] = 1}]
       40 CALL                             R10 2 1
       41 SETTABLEKS                       R10 R9 K19 ["Icon"]
       43 GETUPVAL                         R10 1
       44 GETTABLEKS                       R10 R10 K2 ["createElement"]
       46 GETUPVAL                         R11 5
       47 DUPTABLE                         R12 K25 [{["Text"], ["LayoutOrder"] = 2, ["tag"] = "text-body-small content-emphasis auto-xy"}]
       48 LOADK                            R15 K26 ["Plugin"]
       49 LOADK                            R16 K27 ["Branch.Main"]
       50 NAMECALL                         R13 R1 K28 ["getText"]
       52 CALL                             R13 3 1
       53 SETTABLEKS                       R13 R12 K23 ["Text"]
       55 CALL                             R10 2 1
       56 SETTABLEKS                       R10 R9 K20 ["Label"]
       58 CALL                             R6 3 1
       59 SETTABLEKS                       R6 R5 K8 ["Branch"]
       61 CALL                             R2 3 -1
       62 RETURN                           R2 -1
       63 GETUPVAL                         R2 1
       64 GETTABLEKS                       R2 R2 K2 ["createElement"]
       66 GETUPVAL                         R3 2
       67 DUPTABLE                         R4 K30 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-xsmall size-0-full grow"}]
       68 GETTABLEKS                       R5 R0 K3 ["LayoutOrder"]
       70 SETTABLEKS                       R5 R4 K3 ["LayoutOrder"]
       72 DUPTABLE                         R5 K31 [{"Icon", "Name"}]
       73 GETUPVAL                         R6 1
       74 GETTABLEKS                       R6 R6 K2 ["createElement"]
       76 GETUPVAL                         R7 4
       77 DUPTABLE                         R8 K22 [{["LayoutOrder"] = 1}]
       78 CALL                             R6 2 1
       79 SETTABLEKS                       R6 R5 K19 ["Icon"]
       81 GETUPVAL                         R6 1
       82 GETTABLEKS                       R6 R6 K2 ["createElement"]
       84 GETUPVAL                         R7 3
       85 DUPTABLE                         R8 K33 [{["text"], ["tag"] = "text-body-small content-emphasis text-align-x-left text-align-y-center text-truncate-end size-0-full grow", ["layoutOrder"] = 2}]
       86 GETTABLEKS                       R9 R0 K15 ["name"]
       88 SETTABLEKS                       R9 R8 K10 ["text"]
       90 CALL                             R6 2 1
       91 SETTABLEKS                       R6 R5 K7 ["Name"]
       93 CALL                             R2 3 -1
       94 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R3 R3 K10 ["Localization"]
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K11 ["Src"]
       29 GETTABLEKS                       R5 R5 K12 ["Util"]
       31 GETTABLEKS                       R5 R5 K13 ["Foundation"]
       33 CALL                             R4 1 1
       34 GETTABLEKS                       R5 R4 K14 ["Hooks"]
       36 GETTABLEKS                       R5 R5 K15 ["useTokens"]
       38 GETTABLEKS                       R6 R4 K16 ["Icon"]
       40 GETTABLEKS                       R7 R4 K17 ["Text"]
       42 GETTABLEKS                       R8 R4 K18 ["View"]
       44 GETTABLEKS                       R9 R4 K19 ["Enums"]
       46 GETTABLEKS                       R9 R9 K20 ["IconName"]
       48 GETTABLEKS                       R10 R4 K19 ["Enums"]
       50 GETTABLEKS                       R10 R10 K21 ["IconSize"]
       52 GETTABLEKS                       R11 R4 K19 ["Enums"]
       54 GETTABLEKS                       R11 R11 K22 ["IconVariant"]
       56 GETIMPORT                        R12 K5 [require]
       58 GETTABLEKS                       R13 R0 K11 ["Src"]
       60 GETTABLEKS                       R13 R13 K23 ["Components"]
       62 GETTABLEKS                       R13 R13 K24 ["TruncatableText"]
       64 CALL                             R12 1 1
       65 DUPCLOSURE                       R13 K25 [PROTO_0]
       66 CAPTURE                          VAL R5
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R9
       70 CAPTURE                          VAL R11
       71 CAPTURE                          VAL R10
       72 DUPCLOSURE                       R14 K26 [PROTO_1]
       73 CAPTURE                          VAL R3
       74 CAPTURE                          VAL R1
       75 CAPTURE                          VAL R8
       76 CAPTURE                          VAL R12
       77 CAPTURE                          VAL R13
       78 CAPTURE                          VAL R7
       79 RETURN                           R14 1
