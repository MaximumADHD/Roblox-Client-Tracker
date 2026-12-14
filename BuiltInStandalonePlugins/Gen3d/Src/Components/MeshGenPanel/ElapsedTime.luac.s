PROTO_0:
        0 FASTCALL1                        MATH_FLOOR R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K2 [math.floor]
        4 CALL                             R1 1 1
        5 GETIMPORT                        R2 K5 [string.format]
        7 LOADK                            R3 K6 ["%d:%02d"]
        8 IDIVK                            R4 R1 K7 [60]
        9 MODK                             R5 R1 K7 [60]
       10 CALL                             R2 3 -1
       11 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 ADD                              R2 R0 R3
        3 CALL                             R1 1 -1
        4 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["useClock"]
       10 CALL                             R2 0 1
       11 GETIMPORT                        R5 K5 [os.clock]
       13 CALL                             R5 0 1
       14 GETTABLEKS                       R6 R0 K6 ["startTime"]
       16 SUB                              R4 R5 R6
       17 NAMECALL                         R5 R2 K7 ["getValue"]
       19 CALL                             R5 1 1
       20 SUB                              R3 R4 R5
       21 GETUPVAL                         R4 2
       22 GETTABLEKS                       R4 R4 K8 ["createNextOrder"]
       24 CALL                             R4 0 1
       25 GETUPVAL                         R5 0
       26 GETTABLEKS                       R5 R5 K9 ["createElement"]
       28 GETUPVAL                         R6 3
       29 GETTABLEKS                       R6 R6 K10 ["View"]
       31 DUPTABLE                         R7 K14 [{["tag"] = "row align-y-center gap-small auto-xy", ["LayoutOrder"]}]
       32 GETTABLEKS                       R8 R0 K13 ["LayoutOrder"]
       34 SETTABLEKS                       R8 R7 K13 ["LayoutOrder"]
       36 DUPTABLE                         R8 K17 [{"Label", "Time"}]
       37 GETUPVAL                         R9 0
       38 GETTABLEKS                       R9 R9 K9 ["createElement"]
       40 GETUPVAL                         R10 3
       41 GETTABLEKS                       R10 R10 K18 ["Text"]
       43 DUPTABLE                         R11 K20 [{["Text"], ["tag"] = "auto-xy text-body-small content-muted", ["LayoutOrder"]}]
       44 LOADK                            R14 K21 ["MeshGenPanel"]
       45 LOADK                            R15 K22 ["Elapsed"]
       46 NAMECALL                         R12 R1 K23 ["getText"]
       48 CALL                             R12 3 1
       49 SETTABLEKS                       R12 R11 K18 ["Text"]
       51 MOVE                             R12 R4
       52 CALL                             R12 0 1
       53 SETTABLEKS                       R12 R11 K13 ["LayoutOrder"]
       55 CALL                             R9 2 1
       56 SETTABLEKS                       R9 R8 K15 ["Label"]
       58 GETUPVAL                         R9 0
       59 GETTABLEKS                       R9 R9 K9 ["createElement"]
       61 GETUPVAL                         R10 3
       62 GETTABLEKS                       R10 R10 K18 ["Text"]
       64 DUPTABLE                         R11 K20 [{["Text"], ["tag"] = "auto-xy text-body-small content-muted", ["LayoutOrder"]}]
       65 NEWCLOSURE                       R14 P0
       66 CAPTURE                          UPVAL U4
       67 CAPTURE                          VAL R3
       68 NAMECALL                         R12 R2 K24 ["map"]
       70 CALL                             R12 2 1
       71 SETTABLEKS                       R12 R11 K18 ["Text"]
       73 MOVE                             R12 R4
       74 CALL                             R12 0 1
       75 SETTABLEKS                       R12 R11 K13 ["LayoutOrder"]
       77 CALL                             R9 2 1
       78 SETTABLEKS                       R9 R8 K16 ["Time"]
       80 CALL                             R5 3 -1
       81 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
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
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       37 GETTABLEKS                       R4 R4 K12 ["Localization"]
       39 DUPCLOSURE                       R5 K13 [PROTO_0]
       40 DUPCLOSURE                       R6 K14 [PROTO_2]
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R5
       46 GETTABLEKS                       R7 R2 K15 ["memo"]
       48 MOVE                             R8 R6
       49 CALL                             R7 1 -1
       50 RETURN                           R7 -1
