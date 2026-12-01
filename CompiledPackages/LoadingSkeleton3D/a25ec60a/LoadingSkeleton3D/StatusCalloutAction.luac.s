PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["action"]
        2 GETUPVAL                         R3 0
        3 CALL                             R3 0 1
        4 JUMPIFNOT                        R3 ; [+3]
        5 GETTABLEKS                       R2 R1 K1 ["tooltip"]
        7 JUMP                             ; [+1]
        8 LOADNIL                          R2
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K2 ["createElement"]
       12 GETUPVAL                         R4 2
       13 DUPTABLE                         R5 K9 [{"LayoutOrder", "testId", "icon", "onActivated", "size", "variant"}]
       14 JUMPIFNOT                        R2 ; [+2]
       15 LOADNIL                          R6
       16 JUMP                             ; [+2]
       17 GETTABLEKS                       R6 R0 K3 ["LayoutOrder"]
       19 SETTABLEKS                       R6 R5 K3 ["LayoutOrder"]
       21 GETTABLEKS                       R6 R1 K4 ["testId"]
       23 SETTABLEKS                       R6 R5 K4 ["testId"]
       25 GETTABLEKS                       R6 R1 K5 ["icon"]
       27 SETTABLEKS                       R6 R5 K5 ["icon"]
       29 GETTABLEKS                       R6 R1 K6 ["onActivated"]
       31 SETTABLEKS                       R6 R5 K6 ["onActivated"]
       33 GETUPVAL                         R6 3
       34 GETTABLEKS                       R6 R6 K10 ["Enums"]
       36 GETTABLEKS                       R6 R6 K11 ["InputSize"]
       38 GETTABLEKS                       R6 R6 K12 ["Small"]
       40 SETTABLEKS                       R6 R5 K7 ["size"]
       42 GETUPVAL                         R6 3
       43 GETTABLEKS                       R6 R6 K10 ["Enums"]
       45 GETTABLEKS                       R6 R6 K13 ["ButtonVariant"]
       47 GETTABLEKS                       R6 R6 K14 ["Utility"]
       49 SETTABLEKS                       R6 R5 K8 ["variant"]
       51 CALL                             R3 2 1
       52 JUMPIF                           R2 ; [+1]
       53 RETURN                           R3 1
       54 GETUPVAL                         R4 1
       55 GETTABLEKS                       R4 R4 K2 ["createElement"]
       57 GETUPVAL                         R5 4
       58 DUPTABLE                         R6 K18 [{"LayoutOrder", "title", "side", "align", "testId"}]
       59 GETTABLEKS                       R7 R0 K3 ["LayoutOrder"]
       61 SETTABLEKS                       R7 R6 K3 ["LayoutOrder"]
       63 SETTABLEKS                       R2 R6 K15 ["title"]
       65 GETUPVAL                         R7 3
       66 GETTABLEKS                       R7 R7 K10 ["Enums"]
       68 GETTABLEKS                       R7 R7 K19 ["PopoverSide"]
       70 GETTABLEKS                       R7 R7 K20 ["Top"]
       72 SETTABLEKS                       R7 R6 K16 ["side"]
       74 GETUPVAL                         R7 3
       75 GETTABLEKS                       R7 R7 K10 ["Enums"]
       77 GETTABLEKS                       R7 R7 K21 ["PopoverAlign"]
       79 GETTABLEKS                       R7 R7 K22 ["Center"]
       81 SETTABLEKS                       R7 R6 K17 ["align"]
       83 GETTABLEKS                       R7 R1 K4 ["testId"]
       85 JUMPIFNOT                        R7 ; [+6]
       86 LOADK                            R7 K23 ["%*--tooltip"]
       87 GETTABLEKS                       R9 R1 K4 ["testId"]
       89 NAMECALL                         R7 R7 K24 ["format"]
       91 CALL                             R7 2 1
       92 SETTABLEKS                       R7 R6 K4 ["testId"]
       94 MOVE                             R7 R3
       95 CALL                             R4 3 -1
       96 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["LoadingSkeleton3D"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Types"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K10 ["Flags"]
       30 GETTABLEKS                       R5 R5 K11 ["getFFlagLoadingSkeleton3DActionTooltips"]
       32 CALL                             R4 1 1
       33 GETTABLEKS                       R5 R1 K12 ["IconButton"]
       35 GETTABLEKS                       R6 R1 K13 ["Tooltip"]
       37 DUPCLOSURE                       R7 K14 [PROTO_0]
       38 CAPTURE                          VAL R4
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R5
       41 CAPTURE                          VAL R1
       42 CAPTURE                          VAL R6
       43 RETURN                           R7 1
