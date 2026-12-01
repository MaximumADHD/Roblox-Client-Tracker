PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createElement"]
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K2 ["View"]
       10 DUPTABLE                         R4 K6 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"]}]
       11 GETTABLEKS                       R5 R0 K7 ["layoutOrder"]
       13 SETTABLEKS                       R5 R4 K5 ["LayoutOrder"]
       15 DUPTABLE                         R5 K10 [{"Header", "Rows"}]
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K1 ["createElement"]
       19 GETUPVAL                         R7 2
       20 GETTABLEKS                       R7 R7 K11 ["Text"]
       22 DUPTABLE                         R8 K13 [{["Text"], ["LayoutOrder"], ["tag"] = "auto-xy padding-x-small content-emphasis text-label-small"}]
       23 GETTABLEKS                       R9 R0 K14 ["text"]
       25 SETTABLEKS                       R9 R8 K11 ["Text"]
       27 MOVE                             R9 R1
       28 CALL                             R9 0 1
       29 SETTABLEKS                       R9 R8 K5 ["LayoutOrder"]
       31 CALL                             R6 2 1
       32 SETTABLEKS                       R6 R5 K8 ["Header"]
       34 GETUPVAL                         R6 1
       35 GETTABLEKS                       R6 R6 K1 ["createElement"]
       37 GETUPVAL                         R7 2
       38 GETTABLEKS                       R7 R7 K2 ["View"]
       40 DUPTABLE                         R8 K16 [{["LayoutOrder"], ["tag"] = "col gap-xsmall size-full-0 auto-y"}]
       41 MOVE                             R9 R1
       42 CALL                             R9 0 1
       43 SETTABLEKS                       R9 R8 K5 ["LayoutOrder"]
       45 GETTABLEKS                       R9 R0 K17 ["children"]
       47 CALL                             R6 3 1
       48 SETTABLEKS                       R6 R5 K9 ["Rows"]
       50 CALL                             R2 3 -1
       51 RETURN                           R2 -1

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
