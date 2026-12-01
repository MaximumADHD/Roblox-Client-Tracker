PROTO_0:
        0 JUMPIFNOT                        R0 ; [+7]
        1 LOADK                            R3 K0 ["AnnotationsToolActive"]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K1 ["isActive"]
        5 NAMECALL                         R1 R0 K2 ["SetAttribute"]
        7 CALL                             R1 3 0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useCallback"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 NEWTABLE                         R3 0 1
        7 GETTABLEKS                       R4 R0 K1 ["isActive"]
        9 SETLIST                          R3 R4 1 [1]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 1
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K2 ["Tooltip"]
       16 DUPTABLE                         R4 K8 [{["LayoutOrder"], ["title"], ["side"], ["hasArrow"] = False}]
       17 GETTABLEKS                       R5 R0 K9 ["layoutOrder"]
       19 SETTABLEKS                       R5 R4 K3 ["LayoutOrder"]
       21 GETTABLEKS                       R5 R0 K4 ["title"]
       23 SETTABLEKS                       R5 R4 K4 ["title"]
       25 GETUPVAL                         R5 2
       26 GETTABLEKS                       R5 R5 K10 ["Enums"]
       28 GETTABLEKS                       R5 R5 K11 ["PopoverSide"]
       30 GETTABLEKS                       R5 R5 K12 ["Top"]
       32 SETTABLEKS                       R5 R4 K5 ["side"]
       34 DUPTABLE                         R5 K14 [{"Button"}]
       35 GETUPVAL                         R6 1
       36 GETUPVAL                         R7 2
       37 GETTABLEKS                       R7 R7 K15 ["IconButton"]
       39 DUPTABLE                         R8 K22 [{"ref", "icon", "size", "variant", "onActivated", "testId"}]
       40 SETTABLEKS                       R1 R8 K16 ["ref"]
       42 GETTABLEKS                       R9 R0 K17 ["icon"]
       44 SETTABLEKS                       R9 R8 K17 ["icon"]
       46 GETUPVAL                         R9 2
       47 GETTABLEKS                       R9 R9 K10 ["Enums"]
       49 GETTABLEKS                       R9 R9 K23 ["InputSize"]
       51 GETTABLEKS                       R9 R9 K24 ["Small"]
       53 SETTABLEKS                       R9 R8 K18 ["size"]
       55 GETTABLEKS                       R10 R0 K1 ["isActive"]
       57 JUMPIFNOT                        R10 ; [+8]
       58 GETUPVAL                         R9 2
       59 GETTABLEKS                       R9 R9 K10 ["Enums"]
       61 GETTABLEKS                       R9 R9 K25 ["ButtonVariant"]
       63 GETTABLEKS                       R9 R9 K26 ["Emphasis"]
       65 JUMP                             ; [+7]
       66 GETUPVAL                         R9 2
       67 GETTABLEKS                       R9 R9 K10 ["Enums"]
       69 GETTABLEKS                       R9 R9 K25 ["ButtonVariant"]
       71 GETTABLEKS                       R9 R9 K27 ["Utility"]
       73 SETTABLEKS                       R9 R8 K19 ["variant"]
       75 GETTABLEKS                       R9 R0 K20 ["onActivated"]
       77 SETTABLEKS                       R9 R8 K20 ["onActivated"]
       79 GETTABLEKS                       R9 R0 K21 ["testId"]
       81 SETTABLEKS                       R9 R8 K21 ["testId"]
       83 CALL                             R6 2 1
       84 SETTABLEKS                       R6 R5 K13 ["Button"]
       86 CALL                             R2 3 -1
       87 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R3 K9 ["createElement"]
       21 DUPCLOSURE                       R5 K10 [PROTO_1]
       22 CAPTURE                          VAL R3
       23 CAPTURE                          VAL R4
       24 CAPTURE                          VAL R2
       25 RETURN                           R5 1
