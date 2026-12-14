PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K2 [{"standardizedFields", "customFields"}]
        3 NEWTABLE                         R4 0 1
        5 GETIMPORT                        R5 K6 [Enum.TelemetryStandardizedField.AddSessionInfo]
        7 SETLIST                          R4 R5 1 [1]
        9 SETTABLEKS                       R4 R3 K0 ["standardizedFields"]
       11 DUPTABLE                         R4 K9 [{["source"] = "TelemetryExample"}]
       12 SETTABLEKS                       R4 R3 K1 ["customFields"]
       14 NAMECALL                         R0 R0 K10 ["LogEvent"]
       16 CALL                             R0 3 1
       17 JUMPIF                           R0 ; [+10]
       18 GETIMPORT                        R1 K12 [warn]
       20 LOADK                            R2 K13 ["TelemetryService rejected %*"]
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K14 ["eventName"]
       24 NAMECALL                         R2 R2 K15 ["format"]
       26 CALL                             R2 2 1
       27 CALL                             R1 1 0
       28 GETUPVAL                         R1 2
       29 MOVE                             R2 R0
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useContext"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["useState"]
        8 LOADNIL                          R2
        9 CALL                             R1 1 2
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K2 ["useCallback"]
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R2
       17 NEWTABLE                         R5 0 1
       19 MOVE                             R6 R0
       20 SETLIST                          R5 R6 1 [1]
       22 CALL                             R3 2 1
       23 JUMPIFNOTEQKNIL                  R1 ; [+3]
       25 LOADK                            R4 K3 ["No event sent yet"]
       26 JUMP                             ; [+4]
       27 JUMPIFNOT                        R1 ; [+2]
       28 LOADK                            R4 K4 ["Event sent"]
       29 JUMP                             ; [+1]
       30 LOADK                            R4 K5 ["Event rejected, see the Output window"]
       31 GETUPVAL                         R5 0
       32 GETTABLEKS                       R5 R5 K6 ["createElement"]
       34 GETUPVAL                         R6 3
       35 DUPTABLE                         R7 K9 [{["tag"] = "col gap-small auto-xy"}]
       36 DUPTABLE                         R8 K12 [{"Button", "Status"}]
       37 GETUPVAL                         R9 0
       38 GETTABLEKS                       R9 R9 K6 ["createElement"]
       40 GETUPVAL                         R10 4
       41 DUPTABLE                         R11 K21 [{["text"] = "Send an event", ["onActivated"], ["variant"], ["LayoutOrder"] = 1, ["testId"] = "--telemetry-example-button"}]
       42 SETTABLEKS                       R3 R11 K15 ["onActivated"]
       44 GETUPVAL                         R12 5
       45 GETTABLEKS                       R12 R12 K22 ["Standard"]
       47 SETTABLEKS                       R12 R11 K16 ["variant"]
       49 CALL                             R9 2 1
       50 SETTABLEKS                       R9 R8 K10 ["Button"]
       52 GETUPVAL                         R9 0
       53 GETTABLEKS                       R9 R9 K6 ["createElement"]
       55 GETUPVAL                         R10 6
       56 DUPTABLE                         R11 K27 [{["Text"], ["tag"] = "auto-xy content-default", ["LayoutOrder"] = 2, ["testId"] = "--telemetry-example-status"}]
       57 SETTABLEKS                       R4 R11 K23 ["Text"]
       59 CALL                             R9 2 1
       60 SETTABLEKS                       R9 R8 K11 ["Status"]
       62 CALL                             R5 3 -1
       63 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K10 ["View"]
       30 GETTABLEKS                       R5 R2 K11 ["Text"]
       32 GETTABLEKS                       R6 R2 K12 ["Button"]
       34 GETTABLEKS                       R7 R2 K13 ["Enums"]
       36 GETTABLEKS                       R7 R7 K14 ["ButtonVariant"]
       38 GETTABLEKS                       R8 R3 K15 ["Contexts"]
       40 GETTABLEKS                       R8 R8 K16 ["TelemetryServiceContext"]
       42 DUPTABLE                         R9 K25 [{["eventName"] = "SuperTemplateExampleButtonClicked", ["backends"], ["lastUpdated"], ["description"] = "The user clicked TelemetryExample's button in SuperTemplate.", ["links"] = "https://roblox.atlassian.net/wiki/spaces/Client/pages/1538701118/RobloxTelemetry+Game+Engine+Telemetry+Roblox"}]
       43 NEWTABLE                         R10 0 1
       45 GETIMPORT                        R11 K29 [Enum.TelemetryBackend.EventIngest]
       47 SETLIST                          R10 R11 1 [1]
       49 SETTABLEKS                       R10 R9 K19 ["backends"]
       51 NEWTABLE                         R10 0 3
       53 LOADN                            R11 2026
       54 LOADN                            R12 11
       55 LOADN                            R13 18
       56 SETLIST                          R10 R11 3 [1]
       58 SETTABLEKS                       R10 R9 K20 ["lastUpdated"]
       60 DUPCLOSURE                       R10 K30 [PROTO_1]
       61 CAPTURE                          VAL R1
       62 CAPTURE                          VAL R8
       63 CAPTURE                          VAL R9
       64 CAPTURE                          VAL R4
       65 CAPTURE                          VAL R6
       66 CAPTURE                          VAL R7
       67 CAPTURE                          VAL R5
       68 RETURN                           R10 1
