PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantBuildParityFreshChat"]
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 1
        6 JUMPIFNOT                        R0 ; [+3]
        7 GETUPVAL                         R1 2
        8 CALL                             R1 0 1
        9 NOT                              R0 R1
       10 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isEnabled"]
        3 CALL                             R1 0 1
        4 JUMPIF                           R1 ; [+1]
        5 RETURN                           R0 0
        6 GETTABLEKS                       R2 R0 K1 ["getUserSettingsAsync"]
        8 LOADK                            R3 K2 ["AssistantBuildParityChatStartedAt"]
        9 FASTPCALL                        pcall 2 ; [+2]
       10 GETIMPORT                        R1 K4 [pcall]
       12 CALL                             R1 2 2
       13 JUMPIFNOT                        R1 ; [+9]
       14 FASTCALL1                        TYPEOF R2 ; [+3]
       15 MOVE                             R4 R2
       16 GETIMPORT                        R3 K6 [typeof]
       18 CALL                             R3 1 1
       19 JUMPIFNOTEQKS                    R3 K7 ["number"] ; [+3]
       21 SETUPVAL                         R2 1
       22 RETURN                           R0 0
       23 GETIMPORT                        R3 K10 [DateTime.now]
       25 CALL                             R3 0 1
       26 GETTABLEKS                       R3 R3 K11 ["UnixTimestampMillis"]
       28 SETUPVAL                         R3 1
       29 GETTABLEKS                       R5 R0 K12 ["setUserSettingsAsync"]
       31 LOADK                            R6 K2 ["AssistantBuildParityChatStartedAt"]
       32 MOVE                             R7 R3
       33 FASTPCALL                        pcall 3 ; [+2]
       34 GETIMPORT                        R4 K4 [pcall]
       36 CALL                             R4 3 0
       37 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isEnabled"]
        3 CALL                             R0 0 1
        4 JUMPIF                           R0 ; [+2]
        5 LOADNIL                          R0
        6 RETURN                           R0 1
        7 GETUPVAL                         R0 1
        8 RETURN                           R0 1

PROTO_3:
        0 LOADNIL                          R0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Flags"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["FlagUtils"]
       16 GETTABLEKS                       R3 R3 K8 ["getIsAssistantBuildParityUX"]
       18 CALL                             R2 1 1
       19 GETTABLEKS                       R2 R2 K9 ["get"]
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K7 ["FlagUtils"]
       25 GETTABLEKS                       R4 R4 K10 ["getIsAssistantUseRemoteService"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R3 R3 K9 ["get"]
       30 LOADNIL                          R4
       31 NEWTABLE                         R5 4 0
       33 DUPCLOSURE                       R6 K11 [PROTO_0]
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R3
       37 SETTABLEKS                       R6 R5 K12 ["isEnabled"]
       39 NEWCLOSURE                       R6 P1
       40 CAPTURE                          VAL R5
       41 CAPTURE                          REF R4
       42 SETTABLEKS                       R6 R5 K13 ["initializeAsync"]
       44 NEWCLOSURE                       R6 P2
       45 CAPTURE                          VAL R5
       46 CAPTURE                          REF R4
       47 SETTABLEKS                       R6 R5 K14 ["getRestoreCutoff"]
       49 NEWCLOSURE                       R6 P3
       50 CAPTURE                          REF R4
       51 SETTABLEKS                       R6 R5 K15 ["reset"]
       53 CLOSEUPVALS                      R4
       54 RETURN                           R5 1
