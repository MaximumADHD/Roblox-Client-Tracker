PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["createElement"]
       10 GETUPVAL                         R3 2
       11 DUPTABLE                         R4 K7 [{["tag"] = "col align-x-center align-y-center size-full-full padding-medium bg-surface-200", ["testId"] = "--basic-example"}]
       12 DUPTABLE                         R5 K10 [{"OptionalContent", "VersionLabel"}]
       13 GETTABLEKS                       R7 R0 K11 ["showContent"]
       15 JUMPIFNOT                        R7 ; [+14]
       16 GETUPVAL                         R6 0
       17 GETTABLEKS                       R6 R6 K2 ["createElement"]
       19 GETUPVAL                         R7 3
       20 DUPTABLE                         R8 K17 [{["Text"], ["tag"] = "auto-xy padding-small text-heading-medium radius-small bg-action-standard content-action-standard", ["LayoutOrder"] = 1, ["testId"] = "--basic-example-content"}]
       21 LOADK                            R11 K18 ["BasicExample"]
       22 LOADK                            R12 K12 ["Text"]
       23 NAMECALL                         R9 R1 K19 ["getText"]
       25 CALL                             R9 3 1
       26 SETTABLEKS                       R9 R8 K12 ["Text"]
       28 CALL                             R6 2 1
       29 JUMP                             ; [+1]
       30 LOADNIL                          R6
       31 SETTABLEKS                       R6 R5 K8 ["OptionalContent"]
       33 GETUPVAL                         R6 0
       34 GETTABLEKS                       R6 R6 K2 ["createElement"]
       36 GETUPVAL                         R7 3
       37 DUPTABLE                         R8 K23 [{["Text"], ["tag"] = "auto-xy padding-small text-body-small radius-small bg-action-standard content-action-standard", ["LayoutOrder"] = 2, ["testId"] = "--basic-example-version"}]
       38 LOADK                            R9 K24 ["Version: %*"]
       39 GETUPVAL                         R11 4
       40 NAMECALL                         R9 R9 K25 ["format"]
       42 CALL                             R9 2 1
       43 SETTABLEKS                       R9 R8 K12 ["Text"]
       45 CALL                             R6 2 1
       46 SETTABLEKS                       R6 R5 K9 ["VersionLabel"]
       48 CALL                             R2 3 -1
       49 RETURN                           R2 -1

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
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R3 R3 K10 ["Contexts"]
       30 GETTABLEKS                       R3 R3 K11 ["Localization"]
       32 GETTABLEKS                       R4 R2 K12 ["View"]
       34 GETTABLEKS                       R5 R2 K13 ["Text"]
       36 GETIMPORT                        R6 K5 [require]
       38 GETTABLEKS                       R7 R0 K14 ["Src"]
       40 GETTABLEKS                       R7 R7 K15 ["Version"]
       42 CALL                             R6 1 1
       43 DUPCLOSURE                       R7 K16 [PROTO_0]
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R5
       48 CAPTURE                          VAL R6
       49 RETURN                           R7 1
