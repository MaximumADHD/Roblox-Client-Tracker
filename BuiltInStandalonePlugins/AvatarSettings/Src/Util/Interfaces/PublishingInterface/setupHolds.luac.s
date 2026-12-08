PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioPublishService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 RETURN                           R0 1

PROTO_1:
        0 PREPVARARGS                      0
        1 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R0 K1 [game]
        2 GETTABLEKS                       R0 R0 K2 ["GameId"]
        4 RETURN                           R0 1

PROTO_3:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+9]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K0 ["getPublishRequestCount"]
        6 CALL                             R2 0 1
        7 JUMPIFLT                         R0 R2 ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["waitForPublishSettled"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["getPublishRequestCount"]
        6 CALL                             R1 0 -1
        7 CALL                             R0 -1 0
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K2 ["getLatestPublishSuccess"]
       11 CALL                             R0 0 -1
       12 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOTEQKN                    R0 K0 [0] ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["getHasUnpublishedChanges"]
        8 CALL                             R0 0 1
        9 JUMPIF                           R0 ; [+1]
       10 RETURN                           R0 0
       11 GETUPVAL                         R1 2
       12 CALL                             R1 0 1
       13 JUMPIFNOT                        R1 ; [+5]
       14 GETUPVAL                         R0 1
       15 GETTABLEKS                       R0 R0 K2 ["getPublishRequestCount"]
       17 CALL                             R0 0 1
       18 JUMP                             ; [+1]
       19 LOADNIL                          R0
       20 GETIMPORT                        R1 K5 [coroutine.running]
       22 CALL                             R1 0 1
       23 SETUPVAL                         R1 3
       24 GETUPVAL                         R1 4
       25 GETUPVAL                         R3 5
       26 GETTABLEKS                       R3 R3 K6 ["onStudioCloseHold"]
       28 NAMECALL                         R1 R1 K7 ["Invoke"]
       30 CALL                             R1 2 0
       31 GETIMPORT                        R1 K9 [coroutine.yield]
       33 CALL                             R1 0 1
       34 JUMPIFNOTEQKS                    R1 K10 ["cancel"] ; [+3]
       36 LOADB                            R2 1
       37 RETURN                           R2 1
       38 LOADB                            R2 0
       39 JUMPIFEQKNIL                     R0 ; [+9]
       41 GETUPVAL                         R3 1
       42 GETTABLEKS                       R3 R3 K2 ["getPublishRequestCount"]
       44 CALL                             R3 0 1
       45 JUMPIFLT                         R0 R3 ; [+2]
       47 LOADB                            R2 0 +1
       48 LOADB                            R2 1
       49 JUMPIFNOT                        R2 ; [+15]
       50 GETUPVAL                         R3 1
       51 GETTABLEKS                       R3 R3 K11 ["waitForPublishSettled"]
       53 GETUPVAL                         R4 1
       54 GETTABLEKS                       R4 R4 K2 ["getPublishRequestCount"]
       56 CALL                             R4 0 -1
       57 CALL                             R3 -1 0
       58 GETUPVAL                         R2 1
       59 GETTABLEKS                       R2 R2 K12 ["getLatestPublishSuccess"]
       61 CALL                             R2 0 1
       62 JUMPIF                           R2 ; [+2]
       63 LOADB                            R2 1
       64 RETURN                           R2 1
       65 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+13]
        2 GETIMPORT                        R1 K2 [coroutine.status]
        4 GETUPVAL                         R2 0
        5 CALL                             R1 1 1
        6 JUMPIFNOTEQKS                    R1 K3 ["suspended"] ; [+8]
        8 GETIMPORT                        R1 K6 [task.spawn]
       10 GETUPVAL                         R2 0
       11 MOVE                             R3 R0
       12 CALL                             R1 2 0
       13 LOADNIL                          R1
       14 SETUPVAL                         R1 0
       15 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOTEQKN                    R0 K0 [0] ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["getHasUnpublishedChanges"]
        8 CALL                             R0 0 1
        9 JUMPIF                           R0 ; [+1]
       10 RETURN                           R0 0
       11 GETUPVAL                         R1 2
       12 CALL                             R1 0 1
       13 JUMPIFNOT                        R1 ; [+5]
       14 GETUPVAL                         R0 1
       15 GETTABLEKS                       R0 R0 K2 ["getPublishRequestCount"]
       17 CALL                             R0 0 1
       18 JUMP                             ; [+1]
       19 LOADNIL                          R0
       20 GETIMPORT                        R1 K5 [coroutine.running]
       22 CALL                             R1 0 1
       23 SETUPVAL                         R1 3
       24 GETUPVAL                         R1 4
       25 GETUPVAL                         R3 5
       26 GETTABLEKS                       R3 R3 K6 ["onStudioPublishHold"]
       28 NAMECALL                         R1 R1 K7 ["Invoke"]
       30 CALL                             R1 2 0
       31 GETIMPORT                        R1 K9 [coroutine.yield]
       33 CALL                             R1 0 1
       34 JUMPIFNOTEQKS                    R1 K10 ["cancel"] ; [+3]
       36 LOADB                            R2 1
       37 RETURN                           R2 1
       38 JUMPIFNOTEQKS                    R1 K11 ["discard"] ; [+3]
       40 LOADB                            R2 0
       41 RETURN                           R2 1
       42 LOADB                            R2 0
       43 JUMPIFEQKNIL                     R0 ; [+9]
       45 GETUPVAL                         R3 1
       46 GETTABLEKS                       R3 R3 K2 ["getPublishRequestCount"]
       48 CALL                             R3 0 1
       49 JUMPIFLT                         R0 R3 ; [+2]
       51 LOADB                            R2 0 +1
       52 LOADB                            R2 1
       53 JUMPIFNOT                        R2 ; [+14]
       54 GETUPVAL                         R4 1
       55 GETTABLEKS                       R4 R4 K12 ["waitForPublishSettled"]
       57 GETUPVAL                         R5 1
       58 GETTABLEKS                       R5 R5 K2 ["getPublishRequestCount"]
       60 CALL                             R5 0 -1
       61 CALL                             R4 -1 0
       62 GETUPVAL                         R3 1
       63 GETTABLEKS                       R3 R3 K13 ["getLatestPublishSuccess"]
       65 CALL                             R3 0 1
       66 NOT                              R2 R3
       67 RETURN                           R2 1
       68 GETUPVAL                         R2 1
       69 GETTABLEKS                       R2 R2 K13 ["getLatestPublishSuccess"]
       71 CALL                             R2 0 1
       72 JUMPIF                           R2 ; [+2]
       73 LOADB                            R2 1
       74 RETURN                           R2 1
       75 LOADB                            R2 0
       76 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+13]
        2 GETIMPORT                        R1 K2 [coroutine.status]
        4 GETUPVAL                         R2 0
        5 CALL                             R1 1 1
        6 JUMPIFNOTEQKS                    R1 K3 ["suspended"] ; [+8]
        8 GETIMPORT                        R1 K6 [task.spawn]
       10 GETUPVAL                         R2 0
       11 MOVE                             R3 R0
       12 CALL                             R1 2 0
       13 LOADNIL                          R1
       14 SETUPVAL                         R1 0
       15 RETURN                           R0 0

PROTO_9:
        0 JUMPIFNOT                        R1 ; [+6]
        1 GETTABLEKS                       R3 R1 K0 ["publishService"]
        3 JUMPIFNOT                        R3 ; [+3]
        4 GETTABLEKS                       R2 R1 K0 ["publishService"]
        6 JUMP                             ; [+1]
        7 GETUPVAL                         R2 0
        8 JUMPIFNOT                        R1 ; [+6]
        9 GETTABLEKS                       R4 R1 K1 ["getGameId"]
       11 JUMPIFNOT                        R4 ; [+3]
       12 GETTABLEKS                       R3 R1 K1 ["getGameId"]
       14 JUMP                             ; [+1]
       15 GETUPVAL                         R3 1
       16 JUMPIFNOT                        R1 ; [+6]
       17 GETTABLEKS                       R5 R1 K2 ["isGatePublishOnResultEnabled"]
       19 JUMPIFNOT                        R5 ; [+3]
       20 GETTABLEKS                       R4 R1 K2 ["isGatePublishOnResultEnabled"]
       22 JUMP                             ; [+1]
       23 GETUPVAL                         R4 2
       24 DUPCLOSURE                       R5 K3 [PROTO_3]
       25 CAPTURE                          UPVAL U3
       26 DUPCLOSURE                       R6 K4 [PROTO_4]
       27 CAPTURE                          UPVAL U3
       28 LOADNIL                          R7
       29 NEWCLOSURE                       R8 P2
       30 CAPTURE                          VAL R3
       31 CAPTURE                          UPVAL U3
       32 CAPTURE                          VAL R4
       33 CAPTURE                          REF R7
       34 CAPTURE                          VAL R0
       35 CAPTURE                          UPVAL U4
       36 LOADK                            R11 K5 ["PlaceManager"]
       37 NAMECALL                         R9 R0 K6 ["GetPluginComponent"]
       39 CALL                             R9 2 1
       40 LOADN                            R11 0
       41 MOVE                             R12 R8
       42 NAMECALL                         R9 R9 K7 ["RegisterCloseHold"]
       44 CALL                             R9 3 0
       45 GETIMPORT                        R9 K9 [game]
       47 LOADK                            R11 K10 ["StudioPlaceCloserCloseHold"]
       48 NAMECALL                         R9 R9 K11 ["GetEngineFeature"]
       50 CALL                             R9 2 1
       51 JUMPIFNOT                        R9 ; [+9]
       52 LOADK                            R11 K12 ["PlaceCloser"]
       53 NAMECALL                         R9 R0 K6 ["GetPluginComponent"]
       55 CALL                             R9 2 1
       56 LOADN                            R11 0
       57 MOVE                             R12 R8
       58 NAMECALL                         R9 R9 K13 ["RegisterCloseHoldAsync"]
       60 CALL                             R9 3 0
       61 GETUPVAL                         R11 4
       62 GETTABLEKS                       R11 R11 K14 ["releaseStudioCloseHold"]
       64 NEWCLOSURE                       R12 P3
       65 CAPTURE                          REF R7
       66 NAMECALL                         R9 R0 K15 ["OnInvoke"]
       68 CALL                             R9 3 0
       69 LOADNIL                          R9
       70 LOADN                            R12 0
       71 NEWCLOSURE                       R13 P4
       72 CAPTURE                          VAL R3
       73 CAPTURE                          UPVAL U3
       74 CAPTURE                          VAL R4
       75 CAPTURE                          REF R9
       76 CAPTURE                          VAL R0
       77 CAPTURE                          UPVAL U4
       78 NAMECALL                         R10 R2 K16 ["RegisterPublishHold"]
       80 CALL                             R10 3 0
       81 GETUPVAL                         R12 4
       82 GETTABLEKS                       R12 R12 K17 ["releaseStudioPublishHold"]
       84 NEWCLOSURE                       R13 P5
       85 CAPTURE                          REF R9
       86 NAMECALL                         R10 R0 K15 ["OnInvoke"]
       88 CALL                             R10 3 0
       89 CLOSEUPVALS                      R7
       90 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R2 K4 [PROTO_0]
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R1 K6 [pcall]
       11 CALL                             R1 1 2
       12 JUMPIF                           R1 ; [+2]
       13 DUPCLOSURE                       R3 K7 [PROTO_1]
       14 RETURN                           R3 1
       15 GETIMPORT                        R3 K9 [require]
       17 GETTABLEKS                       R4 R0 K10 ["Src"]
       19 GETTABLEKS                       R4 R4 K11 ["Util"]
       21 GETTABLEKS                       R4 R4 K12 ["BridgingFiles"]
       23 GETTABLEKS                       R4 R4 K13 ["AssetDmFiles"]
       25 GETTABLEKS                       R4 R4 K14 ["assetDmDatabaseLoadedManager"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K9 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K15 ["Flags"]
       34 GETTABLEKS                       R5 R5 K16 ["getFFlagAvatarSettingsGatePublishOnResult"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K9 [require]
       39 GETTABLEKS                       R6 R0 K10 ["Src"]
       41 GETTABLEKS                       R6 R6 K11 ["Util"]
       43 GETTABLEKS                       R6 R6 K17 ["InvokeKeys"]
       45 CALL                             R5 1 1
       46 DUPCLOSURE                       R6 K18 [PROTO_2]
       47 DUPCLOSURE                       R7 K19 [PROTO_9]
       48 CAPTURE                          VAL R2
       49 CAPTURE                          VAL R6
       50 CAPTURE                          VAL R4
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R5
       53 RETURN                           R7 1
