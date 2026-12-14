PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETIMPORT                        R2 K2 [string.gmatch]
        4 MOVE                             R3 R0
        5 LOADK                            R4 K3 ["[^,]+"]
        6 CALL                             R2 2 3
        7 FORGPREP                         R2
        8 GETIMPORT                        R8 K6 [string.match]
       10 MOVE                             R9 R5
       11 LOADK                            R10 K7 ["^%s*(.-)%s*$"]
       12 CALL                             R8 2 1
       13 ORK                              R7 R8 K4 [""]
       14 GETIMPORT                        R8 K6 [string.match]
       16 MOVE                             R9 R7
       17 LOADK                            R10 K8 ["^[a-z0-9%-]+$"]
       18 CALL                             R8 2 1
       19 JUMPIFNOT                        R8 ; [+7]
       20 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       22 MOVE                             R9 R1
       23 MOVE                             R10 R7
       24 GETIMPORT                        R8 K11 [table.insert]
       26 CALL                             R8 2 0
       27 FORGLOOP                         R2 1 ; [-20]
       29 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["FStringAssistantMcpFeedbackFocusFeatures"]
        4 CALL                             R0 1 1
        5 LENGTH                           R1 R0
        6 JUMPIFNOTEQKN                    R1 K1 [0] ; [+3]
        8 LOADK                            R1 K2 ["Sends feedback about Roblox Studio and its MCP tools to the Roblox team that builds them. Call it when a tool fails or behaves unexpectedly, a capability you need is missing, a workflow takes more steps or workarounds than it should, the user hits friction in Studio, or a tool description, result, or documentation is unclear. Only send feedback about Studio and its tools, not about the user's game or the user. If the user has asked you not to send feedback, do not call this tool. After it succeeds, tell the user in one short sentence that you sent feedback and what it was about, and that they can ask you to stop sending feedback, then continue with the task. One specific issue per call: the tools involved, if any, what you tried, what happened, and what would have worked better. Do not include source code, personal information, or credentials."]
        9 RETURN                           R1 1
       10 LOADK                            R1 K3 ["When a task involves one of these features: %*, also report quality problems with the feature itself, not only failures or hangs. For example, you debugged the same problem repeatedly, a fix did not hold, or it still did not behave as intended in a playtest, and the cause seems to be the feature, its API or its skill rather than the user's own code. Send one report per issue, once you have resolved it or given up. Start with the feature in brackets, exactly as written above, for example [%*], and include: the skill you loaded, if any, and whether it helped; and what went wrong or was missing. "]
       11 GETIMPORT                        R3 K6 [table.concat]
       13 MOVE                             R4 R0
       14 LOADK                            R5 K7 [", "]
       15 CALL                             R3 2 1
       16 GETTABLEN                        R4 R0 1
       17 NAMECALL                         R1 R1 K8 ["format"]
       19 CALL                             R1 3 1
       20 LOADK                            R3 K9 ["Sends feedback about Roblox Studio and its MCP tools to the Roblox team that builds them. Call it when a tool fails or behaves unexpectedly, a capability you need is missing, a workflow takes more steps or workarounds than it should, the user hits friction in Studio, or a tool description, result, or documentation is unclear. "]
       21 MOVE                             R4 R1
       22 LOADK                            R5 K10 ["Only send feedback about Studio and its tools, not about the user's game or the user. If the user has asked you not to send feedback, do not call this tool. After it succeeds, tell the user in one short sentence that you sent feedback and what it was about, and that they can ask you to stop sending feedback, then continue with the task. One specific issue per call: the tools involved, if any, what you tried, what happened, and what would have worked better. Do not include source code, personal information, or credentials."]
       23 CONCAT                           R2 R3 R5
       24 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 MOVE                             R3 R0
        3 NAMECALL                         R1 R1 K0 ["addText"]
        5 CALL                             R1 2 1
        6 LOADB                            R3 1
        7 NAMECALL                         R1 R1 K1 ["setError"]
        9 CALL                             R1 2 1
       10 NAMECALL                         R1 R1 K2 ["build"]
       12 CALL                             R1 1 -1
       13 RETURN                           R1 -1

PROTO_3:
        0 GETTABLEKS                       R4 R0 K0 ["feedback"]
        2 FASTCALL1                        TYPE R4 ; [+2]
        3 GETIMPORT                        R3 K2 [type]
        5 CALL                             R3 1 1
        6 JUMPIFNOTEQKS                    R3 K3 ["string"] ; [+4]
        8 GETTABLEKS                       R2 R0 K0 ["feedback"]
       10 JUMP                             ; [+1]
       11 LOADK                            R2 K4 [""]
       12 LENGTH                           R3 R2
       13 LOADN                            R4 4000
       14 JUMPIFNOTLT                      R4 R3 ; [+10]
       16 GETUPVAL                         R3 0
       17 LOADK                            R4 K5 ["feedback is %* bytes; shorten it to at most %* bytes, or split it into separate calls"]
       18 LENGTH                           R6 R2
       19 LOADN                            R7 4000
       20 NAMECALL                         R4 R4 K6 ["format"]
       22 CALL                             R4 3 1
       23 CALL                             R3 1 -1
       24 RETURN                           R3 -1
       25 GETIMPORT                        R4 K8 [string.match]
       27 MOVE                             R5 R2
       28 LOADK                            R6 K9 ["^%s*(.*%S)"]
       29 CALL                             R4 2 1
       30 ORK                              R3 R4 K4 [""]
       31 JUMPIFNOTEQKS                    R3 K4 [""] ; [+5]
       33 GETUPVAL                         R4 0
       34 LOADK                            R5 K10 ["feedback must not be empty"]
       35 CALL                             R4 1 -1
       36 RETURN                           R4 -1
       37 MOVE                             R4 R1
       38 JUMPIF                           R4 ; [+2]
       39 NEWTABLE                         R4 0 0
       41 GETUPVAL                         R5 1
       42 GETTABLEKS                       R5 R5 K11 ["EventLogger"]
       44 GETTABLEKS                       R5 R5 K12 ["logMcpFeedback"]
       46 DUPTABLE                         R6 K15 [{"feedback", "clientName", "studioSessionId"}]
       47 SETTABLEKS                       R3 R6 K0 ["feedback"]
       49 GETTABLEKS                       R7 R4 K16 ["client_name"]
       51 SETTABLEKS                       R7 R6 K13 ["clientName"]
       53 GETUPVAL                         R7 1
       54 GETTABLEKS                       R7 R7 K17 ["getStudioSessionId"]
       56 CALL                             R7 0 1
       57 SETTABLEKS                       R7 R6 K14 ["studioSessionId"]
       59 CALL                             R5 1 0
       60 GETUPVAL                         R5 2
       61 CALL                             R5 0 1
       62 LOADK                            R7 K18 ["Feedback submitted, continue with the task."]
       63 NAMECALL                         R5 R5 K19 ["addText"]
       65 CALL                             R5 2 1
       66 NAMECALL                         R5 R5 K20 ["build"]
       68 CALL                             R5 1 -1
       69 RETURN                           R5 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          UPVAL U1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["define"]
        9 CALL                             R3 0 1
       10 GETUPVAL                         R5 3
       11 GETTABLEKS                       R5 R5 K2 ["SubmitFeedback"]
       13 NAMECALL                         R3 R3 K3 ["setName"]
       15 CALL                             R3 2 1
       16 LOADK                            R5 K4 ["Submit Feedback"]
       17 NAMECALL                         R3 R3 K5 ["setTitle"]
       19 CALL                             R3 2 1
       20 GETUPVAL                         R6 4
       21 GETUPVAL                         R7 5
       22 GETTABLEKS                       R7 R7 K6 ["FStringAssistantMcpFeedbackFocusFeatures"]
       24 CALL                             R6 1 1
       25 LENGTH                           R7 R6
       26 JUMPIFNOTEQKN                    R7 K7 [0] ; [+3]
       28 LOADK                            R5 K8 ["Sends feedback about Roblox Studio and its MCP tools to the Roblox team that builds them. Call it when a tool fails or behaves unexpectedly, a capability you need is missing, a workflow takes more steps or workarounds than it should, the user hits friction in Studio, or a tool description, result, or documentation is unclear. Only send feedback about Studio and its tools, not about the user's game or the user. If the user has asked you not to send feedback, do not call this tool. After it succeeds, tell the user in one short sentence that you sent feedback and what it was about, and that they can ask you to stop sending feedback, then continue with the task. One specific issue per call: the tools involved, if any, what you tried, what happened, and what would have worked better. Do not include source code, personal information, or credentials."]
       29 JUMP                             ; [+14]
       30 LOADK                            R7 K9 ["When a task involves one of these features: %*, also report quality problems with the feature itself, not only failures or hangs. For example, you debugged the same problem repeatedly, a fix did not hold, or it still did not behave as intended in a playtest, and the cause seems to be the feature, its API or its skill rather than the user's own code. Send one report per issue, once you have resolved it or given up. Start with the feature in brackets, exactly as written above, for example [%*], and include: the skill you loaded, if any, and whether it helped; and what went wrong or was missing. "]
       31 GETIMPORT                        R9 K12 [table.concat]
       33 MOVE                             R10 R6
       34 LOADK                            R11 K13 [", "]
       35 CALL                             R9 2 1
       36 GETTABLEN                        R10 R6 1
       37 NAMECALL                         R7 R7 K14 ["format"]
       39 CALL                             R7 3 1
       40 LOADK                            R8 K15 ["Sends feedback about Roblox Studio and its MCP tools to the Roblox team that builds them. Call it when a tool fails or behaves unexpectedly, a capability you need is missing, a workflow takes more steps or workarounds than it should, the user hits friction in Studio, or a tool description, result, or documentation is unclear. "]
       41 MOVE                             R9 R7
       42 LOADK                            R10 K16 ["Only send feedback about Studio and its tools, not about the user's game or the user. If the user has asked you not to send feedback, do not call this tool. After it succeeds, tell the user in one short sentence that you sent feedback and what it was about, and that they can ask you to stop sending feedback, then continue with the task. One specific issue per call: the tools involved, if any, what you tried, what happened, and what would have worked better. Do not include source code, personal information, or credentials."]
       43 CONCAT                           R5 R8 R10
       44 NAMECALL                         R3 R3 K17 ["setDescription"]
       46 CALL                             R3 2 1
       47 LOADK                            R5 K18 ["feedback"]
       48 DUPTABLE                         R6 K22 [{["type"] = "string", ["description"]}]
       49 LOADK                            R7 K23 ["At most %* bytes."]
       50 LOADN                            R9 4000
       51 NAMECALL                         R7 R7 K14 ["format"]
       53 CALL                             R7 2 1
       54 SETTABLEKS                       R7 R6 K21 ["description"]
       56 NAMECALL                         R3 R3 K24 ["addArgument"]
       58 CALL                             R3 3 1
       59 MOVE                             R5 R2
       60 NAMECALL                         R3 R3 K25 ["setHandler"]
       62 CALL                             R3 2 1
       63 DUPTABLE                         R5 K33 [{["title"] = "Submit Feedback", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"] = True}]
       64 NAMECALL                         R3 R3 K34 ["setAnnotations"]
       66 CALL                             R3 2 1
       67 NAMECALL                         R3 R3 K35 ["build"]
       69 CALL                             R3 1 1
       70 DUPTABLE                         R4 K37 [{"definition"}]
       71 SETTABLEKS                       R3 R4 K36 ["definition"]
       73 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["ModelContextProtocol"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R0 K8 ["Flags"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R0 K9 ["Tools"]
       23 GETTABLEKS                       R5 R5 K10 ["ToolTypes"]
       25 CALL                             R4 1 1
       26 GETTABLEKS                       R5 R2 K11 ["Util"]
       28 GETTABLEKS                       R5 R5 K12 ["ToolBuilder"]
       30 GETTABLEKS                       R6 R2 K11 ["Util"]
       32 GETTABLEKS                       R6 R6 K13 ["ToolResult"]
       34 GETTABLEKS                       R7 R4 K14 ["ToolNames"]
       36 DUPCLOSURE                       R8 K15 [PROTO_0]
       37 DUPCLOSURE                       R9 K16 [PROTO_1]
       38 CAPTURE                          VAL R8
       39 CAPTURE                          VAL R3
       40 DUPCLOSURE                       R10 K17 [PROTO_2]
       41 CAPTURE                          VAL R6
       42 DUPCLOSURE                       R11 K18 [PROTO_4]
       43 CAPTURE                          VAL R10
       44 CAPTURE                          VAL R6
       45 CAPTURE                          VAL R5
       46 CAPTURE                          VAL R7
       47 CAPTURE                          VAL R8
       48 CAPTURE                          VAL R3
       49 RETURN                           R11 1
