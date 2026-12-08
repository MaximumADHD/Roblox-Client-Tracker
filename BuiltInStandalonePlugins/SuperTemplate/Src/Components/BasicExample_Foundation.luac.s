PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["createNextOrder"]
       10 CALL                             R2 0 1
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K3 ["createElement"]
       14 GETUPVAL                         R4 3
       15 DUPTABLE                         R5 K8 [{["tag"] = "col align-x-center align-y-center size-full-full padding-medium bg-surface-200", ["testId"] = "--basic-example"}]
       16 DUPTABLE                         R6 K11 [{"OptionalContent", "VersionLabel"}]
       17 GETTABLEKS                       R8 R0 K12 ["showContent"]
       19 JUMPIFNOT                        R8 ; [+18]
       20 GETUPVAL                         R7 0
       21 GETTABLEKS                       R7 R7 K3 ["createElement"]
       23 GETUPVAL                         R8 4
       24 DUPTABLE                         R9 K17 [{["Text"], ["tag"] = "auto-xy padding-small text-heading-medium radius-small bg-action-standard content-action-standard", ["LayoutOrder"], ["testId"] = "--basic-example-content"}]
       25 LOADK                            R12 K18 ["BasicExample"]
       26 LOADK                            R13 K13 ["Text"]
       27 NAMECALL                         R10 R1 K19 ["getText"]
       29 CALL                             R10 3 1
       30 SETTABLEKS                       R10 R9 K13 ["Text"]
       32 MOVE                             R10 R2
       33 CALL                             R10 0 1
       34 SETTABLEKS                       R10 R9 K15 ["LayoutOrder"]
       36 CALL                             R7 2 1
       37 JUMP                             ; [+1]
       38 LOADNIL                          R7
       39 SETTABLEKS                       R7 R6 K9 ["OptionalContent"]
       41 GETUPVAL                         R7 0
       42 GETTABLEKS                       R7 R7 K3 ["createElement"]
       44 GETUPVAL                         R8 4
       45 DUPTABLE                         R9 K22 [{["Text"], ["tag"] = "auto-xy padding-small text-body-small radius-small bg-action-standard content-action-standard", ["LayoutOrder"], ["testId"] = "--basic-example-version"}]
       46 LOADK                            R10 K23 ["Version: %*"]
       47 GETUPVAL                         R12 5
       48 NAMECALL                         R10 R10 K24 ["format"]
       50 CALL                             R10 2 1
       51 SETTABLEKS                       R10 R9 K13 ["Text"]
       53 MOVE                             R10 R2
       54 CALL                             R10 0 1
       55 SETTABLEKS                       R10 R9 K15 ["LayoutOrder"]
       57 CALL                             R7 2 1
       58 SETTABLEKS                       R7 R6 K10 ["VersionLabel"]
       60 CALL                             R3 3 -1
       61 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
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
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       37 GETTABLEKS                       R4 R4 K12 ["Localization"]
       39 GETTABLEKS                       R5 R3 K13 ["View"]
       41 GETTABLEKS                       R6 R3 K14 ["Text"]
       43 GETIMPORT                        R7 K5 [require]
       45 GETTABLEKS                       R8 R0 K15 ["Src"]
       47 GETTABLEKS                       R8 R8 K16 ["Version"]
       49 CALL                             R7 1 1
       50 DUPCLOSURE                       R8 K17 [PROTO_0]
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R4
       53 CAPTURE                          VAL R2
       54 CAPTURE                          VAL R5
       55 CAPTURE                          VAL R6
       56 CAPTURE                          VAL R7
       57 RETURN                           R8 1
