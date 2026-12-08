PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["data"]
        3 GETTABLEKS                       R1 R0 K1 ["labels"]
        5 GETTABLEKS                       R1 R1 K2 ["COLLABORATION_SETTINGS_LABELS"]
        7 GETUPVAL                         R2 1
        8 CALL                             R2 0 1
        9 JUMPIFNOT                        R2 ; [+8]
       10 DUPTABLE                         R2 K4 [{"layout", "labels"}]
       11 GETTABLEKS                       R3 R0 K5 ["layoutWire"]
       13 SETTABLEKS                       R3 R2 K3 ["layout"]
       15 SETTABLEKS                       R1 R2 K1 ["labels"]
       17 RETURN                           R2 1
       18 GETIMPORT                        R2 K8 [table.clone]
       20 MOVE                             R3 R1
       21 CALL                             R2 1 1
       22 DUPTABLE                         R3 K10 [{"label"}]
       23 GETTABLEKS                       R4 R1 K11 ["TeamCreate"]
       25 GETTABLEKS                       R4 R4 K12 ["title"]
       27 SETTABLEKS                       R4 R3 K9 ["label"]
       29 SETTABLEKS                       R3 R2 K11 ["TeamCreate"]
       31 DUPTABLE                         R3 K14 [{"label", "hint"}]
       32 GETTABLEKS                       R4 R1 K15 ["TeamCreateEnabled"]
       34 GETTABLEKS                       R4 R4 K9 ["label"]
       36 SETTABLEKS                       R4 R3 K9 ["label"]
       38 GETTABLEKS                       R4 R1 K11 ["TeamCreate"]
       40 GETTABLEKS                       R4 R4 K16 ["description"]
       42 SETTABLEKS                       R4 R3 K13 ["hint"]
       44 SETTABLEKS                       R3 R2 K15 ["TeamCreateEnabled"]
       46 DUPTABLE                         R3 K10 [{"label"}]
       47 GETTABLEKS                       R4 R1 K17 ["DraftsMode"]
       49 GETTABLEKS                       R4 R4 K12 ["title"]
       51 SETTABLEKS                       R4 R3 K9 ["label"]
       53 SETTABLEKS                       R3 R2 K17 ["DraftsMode"]
       55 DUPTABLE                         R3 K19 [{"text"}]
       56 GETTABLEKS                       R4 R1 K17 ["DraftsMode"]
       58 GETTABLEKS                       R4 R4 K16 ["description"]
       60 SETTABLEKS                       R4 R3 K18 ["text"]
       62 SETTABLEKS                       R3 R2 K20 ["DraftsModeDescription"]
       64 DUPTABLE                         R3 K4 [{"layout", "labels"}]
       65 GETIMPORT                        R4 K22 [require]
       67 GETIMPORT                        R5 K24 [script]
       69 GETTABLEKS                       R5 R5 K25 ["Parent"]
       71 GETTABLEKS                       R5 R5 K26 ["legacyLayoutWire"]
       73 CALL                             R4 1 1
       74 SETTABLEKS                       R4 R3 K3 ["layout"]
       76 SETTABLEKS                       R2 R3 K1 ["labels"]
       78 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["CollaborationSettings"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K7 ["Src"]
       22 GETTABLEKS                       R3 R3 K8 ["Flags"]
       24 GETTABLEKS                       R3 R3 K9 ["getFFlagGameSettingsCollaborationDesign"]
       26 CALL                             R2 1 1
       27 DUPCLOSURE                       R3 K10 [PROTO_0]
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R2
       30 RETURN                           R3 1
