PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Tooltip"]
        4 DUPTABLE                         R3 K3 [{["title"] = "New note"}]
        5 DUPTABLE                         R4 K5 [{"Button"}]
        6 GETUPVAL                         R5 0
        7 GETUPVAL                         R6 1
        8 GETTABLEKS                       R6 R6 K6 ["IconButton"]
       10 DUPTABLE                         R7 K15 [{["icon"] = "speech-bubble-align-center", ["size"], ["isCircular"] = True, ["variant"], ["onActivated"], ["testId"]}]
       11 GETUPVAL                         R8 1
       12 GETTABLEKS                       R8 R8 K16 ["Enums"]
       14 GETTABLEKS                       R8 R8 K17 ["InputSize"]
       16 GETTABLEKS                       R8 R8 K18 ["Small"]
       18 SETTABLEKS                       R8 R7 K9 ["size"]
       20 GETUPVAL                         R8 1
       21 GETTABLEKS                       R8 R8 K16 ["Enums"]
       23 GETTABLEKS                       R8 R8 K19 ["ButtonVariant"]
       25 GETTABLEKS                       R8 R8 K20 ["Emphasis"]
       27 SETTABLEKS                       R8 R7 K12 ["variant"]
       29 GETUPVAL                         R8 2
       30 SETTABLEKS                       R8 R7 K13 ["onActivated"]
       32 GETTABLEKS                       R8 R0 K14 ["testId"]
       34 SETTABLEKS                       R8 R7 K14 ["testId"]
       36 CALL                             R5 2 1
       37 SETTABLEKS                       R5 R4 K4 ["Button"]
       39 CALL                             R1 3 -1
       40 RETURN                           R1 -1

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
