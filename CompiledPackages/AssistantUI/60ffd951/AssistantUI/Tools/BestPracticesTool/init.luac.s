PROTO_0:
        0 DUPTABLE                         R0 K5 [{[1] = False, ["value"] = , ["waiters"]}]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K4 ["waiters"]
        5 RETURN                           R0 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["settled"]
        2 JUMPIFNOT                        R2 ; [+1]
        3 RETURN                           R0 0
        4 LOADB                            R2 1
        5 SETTABLEKS                       R2 R0 K0 ["settled"]
        7 SETTABLEKS                       R1 R0 K1 ["value"]
        9 GETTABLEKS                       R2 R0 K2 ["waiters"]
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETIMPORT                        R7 K5 [coroutine.status]
       16 MOVE                             R8 R6
       17 CALL                             R7 1 1
       18 JUMPIFNOTEQKS                    R7 K6 ["suspended"] ; [+6]
       20 GETIMPORT                        R7 K9 [task.spawn]
       22 MOVE                             R8 R6
       23 MOVE                             R9 R1
       24 CALL                             R7 2 0
       25 FORGLOOP                         R2 2 ; [-12]
       27 GETIMPORT                        R2 K12 [table.clear]
       29 GETTABLEKS                       R3 R0 K2 ["waiters"]
       31 CALL                             R2 1 0
       32 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["settled"]
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R1 R0 K1 ["value"]
        5 RETURN                           R1 1
        6 GETTABLEKS                       R2 R0 K2 ["waiters"]
        8 GETIMPORT                        R3 K5 [coroutine.running]
       10 CALL                             R3 0 -1
       11 FASTCALL                         TABLE_INSERT ; [+2]
       12 GETIMPORT                        R1 K8 [table.insert]
       14 CALL                             R1 -1 0
       15 GETIMPORT                        R1 K10 [coroutine.yield]
       17 CALL                             R1 0 -1
       18 RETURN                           R1 -1

PROTO_3:
        0 JUMPIFNOT                        R0 ; [+6]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantMcpRobloxSkillToolNames"]
        4 JUMPIFNOT                        R2 ; [+2]
        5 LOADK                            R1 K1 ["get_roblox_skill"]
        6 RETURN                           R1 1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K2 ["Skill"]
       10 RETURN                           R1 1

PROTO_4:
        0 JUMPIF                           R0 ; [+2]
        1 LOADK                            R1 K0 ["its description lists them"]
        2 RETURN                           R1 1
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["FFlagAssistantMcpListSkillsTool"]
        6 JUMPIF                           R1 ; [+2]
        7 LOADK                            R1 K2 ["see its skill_name options"]
        8 RETURN                           R1 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K3 ["FFlagAssistantMcpRobloxSkillToolNames"]
       12 JUMPIFNOT                        R2 ; [+2]
       13 LOADK                            R1 K4 ["list_roblox_skills"]
       14 JUMP                             ; [+3]
       15 GETUPVAL                         R1 1
       16 GETTABLEKS                       R1 R1 K5 ["ListSkills"]
       18 LOADK                            R2 K6 ["see its skill_name options, or %* for the current list"]
       19 MOVE                             R4 R1
       20 NAMECALL                         R2 R2 K7 ["format"]
       22 CALL                             R2 2 1
       23 RETURN                           R2 1

PROTO_5:
        0 JUMPIFNOT                        R0 ; [+6]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantMcpRobloxSkillToolNames"]
        4 JUMPIFNOT                        R2 ; [+2]
        5 LOADK                            R1 K1 ["get_roblox_skill"]
        6 JUMP                             ; [+3]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K2 ["Skill"]
       10 JUMPIF                           R0 ; [+2]
       11 LOADK                            R2 K3 ["its description lists them"]
       12 JUMP                             ; [+21]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K4 ["FFlagAssistantMcpListSkillsTool"]
       16 JUMPIF                           R3 ; [+2]
       17 LOADK                            R2 K5 ["see its skill_name options"]
       18 JUMP                             ; [+15]
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K0 ["FFlagAssistantMcpRobloxSkillToolNames"]
       22 JUMPIFNOT                        R4 ; [+2]
       23 LOADK                            R3 K6 ["list_roblox_skills"]
       24 JUMP                             ; [+3]
       25 GETUPVAL                         R3 1
       26 GETTABLEKS                       R3 R3 K7 ["ListSkills"]
       28 LOADK                            R4 K8 ["see its skill_name options, or %* for the current list"]
       29 MOVE                             R6 R3
       30 NAMECALL                         R4 R4 K9 ["format"]
       32 CALL                             R4 2 1
       33 MOVE                             R2 R4
       34 LOADK                            R3 K10 ["Before you plan or build a system on one of these features, load every Roblox skill that fits the task with %* (%*), not only one for this feature. If no skill covers the feature, read its Guide page, or its Docs page if it has none, with %*: a guide in full (no query), but an API reference page (a /reference/ URL) with query set to the API member you need. Use query on a guide only to look up a single API."]
       35 MOVE                             R5 R1
       36 MOVE                             R6 R2
       37 GETUPVAL                         R7 1
       38 GETTABLEKS                       R7 R7 K11 ["HttpGet"]
       40 NAMECALL                         R3 R3 K9 ["format"]
       42 CALL                             R3 4 1
       43 RETURN                           R3 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FStringAssistantBestPracticesReplyHint"]
        3 JUMPIFEQKS                       R1 K1 [""] ; [+3]
        5 MOVE                             R2 R1
        6 RETURN                           R2 1
        7 JUMPIFNOT                        R0 ; [+6]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K2 ["FFlagAssistantMcpRobloxSkillToolNames"]
       11 JUMPIFNOT                        R4 ; [+2]
       12 LOADK                            R3 K3 ["get_roblox_skill"]
       13 JUMP                             ; [+3]
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K4 ["Skill"]
       17 JUMPIF                           R0 ; [+2]
       18 LOADK                            R4 K5 ["its description lists them"]
       19 JUMP                             ; [+21]
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K6 ["FFlagAssistantMcpListSkillsTool"]
       23 JUMPIF                           R5 ; [+2]
       24 LOADK                            R4 K7 ["see its skill_name options"]
       25 JUMP                             ; [+15]
       26 GETUPVAL                         R6 0
       27 GETTABLEKS                       R6 R6 K2 ["FFlagAssistantMcpRobloxSkillToolNames"]
       29 JUMPIFNOT                        R6 ; [+2]
       30 LOADK                            R5 K8 ["list_roblox_skills"]
       31 JUMP                             ; [+3]
       32 GETUPVAL                         R5 1
       33 GETTABLEKS                       R5 R5 K9 ["ListSkills"]
       35 LOADK                            R6 K10 ["see its skill_name options, or %* for the current list"]
       36 MOVE                             R8 R5
       37 NAMECALL                         R6 R6 K11 ["format"]
       39 CALL                             R6 2 1
       40 MOVE                             R4 R6
       41 LOADK                            R5 K12 ["Before you plan or build a system on one of these features, load every Roblox skill that fits the task with %* (%*), not only one for this feature. If no skill covers the feature, read its Guide page, or its Docs page if it has none, with %*: a guide in full (no query), but an API reference page (a /reference/ URL) with query set to the API member you need. Use query on a guide only to look up a single API."]
       42 MOVE                             R7 R3
       43 MOVE                             R8 R4
       44 GETUPVAL                         R9 1
       45 GETTABLEKS                       R9 R9 K13 ["HttpGet"]
       47 NAMECALL                         R5 R5 K11 ["format"]
       49 CALL                             R5 4 1
       50 MOVE                             R2 R5
       51 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FIntAssistantBestPracticesMaxCards"]
        3 JUMPIFLT                         R2 R0 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 LENGTH                           R0 R1
        2 GETUPVAL                         R2 1
        3 LENGTH                           R1 R2
        4 JUMPIFNOTEQ                      R0 R1 ; [+7]
        6 GETIMPORT                        R0 K2 [table.concat]
        8 GETUPVAL                         R1 0
        9 LOADK                            R2 K3 ["\n"]
       10 CALL                             R0 2 -1
       11 RETURN                           R0 -1
       12 GETIMPORT                        R0 K5 [table.clone]
       14 GETUPVAL                         R1 0
       15 CALL                             R0 1 1
       16 LOADK                            R3 K6 ["- %* more; call this tool to list them."]
       17 GETUPVAL                         R7 1
       18 LENGTH                           R6 R7
       19 GETUPVAL                         R8 0
       20 LENGTH                           R7 R8
       21 SUB                              R5 R6 R7
       22 NAMECALL                         R3 R3 K7 ["format"]
       24 CALL                             R3 2 1
       25 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
       27 MOVE                             R2 R0
       28 GETIMPORT                        R1 K9 [table.insert]
       30 CALL                             R1 2 0
       31 GETIMPORT                        R1 K2 [table.concat]
       33 MOVE                             R2 R0
       34 LOADK                            R3 K3 ["\n"]
       35 CALL                             R1 2 -1
       36 RETURN                           R1 -1

PROTO_9:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R8 R7 K0 ["pinned"]
        8 JUMPIFNOT                        R8 ; [+7]
        9 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       11 MOVE                             R9 R2
       12 MOVE                             R10 R7
       13 GETIMPORT                        R8 K3 [table.insert]
       15 CALL                             R8 2 0
       16 FORGLOOP                         R3 2 ; [-11]
       18 LENGTH                           R3 R2
       19 JUMPIFNOTEQKN                    R3 K4 [0] ; [+2]
       21 MOVE                             R2 R0
       22 GETIMPORT                        R3 K6 [table.create]
       24 LENGTH                           R4 R2
       25 CALL                             R3 1 1
       26 MOVE                             R4 R2
       27 LOADNIL                          R5
       28 LOADNIL                          R6
       29 FORGPREP                         R4
       30 MOVE                             R10 R3
       31 GETUPVAL                         R11 0
       32 GETTABLEKS                       R11 R11 K7 ["formatHeadline"]
       34 MOVE                             R12 R8
       35 LOADB                            R13 1
       36 CALL                             R11 2 -1
       37 FASTCALL                         TABLE_INSERT ; [+2]
       38 GETIMPORT                        R9 K3 [table.insert]
       40 CALL                             R9 -1 0
       41 FORGLOOP                         R4 2 ; [-12]
       43 NEWCLOSURE                       R4 P0
       44 CAPTURE                          VAL R3
       45 CAPTURE                          VAL R0
       46 MOVE                             R5 R4
       47 CALL                             R5 0 1
       48 LENGTH                           R6 R5
       49 JUMPIFNOTLT                      R1 R6 ; [+13]
       51 LENGTH                           R6 R3
       52 LOADN                            R7 0
       53 JUMPIFNOTLT                      R7 R6 ; [+9]
       55 GETIMPORT                        R6 K9 [table.remove]
       57 MOVE                             R7 R3
       58 CALL                             R6 1 0
       59 MOVE                             R6 R4
       60 CALL                             R6 0 1
       61 MOVE                             R5 R6
       62 JUMPBACK                         ; [-15]
       63 RETURN                           R5 1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FStringAssistantBestPracticesDescription"]
        3 JUMPIFNOTEQKS                    R2 K1 [""] ; [+2]
        5 LOADK                            R2 K2 ["Returns Roblox's current best practices: which engine features, systems, and practices to build on, with the APIs they use, the older approaches they replace, and usage guidance. This tool tells you what to use; a Roblox skill tells you how to do a task step by step.\n\nYour training data is likely out of date for Roblox APIs. ALWAYS call this tool before planning a Roblox system or writing or editing Luau code that touches engine APIs, and follow its guidance:\n- Prefer the APIs it lists over older equivalents you know.\n- Never use APIs from features marked DEPRECATED.\n- {docsHint}\n\nResults don't change within a session. With no arguments it lists every feature, in full or as a short index; if it returns an index, call it again with query for the APIs and guidance. Narrow any call with:\n- query: case-insensitive text match on any word; entries matching more of your words come first\n- area: exact feature area (e.g. \"input\", \"networking\")\n\nExamples:\n- {ToolNames.BestPractices}()\n- {ToolNames.BestPractices}(query: \"ContextActionService\")\n- {ToolNames.BestPractices}(area: \"data\")\n\nCurrently listed (call this tool for the APIs and guidance):\n{headlines}"]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K3 ["replaceTokens"]
        9 MOVE                             R4 R2
       10 DUPTABLE                         R5 K5 [{"docsHint"}]
       11 JUMPIFNOT                        R1 ; [+6]
       12 GETUPVAL                         R8 0
       13 GETTABLEKS                       R8 R8 K6 ["FFlagAssistantMcpRobloxSkillToolNames"]
       15 JUMPIFNOT                        R8 ; [+2]
       16 LOADK                            R7 K7 ["get_roblox_skill"]
       17 JUMP                             ; [+3]
       18 GETUPVAL                         R7 1
       19 GETTABLEKS                       R7 R7 K8 ["Skill"]
       21 JUMPIF                           R1 ; [+2]
       22 LOADK                            R8 K9 ["its description lists them"]
       23 JUMP                             ; [+21]
       24 GETUPVAL                         R9 0
       25 GETTABLEKS                       R9 R9 K10 ["FFlagAssistantMcpListSkillsTool"]
       27 JUMPIF                           R9 ; [+2]
       28 LOADK                            R8 K11 ["see its skill_name options"]
       29 JUMP                             ; [+15]
       30 GETUPVAL                         R10 0
       31 GETTABLEKS                       R10 R10 K6 ["FFlagAssistantMcpRobloxSkillToolNames"]
       33 JUMPIFNOT                        R10 ; [+2]
       34 LOADK                            R9 K12 ["list_roblox_skills"]
       35 JUMP                             ; [+3]
       36 GETUPVAL                         R9 1
       37 GETTABLEKS                       R9 R9 K13 ["ListSkills"]
       39 LOADK                            R10 K14 ["see its skill_name options, or %* for the current list"]
       40 MOVE                             R12 R9
       41 NAMECALL                         R10 R10 K15 ["format"]
       43 CALL                             R10 2 1
       44 MOVE                             R8 R10
       45 LOADK                            R9 K16 ["Before you plan or build a system on one of these features, load every Roblox skill that fits the task with %* (%*), not only one for this feature. If no skill covers the feature, read its Guide page, or its Docs page if it has none, with %*: a guide in full (no query), but an API reference page (a /reference/ URL) with query set to the API member you need. Use query on a guide only to look up a single API."]
       46 MOVE                             R11 R7
       47 MOVE                             R12 R8
       48 GETUPVAL                         R13 1
       49 GETTABLEKS                       R13 R13 K17 ["HttpGet"]
       51 NAMECALL                         R9 R9 K15 ["format"]
       53 CALL                             R9 4 1
       54 MOVE                             R6 R9
       55 SETTABLEKS                       R6 R5 K4 ["docsHint"]
       57 CALL                             R3 2 1
       58 MOVE                             R2 R3
       59 LOADK                            R5 K18 ["{headlines}"]
       60 LOADN                            R6 1
       61 LOADB                            R7 1
       62 NAMECALL                         R3 R2 K19 ["find"]
       64 CALL                             R3 4 1
       65 JUMPIF                           R3 ; [+1]
       66 RETURN                           R2 1
       67 LENGTH                           R5 R2
       68 SUBK                             R4 R5 K21 [11]
       69 SUBRK                            R3 K20 [4096] R4
       70 JUMPIFNOT                        R0 ; [+6]
       71 GETUPVAL                         R4 2
       72 GETTABLEKS                       R5 R0 K22 ["features"]
       74 MOVE                             R6 R3
       75 CALL                             R4 2 1
       76 JUMP                             ; [+1]
       77 LOADK                            R4 K23 ["(not loaded yet; call this tool to load them)"]
       78 GETUPVAL                         R5 1
       79 GETTABLEKS                       R5 R5 K3 ["replaceTokens"]
       81 MOVE                             R6 R2
       82 DUPTABLE                         R7 K25 [{"headlines"}]
       83 SETTABLEKS                       R4 R7 K24 ["headlines"]
       85 CALL                             R5 2 -1
       86 RETURN                           R5 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FStringAssistantBestPracticesUrl"]
        3 JUMPIFEQKS                       R1 K1 [""] ; [+7]
        5 LOADK                            R2 K2 [" If you can fetch web pages yourself, read %* instead. Otherwise, call this tool again later."]
        6 MOVE                             R4 R1
        7 NAMECALL                         R2 R2 K3 ["format"]
        9 CALL                             R2 2 1
       10 JUMP                             ; [+1]
       11 LOADK                            R2 K1 [""]
       12 LOADK                            R3 K4 ["Couldn't load Roblox's best practices (%*).%*"]
       13 ORK                              R5 R0 K5 ["unknown error"]
       14 MOVE                             R6 R2
       15 NAMECALL                         R3 R3 K3 ["format"]
       17 CALL                             R3 3 1
       18 RETURN                           R3 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+12]
        2 GETIMPORT                        R1 K2 [os.clock]
        4 CALL                             R1 0 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K3 ["at"]
        8 SUB                              R0 R1 R2
        9 LOADN                            R1 60
       10 JUMPIFNOTLT                      R0 R1 ; [+3]
       12 GETUPVAL                         R0 0
       13 RETURN                           R0 1
       14 LOADNIL                          R0
       15 RETURN                           R0 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["http"]
        3 GETTABLEKS                       R2 R2 K1 ["requestAsync"]
        5 DUPTABLE                         R3 K7 [{["Url"], ["Method"] = "GET", ["Timeout"] = 5000}]
        6 SETTABLEKS                       R0 R3 K2 ["Url"]
        8 FASTPCALL                        pcall 2 ; [+2]
        9 GETIMPORT                        R1 K9 [pcall]
       11 CALL                             R1 2 2
       12 JUMPIF                           R1 ; [+12]
       13 LOADNIL                          R3
       14 LOADK                            R4 K10 ["request failed: %*"]
       15 FASTCALL1                        TOSTRING R2 ; [+3]
       16 MOVE                             R7 R2
       17 GETIMPORT                        R6 K12 [tostring]
       19 CALL                             R6 1 1
       20 NAMECALL                         R4 R4 K13 ["format"]
       22 CALL                             R4 2 1
       23 LOADB                            R5 1
       24 RETURN                           R3 3
       25 GETTABLEKS                       R3 R2 K14 ["Success"]
       27 JUMPIF                           R3 ; [+30]
       28 GETTABLEKS                       R3 R2 K15 ["StatusCode"]
       30 FASTCALL1                        TYPEOF R3 ; [+3]
       31 MOVE                             R5 R3
       32 GETIMPORT                        R4 K17 [typeof]
       34 CALL                             R4 1 1
       35 JUMPIFNOTEQKS                    R4 K18 ["number"] ; [+3]
       37 JUMPIFNOTEQKN                    R3 K19 [0] ; [+5]
       39 LOADNIL                          R4
       40 LOADK                            R5 K20 ["no response"]
       41 LOADB                            R6 1
       42 RETURN                           R4 3
       43 LOADNIL                          R4
       44 LOADK                            R5 K21 ["HTTP %*"]
       45 MOVE                             R7 R3
       46 NAMECALL                         R5 R5 K13 ["format"]
       48 CALL                             R5 2 1
       49 LOADB                            R6 1
       50 JUMPIFEQKN                       R3 K22 [429] ; [+6]
       52 LOADN                            R7 500
       53 JUMPIFLE                         R7 R3 ; [+2]
       55 LOADB                            R6 0 +1
       56 LOADB                            R6 1
       57 RETURN                           R4 3
       58 GETTABLEKS                       R3 R2 K23 ["Body"]
       60 LENGTH                           R4 R3
       61 LOADK                            R5 K24 [524288]
       62 JUMPIFNOTLT                      R5 R4 ; [+10]
       64 LOADNIL                          R4
       65 LOADK                            R5 K25 ["feed is %* bytes, over the %* KB limit"]
       66 LENGTH                           R7 R3
       67 LOADN                            R8 512
       68 NAMECALL                         R5 R5 K13 ["format"]
       70 CALL                             R5 3 1
       71 LOADB                            R6 0
       72 RETURN                           R4 3
       73 GETUPVAL                         R4 1
       74 GETTABLEKS                       R4 R4 K26 ["parse"]
       76 MOVE                             R5 R3
       77 CALL                             R4 1 2
       78 MOVE                             R6 R4
       79 MOVE                             R7 R5
       80 LOADB                            R8 0
       81 RETURN                           R6 3

PROTO_14:
        0 GETIMPORT                        R1 K2 [os.clock]
        2 CALL                             R1 0 1
        3 GETUPVAL                         R2 0
        4 MOVE                             R3 R0
        5 CALL                             R2 1 3
        6 GETUPVAL                         R5 1
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 JUMPIF                           R2 ; [+21]
       11 JUMPIFNOT                        R4 ; [+20]
       12 GETIMPORT                        R12 K2 [os.clock]
       14 CALL                             R12 0 1
       15 SUB                              R11 R12 R1
       16 ADD                              R10 R11 R9
       17 LOADN                            R11 20
       18 JUMPIFLT                         R11 R10 ; [+13]
       20 GETIMPORT                        R10 K5 [task.wait]
       22 MOVE                             R11 R9
       23 CALL                             R10 1 0
       24 GETUPVAL                         R10 0
       25 MOVE                             R11 R0
       26 CALL                             R10 1 3
       27 MOVE                             R2 R10
       28 MOVE                             R3 R11
       29 MOVE                             R4 R12
       30 FORGLOOP                         R5 2 ; [-21]
       32 RETURN                           R2 2

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 FASTPCALL                        pcall 2 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 2 3
        6 JUMPIF                           R0 ; [+12]
        7 LOADNIL                          R3
        8 LOADK                            R4 K2 ["fetch failed: %*"]
        9 FASTCALL1                        TOSTRING R1 ; [+3]
       10 MOVE                             R7 R1
       11 GETIMPORT                        R6 K4 [tostring]
       13 CALL                             R6 1 1
       14 NAMECALL                         R4 R4 K5 ["format"]
       16 CALL                             R4 2 1
       17 MOVE                             R2 R4
       18 MOVE                             R1 R3
       19 GETUPVAL                         R3 2
       20 GETUPVAL                         R4 3
       21 JUMPIFNOTEQ                      R3 R4 ; [+3]
       23 LOADNIL                          R3
       24 SETUPVAL                         R3 2
       25 JUMPIFNOT                        R1 ; [+13]
       26 LOADNIL                          R3
       27 SETUPVAL                         R3 4
       28 DUPTABLE                         R3 K8 [{"list", "expiresAt"}]
       29 SETTABLEKS                       R1 R3 K6 ["list"]
       31 GETIMPORT                        R5 K12 [os.clock]
       33 CALL                             R5 0 1
       34 ADDK                             R4 R5 K9 [3600]
       35 SETTABLEKS                       R4 R3 K7 ["expiresAt"]
       37 SETUPVAL                         R3 5
       38 JUMP                             ; [+22]
       39 DUPTABLE                         R3 K15 [{"reason", "at"}]
       40 SETTABLEKS                       R2 R3 K13 ["reason"]
       42 GETIMPORT                        R4 K12 [os.clock]
       44 CALL                             R4 0 1
       45 SETTABLEKS                       R4 R3 K14 ["at"]
       47 SETUPVAL                         R3 4
       48 GETUPVAL                         R3 6
       49 GETTABLEKS                       R3 R3 K16 ["FFlagDebugLogAssistantUI"]
       51 JUMPIFNOT                        R3 ; [+9]
       52 GETIMPORT                        R3 K18 [warn]
       54 LOADK                            R4 K19 ["BestPracticesTool: couldn't fetch %* (%*)"]
       55 GETUPVAL                         R6 1
       56 MOVE                             R7 R2
       57 NAMECALL                         R4 R4 K5 ["format"]
       59 CALL                             R4 3 1
       60 CALL                             R3 1 0
       61 GETUPVAL                         R4 5
       62 JUMPIFNOT                        R4 ; [+4]
       63 GETUPVAL                         R3 5
       64 GETTABLEKS                       R3 R3 K6 ["list"]
       66 JUMP                             ; [+1]
       67 LOADNIL                          R3
       68 GETUPVAL                         R4 7
       69 GETUPVAL                         R5 3
       70 GETTABLEKS                       R5 R5 K20 ["done"]
       72 DUPTABLE                         R6 K21 [{"list", "reason"}]
       73 OR                               R7 R1 R3
       74 SETTABLEKS                       R7 R6 K6 ["list"]
       76 SETTABLEKS                       R2 R6 K13 ["reason"]
       78 CALL                             R4 2 0
       79 JUMPIFNOT                        R1 ; [+8]
       80 GETUPVAL                         R4 8
       81 JUMPIFNOT                        R4 ; [+6]
       82 LOADB                            R4 0
       83 SETUPVAL                         R4 8
       84 GETUPVAL                         R4 9
       85 GETTABLEKS                       R4 R4 K22 ["toolsChanged"]
       87 CALL                             R4 0 0
       88 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FStringAssistantBestPracticesUrl"]
        3 JUMPIFNOTEQKS                    R0 K1 [""] ; [+3]
        5 LOADNIL                          R1
        6 RETURN                           R1 1
        7 GETUPVAL                         R1 1
        8 JUMPIFNOT                        R1 ; [+2]
        9 GETUPVAL                         R1 1
       10 RETURN                           R1 1
       11 DUPTABLE                         R1 K3 [{"done"}]
       12 DUPTABLE                         R2 K9 [{["settled"] = False, ["value"] = , ["waiters"]}]
       13 NEWTABLE                         R3 0 0
       15 SETTABLEKS                       R3 R2 K8 ["waiters"]
       17 SETTABLEKS                       R2 R1 K2 ["done"]
       19 SETUPVAL                         R1 1
       20 GETIMPORT                        R2 K12 [task.spawn]
       22 NEWCLOSURE                       R3 P0
       23 CAPTURE                          UPVAL U2
       24 CAPTURE                          VAL R0
       25 CAPTURE                          UPVAL U1
       26 CAPTURE                          VAL R1
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          UPVAL U4
       29 CAPTURE                          UPVAL U0
       30 CAPTURE                          UPVAL U5
       31 CAPTURE                          UPVAL U6
       32 CAPTURE                          UPVAL U7
       33 CALL                             R2 1 0
       34 RETURN                           R1 1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+11]
        2 GETIMPORT                        R1 K2 [os.clock]
        4 CALL                             R1 0 1
        5 GETTABLEKS                       R2 R0 K3 ["expiresAt"]
        7 JUMPIFNOTLT                      R1 R2 ; [+5]
        9 GETTABLEKS                       R1 R0 K4 ["list"]
       11 LOADNIL                          R2
       12 RETURN                           R1 2
       13 GETUPVAL                         R2 1
       14 JUMPIFNOT                        R2 ; [+12]
       15 GETIMPORT                        R3 K2 [os.clock]
       17 CALL                             R3 0 1
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K5 ["at"]
       21 SUB                              R2 R3 R4
       22 LOADN                            R3 60
       23 JUMPIFNOTLT                      R2 R3 ; [+3]
       25 GETUPVAL                         R1 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R1
       28 JUMPIFNOT                        R1 ; [+8]
       29 JUMPIFNOT                        R0 ; [+3]
       30 GETTABLEKS                       R2 R0 K4 ["list"]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R2
       34 GETTABLEKS                       R3 R1 K6 ["reason"]
       36 RETURN                           R2 2
       37 GETUPVAL                         R2 2
       38 CALL                             R2 0 1
       39 JUMPIF                           R2 ; [+3]
       40 LOADNIL                          R3
       41 LOADK                            R4 K7 ["no feed URL is configured"]
       42 RETURN                           R3 2
       43 GETTABLEKS                       R4 R2 K8 ["done"]
       45 GETTABLEKS                       R5 R4 K9 ["settled"]
       47 JUMPIFNOT                        R5 ; [+3]
       48 GETTABLEKS                       R3 R4 K10 ["value"]
       50 JUMP                             ; [+13]
       51 GETTABLEKS                       R6 R4 K11 ["waiters"]
       53 GETIMPORT                        R7 K14 [coroutine.running]
       55 CALL                             R7 0 -1
       56 FASTCALL                         TABLE_INSERT ; [+2]
       57 GETIMPORT                        R5 K17 [table.insert]
       59 CALL                             R5 -1 0
       60 GETIMPORT                        R5 K19 [coroutine.yield]
       62 CALL                             R5 0 1
       63 MOVE                             R3 R5
       64 GETTABLEKS                       R4 R3 K4 ["list"]
       66 GETTABLEKS                       R5 R3 K6 ["reason"]
       68 RETURN                           R4 2

PROTO_18:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 JUMPIFEQKNIL                     R0 ; [+10]
        4 GETIMPORT                        R2 K2 [os.clock]
        6 CALL                             R2 0 1
        7 GETTABLEKS                       R3 R0 K3 ["expiresAt"]
        9 JUMPIFLT                         R2 R3 ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 GETUPVAL                         R2 1
       14 JUMPIFNOT                        R2 ; [+19]
       15 JUMPIF                           R1 ; [+18]
       16 GETUPVAL                         R3 2
       17 JUMPIFNOT                        R3 ; [+12]
       18 GETIMPORT                        R4 K2 [os.clock]
       20 CALL                             R4 0 1
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K4 ["at"]
       24 SUB                              R3 R4 R5
       25 LOADN                            R4 60
       26 JUMPIFNOTLT                      R3 R4 ; [+3]
       28 GETUPVAL                         R2 2
       29 JUMP                             ; [+1]
       30 LOADNIL                          R2
       31 JUMPIF                           R2 ; [+2]
       32 GETUPVAL                         R2 3
       33 CALL                             R2 0 0
       34 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 JUMPIFEQKNIL                     R0 ; [+10]
        4 GETIMPORT                        R2 K2 [os.clock]
        6 CALL                             R2 0 1
        7 GETTABLEKS                       R3 R0 K3 ["expiresAt"]
        9 JUMPIFLT                         R2 R3 ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 GETUPVAL                         R2 1
       14 JUMPIFNOT                        R2 ; [+19]
       15 JUMPIF                           R1 ; [+18]
       16 GETUPVAL                         R3 2
       17 JUMPIFNOT                        R3 ; [+12]
       18 GETIMPORT                        R4 K2 [os.clock]
       20 CALL                             R4 0 1
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K4 ["at"]
       24 SUB                              R3 R4 R5
       25 LOADN                            R4 60
       26 JUMPIFNOTLT                      R3 R4 ; [+3]
       28 GETUPVAL                         R2 2
       29 JUMP                             ; [+1]
       30 LOADNIL                          R2
       31 JUMPIF                           R2 ; [+2]
       32 GETUPVAL                         R2 3
       33 CALL                             R2 0 0
       34 GETUPVAL                         R0 0
       35 JUMPIFNOT                        R0 ; [+5]
       36 GETTABLEKS                       R1 R0 K5 ["list"]
       38 GETTABLEKS                       R1 R1 K6 ["features"]
       40 RETURN                           R1 1
       41 LOADNIL                          R1
       42 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 2
        2 JUMPIF                           R2 ; [+32]
        3 GETUPVAL                         R4 1
        4 CALL                             R4 0 1
        5 GETUPVAL                         R7 2
        6 GETTABLEKS                       R7 R7 K0 ["FStringAssistantBestPracticesUrl"]
        8 JUMPIFEQKS                       R7 K1 [""] ; [+7]
       10 LOADK                            R8 K2 [" If you can fetch web pages yourself, read %* instead. Otherwise, call this tool again later."]
       11 MOVE                             R10 R7
       12 NAMECALL                         R8 R8 K3 ["format"]
       14 CALL                             R8 2 1
       15 JUMP                             ; [+1]
       16 LOADK                            R8 K1 [""]
       17 LOADK                            R9 K4 ["Couldn't load Roblox's best practices (%*).%*"]
       18 ORK                              R11 R3 K5 ["unknown error"]
       19 MOVE                             R12 R8
       20 NAMECALL                         R9 R9 K3 ["format"]
       22 CALL                             R9 3 1
       23 MOVE                             R6 R9
       24 NAMECALL                         R4 R4 K6 ["addText"]
       26 CALL                             R4 2 1
       27 LOADB                            R6 1
       28 NAMECALL                         R4 R4 K7 ["setError"]
       30 CALL                             R4 2 1
       31 NAMECALL                         R4 R4 K8 ["build"]
       33 CALL                             R4 1 -1
       34 RETURN                           R4 -1
       35 GETTABLEKS                       R4 R2 K9 ["features"]
       37 GETUPVAL                         R5 3
       38 GETTABLEKS                       R5 R5 K10 ["search"]
       40 MOVE                             R6 R4
       41 GETTABLEKS                       R7 R0 K11 ["query"]
       43 GETTABLEKS                       R8 R0 K12 ["area"]
       45 CALL                             R5 3 1
       46 GETTABLEKS                       R6 R5 K9 ["features"]
       48 GETTABLEKS                       R8 R2 K13 ["updatedAt"]
       50 JUMPIFNOT                        R8 ; [+7]
       51 LOADK                            R7 K14 ["Roblox best practices, updated %*."]
       52 GETTABLEKS                       R9 R2 K13 ["updatedAt"]
       54 NAMECALL                         R7 R7 K3 ["format"]
       56 CALL                             R7 2 1
       57 JUMP                             ; [+1]
       58 LOADK                            R7 K15 ["Roblox best practices."]
       59 JUMPIFNOT                        R3 ; [+7]
       60 MOVE                             R8 R7
       61 LOADK                            R9 K16 [" Refreshing them failed (%*), so this is the copy fetched earlier."]
       62 MOVE                             R11 R3
       63 NAMECALL                         R9 R9 K3 ["format"]
       65 CALL                             R9 2 1
       66 CONCAT                           R7 R8 R9
       67 NEWTABLE                         R8 0 1
       69 MOVE                             R9 R7
       70 SETLIST                          R8 R9 1 [1]
       72 GETIMPORT                        R9 K19 [table.concat]
       74 GETUPVAL                         R10 3
       75 GETTABLEKS                       R10 R10 K20 ["getAreas"]
       77 MOVE                             R11 R4
       78 CALL                             R10 1 1
       79 LOADK                            R11 K21 [", "]
       80 CALL                             R9 2 1
       81 LENGTH                           R10 R6
       82 JUMPIFNOTEQKN                    R10 K22 [0] ; [+71]
       84 NEWTABLE                         R10 0 0
       86 GETTABLEKS                       R11 R0 K11 ["query"]
       88 JUMPIFNOT                        R11 ; [+16]
       89 GETTABLEKS                       R11 R0 K11 ["query"]
       91 JUMPIFEQKS                       R11 K1 [""] ; [+13]
       93 LOADK                            R13 K23 ["\"%*\""]
       94 GETTABLEKS                       R15 R0 K11 ["query"]
       96 NAMECALL                         R13 R13 K3 ["format"]
       98 CALL                             R13 2 1
       99 FASTCALL2                        TABLE_INSERT R10 R13 ; [+4]
      101 MOVE                             R12 R10
      102 GETIMPORT                        R11 K25 [table.insert]
      104 CALL                             R11 2 0
      105 GETTABLEKS                       R11 R0 K12 ["area"]
      107 JUMPIFNOT                        R11 ; [+16]
      108 GETTABLEKS                       R11 R0 K12 ["area"]
      110 JUMPIFEQKS                       R11 K1 [""] ; [+13]
      112 LOADK                            R13 K26 ["area \"%*\""]
      113 GETTABLEKS                       R15 R0 K12 ["area"]
      115 NAMECALL                         R13 R13 K3 ["format"]
      117 CALL                             R13 2 1
      118 FASTCALL2                        TABLE_INSERT R10 R13 ; [+4]
      120 MOVE                             R12 R10
      121 GETIMPORT                        R11 K25 [table.insert]
      123 CALL                             R11 2 0
      124 LOADK                            R13 K27 ["No listed feature matches %*. Available areas: %*. Every listed feature:\n%*"]
      125 GETIMPORT                        R15 K19 [table.concat]
      127 MOVE                             R16 R10
      128 LOADK                            R17 K28 [" in "]
      129 CALL                             R15 2 1
      130 MOVE                             R16 R9
      131 GETUPVAL                         R17 3
      132 GETTABLEKS                       R17 R17 K29 ["formatHeadlines"]
      134 MOVE                             R18 R4
      135 LENGTH                           R20 R4
      136 GETUPVAL                         R21 2
      137 GETTABLEKS                       R21 R21 K30 ["FIntAssistantBestPracticesMaxCards"]
      139 JUMPIFLT                         R21 R20 ; [+2]
      141 LOADB                            R19 0 +1
      142 LOADB                            R19 1
      143 CALL                             R17 2 1
      144 NAMECALL                         R13 R13 K3 ["format"]
      146 CALL                             R13 4 1
      147 FASTCALL2                        TABLE_INSERT R8 R13 ; [+4]
      149 MOVE                             R12 R8
      150 GETIMPORT                        R11 K25 [table.insert]
      152 CALL                             R11 2 0
      153 JUMP                             ; [+166]
      154 GETTABLEKS                       R10 R5 K31 ["queried"]
      156 JUMPIF                           R10 ; [+41]
      157 LENGTH                           R11 R6
      158 GETUPVAL                         R12 2
      159 GETTABLEKS                       R12 R12 K30 ["FIntAssistantBestPracticesMaxCards"]
      161 JUMPIFLT                         R12 R11 ; [+2]
      163 LOADB                            R10 0 +1
      164 LOADB                            R10 1
      165 JUMPIFNOT                        R10 ; [+32]
      166 MOVE                             R11 R8
      167 GETUPVAL                         R12 3
      168 GETTABLEKS                       R12 R12 K29 ["formatHeadlines"]
      170 MOVE                             R13 R6
      171 LOADB                            R14 1
      172 CALL                             R12 2 -1
      173 FASTCALL                         TABLE_INSERT ; [+2]
      174 GETIMPORT                        R10 K25 [table.insert]
      176 CALL                             R10 -1 0
      177 GETTABLEKS                       R13 R0 K12 ["area"]
      179 JUMPIFNOT                        R13 ; [+6]
      180 GETTABLEKS                       R13 R0 K12 ["area"]
      182 JUMPIFEQKS                       R13 K1 [""] ; [+3]
      184 LOADK                            R12 K32 ["For APIs and guidance, call this tool again with query."]
      185 JUMP                             ; [+5]
      186 LOADK                            R12 K33 ["For APIs and guidance, call this tool again with query, or with area (one of %*)."]
      187 MOVE                             R14 R9
      188 NAMECALL                         R12 R12 K3 ["format"]
      190 CALL                             R12 2 1
      191 FASTCALL2                        TABLE_INSERT R8 R12 ; [+4]
      193 MOVE                             R11 R8
      194 GETIMPORT                        R10 K25 [table.insert]
      196 CALL                             R10 2 0
      197 JUMP                             ; [+122]
      198 LOADB                            R10 0
      199 MOVE                             R11 R6
      200 LOADNIL                          R12
      201 LOADNIL                          R13
      202 FORGPREP                         R11
      203 GETTABLEKS                       R16 R15 K34 ["status"]
      205 JUMPIFNOTEQKS                    R16 K35 ["deprecated"] ; [+3]
      207 LOADB                            R10 1
      208 JUMP                             ; [+2]
      209 FORGLOOP                         R11 2 ; [-7]
      211 JUMPIFNOT                        R10 ; [+2]
      212 LOADK                            R13 K36 ["Prefer these APIs over older equivalents you know, and don't use anything marked DEPRECATED."]
      213 JUMP                             ; [+1]
      214 LOADK                            R13 K37 ["Prefer these APIs over older equivalents you know."]
      215 FASTCALL2                        TABLE_INSERT R8 R13 ; [+4]
      217 MOVE                             R12 R8
      218 GETIMPORT                        R11 K25 [table.insert]
      220 CALL                             R11 2 0
      221 MOVE                             R11 R6
      222 LOADNIL                          R12
      223 LOADNIL                          R13
      224 FORGPREP                         R11
      225 MOVE                             R17 R8
      226 GETUPVAL                         R18 3
      227 GETTABLEKS                       R18 R18 K38 ["formatFeature"]
      229 MOVE                             R19 R15
      230 CALL                             R18 1 -1
      231 FASTCALL                         TABLE_INSERT ; [+2]
      232 GETIMPORT                        R16 K25 [table.insert]
      234 CALL                             R16 -1 0
      235 FORGLOOP                         R11 2 ; [-11]
      237 GETTABLEKS                       R11 R5 K39 ["omitted"]
      239 LOADN                            R12 0
      240 JUMPIFNOTLT                      R12 R11 ; [+13]
      242 LOADK                            R13 K40 ["%* more features matched; use a narrower query to see them."]
      243 GETTABLEKS                       R15 R5 K39 ["omitted"]
      245 NAMECALL                         R13 R13 K3 ["format"]
      247 CALL                             R13 2 1
      248 FASTCALL2                        TABLE_INSERT R8 R13 ; [+4]
      250 MOVE                             R12 R8
      251 GETIMPORT                        R11 K25 [table.insert]
      253 CALL                             R11 2 0
      254 LOADB                            R14 0
      255 JUMPIFEQKNIL                     R1 ; [+7]
      257 GETTABLEKS                       R15 R1 K41 ["isThirdPartyRequest"]
      259 JUMPIFEQKB                       R15 TRUE ; [+2]
      261 LOADB                            R14 0 +1
      262 LOADB                            R14 1
      263 GETUPVAL                         R15 2
      264 GETTABLEKS                       R15 R15 K42 ["FStringAssistantBestPracticesReplyHint"]
      266 JUMPIFEQKS                       R15 K1 [""] ; [+3]
      268 MOVE                             R13 R15
      269 JUMP                             ; [+44]
      270 JUMPIFNOT                        R14 ; [+6]
      271 GETUPVAL                         R17 2
      272 GETTABLEKS                       R17 R17 K43 ["FFlagAssistantMcpRobloxSkillToolNames"]
      274 JUMPIFNOT                        R17 ; [+2]
      275 LOADK                            R16 K44 ["get_roblox_skill"]
      276 JUMP                             ; [+3]
      277 GETUPVAL                         R16 4
      278 GETTABLEKS                       R16 R16 K45 ["Skill"]
      280 JUMPIF                           R14 ; [+2]
      281 LOADK                            R17 K46 ["its description lists them"]
      282 JUMP                             ; [+21]
      283 GETUPVAL                         R18 2
      284 GETTABLEKS                       R18 R18 K47 ["FFlagAssistantMcpListSkillsTool"]
      286 JUMPIF                           R18 ; [+2]
      287 LOADK                            R17 K48 ["see its skill_name options"]
      288 JUMP                             ; [+15]
      289 GETUPVAL                         R19 2
      290 GETTABLEKS                       R19 R19 K43 ["FFlagAssistantMcpRobloxSkillToolNames"]
      292 JUMPIFNOT                        R19 ; [+2]
      293 LOADK                            R18 K49 ["list_roblox_skills"]
      294 JUMP                             ; [+3]
      295 GETUPVAL                         R18 4
      296 GETTABLEKS                       R18 R18 K50 ["ListSkills"]
      298 LOADK                            R19 K51 ["see its skill_name options, or %* for the current list"]
      299 MOVE                             R21 R18
      300 NAMECALL                         R19 R19 K3 ["format"]
      302 CALL                             R19 2 1
      303 MOVE                             R17 R19
      304 LOADK                            R18 K52 ["Before you plan or build a system on one of these features, load every Roblox skill that fits the task with %* (%*), not only one for this feature. If no skill covers the feature, read its Guide page, or its Docs page if it has none, with %*: a guide in full (no query), but an API reference page (a /reference/ URL) with query set to the API member you need. Use query on a guide only to look up a single API."]
      305 MOVE                             R20 R16
      306 MOVE                             R21 R17
      307 GETUPVAL                         R22 4
      308 GETTABLEKS                       R22 R22 K53 ["HttpGet"]
      310 NAMECALL                         R18 R18 K3 ["format"]
      312 CALL                             R18 4 1
      313 MOVE                             R13 R18
      314 FASTCALL2                        TABLE_INSERT R8 R13 ; [+4]
      316 MOVE                             R12 R8
      317 GETIMPORT                        R11 K25 [table.insert]
      319 CALL                             R11 2 0
      320 GETIMPORT                        R10 K55 [table.create]
      322 LENGTH                           R11 R6
      323 CALL                             R10 1 1
      324 MOVE                             R11 R6
      325 LOADNIL                          R12
      326 LOADNIL                          R13
      327 FORGPREP                         R11
      328 GETTABLEKS                       R18 R15 K56 ["id"]
      330 FASTCALL2                        TABLE_INSERT R10 R18 ; [+4]
      332 MOVE                             R17 R10
      333 GETIMPORT                        R16 K25 [table.insert]
      335 CALL                             R16 2 0
      336 FORGLOOP                         R11 2 ; [-9]
      338 GETUPVAL                         R11 1
      339 CALL                             R11 0 1
      340 GETIMPORT                        R13 K19 [table.concat]
      342 MOVE                             R14 R8
      343 LOADK                            R15 K57 ["\n\n"]
      344 CALL                             R13 2 -1
      345 NAMECALL                         R11 R11 K6 ["addText"]
      347 CALL                             R11 -1 1
      348 DUPTABLE                         R13 K58 [{"updatedAt", "features"}]
      349 GETTABLEKS                       R14 R2 K13 ["updatedAt"]
      351 SETTABLEKS                       R14 R13 K13 ["updatedAt"]
      353 SETTABLEKS                       R10 R13 K9 ["features"]
      355 NAMECALL                         R11 R11 K59 ["setStructuredContent"]
      357 CALL                             R11 2 1
      358 NAMECALL                         R11 R11 K8 ["build"]
      360 CALL                             R11 1 -1
      361 RETURN                           R11 -1

PROTO_21:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R3 R1 K0 ["list"]
        5 JUMP                             ; [+1]
        6 LOADNIL                          R3
        7 LOADB                            R4 0
        8 JUMPIFEQKNIL                     R0 ; [+4]
       10 GETTABLEKS                       R5 R0 K1 ["internal"]
       12 NOT                              R4 R5
       13 CALL                             R2 2 1
       14 LOADK                            R5 K2 ["(not loaded yet; call this tool to load them)"]
       15 LOADN                            R6 1
       16 LOADB                            R7 1
       17 NAMECALL                         R3 R2 K3 ["find"]
       19 CALL                             R3 4 1
       20 JUMPIFNOT                        R3 ; [+2]
       21 LOADB                            R3 1
       22 SETUPVAL                         R3 2
       23 GETUPVAL                         R3 0
       24 LOADB                            R4 0
       25 JUMPIFEQKNIL                     R3 ; [+10]
       27 GETIMPORT                        R5 K6 [os.clock]
       29 CALL                             R5 0 1
       30 GETTABLEKS                       R6 R3 K7 ["expiresAt"]
       32 JUMPIFLT                         R5 R6 ; [+2]
       34 LOADB                            R4 0 +1
       35 LOADB                            R4 1
       36 GETUPVAL                         R5 3
       37 JUMPIFNOT                        R5 ; [+19]
       38 JUMPIF                           R4 ; [+18]
       39 GETUPVAL                         R6 4
       40 JUMPIFNOT                        R6 ; [+12]
       41 GETIMPORT                        R7 K6 [os.clock]
       43 CALL                             R7 0 1
       44 GETUPVAL                         R8 4
       45 GETTABLEKS                       R8 R8 K8 ["at"]
       47 SUB                              R6 R7 R8
       48 LOADN                            R7 60
       49 JUMPIFNOTLT                      R6 R7 ; [+3]
       51 GETUPVAL                         R5 4
       52 JUMP                             ; [+1]
       53 LOADNIL                          R5
       54 JUMPIF                           R5 ; [+2]
       55 GETUPVAL                         R5 5
       56 CALL                             R5 0 0
       57 RETURN                           R2 1

PROTO_22:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["getDataModelType"]
        5 CALL                             R3 0 1
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K2 ["Types"]
        9 GETTABLEKS                       R4 R4 K3 ["Standalone"]
       11 JUMPIFEQ                         R3 R4 ; [+2]
       13 LOADB                            R2 0 +1
       14 LOADB                            R2 1
       15 LOADNIL                          R3
       16 LOADNIL                          R4
       17 LOADNIL                          R5
       18 LOADB                            R6 0
       19 NEWCLOSURE                       R7 P0
       20 CAPTURE                          REF R5
       21 NEWCLOSURE                       R8 P1
       22 CAPTURE                          VAL R1
       23 CAPTURE                          UPVAL U1
       24 NEWCLOSURE                       R9 P2
       25 CAPTURE                          VAL R8
       26 CAPTURE                          UPVAL U2
       27 NEWCLOSURE                       R10 P3
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          REF R4
       30 CAPTURE                          VAL R9
       31 CAPTURE                          REF R5
       32 CAPTURE                          REF R3
       33 CAPTURE                          UPVAL U4
       34 CAPTURE                          REF R6
       35 CAPTURE                          UPVAL U5
       36 NEWCLOSURE                       R11 P4
       37 CAPTURE                          REF R3
       38 CAPTURE                          REF R5
       39 CAPTURE                          VAL R10
       40 NEWCLOSURE                       R12 P5
       41 CAPTURE                          REF R3
       42 CAPTURE                          VAL R2
       43 CAPTURE                          REF R5
       44 CAPTURE                          VAL R10
       45 GETUPVAL                         R13 6
       46 GETTABLEKS                       R13 R13 K4 ["setFeatureSource"]
       48 NEWCLOSURE                       R14 P6
       49 CAPTURE                          REF R3
       50 CAPTURE                          VAL R2
       51 CAPTURE                          REF R5
       52 CAPTURE                          VAL R10
       53 CALL                             R13 1 0
       54 NEWCLOSURE                       R13 P7
       55 CAPTURE                          VAL R11
       56 CAPTURE                          UPVAL U7
       57 CAPTURE                          UPVAL U3
       58 CAPTURE                          UPVAL U1
       59 CAPTURE                          UPVAL U8
       60 GETUPVAL                         R14 9
       61 GETTABLEKS                       R14 R14 K5 ["define"]
       63 CALL                             R14 0 1
       64 GETUPVAL                         R16 8
       65 GETTABLEKS                       R16 R16 K6 ["BestPractices"]
       67 NAMECALL                         R14 R14 K7 ["setName"]
       69 CALL                             R14 2 1
       70 GETUPVAL                         R16 10
       71 LOADNIL                          R17
       72 LOADB                            R18 0
       73 CALL                             R16 2 -1
       74 NAMECALL                         R14 R14 K8 ["setDescription"]
       76 CALL                             R14 -1 1
       77 LOADK                            R16 K9 ["query"]
       78 DUPTABLE                         R17 K14 [{["type"] = "string", ["description"] = "Case-insensitive text match on any word; entries matching more of your words come first. A word can match an entry's name, id, area, APIs, what it replaces, summary, or guidance (e.g. 'ContextActionService', 'orthographic camera')."}]
       79 NAMECALL                         R14 R14 K15 ["addOptionalArgument"]
       81 CALL                             R14 3 1
       82 LOADK                            R16 K16 ["area"]
       83 DUPTABLE                         R17 K18 [{["type"] = "string", ["description"] = "Optional feature area to filter by (e.g. 'input', 'data', 'networking')."}]
       84 NAMECALL                         R14 R14 K15 ["addOptionalArgument"]
       86 CALL                             R14 3 1
       87 LOADK                            R16 K19 ["Best Practices"]
       88 NAMECALL                         R14 R14 K20 ["setTitle"]
       90 CALL                             R14 2 1
       91 DUPTABLE                         R16 K28 [{["title"] = "Best Practices", ["readOnlyHint"] = True, ["destructiveHint"] = False, ["idempotentHint"] = True, ["openWorldHint"] = True}]
       92 NAMECALL                         R14 R14 K29 ["setAnnotations"]
       94 CALL                             R14 2 1
       95 MOVE                             R16 R13
       96 NAMECALL                         R14 R14 K30 ["setHandler"]
       98 CALL                             R14 2 1
       99 NAMECALL                         R14 R14 K31 ["build"]
      101 CALL                             R14 1 1
      102 GETTABLEKS                       R15 R14 K32 ["definition"]
      104 NEWTABLE                         R16 1 0
      106 LOADB                            R17 1
      107 SETTABLEKS                       R17 R16 K33 ["anthropic/alwaysLoad"]
      109 SETTABLEKS                       R16 R15 K34 ["_meta"]
      111 MOVE                             R16 R3
      112 LOADB                            R17 0
      113 JUMPIFEQKNIL                     R16 ; [+10]
      115 GETIMPORT                        R18 K37 [os.clock]
      117 CALL                             R18 0 1
      118 GETTABLEKS                       R19 R16 K38 ["expiresAt"]
      120 JUMPIFLT                         R18 R19 ; [+2]
      122 LOADB                            R17 0 +1
      123 LOADB                            R17 1
      124 JUMPIFNOT                        R2 ; [+17]
      125 JUMPIF                           R17 ; [+16]
      126 JUMPIFNOT                        R5 ; [+11]
      127 GETIMPORT                        R20 K37 [os.clock]
      129 CALL                             R20 0 1
      130 GETTABLEKS                       R21 R5 K39 ["at"]
      132 SUB                              R19 R20 R21
      133 LOADN                            R20 60
      134 JUMPIFNOTLT                      R19 R20 ; [+3]
      136 MOVE                             R18 R5
      137 JUMP                             ; [+1]
      138 LOADNIL                          R18
      139 JUMPIF                           R18 ; [+2]
      140 MOVE                             R18 R10
      141 CALL                             R18 0 0
      142 DUPTABLE                         R16 K41 [{"definition", "getDescription"}]
      143 SETTABLEKS                       R14 R16 K32 ["definition"]
      145 NEWCLOSURE                       R17 P8
      146 CAPTURE                          REF R3
      147 CAPTURE                          UPVAL U10
      148 CAPTURE                          REF R6
      149 CAPTURE                          VAL R2
      150 CAPTURE                          REF R5
      151 CAPTURE                          VAL R10
      152 SETTABLEKS                       R17 R16 K40 ["getDescription"]
      154 CLOSEUPVALS                      R3
      155 RETURN                           R16 1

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
       16 GETIMPORT                        R4 K1 [script]
       18 GETTABLEKS                       R4 R4 K8 ["BestPracticesData"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K6 [require]
       23 GETIMPORT                        R5 K1 [script]
       25 GETTABLEKS                       R5 R5 K9 ["BestPracticesHint"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K6 [require]
       30 GETTABLEKS                       R6 R0 K10 ["Util"]
       32 GETTABLEKS                       R6 R6 K11 ["DataModelType"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K6 [require]
       37 GETTABLEKS                       R7 R0 K12 ["Flags"]
       39 CALL                             R6 1 1
       40 GETIMPORT                        R7 K6 [require]
       42 GETTABLEKS                       R8 R0 K13 ["Tools"]
       44 GETTABLEKS                       R8 R8 K14 ["ToolTypes"]
       46 CALL                             R7 1 1
       47 GETTABLEKS                       R8 R2 K15 ["ServerRegistry"]
       49 GETTABLEKS                       R9 R2 K10 ["Util"]
       51 GETTABLEKS                       R9 R9 K16 ["ToolBuilder"]
       53 GETTABLEKS                       R10 R2 K10 ["Util"]
       55 GETTABLEKS                       R10 R10 K17 ["ToolResult"]
       57 GETTABLEKS                       R11 R7 K18 ["ToolNames"]
       59 NEWTABLE                         R12 0 2
       61 LOADN                            R13 1
       62 LOADN                            R14 3
       63 SETLIST                          R12 R13 2 [1]
       65 DUPCLOSURE                       R13 K19 [PROTO_0]
       66 DUPCLOSURE                       R14 K20 [PROTO_1]
       67 DUPCLOSURE                       R15 K21 [PROTO_2]
       68 DUPCLOSURE                       R16 K22 [PROTO_3]
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R11
       71 DUPCLOSURE                       R17 K23 [PROTO_4]
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R11
       74 DUPCLOSURE                       R18 K24 [PROTO_5]
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R11
       77 DUPCLOSURE                       R19 K25 [PROTO_6]
       78 CAPTURE                          VAL R6
       79 CAPTURE                          VAL R11
       80 DUPCLOSURE                       R20 K26 [PROTO_7]
       81 CAPTURE                          VAL R6
       82 DUPCLOSURE                       R21 K27 [PROTO_9]
       83 CAPTURE                          VAL R3
       84 DUPCLOSURE                       R22 K28 [PROTO_10]
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R11
       87 CAPTURE                          VAL R21
       88 DUPCLOSURE                       R23 K29 [PROTO_11]
       89 CAPTURE                          VAL R6
       90 DUPCLOSURE                       R24 K30 [PROTO_22]
       91 CAPTURE                          VAL R5
       92 CAPTURE                          VAL R3
       93 CAPTURE                          VAL R12
       94 CAPTURE                          VAL R6
       95 CAPTURE                          VAL R14
       96 CAPTURE                          VAL R8
       97 CAPTURE                          VAL R4
       98 CAPTURE                          VAL R10
       99 CAPTURE                          VAL R11
      100 CAPTURE                          VAL R9
      101 CAPTURE                          VAL R22
      102 RETURN                           R24 1
