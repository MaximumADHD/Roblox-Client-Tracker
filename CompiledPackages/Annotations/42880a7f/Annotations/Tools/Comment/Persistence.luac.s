PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["hit"]
        2 DUPTABLE                         R2 K2 [{"point", "hit"}]
        3 DUPTABLE                         R3 K5 [{"x", "y"}]
        4 GETTABLEKS                       R4 R0 K1 ["point"]
        6 GETTABLEKS                       R4 R4 K6 ["X"]
        8 SETTABLEKS                       R4 R3 K3 ["x"]
       10 GETTABLEKS                       R4 R0 K1 ["point"]
       12 GETTABLEKS                       R4 R4 K7 ["Y"]
       14 SETTABLEKS                       R4 R3 K4 ["y"]
       16 SETTABLEKS                       R3 R2 K1 ["point"]
       18 JUMPIFNOT                        R1 ; [+47]
       19 DUPTABLE                         R3 K15 [{"target", "name", "className", "path", "position", "normal", "localPosition"}]
       20 GETTABLEKS                       R4 R1 K8 ["target"]
       22 SETTABLEKS                       R4 R3 K8 ["target"]
       24 GETTABLEKS                       R4 R1 K9 ["name"]
       26 SETTABLEKS                       R4 R3 K9 ["name"]
       28 GETTABLEKS                       R4 R1 K10 ["className"]
       30 SETTABLEKS                       R4 R3 K10 ["className"]
       32 GETTABLEKS                       R4 R1 K11 ["path"]
       34 SETTABLEKS                       R4 R3 K11 ["path"]
       36 GETUPVAL                         R4 0
       37 GETTABLEKS                       R4 R4 K16 ["point3"]
       39 GETTABLEKS                       R5 R1 K12 ["position"]
       41 CALL                             R4 1 1
       42 SETTABLEKS                       R4 R3 K12 ["position"]
       44 GETUPVAL                         R4 0
       45 GETTABLEKS                       R4 R4 K16 ["point3"]
       47 GETTABLEKS                       R5 R1 K13 ["normal"]
       49 CALL                             R4 1 1
       50 SETTABLEKS                       R4 R3 K13 ["normal"]
       52 GETTABLEKS                       R5 R1 K14 ["localPosition"]
       54 JUMPIFNOT                        R5 ; [+7]
       55 GETUPVAL                         R4 0
       56 GETTABLEKS                       R4 R4 K16 ["point3"]
       58 GETTABLEKS                       R5 R1 K14 ["localPosition"]
       60 CALL                             R4 1 1
       61 JUMP                             ; [+1]
       62 LOADNIL                          R4
       63 SETTABLEKS                       R4 R3 K14 ["localPosition"]
       65 JUMP                             ; [+1]
       66 LOADNIL                          R3
       67 SETTABLEKS                       R3 R2 K0 ["hit"]
       69 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["hit"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R5 R0 K1 ["point"]
        5 NAMECALL                         R3 R3 K2 ["JSONEncode"]
        7 CALL                             R3 2 1
        8 JUMPIF                           R2 ; [+9]
        9 LOADK                            R6 K3 ["context"]
       10 LOADK                            R8 K4 ["{\"point\":"]
       11 MOVE                             R9 R3
       12 LOADK                            R10 K5 [",\"hit\":null}"]
       13 CONCAT                           R7 R8 R10
       14 NAMECALL                         R4 R1 K6 ["SetAttribute"]
       16 CALL                             R4 3 0
       17 RETURN                           R0 0
       18 LOADK                            R6 K3 ["context"]
       19 GETUPVAL                         R7 0
       20 DUPTABLE                         R9 K7 [{"point", "hit"}]
       21 GETTABLEKS                       R10 R0 K1 ["point"]
       23 SETTABLEKS                       R10 R9 K1 ["point"]
       25 DUPTABLE                         R10 K11 [{"position", "normal", "localPosition"}]
       26 GETTABLEKS                       R11 R2 K8 ["position"]
       28 SETTABLEKS                       R11 R10 K8 ["position"]
       30 GETTABLEKS                       R11 R2 K9 ["normal"]
       32 SETTABLEKS                       R11 R10 K9 ["normal"]
       34 GETTABLEKS                       R11 R2 K10 ["localPosition"]
       36 SETTABLEKS                       R11 R10 K10 ["localPosition"]
       38 SETTABLEKS                       R10 R9 K0 ["hit"]
       40 NAMECALL                         R7 R7 K2 ["JSONEncode"]
       42 CALL                             R7 2 -1
       43 NAMECALL                         R4 R1 K6 ["SetAttribute"]
       45 CALL                             R4 -1 0
       46 GETUPVAL                         R4 1
       47 GETTABLEKS                       R4 R4 K12 ["writeTargetReference"]
       49 LOADK                            R5 K13 ["HitTarget"]
       50 MOVE                             R6 R2
       51 MOVE                             R7 R1
       52 CALL                             R4 3 0
       53 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["readJsonAttribute"]
        3 MOVE                             R2 R0
        4 LOADK                            R3 K1 ["context"]
        5 CALL                             R1 2 1
        6 GETTABLEKS                       R2 R1 K2 ["hit"]
        8 JUMPIFNOT                        R2 ; [+30]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K3 ["readTargetReference"]
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K4 ["findReference"]
       15 MOVE                             R5 R0
       16 LOADK                            R6 K5 ["HitTarget"]
       17 CALL                             R4 2 -1
       18 CALL                             R3 -1 1
       19 GETTABLEKS                       R4 R3 K6 ["target"]
       21 SETTABLEKS                       R4 R2 K6 ["target"]
       23 GETTABLEKS                       R4 R3 K7 ["name"]
       25 SETTABLEKS                       R4 R2 K7 ["name"]
       27 GETTABLEKS                       R4 R3 K8 ["className"]
       29 SETTABLEKS                       R4 R2 K8 ["className"]
       31 GETTABLEKS                       R4 R3 K9 ["path"]
       33 SETTABLEKS                       R4 R2 K9 ["path"]
       35 GETTABLEKS                       R4 R3 K10 ["playtestMatch"]
       37 SETTABLEKS                       R4 R2 K10 ["playtestMatch"]
       39 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["hit"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 LOADK                            R2 K1 ["Comment on %*"]
        4 GETTABLEKS                       R4 R1 K2 ["name"]
        6 NAMECALL                         R2 R2 K3 ["format"]
        8 CALL                             R2 2 1
        9 RETURN                           R2 1
       10 LOADK                            R2 K4 ["Comment in empty space"]
       11 RETURN                           R2 1

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["hit"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+5]
        4 DUPTABLE                         R3 K2 [{"context"}]
        5 SETTABLEKS                       R0 R3 K1 ["context"]
        7 RETURN                           R3 1
        8 GETIMPORT                        R3 K5 [table.clone]
       10 MOVE                             R4 R2
       11 CALL                             R3 1 1
       12 LOADNIL                          R4
       13 SETTABLEKS                       R4 R3 K6 ["target"]
       15 DUPTABLE                         R4 K8 [{"context", "hitReference"}]
       16 DUPTABLE                         R5 K10 [{"point", "hit"}]
       17 GETTABLEKS                       R6 R0 K9 ["point"]
       19 SETTABLEKS                       R6 R5 K9 ["point"]
       21 SETTABLEKS                       R3 R5 K0 ["hit"]
       23 SETTABLEKS                       R5 R4 K1 ["context"]
       25 GETUPVAL                         R5 0
       26 GETTABLEKS                       R5 R5 K11 ["fromInstance"]
       28 GETTABLEKS                       R6 R2 K6 ["target"]
       30 MOVE                             R7 R1
       31 GETTABLEKS                       R8 R2 K12 ["position"]
       33 CALL                             R5 3 1
       34 SETTABLEKS                       R5 R4 K7 ["hitReference"]
       36 RETURN                           R4 1

PROTO_5:
        0 GETTABLEKS                       R2 R0 K0 ["context"]
        2 GETTABLEKS                       R2 R2 K1 ["hit"]
        4 JUMPIFNOTEQKNIL                  R2 ; [+4]
        6 GETTABLEKS                       R3 R0 K0 ["context"]
        8 RETURN                           R3 1
        9 GETIMPORT                        R3 K4 [table.clone]
       11 MOVE                             R4 R2
       12 CALL                             R3 1 1
       13 MOVE                             R4 R1
       14 GETTABLEKS                       R5 R0 K5 ["hitReference"]
       16 CALL                             R4 1 2
       17 SETTABLEKS                       R4 R3 K6 ["target"]
       19 SETTABLEKS                       R5 R3 K7 ["playtestMatch"]
       21 DUPTABLE                         R4 K9 [{"point", "hit"}]
       22 GETTABLEKS                       R5 R0 K0 ["context"]
       24 GETTABLEKS                       R5 R5 K8 ["point"]
       26 SETTABLEKS                       R5 R4 K8 ["point"]
       28 SETTABLEKS                       R3 R4 K1 ["hit"]
       30 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Tools"]
       17 GETTABLEKS                       R3 R3 K11 ["Comment"]
       19 GETTABLEKS                       R3 R3 K12 ["Types"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K13 ["Adapters"]
       26 GETTABLEKS                       R4 R4 K14 ["Persistence"]
       28 GETTABLEKS                       R4 R4 K15 ["CommonTypes"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K9 [require]
       33 GETTABLEKS                       R5 R1 K13 ["Adapters"]
       35 GETTABLEKS                       R5 R5 K16 ["Playtest"]
       37 GETTABLEKS                       R5 R5 K17 ["InstanceReference"]
       39 CALL                             R4 1 1
       40 GETIMPORT                        R5 K9 [require]
       42 GETTABLEKS                       R6 R1 K13 ["Adapters"]
       44 GETTABLEKS                       R6 R6 K14 ["Persistence"]
       46 GETTABLEKS                       R6 R6 K18 ["Serialization"]
       48 CALL                             R5 1 1
       49 DUPCLOSURE                       R6 K19 [PROTO_0]
       50 CAPTURE                          VAL R5
       51 DUPCLOSURE                       R7 K20 [PROTO_1]
       52 CAPTURE                          VAL R0
       53 CAPTURE                          VAL R5
       54 DUPCLOSURE                       R8 K21 [PROTO_2]
       55 CAPTURE                          VAL R5
       56 DUPCLOSURE                       R9 K22 [PROTO_3]
       57 DUPCLOSURE                       R10 K23 [PROTO_4]
       58 CAPTURE                          VAL R4
       59 DUPCLOSURE                       R11 K24 [PROTO_5]
       60 DUPTABLE                         R12 K34 [{["kind"] = "comment", ["childName"] = "Comment", ["capture"], ["write"], ["read"], ["describe"], ["toPlaytestWire"], ["fromPlaytestWire"]}]
       61 SETTABLEKS                       R6 R12 K28 ["capture"]
       63 SETTABLEKS                       R7 R12 K29 ["write"]
       65 SETTABLEKS                       R8 R12 K30 ["read"]
       67 SETTABLEKS                       R9 R12 K31 ["describe"]
       69 SETTABLEKS                       R10 R12 K32 ["toPlaytestWire"]
       71 SETTABLEKS                       R11 R12 K33 ["fromPlaytestWire"]
       73 RETURN                           R12 1
