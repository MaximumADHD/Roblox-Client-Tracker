PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantScreenCaptureTargetDataModel"]
        3 JUMPIF                           R0 ; [+2]
        4 LOADNIL                          R0
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["get"]
        9 CALL                             R1 0 1
       10 GETTABLEKS                       R1 R1 K2 ["getStudioState"]
       12 FASTPCALL                        pcall 1 ; [+2]
       13 GETIMPORT                        R0 K4 [pcall]
       15 CALL                             R0 1 2
       16 JUMPIFNOT                        R0 ; [+6]
       17 JUMPIFEQKS                       R1 K5 [""] ; [+5]
       19 LOADK                            R3 K6 ["## Studio state\n"]
       20 MOVE                             R4 R1
       21 CONCAT                           R2 R3 R4
       22 RETURN                           R2 1
       23 LOADNIL                          R2
       24 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Guest"]
       11 GETTABLEKS                       R2 R2 K7 ["Environment"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETIMPORT                        R4 K1 [script]
       23 GETTABLEKS                       R4 R4 K9 ["Parent"]
       25 GETTABLEKS                       R4 R4 K10 ["SubagentDefinition"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["Tools"]
       32 GETTABLEKS                       R5 R5 K12 ["ToolTypes"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R3 K13 ["SubagentNames"]
       37 GETTABLEKS                       R6 R4 K14 ["ToolNames"]
       39 GETTABLEKS                       R7 R2 K15 ["FFlagAssistantScreenCaptureSubagentPluginGuis"]
       41 JUMPIFNOT                        R7 ; [+5]
       42 GETTABLEKS                       R7 R2 K16 ["FFlagAssistantCapturePluginGuiTool"]
       44 JUMPIFNOT                        R7 ; [+2]
       45 GETTABLEKS                       R7 R2 K17 ["FFlagAssistantListPluginGuisTool"]
       47 GETTABLEKS                       R8 R2 K18 ["FFlagAssistantScreenCaptureTargetDataModel"]
       49 NEWTABLE                         R9 0 1
       51 GETTABLEKS                       R10 R6 K19 ["ScreenCapture"]
       53 SETLIST                          R9 R10 1 [1]
       55 JUMPIFNOT                        R7 ; [+16]
       56 GETTABLEKS                       R12 R6 K20 ["ListPluginGuis"]
       58 FASTCALL2                        TABLE_INSERT R9 R12 ; [+4]
       60 MOVE                             R11 R9
       61 GETIMPORT                        R10 K23 [table.insert]
       63 CALL                             R10 2 0
       64 GETTABLEKS                       R12 R6 K24 ["CapturePluginGui"]
       66 FASTCALL2                        TABLE_INSERT R9 R12 ; [+4]
       68 MOVE                             R11 R9
       69 GETIMPORT                        R10 K23 [table.insert]
       71 CALL                             R10 2 0
       72 JUMPIFNOT                        R8 ; [+5]
       73 GETTABLEKS                       R10 R6 K25 ["replaceTokens"]
       75 LOADK                            R11 K26 ["- Pick {ToolNames.ScreenCapture}'s datamodel_type from the Studio state at the top of the task: Edit in Edit mode, Client during a playtest. Never use Server.\n"]
       76 CALL                             R10 1 1
       77 JUMP                             ; [+1]
       78 LOADK                            R10 K27 [""]
       79 JUMPIFNOT                        R8 ; [+2]
       80 LOADK                            R11 K28 ["- If the capture fails, don't describe the screen. Report the datamodel_type you tried and quote the error message exactly.\n"]
       81 JUMP                             ; [+1]
       82 LOADK                            R11 K27 [""]
       83 DUPTABLE                         R12 K36 [{"name", "description", "systemMessage", "allowedTools", "maxToolCalls", "getContext", "model"}]
       84 GETTABLEKS                       R13 R5 K19 ["ScreenCapture"]
       86 SETTABLEKS                       R13 R12 K29 ["name"]
       88 JUMPIFNOT                        R7 ; [+2]
       89 LOADK                            R13 K37 ["Fast agent specialized in capturing Roblox Studio screen content and describing what is shown, or answering questions about it. It can capture the datamodel view port, or an individual built-in or third-party user plugin. Note you are not able to process attached images like IMAGEID_xxxx, you can only capture the screen."]
       90 JUMP                             ; [+1]
       91 LOADK                            R13 K38 ["Fast agent specialized in capturing the datamodel view port screen and describing what is shown, or answering questions about datamodel view port screen content. What would you like to know? Note You are not able to process attachted images like IMAGEID_xxxx, you can only capture the screen."]
       92 SETTABLEKS                       R13 R12 K30 ["description"]
       94 JUMPIFNOT                        R7 ; [+7]
       95 GETTABLEKS                       R14 R6 K25 ["replaceTokens"]
       97 LOADK                            R15 K39 ["You are a specialized Screen Capture and Analysis subagent for Roblox Studio Assistant.\n- Your job is to capture the screen and describe what is shown, then return a concise description of the screen content, or answers to questions the user asked.\n- If the user asks questions that are not related to the screen content, simply ignore them and return the screen capture description.\n- {ToolNames.ScreenCapture} captures the datamodel view port, including the 3d content and 2d UIs. Use this to answer questions about the view port, including in-game content and UI.\n- {ToolNames.ListPluginGuis} lists the pluginGuiId for each plugin GUI that exists, including both built-in and third-party user plugins. {ToolNames.CapturePluginGui} screenshots one of them by that id. Use these to answer questions about Studio or plugin UI.\n- Describe only what you actually captured: if the capture fails, do not attempt to answer the questions. Instead, report which capture type was attempted and the reason why it failed\n"]
       98 CALL                             R14 1 1
       99 MOVE                             R15 R10
      100 CONCAT                           R13 R14 R15
      101 JUMP                             ; [+4]
      102 LOADK                            R14 K40 ["You are a specialized datamodel view port Screen Capture and Analysis subagent for Roblox Studio Assistant.\n- Your job is to capture the screen and describe what is shown, then answer questions about the image content.\n- Return a concise description of the screen content, or answers to questions user asked.\n- If the user asks unrelated questions that is not related to the screen content, simply ignore it and return screen capture description.\n- Only talk about the datamodel view port, including the 3d content and 2d UIs.\n- Don't mention anything that is outside of the datamodel view port, such as Roblox Studio UI, Explorer, Property View, Plugins, Console, etc.\n"]
      103 MOVE                             R15 R10
      104 MOVE                             R16 R11
      105 CONCAT                           R13 R14 R16
      106 SETTABLEKS                       R13 R12 K31 ["systemMessage"]
      108 SETTABLEKS                       R9 R12 K32 ["allowedTools"]
      110 JUMPIFNOT                        R7 ; [+2]
      111 LOADN                            R13 4
      112 JUMP                             ; [+4]
      113 JUMPIFNOT                        R8 ; [+2]
      114 LOADN                            R13 2
      115 JUMP                             ; [+1]
      116 LOADN                            R13 1
      117 SETTABLEKS                       R13 R12 K33 ["maxToolCalls"]
      119 DUPCLOSURE                       R13 K41 [PROTO_0]
      120 CAPTURE                          VAL R2
      121 CAPTURE                          VAL R1
      122 SETTABLEKS                       R13 R12 K34 ["getContext"]
      124 GETTABLEKS                       R14 R2 K42 ["FStringScreenCaptureSubagentModelName"]
      126 JUMPIFEQKS                       R14 K27 [""] ; [+4]
      128 GETTABLEKS                       R13 R2 K42 ["FStringScreenCaptureSubagentModelName"]
      130 JUMP                             ; [+1]
      131 LOADK                            R13 K43 ["Assistant/qwen35-27b"]
      132 SETTABLEKS                       R13 R12 K35 ["model"]
      134 RETURN                           R12 1
