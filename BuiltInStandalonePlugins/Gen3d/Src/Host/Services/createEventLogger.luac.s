PROTO_0:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["LogEvent"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 MOVE                             R6 R1
        3 MOVE                             R7 R2
        4 NAMECALL                         R3 R3 K0 ["LogCounter"]
        6 CALL                             R3 4 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"customFields"}]
        5 DUPTABLE                         R4 K7 [{"success", "failureReason", "model", "cameraSource"}]
        6 GETTABLEKS                       R5 R0 K3 ["success"]
        8 SETTABLEKS                       R5 R4 K3 ["success"]
       10 GETTABLEKS                       R5 R0 K4 ["failureReason"]
       12 SETTABLEKS                       R5 R4 K4 ["failureReason"]
       14 GETTABLEKS                       R5 R0 K5 ["model"]
       16 SETTABLEKS                       R5 R4 K5 ["model"]
       18 GETTABLEKS                       R5 R0 K6 ["cameraSource"]
       20 SETTABLEKS                       R5 R4 K6 ["cameraSource"]
       22 SETTABLEKS                       R4 R3 K1 ["customFields"]
       24 LOADN                            R4 1
       25 CALL                             R1 3 0
       26 GETUPVAL                         R1 0
       27 GETTABLEKS                       R1 R1 K8 ["logEvent"]
       29 GETUPVAL                         R2 2
       30 DUPTABLE                         R3 K10 [{"customFields", "standardizedFields"}]
       31 DUPTABLE                         R4 K22 [{"timestampMilliseconds", "requestId", "generationId", "success", "errorMessage", "failureReason", "surface", "isManualRun", "conversationId", "model", "cameraSource", "hasPrompt", "hasHintImage", "isMultiMesh", "durationMilliseconds"}]
       32 GETIMPORT                        R5 K25 [DateTime.now]
       34 CALL                             R5 0 1
       35 GETTABLEKS                       R5 R5 K26 ["UnixTimestampMillis"]
       37 SETTABLEKS                       R5 R4 K11 ["timestampMilliseconds"]
       39 GETTABLEKS                       R5 R0 K12 ["requestId"]
       41 SETTABLEKS                       R5 R4 K12 ["requestId"]
       43 GETTABLEKS                       R5 R0 K13 ["generationId"]
       45 SETTABLEKS                       R5 R4 K13 ["generationId"]
       47 GETTABLEKS                       R5 R0 K3 ["success"]
       49 SETTABLEKS                       R5 R4 K3 ["success"]
       51 GETTABLEKS                       R5 R0 K14 ["errorMessage"]
       53 SETTABLEKS                       R5 R4 K14 ["errorMessage"]
       55 GETTABLEKS                       R5 R0 K4 ["failureReason"]
       57 SETTABLEKS                       R5 R4 K4 ["failureReason"]
       59 GETTABLEKS                       R5 R0 K15 ["surface"]
       61 SETTABLEKS                       R5 R4 K15 ["surface"]
       63 GETTABLEKS                       R5 R0 K16 ["isManualRun"]
       65 SETTABLEKS                       R5 R4 K16 ["isManualRun"]
       67 GETTABLEKS                       R5 R0 K17 ["conversationId"]
       69 SETTABLEKS                       R5 R4 K17 ["conversationId"]
       71 GETTABLEKS                       R5 R0 K5 ["model"]
       73 SETTABLEKS                       R5 R4 K5 ["model"]
       75 GETTABLEKS                       R5 R0 K6 ["cameraSource"]
       77 SETTABLEKS                       R5 R4 K6 ["cameraSource"]
       79 GETTABLEKS                       R5 R0 K18 ["hasPrompt"]
       81 SETTABLEKS                       R5 R4 K18 ["hasPrompt"]
       83 GETTABLEKS                       R5 R0 K19 ["hasHintImage"]
       85 SETTABLEKS                       R5 R4 K19 ["hasHintImage"]
       87 GETTABLEKS                       R5 R0 K20 ["isMultiMesh"]
       89 SETTABLEKS                       R5 R4 K20 ["isMultiMesh"]
       91 GETTABLEKS                       R5 R0 K21 ["durationMilliseconds"]
       93 SETTABLEKS                       R5 R4 K21 ["durationMilliseconds"]
       95 SETTABLEKS                       R4 R3 K1 ["customFields"]
       97 GETUPVAL                         R4 3
       98 SETTABLEKS                       R4 R3 K9 ["standardizedFields"]
      100 CALL                             R1 2 0
      101 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"customFields"}]
        5 DUPTABLE                         R4 K6 [{"success", "failureReason", "requestSource"}]
        6 GETTABLEKS                       R5 R0 K3 ["success"]
        8 SETTABLEKS                       R5 R4 K3 ["success"]
       10 GETTABLEKS                       R5 R0 K4 ["failureReason"]
       12 SETTABLEKS                       R5 R4 K4 ["failureReason"]
       14 GETTABLEKS                       R5 R0 K5 ["requestSource"]
       16 SETTABLEKS                       R5 R4 K5 ["requestSource"]
       18 SETTABLEKS                       R4 R3 K1 ["customFields"]
       20 LOADN                            R4 1
       21 CALL                             R1 3 0
       22 GETUPVAL                         R1 0
       23 GETTABLEKS                       R1 R1 K7 ["logEvent"]
       25 GETUPVAL                         R2 2
       26 DUPTABLE                         R3 K9 [{"customFields", "standardizedFields"}]
       27 DUPTABLE                         R4 K15 [{"timestampMilliseconds", "requestId", "jobId", "requestSource", "success", "errorMessage", "failureReason", "durationMilliseconds"}]
       28 GETIMPORT                        R5 K18 [DateTime.now]
       30 CALL                             R5 0 1
       31 GETTABLEKS                       R5 R5 K19 ["UnixTimestampMillis"]
       33 SETTABLEKS                       R5 R4 K10 ["timestampMilliseconds"]
       35 GETTABLEKS                       R5 R0 K11 ["requestId"]
       37 SETTABLEKS                       R5 R4 K11 ["requestId"]
       39 GETTABLEKS                       R5 R0 K12 ["jobId"]
       41 SETTABLEKS                       R5 R4 K12 ["jobId"]
       43 GETTABLEKS                       R5 R0 K5 ["requestSource"]
       45 SETTABLEKS                       R5 R4 K5 ["requestSource"]
       47 GETTABLEKS                       R5 R0 K3 ["success"]
       49 SETTABLEKS                       R5 R4 K3 ["success"]
       51 GETTABLEKS                       R5 R0 K13 ["errorMessage"]
       53 SETTABLEKS                       R5 R4 K13 ["errorMessage"]
       55 GETTABLEKS                       R5 R0 K4 ["failureReason"]
       57 SETTABLEKS                       R5 R4 K4 ["failureReason"]
       59 GETTABLEKS                       R5 R0 K14 ["durationMilliseconds"]
       61 SETTABLEKS                       R5 R4 K14 ["durationMilliseconds"]
       63 SETTABLEKS                       R4 R3 K1 ["customFields"]
       65 GETUPVAL                         R4 3
       66 SETTABLEKS                       R4 R3 K8 ["standardizedFields"]
       68 CALL                             R1 2 0
       69 RETURN                           R0 0

PROTO_4:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+1]
        2 GETUPVAL                         R1 0
        3 DUPTABLE                         R2 K2 [{"logTextureGenCompleted", "logSceneGenCompleted"}]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R1
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 SETTABLEKS                       R3 R2 K0 ["logTextureGenCompleted"]
       11 NEWCLOSURE                       R3 P1
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          UPVAL U5
       15 CAPTURE                          UPVAL U3
       16 SETTABLEKS                       R3 R2 K1 ["logSceneGenCompleted"]
       18 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["TelemetryService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Gen3dCore"]
       19 CALL                             R2 1 1
       20 NEWTABLE                         R3 0 4
       22 GETIMPORT                        R4 K15 [Enum.TelemetryStandardizedField.AddPlaceId]
       24 GETIMPORT                        R5 K17 [Enum.TelemetryStandardizedField.AddUniverseId]
       26 GETIMPORT                        R6 K19 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       28 GETIMPORT                        R7 K21 [Enum.TelemetryStandardizedField.AddSessionInfo]
       30 SETLIST                          R3 R4 4 [1]
       32 GETIMPORT                        R4 K24 [table.freeze]
       34 DUPTABLE                         R5 K33 [{["eventName"] = "StudioAssistantGen3DTextureGenCompleted", ["backends"], ["description"] = "Fired once per texture generation request (success, failure, or cancel) with the model and camera source used.", ["lastUpdated"], ["throttlingPercentage"] = 10000}]
       35 NEWTABLE                         R6 0 2
       37 LOADK                            R7 K34 ["EventIngest"]
       38 LOADK                            R8 K35 ["Points"]
       39 SETLIST                          R6 R7 2 [1]
       41 SETTABLEKS                       R6 R5 K27 ["backends"]
       43 NEWTABLE                         R6 0 3
       45 LOADN                            R7 26
       46 LOADN                            R8 10
       47 LOADN                            R9 1
       48 SETLIST                          R6 R7 3 [1]
       50 SETTABLEKS                       R6 R5 K30 ["lastUpdated"]
       52 CALL                             R4 1 1
       53 GETIMPORT                        R5 K24 [table.freeze]
       55 DUPTABLE                         R6 K38 [{["eventName"] = "StudioAssistantGen3DTextureGenCompletedCount", ["backends"], ["description"] = "Count of texture generation requests, labelled by success, failureReason, model, and cameraSource.", ["lastUpdated"]}]
       56 NEWTABLE                         R7 0 1
       58 LOADK                            R8 K39 ["RobloxTelemetryCounter"]
       59 SETLIST                          R7 R8 1 [1]
       61 SETTABLEKS                       R7 R6 K27 ["backends"]
       63 NEWTABLE                         R7 0 3
       65 LOADN                            R8 26
       66 LOADN                            R9 10
       67 LOADN                            R10 1
       68 SETLIST                          R7 R8 3 [1]
       70 SETTABLEKS                       R7 R6 K30 ["lastUpdated"]
       72 CALL                             R5 1 1
       73 GETIMPORT                        R6 K24 [table.freeze]
       75 DUPTABLE                         R7 K42 [{["eventName"] = "StudioAssistantGen3DSceneGenCompleted", ["backends"], ["description"] = "Fired once per scene generation request (success, failure, or cancel). requestId equals the tool call id for Assistant and MCP requests, jobId is the gateway job id, and requestSource is Assistant, MCP, or Gen3dPanel.", ["lastUpdated"], ["throttlingPercentage"] = 10000}]
       76 NEWTABLE                         R8 0 2
       78 LOADK                            R9 K34 ["EventIngest"]
       79 LOADK                            R10 K35 ["Points"]
       80 SETLIST                          R8 R9 2 [1]
       82 SETTABLEKS                       R8 R7 K27 ["backends"]
       84 NEWTABLE                         R8 0 3
       86 LOADN                            R9 26
       87 LOADN                            R10 11
       88 LOADN                            R11 6
       89 SETLIST                          R8 R9 3 [1]
       91 SETTABLEKS                       R8 R7 K30 ["lastUpdated"]
       93 CALL                             R6 1 1
       94 GETIMPORT                        R7 K24 [table.freeze]
       96 DUPTABLE                         R8 K45 [{["eventName"] = "StudioAssistantGen3DSceneGenCompletedCount", ["backends"], ["description"] = "Count of scene generation requests, labelled by success, failureReason, and requestSource.", ["lastUpdated"]}]
       97 NEWTABLE                         R9 0 1
       99 LOADK                            R10 K39 ["RobloxTelemetryCounter"]
      100 SETLIST                          R9 R10 1 [1]
      102 SETTABLEKS                       R9 R8 K27 ["backends"]
      104 NEWTABLE                         R9 0 3
      106 LOADN                            R10 26
      107 LOADN                            R11 11
      108 LOADN                            R12 6
      109 SETLIST                          R9 R10 3 [1]
      111 SETTABLEKS                       R9 R8 K30 ["lastUpdated"]
      113 CALL                             R7 1 1
      114 DUPTABLE                         R8 K48 [{"logEvent", "logCounter"}]
      115 DUPCLOSURE                       R9 K49 [PROTO_0]
      116 CAPTURE                          VAL R0
      117 SETTABLEKS                       R9 R8 K46 ["logEvent"]
      119 DUPCLOSURE                       R9 K50 [PROTO_1]
      120 CAPTURE                          VAL R0
      121 SETTABLEKS                       R9 R8 K47 ["logCounter"]
      123 DUPCLOSURE                       R9 K51 [PROTO_4]
      124 CAPTURE                          VAL R8
      125 CAPTURE                          VAL R5
      126 CAPTURE                          VAL R4
      127 CAPTURE                          VAL R3
      128 CAPTURE                          VAL R7
      129 CAPTURE                          VAL R6
      130 RETURN                           R9 1
