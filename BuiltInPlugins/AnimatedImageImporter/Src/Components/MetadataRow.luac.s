PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createElement"]
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K2 ["View"]
       10 DUPTABLE                         R4 K6 [{["tag"] = "row gap-small align-y-center size-full-0 auto-y padding-y-xxsmall padding-right-small", ["LayoutOrder"]}]
       11 GETTABLEKS                       R5 R0 K7 ["layoutOrder"]
       13 SETTABLEKS                       R5 R4 K5 ["LayoutOrder"]
       15 DUPTABLE                         R5 K10 [{"Label", "Child"}]
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K1 ["createElement"]
       19 GETUPVAL                         R7 2
       20 GETTABLEKS                       R7 R7 K2 ["View"]
       22 DUPTABLE                         R8 K12 [{["LayoutOrder"], ["tag"] = "padding-left-small auto-y fill"}]
       23 MOVE                             R9 R1
       24 CALL                             R9 0 1
       25 SETTABLEKS                       R9 R8 K5 ["LayoutOrder"]
       27 GETUPVAL                         R9 1
       28 GETTABLEKS                       R9 R9 K1 ["createElement"]
       30 GETUPVAL                         R10 2
       31 GETTABLEKS                       R10 R10 K13 ["Text"]
       33 DUPTABLE                         R11 K15 [{["Text"], ["tag"] = "text-body-small auto-xy"}]
       34 GETTABLEKS                       R12 R0 K16 ["text"]
       36 SETTABLEKS                       R12 R11 K13 ["Text"]
       38 CALL                             R9 2 -1
       39 CALL                             R6 -1 1
       40 SETTABLEKS                       R6 R5 K8 ["Label"]
       42 GETUPVAL                         R6 1
       43 GETTABLEKS                       R6 R6 K1 ["createElement"]
       45 GETUPVAL                         R7 2
       46 GETTABLEKS                       R7 R7 K2 ["View"]
       48 DUPTABLE                         R8 K18 [{["tag"] = "auto-y fill", ["LayoutOrder"]}]
       49 MOVE                             R9 R1
       50 CALL                             R9 0 1
       51 SETTABLEKS                       R9 R8 K5 ["LayoutOrder"]
       53 GETTABLEKS                       R9 R0 K19 ["children"]
       55 CALL                             R6 3 1
       56 SETTABLEKS                       R6 R5 K9 ["Child"]
       58 CALL                             R2 3 -1
       59 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 DUPCLOSURE                       R4 K10 [PROTO_0]
       29 CAPTURE                          VAL R3
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R1
       32 RETURN                           R4 1
