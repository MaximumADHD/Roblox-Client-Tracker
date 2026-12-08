PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetPlaceIsPersistedToCloudAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+2]
        1 LOADK                            R1 K0 ["FilePublishPlaceAsCancel"]
        2 JUMP                             ; [+1]
        3 LOADK                            R1 K1 ["FileSavePlaceAsCancel"]
        4 DUPTABLE                         R2 K4 [{"userId", "studioSid"}]
        5 GETUPVAL                         R3 0
        6 NAMECALL                         R3 R3 K5 ["GetUserId"]
        8 CALL                             R3 1 1
        9 SETTABLEKS                       R3 R2 K2 ["userId"]
       11 GETUPVAL                         R3 1
       12 NAMECALL                         R3 R3 K6 ["GetSessionId"]
       14 CALL                             R3 1 1
       15 SETTABLEKS                       R3 R2 K3 ["studioSid"]
       17 LOADB                            R3 0
       18 GETIMPORT                        R4 K8 [script]
       20 LOADK                            R6 K9 ["Plugin"]
       21 NAMECALL                         R4 R4 K10 ["FindFirstAncestorWhichIsA"]
       23 CALL                             R4 2 1
       24 MOVE                             R5 R4
       25 JUMPIFNOT                        R5 ; [+4]
       26 LOADK                            R7 K11 ["PlaceSessionContextBridge"]
       27 NAMECALL                         R5 R4 K12 ["GetPluginComponent"]
       29 CALL                             R5 2 1
       30 JUMPIFNOT                        R5 ; [+13]
       31 NEWCLOSURE                       R7 P0
       32 CAPTURE                          VAL R5
       33 FASTPCALL                        pcall 1 ; [+2]
       34 GETIMPORT                        R6 K14 [pcall]
       36 CALL                             R6 1 2
       37 MOVE                             R8 R6
       38 JUMPIFNOT                        R8 ; [+4]
       39 JUMPIFEQKB                       R7 TRUE ; [+2]
       41 LOADB                            R8 0 +1
       42 LOADB                            R8 1
       43 MOVE                             R3 R8
       44 JUMPIFNOT                        R3 ; [+15]
       45 GETUPVAL                         R6 2
       46 GETTABLEKS                       R6 R6 K15 ["Dictionary"]
       48 GETTABLEKS                       R6 R6 K16 ["join"]
       50 MOVE                             R7 R2
       51 DUPTABLE                         R8 K18 [{"placeId"}]
       52 GETIMPORT                        R9 K20 [game]
       54 GETTABLEKS                       R9 R9 K21 ["PlaceId"]
       56 SETTABLEKS                       R9 R8 K17 ["placeId"]
       58 CALL                             R6 2 1
       59 MOVE                             R2 R6
       60 GETUPVAL                         R6 1
       61 LOADK                            R8 K22 ["studio"]
       62 LOADK                            R9 K23 ["TeamCreate"]
       63 MOVE                             R10 R1
       64 MOVE                             R11 R2
       65 NAMECALL                         R6 R6 K24 ["SendEventDeferred"]
       67 CALL                             R6 5 0
       68 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R4 K5 [{"userId", "dataSharingFetchState", "dataSharingEnabled", "universeId", "groupId"}]
        1 GETUPVAL                         R5 0
        2 NAMECALL                         R5 R5 K6 ["GetUserId"]
        4 CALL                             R5 1 1
        5 SETTABLEKS                       R5 R4 K0 ["userId"]
        7 SETTABLEKS                       R0 R4 K1 ["dataSharingFetchState"]
        9 SETTABLEKS                       R1 R4 K2 ["dataSharingEnabled"]
       11 SETTABLEKS                       R2 R4 K3 ["universeId"]
       13 SETTABLEKS                       R3 R4 K4 ["groupId"]
       15 GETUPVAL                         R5 1
       16 LOADK                            R7 K7 ["studio"]
       17 LOADK                            R8 K8 ["CreateNewGame"]
       18 LOADK                            R9 K9 ["DataSharingUniverseCreation"]
       19 MOVE                             R10 R4
       20 NAMECALL                         R5 R5 K10 ["SendEventDeferred"]
       22 CALL                             R5 5 0
       23 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Dictionary"]
        3 GETTABLEKS                       R2 R2 K1 ["join"]
        5 MOVE                             R3 R1
        6 DUPTABLE                         R4 K5 [{"userId", "studioSid", "placeId"}]
        7 GETUPVAL                         R5 1
        8 NAMECALL                         R5 R5 K6 ["GetUserId"]
       10 CALL                             R5 1 1
       11 SETTABLEKS                       R5 R4 K2 ["userId"]
       13 GETUPVAL                         R5 2
       14 NAMECALL                         R5 R5 K7 ["GetSessionId"]
       16 CALL                             R5 1 1
       17 SETTABLEKS                       R5 R4 K3 ["studioSid"]
       19 GETIMPORT                        R5 K9 [game]
       21 GETTABLEKS                       R5 R5 K10 ["PlaceId"]
       23 SETTABLEKS                       R5 R4 K4 ["placeId"]
       25 CALL                             R2 2 1
       26 GETUPVAL                         R3 2
       27 LOADK                            R5 K11 ["studio"]
       28 LOADK                            R6 K12 ["PublishSuccessful"]
       29 MOVE                             R7 R0
       30 MOVE                             R8 R2
       31 NAMECALL                         R3 R3 K13 ["SendEventDeferred"]
       33 CALL                             R3 5 0
       34 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["Dictionary"]
        7 GETTABLEKS                       R2 R2 K1 ["join"]
        9 MOVE                             R3 R1
       10 DUPTABLE                         R4 K6 [{"userId", "studioSid", "placeId", "universeId"}]
       11 GETUPVAL                         R5 2
       12 NAMECALL                         R5 R5 K7 ["GetUserId"]
       14 CALL                             R5 1 1
       15 SETTABLEKS                       R5 R4 K2 ["userId"]
       17 GETUPVAL                         R5 3
       18 NAMECALL                         R5 R5 K8 ["GetSessionId"]
       20 CALL                             R5 1 1
       21 SETTABLEKS                       R5 R4 K3 ["studioSid"]
       23 GETIMPORT                        R5 K10 [game]
       25 GETTABLEKS                       R5 R5 K11 ["PlaceId"]
       27 SETTABLEKS                       R5 R4 K4 ["placeId"]
       29 GETIMPORT                        R5 K10 [game]
       31 GETTABLEKS                       R5 R5 K12 ["GameId"]
       33 SETTABLEKS                       R5 R4 K5 ["universeId"]
       35 CALL                             R2 2 1
       36 GETUPVAL                         R3 3
       37 LOADK                            R5 K13 ["studio"]
       38 LOADK                            R6 K14 ["FirstPublishFlow"]
       39 MOVE                             R7 R0
       40 MOVE                             R8 R2
       41 NAMECALL                         R3 R3 K15 ["SendEventDeferred"]
       43 CALL                             R3 5 0
       44 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 -1
        2 FASTCALL                         ASSERT ; [+2]
        3 GETIMPORT                        R2 K1 [assert]
        5 CALL                             R2 -1 0
        6 GETUPVAL                         R3 1
        7 CALL                             R3 0 -1
        8 FASTCALL                         ASSERT ; [+2]
        9 GETIMPORT                        R2 K1 [assert]
       11 CALL                             R2 -1 0
       12 MOVE                             R2 R1
       13 JUMPIF                           R2 ; [+1]
       14 GETUPVAL                         R2 2
       15 GETUPVAL                         R5 3
       16 DUPTABLE                         R6 K4 [{"standardizedFields", "customFields"}]
       17 NEWTABLE                         R7 0 2
       19 GETIMPORT                        R8 K8 [Enum.TelemetryStandardizedField.AddPlaceId]
       21 GETIMPORT                        R9 K10 [Enum.TelemetryStandardizedField.AddSessionInfo]
       23 SETLIST                          R7 R8 2 [1]
       25 SETTABLEKS                       R7 R6 K2 ["standardizedFields"]
       27 DUPTABLE                         R7 K16 [{"userId", "universeId", "arm", "publishAction", "decision"}]
       28 GETUPVAL                         R8 4
       29 NAMECALL                         R8 R8 K17 ["GetUserId"]
       31 CALL                             R8 1 1
       32 SETTABLEKS                       R8 R7 K11 ["userId"]
       34 GETTABLEKS                       R8 R0 K12 ["universeId"]
       36 SETTABLEKS                       R8 R7 K12 ["universeId"]
       38 GETTABLEKS                       R8 R0 K13 ["arm"]
       40 SETTABLEKS                       R8 R7 K13 ["arm"]
       42 GETTABLEKS                       R8 R0 K14 ["publishAction"]
       44 SETTABLEKS                       R8 R7 K14 ["publishAction"]
       46 GETTABLEKS                       R8 R0 K15 ["decision"]
       48 SETTABLEKS                       R8 R7 K15 ["decision"]
       50 SETTABLEKS                       R7 R6 K3 ["customFields"]
       52 NAMECALL                         R3 R2 K18 ["LogEvent"]
       54 CALL                             R3 3 0
       55 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RbxAnalyticsService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["StudioService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["TelemetryService"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K7 [script]
       21 GETTABLEKS                       R3 R3 K8 ["Parent"]
       23 GETTABLEKS                       R3 R3 K8 ["Parent"]
       25 GETTABLEKS                       R3 R3 K8 ["Parent"]
       27 GETIMPORT                        R4 K10 [require]
       29 GETTABLEKS                       R5 R3 K11 ["Packages"]
       31 GETTABLEKS                       R5 R5 K12 ["Cryo"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K10 [require]
       36 GETTABLEKS                       R6 R3 K13 ["Src"]
       38 GETTABLEKS                       R6 R6 K14 ["Util"]
       40 GETTABLEKS                       R6 R6 K15 ["PublishStatusInfo"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K18 [table.freeze]
       45 DUPTABLE                         R7 K27 [{["eventName"] = "PublishModalAutoOpenDecision", ["backends"], ["throttlingPercentage"] = 10000, ["lastUpdated"], ["description"] = "Logs the auto-open decision for the Publish Status modal after publishing."}]
       46 GETIMPORT                        R8 K18 [table.freeze]
       48 NEWTABLE                         R9 0 1
       50 GETIMPORT                        R10 K31 [Enum.TelemetryBackend.EventIngest]
       52 SETLIST                          R9 R10 1 [1]
       54 CALL                             R8 1 1
       55 SETTABLEKS                       R8 R7 K21 ["backends"]
       57 GETIMPORT                        R8 K18 [table.freeze]
       59 NEWTABLE                         R9 0 3
       61 LOADN                            R10 2026
       62 LOADN                            R11 12
       63 LOADN                            R12 2
       64 SETLIST                          R9 R10 3 [1]
       66 CALL                             R8 1 1
       67 SETTABLEKS                       R8 R7 K24 ["lastUpdated"]
       69 CALL                             R6 1 1
       70 NEWTABLE                         R7 8 0
       72 GETIMPORT                        R8 K10 [require]
       74 GETTABLEKS                       R9 R3 K13 ["Src"]
       76 GETTABLEKS                       R9 R9 K32 ["Flags"]
       78 GETTABLEKS                       R9 R9 K33 ["getEngineFeatureStudioUnifiedPublishAction"]
       80 CALL                             R8 1 1
       81 GETIMPORT                        R9 K10 [require]
       83 GETTABLEKS                       R10 R3 K13 ["Src"]
       85 GETTABLEKS                       R10 R10 K32 ["Flags"]
       87 GETTABLEKS                       R10 R10 K34 ["getFFlagSTUDIOPLAT45880PublishStatusDontShowAgain"]
       89 CALL                             R9 1 1
       90 DUPCLOSURE                       R10 K35 [PROTO_1]
       91 CAPTURE                          VAL R1
       92 CAPTURE                          VAL R0
       93 CAPTURE                          VAL R4
       94 SETTABLEKS                       R10 R7 K36 ["reportSaveCancel"]
       96 DUPCLOSURE                       R10 K37 [PROTO_2]
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R0
       99 SETTABLEKS                       R10 R7 K38 ["reportDataSharingToEventIngest"]
      101 DUPCLOSURE                       R10 K39 [PROTO_3]
      102 CAPTURE                          VAL R4
      103 CAPTURE                          VAL R1
      104 CAPTURE                          VAL R0
      105 SETTABLEKS                       R10 R7 K40 ["sendEventDeferred"]
      107 DUPCLOSURE                       R10 K41 [PROTO_4]
      108 CAPTURE                          VAL R8
      109 CAPTURE                          VAL R4
      110 CAPTURE                          VAL R1
      111 CAPTURE                          VAL R0
      112 SETTABLEKS                       R10 R7 K42 ["reportFirstPublishFlow"]
      114 DUPCLOSURE                       R10 K43 [PROTO_5]
      115 CAPTURE                          VAL R8
      116 CAPTURE                          VAL R9
      117 CAPTURE                          VAL R2
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R1
      120 SETTABLEKS                       R10 R7 K44 ["reportPublishModalAutoOpenDecision"]
      122 RETURN                           R7 1
