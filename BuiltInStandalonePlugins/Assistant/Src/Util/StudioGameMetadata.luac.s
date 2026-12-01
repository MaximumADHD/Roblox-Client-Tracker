PROTO_0:
        0 DUPTABLE                         R1 K2 [{"universeId", "placeId"}]
        1 GETTABLEKS                       R2 R0 K3 ["GameId"]
        3 SETTABLEKS                       R2 R1 K0 ["universeId"]
        5 GETTABLEKS                       R2 R0 K4 ["PlaceId"]
        7 SETTABLEKS                       R2 R1 K1 ["placeId"]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K5 ["FFlagAssistantAttachTeamCreateFieldForCAS"]
       12 JUMPIFNOT                        R2 ; [+14]
       13 LOADK                            R4 K6 ["RunService"]
       14 NAMECALL                         R2 R0 K7 ["GetService"]
       16 CALL                             R2 2 1
       17 NAMECALL                         R3 R2 K8 ["IsEdit"]
       19 CALL                             R3 1 1
       20 JUMPIFNOT                        R3 ; [+4]
       21 NAMECALL                         R4 R2 K9 ["IsServer"]
       23 CALL                             R4 1 1
       24 NOT                              R3 R4
       25 SETTABLEKS                       R3 R1 K10 ["teamCreateEnabled"]
       27 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+1]
        2 RETURN                           R0 0
        3 MOVE                             R3 R2
        4 JUMPIF                           R3 ; [+2]
        5 GETIMPORT                        R3 K1 [game]
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K2 ["invoke"]
       10 MOVE                             R5 R0
       11 LOADK                            R6 K3 ["StudioGameMetadata_get"]
       12 CALL                             R4 2 1
       13 NAMECALL                         R5 R0 K4 ["GetIdentity"]
       15 CALL                             R5 1 1
       16 GETUPVAL                         R6 2
       17 GETTABLEKS                       R6 R6 K5 ["Identity"]
       19 GETTABLEKS                       R6 R6 K6 ["Standalone"]
       21 JUMPIFEQ                         R5 R6 ; [+8]
       23 NEWCLOSURE                       R7 P0
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          VAL R3
       26 NAMECALL                         R5 R4 K7 ["Connect"]
       28 CALL                             R5 2 1
       29 SETUPVAL                         R5 3
       30 SETUPVAL                         R4 0
       31 GETTABLEKS                       R5 R1 K8 ["Destroying"]
       33 GETUPVAL                         R7 5
       34 NAMECALL                         R5 R5 K9 ["Once"]
       36 CALL                             R5 2 0
       37 RETURN                           R0 0

PROTO_4:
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

PROTO_5:
        0 GETUPVAL                         R1 0
        1 FASTCALL2K                       ASSERT R1 K0 ; [+4]
        3 LOADK                            R2 K0 ["StudioGameMetadata not initialized. Call StudioGameMetadata.initialize(networking) first."]
        4 GETIMPORT                        R0 K2 [assert]
        6 CALL                             R0 2 0
        7 GETUPVAL                         R0 0
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["Identity"]
       11 GETTABLEKS                       R2 R2 K4 ["Edit"]
       13 NAMECALL                         R0 R0 K5 ["InvokeAsync"]
       15 CALL                             R0 2 -1
       16 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssistantUI"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["DMNetworking"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Flags"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K11 ["Remote"]
       30 NEWTABLE                         R5 4 0
       32 LOADNIL                          R6
       33 LOADNIL                          R7
       34 DUPCLOSURE                       R8 K12 [PROTO_0]
       35 CAPTURE                          VAL R3
       36 NEWCLOSURE                       R9 P1
       37 CAPTURE                          REF R7
       38 NEWCLOSURE                       R10 P2
       39 CAPTURE                          REF R6
       40 CAPTURE                          VAL R4
       41 CAPTURE                          VAL R2
       42 CAPTURE                          REF R7
       43 CAPTURE                          VAL R8
       44 CAPTURE                          VAL R9
       45 SETTABLEKS                       R10 R5 K13 ["initialize"]
       47 NEWCLOSURE                       R10 P3
       48 CAPTURE                          REF R7
       49 CAPTURE                          REF R6
       50 SETTABLEKS                       R10 R5 K14 ["resetForTesting"]
       52 NEWCLOSURE                       R10 P4
       53 CAPTURE                          REF R6
       54 CAPTURE                          VAL R2
       55 SETTABLEKS                       R10 R5 K15 ["getGameMetadata"]
       57 CLOSEUPVALS                      R6
       58 RETURN                           R5 1
