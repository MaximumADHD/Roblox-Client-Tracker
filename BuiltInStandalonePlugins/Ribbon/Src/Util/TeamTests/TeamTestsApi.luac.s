PROTO_0:
        0 JUMPIFNOTEQKS                    R0 K0 [""] ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 MOVE                             R1 R0
        5 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_2:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["Connect"]
        3 CALL                             R2 2 1
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R2
        6 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["PlaceSessionBridge"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R1 0
        6 LOADK                            R3 K2 ["TeamTestSessionBridge"]
        7 NAMECALL                         R1 R1 K1 ["GetPluginComponent"]
        9 CALL                             R1 2 1
       10 GETUPVAL                         R2 0
       11 LOADK                            R4 K3 ["Settings"]
       12 NAMECALL                         R2 R2 K1 ["GetPluginComponent"]
       14 CALL                             R2 2 -1
       15 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["GetFocusedSessionIdAsync"]
        3 CALL                             R1 1 1
        4 JUMPIFNOTEQKS                    R1 K1 [""] ; [+3]
        6 LOADNIL                          R0
        7 RETURN                           R0 1
        8 MOVE                             R0 R1
        9 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKS                    R0 K0 [""] ; [+3]
        3 LOADNIL                          R2
        4 JUMP                             ; [+1]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FocusedPlaceSessionChanged"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R0
        5 MOVE                             R6 R3
        6 NAMECALL                         R4 R2 K1 ["Connect"]
        8 CALL                             R4 2 1
        9 NEWCLOSURE                       R1 P1
       10 CAPTURE                          VAL R4
       11 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["PlaceSessionEnded"]
        3 MOVE                             R5 R0
        4 NAMECALL                         R3 R2 K1 ["Connect"]
        6 CALL                             R3 2 1
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          VAL R3
        9 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["BindAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["Values"]
        2 GETTABLEKS                       R2 R0 K1 ["Value"]
        4 JUMPIFNOT                        R1 ; [+18]
        5 FASTCALL1                        TYPEOF R2 ; [+3]
        6 MOVE                             R4 R2
        7 GETIMPORT                        R3 K3 [typeof]
        9 CALL                             R3 1 1
       10 JUMPIFNOTEQKS                    R3 K4 ["number"] ; [+12]
       12 ADDK                             R4 R2 K5 [1]
       13 GETTABLE                         R3 R1 R4
       14 JUMPIFNOT                        R3 ; [+8]
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R6 R3 K6 ["Id"]
       18 JUMPIFEQKS                       R6 K7 ["TeamTest"] ; [+2]
       20 LOADB                            R5 0 +1
       21 LOADB                            R5 1
       22 CALL                             R4 1 0
       23 RETURN                           R0 0

PROTO_10:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K1 [pcall]
        6 CALL                             R0 1 2
        7 JUMPIFNOT                        R0 ; [+1]
        8 JUMPIF                           R1 ; [+9]
        9 GETIMPORT                        R2 K3 [warn]
       11 LOADK                            R3 K4 ["Couldn't bind TestMode setting: %*"]
       12 MOVE                             R5 R1
       13 NAMECALL                         R3 R3 K5 ["format"]
       15 CALL                             R3 2 1
       16 CALL                             R2 1 0
       17 RETURN                           R0 0
       18 GETUPVAL                         R2 2
       19 JUMPIFNOT                        R2 ; [+1]
       20 RETURN                           R0 0
       21 NEWCLOSURE                       R4 P1
       22 CAPTURE                          UPVAL U4
       23 NAMECALL                         R2 R1 K6 ["Connect"]
       25 CALL                             R2 2 1
       26 SETUPVAL                         R2 3
       27 RETURN                           R0 0

PROTO_11:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Disconnect"]
        7 CALL                             R0 1 0
        8 LOADNIL                          R0
        9 SETUPVAL                         R0 1
       10 RETURN                           R0 0

PROTO_12:
        0 LOADB                            R1 0
        1 LOADNIL                          R2
        2 GETIMPORT                        R3 K2 [task.spawn]
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          REF R1
        8 CAPTURE                          REF R2
        9 CAPTURE                          VAL R0
       10 CALL                             R3 1 0
       11 NEWCLOSURE                       R3 P1
       12 CAPTURE                          REF R1
       13 CAPTURE                          REF R2
       14 CLOSEUPVALS                      R1
       15 RETURN                           R3 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["listSessionsAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["joinSessionAsync"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_16:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 4
        6 JUMPIFNOT                        R1 ; [+3]
        7 JUMPIFNOT                        R2 ; [+2]
        8 JUMPIFNOT                        R3 ; [+1]
        9 JUMPIF                           R4 ; [+2]
       10 LOADNIL                          R5
       11 RETURN                           R5 1
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K2 ["TeamTestSessionsClient"]
       15 GETTABLEKS                       R5 R5 K3 ["new"]
       17 MOVE                             R6 R3
       18 CALL                             R5 1 1
       19 DUPTABLE                         R6 K12 [{"getFocusedPlaceSessionIdAsync", "onFocusedPlaceSessionChanged", "onPlaceSessionEnded", "onTestModeChanged", "listSessionsAsync", "joinSessionAsync", "destroy", "telemetry"}]
       20 NEWCLOSURE                       R7 P1
       21 CAPTURE                          VAL R2
       22 SETTABLEKS                       R7 R6 K4 ["getFocusedPlaceSessionIdAsync"]
       24 NEWCLOSURE                       R7 P2
       25 CAPTURE                          VAL R2
       26 SETTABLEKS                       R7 R6 K5 ["onFocusedPlaceSessionChanged"]
       28 NEWCLOSURE                       R7 P3
       29 CAPTURE                          VAL R2
       30 SETTABLEKS                       R7 R6 K6 ["onPlaceSessionEnded"]
       32 NEWCLOSURE                       R7 P4
       33 CAPTURE                          VAL R4
       34 CAPTURE                          UPVAL U1
       35 SETTABLEKS                       R7 R6 K7 ["onTestModeChanged"]
       37 NEWCLOSURE                       R7 P5
       38 CAPTURE                          VAL R5
       39 SETTABLEKS                       R7 R6 K8 ["listSessionsAsync"]
       41 NEWCLOSURE                       R7 P6
       42 CAPTURE                          VAL R5
       43 SETTABLEKS                       R7 R6 K9 ["joinSessionAsync"]
       45 NEWCLOSURE                       R7 P7
       46 CAPTURE                          VAL R5
       47 SETTABLEKS                       R7 R6 K10 ["destroy"]
       49 GETUPVAL                         R8 2
       50 CALL                             R8 0 1
       51 JUMPIFNOT                        R8 ; [+9]
       52 GETUPVAL                         R7 3
       53 GETIMPORT                        R8 K14 [game]
       55 LOADK                            R10 K15 ["TelemetryService"]
       56 NAMECALL                         R8 R8 K16 ["GetService"]
       58 CALL                             R8 2 1
       59 CALL                             R7 1 1
       60 JUMP                             ; [+1]
       61 LOADNIL                          R7
       62 SETTABLEKS                       R7 R6 K11 ["telemetry"]
       64 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["StudioFoundation"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Util"]
       16 GETTABLEKS                       R2 R2 K9 ["StudioUri"]
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R0 K6 ["Packages"]
       22 GETTABLEKS                       R4 R4 K10 ["TeamTestSessions"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K11 ["Src"]
       29 GETTABLEKS                       R5 R5 K12 ["Types"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K11 ["Src"]
       36 GETTABLEKS                       R6 R6 K8 ["Util"]
       38 GETTABLEKS                       R6 R6 K13 ["TeamTests"]
       40 GETTABLEKS                       R6 R6 K14 ["createTeamTestsTelemetry"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K5 [require]
       45 GETTABLEKS                       R7 R0 K11 ["Src"]
       47 GETTABLEKS                       R7 R7 K15 ["SharedFlags"]
       49 GETTABLEKS                       R7 R7 K16 ["getFeatureStudioTeamTestSessionTelemetry"]
       51 CALL                             R6 1 1
       52 GETTABLEKS                       R7 R2 K17 ["fromSetting"]
       54 LOADK                            R8 K18 ["RunTools"]
       55 LOADK                            R9 K19 ["TestMode"]
       56 CALL                             R7 2 1
       57 DUPCLOSURE                       R8 K20 [PROTO_0]
       58 DUPCLOSURE                       R9 K21 [PROTO_2]
       59 DUPCLOSURE                       R10 K22 [PROTO_16]
       60 CAPTURE                          VAL R3
       61 CAPTURE                          VAL R7
       62 CAPTURE                          VAL R6
       63 CAPTURE                          VAL R5
       64 DUPTABLE                         R11 K24 [{"create"}]
       65 SETTABLEKS                       R10 R11 K23 ["create"]
       67 RETURN                           R11 1
