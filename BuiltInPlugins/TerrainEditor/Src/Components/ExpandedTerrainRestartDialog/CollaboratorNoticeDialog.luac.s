PROTO_0:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["use"]
        7 CALL                             R2 0 1
        8 NAMECALL                         R2 R2 K1 ["get"]
       10 CALL                             R2 1 1
       11 GETUPVAL                         R4 2
       12 GETTABLEKS                       R5 R0 K3 ["disconnectAt"]
       14 CALL                             R4 1 1
       15 ORK                              R3 R4 K2 [0]
       16 GETUPVAL                         R4 3
       17 GETTABLEKS                       R4 R4 K4 ["join"]
       19 NAMECALL                         R5 R2 K5 ["GetUri"]
       21 CALL                             R5 1 1
       22 DUPTABLE                         R6 K10 [{["Category"] = "Panels", ["ItemId"] = "ExpandedTerrainRestartCollaboratorNoticeDialog"}]
       23 CALL                             R4 2 1
       24 GETUPVAL                         R5 3
       25 GETTABLEKS                       R5 R5 K4 ["join"]
       27 MOVE                             R6 R4
       28 DUPTABLE                         R7 K12 [{["Category"] = "Widgets"}]
       29 CALL                             R5 2 1
       30 GETUPVAL                         R6 4
       31 GETTABLEKS                       R6 R6 K13 ["createElement"]
       33 GETUPVAL                         R7 5
       34 DUPTABLE                         R8 K21 [{["uri"], ["type"] = "Warning", ["title"], ["description"], ["primaryAction"], ["escapeAction"]}]
       35 SETTABLEKS                       R4 R8 K14 ["uri"]
       37 LOADK                            R11 K9 ["ExpandedTerrainRestartCollaboratorNoticeDialog"]
       38 LOADK                            R12 K22 ["Title"]
       39 NAMECALL                         R9 R1 K23 ["getText"]
       41 CALL                             R9 3 1
       42 SETTABLEKS                       R9 R8 K17 ["title"]
       44 LOADK                            R11 K9 ["ExpandedTerrainRestartCollaboratorNoticeDialog"]
       45 LOADK                            R12 K24 ["Description"]
       46 DUPTABLE                         R13 K27 [{"name", "seconds"}]
       47 GETTABLEKS                       R14 R0 K28 ["requestedByName"]
       49 SETTABLEKS                       R14 R13 K25 ["name"]
       51 SETTABLEKS                       R3 R13 K26 ["seconds"]
       53 NAMECALL                         R9 R1 K23 ["getText"]
       55 CALL                             R9 4 1
       56 SETTABLEKS                       R9 R8 K18 ["description"]
       58 DUPTABLE                         R9 K31 [{"uri", "text", "onActivated"}]
       59 GETUPVAL                         R10 3
       60 GETTABLEKS                       R10 R10 K32 ["child"]
       62 MOVE                             R11 R5
       63 LOADK                            R12 K33 ["OK"]
       64 CALL                             R10 2 1
       65 SETTABLEKS                       R10 R9 K14 ["uri"]
       67 LOADK                            R12 K9 ["ExpandedTerrainRestartCollaboratorNoticeDialog"]
       68 LOADK                            R13 K33 ["OK"]
       69 NAMECALL                         R10 R1 K23 ["getText"]
       71 CALL                             R10 3 1
       72 SETTABLEKS                       R10 R9 K29 ["text"]
       74 GETTABLEKS                       R10 R0 K34 ["onDismiss"]
       76 SETTABLEKS                       R10 R9 K30 ["onActivated"]
       78 SETTABLEKS                       R9 R8 K19 ["primaryAction"]
       80 DUPTABLE                         R9 K36 [{"uri", "onClose"}]
       81 GETUPVAL                         R10 3
       82 GETTABLEKS                       R10 R10 K32 ["child"]
       84 MOVE                             R11 R5
       85 LOADK                            R12 K37 ["Close"]
       86 CALL                             R10 2 1
       87 SETTABLEKS                       R10 R9 K14 ["uri"]
       89 GETTABLEKS                       R10 R0 K34 ["onDismiss"]
       91 SETTABLEKS                       R10 R9 K35 ["onClose"]
       93 SETTABLEKS                       R9 R8 K20 ["escapeAction"]
       95 CALL                             R6 2 -1
       96 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K10 ["ContextServices"]
       30 GETTABLEKS                       R4 R4 K11 ["Localization"]
       32 GETTABLEKS                       R5 R1 K10 ["ContextServices"]
       34 GETTABLEKS                       R5 R5 K12 ["Plugin"]
       36 GETTABLEKS                       R6 R3 K13 ["Components"]
       38 GETTABLEKS                       R6 R6 K14 ["Dialog"]
       40 GETTABLEKS                       R7 R3 K15 ["Util"]
       42 GETTABLEKS                       R7 R7 K16 ["StudioUri"]
       44 GETIMPORT                        R8 K5 [require]
       46 GETTABLEKS                       R9 R0 K17 ["Src"]
       48 GETTABLEKS                       R9 R9 K18 ["Hooks"]
       50 GETTABLEKS                       R9 R9 K19 ["useSecondsUntilServerTime"]
       52 CALL                             R8 1 1
       53 DUPCLOSURE                       R9 K20 [PROTO_0]
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R5
       56 CAPTURE                          VAL R8
       57 CAPTURE                          VAL R7
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R6
       60 RETURN                           R9 1
