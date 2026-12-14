PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K3 [{["tag"] = "col gap-small auto-xy"}]
        5 DUPTABLE                         R3 K6 [{"Existing", "NewFeature"}]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K0 ["createElement"]
        9 GETUPVAL                         R5 2
       10 DUPTABLE                         R6 K14 [{["Text"] = "This was here before the feature", ["tag"] = "auto-xy content-default", ["LayoutOrder"] = 1, ["testId"] = "--flag-example-existing"}]
       11 CALL                             R4 2 1
       12 SETTABLEKS                       R4 R3 K4 ["Existing"]
       14 GETUPVAL                         R5 3
       15 CALL                             R5 0 1
       16 JUMPIFNOT                        R5 ; [+7]
       17 GETUPVAL                         R4 0
       18 GETTABLEKS                       R4 R4 K0 ["createElement"]
       20 GETUPVAL                         R5 2
       21 DUPTABLE                         R6 K19 [{["Text"] = "This is the new feature", ["tag"] = "auto-xy content-emphasis", ["LayoutOrder"] = 2, ["testId"] = "--flag-example-new-feature"}]
       22 CALL                             R4 2 1
       23 JUMP                             ; [+1]
       24 LOADNIL                          R4
       25 SETTABLEKS                       R4 R3 K5 ["NewFeature"]
       27 CALL                             R0 3 -1
       28 RETURN                           R0 -1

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
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["Text"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K11 ["Src"]
       29 GETTABLEKS                       R6 R6 K12 ["Flags"]
       31 GETTABLEKS                       R6 R6 K13 ["getFFlagSuperTemplateExampleFeature"]
       33 CALL                             R5 1 1
       34 DUPCLOSURE                       R6 K14 [PROTO_0]
       35 CAPTURE                          VAL R1
       36 CAPTURE                          VAL R3
       37 CAPTURE                          VAL R4
       38 CAPTURE                          VAL R5
       39 RETURN                           R6 1
