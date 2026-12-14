PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["strokes"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 NEWTABLE                         R7 0 0
        9 GETTABLEKS                       R8 R6 K1 ["points"]
       11 LOADNIL                          R9
       12 LOADNIL                          R10
       13 FORGPREP                         R8
       14 DUPTABLE                         R15 K4 [{"x", "y"}]
       15 GETTABLEKS                       R16 R12 K5 ["X"]
       17 SETTABLEKS                       R16 R15 K2 ["x"]
       19 GETTABLEKS                       R16 R12 K6 ["Y"]
       21 SETTABLEKS                       R16 R15 K3 ["y"]
       23 FASTCALL2                        TABLE_INSERT R7 R15 ; [+4]
       25 MOVE                             R14 R7
       26 GETIMPORT                        R13 K9 [table.insert]
       28 CALL                             R13 2 0
       29 FORGLOOP                         R8 2 ; [-16]
       31 DUPTABLE                         R10 K13 [{"id", "points", "color", "width"}]
       32 GETTABLEKS                       R11 R6 K10 ["id"]
       34 SETTABLEKS                       R11 R10 K10 ["id"]
       36 SETTABLEKS                       R7 R10 K1 ["points"]
       38 NEWTABLE                         R11 0 3
       40 GETTABLEKS                       R12 R6 K11 ["color"]
       42 GETTABLEKS                       R12 R12 K14 ["R"]
       44 GETTABLEKS                       R13 R6 K11 ["color"]
       46 GETTABLEKS                       R13 R13 K15 ["G"]
       48 GETTABLEKS                       R14 R6 K11 ["color"]
       50 GETTABLEKS                       R14 R14 K16 ["B"]
       52 SETLIST                          R11 R12 3 [1]
       54 SETTABLEKS                       R11 R10 K11 ["color"]
       56 GETTABLEKS                       R11 R6 K12 ["width"]
       58 SETTABLEKS                       R11 R10 K12 ["width"]
       60 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       62 MOVE                             R9 R1
       63 GETIMPORT                        R8 K9 [table.insert]
       65 CALL                             R8 2 0
       66 FORGLOOP                         R2 2 ; [-60]
       68 DUPTABLE                         R2 K17 [{"strokes"}]
       69 SETTABLEKS                       R1 R2 K0 ["strokes"]
       71 RETURN                           R2 1

PROTO_1:
        0 LOADK                            R4 K0 ["context"]
        1 GETUPVAL                         R5 0
        2 MOVE                             R7 R0
        3 NAMECALL                         R5 R5 K1 ["JSONEncode"]
        5 CALL                             R5 2 -1
        6 NAMECALL                         R2 R1 K2 ["SetAttribute"]
        8 CALL                             R2 -1 0
        9 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["readJsonAttribute"]
        3 MOVE                             R2 R0
        4 LOADK                            R3 K1 ["context"]
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["strokes"]
        2 LENGTH                           R1 R2
        3 LOADK                            R2 K1 ["%* drawing %*"]
        4 MOVE                             R4 R1
        5 JUMPIFNOTEQKN                    R1 K2 [1] ; [+3]
        7 LOADK                            R5 K3 ["stroke"]
        8 JUMP                             ; [+1]
        9 LOADK                            R5 K0 ["strokes"]
       10 NAMECALL                         R2 R2 K4 ["format"]
       12 CALL                             R2 3 1
       13 RETURN                           R2 1

PROTO_4:
        0 RETURN                           R0 1

PROTO_5:
        0 RETURN                           R0 1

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
       17 GETTABLEKS                       R3 R3 K11 ["Draw"]
       19 GETTABLEKS                       R3 R3 K12 ["Types"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K13 ["Adapters"]
       26 GETTABLEKS                       R4 R4 K14 ["Persistence"]
       28 GETTABLEKS                       R4 R4 K15 ["CommonTypes"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K9 [require]
       33 GETTABLEKS                       R5 R1 K13 ["Adapters"]
       35 GETTABLEKS                       R5 R5 K14 ["Persistence"]
       37 GETTABLEKS                       R5 R5 K16 ["Serialization"]
       39 CALL                             R4 1 1
       40 DUPCLOSURE                       R5 K17 [PROTO_0]
       41 DUPCLOSURE                       R6 K18 [PROTO_1]
       42 CAPTURE                          VAL R0
       43 DUPCLOSURE                       R7 K19 [PROTO_2]
       44 CAPTURE                          VAL R4
       45 DUPCLOSURE                       R8 K20 [PROTO_3]
       46 DUPCLOSURE                       R9 K21 [PROTO_4]
       47 DUPCLOSURE                       R10 K22 [PROTO_5]
       48 DUPTABLE                         R11 K33 [{["kind"] = "pen", ["childName"] = "Drawing", ["capture"], ["write"], ["read"], ["describe"], ["toPlaytestWire"], ["fromPlaytestWire"]}]
       49 SETTABLEKS                       R5 R11 K27 ["capture"]
       51 SETTABLEKS                       R6 R11 K28 ["write"]
       53 SETTABLEKS                       R7 R11 K29 ["read"]
       55 SETTABLEKS                       R8 R11 K30 ["describe"]
       57 SETTABLEKS                       R9 R11 K31 ["toPlaytestWire"]
       59 SETTABLEKS                       R10 R11 K32 ["fromPlaytestWire"]
       61 RETURN                           R11 1
