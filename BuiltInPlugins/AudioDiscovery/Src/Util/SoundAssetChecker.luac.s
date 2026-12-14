PROTO_0:
        0 DUPTABLE                         R2 K25 [{[1], ["_soundAssets"], ["_nonSoundAssetIds"], ["_currentBatch"], ["_pendingAssetIds"], ["_batchesToSend"], ["_batchRequestsInFlight"] = 0, ["_maxAssetsPerRequest"], ["_permissionCheckMaxAssetsPerRequest"], ["_perRequestCooldown"], ["_cooldownAfterHttp429"], ["_maxRecentRequests"], ["_lastSentRequests"], ["_hit429"] = 0, ["_started"] = False, ["_dead"] = False, ["_httpTask"] = , ["_renderSteppedConnection"] = , ["_goodAssets"] = 0, ["_badAssets"] = 0, ["_resolvedAssets"], ["_networking"]}]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K26 ["new"]
        4 CALL                             R3 0 1
        5 SETTABLEKS                       R3 R2 K0 ["soundsFound"]
        7 NEWTABLE                         R3 0 0
        9 SETTABLEKS                       R3 R2 K1 ["_soundAssets"]
       11 NEWTABLE                         R3 0 0
       13 SETTABLEKS                       R3 R2 K2 ["_nonSoundAssetIds"]
       15 NEWTABLE                         R3 0 0
       17 SETTABLEKS                       R3 R2 K3 ["_currentBatch"]
       19 NEWTABLE                         R3 0 0
       21 SETTABLEKS                       R3 R2 K4 ["_pendingAssetIds"]
       23 NEWTABLE                         R3 0 0
       25 SETTABLEKS                       R3 R2 K5 ["_batchesToSend"]
       27 JUMPIFNOT                        R1 ; [+3]
       28 GETTABLEKS                       R3 R1 K27 ["maxAssetsPerRequest"]
       30 JUMPIF                           R3 ; [+1]
       31 GETUPVAL                         R3 1
       32 SETTABLEKS                       R3 R2 K8 ["_maxAssetsPerRequest"]
       34 MOVE                             R3 R1
       35 JUMPIFNOT                        R3 ; [+2]
       36 GETTABLEKS                       R3 R1 K28 ["permissionCheckMaxAssetsPerRequest"]
       38 SETTABLEKS                       R3 R2 K9 ["_permissionCheckMaxAssetsPerRequest"]
       40 JUMPIFNOT                        R1 ; [+3]
       41 GETTABLEKS                       R3 R1 K29 ["perRequestCooldown"]
       43 JUMPIF                           R3 ; [+1]
       44 GETUPVAL                         R3 2
       45 SETTABLEKS                       R3 R2 K10 ["_perRequestCooldown"]
       47 JUMPIFNOT                        R1 ; [+3]
       48 GETTABLEKS                       R3 R1 K30 ["cooldownAfterHttp429"]
       50 JUMPIF                           R3 ; [+1]
       51 GETUPVAL                         R3 3
       52 SETTABLEKS                       R3 R2 K11 ["_cooldownAfterHttp429"]
       54 JUMPIFNOT                        R1 ; [+3]
       55 GETTABLEKS                       R3 R1 K31 ["maxRecentRequests"]
       57 JUMPIF                           R3 ; [+1]
       58 GETUPVAL                         R3 4
       59 SETTABLEKS                       R3 R2 K12 ["_maxRecentRequests"]
       61 NEWTABLE                         R3 0 0
       63 SETTABLEKS                       R3 R2 K13 ["_lastSentRequests"]
       65 NEWTABLE                         R3 0 0
       67 SETTABLEKS                       R3 R2 K23 ["_resolvedAssets"]
       69 SETTABLEKS                       R0 R2 K24 ["_networking"]
       71 GETUPVAL                         R5 5
       72 FASTCALL2                        SETMETATABLE R2 R5 ; [+4]
       74 MOVE                             R4 R2
       75 GETIMPORT                        R3 K33 [setmetatable]
       77 CALL                             R3 2 0
       78 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["_renderStepped"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_dead"]
        3 JUMPIF                           R0 ; [+5]
        4 GETUPVAL                         R0 0
        5 NAMECALL                         R0 R0 K1 ["_stepHttpTask"]
        7 CALL                             R0 1 0
        8 JUMPBACK                         ; [-9]
        9 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["_started"]
        2 JUMPIF                           R1 ; [+3]
        3 GETTABLEKS                       R1 R0 K1 ["_dead"]
        5 JUMPIFNOT                        R1 ; [+1]
        6 RETURN                           R0 0
        7 LOADB                            R1 1
        8 SETTABLEKS                       R1 R0 K0 ["_started"]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K2 ["RenderStepped"]
       13 NEWCLOSURE                       R3 P0
       14 CAPTURE                          VAL R0
       15 NAMECALL                         R1 R1 K3 ["Connect"]
       17 CALL                             R1 2 1
       18 SETTABLEKS                       R1 R0 K4 ["_renderSteppedConnection"]
       20 GETIMPORT                        R1 K7 [coroutine.create]
       22 NEWCLOSURE                       R2 P1
       23 CAPTURE                          VAL R0
       24 CALL                             R1 1 1
       25 SETTABLEKS                       R1 R0 K8 ["_httpTask"]
       27 NAMECALL                         R1 R0 K9 ["_wakeUpHttpTask"]
       29 CALL                             R1 1 0
       30 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R1 1
        1 SETTABLEKS                       R1 R0 K0 ["_dead"]
        3 GETTABLEKS                       R1 R0 K1 ["_renderSteppedConnection"]
        5 JUMPIFNOT                        R1 ; [+8]
        6 GETTABLEKS                       R1 R0 K1 ["_renderSteppedConnection"]
        8 NAMECALL                         R1 R1 K2 ["Disconnect"]
       10 CALL                             R1 1 0
       11 LOADNIL                          R1
       12 SETTABLEKS                       R1 R0 K1 ["_renderSteppedConnection"]
       14 GETTABLEKS                       R1 R0 K3 ["_httpTask"]
       16 JUMPIFNOT                        R1 ; [+8]
       17 GETIMPORT                        R1 K6 [coroutine.close]
       19 GETTABLEKS                       R2 R0 K3 ["_httpTask"]
       21 CALL                             R1 1 0
       22 LOADNIL                          R1
       23 SETTABLEKS                       R1 R0 K3 ["_httpTask"]
       25 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["_dead"]
        2 JUMPIF                           R1 ; [+10]
        3 GETTABLEKS                       R1 R0 K1 ["_httpTask"]
        5 JUMPIFNOT                        R1 ; [+7]
        6 GETIMPORT                        R1 K4 [coroutine.status]
        8 GETTABLEKS                       R2 R0 K1 ["_httpTask"]
       10 CALL                             R1 1 1
       11 JUMPIFEQKS                       R1 K5 ["suspended"] ; [+2]
       13 RETURN                           R0 0
       14 GETIMPORT                        R1 K7 [coroutine.resume]
       16 GETTABLEKS                       R2 R0 K1 ["_httpTask"]
       18 CALL                             R1 1 0
       19 RETURN                           R0 0

PROTO_6:
        0 FASTCALL1                        TYPE R1 ; [+3]
        1 MOVE                             R6 R1
        2 GETIMPORT                        R5 K1 [type]
        4 CALL                             R5 1 1
        5 JUMPIFEQKS                       R5 K2 ["string"] ; [+2]
        7 LOADB                            R4 0 +1
        8 LOADB                            R4 1
        9 FASTCALL1                        ASSERT R4 ; [+2]
       10 GETIMPORT                        R3 K4 [assert]
       12 CALL                             R3 1 0
       13 JUMPIFEQKS                       R1 K5 [""] ; [+3]
       15 JUMPIFNOTEQKS                    R1 K6 ["0"] ; [+2]
       17 RETURN                           R0 0
       18 JUMPIF                           R2 ; [+4]
       19 GETTABLEKS                       R4 R0 K7 ["_soundAssets"]
       21 GETTABLE                         R3 R4 R1
       22 JUMPIF                           R3 ; [+8]
       23 GETTABLEKS                       R4 R0 K8 ["_nonSoundAssetIds"]
       25 GETTABLE                         R3 R4 R1
       26 JUMPIF                           R3 ; [+4]
       27 GETTABLEKS                       R4 R0 K9 ["_pendingAssetIds"]
       29 GETTABLE                         R3 R4 R1
       30 JUMPIFNOT                        R3 ; [+1]
       31 RETURN                           R0 0
       32 GETTABLEKS                       R4 R0 K10 ["_currentBatch"]
       34 FASTCALL2                        TABLE_INSERT R4 R1 ; [+4]
       36 MOVE                             R5 R1
       37 GETIMPORT                        R3 K13 [table.insert]
       39 CALL                             R3 2 0
       40 GETTABLEKS                       R3 R0 K9 ["_pendingAssetIds"]
       42 LOADB                            R4 1
       43 SETTABLE                         R4 R3 R1
       44 GETTABLEKS                       R4 R0 K10 ["_currentBatch"]
       46 LENGTH                           R3 R4
       47 GETTABLEKS                       R4 R0 K14 ["_maxAssetsPerRequest"]
       49 JUMPIFNOTLE                      R4 R3 ; [+4]
       51 NAMECALL                         R3 R0 K15 ["flush"]
       53 CALL                             R3 1 0
       54 RETURN                           R0 0

PROTO_7:
        0 MOVE                             R4 R1
        1 LOADB                            R5 0
        2 NAMECALL                         R2 R0 K0 ["_queueAssetId"]
        4 CALL                             R2 3 0
        5 RETURN                           R0 0

PROTO_8:
        0 MOVE                             R4 R1
        1 LOADB                            R5 1
        2 NAMECALL                         R2 R0 K0 ["_queueAssetId"]
        4 CALL                             R2 3 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["_currentBatch"]
        2 NEWTABLE                         R2 0 0
        4 SETTABLEKS                       R2 R0 K0 ["_currentBatch"]
        6 LENGTH                           R2 R1
        7 LOADN                            R3 0
        8 JUMPIFNOTLT                      R3 R2 ; [+12]
       10 GETTABLEKS                       R3 R0 K1 ["_batchesToSend"]
       12 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       14 MOVE                             R4 R1
       15 GETIMPORT                        R2 K4 [table.insert]
       17 CALL                             R2 2 0
       18 NAMECALL                         R2 R0 K5 ["_wakeUpHttpTask"]
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R3 R0 K0 ["_resolvedAssets"]
        2 GETTABLE                         R2 R3 R1
        3 JUMPIF                           R2 ; [+9]
        4 GETTABLEKS                       R2 R0 K0 ["_resolvedAssets"]
        6 LOADB                            R3 1
        7 SETTABLE                         R3 R2 R1
        8 GETTABLEKS                       R2 R0 K1 ["_badAssets"]
       10 SUBK                             R2 R2 K2 [1]
       11 SETTABLEKS                       R2 R0 K1 ["_badAssets"]
       13 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R3 R0 K0 ["_batchesToSend"]
        2 LENGTH                           R2 R3
        3 LOADN                            R3 0
        4 JUMPIFLT                         R3 R2 ; [+2]
        6 LOADB                            R1 0 +1
        7 LOADB                            R1 1
        8 RETURN                           R1 1

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["_dead"]
        2 JUMPIFNOT                        R1 ; [+1]
        3 RETURN                           R0 0
        4 NAMECALL                         R1 R0 K1 ["_hasBatchesToSend"]
        6 CALL                             R1 1 1
        7 JUMPIF                           R1 ; [+3]
        8 GETIMPORT                        R1 K4 [coroutine.yield]
       10 CALL                             R1 0 0
       11 GETTABLEKS                       R1 R0 K5 ["_hit429"]
       13 LOADN                            R2 0
       14 JUMPIFLT                         R2 R1 ; [+8]
       16 GETTABLEKS                       R2 R0 K6 ["_lastSentRequests"]
       18 LENGTH                           R1 R2
       19 GETTABLEKS                       R2 R0 K7 ["_maxRecentRequests"]
       21 JUMPIFNOTLE                      R2 R1 ; [+4]
       23 GETIMPORT                        R1 K4 [coroutine.yield]
       25 CALL                             R1 0 0
       26 GETIMPORT                        R1 K10 [table.remove]
       28 GETTABLEKS                       R2 R0 K11 ["_batchesToSend"]
       30 LOADN                            R3 1
       31 CALL                             R1 2 1
       32 MOVE                             R4 R1
       33 NAMECALL                         R2 R0 K12 ["_sendBatch"]
       35 CALL                             R2 2 0
       36 GETIMPORT                        R2 K4 [coroutine.yield]
       38 CALL                             R2 0 0
       39 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R2 R0 K0 ["_dead"]
        2 JUMPIFNOT                        R2 ; [+1]
        3 RETURN                           R0 0
        4 LOADN                            R2 1
        5 GETTABLEKS                       R4 R0 K1 ["_lastSentRequests"]
        7 LENGTH                           R3 R4
        8 JUMPIFNOTLE                      R2 R3 ; [+21]
       10 GETTABLEKS                       R3 R0 K1 ["_lastSentRequests"]
       12 GETTABLE                         R4 R3 R2
       13 SUB                              R4 R4 R1
       14 SETTABLE                         R4 R3 R2
       15 GETTABLEKS                       R4 R0 K1 ["_lastSentRequests"]
       17 GETTABLE                         R3 R4 R2
       18 LOADN                            R4 0
       19 JUMPIFNOTLE                      R3 R4 ; [+8]
       21 GETIMPORT                        R3 K4 [table.remove]
       23 GETTABLEKS                       R4 R0 K1 ["_lastSentRequests"]
       25 MOVE                             R5 R2
       26 CALL                             R3 2 0
       27 JUMP                             ; [+1]
       28 ADDK                             R2 R2 K5 [1]
       29 JUMPBACK                         ; [-25]
       30 GETTABLEKS                       R3 R0 K6 ["_hit429"]
       32 SUB                              R3 R3 R1
       33 SETTABLEKS                       R3 R0 K6 ["_hit429"]
       35 GETTABLEKS                       R3 R0 K6 ["_hit429"]
       37 LOADN                            R4 0
       38 JUMPIFNOTLE                      R3 R4 ; [+4]
       40 LOADN                            R3 0
       41 SETTABLEKS                       R3 R0 K6 ["_hit429"]
       43 NAMECALL                         R3 R0 K7 ["_hasBatchesToSend"]
       45 CALL                             R3 1 1
       46 JUMPIFNOT                        R3 ; [+15]
       47 GETTABLEKS                       R3 R0 K6 ["_hit429"]
       49 LOADN                            R4 0
       50 JUMPIFNOTLE                      R3 R4 ; [+11]
       52 GETTABLEKS                       R4 R0 K1 ["_lastSentRequests"]
       54 LENGTH                           R3 R4
       55 GETTABLEKS                       R4 R0 K8 ["_maxRecentRequests"]
       57 JUMPIFNOTLT                      R3 R4 ; [+4]
       59 NAMECALL                         R3 R0 K9 ["_wakeUpHttpTask"]
       61 CALL                             R3 1 0
       62 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["_batchRequestsInFlight"]
        3 SUBK                             R2 R2 K1 [1]
        4 SETTABLEKS                       R2 R1 K0 ["_batchRequestsInFlight"]
        6 RETURN                           R0 1

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R4 R0 K0 ["responseBody"]
        4 NAMECALL                         R1 R1 K1 ["_onBatchResponse"]
        6 CALL                             R1 3 0
        7 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["responseCode"]
        2 JUMPIFNOTEQKN                    R1 K1 [429] ; [+17]
        4 GETUPVAL                         R1 0
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["_cooldownAfterHttp429"]
        8 SETTABLEKS                       R2 R1 K3 ["_hit429"]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K4 ["_batchesToSend"]
       13 GETUPVAL                         R3 1
       14 FASTCALL2                        TABLE_INSERT R2 R3 ; [+3]
       16 GETIMPORT                        R1 K7 [table.insert]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0
       20 GETTABLEKS                       R1 R0 K0 ["responseCode"]
       22 LOADN                            R2 400
       23 JUMPIFNOTLE                      R2 R1 ; [+6]
       25 GETTABLEKS                       R1 R0 K0 ["responseCode"]
       27 LOADN                            R2 500
       28 JUMPIFLT                         R1 R2 ; [+11]
       30 GETUPVAL                         R2 0
       31 GETTABLEKS                       R2 R2 K4 ["_batchesToSend"]
       33 GETUPVAL                         R3 1
       34 FASTCALL2                        TABLE_INSERT R2 R3 ; [+3]
       36 GETIMPORT                        R1 K7 [table.insert]
       38 CALL                             R1 2 0
       39 RETURN                           R0 0
       40 GETUPVAL                         R1 1
       41 LOADNIL                          R2
       42 LOADNIL                          R3
       43 FORGPREP                         R1
       44 GETUPVAL                         R6 0
       45 GETTABLEKS                       R6 R6 K8 ["_pendingAssetIds"]
       47 LOADNIL                          R7
       48 SETTABLE                         R7 R6 R5
       49 FORGLOOP                         R1 2 ; [-6]
       51 GETIMPORT                        R1 K10 [warn]
       53 LOADK                            R2 K11 ["Fetching sound asset details failed: %d %s"]
       54 GETTABLEKS                       R4 R0 K0 ["responseCode"]
       56 GETTABLEKS                       R5 R0 K12 ["responseBody"]
       58 GETTABLEKS                       R5 R5 K13 ["message"]
       60 NAMECALL                         R2 R2 K14 ["format"]
       62 CALL                             R2 3 -1
       63 CALL                             R1 -1 0
       64 RETURN                           R0 0

PROTO_17:
        0 GETIMPORT                        R2 K2 [table.concat]
        2 MOVE                             R3 R1
        3 LOADK                            R4 K3 [","]
        4 CALL                             R2 2 1
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K4 ["composeUrl"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K5 ["APIS_URL"]
       11 LOADK                            R5 K6 ["toolbox-service/v1/items/details"]
       12 DUPTABLE                         R6 K8 [{"assetIds"}]
       13 SETTABLEKS                       R2 R6 K7 ["assetIds"]
       15 CALL                             R3 3 1
       16 GETTABLEKS                       R5 R0 K9 ["_lastSentRequests"]
       18 GETTABLEKS                       R6 R0 K10 ["_perRequestCooldown"]
       20 FASTCALL2                        TABLE_INSERT R5 R6 ; [+3]
       22 GETIMPORT                        R4 K12 [table.insert]
       24 CALL                             R4 2 0
       25 GETTABLEKS                       R4 R0 K13 ["_batchRequestsInFlight"]
       27 ADDK                             R4 R4 K14 [1]
       28 SETTABLEKS                       R4 R0 K13 ["_batchRequestsInFlight"]
       30 NEWCLOSURE                       R4 P0
       31 CAPTURE                          VAL R0
       32 GETTABLEKS                       R5 R0 K15 ["_networking"]
       34 MOVE                             R7 R3
       35 NAMECALL                         R5 R5 K16 ["get"]
       37 CALL                             R5 2 1
       38 MOVE                             R7 R4
       39 MOVE                             R8 R4
       40 NAMECALL                         R5 R5 K17 ["andThen"]
       42 CALL                             R5 3 1
       43 GETTABLEKS                       R6 R0 K15 ["_networking"]
       45 MOVE                             R8 R5
       46 NAMECALL                         R6 R6 K18 ["parseJson"]
       48 CALL                             R6 2 1
       49 NEWCLOSURE                       R9 P1
       50 CAPTURE                          VAL R0
       51 CAPTURE                          VAL R1
       52 NEWCLOSURE                       R10 P2
       53 CAPTURE                          VAL R0
       54 CAPTURE                          VAL R1
       55 NAMECALL                         R7 R6 K17 ["andThen"]
       57 CALL                             R7 3 0
       58 RETURN                           R0 0

PROTO_18:
        0 GETIMPORT                        R4 K3 [Enum.CreatorType.User]
        2 JUMPIFNOTEQ                      R2 R4 ; [+7]
        4 LOADB                            R3 1
        5 JUMPIFEQKN                       R1 K4 [1] ; [+13]
        7 LOADB                            R3 1
        8 JUMPIFEQKN                       R1 K5 [1750384777] ; [+10]
       10 LOADB                            R3 0
       11 GETUPVAL                         R4 0
       12 JUMPIFNOTEQ                      R4 R1 ; [+6]
       14 GETUPVAL                         R4 1
       15 JUMPIFEQ                         R4 R2 ; [+2]
       17 LOADB                            R3 0 +1
       18 LOADB                            R3 1
       19 RETURN                           R3 1

PROTO_19:
        0 GETUPVAL                         R4 0
        1 MOVE                             R6 R1
        2 NAMECALL                         R4 R4 K0 ["reportPermissionCheck"]
        4 CALL                             R4 2 0
        5 NEWTABLE                         R4 0 0
        7 GETTABLEKS                       R5 R1 K1 ["responseBody"]
        9 GETTABLEKS                       R5 R5 K2 ["results"]
       11 GETIMPORT                        R6 K4 [pairs]
       13 MOVE                             R7 R3
       14 CALL                             R6 1 3
       15 FORGPREP_NEXT                    R6
       16 GETTABLE                         R11 R5 R9
       17 GETTABLEKS                       R11 R11 K5 ["value"]
       19 GETTABLE                         R12 R5 R9
       20 GETTABLEKS                       R12 R12 K6 ["error"]
       22 MOVE                             R13 R11
       23 JUMPIFNOT                        R13 ; [+6]
       24 GETTABLEKS                       R14 R11 K7 ["status"]
       26 JUMPIFEQKS                       R14 K8 ["HasPermission"] ; [+2]
       28 LOADB                            R13 0 +1
       29 LOADB                            R13 1
       30 JUMPIFNOT                        R13 ; [+5]
       31 GETTABLE                         R14 R2 R10
       32 LOADK                            R15 K9 ["ok"]
       33 SETTABLEKS                       R15 R14 K10 ["OK"]
       35 JUMP                             ; [+16]
       36 JUMPIFNOT                        R12 ; [+15]
       37 GETTABLEKS                       R14 R12 K11 ["message"]
       39 JUMPIFEQKNIL                     R14 ; [+12]
       41 GETUPVAL                         R14 1
       42 JUMPIFNOT                        R14 ; [+9]
       43 GETIMPORT                        R14 K13 [warn]
       45 LOADK                            R15 K14 ["Fetching sound asset universe permissions failed: %s"]
       46 GETTABLEKS                       R17 R12 K15 ["code"]
       48 NAMECALL                         R15 R15 K16 ["format"]
       50 CALL                             R15 2 -1
       51 CALL                             R14 -1 0
       52 GETTABLEKS                       R15 R0 K17 ["_soundAssets"]
       54 GETTABLE                         R14 R15 R10
       55 JUMPIF                           R14 ; [+12]
       56 JUMPIFNOT                        R13 ; [+6]
       57 GETTABLEKS                       R14 R0 K18 ["_goodAssets"]
       59 ADDK                             R14 R14 K19 [1]
       60 SETTABLEKS                       R14 R0 K18 ["_goodAssets"]
       62 JUMP                             ; [+5]
       63 GETTABLEKS                       R14 R0 K20 ["_badAssets"]
       65 ADDK                             R14 R14 K19 [1]
       66 SETTABLEKS                       R14 R0 K20 ["_badAssets"]
       68 GETTABLEKS                       R14 R0 K21 ["_pendingAssetIds"]
       70 LOADNIL                          R15
       71 SETTABLE                         R15 R14 R10
       72 GETTABLEKS                       R14 R0 K17 ["_soundAssets"]
       74 GETTABLE                         R15 R2 R10
       75 SETTABLE                         R15 R14 R10
       76 GETTABLE                         R16 R2 R10
       77 FASTCALL2                        TABLE_INSERT R4 R16 ; [+4]
       79 MOVE                             R15 R4
       80 GETIMPORT                        R14 K24 [table.insert]
       82 CALL                             R14 2 0
       83 FORGLOOP                         R6 2 ; [-68]
       85 LENGTH                           R6 R4
       86 LOADN                            R7 0
       87 JUMPIFNOTLT                      R7 R6 ; [+7]
       89 GETTABLEKS                       R6 R0 K25 ["soundsFound"]
       91 MOVE                             R8 R4
       92 NAMECALL                         R6 R6 K26 ["Fire"]
       94 CALL                             R6 2 0
       95 NAMECALL                         R6 R0 K27 ["_hasBatchesToSend"]
       97 CALL                             R6 1 1
       98 JUMPIF                           R6 ; [+12]
       99 GETTABLEKS                       R6 R0 K28 ["_batchRequestsInFlight"]
      101 JUMPIFNOTEQKN                    R6 K29 [0] ; [+9]
      103 GETUPVAL                         R6 0
      104 GETTABLEKS                       R8 R0 K18 ["_goodAssets"]
      106 GETTABLEKS                       R9 R0 K20 ["_badAssets"]
      108 NAMECALL                         R6 R6 K30 ["reportBreakdown"]
      110 CALL                             R6 3 0
      111 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETUPVAL                         R5 2
        4 NAMECALL                         R1 R1 K0 ["_onBatchCheckUniversePermissionResponse"]
        6 CALL                             R1 4 0
        7 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETUPVAL                         R6 1
        5 GETTABLEKS                       R6 R6 K0 ["_pendingAssetIds"]
        7 LOADNIL                          R7
        8 SETTABLE                         R7 R6 R5
        9 FORGLOOP                         R1 2 ; [-6]
       11 GETIMPORT                        R1 K2 [warn]
       13 LOADK                            R2 K3 ["Fetching sound asset permissions failed: %d %s"]
       14 GETTABLEKS                       R4 R0 K4 ["responseCode"]
       16 GETTABLEKS                       R5 R0 K5 ["responseBody"]
       18 GETTABLEKS                       R5 R5 K6 ["message"]
       20 NAMECALL                         R2 R2 K7 ["format"]
       22 CALL                             R2 3 -1
       23 CALL                             R1 -1 0
       24 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETUPVAL                         R5 2
        4 NAMECALL                         R1 R1 K0 ["_onBatchCheckUniversePermissionResponse"]
        6 CALL                             R1 4 0
        7 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETUPVAL                         R6 1
        5 GETTABLEKS                       R6 R6 K0 ["_pendingAssetIds"]
        7 LOADNIL                          R7
        8 SETTABLE                         R7 R6 R5
        9 FORGLOOP                         R1 2 ; [-6]
       11 GETIMPORT                        R1 K2 [warn]
       13 LOADK                            R2 K3 ["Fetching sound asset permissions failed: %d %s"]
       14 GETTABLEKS                       R4 R0 K4 ["responseCode"]
       16 GETTABLEKS                       R5 R0 K5 ["responseBody"]
       18 GETTABLEKS                       R5 R5 K6 ["message"]
       20 NAMECALL                         R2 R2 K7 ["format"]
       22 CALL                             R2 3 -1
       23 CALL                             R1 -1 0
       24 RETURN                           R0 0

PROTO_24:
        0 NEWTABLE                         R2 1 0
        2 LOADK                            R3 K0 ["application/json"]
        3 SETTABLEKS                       R3 R2 K1 ["Content-Type"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K2 ["composeUrl"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K3 ["APIS_URL"]
       11 LOADK                            R5 K4 ["asset-permissions-api/v1/assets/check-permissions"]
       12 CALL                             R3 2 1
       13 GETTABLEKS                       R4 R0 K5 ["_permissionCheckMaxAssetsPerRequest"]
       15 JUMPIF                           R4 ; [+6]
       16 GETIMPORT                        R4 K7 [game]
       18 LOADK                            R6 K8 ["AudioDiscoveryPermCheckMaxAssetIdsPerRequest"]
       19 NAMECALL                         R4 R4 K9 ["GetFastInt"]
       21 CALL                             R4 2 1
       22 LOADN                            R5 0
       23 NEWTABLE                         R6 0 0
       25 NEWTABLE                         R7 0 0
       27 GETIMPORT                        R8 K11 [pairs]
       29 MOVE                             R9 R1
       30 CALL                             R8 1 3
       31 FORGPREP_NEXT                    R8
       32 JUMPIFNOTEQ                      R5 R4 ; [+38]
       34 GETUPVAL                         R13 1
       35 DUPTABLE                         R15 K13 [{"requests"}]
       36 SETTABLEKS                       R6 R15 K12 ["requests"]
       38 NAMECALL                         R13 R13 K14 ["JSONEncode"]
       40 CALL                             R13 2 1
       41 MOVE                             R14 R7
       42 GETTABLEKS                       R15 R0 K15 ["_networking"]
       44 MOVE                             R17 R3
       45 MOVE                             R18 R13
       46 MOVE                             R19 R2
       47 NAMECALL                         R15 R15 K16 ["post"]
       49 CALL                             R15 4 1
       50 GETTABLEKS                       R16 R0 K15 ["_networking"]
       52 MOVE                             R18 R15
       53 NAMECALL                         R16 R16 K17 ["parseJson"]
       55 CALL                             R16 2 1
       56 NEWCLOSURE                       R19 P0
       57 CAPTURE                          VAL R0
       58 CAPTURE                          VAL R1
       59 CAPTURE                          VAL R14
       60 NEWCLOSURE                       R20 P1
       61 CAPTURE                          VAL R14
       62 CAPTURE                          VAL R0
       63 NAMECALL                         R17 R16 K18 ["andThen"]
       65 CALL                             R17 3 0
       66 NEWTABLE                         R6 0 0
       68 NEWTABLE                         R7 0 0
       70 LOADN                            R5 0
       71 DUPTABLE                         R13 K23 [{["subject"], ["action"] = "use", ["assetId"]}]
       72 DUPTABLE                         R14 K27 [{["subjectType"] = "Universe", ["subjectId"]}]
       73 GETIMPORT                        R16 K7 [game]
       75 GETTABLEKS                       R16 R16 K28 ["GameId"]
       77 FASTCALL1                        TOSTRING R16 ; [+2]
       78 GETIMPORT                        R15 K30 [tostring]
       80 CALL                             R15 1 1
       81 SETTABLEKS                       R15 R14 K26 ["subjectId"]
       83 SETTABLEKS                       R14 R13 K19 ["subject"]
       85 FASTCALL1                        TOSTRING R11 ; [+3]
       86 MOVE                             R15 R11
       87 GETIMPORT                        R14 K30 [tostring]
       89 CALL                             R14 1 1
       90 SETTABLEKS                       R14 R13 K22 ["assetId"]
       92 FASTCALL2                        TABLE_INSERT R6 R13 ; [+5]
       94 MOVE                             R15 R6
       95 MOVE                             R16 R13
       96 GETIMPORT                        R14 K33 [table.insert]
       98 CALL                             R14 2 0
       99 FASTCALL2                        TABLE_INSERT R7 R11 ; [+5]
      101 MOVE                             R15 R7
      102 MOVE                             R16 R11
      103 GETIMPORT                        R14 K33 [table.insert]
      105 CALL                             R14 2 0
      106 ADDK                             R5 R5 K34 [1]
      107 FORGLOOP                         R8 2 ; [-76]
      109 GETUPVAL                         R8 1
      110 DUPTABLE                         R10 K13 [{"requests"}]
      111 SETTABLEKS                       R6 R10 K12 ["requests"]
      113 NAMECALL                         R8 R8 K14 ["JSONEncode"]
      115 CALL                             R8 2 1
      116 MOVE                             R9 R7
      117 GETTABLEKS                       R10 R0 K15 ["_networking"]
      119 MOVE                             R12 R3
      120 MOVE                             R13 R8
      121 MOVE                             R14 R2
      122 NAMECALL                         R10 R10 K16 ["post"]
      124 CALL                             R10 4 1
      125 GETTABLEKS                       R11 R0 K15 ["_networking"]
      127 MOVE                             R13 R10
      128 NAMECALL                         R11 R11 K17 ["parseJson"]
      130 CALL                             R11 2 1
      131 NEWCLOSURE                       R14 P2
      132 CAPTURE                          VAL R0
      133 CAPTURE                          VAL R1
      134 CAPTURE                          VAL R9
      135 NEWCLOSURE                       R15 P3
      136 CAPTURE                          VAL R9
      137 CAPTURE                          VAL R0
      138 NAMECALL                         R12 R11 K18 ["andThen"]
      140 CALL                             R12 3 0
      141 RETURN                           R0 0

PROTO_25:
        0 NEWTABLE                         R3 0 0
        2 GETIMPORT                        R4 K1 [ipairs]
        4 MOVE                             R5 R1
        5 CALL                             R4 1 3
        6 FORGPREP_INEXT                   R4
        7 LOADB                            R9 1
        8 SETTABLE                         R9 R3 R8
        9 FORGLOOP                         R4 2 [inext] ; [-3]
       11 NEWTABLE                         R4 0 0
       13 NEWTABLE                         R5 0 0
       15 GETIMPORT                        R6 K1 [ipairs]
       17 GETTABLEKS                       R7 R2 K2 ["data"]
       19 CALL                             R6 1 3
       20 FORGPREP_INEXT                   R6
       21 GETTABLEKS                       R12 R10 K3 ["asset"]
       23 GETTABLEKS                       R12 R12 K4 ["id"]
       25 FASTCALL1                        TOSTRING R12 ; [+2]
       26 GETIMPORT                        R11 K6 [tostring]
       28 CALL                             R11 1 1
       29 LOADNIL                          R12
       30 SETTABLE                         R12 R3 R11
       31 GETTABLEKS                       R12 R10 K3 ["asset"]
       33 GETTABLEKS                       R12 R12 K7 ["typeId"]
       35 JUMPIFEQKN                       R12 K8 [3] ; [+10]
       37 GETTABLEKS                       R12 R0 K9 ["_pendingAssetIds"]
       39 LOADNIL                          R13
       40 SETTABLE                         R13 R12 R11
       41 GETTABLEKS                       R12 R0 K10 ["_nonSoundAssetIds"]
       43 LOADB                            R13 1
       44 SETTABLE                         R13 R12 R11
       45 JUMP                             ; [+105]
       46 GETTABLEKS                       R13 R10 K11 ["creator"]
       48 GETTABLEKS                       R13 R13 K12 ["type"]
       50 JUMPIFNOTEQKN                    R13 K13 [1] ; [+4]
       52 GETIMPORT                        R12 K17 [Enum.CreatorType.User]
       54 JUMP                             ; [+2]
       55 GETIMPORT                        R12 K19 [Enum.CreatorType.Group]
       57 GETTABLEKS                       R15 R10 K11 ["creator"]
       59 GETTABLEKS                       R15 R15 K4 ["id"]
       61 MOVE                             R16 R12
       62 NAMECALL                         R13 R0 K20 ["_checkSound"]
       64 CALL                             R13 3 1
       65 JUMPIFNOT                        R13 ; [+2]
       66 LOADK                            R14 K21 ["ok"]
       67 JUMP                             ; [+1]
       68 LOADK                            R14 K22 ["error"]
       69 DUPTABLE                         R15 K29 [{"OK", "Id", "Name", "CreatorId", "CreatorType", "Creator", "Time"}]
       70 SETTABLEKS                       R14 R15 K23 ["OK"]
       72 FASTCALL1                        TOSTRING R11 ; [+3]
       73 MOVE                             R17 R11
       74 GETIMPORT                        R16 K6 [tostring]
       76 CALL                             R16 1 1
       77 SETTABLEKS                       R16 R15 K24 ["Id"]
       79 GETTABLEKS                       R16 R10 K3 ["asset"]
       81 GETTABLEKS                       R16 R16 K30 ["name"]
       83 SETTABLEKS                       R16 R15 K25 ["Name"]
       85 GETTABLEKS                       R16 R10 K11 ["creator"]
       87 GETTABLEKS                       R16 R16 K4 ["id"]
       89 SETTABLEKS                       R16 R15 K26 ["CreatorId"]
       91 GETTABLEKS                       R17 R10 K11 ["creator"]
       93 GETTABLEKS                       R17 R17 K12 ["type"]
       95 JUMPIFNOTEQKN                    R17 K13 [1] ; [+3]
       97 LOADK                            R16 K16 ["User"]
       98 JUMP                             ; [+1]
       99 LOADK                            R16 K18 ["Group"]
      100 SETTABLEKS                       R16 R15 K15 ["CreatorType"]
      102 GETTABLEKS                       R16 R10 K11 ["creator"]
      104 GETTABLEKS                       R16 R16 K30 ["name"]
      106 SETTABLEKS                       R16 R15 K27 ["Creator"]
      108 GETTABLEKS                       R16 R10 K3 ["asset"]
      110 GETTABLEKS                       R16 R16 K31 ["duration"]
      112 SETTABLEKS                       R16 R15 K28 ["Time"]
      114 SETTABLE                         R15 R5 R11
      115 GETIMPORT                        R16 K33 [game]
      117 GETTABLEKS                       R16 R16 K34 ["GameId"]
      119 JUMPIFNOTEQKN                    R16 K35 [0] ; [+31]
      121 GETTABLEKS                       R16 R0 K9 ["_pendingAssetIds"]
      123 LOADNIL                          R17
      124 SETTABLE                         R17 R16 R11
      125 GETTABLEKS                       R17 R0 K36 ["_soundAssets"]
      127 GETTABLE                         R16 R17 R11
      128 JUMPIF                           R16 ; [+12]
      129 JUMPIFNOT                        R13 ; [+6]
      130 GETTABLEKS                       R16 R0 K37 ["_goodAssets"]
      132 ADDK                             R16 R16 K13 [1]
      133 SETTABLEKS                       R16 R0 K37 ["_goodAssets"]
      135 JUMP                             ; [+5]
      136 GETTABLEKS                       R16 R0 K38 ["_badAssets"]
      138 ADDK                             R16 R16 K13 [1]
      139 SETTABLEKS                       R16 R0 K38 ["_badAssets"]
      141 GETTABLEKS                       R16 R0 K36 ["_soundAssets"]
      143 SETTABLE                         R15 R16 R11
      144 FASTCALL2                        TABLE_INSERT R4 R15 ; [+5]
      146 MOVE                             R17 R4
      147 MOVE                             R18 R15
      148 GETIMPORT                        R16 K41 [table.insert]
      150 CALL                             R16 2 0
      151 FORGLOOP                         R6 2 [inext] ; [-131]
      153 GETIMPORT                        R6 K43 [pairs]
      155 MOVE                             R7 R3
      156 CALL                             R6 1 3
      157 FORGPREP_NEXT                    R6
      158 GETTABLEKS                       R11 R0 K9 ["_pendingAssetIds"]
      160 LOADNIL                          R12
      161 SETTABLE                         R12 R11 R9
      162 GETTABLEKS                       R12 R0 K36 ["_soundAssets"]
      164 GETTABLE                         R11 R12 R9
      165 JUMPIF                           R11 ; [+4]
      166 GETTABLEKS                       R11 R0 K10 ["_nonSoundAssetIds"]
      168 LOADB                            R12 1
      169 SETTABLE                         R12 R11 R9
      170 FORGLOOP                         R6 1 ; [-13]
      172 GETIMPORT                        R6 K33 [game]
      174 GETTABLEKS                       R6 R6 K34 ["GameId"]
      176 JUMPIFEQKN                       R6 K35 [0] ; [+6]
      178 MOVE                             R8 R5
      179 NAMECALL                         R6 R0 K44 ["_sendBatchCheckUniversePermission"]
      181 CALL                             R6 2 0
      182 RETURN                           R0 0
      183 LENGTH                           R6 R4
      184 LOADN                            R7 0
      185 JUMPIFNOTLT                      R7 R6 ; [+7]
      187 GETTABLEKS                       R6 R0 K45 ["soundsFound"]
      189 MOVE                             R8 R4
      190 NAMECALL                         R6 R6 K46 ["Fire"]
      192 CALL                             R6 2 0
      193 NAMECALL                         R6 R0 K47 ["_hasBatchesToSend"]
      195 CALL                             R6 1 1
      196 JUMPIF                           R6 ; [+12]
      197 GETTABLEKS                       R6 R0 K48 ["_batchRequestsInFlight"]
      199 JUMPIFNOTEQKN                    R6 K35 [0] ; [+9]
      201 GETUPVAL                         R6 0
      202 GETTABLEKS                       R8 R0 K37 ["_goodAssets"]
      204 GETTABLEKS                       R9 R0 K38 ["_badAssets"]
      206 NAMECALL                         R6 R6 K49 ["reportBreakdown"]
      208 CALL                             R6 3 0
      209 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioAudioDiscoveryMaxAssetIdsPerRequest"]
        4 NAMECALL                         R0 R0 K3 ["GetFastInt"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["StudioAudioDiscoveryPerRequestCooldown"]
       10 NAMECALL                         R1 R1 K3 ["GetFastInt"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["StudioAudioDiscoveryCooldownAfterHttp429"]
       16 NAMECALL                         R2 R2 K3 ["GetFastInt"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K6 ["StudioAudioDiscoveryMaxRecentRequests"]
       22 NAMECALL                         R3 R3 K3 ["GetFastInt"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K1 [game]
       27 LOADK                            R6 K7 ["DEBUG_StudioAudioDiscoveryPermissionCheckErrors"]
       28 NAMECALL                         R4 R4 K8 ["GetFastFlag"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K10 [script]
       33 GETTABLEKS                       R5 R5 K11 ["Parent"]
       35 GETTABLEKS                       R5 R5 K11 ["Parent"]
       37 GETTABLEKS                       R5 R5 K11 ["Parent"]
       39 GETIMPORT                        R6 K13 [require]
       41 GETTABLEKS                       R7 R5 K14 ["Packages"]
       43 GETTABLEKS                       R7 R7 K15 ["Framework"]
       45 CALL                             R6 1 1
       46 GETTABLEKS                       R7 R6 K16 ["RobloxAPI"]
       48 GETTABLEKS                       R7 R7 K17 ["Url"]
       50 GETTABLEKS                       R8 R7 K18 ["new"]
       52 CALL                             R8 0 1
       53 GETTABLEKS                       R9 R6 K19 ["Util"]
       55 GETTABLEKS                       R9 R9 K20 ["Signal"]
       57 GETIMPORT                        R10 K13 [require]
       59 GETTABLEKS                       R11 R5 K21 ["Src"]
       61 GETTABLEKS                       R11 R11 K22 ["Types"]
       63 CALL                             R10 1 1
       64 GETIMPORT                        R11 K1 [game]
       66 LOADK                            R13 K23 ["RunService"]
       67 NAMECALL                         R11 R11 K24 ["GetService"]
       69 CALL                             R11 2 1
       70 GETIMPORT                        R12 K1 [game]
       72 LOADK                            R14 K25 ["HttpService"]
       73 NAMECALL                         R12 R12 K24 ["GetService"]
       75 CALL                             R12 2 1
       76 GETIMPORT                        R13 K13 [require]
       78 GETTABLEKS                       R14 R5 K21 ["Src"]
       80 GETTABLEKS                       R14 R14 K19 ["Util"]
       82 GETTABLEKS                       R14 R14 K26 ["Analytics"]
       84 CALL                             R13 1 1
       85 NEWTABLE                         R14 32 0
       87 SETTABLEKS                       R14 R14 K27 ["__index"]
       89 DUPCLOSURE                       R15 K28 [PROTO_0]
       90 CAPTURE                          VAL R9
       91 CAPTURE                          VAL R0
       92 CAPTURE                          VAL R1
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R3
       95 CAPTURE                          VAL R14
       96 SETTABLEKS                       R15 R14 K18 ["new"]
       98 DUPCLOSURE                       R15 K29 [PROTO_3]
       99 CAPTURE                          VAL R11
      100 SETTABLEKS                       R15 R14 K30 ["start"]
      102 DUPCLOSURE                       R15 K31 [PROTO_4]
      103 SETTABLEKS                       R15 R14 K32 ["destroy"]
      105 DUPCLOSURE                       R15 K33 [PROTO_5]
      106 SETTABLEKS                       R15 R14 K34 ["_wakeUpHttpTask"]
      108 DUPCLOSURE                       R15 K35 [PROTO_6]
      109 SETTABLEKS                       R15 R14 K36 ["_queueAssetId"]
      111 DUPCLOSURE                       R15 K37 [PROTO_7]
      112 SETTABLEKS                       R15 R14 K38 ["addAssetId"]
      114 DUPCLOSURE                       R15 K39 [PROTO_8]
      115 SETTABLEKS                       R15 R14 K40 ["refreshAssetId"]
      117 DUPCLOSURE                       R15 K41 [PROTO_9]
      118 SETTABLEKS                       R15 R14 K42 ["flush"]
      120 DUPCLOSURE                       R15 K43 [PROTO_10]
      121 SETTABLEKS                       R15 R14 K44 ["resolved"]
      123 DUPCLOSURE                       R15 K45 [PROTO_11]
      124 SETTABLEKS                       R15 R14 K46 ["_hasBatchesToSend"]
      126 DUPCLOSURE                       R15 K47 [PROTO_12]
      127 SETTABLEKS                       R15 R14 K48 ["_stepHttpTask"]
      129 DUPCLOSURE                       R15 K49 [PROTO_13]
      130 SETTABLEKS                       R15 R14 K50 ["_renderStepped"]
      132 DUPCLOSURE                       R15 K51 [PROTO_17]
      133 CAPTURE                          VAL R8
      134 SETTABLEKS                       R15 R14 K52 ["_sendBatch"]
      136 GETIMPORT                        R15 K1 [game]
      138 GETTABLEKS                       R15 R15 K53 ["CreatorId"]
      140 GETIMPORT                        R16 K1 [game]
      142 GETTABLEKS                       R16 R16 K54 ["CreatorType"]
      144 DUPCLOSURE                       R17 K55 [PROTO_18]
      145 CAPTURE                          VAL R15
      146 CAPTURE                          VAL R16
      147 SETTABLEKS                       R17 R14 K56 ["_checkSound"]
      149 DUPCLOSURE                       R17 K57 [PROTO_19]
      150 CAPTURE                          VAL R13
      151 CAPTURE                          VAL R4
      152 SETTABLEKS                       R17 R14 K58 ["_onBatchCheckUniversePermissionResponse"]
      154 DUPCLOSURE                       R17 K59 [PROTO_24]
      155 CAPTURE                          VAL R8
      156 CAPTURE                          VAL R12
      157 SETTABLEKS                       R17 R14 K60 ["_sendBatchCheckUniversePermission"]
      159 DUPCLOSURE                       R17 K61 [PROTO_25]
      160 CAPTURE                          VAL R13
      161 SETTABLEKS                       R17 R14 K62 ["_onBatchResponse"]
      163 RETURN                           R14 1
