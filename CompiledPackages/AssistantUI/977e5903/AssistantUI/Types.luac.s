PROTO_0:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_2:
        0 LOADK                            R1 K0 ["%*%*%*"]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K1 ["SYSTEM_REMINDER_OPEN"]
        4 MOVE                             R4 R0
        5 GETUPVAL                         R5 0
        6 GETTABLEKS                       R5 R5 K2 ["SYSTEM_REMINDER_CLOSE"]
        8 NAMECALL                         R1 R1 K3 ["format"]
       10 CALL                             R1 4 1
       11 RETURN                           R1 1

PROTO_3:
        0 DUPTABLE                         R1 K2 [{[1] = "resource", ["resource"]}]
        1 DUPTABLE                         R2 K6 [{"uri", "text", "mimeType"}]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K7 ["SYSTEM_REMINDER_RESOURCE_URI"]
        5 SETTABLEKS                       R3 R2 K3 ["uri"]
        7 SETTABLEKS                       R0 R2 K4 ["text"]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K8 ["SYSTEM_REMINDER_RESOURCE_MIME"]
       12 SETTABLEKS                       R3 R2 K5 ["mimeType"]
       14 SETTABLEKS                       R2 R1 K1 ["resource"]
       16 RETURN                           R1 1

PROTO_4:
        0 DUPTABLE                         R1 K2 [{[1] = "resource", ["resource"]}]
        1 DUPTABLE                         R2 K6 [{"uri", "text", "mimeType"}]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K7 ["SELECTION_RESOURCE_URI"]
        5 SETTABLEKS                       R3 R2 K3 ["uri"]
        7 SETTABLEKS                       R0 R2 K4 ["text"]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K8 ["SELECTION_RESOURCE_MIME"]
       12 SETTABLEKS                       R3 R2 K5 ["mimeType"]
       14 SETTABLEKS                       R2 R1 K1 ["resource"]
       16 RETURN                           R1 1

PROTO_5:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["VALID_ROLES"]
        7 GETTABLE                         R1 R2 R0
        8 JUMPIFNOT                        R1 ; [+1]
        9 RETURN                           R0 1
       10 LOADNIL                          R1
       11 RETURN                           R1 1

PROTO_6:
        0 NEWTABLE                         R0 0 2
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["Agent"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["Plan"]
        8 SETLIST                          R0 R1 2 [1]
       10 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["AssistantHarness"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["ModelContextProtocol"]
       20 CALL                             R2 1 1
       21 NEWTABLE                         R3 64 0
       23 LOADK                            R4 K9 ["MCPClient"]
       24 NEWCLOSURE                       R5 P0
       25 CAPTURE                          REF R4
       26 SETTABLEKS                       R5 R3 K10 ["setMcpClientIdentifier"]
       28 NEWCLOSURE                       R5 P1
       29 CAPTURE                          REF R4
       30 SETTABLEKS                       R5 R3 K11 ["getMcpClientIdentifier"]
       32 GETTABLEKS                       R5 R1 K12 ["StreamTypes"]
       34 GETTABLEKS                       R5 R5 K13 ["assertNever"]
       36 SETTABLEKS                       R5 R3 K13 ["assertNever"]
       38 GETIMPORT                        R5 K16 [Font.new]
       40 LOADK                            R6 K17 ["rbxasset://fonts/families/BuilderMono.json"]
       41 GETIMPORT                        R7 K21 [Enum.FontWeight.Regular]
       43 GETIMPORT                        R8 K24 [Enum.FontStyle.Normal]
       45 CALL                             R5 3 1
       46 SETTABLEKS                       R5 R3 K25 ["CODE_FONT"]
       48 LOADK                            R5 K26 ["<system_reminder>"]
       49 SETTABLEKS                       R5 R3 K27 ["SYSTEM_REMINDER_OPEN"]
       51 LOADK                            R5 K28 ["</system_reminder>"]
       52 SETTABLEKS                       R5 R3 K29 ["SYSTEM_REMINDER_CLOSE"]
       54 DUPCLOSURE                       R5 K30 [PROTO_2]
       55 CAPTURE                          VAL R3
       56 SETTABLEKS                       R5 R3 K31 ["getSystemReminder"]
       58 LOADK                            R5 K32 ["system-reminder"]
       59 SETTABLEKS                       R5 R3 K33 ["SYSTEM_REMINDER_RESOURCE_URI"]
       61 LOADK                            R5 K34 ["system_reminder/v1"]
       62 SETTABLEKS                       R5 R3 K35 ["SYSTEM_REMINDER_RESOURCE_MIME"]
       64 DUPCLOSURE                       R5 K36 [PROTO_3]
       65 CAPTURE                          VAL R3
       66 SETTABLEKS                       R5 R3 K37 ["getSystemReminderResourceBlock"]
       68 LOADK                            R5 K38 ["studio-selection"]
       69 SETTABLEKS                       R5 R3 K39 ["SELECTION_RESOURCE_URI"]
       71 LOADK                            R5 K40 ["studio_selection/v1"]
       72 SETTABLEKS                       R5 R3 K41 ["SELECTION_RESOURCE_MIME"]
       74 DUPCLOSURE                       R5 K42 [PROTO_4]
       75 CAPTURE                          VAL R3
       76 SETTABLEKS                       R5 R3 K43 ["getSelectionResourceBlock"]
       78 LOADK                            R5 K44 ["Default"]
       79 SETTABLEKS                       R5 R3 K45 ["DEFAULT_STUDIO_MODEL"]
       81 LOADK                            R5 K46 ["AssistantProviderKeys"]
       82 SETTABLEKS                       R5 R3 K47 ["ASSISTANT_PROVIDER_KEYS"]
       84 LOADK                            R5 K48 ["claudeapikey"]
       85 SETTABLEKS                       R5 R3 K49 ["CLAUDE_API_KEY"]
       87 LOADK                            R5 K50 ["geminiapikey"]
       88 SETTABLEKS                       R5 R3 K51 ["GEMINI_API_KEY"]
       90 LOADK                            R5 K52 ["openaiapikey"]
       91 SETTABLEKS                       R5 R3 K53 ["OPENAI_API_KEY"]
       93 LOADK                            R5 K54 ["AssistantProviderSettings"]
       94 SETTABLEKS                       R5 R3 K55 ["ASSISTANT_PROVIDER_SETTINGS"]
       96 LOADK                            R5 K56 ["AnthropicProviderEnabled"]
       97 SETTABLEKS                       R5 R3 K57 ["ANTHROPIC_PROVIDER_ENABLED"]
       99 LOADK                            R5 K58 ["OpenAIProviderEnabled"]
      100 SETTABLEKS                       R5 R3 K59 ["OPENAI_PROVIDER_ENABLED"]
      102 LOADK                            R5 K60 ["GeminiProviderEnabled"]
      103 SETTABLEKS                       R5 R3 K61 ["GEMINI_PROVIDER_ENABLED"]
      105 LOADK                            R5 K62 ["CurrentModel"]
      106 SETTABLEKS                       R5 R3 K63 ["CURRENT_MODEL"]
      108 DUPTABLE                         R5 K68 [{["Studio"] = "Studio", ["Claude"] = "Claude", ["Gemini"] = "Gemini", ["OpenAI"] = "OpenAI"}]
      109 SETTABLEKS                       R5 R3 K69 ["LLMProviderTypes"]
      111 DUPTABLE                         R5 K74 [{["Pending"] = "pending", ["Completed"] = "completed"}]
      112 SETTABLEKS                       R5 R3 K75 ["PlanTodoState"]
      114 GETTABLEKS                       R5 R1 K12 ["StreamTypes"]
      116 GETTABLEKS                       R5 R5 K76 ["ROLE"]
      118 SETTABLEKS                       R5 R3 K76 ["ROLE"]
      120 NEWTABLE                         R5 8 0
      122 GETTABLEKS                       R6 R3 K76 ["ROLE"]
      124 GETTABLEKS                       R6 R6 K77 ["User"]
      126 LOADB                            R7 1
      127 SETTABLE                         R7 R5 R6
      128 GETTABLEKS                       R6 R3 K76 ["ROLE"]
      130 GETTABLEKS                       R6 R6 K78 ["System"]
      132 LOADB                            R7 1
      133 SETTABLE                         R7 R5 R6
      134 GETTABLEKS                       R6 R3 K76 ["ROLE"]
      136 GETTABLEKS                       R6 R6 K79 ["Assistant"]
      138 LOADB                            R7 1
      139 SETTABLE                         R7 R5 R6
      140 GETTABLEKS                       R6 R3 K76 ["ROLE"]
      142 GETTABLEKS                       R6 R6 K80 ["Model"]
      144 LOADB                            R7 1
      145 SETTABLE                         R7 R5 R6
      146 GETTABLEKS                       R6 R3 K76 ["ROLE"]
      148 GETTABLEKS                       R6 R6 K81 ["Function"]
      150 LOADB                            R7 1
      151 SETTABLE                         R7 R5 R6
      152 GETTABLEKS                       R6 R3 K76 ["ROLE"]
      154 GETTABLEKS                       R6 R6 K82 ["Tool"]
      156 LOADB                            R7 1
      157 SETTABLE                         R7 R5 R6
      158 SETTABLEKS                       R5 R3 K83 ["VALID_ROLES"]
      160 DUPCLOSURE                       R5 K84 [PROTO_5]
      161 CAPTURE                          VAL R3
      162 SETTABLEKS                       R5 R3 K85 ["roleFromString"]
      164 DUPTABLE                         R5 K94 [{["Disabled"] = "disabled", ["Loading"] = "loading", ["Loaded"] = "loaded", ["Error"] = "error"}]
      165 SETTABLEKS                       R5 R3 K95 ["PersistenceLoadStates"]
      167 DUPTABLE                         R5 K98 [{["Threads"] = "Threads", ["Messages"] = "Messages"}]
      168 SETTABLEKS                       R5 R3 K99 ["ScopeTypes"]
      170 GETTABLEKS                       R5 R1 K12 ["StreamTypes"]
      172 GETTABLEKS                       R5 R5 K100 ["ClientErrorLiteral"]
      174 SETTABLEKS                       R5 R3 K100 ["ClientErrorLiteral"]
      176 DUPTABLE                         R5 K109 [{["Accepted"] = "accepted", ["Rejected"] = "rejected", ["Viewed"] = "viewed", ["Saved"] = "saved"}]
      177 SETTABLEKS                       R5 R3 K110 ["PlanDecision"]
      179 DUPTABLE                         R5 K114 [{["New"] = "new", ["Duplicate"] = "duplicate"}]
      180 SETTABLEKS                       R5 R3 K115 ["ThreadCreationReason"]
      182 DUPTABLE                         R5 K124 [{["FirstUserMessage"] = "first_user_message", ["LLMSummary"] = "llm_summary", ["DuplicateOrigin"] = "duplicate_origin", ["ManualRename"] = "manual_rename"}]
      183 SETTABLEKS                       R5 R3 K125 ["ThreadNamingSource"]
      185 DUPTABLE                         R5 K130 [{["UserDelete"] = "user_delete", ["UserConversationDelete"] = "user_conversation_delete"}]
      186 SETTABLEKS                       R5 R3 K131 ["DeletionReason"]
      188 DUPTABLE                         R5 K142 [{["MessageBranch"] = "message_branch", ["ThreadsMenu"] = "threads_menu", ["ThreadsMenuNew"] = "threads_menu_new", ["ClearConversation"] = "clear_conversation", ["RemoveThreadFallback"] = "remove_thread_fallback"}]
      189 SETTABLEKS                       R5 R3 K143 ["ThreadSwitchSource"]
      191 DUPTABLE                         R5 K150 [{["Load"] = "load", ["Save"] = "save", ["Delete"] = "delete"}]
      192 SETTABLEKS                       R5 R3 K151 ["PersistenceOperation"]
      194 DUPTABLE                         R5 K156 [{["Standard"] = "standard", ["ScriptChange"] = "script_change"}]
      195 SETTABLEKS                       R5 R3 K157 ["ConfirmationType"]
      197 GETTABLEKS                       R5 R1 K12 ["StreamTypes"]
      199 GETTABLEKS                       R5 R5 K158 ["AssistantMode"]
      201 DUPCLOSURE                       R6 K159 [PROTO_6]
      202 CAPTURE                          VAL R5
      203 SETTABLEKS                       R6 R3 K160 ["getAssistantModeOrdered"]
      205 SETTABLEKS                       R5 R3 K158 ["AssistantMode"]
      207 CLOSEUPVALS                      R4
      208 RETURN                           R3 1
