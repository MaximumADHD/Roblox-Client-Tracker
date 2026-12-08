PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K2 [{"customFields", "standardizedFields"}]
        3 DUPTABLE                         R4 K5 [{["someField"] = "meow"}]
        4 SETTABLEKS                       R4 R3 K0 ["customFields"]
        6 NEWTABLE                         R4 0 1
        8 GETIMPORT                        R5 K9 [Enum.TelemetryStandardizedField.AddOsInfo]
       10 SETLIST                          R4 R5 1 [1]
       12 SETTABLEKS                       R4 R3 K1 ["standardizedFields"]
       14 NAMECALL                         R0 R0 K10 ["LogCounter"]
       16 CALL                             R0 3 1
       17 FASTCALL2K                       ASSERT R0 K11 ; [+5]
       19 MOVE                             R2 R0
       20 LOADK                            R3 K11 ["LogCounter rejected CounterExampleEvent or its data"]
       21 GETIMPORT                        R1 K13 [assert]
       23 CALL                             R1 2 0
       24 GETUPVAL                         R1 0
       25 GETUPVAL                         R3 2
       26 DUPTABLE                         R4 K16 [{[1], ["standardizedFields"], ["eventContext"] = "my_context"}]
       27 DUPTABLE                         R5 K23 [{["customField1"] = "meow meow", ["customField2"] = 123, ["customField3"] = True}]
       28 SETTABLEKS                       R5 R4 K0 ["customFields"]
       30 NEWTABLE                         R5 0 3
       32 GETIMPORT                        R6 K9 [Enum.TelemetryStandardizedField.AddOsInfo]
       34 GETIMPORT                        R7 K25 [Enum.TelemetryStandardizedField.AddSessionInfo]
       36 GETIMPORT                        R8 K27 [Enum.TelemetryStandardizedField.AddUniverseId]
       38 SETLIST                          R5 R6 3 [1]
       40 SETTABLEKS                       R5 R4 K1 ["standardizedFields"]
       42 NAMECALL                         R1 R1 K28 ["LogEvent"]
       44 CALL                             R1 3 1
       45 FASTCALL2K                       ASSERT R1 K29 ; [+5]
       47 MOVE                             R3 R1
       48 LOADK                            R4 K29 ["LogEvent rejected EventExampleEvent or its data"]
       49 GETIMPORT                        R2 K13 [assert]
       51 CALL                             R2 2 0
       52 GETUPVAL                         R2 0
       53 GETUPVAL                         R4 3
       54 DUPTABLE                         R5 K2 [{"customFields", "standardizedFields"}]
       55 DUPTABLE                         R6 K32 [{["exampleField"] = "throttled"}]
       56 SETTABLEKS                       R6 R5 K0 ["customFields"]
       58 NEWTABLE                         R6 0 1
       60 GETIMPORT                        R7 K25 [Enum.TelemetryStandardizedField.AddSessionInfo]
       62 SETLIST                          R6 R7 1 [1]
       64 SETTABLEKS                       R6 R5 K1 ["standardizedFields"]
       66 NAMECALL                         R2 R2 K28 ["LogEvent"]
       68 CALL                             R2 3 1
       69 FASTCALL2K                       ASSERT R2 K33 ; [+5]
       71 MOVE                             R4 R2
       72 LOADK                            R5 K33 ["LogEvent rejected ThrottledEventExample or its data"]
       73 GETIMPORT                        R3 K13 [assert]
       75 CALL                             R3 2 0
       76 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["TelemetryService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPTABLE                         R1 K12 [{["eventName"] = "SomeV2CounterChangeMePlease", ["backends"], ["lastUpdated"], ["description"] = "meow meow TODO make this a real example", ["links"] = "https://TODO.meowmeow"}]
        8 NEWTABLE                         R2 0 1
       10 GETIMPORT                        R3 K16 [Enum.TelemetryBackend.Counter]
       12 SETLIST                          R2 R3 1 [1]
       14 SETTABLEKS                       R2 R1 K6 ["backends"]
       16 NEWTABLE                         R2 0 3
       18 LOADN                            R3 2025
       19 LOADN                            R4 10
       20 LOADN                            R5 16
       21 SETLIST                          R2 R3 3 [1]
       23 SETTABLEKS                       R2 R1 K7 ["lastUpdated"]
       25 DUPTABLE                         R2 K18 [{["eventName"] = "SomeEventChangeMePlease", ["backends"], ["lastUpdated"], ["description"] = "meow meow TODO make this a real example", ["links"] = "https://TODO.meowmeow"}]
       26 NEWTABLE                         R3 0 2
       28 GETIMPORT                        R4 K20 [Enum.TelemetryBackend.EventIngest]
       30 GETIMPORT                        R5 K22 [Enum.TelemetryBackend.Points]
       32 SETLIST                          R3 R4 2 [1]
       34 SETTABLEKS                       R3 R2 K6 ["backends"]
       36 NEWTABLE                         R3 0 3
       38 LOADN                            R4 2025
       39 LOADN                            R5 10
       40 LOADN                            R6 16
       41 SETLIST                          R3 R4 3 [1]
       43 SETTABLEKS                       R3 R2 K7 ["lastUpdated"]
       45 DUPTABLE                         R3 K28 [{["eventName"] = "ThrottledEventExample", ["backends"], ["throttlingPercentage"] = 5000, ["lastUpdated"], ["description"] = "Example event with throttling", ["links"] = "https://example.com/throttled-event"}]
       46 NEWTABLE                         R4 0 1
       48 GETIMPORT                        R5 K20 [Enum.TelemetryBackend.EventIngest]
       50 SETLIST                          R4 R5 1 [1]
       52 SETTABLEKS                       R4 R3 K6 ["backends"]
       54 NEWTABLE                         R4 0 3
       56 LOADN                            R5 2026
       57 LOADN                            R6 5
       58 LOADN                            R7 14
       59 SETLIST                          R4 R5 3 [1]
       61 SETTABLEKS                       R4 R3 K7 ["lastUpdated"]
       63 DUPCLOSURE                       R4 K29 [PROTO_0]
       64 CAPTURE                          VAL R0
       65 CAPTURE                          VAL R1
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R3
       68 DUPTABLE                         R5 K31 [{"sendTelemetryExamples"}]
       69 SETTABLEKS                       R4 R5 K30 ["sendTelemetryExamples"]
       71 RETURN                           R5 1
