PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["text"]
        4 JUMPIFEQKS                       R2 K1 [""] ; [+12]
        6 DUPTABLE                         R4 K3 [{["type"] = "text", [2]}]
        7 GETTABLEKS                       R5 R0 K0 ["text"]
        9 SETTABLEKS                       R5 R4 K0 ["text"]
       11 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       13 MOVE                             R3 R1
       14 GETIMPORT                        R2 K6 [table.insert]
       16 CALL                             R2 2 0
       17 GETTABLEKS                       R2 R0 K7 ["additionalPromptText"]
       19 JUMPIFNOT                        R2 ; [+11]
       20 DUPTABLE                         R4 K3 [{["type"] = "text", [2]}]
       21 GETTABLEKS                       R5 R0 K7 ["additionalPromptText"]
       23 SETTABLEKS                       R5 R4 K0 ["text"]
       25 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       27 MOVE                             R3 R1
       28 GETIMPORT                        R2 K6 [table.insert]
       30 CALL                             R2 2 0
       31 GETTABLEKS                       R2 R0 K8 ["images"]
       33 JUMPIFNOT                        R2 ; [+50]
       34 GETTABLEKS                       R2 R0 K8 ["images"]
       36 LOADNIL                          R3
       37 LOADNIL                          R4
       38 FORGPREP                         R2
       39 GETUPVAL                         R7 0
       40 GETTABLEKS                       R7 R7 K9 ["storeImage"]
       42 MOVE                             R8 R6
       43 CALL                             R7 1 1
       44 GETUPVAL                         R8 1
       45 CALL                             R8 0 1
       46 JUMPIF                           R8 ; [+17]
       47 DUPTABLE                         R10 K14 [{["type"] = "image", ["data"], ["mimeType"], ["uri"]}]
       48 GETTABLEKS                       R11 R6 K11 ["data"]
       50 SETTABLEKS                       R11 R10 K11 ["data"]
       52 GETTABLEKS                       R11 R6 K12 ["mimeType"]
       54 SETTABLEKS                       R11 R10 K12 ["mimeType"]
       56 SETTABLEKS                       R7 R10 K13 ["uri"]
       58 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       60 MOVE                             R9 R1
       61 GETIMPORT                        R8 K6 [table.insert]
       63 CALL                             R8 2 0
       64 DUPTABLE                         R10 K3 [{["type"] = "text", [2]}]
       65 GETUPVAL                         R11 2
       66 GETTABLEKS                       R11 R11 K15 ["getSystemReminder"]
       68 LOADK                            R12 K16 ["Attached image URI: %*"]
       69 MOVE                             R14 R7
       70 NAMECALL                         R12 R12 K17 ["format"]
       72 CALL                             R12 2 1
       73 CALL                             R11 1 1
       74 SETTABLEKS                       R11 R10 K0 ["text"]
       76 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       78 MOVE                             R9 R1
       79 GETIMPORT                        R8 K6 [table.insert]
       81 CALL                             R8 2 0
       82 FORGLOOP                         R2 2 ; [-44]
       84 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R6 0
        1 MOVE                             R7 R1
        2 CALL                             R6 1 1
        3 GETUPVAL                         R7 1
        4 CALL                             R7 0 1
        5 GETTABLEKS                       R8 R0 K0 ["getSystemReminders"]
        7 JUMPIFNOT                        R8 ; [+18]
        8 GETTABLEKS                       R8 R0 K0 ["getSystemReminders"]
       10 MOVE                             R9 R3
       11 CALL                             R8 1 3
       12 FORGPREP                         R8
       13 MOVE                             R14 R6
       14 GETUPVAL                         R15 2
       15 GETTABLEKS                       R15 R15 K1 ["buildReminderBlock"]
       17 MOVE                             R16 R12
       18 MOVE                             R17 R7
       19 CALL                             R15 2 -1
       20 FASTCALL                         TABLE_INSERT ; [+2]
       21 GETIMPORT                        R13 K4 [table.insert]
       23 CALL                             R13 -1 0
       24 FORGLOOP                         R8 2 ; [-12]
       26 JUMPIFNOT                        R7 ; [+11]
       27 JUMPIFNOT                        R5 ; [+10]
       28 MOVE                             R9 R6
       29 GETUPVAL                         R10 3
       30 GETTABLEKS                       R10 R10 K5 ["getSelectionResourceBlock"]
       32 MOVE                             R11 R5
       33 CALL                             R10 1 -1
       34 FASTCALL                         TABLE_INSERT ; [+2]
       35 GETIMPORT                        R8 K4 [table.insert]
       37 CALL                             R8 -1 0
       38 JUMPIFNOT                        R7 ; [+6]
       39 GETUPVAL                         R8 2
       40 GETTABLEKS                       R8 R8 K6 ["ensurePromptText"]
       42 MOVE                             R9 R6
       43 CALL                             R8 1 1
       44 MOVE                             R6 R8
       45 DUPTABLE                         R8 K10 [{"sessionId", "prompt", "_meta"}]
       46 SETTABLEKS                       R2 R8 K7 ["sessionId"]
       48 SETTABLEKS                       R6 R8 K8 ["prompt"]
       50 DUPTABLE                         R9 K12 [{"_roblox"}]
       51 DUPTABLE                         R10 K16 [{"providerConfig", "allowedTools", "messageGuid"}]
       52 DUPTABLE                         R11 K20 [{"apiKeys", "selectedModel", "selectedProvider"}]
       53 GETUPVAL                         R13 1
       54 CALL                             R13 0 1
       55 JUMPIF                           R13 ; [+3]
       56 GETUPVAL                         R13 4
       57 CALL                             R13 0 1
       58 JUMPIFNOT                        R13 ; [+2]
       59 LOADNIL                          R12
       60 JUMP                             ; [+2]
       61 GETTABLEKS                       R12 R0 K17 ["apiKeys"]
       63 SETTABLEKS                       R12 R11 K17 ["apiKeys"]
       65 GETTABLEKS                       R12 R0 K18 ["selectedModel"]
       67 SETTABLEKS                       R12 R11 K18 ["selectedModel"]
       69 GETTABLEKS                       R12 R0 K19 ["selectedProvider"]
       71 SETTABLEKS                       R12 R11 K19 ["selectedProvider"]
       73 SETTABLEKS                       R11 R10 K13 ["providerConfig"]
       75 SETTABLEKS                       R3 R10 K14 ["allowedTools"]
       77 SETTABLEKS                       R4 R10 K15 ["messageGuid"]
       79 SETTABLEKS                       R10 R9 K11 ["_roblox"]
       81 SETTABLEKS                       R9 R8 K9 ["_meta"]
       83 RETURN                           R8 1

PROTO_2:
        0 JUMPIFNOTEQKS                    R0 K0 ["end_turn"] ; [+4]
        2 LOADK                            R1 K1 ["message_stop"]
        3 LOADB                            R2 0
        4 RETURN                           R1 2
        5 JUMPIFNOTEQKS                    R0 K2 ["cancelled"] ; [+4]
        7 LOADK                            R1 K3 ["user_cancelled"]
        8 LOADB                            R2 0
        9 RETURN                           R1 2
       10 ORK                              R1 R0 K4 ["unknown_stop_reason"]
       11 GETIMPORT                        R2 K6 [warn]
       13 LOADK                            R3 K7 ["[Assistant][ACP] Unrecognized terminal stop reason: %*"]
       14 MOVE                             R5 R1
       15 NAMECALL                         R3 R3 K8 ["format"]
       17 CALL                             R3 2 1
       18 CALL                             R2 1 0
       19 MOVE                             R2 R1
       20 LOADB                            R3 1
       21 RETURN                           R2 2

PROTO_3:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+4]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["onUserMessageAccepted"]
        5 JUMPIF                           R2 ; [+1]
        6 RETURN                           R0 0
        7 LOADB                            R2 1
        8 SETUPVAL                         R2 0
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K0 ["onUserMessageAccepted"]
       12 MOVE                             R3 R0
       13 MOVE                             R4 R1
       14 CALL                             R2 2 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+6]
        2 GETUPVAL                         R2 1
        3 JUMPIFNOT                        R2 ; [+4]
        4 GETUPVAL                         R2 2
        5 GETTABLEKS                       R2 R2 K0 ["logRequestJourney"]
        7 JUMPIF                           R2 ; [+1]
        8 RETURN                           R0 0
        9 LOADB                            R2 1
       10 SETUPVAL                         R2 0
       11 DUPTABLE                         R2 K9 [{["requestJourneyDuration"], ["requestEndReason"], ["messageGuid"], ["sessionId"], ["threadId"], ["acpSessionId"], ["message"] = ""}]
       12 GETIMPORT                        R4 K12 [os.clock]
       14 CALL                             R4 0 1
       15 GETUPVAL                         R5 3
       16 SUB                              R3 R4 R5
       17 SETTABLEKS                       R3 R2 K1 ["requestJourneyDuration"]
       19 SETTABLEKS                       R0 R2 K2 ["requestEndReason"]
       21 GETUPVAL                         R3 1
       22 SETTABLEKS                       R3 R2 K3 ["messageGuid"]
       24 GETUPVAL                         R4 2
       25 GETTABLEKS                       R4 R4 K13 ["conversationSessionId"]
       27 ORK                              R3 R4 K8 [""]
       28 SETTABLEKS                       R3 R2 K4 ["sessionId"]
       30 GETUPVAL                         R3 2
       31 GETTABLEKS                       R3 R3 K5 ["threadId"]
       33 SETTABLEKS                       R3 R2 K5 ["threadId"]
       35 SETTABLEKS                       R1 R2 K6 ["acpSessionId"]
       37 GETUPVAL                         R3 4
       38 CALL                             R3 0 1
       39 JUMPIFNOT                        R3 ; [+26]
       40 GETUPVAL                         R3 5
       41 GETTABLEKS                       R3 R3 K14 ["FFlagAssistantCreditMeteringTelemetry"]
       43 JUMPIFNOT                        R3 ; [+22]
       44 GETUPVAL                         R3 2
       45 GETTABLEKS                       R3 R3 K15 ["deferCreditMeteringStopReason"]
       47 JUMPIFNOT                        R3 ; [+18]
       48 JUMPIFNOTEQKS                    R0 K16 ["message_stop"] ; [+17]
       50 GETUPVAL                         R3 6
       51 GETTABLEKS                       R3 R3 K17 ["defer"]
       53 DUPTABLE                         R4 K21 [{"data", "messageId", "log"}]
       54 SETTABLEKS                       R2 R4 K18 ["data"]
       56 GETUPVAL                         R5 1
       57 SETTABLEKS                       R5 R4 K19 ["messageId"]
       59 GETUPVAL                         R5 2
       60 GETTABLEKS                       R5 R5 K0 ["logRequestJourney"]
       62 SETTABLEKS                       R5 R4 K20 ["log"]
       64 CALL                             R3 1 0
       65 RETURN                           R0 0
       66 GETUPVAL                         R3 2
       67 GETTABLEKS                       R3 R3 K0 ["logRequestJourney"]
       69 MOVE                             R4 R2
       70 GETUPVAL                         R5 1
       71 CALL                             R3 2 0
       72 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R0 K5 [{"state", "sessionId", "turnId", "messageId", "stopReason"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["state"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["sessionId"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["turnId"]
       10 GETUPVAL                         R1 3
       11 SETTABLEKS                       R1 R0 K3 ["messageId"]
       13 GETUPVAL                         R1 4
       14 SETTABLEKS                       R1 R0 K4 ["stopReason"]
       16 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKS                       R0 K0 ["done"] ; [+7]
        3 GETUPVAL                         R0 0
        4 JUMPIFEQKS                       R0 K1 ["pendingCancel"] ; [+4]
        6 GETUPVAL                         R0 1
        7 JUMPIFNOTEQKNIL                  R0 ; [+2]
        9 RETURN                           R0 0
       10 LOADK                            R0 K1 ["pendingCancel"]
       11 SETUPVAL                         R0 0
       12 GETUPVAL                         R0 2
       13 LOADK                            R1 K2 ["user_cancelled"]
       14 GETUPVAL                         R2 1
       15 CALL                             R0 2 0
       16 GETUPVAL                         R0 3
       17 GETTABLEKS                       R0 R0 K3 ["service"]
       19 DUPTABLE                         R2 K5 [{"sessionId"}]
       20 GETUPVAL                         R3 1
       21 SETTABLEKS                       R3 R2 K4 ["sessionId"]
       23 NAMECALL                         R0 R0 K6 ["cancel"]
       25 CALL                             R0 2 0
       26 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["threadId"]
        7 SETTABLEKS                       R2 R1 K3 ["threadId"]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K4 ["addContent"]
       12 MOVE                             R3 R1
       13 CALL                             R2 1 -1
       14 RETURN                           R2 -1

PROTO_8:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["threadId"]
        7 SETTABLEKS                       R2 R1 K3 ["threadId"]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K4 ["editContent"]
       12 MOVE                             R3 R1
       13 CALL                             R2 1 -1
       14 RETURN                           R2 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["getOrCreateAssistantMessage"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["service"]
        3 GETUPVAL                         R2 1
        4 LOADNIL                          R3
        5 NAMECALL                         R0 R0 K1 ["setClientToolConfirmationHandler"]
        7 CALL                             R0 3 0
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K2 ["unregisterPromptController"]
       11 JUMPIFNOT                        R0 ; [+5]
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K2 ["unregisterPromptController"]
       15 GETUPVAL                         R1 1
       16 CALL                             R0 1 0
       17 GETUPVAL                         R0 2
       18 NAMECALL                         R0 R0 K3 ["endTurn"]
       20 CALL                             R0 1 0
       21 GETUPVAL                         R0 3
       22 JUMPIFNOT                        R0 ; [+4]
       23 GETUPVAL                         R0 3
       24 CALL                             R0 0 0
       25 LOADNIL                          R0
       26 SETUPVAL                         R0 3
       27 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R1 1
        4 SETUPVAL                         R1 0
        5 SETUPVAL                         R0 1
        6 LOADK                            R1 K0 ["done"]
        7 SETUPVAL                         R1 2
        8 GETUPVAL                         R1 3
        9 GETTABLEKS                       R1 R1 K1 ["service"]
       11 GETUPVAL                         R3 4
       12 LOADNIL                          R4
       13 NAMECALL                         R1 R1 K2 ["setClientToolConfirmationHandler"]
       15 CALL                             R1 3 0
       16 GETUPVAL                         R1 3
       17 GETTABLEKS                       R1 R1 K3 ["unregisterPromptController"]
       19 JUMPIFNOT                        R1 ; [+5]
       20 GETUPVAL                         R1 3
       21 GETTABLEKS                       R1 R1 K3 ["unregisterPromptController"]
       23 GETUPVAL                         R2 4
       24 CALL                             R1 1 0
       25 GETUPVAL                         R1 5
       26 NAMECALL                         R1 R1 K4 ["endTurn"]
       28 CALL                             R1 1 0
       29 GETUPVAL                         R1 6
       30 JUMPIFNOT                        R1 ; [+4]
       31 GETUPVAL                         R1 6
       32 CALL                             R1 0 0
       33 LOADNIL                          R1
       34 SETUPVAL                         R1 6
       35 GETUPVAL                         R1 7
       36 MOVE                             R2 R0
       37 CALL                             R1 1 0
       38 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["showError"]
        3 JUMPIFNOT                        R1 ; [+7]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K0 ["showError"]
        7 MOVE                             R2 R0
        8 GETUPVAL                         R3 1
        9 GETUPVAL                         R4 2
       10 CALL                             R1 3 0
       11 GETUPVAL                         R1 3
       12 MOVE                             R2 R0
       13 GETUPVAL                         R3 2
       14 CALL                             R1 2 0
       15 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["sessionUpdate"]
        2 JUMPIFNOTEQKS                    R1 K1 ["state_update"] ; [+130]
        4 GETTABLEKS                       R2 R0 K2 ["state"]
        6 JUMPIFNOTEQKS                    R2 K3 ["running"] ; [+14]
        8 LOADB                            R2 1
        9 SETUPVAL                         R2 0
       10 GETUPVAL                         R2 1
       11 JUMPIFNOT                        R2 ; [+120]
       12 GETUPVAL                         R2 2
       13 JUMPIFEQKS                       R2 K4 ["pendingCancel"] ; [+118]
       15 GETUPVAL                         R2 2
       16 JUMPIFEQKS                       R2 K5 ["done"] ; [+115]
       18 LOADK                            R2 K3 ["running"]
       19 SETUPVAL                         R2 2
       20 RETURN                           R0 0
       21 GETTABLEKS                       R2 R0 K2 ["state"]
       23 JUMPIFNOTEQKS                    R2 K6 ["idle"] ; [+108]
       25 GETUPVAL                         R2 3
       26 JUMPIFNOT                        R2 ; [+10]
       27 GETUPVAL                         R2 4
       28 GETTABLEKS                       R2 R2 K7 ["onAssistantMessageFinished"]
       30 JUMPIFNOT                        R2 ; [+6]
       31 GETUPVAL                         R2 4
       32 GETTABLEKS                       R2 R2 K7 ["onAssistantMessageFinished"]
       34 GETUPVAL                         R3 3
       35 GETUPVAL                         R4 5
       36 CALL                             R2 2 0
       37 GETUPVAL                         R2 6
       38 GETTABLEKS                       R2 R2 K8 ["Engine"]
       40 GETTABLEKS                       R2 R2 K9 ["ErrorTypes"]
       42 GETTABLEKS                       R2 R2 K10 ["handleStopReason"]
       44 GETTABLEKS                       R3 R0 K11 ["stopReason"]
       46 NEWCLOSURE                       R4 P0
       47 CAPTURE                          UPVAL U4
       48 CAPTURE                          UPVAL U3
       49 CAPTURE                          UPVAL U5
       50 CAPTURE                          UPVAL U7
       51 CALL                             R2 2 1
       52 JUMPIF                           R2 ; [+39]
       53 GETTABLEKS                       R5 R0 K11 ["stopReason"]
       55 JUMPIFNOTEQKS                    R5 K12 ["end_turn"] ; [+4]
       57 LOADK                            R3 K13 ["message_stop"]
       58 LOADB                            R4 0
       59 JUMP                             ; [+16]
       60 JUMPIFNOTEQKS                    R5 K14 ["cancelled"] ; [+4]
       62 LOADK                            R3 K15 ["user_cancelled"]
       63 LOADB                            R4 0
       64 JUMP                             ; [+11]
       65 ORK                              R6 R5 K16 ["unknown_stop_reason"]
       66 GETIMPORT                        R7 K18 [warn]
       68 LOADK                            R8 K19 ["[Assistant][ACP] Unrecognized terminal stop reason: %*"]
       69 MOVE                             R10 R6
       70 NAMECALL                         R8 R8 K20 ["format"]
       72 CALL                             R8 2 1
       73 CALL                             R7 1 0
       74 MOVE                             R3 R6
       75 LOADB                            R4 1
       76 JUMPIFNOT                        R4 ; [+11]
       77 GETUPVAL                         R5 4
       78 GETTABLEKS                       R5 R5 K21 ["showError"]
       80 JUMPIFNOT                        R5 ; [+7]
       81 GETUPVAL                         R5 4
       82 GETTABLEKS                       R5 R5 K21 ["showError"]
       84 LOADK                            R6 K22 ["client_error"]
       85 GETUPVAL                         R7 3
       86 GETUPVAL                         R8 5
       87 CALL                             R5 3 0
       88 GETUPVAL                         R5 7
       89 MOVE                             R6 R3
       90 GETUPVAL                         R7 5
       91 CALL                             R5 2 0
       92 GETTABLEKS                       R3 R0 K11 ["stopReason"]
       94 GETUPVAL                         R4 8
       95 JUMPIFNOT                        R4 ; [+1]
       96 RETURN                           R0 0
       97 LOADB                            R4 1
       98 SETUPVAL                         R4 8
       99 SETUPVAL                         R3 9
      100 LOADK                            R4 K5 ["done"]
      101 SETUPVAL                         R4 2
      102 GETUPVAL                         R4 4
      103 GETTABLEKS                       R4 R4 K23 ["service"]
      105 GETUPVAL                         R6 5
      106 LOADNIL                          R7
      107 NAMECALL                         R4 R4 K24 ["setClientToolConfirmationHandler"]
      109 CALL                             R4 3 0
      110 GETUPVAL                         R4 4
      111 GETTABLEKS                       R4 R4 K25 ["unregisterPromptController"]
      113 JUMPIFNOT                        R4 ; [+5]
      114 GETUPVAL                         R4 4
      115 GETTABLEKS                       R4 R4 K25 ["unregisterPromptController"]
      117 GETUPVAL                         R5 5
      118 CALL                             R4 1 0
      119 GETUPVAL                         R4 10
      120 NAMECALL                         R4 R4 K26 ["endTurn"]
      122 CALL                             R4 1 0
      123 GETUPVAL                         R4 11
      124 JUMPIFNOT                        R4 ; [+4]
      125 GETUPVAL                         R4 11
      126 CALL                             R4 0 0
      127 LOADNIL                          R4
      128 SETUPVAL                         R4 11
      129 GETUPVAL                         R4 12
      130 MOVE                             R5 R3
      131 CALL                             R4 1 0
      132 RETURN                           R0 0
      133 GETUPVAL                         R2 2
      134 JUMPIFNOTEQKS                    R2 K27 ["pendingAccept"] ; [+81]
      136 JUMPIFNOTEQKS                    R1 K28 ["user_message"] ; [+66]
      138 GETTABLEKS                       R2 R0 K29 ["messageId"]
      140 SETUPVAL                         R2 13
      141 GETTABLEKS                       R2 R0 K30 ["_meta"]
      143 JUMPIFNOT                        R2 ; [+4]
      144 GETTABLEKS                       R2 R0 K30 ["_meta"]
      146 GETTABLEKS                       R2 R2 K31 ["_roblox"]
      148 FASTCALL1                        TYPEOF R2 ; [+3]
      149 MOVE                             R4 R2
      150 GETIMPORT                        R3 K33 [typeof]
      152 CALL                             R3 1 1
      153 JUMPIFNOTEQKS                    R3 K34 ["table"] ; [+12]
      155 GETTABLEKS                       R4 R2 K35 ["turnId"]
      157 FASTCALL1                        TYPEOF R4 ; [+2]
      158 GETIMPORT                        R3 K33 [typeof]
      160 CALL                             R3 1 1
      161 JUMPIFNOTEQKS                    R3 K36 ["number"] ; [+4]
      163 GETTABLEKS                       R3 R2 K35 ["turnId"]
      165 SETUPVAL                         R3 14
      166 LOADB                            R3 1
      167 SETUPVAL                         R3 1
      168 GETUPVAL                         R3 0
      169 JUMPIFNOT                        R3 ; [+2]
      170 LOADK                            R3 K3 ["running"]
      171 SETUPVAL                         R3 2
      172 GETUPVAL                         R3 15
      173 GETTABLEKS                       R3 R3 K37 ["FFlagAssistantPromptModeratedError"]
      175 JUMPIFNOT                        R3 ; [+5]
      176 GETUPVAL                         R3 10
      177 NAMECALL                         R3 R3 K38 ["getOrCreateAssistantMessage"]
      179 CALL                             R3 1 0
      180 RETURN                           R0 0
      181 GETUPVAL                         R3 10
      182 NAMECALL                         R3 R3 K38 ["getOrCreateAssistantMessage"]
      184 CALL                             R3 1 1
      185 SETUPVAL                         R3 3
      186 GETUPVAL                         R4 5
      187 GETUPVAL                         R5 16
      188 JUMPIF                           R5 ; [+13]
      189 GETUPVAL                         R5 4
      190 GETTABLEKS                       R5 R5 K39 ["onUserMessageAccepted"]
      192 JUMPIF                           R5 ; [+1]
      193 RETURN                           R0 0
      194 LOADB                            R5 1
      195 SETUPVAL                         R5 16
      196 GETUPVAL                         R5 4
      197 GETTABLEKS                       R5 R5 K39 ["onUserMessageAccepted"]
      199 MOVE                             R6 R3
      200 MOVE                             R7 R4
      201 CALL                             R5 2 0
      202 RETURN                           R0 0
      203 GETIMPORT                        R2 K18 [warn]
      205 LOADK                            R3 K40 ["[Assistant][ACP] Ignoring session/update before user_message accept: %*"]
      206 FASTCALL1                        TOSTRING R1 ; [+3]
      207 MOVE                             R6 R1
      208 GETIMPORT                        R5 K42 [tostring]
      210 CALL                             R5 1 1
      211 NAMECALL                         R3 R3 K20 ["format"]
      213 CALL                             R3 2 1
      214 CALL                             R2 1 0
      215 RETURN                           R0 0
      216 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolveAllowedTools"]
        3 JUMPIFNOT                        R3 ; [+23]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["resolveAllowedTools"]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["assistantMode"]
       10 GETUPVAL                         R4 1
       11 CALL                             R4 0 1
       12 JUMPIF                           R4 ; [+12]
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K2 ["selectedProvider"]
       16 GETUPVAL                         R6 2
       17 GETTABLEKS                       R6 R6 K3 ["LLMProviderTypes"]
       19 GETTABLEKS                       R6 R6 K4 ["Studio"]
       21 JUMPIFEQ                         R5 R6 ; [+2]
       23 LOADB                            R4 0 +1
       24 LOADB                            R4 1
       25 CALL                             R2 2 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R2
       28 GETUPVAL                         R3 0
       29 GETTABLEKS                       R3 R3 K5 ["sessionMonitor"]
       31 LOADB                            R4 1
       32 GETUPVAL                         R5 3
       33 GETTABLEKS                       R5 R5 K6 ["userMessageAlreadyRendered"]
       35 JUMPIFEQKB                       R5 TRUE ; [+8]
       37 GETUPVAL                         R5 3
       38 GETTABLEKS                       R5 R5 K7 ["retry"]
       40 JUMPIFEQKB                       R5 TRUE ; [+2]
       42 LOADB                            R4 0 +1
       43 LOADB                            R4 1
       44 DUPTABLE                         R7 K9 [{"suppressUserMessageEcho"}]
       45 SETTABLEKS                       R4 R7 K8 ["suppressUserMessageEcho"]
       47 NAMECALL                         R5 R3 K10 ["beginTurn"]
       49 CALL                             R5 2 0
       50 JUMPIFNOT                        R4 ; [+3]
       51 NAMECALL                         R5 R3 K11 ["getOrCreateAssistantMessage"]
       53 CALL                             R5 1 0
       54 GETUPVAL                         R5 0
       55 GETTABLEKS                       R5 R5 K12 ["service"]
       57 GETUPVAL                         R7 0
       58 GETTABLEKS                       R7 R7 K13 ["threadId"]
       60 GETUPVAL                         R8 0
       61 GETTABLEKS                       R8 R8 K14 ["acpSessionId"]
       63 NAMECALL                         R5 R5 K15 ["getOrCreateSessionForThread"]
       65 CALL                             R5 3 1
       66 NAMECALL                         R5 R5 K16 ["await"]
       68 CALL                             R5 1 2
       69 JUMPIF                           R5 ; [+17]
       70 LOADK                            R7 K17 ["done"]
       71 SETUPVAL                         R7 4
       72 NAMECALL                         R7 R3 K18 ["endTurn"]
       74 CALL                             R7 1 0
       75 MOVE                             R7 R1
       76 LOADK                            R8 K19 ["failed to resolve sessionId: %*"]
       77 FASTCALL1                        TOSTRING R6 ; [+3]
       78 MOVE                             R11 R6
       79 GETIMPORT                        R10 K21 [tostring]
       81 CALL                             R10 1 1
       82 NAMECALL                         R8 R8 K22 ["format"]
       84 CALL                             R8 2 1
       85 CALL                             R7 1 0
       86 RETURN                           R0 0
       87 GETUPVAL                         R8 1
       88 CALL                             R8 0 1
       89 JUMPIFNOT                        R8 ; [+9]
       90 GETUPVAL                         R8 0
       91 GETTABLEKS                       R8 R8 K23 ["getSelectionContext"]
       93 JUMPIFNOT                        R8 ; [+5]
       94 GETUPVAL                         R7 0
       95 GETTABLEKS                       R7 R7 K23 ["getSelectionContext"]
       97 CALL                             R7 0 1
       98 JUMP                             ; [+1]
       99 LOADNIL                          R7
      100 SETUPVAL                         R6 5
      101 GETUPVAL                         R8 0
      102 GETTABLEKS                       R8 R8 K12 ["service"]
      104 MOVE                             R10 R6
      105 DUPTABLE                         R11 K25 [{"sessionId", "threadId", "acpSessionId", "assistantMode"}]
      106 GETUPVAL                         R12 0
      107 GETTABLEKS                       R12 R12 K26 ["conversationSessionId"]
      109 SETTABLEKS                       R12 R11 K24 ["sessionId"]
      111 GETUPVAL                         R12 0
      112 GETTABLEKS                       R12 R12 K13 ["threadId"]
      114 SETTABLEKS                       R12 R11 K13 ["threadId"]
      116 SETTABLEKS                       R6 R11 K14 ["acpSessionId"]
      118 GETUPVAL                         R12 0
      119 GETTABLEKS                       R12 R12 K1 ["assistantMode"]
      121 SETTABLEKS                       R12 R11 K1 ["assistantMode"]
      123 NAMECALL                         R8 R8 K27 ["setSessionToolCallMeta"]
      125 CALL                             R8 3 0
      126 GETUPVAL                         R8 0
      127 GETTABLEKS                       R8 R8 K14 ["acpSessionId"]
      129 JUMPIFNOTEQKNIL                  R8 ; [+10]
      131 GETUPVAL                         R8 0
      132 GETTABLEKS                       R8 R8 K28 ["setAcpSessionId"]
      134 JUMPIFNOT                        R8 ; [+5]
      135 GETUPVAL                         R8 0
      136 GETTABLEKS                       R8 R8 K28 ["setAcpSessionId"]
      138 MOVE                             R9 R6
      139 CALL                             R8 1 0
      140 GETUPVAL                         R8 0
      141 GETTABLEKS                       R8 R8 K29 ["registerPromptController"]
      143 JUMPIFNOT                        R8 ; [+6]
      144 GETUPVAL                         R8 0
      145 GETTABLEKS                       R8 R8 K29 ["registerPromptController"]
      147 MOVE                             R9 R6
      148 GETUPVAL                         R10 6
      149 CALL                             R8 2 0
      150 MOVE                             R10 R6
      151 NAMECALL                         R8 R3 K30 ["attachSession"]
      153 CALL                             R8 2 0
      154 GETUPVAL                         R8 0
      155 GETTABLEKS                       R8 R8 K12 ["service"]
      157 MOVE                             R10 R6
      158 GETUPVAL                         R11 7
      159 GETTABLEKS                       R11 R11 K31 ["create"]
      161 DUPTABLE                         R12 K35 [{"addContent", "editContent", "getMessageId"}]
      162 NEWCLOSURE                       R13 P0
      163 CAPTURE                          UPVAL U0
      164 SETTABLEKS                       R13 R12 K32 ["addContent"]
      166 NEWCLOSURE                       R13 P1
      167 CAPTURE                          UPVAL U0
      168 SETTABLEKS                       R13 R12 K33 ["editContent"]
      170 NEWCLOSURE                       R13 P2
      171 CAPTURE                          VAL R3
      172 SETTABLEKS                       R13 R12 K34 ["getMessageId"]
      174 CALL                             R11 1 -1
      175 NAMECALL                         R8 R8 K36 ["setClientToolConfirmationHandler"]
      177 CALL                             R8 -1 0
      178 LOADB                            R8 0
      179 LOADB                            R9 0
      180 LOADB                            R10 0
      181 LOADNIL                          R11
      182 NEWCLOSURE                       R12 P3
      183 CAPTURE                          UPVAL U0
      184 CAPTURE                          VAL R6
      185 CAPTURE                          VAL R3
      186 CAPTURE                          REF R11
      187 NEWCLOSURE                       R13 P4
      188 CAPTURE                          REF R10
      189 CAPTURE                          UPVAL U8
      190 CAPTURE                          UPVAL U4
      191 CAPTURE                          UPVAL U0
      192 CAPTURE                          VAL R6
      193 CAPTURE                          VAL R3
      194 CAPTURE                          REF R11
      195 CAPTURE                          VAL R0
      196 GETUPVAL                         R14 9
      197 GETTABLEKS                       R14 R14 K37 ["FFlagAssistantPromptModeratedError"]
      199 JUMPIFNOT                        R14 ; [+24]
      200 NAMECALL                         R14 R3 K11 ["getOrCreateAssistantMessage"]
      202 CALL                             R14 1 1
      203 SETUPVAL                         R14 10
      204 GETUPVAL                         R15 10
      205 FASTCALL1                        ASSERT R15 ; [+2]
      206 GETIMPORT                        R14 K39 [assert]
      208 CALL                             R14 1 1
      209 GETUPVAL                         R15 11
      210 JUMPIF                           R15 ; [+13]
      211 GETUPVAL                         R15 0
      212 GETTABLEKS                       R15 R15 K40 ["onUserMessageAccepted"]
      214 JUMPIF                           R15 ; [+1]
      215 JUMP                             ; [+8]
      216 LOADB                            R15 1
      217 SETUPVAL                         R15 11
      218 GETUPVAL                         R15 0
      219 GETTABLEKS                       R15 R15 K40 ["onUserMessageAccepted"]
      221 MOVE                             R16 R14
      222 MOVE                             R17 R6
      223 CALL                             R15 2 0
      224 NEWCLOSURE                       R16 P5
      225 CAPTURE                          REF R9
      226 CAPTURE                          REF R8
      227 CAPTURE                          UPVAL U4
      228 CAPTURE                          UPVAL U10
      229 CAPTURE                          UPVAL U0
      230 CAPTURE                          VAL R6
      231 CAPTURE                          UPVAL U12
      232 CAPTURE                          UPVAL U13
      233 CAPTURE                          REF R10
      234 CAPTURE                          UPVAL U8
      235 CAPTURE                          VAL R3
      236 CAPTURE                          REF R11
      237 CAPTURE                          VAL R0
      238 CAPTURE                          UPVAL U14
      239 CAPTURE                          UPVAL U15
      240 CAPTURE                          UPVAL U9
      241 CAPTURE                          UPVAL U11
      242 NAMECALL                         R14 R3 K41 ["observeUpdates"]
      244 CALL                             R14 2 1
      245 MOVE                             R11 R14
      246 GETUPVAL                         R14 16
      247 GETUPVAL                         R15 0
      248 GETUPVAL                         R16 3
      249 MOVE                             R17 R6
      250 MOVE                             R18 R2
      251 GETUPVAL                         R19 10
      252 MOVE                             R20 R7
      253 CALL                             R14 6 1
      254 GETUPVAL                         R15 0
      255 GETTABLEKS                       R15 R15 K12 ["service"]
      257 MOVE                             R17 R14
      258 NAMECALL                         R15 R15 K42 ["prompt"]
      260 CALL                             R15 2 1
      261 NAMECALL                         R15 R15 K16 ["await"]
      263 CALL                             R15 1 2
      264 JUMPIF                           R15 ; [+49]
      265 JUMPIF                           R10 ; [+48]
      266 GETUPVAL                         R17 9
      267 GETTABLEKS                       R17 R17 K37 ["FFlagAssistantPromptModeratedError"]
      269 JUMPIFNOT                        R17 ; [+14]
      270 GETUPVAL                         R17 13
      271 GETUPVAL                         R19 0
      272 GETTABLEKS                       R19 R19 K43 ["getPromptErrorType"]
      274 JUMPIFNOT                        R19 ; [+6]
      275 GETUPVAL                         R18 0
      276 GETTABLEKS                       R18 R18 K43 ["getPromptErrorType"]
      278 MOVE                             R19 R16
      279 CALL                             R18 1 1
      280 JUMP                             ; [+1]
      281 LOADK                            R18 K44 ["request_failed"]
      282 MOVE                             R19 R6
      283 CALL                             R17 2 0
      284 LOADB                            R10 1
      285 LOADK                            R17 K17 ["done"]
      286 SETUPVAL                         R17 4
      287 GETUPVAL                         R17 0
      288 GETTABLEKS                       R17 R17 K12 ["service"]
      290 MOVE                             R19 R6
      291 LOADNIL                          R20
      292 NAMECALL                         R17 R17 K36 ["setClientToolConfirmationHandler"]
      294 CALL                             R17 3 0
      295 GETUPVAL                         R17 0
      296 GETTABLEKS                       R17 R17 K45 ["unregisterPromptController"]
      298 JUMPIFNOT                        R17 ; [+5]
      299 GETUPVAL                         R17 0
      300 GETTABLEKS                       R17 R17 K45 ["unregisterPromptController"]
      302 MOVE                             R18 R6
      303 CALL                             R17 1 0
      304 NAMECALL                         R17 R3 K18 ["endTurn"]
      306 CALL                             R17 1 0
      307 JUMPIFNOT                        R11 ; [+3]
      308 MOVE                             R17 R11
      309 CALL                             R17 0 0
      310 LOADNIL                          R11
      311 MOVE                             R17 R1
      312 MOVE                             R18 R16
      313 CALL                             R17 1 0
      314 CLOSEUPVALS                      R8
      315 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_16:
        0 GETIMPORT                        R2 K2 [os.clock]
        2 CALL                             R2 0 1
        3 LOADK                            R3 K3 ["pendingAccept"]
        4 LOADNIL                          R4
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 LOADNIL                          R7
        8 LOADNIL                          R8
        9 LOADB                            R9 0
       10 LOADB                            R10 0
       11 NEWCLOSURE                       R11 P0
       12 CAPTURE                          REF R9
       13 CAPTURE                          VAL R0
       14 NEWCLOSURE                       R12 P1
       15 CAPTURE                          REF R10
       16 CAPTURE                          REF R8
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R2
       19 CAPTURE                          UPVAL U0
       20 CAPTURE                          UPVAL U1
       21 CAPTURE                          UPVAL U2
       22 NEWCLOSURE                       R13 P2
       23 CAPTURE                          REF R3
       24 CAPTURE                          REF R4
       25 CAPTURE                          REF R5
       26 CAPTURE                          REF R6
       27 CAPTURE                          REF R7
       28 NEWCLOSURE                       R14 P3
       29 CAPTURE                          REF R3
       30 CAPTURE                          REF R4
       31 CAPTURE                          VAL R12
       32 CAPTURE                          VAL R0
       33 DUPTABLE                         R15 K6 [{"cancelSessionPrompt", "getStateOfSessionPrompt"}]
       34 SETTABLEKS                       R14 R15 K4 ["cancelSessionPrompt"]
       36 SETTABLEKS                       R13 R15 K5 ["getStateOfSessionPrompt"]
       38 GETUPVAL                         R16 3
       39 GETTABLEKS                       R16 R16 K7 ["new"]
       41 NEWCLOSURE                       R17 P4
       42 CAPTURE                          VAL R0
       43 CAPTURE                          UPVAL U4
       44 CAPTURE                          UPVAL U5
       45 CAPTURE                          VAL R1
       46 CAPTURE                          REF R3
       47 CAPTURE                          REF R4
       48 CAPTURE                          VAL R15
       49 CAPTURE                          UPVAL U6
       50 CAPTURE                          REF R7
       51 CAPTURE                          UPVAL U1
       52 CAPTURE                          REF R8
       53 CAPTURE                          REF R9
       54 CAPTURE                          UPVAL U7
       55 CAPTURE                          VAL R12
       56 CAPTURE                          REF R6
       57 CAPTURE                          REF R5
       58 CAPTURE                          UPVAL U8
       59 CALL                             R16 1 1
       60 DUPTABLE                         R17 K10 [{"promise", "cancelSessionPrompt", "getStateOfSessionPrompt", "getRequestMessageId"}]
       61 SETTABLEKS                       R16 R17 K8 ["promise"]
       63 SETTABLEKS                       R14 R17 K4 ["cancelSessionPrompt"]
       65 SETTABLEKS                       R13 R17 K5 ["getStateOfSessionPrompt"]
       67 NEWCLOSURE                       R18 P5
       68 CAPTURE                          REF R8
       69 SETTABLEKS                       R18 R17 K9 ["getRequestMessageId"]
       71 CLOSEUPVALS                      R3
       72 RETURN                           R17 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K1 [script]
       11 GETTABLEKS                       R2 R2 K6 ["Parent"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K6 ["Parent"]
       20 GETTABLEKS                       R3 R3 K7 ["AcpSessionMonitor"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Parent"]
       27 GETTABLEKS                       R4 R4 K8 ["AssistantHarness"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETIMPORT                        R5 K1 [script]
       34 GETTABLEKS                       R5 R5 K6 ["Parent"]
       36 GETTABLEKS                       R5 R5 K9 ["ClientToolConfirmation"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K10 ["Flags"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K11 ["Util"]
       48 GETTABLEKS                       R7 R7 K12 ["ImageContentStore"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K6 ["Parent"]
       55 GETTABLEKS                       R8 R8 K13 ["Promise"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K14 ["Types"]
       62 CALL                             R8 1 1
       63 GETIMPORT                        R9 K5 [require]
       65 GETIMPORT                        R10 K1 [script]
       67 GETTABLEKS                       R10 R10 K6 ["Parent"]
       69 GETTABLEKS                       R10 R10 K15 ["sendMessageViaServiceHelpers"]
       71 CALL                             R9 1 1
       72 GETIMPORT                        R10 K5 [require]
       74 GETTABLEKS                       R11 R0 K16 ["FlagUtils"]
       76 GETTABLEKS                       R11 R11 K17 ["getIsAssistantBuildParityUX"]
       78 CALL                             R10 1 1
       79 GETTABLEKS                       R10 R10 K18 ["get"]
       81 GETIMPORT                        R11 K5 [require]
       83 GETTABLEKS                       R12 R0 K16 ["FlagUtils"]
       85 GETTABLEKS                       R12 R12 K19 ["getIsAssistantUseRemoteService"]
       87 CALL                             R11 1 1
       88 GETTABLEKS                       R11 R11 K18 ["get"]
       90 GETIMPORT                        R12 K5 [require]
       92 GETTABLEKS                       R13 R0 K16 ["FlagUtils"]
       94 GETTABLEKS                       R13 R13 K20 ["getIsCreditMeteringEnabled"]
       96 CALL                             R12 1 1
       97 GETIMPORT                        R13 K5 [require]
       99 GETTABLEKS                       R14 R0 K11 ["Util"]
      101 GETTABLEKS                       R14 R14 K21 ["pendingCreditMeteringJourney"]
      103 CALL                             R13 1 1
      104 DUPCLOSURE                       R14 K22 [PROTO_0]
      105 CAPTURE                          VAL R6
      106 CAPTURE                          VAL R11
      107 CAPTURE                          VAL R8
      108 DUPCLOSURE                       R15 K23 [PROTO_1]
      109 CAPTURE                          VAL R14
      110 CAPTURE                          VAL R11
      111 CAPTURE                          VAL R9
      112 CAPTURE                          VAL R8
      113 CAPTURE                          VAL R10
      114 DUPCLOSURE                       R16 K24 [PROTO_2]
      115 DUPCLOSURE                       R17 K25 [PROTO_16]
      116 CAPTURE                          VAL R12
      117 CAPTURE                          VAL R5
      118 CAPTURE                          VAL R13
      119 CAPTURE                          VAL R7
      120 CAPTURE                          VAL R11
      121 CAPTURE                          VAL R8
      122 CAPTURE                          VAL R4
      123 CAPTURE                          VAL R3
      124 CAPTURE                          VAL R15
      125 RETURN                           R17 1
