PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["JSONDecode"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["string"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          VAL R0
       12 FASTPCALL                        pcall 1 ; [+2]
       13 GETIMPORT                        R1 K4 [pcall]
       15 CALL                             R1 1 2
       16 JUMPIFNOT                        R1 ; [+7]
       17 FASTCALL1                        TYPEOF R2 ; [+3]
       18 MOVE                             R4 R2
       19 GETIMPORT                        R3 K1 [typeof]
       21 CALL                             R3 1 1
       22 JUMPIFEQKS                       R3 K5 ["table"] ; [+3]
       24 LOADNIL                          R3
       25 RETURN                           R3 1
       26 GETTABLEKS                       R4 R2 K6 ["requestId"]
       28 FASTCALL1                        TYPEOF R4 ; [+2]
       29 GETIMPORT                        R3 K1 [typeof]
       31 CALL                             R3 1 1
       32 JUMPIFEQKS                       R3 K2 ["string"] ; [+3]
       34 LOADNIL                          R3
       35 RETURN                           R3 1
       36 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFEQKNIL                     R1 ; [+5]
        5 GETTABLEKS                       R2 R1 K0 ["kind"]
        7 JUMPIFEQKS                       R2 K1 ["saveNote"] ; [+3]
        9 LOADNIL                          R2
       10 RETURN                           R2 1
       11 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFEQKNIL                     R1 ; [+5]
        5 GETTABLEKS                       R2 R1 K0 ["kind"]
        7 JUMPIFEQKS                       R2 K1 ["saveNoteReply"] ; [+3]
        9 LOADNIL                          R2
       10 RETURN                           R2 1
       11 GETTABLEKS                       R2 R1 K2 ["failure"]
       13 JUMPIFEQKNIL                     R2 ; [+10]
       15 FASTCALL1                        TYPEOF R2 ; [+3]
       16 MOVE                             R4 R2
       17 GETIMPORT                        R3 K4 [typeof]
       19 CALL                             R3 1 1
       20 JUMPIFEQKS                       R3 K5 ["string"] ; [+3]
       22 LOADNIL                          R3
       23 RETURN                           R3 1
       24 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["SendMessage"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R1
        2 NAMECALL                         R2 R2 K0 ["JSONEncode"]
        4 CALL                             R2 2 1
        5 NEWCLOSURE                       R4 P0
        6 CAPTURE                          VAL R0
        7 CAPTURE                          VAL R2
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R3 K2 [pcall]
       11 CALL                             R3 1 -1
       12 RETURN                           R3 -1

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
       19 GETTABLEKS                       R3 R3 K12 ["NoteTransport"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K10 ["Adapters"]
       26 GETTABLEKS                       R4 R4 K11 ["Playtest"]
       28 GETTABLEKS                       R4 R4 K13 ["Types"]
       30 CALL                             R3 1 1
       31 DUPCLOSURE                       R4 K14 [PROTO_1]
       32 CAPTURE                          VAL R0
       33 DUPCLOSURE                       R5 K15 [PROTO_2]
       34 CAPTURE                          VAL R4
       35 DUPCLOSURE                       R6 K16 [PROTO_3]
       36 CAPTURE                          VAL R4
       37 DUPCLOSURE                       R7 K17 [PROTO_5]
       38 CAPTURE                          VAL R0
       39 DUPTABLE                         R8 K21 [{"decodeRequest", "decodeReply", "trySend"}]
       40 SETTABLEKS                       R5 R8 K18 ["decodeRequest"]
       42 SETTABLEKS                       R6 R8 K19 ["decodeReply"]
       44 SETTABLEKS                       R7 R8 K20 ["trySend"]
       46 RETURN                           R8 1
