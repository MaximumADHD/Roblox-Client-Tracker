PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["decodeReply"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+5]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R4 R1 K1 ["requestId"]
        9 GETTABLE                         R2 R3 R4
       10 JUMP                             ; [+1]
       11 LOADNIL                          R2
       12 JUMPIFNOT                        R1 ; [+5]
       13 JUMPIFNOT                        R2 ; [+4]
       14 MOVE                             R3 R2
       15 GETTABLEKS                       R4 R1 K2 ["failure"]
       17 CALL                             R3 1 0
       18 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 LOADNIL                          R0
        9 SETUPVAL                         R0 1
       10 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R3 K3 [Enum.PluginConnectionTargetType.Edit]
        3 NAMECALL                         R1 R1 K4 ["GetPluginConnectionsOfType"]
        5 CALL                             R1 2 1
        6 GETTABLEN                        R0 R1 1
        7 JUMPIFEQKNIL                     R0 ; [+4]
        9 GETTABLEKS                       R1 R0 K5 ["Connected"]
       11 JUMPIF                           R1 ; [+2]
       12 LOADNIL                          R1
       13 RETURN                           R1 1
       14 GETUPVAL                         R1 1
       15 JUMPIFEQ                         R0 R1 ; [+17]
       17 GETUPVAL                         R1 2
       18 JUMPIFNOT                        R1 ; [+6]
       19 GETUPVAL                         R1 2
       20 NAMECALL                         R1 R1 K6 ["Disconnect"]
       22 CALL                             R1 1 0
       23 LOADNIL                          R1
       24 SETUPVAL                         R1 2
       25 LOADNIL                          R1
       26 SETUPVAL                         R1 1
       27 SETUPVAL                         R0 1
       28 GETUPVAL                         R3 3
       29 NAMECALL                         R1 R0 K7 ["BindToMessage"]
       31 CALL                             R1 2 1
       32 SETUPVAL                         R1 2
       33 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 GETTABLE                         R2 R3 R4
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R2 0
        7 GETUPVAL                         R3 1
        8 LOADNIL                          R4
        9 SETTABLE                         R4 R2 R3
       10 GETIMPORT                        R2 K2 [task.spawn]
       12 GETUPVAL                         R3 2
       13 MOVE                             R4 R0
       14 MOVE                             R5 R1
       15 CALL                             R2 3 0
       16 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLE                         R1 R2 R3
        3 JUMPIFNOTEQKNIL                  R1 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 0
        7 GETUPVAL                         R2 1
        8 LOADNIL                          R3
        9 SETTABLE                         R3 R1 R2
       10 GETIMPORT                        R1 K2 [task.spawn]
       12 GETUPVAL                         R2 2
       13 LOADB                            R3 1
       14 MOVE                             R4 R0
       15 CALL                             R1 3 0
       16 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R1 K2 [coroutine.running]
        2 CALL                             R1 0 1
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R1
        7 GETUPVAL                         R3 0
        8 NEWCLOSURE                       R4 P1
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R1
       12 SETTABLE                         R4 R3 R0
       13 GETIMPORT                        R3 K5 [task.delay]
       15 GETUPVAL                         R4 1
       16 MOVE                             R5 R2
       17 LOADB                            R6 0
       18 LOADNIL                          R7
       19 CALL                             R3 4 0
       20 GETIMPORT                        R3 K7 [coroutine.yield]
       22 CALL                             R3 0 -1
       23 RETURN                           R3 -1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETIMPORT                        R5 K3 [Enum.PluginConnectionTargetType.Edit]
        3 NAMECALL                         R3 R3 K4 ["GetPluginConnectionsOfType"]
        5 CALL                             R3 2 1
        6 GETTABLEN                        R2 R3 1
        7 JUMPIFEQKNIL                     R2 ; [+4]
        9 GETTABLEKS                       R3 R2 K5 ["Connected"]
       11 JUMPIF                           R3 ; [+2]
       12 LOADNIL                          R1
       13 JUMP                             ; [+20]
       14 GETUPVAL                         R3 1
       15 JUMPIFEQ                         R2 R3 ; [+17]
       17 GETUPVAL                         R3 2
       18 JUMPIFNOT                        R3 ; [+6]
       19 GETUPVAL                         R3 2
       20 NAMECALL                         R3 R3 K6 ["Disconnect"]
       22 CALL                             R3 1 0
       23 LOADNIL                          R3
       24 SETUPVAL                         R3 2
       25 LOADNIL                          R3
       26 SETUPVAL                         R3 1
       27 SETUPVAL                         R2 1
       28 GETUPVAL                         R5 3
       29 NAMECALL                         R3 R2 K7 ["BindToMessage"]
       31 CALL                             R3 2 1
       32 SETUPVAL                         R3 2
       33 MOVE                             R1 R2
       34 JUMPIFNOTEQKNIL                  R1 ; [+4]
       36 LOADK                            R2 K8 ["This playtest isn't connected to Edit, so the note can't be saved."]
       37 LOADB                            R3 0
       38 RETURN                           R2 2
       39 GETUPVAL                         R2 4
       40 LOADB                            R4 0
       41 NAMECALL                         R2 R2 K9 ["GenerateGUID"]
       43 CALL                             R2 2 1
       44 GETUPVAL                         R3 5
       45 GETTABLEKS                       R3 R3 K10 ["trySend"]
       47 MOVE                             R4 R1
       48 DUPTABLE                         R5 K15 [{["kind"] = "saveNote", ["requestId"], ["note"]}]
       49 SETTABLEKS                       R2 R5 K13 ["requestId"]
       51 GETUPVAL                         R6 6
       52 GETTABLEKS                       R6 R6 K16 ["toWire"]
       54 MOVE                             R7 R0
       55 CALL                             R6 1 1
       56 SETTABLEKS                       R6 R5 K14 ["note"]
       58 CALL                             R3 2 1
       59 JUMPIF                           R3 ; [+3]
       60 LOADK                            R4 K8 ["This playtest isn't connected to Edit, so the note can't be saved."]
       61 LOADB                            R5 0
       62 RETURN                           R4 2
       63 GETUPVAL                         R4 7
       64 MOVE                             R5 R2
       65 CALL                             R4 1 2
       66 JUMPIF                           R4 ; [+3]
       67 LOADK                            R6 K17 ["Edit didn't confirm the note was saved. Try saving again."]
       68 LOADB                            R7 1
       69 RETURN                           R6 2
       70 MOVE                             R6 R5
       71 LOADB                            R7 0
       72 RETURN                           R6 2

PROTO_7:
        0 ORK                              R2 R1 K0 [2]
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 NEWTABLE                         R5 0 0
        5 NEWCLOSURE                       R6 P0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          VAL R5
        8 NEWCLOSURE                       R7 P1
        9 CAPTURE                          REF R4
       10 CAPTURE                          REF R3
       11 NEWCLOSURE                       R8 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          REF R3
       14 CAPTURE                          REF R4
       15 CAPTURE                          VAL R6
       16 NEWCLOSURE                       R9 P3
       17 CAPTURE                          VAL R5
       18 CAPTURE                          VAL R2
       19 NEWCLOSURE                       R10 P4
       20 CAPTURE                          VAL R0
       21 CAPTURE                          REF R3
       22 CAPTURE                          REF R4
       23 CAPTURE                          VAL R6
       24 CAPTURE                          UPVAL U1
       25 CAPTURE                          UPVAL U0
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          VAL R9
       28 DUPTABLE                         R11 K3 [{"writeRecordAsync", "destroy"}]
       29 SETTABLEKS                       R10 R11 K1 ["writeRecordAsync"]
       31 SETTABLEKS                       R7 R11 K2 ["destroy"]
       33 CLOSEUPVALS                      R3
       34 RETURN                           R11 1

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
       15 GETTABLEKS                       R3 R1 K10 ["Adapters"]
       17 GETTABLEKS                       R3 R3 K11 ["Playtest"]
       19 GETTABLEKS                       R3 R3 K12 ["NoteMessages"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K10 ["Adapters"]
       26 GETTABLEKS                       R4 R4 K11 ["Playtest"]
       28 GETTABLEKS                       R4 R4 K13 ["NoteTransport"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K9 [require]
       33 GETTABLEKS                       R5 R1 K10 ["Adapters"]
       35 GETTABLEKS                       R5 R5 K14 ["Persistence"]
       37 GETTABLEKS                       R5 R5 K15 ["Types"]
       39 CALL                             R4 1 1
       40 GETIMPORT                        R5 K9 [require]
       42 GETTABLEKS                       R6 R1 K10 ["Adapters"]
       44 GETTABLEKS                       R6 R6 K11 ["Playtest"]
       46 GETTABLEKS                       R6 R6 K15 ["Types"]
       48 CALL                             R5 1 1
       49 DUPCLOSURE                       R6 K16 [PROTO_7]
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R0
       52 CAPTURE                          VAL R3
       53 DUPTABLE                         R7 K18 [{"new"}]
       54 SETTABLEKS                       R6 R7 K17 ["new"]
       56 RETURN                           R7 1
