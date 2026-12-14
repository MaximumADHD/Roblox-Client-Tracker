PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fromWire"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 CALL                             R0 3 2
        7 JUMPIFNOTEQKNIL                  R0 ; [+2]
        9 RETURN                           R1 1
       10 GETUPVAL                         R2 4
       11 GETTABLEKS                       R2 R2 K1 ["write"]
       13 MOVE                             R3 R0
       14 GETUPVAL                         R4 2
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_1:
        0 NEWCLOSURE                       R4 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          VAL R2
        5 CAPTURE                          UPVAL U1
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R3 K1 [pcall]
        9 CALL                             R3 1 2
       10 JUMPIF                           R3 ; [+14]
       11 GETIMPORT                        R5 K3 [warn]
       13 LOADK                            R6 K4 ["Could not save a playtest annotation note: %*"]
       14 FASTCALL1                        TOSTRING R4 ; [+3]
       15 MOVE                             R9 R4
       16 GETIMPORT                        R8 K6 [tostring]
       18 CALL                             R8 1 1
       19 NAMECALL                         R6 R6 K7 ["format"]
       21 CALL                             R6 2 1
       22 CALL                             R5 1 0
       23 LOADK                            R5 K8 ["The note couldn't be read."]
       24 RETURN                           R5 1
       25 RETURN                           R4 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["decodeRequest"]
        3 MOVE                             R3 R1
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKNIL                  R2 ; [+2]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R4 R2 K1 ["note"]
       10 GETUPVAL                         R5 1
       11 GETUPVAL                         R6 2
       12 NEWCLOSURE                       R8 P0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          VAL R4
       15 CAPTURE                          VAL R5
       16 CAPTURE                          VAL R6
       17 CAPTURE                          UPVAL U4
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R7 K3 [pcall]
       21 CALL                             R7 1 2
       22 JUMPIF                           R7 ; [+14]
       23 GETIMPORT                        R9 K5 [warn]
       25 LOADK                            R10 K6 ["Could not save a playtest annotation note: %*"]
       26 FASTCALL1                        TOSTRING R8 ; [+3]
       27 MOVE                             R13 R8
       28 GETIMPORT                        R12 K8 [tostring]
       30 CALL                             R12 1 1
       31 NAMECALL                         R10 R10 K9 ["format"]
       33 CALL                             R10 2 1
       34 CALL                             R9 1 0
       35 LOADK                            R3 K10 ["The note couldn't be read."]
       36 JUMP                             ; [+1]
       37 MOVE                             R3 R8
       38 GETUPVAL                         R4 0
       39 GETTABLEKS                       R4 R4 K11 ["trySend"]
       41 MOVE                             R5 R0
       42 DUPTABLE                         R6 K16 [{["kind"] = "saveNoteReply", ["requestId"], ["failure"]}]
       43 GETTABLEKS                       R7 R2 K14 ["requestId"]
       45 SETTABLEKS                       R7 R6 K14 ["requestId"]
       47 SETTABLEKS                       R3 R6 K15 ["failure"]
       49 CALL                             R4 2 0
       50 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+2]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R2 R1 K0 ["requestListener"]
        7 NAMECALL                         R2 R2 K1 ["Disconnect"]
        9 CALL                             R2 1 0
       10 GETTABLEKS                       R2 R1 K2 ["closeListener"]
       12 NAMECALL                         R2 R2 K1 ["Disconnect"]
       14 CALL                             R2 1 0
       15 GETUPVAL                         R2 0
       16 LOADNIL                          R3
       17 SETTABLE                         R3 R2 R0
       18 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Connected"]
        3 JUMPIF                           R0 ; [+19]
        4 GETUPVAL                         R0 0
        5 GETUPVAL                         R2 1
        6 GETTABLE                         R1 R2 R0
        7 JUMPIFNOTEQKNIL                  R1 ; [+2]
        9 RETURN                           R0 0
       10 GETTABLEKS                       R2 R1 K1 ["requestListener"]
       12 NAMECALL                         R2 R2 K2 ["Disconnect"]
       14 CALL                             R2 1 0
       15 GETTABLEKS                       R2 R1 K3 ["closeListener"]
       17 NAMECALL                         R2 R2 K2 ["Disconnect"]
       19 CALL                             R2 1 0
       20 GETUPVAL                         R2 1
       21 LOADNIL                          R3
       22 SETTABLE                         R3 R2 R0
       23 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["Type"]
        2 GETIMPORT                        R3 K4 [Enum.PluginConnectionTargetType.Test]
        4 JUMPIFEQ                         R2 R3 ; [+2]
        6 LOADB                            R1 0 +1
        7 LOADB                            R1 1
        8 JUMPIFNOT                        R1 ; [+6]
        9 GETTABLEKS                       R2 R0 K5 ["Connected"]
       11 JUMPIFNOT                        R2 ; [+3]
       12 GETUPVAL                         R3 0
       13 GETTABLE                         R2 R3 R0
       14 JUMPIFNOT                        R2 ; [+1]
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 0
       17 DUPTABLE                         R3 K8 [{"requestListener", "closeListener"}]
       18 NEWCLOSURE                       R6 P0
       19 CAPTURE                          UPVAL U1
       20 CAPTURE                          VAL R0
       21 NAMECALL                         R4 R0 K9 ["BindToMessage"]
       23 CALL                             R4 2 1
       24 SETTABLEKS                       R4 R3 K6 ["requestListener"]
       26 LOADK                            R6 K5 ["Connected"]
       27 NAMECALL                         R4 R0 K10 ["GetPropertyChangedSignal"]
       29 CALL                             R4 2 1
       30 NEWCLOSURE                       R6 P1
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U0
       33 NAMECALL                         R4 R4 K11 ["Connect"]
       35 CALL                             R4 2 1
       36 SETTABLEKS                       R4 R3 K7 ["closeListener"]
       38 SETTABLE                         R3 R2 R0
       39 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 LOADNIL                          R2
        7 FORGPREP                         R0
        8 GETUPVAL                         R6 1
        9 GETTABLE                         R5 R6 R3
       10 JUMPIFNOTEQKNIL                  R5 ; [+2]
       12 JUMP                             ; [+13]
       13 GETTABLEKS                       R6 R5 K1 ["requestListener"]
       15 NAMECALL                         R6 R6 K0 ["Disconnect"]
       17 CALL                             R6 1 0
       18 GETTABLEKS                       R6 R5 K2 ["closeListener"]
       20 NAMECALL                         R6 R6 K0 ["Disconnect"]
       22 CALL                             R6 1 0
       23 GETUPVAL                         R6 1
       24 LOADNIL                          R7
       25 SETTABLE                         R7 R6 R3
       26 FORGLOOP                         R0 1 ; [-19]
       28 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R3 0 0
        2 NEWCLOSURE                       R4 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          VAL R2
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 NEWCLOSURE                       R5 P1
        9 CAPTURE                          VAL R3
       10 NEWCLOSURE                       R6 P2
       11 CAPTURE                          VAL R3
       12 CAPTURE                          VAL R4
       13 GETTABLEKS                       R7 R0 K0 ["Connected"]
       15 MOVE                             R9 R6
       16 NAMECALL                         R7 R7 K1 ["Connect"]
       18 CALL                             R7 2 1
       19 GETIMPORT                        R10 K5 [Enum.PluginConnectionTargetType.Test]
       21 NAMECALL                         R8 R0 K6 ["GetPluginConnectionsOfType"]
       23 CALL                             R8 2 3
       24 FORGPREP                         R8
       25 MOVE                             R13 R6
       26 MOVE                             R14 R12
       27 CALL                             R13 1 0
       28 FORGLOOP                         R8 2 ; [-4]
       30 NEWCLOSURE                       R8 P3
       31 CAPTURE                          VAL R7
       32 CAPTURE                          VAL R3
       33 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Adapters"]
       11 GETTABLEKS                       R2 R2 K7 ["Persistence"]
       13 GETTABLEKS                       R2 R2 K8 ["NoteStore"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Adapters"]
       20 GETTABLEKS                       R3 R3 K9 ["Playtest"]
       22 GETTABLEKS                       R3 R3 K10 ["InstanceReference"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Adapters"]
       29 GETTABLEKS                       R4 R4 K9 ["Playtest"]
       31 GETTABLEKS                       R4 R4 K11 ["NoteMessages"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Adapters"]
       38 GETTABLEKS                       R5 R5 K9 ["Playtest"]
       40 GETTABLEKS                       R5 R5 K12 ["NoteTransport"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K6 ["Adapters"]
       47 GETTABLEKS                       R6 R6 K9 ["Playtest"]
       49 GETTABLEKS                       R6 R6 K13 ["Types"]
       51 CALL                             R5 1 1
       52 DUPCLOSURE                       R6 K14 [PROTO_1]
       53 CAPTURE                          VAL R4
       54 CAPTURE                          VAL R1
       55 DUPCLOSURE                       R7 K15 [PROTO_8]
       56 CAPTURE                          VAL R3
       57 CAPTURE                          VAL R4
       58 CAPTURE                          VAL R1
       59 DUPTABLE                         R8 K17 [{"start"}]
       60 SETTABLEKS                       R7 R8 K16 ["start"]
       62 RETURN                           R8 1
