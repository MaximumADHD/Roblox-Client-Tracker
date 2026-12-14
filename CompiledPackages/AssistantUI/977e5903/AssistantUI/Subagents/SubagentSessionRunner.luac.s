PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["type"]
        2 JUMPIFNOTEQKS                    R1 K1 ["text"] ; [+14]
        4 GETUPVAL                         R1 0
        5 LOADK                            R2 K2 [""]
        6 SETTABLEKS                       R2 R1 K3 ["finalText"]
        8 GETUPVAL                         R1 1
        9 LOADB                            R3 0
       10 NAMECALL                         R1 R1 K4 ["GenerateGUID"]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R2 2
       14 JUMPIFNOT                        R2 ; [+1]
       15 SETUPVAL                         R1 3
       16 RETURN                           R1 1
       17 GETTABLEKS                       R1 R0 K0 ["type"]
       19 JUMPIFNOTEQKS                    R1 K5 ["tool_use"] ; [+7]
       21 GETUPVAL                         R1 1
       22 LOADB                            R3 0
       23 NAMECALL                         R1 R1 K4 ["GenerateGUID"]
       25 CALL                             R1 2 -1
       26 RETURN                           R1 -1
       27 LOADNIL                          R1
       28 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R3 R1 K0 ["type"]
        2 JUMPIFNOTEQKS                    R3 K1 ["text_delta"] ; [+23]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R4 R1 K2 ["text"]
        7 SETTABLEKS                       R4 R3 K3 ["finalText"]
        9 GETUPVAL                         R3 1
       10 JUMPIFNOT                        R3 ; [+15]
       11 GETUPVAL                         R3 2
       12 JUMPIFNOT                        R3 ; [+13]
       13 GETUPVAL                         R3 3
       14 GETTABLEKS                       R3 R3 K4 ["fireTextDelta"]
       16 GETUPVAL                         R4 4
       17 DUPTABLE                         R5 K6 [{"textContentId", "text"}]
       18 GETUPVAL                         R6 2
       19 SETTABLEKS                       R6 R5 K5 ["textContentId"]
       21 GETTABLEKS                       R6 R1 K2 ["text"]
       23 SETTABLEKS                       R6 R5 K2 ["text"]
       25 CALL                             R3 2 0
       26 RETURN                           R0 0

PROTO_3:
        0 LOADNIL                          R1
        1 SETUPVAL                         R1 0
        2 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+18]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["fireToolStart"]
        5 GETUPVAL                         R4 2
        6 DUPTABLE                         R5 K4 [{"toolUseId", "toolName", "input"}]
        7 GETTABLEKS                       R6 R1 K5 ["id"]
        9 SETTABLEKS                       R6 R5 K1 ["toolUseId"]
       11 GETTABLEKS                       R6 R1 K6 ["name"]
       13 SETTABLEKS                       R6 R5 K2 ["toolName"]
       15 GETTABLEKS                       R6 R1 K3 ["input"]
       17 SETTABLEKS                       R6 R5 K3 ["input"]
       19 CALL                             R3 2 0
       20 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+16]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["fireToolComplete"]
        5 GETUPVAL                         R4 2
        6 DUPTABLE                         R5 K4 [{"toolUseId", "toolName", "toolResult"}]
        7 GETTABLEKS                       R6 R1 K5 ["id"]
        9 SETTABLEKS                       R6 R5 K1 ["toolUseId"]
       11 GETTABLEKS                       R6 R1 K6 ["name"]
       13 SETTABLEKS                       R6 R5 K2 ["toolName"]
       15 SETTABLEKS                       R1 R5 K3 ["toolResult"]
       17 CALL                             R3 2 0
       18 GETUPVAL                         R3 3
       19 GETTABLEKS                       R3 R3 K7 ["get"]
       21 CALL                             R3 0 1
       22 GETTABLEKS                       R3 R3 K8 ["EventLogger"]
       24 GETTABLEKS                       R3 R3 K9 ["logToolEnded"]
       26 DUPTABLE                         R4 K22 [{["messageGuid"], ["toolId"], ["toolName"], ["startTime"], ["startTimeAfterConfirmation"], ["endTime"], ["isError"], ["isSlashCommand"] = False, ["toolResultContent"], ["currentSubagent"], ["parentMessageGuid"], ["parentToolId"]}]
       27 GETUPVAL                         R5 4
       28 GETTABLEKS                       R5 R5 K10 ["messageGuid"]
       30 SETTABLEKS                       R5 R4 K10 ["messageGuid"]
       32 GETTABLEKS                       R5 R1 K5 ["id"]
       34 SETTABLEKS                       R5 R4 K11 ["toolId"]
       36 GETTABLEKS                       R5 R1 K6 ["name"]
       38 SETTABLEKS                       R5 R4 K2 ["toolName"]
       40 GETTABLEKS                       R5 R1 K12 ["startTime"]
       42 SETTABLEKS                       R5 R4 K12 ["startTime"]
       44 GETTABLEKS                       R5 R1 K13 ["startTimeAfterConfirmation"]
       46 SETTABLEKS                       R5 R4 K13 ["startTimeAfterConfirmation"]
       48 GETUPVAL                         R5 5
       49 GETTABLEKS                       R5 R5 K23 ["getTimestampMilliseconds"]
       51 CALL                             R5 0 1
       52 SETTABLEKS                       R5 R4 K14 ["endTime"]
       54 GETTABLEKS                       R5 R1 K15 ["isError"]
       56 SETTABLEKS                       R5 R4 K15 ["isError"]
       58 GETTABLEKS                       R5 R1 K24 ["content"]
       60 SETTABLEKS                       R5 R4 K18 ["toolResultContent"]
       62 GETUPVAL                         R5 4
       63 GETTABLEKS                       R5 R5 K25 ["subagentName"]
       65 SETTABLEKS                       R5 R4 K19 ["currentSubagent"]
       67 GETUPVAL                         R5 4
       68 GETTABLEKS                       R5 R5 K20 ["parentMessageGuid"]
       70 SETTABLEKS                       R5 R4 K20 ["parentMessageGuid"]
       72 GETUPVAL                         R5 4
       73 GETTABLEKS                       R5 R5 K21 ["parentToolId"]
       75 SETTABLEKS                       R5 R4 K21 ["parentToolId"]
       77 CALL                             R3 1 0
       78 RETURN                           R0 0

PROTO_6:
        0 LOADB                            R2 1
        1 RETURN                           R2 1

PROTO_7:
        0 LOADNIL                          R1
        1 RETURN                           R1 1

PROTO_8:
        0 JUMPIFNOTEQKNIL                  R1 ; [+2]
        2 LOADB                            R3 0 +1
        3 LOADB                            R3 1
        4 LOADNIL                          R4
        5 DUPTABLE                         R5 K8 [{"onNewMessage", "onContentStart", "onContentDelta", "onContentFinished", "onPreExecuteToolUse", "onToolResult", "checkToolConfirmationRequestAsync", "getToolCallOptions"}]
        6 DUPCLOSURE                       R6 K9 [PROTO_0]
        7 SETTABLEKS                       R6 R5 K0 ["onNewMessage"]
        9 NEWCLOSURE                       R6 P1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          VAL R3
       13 CAPTURE                          REF R4
       14 SETTABLEKS                       R6 R5 K1 ["onContentStart"]
       16 NEWCLOSURE                       R6 P2
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R3
       19 CAPTURE                          REF R4
       20 CAPTURE                          UPVAL U1
       21 CAPTURE                          VAL R1
       22 SETTABLEKS                       R6 R5 K2 ["onContentDelta"]
       24 NEWCLOSURE                       R6 P3
       25 CAPTURE                          REF R4
       26 SETTABLEKS                       R6 R5 K3 ["onContentFinished"]
       28 NEWCLOSURE                       R6 P4
       29 CAPTURE                          VAL R3
       30 CAPTURE                          UPVAL U1
       31 CAPTURE                          VAL R1
       32 SETTABLEKS                       R6 R5 K4 ["onPreExecuteToolUse"]
       34 NEWCLOSURE                       R6 P5
       35 CAPTURE                          VAL R3
       36 CAPTURE                          UPVAL U1
       37 CAPTURE                          VAL R1
       38 CAPTURE                          UPVAL U2
       39 CAPTURE                          VAL R2
       40 CAPTURE                          UPVAL U3
       41 SETTABLEKS                       R6 R5 K5 ["onToolResult"]
       43 DUPCLOSURE                       R6 K10 [PROTO_6]
       44 SETTABLEKS                       R6 R5 K6 ["checkToolConfirmationRequestAsync"]
       46 DUPCLOSURE                       R6 K11 [PROTO_7]
       47 SETTABLEKS                       R6 R5 K7 ["getToolCallOptions"]
       49 CLOSEUPVALS                      R4
       50 RETURN                           R5 1

PROTO_9:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFEQKS                       R3 K2 ["table"] ; [+2]
        7 RETURN                           R0 0
        8 GETIMPORT                        R3 K5 [string.format]
       10 LOADK                            R4 K6 ["[Tool budget: %d of %d tool calls used."]
       11 MOVE                             R5 R1
       12 MOVE                             R6 R2
       13 CALL                             R3 3 1
       14 JUMPIFNOTLE                      R2 R1 ; [+5]
       16 MOVE                             R4 R3
       17 LOADK                            R5 K7 [" You have reached your limit. STOP calling tools now and write your final summary immediately.]"]
       18 CONCAT                           R3 R4 R5
       19 JUMP                             ; [+15]
       20 SUB                              R4 R2 R1
       21 LOADN                            R5 5
       22 JUMPIFNOTLE                      R4 R5 ; [+9]
       24 MOVE                             R4 R3
       25 GETIMPORT                        R5 K5 [string.format]
       27 LOADK                            R6 K8 [" Only %d left -- begin wrapping up now and prepare your final summary.]"]
       28 SUB                              R7 R2 R1
       29 CALL                             R5 2 1
       30 CONCAT                           R3 R4 R5
       31 JUMP                             ; [+3]
       32 MOVE                             R4 R3
       33 LOADK                            R5 K9 ["]"]
       34 CONCAT                           R3 R4 R5
       35 GETTABLEKS                       R5 R0 K10 ["content"]
       37 FASTCALL1                        TYPE R5 ; [+2]
       38 GETIMPORT                        R4 K1 [type]
       40 CALL                             R4 1 1
       41 JUMPIFEQKS                       R4 K2 ["table"] ; [+5]
       43 NEWTABLE                         R4 0 0
       45 SETTABLEKS                       R4 R0 K10 ["content"]
       47 GETTABLEKS                       R5 R0 K10 ["content"]
       49 DUPTABLE                         R6 K12 [{[1] = "text", ["text"]}]
       50 SETTABLEKS                       R3 R6 K11 ["text"]
       52 FASTCALL2                        TABLE_INSERT R5 R6 ; [+3]
       54 GETIMPORT                        R4 K14 [table.insert]
       56 CALL                             R4 2 0
       57 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["name"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["arguments"]
        7 CALL                             R0 2 -1
        8 RETURN                           R0 -1

PROTO_11:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R2 K1 [pcall]
        6 CALL                             R2 1 2
        7 JUMPIFNOT                        R2 ; [+25]
        8 GETUPVAL                         R4 2
        9 JUMPIFNOT                        R4 ; [+19]
       10 GETUPVAL                         R4 2
       11 GETTABLEKS                       R4 R4 K2 ["budget"]
       13 JUMPIFNOT                        R4 ; [+15]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R5 R4 K3 ["used"]
       17 ADDK                             R5 R5 K4 [1]
       18 SETTABLEKS                       R5 R4 K3 ["used"]
       20 GETUPVAL                         R4 3
       21 MOVE                             R5 R3
       22 GETUPVAL                         R6 2
       23 GETTABLEKS                       R6 R6 K3 ["used"]
       25 GETUPVAL                         R7 2
       26 GETTABLEKS                       R7 R7 K2 ["budget"]
       28 CALL                             R4 3 0
       29 MOVE                             R4 R0
       30 MOVE                             R5 R3
       31 CALL                             R4 1 0
       32 RETURN                           R0 0
       33 MOVE                             R4 R1
       34 MOVE                             R5 R3
       35 CALL                             R4 1 0
       36 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1

PROTO_13:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          UPVAL U1
        5 RETURN                           R2 1

PROTO_14:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [tostring]
        4 CALL                             R1 1 1
        5 SETUPVAL                         R1 0
        6 GETUPVAL                         R1 1
        7 JUMPIF                           R1 ; [+6]
        8 LOADB                            R1 1
        9 SETUPVAL                         R1 1
       10 GETUPVAL                         R1 2
       11 NAMECALL                         R1 R1 K2 ["Fire"]
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Fire"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_16:
        0 JUMPIFNOT                        R0 ; [+9]
        1 GETUPVAL                         R1 0
        2 JUMPIF                           R1 ; [+7]
        3 LOADB                            R1 1
        4 SETUPVAL                         R1 0
        5 GETIMPORT                        R1 K2 [task.defer]
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U1
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_17:
        0 RETURN                           R0 0

PROTO_18:
        0 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+8]
        4 LOADB                            R0 1
        5 SETUPVAL                         R0 1
        6 LOADK                            R0 K0 ["cancelled"]
        7 SETUPVAL                         R0 2
        8 GETUPVAL                         R0 3
        9 NAMECALL                         R0 R0 K1 ["Fire"]
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_20:
        0 GETTABLEKS                       R2 R0 K0 ["definition"]
        2 DUPTABLE                         R3 K4 [{["used"] = 0, ["budget"]}]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K5 ["getToolBudget"]
        6 GETTABLEKS                       R5 R2 K6 ["maxToolCalls"]
        8 CALL                             R4 1 1
        9 SETTABLEKS                       R4 R3 K3 ["budget"]
       11 DUPTABLE                         R4 K9 [{["finalText"] = ""}]
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K10 ["new"]
       15 CALL                             R5 0 1
       16 LOADB                            R6 0
       17 LOADNIL                          R7
       18 GETUPVAL                         R8 2
       19 LOADB                            R10 0
       20 NAMECALL                         R8 R8 K11 ["GenerateGUID"]
       22 CALL                             R8 2 1
       23 GETUPVAL                         R9 2
       24 LOADB                            R11 0
       25 NAMECALL                         R9 R9 K11 ["GenerateGUID"]
       27 CALL                             R9 2 1
       28 GETUPVAL                         R10 2
       29 LOADB                            R12 0
       30 NAMECALL                         R10 R10 K11 ["GenerateGUID"]
       32 CALL                             R10 2 1
       33 GETUPVAL                         R11 2
       34 LOADB                            R13 0
       35 NAMECALL                         R11 R11 K11 ["GenerateGUID"]
       37 CALL                             R11 2 1
       38 GETUPVAL                         R12 3
       39 MOVE                             R13 R4
       40 GETTABLEKS                       R14 R0 K12 ["contentId"]
       42 DUPTABLE                         R15 K18 [{"subagentName", "messageGuid", "sessionId", "parentMessageGuid", "parentToolId"}]
       43 GETTABLEKS                       R16 R2 K19 ["name"]
       45 SETTABLEKS                       R16 R15 K13 ["subagentName"]
       47 SETTABLEKS                       R8 R15 K14 ["messageGuid"]
       49 SETTABLEKS                       R9 R15 K15 ["sessionId"]
       51 GETTABLEKS                       R16 R0 K16 ["parentMessageGuid"]
       53 SETTABLEKS                       R16 R15 K16 ["parentMessageGuid"]
       55 GETTABLEKS                       R16 R0 K17 ["parentToolId"]
       57 SETTABLEKS                       R16 R15 K17 ["parentToolId"]
       59 CALL                             R12 3 1
       60 GETTABLEKS                       R13 R0 K20 ["prompt"]
       62 GETTABLEKS                       R14 R0 K0 ["definition"]
       64 GETTABLEKS                       R14 R14 K21 ["acceptsContext"]
       66 JUMPIFNOT                        R14 ; [+13]
       67 GETUPVAL                         R14 4
       68 GETTABLEKS                       R14 R14 K22 ["FFlagAssistantPlaytestContext"]
       70 JUMPIFNOT                        R14 ; [+9]
       71 GETUPVAL                         R14 5
       72 GETTABLEKS                       R14 R14 K23 ["buildUserMessage"]
       74 GETTABLEKS                       R15 R0 K20 ["prompt"]
       76 GETTABLEKS                       R16 R0 K24 ["context"]
       78 CALL                             R14 2 1
       79 MOVE                             R13 R14
       80 GETTABLEKS                       R15 R2 K25 ["getContext"]
       82 JUMPIFNOT                        R15 ; [+4]
       83 GETTABLEKS                       R14 R2 K25 ["getContext"]
       85 CALL                             R14 0 1
       86 JUMP                             ; [+1]
       87 LOADNIL                          R14
       88 JUMPIFNOT                        R14 ; [+6]
       89 JUMPIFEQKS                       R14 K8 [""] ; [+5]
       91 MOVE                             R15 R14
       92 LOADK                            R16 K26 ["\n\n"]
       93 MOVE                             R17 R13
       94 CONCAT                           R13 R15 R17
       95 LOADB                            R15 0
       96 GETTABLEKS                       R16 R2 K27 ["acceptsPlaceContext"]
       98 JUMPIFNOTEQKB                    R16 TRUE ; [+4]
      100 GETUPVAL                         R15 4
      101 GETTABLEKS                       R15 R15 K28 ["FFlagAssistantPlaytestKGEnabled"]
      103 NEWTABLE                         R16 0 1
      105 DUPTABLE                         R17 K32 [{["role"] = "user", ["content"]}]
      106 NEWTABLE                         R18 0 1
      108 DUPTABLE                         R19 K35 [{["type"] = "text", ["text"]}]
      109 SETTABLEKS                       R13 R19 K34 ["text"]
      111 SETLIST                          R18 R19 1 [1]
      113 SETTABLEKS                       R18 R17 K31 ["content"]
      115 SETLIST                          R16 R17 1 [1]
      117 DUPTABLE                         R17 K59 [{["showError"], ["requestLLM"], ["setInputEnabled"], ["onToolCall"], ["observer"], ["setModelQuality"], ["onPacketReceived"], ["maxToolCalls"], ["timeoutMs"], ["messageGuid"], ["conversationSessionId"], ["threadId"], ["systemMessage"], ["initialMessages"], ["requestStartTime"], ["tools"], ["apiKeys"] = , ["selectedModel"], ["conversationUrl"], ["isSubagent"] = True, ["currentSubagent"], ["acceptsPlaceContext"], ["parentMessageGuid"], ["parentToolId"], ["messageId"], ["logRequestStop"]}]
      118 NEWCLOSURE                       R18 P0
      119 CAPTURE                          REF R7
      120 CAPTURE                          REF R6
      121 CAPTURE                          VAL R5
      122 SETTABLEKS                       R18 R17 K36 ["showError"]
      124 GETTABLEKS                       R18 R0 K37 ["requestLLM"]
      126 SETTABLEKS                       R18 R17 K37 ["requestLLM"]
      128 NEWCLOSURE                       R18 P1
      129 CAPTURE                          REF R6
      130 CAPTURE                          VAL R5
      131 SETTABLEKS                       R18 R17 K38 ["setInputEnabled"]
      133 GETTABLEKS                       R19 R0 K60 ["callTool"]
      135 NEWCLOSURE                       R18 P2
      136 CAPTURE                          UPVAL U6
      137 CAPTURE                          VAL R19
      138 CAPTURE                          VAL R3
      139 CAPTURE                          UPVAL U7
      140 SETTABLEKS                       R18 R17 K39 ["onToolCall"]
      142 SETTABLEKS                       R12 R17 K40 ["observer"]
      144 DUPCLOSURE                       R18 K61 [PROTO_17]
      145 SETTABLEKS                       R18 R17 K41 ["setModelQuality"]
      147 GETTABLEKS                       R18 R0 K42 ["onPacketReceived"]
      149 SETTABLEKS                       R18 R17 K42 ["onPacketReceived"]
      151 GETTABLEKS                       R18 R2 K6 ["maxToolCalls"]
      153 SETTABLEKS                       R18 R17 K6 ["maxToolCalls"]
      155 GETUPVAL                         R18 4
      156 GETTABLEKS                       R18 R18 K62 ["FIntAssistantProcessEventTimeoutMS"]
      158 SETTABLEKS                       R18 R17 K43 ["timeoutMs"]
      160 SETTABLEKS                       R8 R17 K14 ["messageGuid"]
      162 SETTABLEKS                       R9 R17 K44 ["conversationSessionId"]
      164 SETTABLEKS                       R10 R17 K45 ["threadId"]
      166 GETTABLEKS                       R18 R2 K46 ["systemMessage"]
      168 SETTABLEKS                       R18 R17 K46 ["systemMessage"]
      170 SETTABLEKS                       R16 R17 K47 ["initialMessages"]
      172 GETIMPORT                        R18 K65 [os.clock]
      174 CALL                             R18 0 1
      175 SETTABLEKS                       R18 R17 K48 ["requestStartTime"]
      177 GETTABLEKS                       R18 R0 K66 ["formattedTools"]
      179 SETTABLEKS                       R18 R17 K49 ["tools"]
      181 GETTABLEKS                       R18 R2 K67 ["model"]
      183 SETTABLEKS                       R18 R17 K52 ["selectedModel"]
      185 GETTABLEKS                       R18 R2 K53 ["conversationUrl"]
      187 SETTABLEKS                       R18 R17 K53 ["conversationUrl"]
      189 GETTABLEKS                       R18 R2 K19 ["name"]
      191 SETTABLEKS                       R18 R17 K56 ["currentSubagent"]
      193 SETTABLEKS                       R15 R17 K27 ["acceptsPlaceContext"]
      195 GETTABLEKS                       R18 R0 K16 ["parentMessageGuid"]
      197 SETTABLEKS                       R18 R17 K16 ["parentMessageGuid"]
      199 GETTABLEKS                       R18 R0 K17 ["parentToolId"]
      201 SETTABLEKS                       R18 R17 K17 ["parentToolId"]
      203 SETTABLEKS                       R11 R17 K57 ["messageId"]
      205 DUPCLOSURE                       R18 K68 [PROTO_18]
      206 SETTABLEKS                       R18 R17 K58 ["logRequestStop"]
      208 GETUPVAL                         R18 8
      209 GETTABLEKS                       R18 R18 K69 ["createProcessEventHandler"]
      211 CALL                             R18 0 3
      212 JUMPIFNOT                        R1 ; [+7]
      213 NEWCLOSURE                       R21 P5
      214 CAPTURE                          VAL R20
      215 CAPTURE                          REF R6
      216 CAPTURE                          REF R7
      217 CAPTURE                          VAL R5
      218 SETTABLEKS                       R21 R1 K70 ["cancel"]
      220 MOVE                             R21 R19
      221 MOVE                             R22 R17
      222 CALL                             R21 1 1
      223 DUPTABLE                         R22 K76 [{["threadId"], ["messages"], ["tools"], ["system"], ["messageGuid"], ["isFirstMessage"] = True, ["isAgenticMode"] = False, ["selectedModel"], ["conversationUrl"], ["isSubagent"], ["acceptsPlaceContext"]}]
      224 SETTABLEKS                       R10 R22 K45 ["threadId"]
      226 SETTABLEKS                       R16 R22 K71 ["messages"]
      228 GETTABLEKS                       R23 R0 K66 ["formattedTools"]
      230 SETTABLEKS                       R23 R22 K49 ["tools"]
      232 GETTABLEKS                       R23 R2 K46 ["systemMessage"]
      234 SETTABLEKS                       R23 R22 K72 ["system"]
      236 SETTABLEKS                       R8 R22 K14 ["messageGuid"]
      238 GETTABLEKS                       R23 R2 K67 ["model"]
      240 SETTABLEKS                       R23 R22 K52 ["selectedModel"]
      242 GETTABLEKS                       R23 R2 K53 ["conversationUrl"]
      244 SETTABLEKS                       R23 R22 K53 ["conversationUrl"]
      246 GETTABLEKS                       R24 R0 K54 ["isSubagent"]
      248 JUMPIFEQKNIL                     R24 ; [+4]
      250 GETTABLEKS                       R23 R0 K54 ["isSubagent"]
      252 JUMP                             ; [+1]
      253 LOADB                            R23 1
      254 SETTABLEKS                       R23 R22 K54 ["isSubagent"]
      256 SETTABLEKS                       R15 R22 K27 ["acceptsPlaceContext"]
      258 GETTABLEKS                       R23 R0 K37 ["requestLLM"]
      260 MOVE                             R24 R22
      261 GETTABLEKS                       R25 R21 K77 ["processEvent"]
      263 CALL                             R23 2 0
      264 JUMPIF                           R6 ; [+3]
      265 NAMECALL                         R23 R5 K78 ["Wait"]
      267 CALL                             R23 1 0
      268 MOVE                             R23 R20
      269 CALL                             R23 0 0
      270 GETTABLEKS                       R23 R0 K12 ["contentId"]
      272 JUMPIFNOT                        R23 ; [+6]
      273 GETUPVAL                         R23 9
      274 GETTABLEKS                       R23 R23 K79 ["cleanup"]
      276 GETTABLEKS                       R24 R0 K12 ["contentId"]
      278 CALL                             R23 1 0
      279 DUPTABLE                         R23 K82 [{"finalAnswer", "error"}]
      280 GETTABLEKS                       R25 R4 K7 ["finalText"]
      282 JUMPIFEQKS                       R25 K8 [""] ; [+4]
      284 GETTABLEKS                       R24 R4 K7 ["finalText"]
      286 JUMP                             ; [+1]
      287 LOADK                            R24 K83 ["Empty result from subagent."]
      288 SETTABLEKS                       R24 R23 K80 ["finalAnswer"]
      290 SETTABLEKS                       R7 R23 K81 ["error"]
      292 CLOSEUPVALS                      R6
      293 RETURN                           R23 1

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
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Parent"]
       17 GETTABLEKS                       R3 R3 K11 ["AssistantHarness"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K12 ["Guest"]
       24 GETTABLEKS                       R4 R4 K13 ["Environment"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K14 ["Flags"]
       31 CALL                             R4 1 1
       32 GETTABLEKS                       R5 R2 K15 ["Engine"]
       34 GETTABLEKS                       R5 R5 K16 ["LLMProcessEvent"]
       36 GETIMPORT                        R6 K9 [require]
       38 GETTABLEKS                       R7 R0 K10 ["Parent"]
       40 GETTABLEKS                       R7 R7 K17 ["ModelContextProtocol"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K9 [require]
       45 GETTABLEKS                       R8 R0 K10 ["Parent"]
       47 GETTABLEKS                       R8 R8 K18 ["Promise"]
       49 CALL                             R7 1 1
       50 GETIMPORT                        R8 K9 [require]
       52 GETTABLEKS                       R9 R0 K10 ["Parent"]
       54 GETTABLEKS                       R9 R9 K19 ["Signal"]
       56 CALL                             R8 1 1
       57 GETIMPORT                        R9 K9 [require]
       59 GETIMPORT                        R10 K1 [script]
       61 GETTABLEKS                       R10 R10 K10 ["Parent"]
       63 GETTABLEKS                       R10 R10 K20 ["SubagentProgressEvents"]
       65 CALL                             R9 1 1
       66 GETTABLEKS                       R10 R2 K15 ["Engine"]
       68 GETTABLEKS                       R10 R10 K21 ["Time"]
       70 GETIMPORT                        R11 K9 [require]
       72 GETTABLEKS                       R12 R0 K22 ["Types"]
       74 CALL                             R11 1 1
       75 GETIMPORT                        R12 K9 [require]
       77 GETIMPORT                        R13 K1 [script]
       79 GETTABLEKS                       R13 R13 K10 ["Parent"]
       81 GETTABLEKS                       R13 R13 K23 ["PlaytestContext"]
       83 CALL                             R12 1 1
       84 GETIMPORT                        R13 K9 [require]
       86 GETIMPORT                        R14 K1 [script]
       88 GETTABLEKS                       R14 R14 K10 ["Parent"]
       90 GETTABLEKS                       R14 R14 K24 ["SubagentDefinition"]
       92 CALL                             R13 1 1
       93 DUPCLOSURE                       R14 K25 [PROTO_8]
       94 CAPTURE                          VAL R1
       95 CAPTURE                          VAL R9
       96 CAPTURE                          VAL R3
       97 CAPTURE                          VAL R10
       98 DUPCLOSURE                       R15 K26 [PROTO_9]
       99 DUPCLOSURE                       R16 K27 [PROTO_13]
      100 CAPTURE                          VAL R7
      101 CAPTURE                          VAL R15
      102 DUPCLOSURE                       R17 K28 [PROTO_20]
      103 CAPTURE                          VAL R13
      104 CAPTURE                          VAL R8
      105 CAPTURE                          VAL R1
      106 CAPTURE                          VAL R14
      107 CAPTURE                          VAL R4
      108 CAPTURE                          VAL R12
      109 CAPTURE                          VAL R7
      110 CAPTURE                          VAL R15
      111 CAPTURE                          VAL R5
      112 CAPTURE                          VAL R9
      113 DUPTABLE                         R18 K32 [{"execute", "appendBudgetNote", "wrapCallToolAsOnToolCall"}]
      114 SETTABLEKS                       R17 R18 K29 ["execute"]
      116 SETTABLEKS                       R15 R18 K30 ["appendBudgetNote"]
      118 SETTABLEKS                       R16 R18 K31 ["wrapCallToolAsOnToolCall"]
      120 RETURN                           R18 1
