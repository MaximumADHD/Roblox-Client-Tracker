PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["IconButton"]
        4 DUPTABLE                         R3 K9 [{["icon"] = "speech-bubble-align-center", ["size"], ["isCircular"] = True, ["variant"], ["onActivated"], ["testId"]}]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K10 ["Enums"]
        8 GETTABLEKS                       R4 R4 K11 ["InputSize"]
       10 GETTABLEKS                       R4 R4 K12 ["Small"]
       12 SETTABLEKS                       R4 R3 K3 ["size"]
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K10 ["Enums"]
       17 GETTABLEKS                       R4 R4 K13 ["ButtonVariant"]
       19 GETTABLEKS                       R4 R4 K14 ["Emphasis"]
       21 SETTABLEKS                       R4 R3 K6 ["variant"]
       23 GETUPVAL                         R4 2
       24 SETTABLEKS                       R4 R3 K7 ["onActivated"]
       26 GETTABLEKS                       R4 R0 K8 ["testId"]
       28 SETTABLEKS                       R4 R3 K8 ["testId"]
       30 CALL                             R1 2 1
       31 GETTABLEKS                       R3 R0 K15 ["hideTooltip"]
       33 JUMPIFNOT                        R3 ; [+2]
       34 MOVE                             R2 R1
       35 RETURN                           R2 1
       36 GETUPVAL                         R2 0
       37 GETUPVAL                         R3 1
       38 GETTABLEKS                       R3 R3 K16 ["Tooltip"]
       40 DUPTABLE                         R4 K19 [{["title"] = "New note"}]
       41 DUPTABLE                         R5 K21 [{"Button"}]
       42 SETTABLEKS                       R1 R5 K20 ["Button"]
       44 CALL                             R2 3 1
       45 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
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
       21 GETTABLEKS                       R3 R2 K9 ["createElement"]
       23 DUPCLOSURE                       R4 K10 [PROTO_0]
       24 DUPCLOSURE                       R5 K11 [PROTO_1]
       25 CAPTURE                          VAL R3
       26 CAPTURE                          VAL R1
       27 CAPTURE                          VAL R4
       28 RETURN                           R5 1
