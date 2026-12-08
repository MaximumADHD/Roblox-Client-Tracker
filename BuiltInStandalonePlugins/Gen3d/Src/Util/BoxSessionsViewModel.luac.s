PROTO_0:
        0 GETUPVAL                         R4 0
        1 MOVE                             R5 R1
        2 NAMECALL                         R2 R0 K0 ["SetItem"]
        4 CALL                             R2 3 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R4 0
        1 NAMECALL                         R2 R0 K0 ["GetItem"]
        3 CALL                             R2 2 1
        4 JUMPIFEQKNIL                     R2 ; [+4]
        6 MOVE                             R3 R1
        7 MOVE                             R4 R2
        8 CALL                             R3 1 0
        9 GETUPVAL                         R5 0
       10 MOVE                             R6 R1
       11 NAMECALL                         R3 R0 K1 ["OnSetItem"]
       13 CALL                             R3 3 1
       14 NEWCLOSURE                       R4 P0
       15 CAPTURE                          VAL R3
       16 RETURN                           R4 1

PROTO_3:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 NEWCLOSURE                       R2 P1
        3 CAPTURE                          VAL R0
        4 RETURN                           R1 2

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R6 0
        1 MOVE                             R7 R1
        2 CONCAT                           R5 R6 R7
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R0 K0 ["OnInvoke"]
        6 CALL                             R3 3 1
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          VAL R3
        9 RETURN                           R4 1

PROTO_6:
        0 PREPVARARGS                      2
        1 GETUPVAL                         R5 0
        2 MOVE                             R6 R1
        3 CONCAT                           R4 R5 R6
        4 GETVARARGS                       R5 -1
        5 NAMECALL                         R2 R0 K0 ["Invoke"]
        7 CALL                             R2 -1 0
        8 RETURN                           R0 0

PROTO_7:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 NEWCLOSURE                       R2 P1
        3 CAPTURE                          VAL R0
        4 RETURN                           R1 2

PROTO_8:
        0 LOADK                            R3 K0 ["Gen3d%*BoxSessions"]
        1 MOVE                             R5 R0
        2 NAMECALL                         R3 R3 K1 ["format"]
        4 CALL                             R3 2 1
        5 NEWCLOSURE                       R4 P0
        6 CAPTURE                          VAL R3
        7 NEWCLOSURE                       R5 P1
        8 CAPTURE                          VAL R3
        9 MOVE                             R1 R4
       10 MOVE                             R2 R5
       11 LOADK                            R5 K2 ["Gen3d%*Boxes"]
       12 MOVE                             R7 R0
       13 NAMECALL                         R5 R5 K1 ["format"]
       15 CALL                             R5 2 1
       16 NEWCLOSURE                       R6 P0
       17 CAPTURE                          VAL R5
       18 NEWCLOSURE                       R7 P1
       19 CAPTURE                          VAL R5
       20 MOVE                             R3 R6
       21 MOVE                             R4 R7
       22 LOADK                            R7 K3 ["Gen3d%*BoxSessionsIntent:"]
       23 MOVE                             R9 R0
       24 NAMECALL                         R7 R7 K1 ["format"]
       26 CALL                             R7 2 1
       27 NEWCLOSURE                       R8 P2
       28 CAPTURE                          VAL R7
       29 NEWCLOSURE                       R9 P3
       30 CAPTURE                          VAL R7
       31 MOVE                             R5 R8
       32 MOVE                             R6 R9
       33 LOADK                            R9 K4 ["Gen3d%*BoxSessionsCommand:"]
       34 MOVE                             R11 R0
       35 NAMECALL                         R9 R9 K1 ["format"]
       37 CALL                             R9 2 1
       38 NEWCLOSURE                       R10 P2
       39 CAPTURE                          VAL R9
       40 NEWCLOSURE                       R11 P3
       41 CAPTURE                          VAL R9
       42 MOVE                             R7 R10
       43 MOVE                             R8 R11
       44 DUPTABLE                         R9 K7 [{"Model", "Edit"}]
       45 DUPTABLE                         R10 K12 [{"publish", "subscribeBoxes", "onIntent", "sendCommand"}]
       46 SETTABLEKS                       R1 R10 K8 ["publish"]
       48 SETTABLEKS                       R4 R10 K9 ["subscribeBoxes"]
       50 SETTABLEKS                       R5 R10 K10 ["onIntent"]
       52 SETTABLEKS                       R8 R10 K11 ["sendCommand"]
       54 SETTABLEKS                       R10 R9 K5 ["Model"]
       56 DUPTABLE                         R10 K17 [{"publishBoxes", "subscribe", "onCommand", "sendIntent"}]
       57 SETTABLEKS                       R3 R10 K13 ["publishBoxes"]
       59 SETTABLEKS                       R2 R10 K14 ["subscribe"]
       61 SETTABLEKS                       R7 R10 K15 ["onCommand"]
       63 SETTABLEKS                       R6 R10 K16 ["sendIntent"]
       65 SETTABLEKS                       R10 R9 K6 ["Edit"]
       67 RETURN                           R9 1

PROTO_9:
        0 JUMPIFNOTEQKNIL                  R1 ; [+3]
        2 LOADNIL                          R2
        3 RETURN                           R2 1
        4 GETTABLEKS                       R2 R0 K0 ["sessions"]
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 FORGPREP                         R2
        9 GETTABLEKS                       R7 R6 K1 ["id"]
       11 JUMPIFNOTEQ                      R7 R1 ; [+2]
       13 RETURN                           R6 1
       14 FORGLOOP                         R2 2 ; [-6]
       16 LOADNIL                          R2
       17 RETURN                           R2 1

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
       18 GETTABLEKS                       R3 R3 K8 ["LoadingSkeleton3D"]
       20 CALL                             R2 1 1
       21 DUPTABLE                         R3 K15 [{["Focus"] = "focus", ["Close"] = "close", ["Action"] = "action"}]
       22 DUPTABLE                         R4 K20 [{["Spawn"] = "spawn", ["Remove"] = "remove"}]
       23 DUPTABLE                         R5 K25 [{["Revert"] = "revert", ["Accept"] = "accept"}]
       24 GETIMPORT                        R6 K28 [table.freeze]
       26 NEWTABLE                         R7 0 2
       28 GETIMPORT                        R8 K28 [table.freeze]
       30 DUPTABLE                         R9 K33 [{["id"], ["icon"], ["tooltip"] = "Undo"}]
       31 GETTABLEKS                       R10 R5 K21 ["Revert"]
       33 SETTABLEKS                       R10 R9 K29 ["id"]
       35 GETTABLEKS                       R10 R1 K34 ["Enums"]
       37 GETTABLEKS                       R10 R10 K35 ["IconName"]
       39 GETTABLEKS                       R10 R10 K36 ["ArrowCurlToLeft"]
       41 SETTABLEKS                       R10 R9 K30 ["icon"]
       43 CALL                             R8 1 1
       44 GETIMPORT                        R9 K28 [table.freeze]
       46 DUPTABLE                         R10 K38 [{["id"], ["icon"], ["tooltip"] = "Keep"}]
       47 GETTABLEKS                       R11 R5 K23 ["Accept"]
       49 SETTABLEKS                       R11 R10 K29 ["id"]
       51 GETTABLEKS                       R11 R1 K34 ["Enums"]
       53 GETTABLEKS                       R11 R11 K35 ["IconName"]
       55 GETTABLEKS                       R11 R11 K39 ["Check"]
       57 SETTABLEKS                       R11 R10 K30 ["icon"]
       59 CALL                             R9 1 -1
       60 SETLIST                          R7 R8 -1 [1]
       62 CALL                             R6 1 1
       63 DUPCLOSURE                       R7 K40 [PROTO_3]
       64 DUPCLOSURE                       R8 K41 [PROTO_7]
       65 DUPCLOSURE                       R9 K42 [PROTO_8]
       66 DUPCLOSURE                       R10 K43 [PROTO_9]
       67 DUPTABLE                         R11 K50 [{"create", "findSession", "Intents", "Commands", "ResultActions", "RESULT_BOX_ACTIONS"}]
       68 SETTABLEKS                       R9 R11 K44 ["create"]
       70 SETTABLEKS                       R10 R11 K45 ["findSession"]
       72 SETTABLEKS                       R3 R11 K46 ["Intents"]
       74 SETTABLEKS                       R4 R11 K47 ["Commands"]
       76 SETTABLEKS                       R5 R11 K48 ["ResultActions"]
       78 SETTABLEKS                       R6 R11 K49 ["RESULT_BOX_ACTIONS"]
       80 RETURN                           R11 1
