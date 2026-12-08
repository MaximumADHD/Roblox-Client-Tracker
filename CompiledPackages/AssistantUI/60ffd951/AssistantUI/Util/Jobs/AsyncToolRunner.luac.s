PROTO_0:
        0 NEWTABLE                         R0 0 0
        2 GETIMPORT                        R1 K2 [string.split]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["FStringAssistantJobRunTools"]
        7 LOADK                            R3 K4 [","]
        8 CALL                             R1 2 1
        9 MOVE                             R2 R1
       10 LOADNIL                          R3
       11 LOADNIL                          R4
       12 FORGPREP                         R2
       13 LOADB                            R7 1
       14 SETTABLE                         R7 R0 R6
       15 FORGLOOP                         R2 2 ; [-3]
       17 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFEQKB                       R2 TRUE ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["name"]
        3 GETTABLE                         R1 R2 R3
        4 JUMPIF                           R1 ; [+1]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 DUPTABLE                         R3 K3 [{[1] = "async", ["schema"]}]
        9 DUPTABLE                         R4 K7 [{["type"] = "boolean", ["description"]}]
       10 GETIMPORT                        R5 K10 [table.concat]
       12 NEWTABLE                         R6 0 4
       14 LOADK                            R7 K11 ["Run this tool asynchronously and return immediately with a jobId, without blocking on completion."]
       15 LOADK                            R8 K12 ["Use this when you want to kick off the work (e.g. several generations at once, or when the user does not need to wait for the result) and continue with other tasks."]
       16 LOADK                            R9 K13 ["The tool runs in the background and updates its own UI. Poll the returned jobId with the %* tool only when you actually need the final result."]
       17 GETUPVAL                         R11 2
       18 GETTABLEKS                       R11 R11 K14 ["JobWait"]
       20 NAMECALL                         R9 R9 K15 ["format"]
       22 CALL                             R9 2 1
       23 LOADK                            R10 K16 ["If you DO need the result before proceeding, omit this argument (or set it false) and call the tool normally."]
       24 SETLIST                          R6 R7 4 [1]
       26 LOADK                            R7 K17 [" "]
       27 CALL                             R5 2 1
       28 SETTABLEKS                       R5 R4 K6 ["description"]
       30 SETTABLEKS                       R4 R3 K2 ["schema"]
       32 CALL                             R1 2 -1
       33 RETURN                           R1 -1

PROTO_3:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_4:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIF                           R1 ; [+2]
        3 NEWTABLE                         R1 0 0
        5 GETUPVAL                         R2 2
        6 GETUPVAL                         R3 3
        7 CALL                             R0 3 -1
        8 RETURN                           R0 -1

PROTO_6:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R0 K1 [pcall]
        8 CALL                             R0 1 2
        9 LOADNIL                          R2
       10 JUMPIFNOT                        R0 ; [+2]
       11 MOVE                             R2 R1
       12 JUMP                             ; [+18]
       13 GETUPVAL                         R3 4
       14 CALL                             R3 0 1
       15 FASTCALL1                        TOSTRING R1 ; [+3]
       16 MOVE                             R6 R1
       17 GETIMPORT                        R5 K3 [tostring]
       19 CALL                             R5 1 1
       20 NAMECALL                         R3 R3 K4 ["addText"]
       22 CALL                             R3 2 1
       23 LOADB                            R5 1
       24 NAMECALL                         R3 R3 K5 ["setError"]
       26 CALL                             R3 2 1
       27 NAMECALL                         R3 R3 K6 ["build"]
       29 CALL                             R3 1 1
       30 MOVE                             R2 R3
       31 LOADNIL                          R3
       32 GETUPVAL                         R4 5
       33 GETTABLEKS                       R4 R4 K7 ["aborted"]
       35 JUMPIFNOT                        R4 ; [+4]
       36 GETUPVAL                         R4 6
       37 GETTABLEKS                       R3 R4 K8 ["Cancelled"]
       39 JUMP                             ; [+11]
       40 JUMPIFNOT                        R0 ; [+3]
       41 GETTABLEKS                       R4 R2 K9 ["isError"]
       43 JUMPIFNOT                        R4 ; [+4]
       44 GETUPVAL                         R4 6
       45 GETTABLEKS                       R3 R4 K10 ["Failed"]
       47 JUMP                             ; [+3]
       48 GETUPVAL                         R4 6
       49 GETTABLEKS                       R3 R4 K11 ["Completed"]
       51 GETUPVAL                         R4 7
       52 GETTABLEKS                       R4 R4 K12 ["updateJob"]
       54 GETUPVAL                         R5 8
       55 DUPTABLE                         R6 K15 [{"status", "toolResult"}]
       56 SETTABLEKS                       R3 R6 K13 ["status"]
       58 SETTABLEKS                       R2 R6 K14 ["toolResult"]
       60 CALL                             R4 2 0
       61 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["args"]
        2 JUMPIFNOT                        R1 ; [+4]
        3 GETTABLEKS                       R2 R1 K1 ["async"]
        5 JUMPIFEQKB                       R2 TRUE ; [+3]
        7 LOADNIL                          R2
        8 RETURN                           R2 1
        9 GETTABLEKS                       R2 R0 K2 ["toolName"]
       11 GETUPVAL                         R4 0
       12 GETTABLE                         R3 R4 R2
       13 JUMPIF                           R3 ; [+2]
       14 LOADNIL                          R3
       15 RETURN                           R3 1
       16 GETTABLEKS                       R3 R0 K3 ["handler"]
       18 GETTABLEKS                       R4 R0 K4 ["meta"]
       20 GETTABLEKS                       R5 R0 K5 ["extra"]
       22 GETUPVAL                         R6 1
       23 LOADB                            R8 0
       24 NAMECALL                         R6 R6 K6 ["GenerateGUID"]
       26 CALL                             R6 2 1
       27 GETUPVAL                         R7 2
       28 GETTABLEKS                       R7 R7 K7 ["setJob"]
       30 MOVE                             R8 R6
       31 DUPTABLE                         R9 K15 [{["jobId"], ["status"], ["toolName"], ["threadId"], ["inSession"] = True, ["isThirdPartyRequest"], ["clientName"]}]
       32 SETTABLEKS                       R6 R9 K8 ["jobId"]
       34 GETUPVAL                         R10 3
       35 GETTABLEKS                       R10 R10 K16 ["Running"]
       37 SETTABLEKS                       R10 R9 K9 ["status"]
       39 SETTABLEKS                       R2 R9 K2 ["toolName"]
       41 JUMPIFNOT                        R4 ; [+3]
       42 GETTABLEKS                       R10 R4 K10 ["threadId"]
       44 JUMP                             ; [+1]
       45 LOADNIL                          R10
       46 SETTABLEKS                       R10 R9 K10 ["threadId"]
       48 GETUPVAL                         R11 4
       49 GETTABLEKS                       R11 R11 K17 ["FFlagAssistantDisablePersistExternalJobsViaMcp"]
       51 JUMPIF                           R11 ; [+10]
       52 LOADB                            R10 0
       53 JUMPIFEQKNIL                     R4 ; [+9]
       55 GETTABLEKS                       R11 R4 K13 ["isThirdPartyRequest"]
       57 JUMPIFEQKB                       R11 TRUE ; [+2]
       59 LOADB                            R10 0 +1
       60 LOADB                            R10 1
       61 JUMP                             ; [+1]
       62 LOADNIL                          R10
       63 SETTABLEKS                       R10 R9 K13 ["isThirdPartyRequest"]
       65 GETUPVAL                         R11 4
       66 GETTABLEKS                       R11 R11 K17 ["FFlagAssistantDisablePersistExternalJobsViaMcp"]
       68 JUMPIF                           R11 ; [+13]
       69 JUMPIFEQKNIL                     R4 ; [+12]
       71 GETTABLEKS                       R12 R4 K18 ["client_name"]
       73 FASTCALL1                        TYPEOF R12 ; [+2]
       74 GETIMPORT                        R11 K20 [typeof]
       76 CALL                             R11 1 1
       77 JUMPIFNOTEQKS                    R11 K21 ["string"] ; [+4]
       79 GETTABLEKS                       R10 R4 K18 ["client_name"]
       81 JUMP                             ; [+1]
       82 LOADNIL                          R10
       83 SETTABLEKS                       R10 R9 K14 ["clientName"]
       85 CALL                             R7 2 0
       86 GETUPVAL                         R7 2
       87 GETTABLEKS                       R7 R7 K22 ["getOrCreateController"]
       89 MOVE                             R8 R6
       90 CALL                             R7 1 1
       91 GETIMPORT                        R8 K25 [table.clone]
       93 MOVE                             R9 R5
       94 JUMPIF                           R9 ; [+2]
       95 NEWTABLE                         R9 0 0
       97 CALL                             R8 1 1
       98 SETTABLEKS                       R7 R8 K26 ["signal"]
      100 DUPCLOSURE                       R9 K27 [PROTO_3]
      101 SETTABLEKS                       R9 R8 K28 ["sendProgress"]
      103 DUPCLOSURE                       R9 K29 [PROTO_4]
      104 SETTABLEKS                       R9 R8 K30 ["sendNotification"]
      106 GETIMPORT                        R9 K33 [task.spawn]
      108 NEWCLOSURE                       R10 P2
      109 CAPTURE                          VAL R3
      110 CAPTURE                          VAL R1
      111 CAPTURE                          VAL R4
      112 CAPTURE                          VAL R8
      113 CAPTURE                          UPVAL U5
      114 CAPTURE                          VAL R7
      115 CAPTURE                          UPVAL U3
      116 CAPTURE                          UPVAL U2
      117 CAPTURE                          VAL R6
      118 CALL                             R9 1 0
      119 GETUPVAL                         R9 2
      120 GETTABLEKS                       R9 R9 K34 ["getJob"]
      122 MOVE                             R10 R6
      123 CALL                             R9 1 1
      124 JUMPIFNOT                        R9 ; [+3]
      125 GETTABLEKS                       R10 R9 K9 ["status"]
      127 JUMP                             ; [+3]
      128 GETUPVAL                         R10 3
      129 GETTABLEKS                       R10 R10 K16 ["Running"]
      131 MOVE                             R11 R9
      132 JUMPIFNOT                        R11 ; [+5]
      133 GETUPVAL                         R11 2
      134 GETTABLEKS                       R11 R11 K35 ["isTerminal"]
      136 MOVE                             R12 R10
      137 CALL                             R11 1 1
      138 JUMPIFNOT                        R11 ; [+6]
      139 GETUPVAL                         R12 2
      140 GETTABLEKS                       R12 R12 K36 ["updateJob"]
      142 MOVE                             R13 R6
      143 DUPTABLE                         R14 K38 [{["resultPersisted"] = True}]
      144 CALL                             R12 2 0
      145 DUPTABLE                         R12 K40 [{"jobId", "status", "jobResult"}]
      146 SETTABLEKS                       R6 R12 K8 ["jobId"]
      148 SETTABLEKS                       R10 R12 K9 ["status"]
      150 JUMPIFNOT                        R11 ; [+4]
      151 JUMPIFNOT                        R9 ; [+3]
      152 GETTABLEKS                       R13 R9 K41 ["toolResult"]
      154 JUMP                             ; [+1]
      155 LOADNIL                          R13
      156 SETTABLEKS                       R13 R12 K39 ["jobResult"]
      158 GETUPVAL                         R13 5
      159 CALL                             R13 0 1
      160 GETUPVAL                         R15 1
      161 MOVE                             R17 R12
      162 NAMECALL                         R15 R15 K42 ["JSONEncode"]
      164 CALL                             R15 2 -1
      165 NAMECALL                         R13 R13 K43 ["addText"]
      167 CALL                             R13 -1 1
      168 MOVE                             R15 R12
      169 NAMECALL                         R13 R13 K44 ["setStructuredContent"]
      171 CALL                             R13 2 1
      172 NAMECALL                         R13 R13 K45 ["build"]
      174 CALL                             R13 1 -1
      175 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETTABLEKS                       R2 R0 K8 ["Parent"]
       15 GETIMPORT                        R3 K10 [require]
       17 GETTABLEKS                       R4 R2 K11 ["ModelContextProtocol"]
       19 CALL                             R3 1 1
       20 GETIMPORT                        R4 K10 [require]
       22 GETTABLEKS                       R5 R0 K12 ["Flags"]
       24 CALL                             R4 1 1
       25 GETIMPORT                        R5 K10 [require]
       27 GETTABLEKS                       R6 R0 K13 ["Util"]
       29 GETTABLEKS                       R6 R6 K14 ["Jobs"]
       31 GETTABLEKS                       R6 R6 K15 ["JobStore"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K10 [require]
       36 GETTABLEKS                       R7 R0 K16 ["Tools"]
       38 GETTABLEKS                       R7 R7 K17 ["ToolTypes"]
       40 CALL                             R6 1 1
       41 GETIMPORT                        R7 K10 [require]
       43 GETTABLEKS                       R8 R0 K13 ["Util"]
       45 GETTABLEKS                       R8 R8 K18 ["patchToolDefinition"]
       47 CALL                             R7 1 1
       48 GETTABLEKS                       R8 R6 K19 ["ToolNames"]
       50 GETTABLEKS                       R9 R5 K20 ["JobStatus"]
       52 GETTABLEKS                       R10 R3 K13 ["Util"]
       54 GETTABLEKS                       R10 R10 K21 ["ToolResult"]
       56 NEWTABLE                         R11 0 0
       58 GETIMPORT                        R12 K24 [string.split]
       60 GETTABLEKS                       R13 R4 K25 ["FStringAssistantJobRunTools"]
       62 LOADK                            R14 K26 [","]
       63 CALL                             R12 2 1
       64 MOVE                             R13 R12
       65 LOADNIL                          R14
       66 LOADNIL                          R15
       67 FORGPREP                         R13
       68 LOADB                            R18 1
       69 SETTABLE                         R18 R11 R17
       70 FORGLOOP                         R13 2 ; [-3]
       72 NEWTABLE                         R12 4 0
       74 LOADK                            R13 K27 ["async"]
       75 SETTABLEKS                       R13 R12 K28 ["ASYNC_ARG"]
       77 DUPCLOSURE                       R13 K29 [PROTO_1]
       78 CAPTURE                          VAL R11
       79 SETTABLEKS                       R13 R12 K30 ["isAllowed"]
       81 DUPCLOSURE                       R13 K31 [PROTO_2]
       82 CAPTURE                          VAL R11
       83 CAPTURE                          VAL R7
       84 CAPTURE                          VAL R8
       85 SETTABLEKS                       R13 R12 K32 ["patchDefinitionWithAsyncArg"]
       87 DUPCLOSURE                       R13 K33 [PROTO_7]
       88 CAPTURE                          VAL R11
       89 CAPTURE                          VAL R1
       90 CAPTURE                          VAL R5
       91 CAPTURE                          VAL R9
       92 CAPTURE                          VAL R4
       93 CAPTURE                          VAL R10
       94 SETTABLEKS                       R13 R12 K34 ["tryRunAsync"]
       96 RETURN                           R12 1
