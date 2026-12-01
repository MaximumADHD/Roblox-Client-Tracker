PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantMcpRobloxSkillToolNames"]
        3 JUMPIFNOT                        R1 ; [+2]
        4 LOADK                            R0 K1 ["get_roblox_skill"]
        5 RETURN                           R0 1
        6 GETUPVAL                         R0 1
        7 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantMcpRobloxSkillToolNames"]
        3 JUMPIFNOT                        R1 ; [+2]
        4 LOADK                            R0 K1 ["list_roblox_skills"]
        5 RETURN                           R0 1
        6 GETUPVAL                         R0 1
        7 RETURN                           R0 1

PROTO_2:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["%s+"]
        4 LOADK                            R4 K4 [" "]
        5 CALL                             R1 3 1
        6 GETIMPORT                        R2 K2 [string.gsub]
        8 MOVE                             R3 R1
        9 LOADK                            R4 K5 ["^ "]
       10 LOADK                            R5 K6 [""]
       11 CALL                             R2 3 1
       12 RETURN                           R2 1

PROTO_3:
        0 LENGTH                           R2 R0
        1 JUMPIFNOTLE                      R2 R1 ; [+2]
        3 RETURN                           R0 1
        4 LOADN                            R4 1
        5 SUBK                             R6 R1 K0 [3]
        6 FASTCALL2K                       MATH_MAX R6 K1 ; [+4]
        8 LOADK                            R7 K1 [0]
        9 GETIMPORT                        R5 K4 [math.max]
       11 CALL                             R5 2 1
       12 FASTCALL3                        STRING_SUB R0 R4 R5
       14 MOVE                             R3 R0
       15 GETIMPORT                        R2 K7 [string.sub]
       17 CALL                             R2 3 1
       18 GETIMPORT                        R3 K9 [string.match]
       20 MOVE                             R4 R2
       21 LOADK                            R5 K10 ["^.*() "]
       22 CALL                             R3 2 1
       23 JUMPIFNOT                        R3 ; [+12]
       24 LOADN                            R4 1
       25 JUMPIFNOTLT                      R4 R3 ; [+10]
       27 LOADN                            R6 1
       28 SUBK                             R7 R3 K11 [1]
       29 FASTCALL3                        STRING_SUB R2 R6 R7
       31 MOVE                             R5 R2
       32 GETIMPORT                        R4 K7 [string.sub]
       34 CALL                             R4 3 1
       35 MOVE                             R2 R4
       36 MOVE                             R5 R2
       37 LOADK                            R6 K12 ["..."]
       38 CONCAT                           R4 R5 R6
       39 RETURN                           R4 1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["getAll"]
        5 CALL                             R2 0 3
        6 FORGPREP                         R2
        7 GETUPVAL                         R8 1
        8 GETTABLEKS                       R9 R6 K1 ["name"]
       10 GETTABLE                         R7 R8 R9
       11 JUMPIF                           R7 ; [+15]
       12 GETTABLEKS                       R8 R6 K2 ["description"]
       14 GETIMPORT                        R9 K5 [string.gsub]
       16 MOVE                             R10 R8
       17 LOADK                            R11 K6 ["%s+"]
       18 LOADK                            R12 K7 [" "]
       19 CALL                             R9 3 1
       20 GETIMPORT                        R10 K5 [string.gsub]
       22 MOVE                             R11 R9
       23 LOADK                            R12 K8 ["^ "]
       24 LOADK                            R13 K9 [""]
       25 CALL                             R10 3 1
       26 MOVE                             R7 R10
       27 LOADK                            R11 K10 ["- %*: %*"]
       28 GETTABLEKS                       R13 R6 K1 ["name"]
       30 MOVE                             R14 R7
       31 NAMECALL                         R11 R11 K11 ["format"]
       33 CALL                             R11 3 1
       34 LENGTH                           R12 R11
       35 LOADN                            R13 128
       36 JUMPIFNOTLE                      R12 R13 ; [+3]
       38 MOVE                             R10 R11
       39 JUMP                             ; [+29]
       40 LOADN                            R14 1
       41 LOADN                            R15 125
       42 FASTCALL3                        STRING_SUB R11 R14 R15
       44 MOVE                             R13 R11
       45 GETIMPORT                        R12 K13 [string.sub]
       47 CALL                             R12 3 1
       48 GETIMPORT                        R13 K15 [string.match]
       50 MOVE                             R14 R12
       51 LOADK                            R15 K16 ["^.*() "]
       52 CALL                             R13 2 1
       53 JUMPIFNOT                        R13 ; [+12]
       54 LOADN                            R14 1
       55 JUMPIFNOTLT                      R14 R13 ; [+10]
       57 LOADN                            R16 1
       58 SUBK                             R17 R13 K17 [1]
       59 FASTCALL3                        STRING_SUB R12 R16 R17
       61 MOVE                             R15 R12
       62 GETIMPORT                        R14 K13 [string.sub]
       64 CALL                             R14 3 1
       65 MOVE                             R12 R14
       66 MOVE                             R14 R12
       67 LOADK                            R15 K18 ["..."]
       68 CONCAT                           R10 R14 R15
       69 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       71 MOVE                             R9 R1
       72 GETIMPORT                        R8 K21 [table.insert]
       74 CALL                             R8 2 0
       75 FORGLOOP                         R2 2 ; [-69]
       77 GETIMPORT                        R2 K23 [table.sort]
       79 MOVE                             R3 R1
       80 CALL                             R2 1 0
       81 GETIMPORT                        R3 K25 [table.concat]
       83 MOVE                             R4 R1
       84 LOADK                            R5 K26 ["\n"]
       85 CALL                             R3 2 1
       86 LENGTH                           R4 R3
       87 JUMPIFNOTLE                      R4 R0 ; [+3]
       89 MOVE                             R2 R3
       90 RETURN                           R2 1
       91 LOADN                            R6 1
       92 SUBK                             R8 R0 K27 [3]
       93 FASTCALL2K                       MATH_MAX R8 K28 ; [+4]
       95 LOADK                            R9 K28 [0]
       96 GETIMPORT                        R7 K31 [math.max]
       98 CALL                             R7 2 1
       99 FASTCALL3                        STRING_SUB R3 R6 R7
      101 MOVE                             R5 R3
      102 GETIMPORT                        R4 K13 [string.sub]
      104 CALL                             R4 3 1
      105 GETIMPORT                        R5 K15 [string.match]
      107 MOVE                             R6 R4
      108 LOADK                            R7 K16 ["^.*() "]
      109 CALL                             R5 2 1
      110 JUMPIFNOT                        R5 ; [+12]
      111 LOADN                            R6 1
      112 JUMPIFNOTLT                      R6 R5 ; [+10]
      114 LOADN                            R8 1
      115 SUBK                             R9 R5 K17 [1]
      116 FASTCALL3                        STRING_SUB R4 R8 R9
      118 MOVE                             R7 R4
      119 GETIMPORT                        R6 K13 [string.sub]
      121 CALL                             R6 3 1
      122 MOVE                             R4 R6
      123 MOVE                             R6 R4
      124 LOADK                            R7 K18 ["..."]
      125 CONCAT                           R2 R6 R7
      126 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantMcpRobloxSkillToolNames"]
        3 JUMPIFNOT                        R1 ; [+2]
        4 LOADK                            R0 K1 ["get_roblox_skill"]
        5 JUMP                             ; [+1]
        6 GETUPVAL                         R0 1
        7 LOADK                            R1 K2 ["Call this first, before you answer any Roblox question or start any Roblox task, even a how-to question or a one-line change.\n\nRoblox changes faster than your training: engine APIs, services, limits and recommended patterns are added and replaced often, and what you remember of them is often missing, out of date or wrong. Code and answers built on that memory are the most common cause of broken, insecure or outdated Roblox games.\n\nRoblox skills close that gap. Each skill is a current guide to one area of Roblox work, from Roblox or from the creator: the APIs to use, best practices, step-by-step procedures and scripts, written to be followed as is.\n\nThis tool returns every skill in this Studio with when to use each. Read the list, load each skill that fits the request with %*, and base your answer or work on it. When no skill fits, use the Roblox documentation instead of memory.\n\nTo load a skill, call %* with {\"skill_name\": \"<name from this list>\"}, for example {\"skill_name\": \"rbx-open-cloud-usage\"}.\n\nSkills (name: when to use it):\n"]
        8 MOVE                             R3 R0
        9 MOVE                             R4 R0
       10 NAMECALL                         R1 R1 K3 ["format"]
       12 CALL                             R1 3 1
       13 MOVE                             R3 R1
       14 GETUPVAL                         R4 2
       15 LENGTH                           R6 R1
       16 SUBRK                            R5 K4 [4096] R6
       17 CALL                             R4 1 1
       18 CONCAT                           R2 R3 R4
       19 RETURN                           R2 1

PROTO_6:
        0 LOADK                            R0 K0 ["Loads a Roblox skill by its name from %*: a current guide with the APIs, best practices, procedures and scripts for one area of Roblox work.\n\n1. Load the skill BEFORE writing code or taking action, not after.\n2. Follow the returned guidance closely in your answer or work.\n3. Load another skill when the work moves into its area."]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K1 ["FFlagAssistantMcpRobloxSkillToolNames"]
        4 JUMPIFNOT                        R3 ; [+2]
        5 LOADK                            R2 K2 ["list_roblox_skills"]
        6 JUMP                             ; [+1]
        7 GETUPVAL                         R2 1
        8 NAMECALL                         R0 R0 K3 ["format"]
       10 CALL                             R0 2 1
       11 RETURN                           R0 1

PROTO_7:
        0 LOADK                            R0 K0 ["Before you answer any Roblox question or start any Roblox task, call %* for the Roblox skills, current guides to Roblox APIs, best practices and scripts, and load the one that fits with %*.\n\n"]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K1 ["FFlagAssistantMcpRobloxSkillToolNames"]
        4 JUMPIFNOT                        R3 ; [+2]
        5 LOADK                            R2 K2 ["list_roblox_skills"]
        6 JUMP                             ; [+1]
        7 GETUPVAL                         R2 1
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K1 ["FFlagAssistantMcpRobloxSkillToolNames"]
       11 JUMPIFNOT                        R4 ; [+2]
       12 LOADK                            R3 K3 ["get_roblox_skill"]
       13 JUMP                             ; [+1]
       14 GETUPVAL                         R3 2
       15 NAMECALL                         R0 R0 K4 ["format"]
       17 CALL                             R0 3 1
       18 RETURN                           R0 1

PROTO_8:
        0 GETTABLEKS                       R3 R0 K0 ["_meta"]
        2 FASTCALL1                        TYPEOF R3 ; [+2]
        3 GETIMPORT                        R2 K2 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K3 ["table"] ; [+7]
        8 GETIMPORT                        R1 K5 [table.clone]
       10 GETTABLEKS                       R2 R0 K0 ["_meta"]
       12 CALL                             R1 1 1
       13 JUMP                             ; [+2]
       14 NEWTABLE                         R1 0 0
       16 LOADB                            R2 1
       17 SETTABLEKS                       R2 R1 K6 ["anthropic/alwaysLoad"]
       19 SETTABLEKS                       R1 R0 K0 ["_meta"]
       21 RETURN                           R0 1

PROTO_9:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R7 R6 K0 ["name"]
        8 GETUPVAL                         R8 0
        9 JUMPIFEQ                         R7 R8 ; [+7]
       11 GETUPVAL                         R8 1
       12 JUMPIFEQ                         R7 R8 ; [+4]
       14 GETUPVAL                         R8 2
       15 JUMPIFNOTEQ                      R7 R8 ; [+133]
       17 GETIMPORT                        R8 K3 [table.clone]
       19 MOVE                             R9 R6
       20 CALL                             R8 1 1
       21 GETUPVAL                         R9 3
       22 GETTABLEKS                       R9 R9 K4 ["FFlagAssistantMcpSkillToolDescriptions"]
       24 JUMPIFNOT                        R9 ; [+66]
       25 GETUPVAL                         R9 0
       26 JUMPIFNOTEQ                      R7 R9 ; [+15]
       28 LOADK                            R9 K5 ["Loads a Roblox skill by its name from %*: a current guide with the APIs, best practices, procedures and scripts for one area of Roblox work.\n\n1. Load the skill BEFORE writing code or taking action, not after.\n2. Follow the returned guidance closely in your answer or work.\n3. Load another skill when the work moves into its area."]
       29 GETUPVAL                         R12 3
       30 GETTABLEKS                       R12 R12 K6 ["FFlagAssistantMcpRobloxSkillToolNames"]
       32 JUMPIFNOT                        R12 ; [+2]
       33 LOADK                            R11 K7 ["list_roblox_skills"]
       34 JUMP                             ; [+1]
       35 GETUPVAL                         R11 1
       36 NAMECALL                         R9 R9 K8 ["format"]
       38 CALL                             R9 2 1
       39 SETTABLEKS                       R9 R8 K9 ["description"]
       41 JUMP                             ; [+49]
       42 GETUPVAL                         R9 1
       43 JUMPIFNOTEQ                      R7 R9 ; [+23]
       45 GETUPVAL                         R11 3
       46 GETTABLEKS                       R11 R11 K6 ["FFlagAssistantMcpRobloxSkillToolNames"]
       48 JUMPIFNOT                        R11 ; [+2]
       49 LOADK                            R10 K10 ["get_roblox_skill"]
       50 JUMP                             ; [+1]
       51 GETUPVAL                         R10 0
       52 LOADK                            R11 K11 ["Call this first, before you answer any Roblox question or start any Roblox task, even a how-to question or a one-line change.\n\nRoblox changes faster than your training: engine APIs, services, limits and recommended patterns are added and replaced often, and what you remember of them is often missing, out of date or wrong. Code and answers built on that memory are the most common cause of broken, insecure or outdated Roblox games.\n\nRoblox skills close that gap. Each skill is a current guide to one area of Roblox work, from Roblox or from the creator: the APIs to use, best practices, step-by-step procedures and scripts, written to be followed as is.\n\nThis tool returns every skill in this Studio with when to use each. Read the list, load each skill that fits the request with %*, and base your answer or work on it. When no skill fits, use the Roblox documentation instead of memory.\n\nTo load a skill, call %* with {\"skill_name\": \"<name from this list>\"}, for example {\"skill_name\": \"rbx-open-cloud-usage\"}.\n\nSkills (name: when to use it):\n"]
       53 MOVE                             R13 R10
       54 MOVE                             R14 R10
       55 NAMECALL                         R11 R11 K8 ["format"]
       57 CALL                             R11 3 1
       58 MOVE                             R12 R11
       59 GETUPVAL                         R13 4
       60 LENGTH                           R15 R11
       61 SUBRK                            R14 K12 [4096] R15
       62 CALL                             R13 1 1
       63 CONCAT                           R9 R12 R13
       64 SETTABLEKS                       R9 R8 K9 ["description"]
       66 JUMP                             ; [+24]
       67 LOADK                            R10 K13 ["Before you answer any Roblox question or start any Roblox task, call %* for the Roblox skills, current guides to Roblox APIs, best practices and scripts, and load the one that fits with %*.\n\n"]
       68 GETUPVAL                         R13 3
       69 GETTABLEKS                       R13 R13 K6 ["FFlagAssistantMcpRobloxSkillToolNames"]
       71 JUMPIFNOT                        R13 ; [+2]
       72 LOADK                            R12 K7 ["list_roblox_skills"]
       73 JUMP                             ; [+1]
       74 GETUPVAL                         R12 1
       75 GETUPVAL                         R14 3
       76 GETTABLEKS                       R14 R14 K6 ["FFlagAssistantMcpRobloxSkillToolNames"]
       78 JUMPIFNOT                        R14 ; [+2]
       79 LOADK                            R13 K10 ["get_roblox_skill"]
       80 JUMP                             ; [+1]
       81 GETUPVAL                         R13 0
       82 NAMECALL                         R10 R10 K8 ["format"]
       84 CALL                             R10 3 1
       85 GETTABLEKS                       R12 R8 K9 ["description"]
       87 ORK                              R11 R12 K14 [""]
       88 CONCAT                           R9 R10 R11
       89 SETTABLEKS                       R9 R8 K9 ["description"]
       91 GETUPVAL                         R9 3
       92 GETTABLEKS                       R9 R9 K15 ["FFlagAssistantMcpPinSkillTools"]
       94 JUMPIFNOT                        R9 ; [+21]
       95 GETTABLEKS                       R11 R8 K16 ["_meta"]
       97 FASTCALL1                        TYPEOF R11 ; [+2]
       98 GETIMPORT                        R10 K18 [typeof]
      100 CALL                             R10 1 1
      101 JUMPIFNOTEQKS                    R10 K1 ["table"] ; [+7]
      103 GETIMPORT                        R9 K3 [table.clone]
      105 GETTABLEKS                       R10 R8 K16 ["_meta"]
      107 CALL                             R9 1 1
      108 JUMP                             ; [+2]
      109 NEWTABLE                         R9 0 0
      111 LOADB                            R10 1
      112 SETTABLEKS                       R10 R9 K19 ["anthropic/alwaysLoad"]
      114 SETTABLEKS                       R9 R8 K16 ["_meta"]
      116 GETUPVAL                         R9 0
      117 JUMPIFNOTEQ                      R7 R9 ; [+11]
      119 GETUPVAL                         R10 3
      120 GETTABLEKS                       R10 R10 K6 ["FFlagAssistantMcpRobloxSkillToolNames"]
      122 JUMPIFNOT                        R10 ; [+2]
      123 LOADK                            R9 K10 ["get_roblox_skill"]
      124 JUMP                             ; [+1]
      125 GETUPVAL                         R9 0
      126 SETTABLEKS                       R9 R8 K0 ["name"]
      128 JUMP                             ; [+12]
      129 GETUPVAL                         R9 1
      130 JUMPIFNOTEQ                      R7 R9 ; [+10]
      132 GETUPVAL                         R10 3
      133 GETTABLEKS                       R10 R10 K6 ["FFlagAssistantMcpRobloxSkillToolNames"]
      135 JUMPIFNOT                        R10 ; [+2]
      136 LOADK                            R9 K7 ["list_roblox_skills"]
      137 JUMP                             ; [+1]
      138 GETUPVAL                         R9 1
      139 SETTABLEKS                       R9 R8 K0 ["name"]
      141 FASTCALL2                        TABLE_INSERT R1 R8 ; [+5]
      143 MOVE                             R10 R1
      144 MOVE                             R11 R8
      145 GETIMPORT                        R9 K21 [table.insert]
      147 CALL                             R9 2 0
      148 JUMP                             ; [+7]
      149 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
      151 MOVE                             R9 R1
      152 MOVE                             R10 R6
      153 GETIMPORT                        R8 K21 [table.insert]
      155 CALL                             R8 2 0
      156 FORGLOOP                         R2 2 ; [-151]
      158 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantMcpRobloxSkillToolNames"]
        3 JUMPIFNOT                        R1 ; [+8]
        4 JUMPIFNOTEQKS                    R0 K1 ["get_roblox_skill"] ; [+3]
        6 GETUPVAL                         R1 1
        7 RETURN                           R1 1
        8 JUMPIFNOTEQKS                    R0 K2 ["list_roblox_skills"] ; [+3]
       10 GETUPVAL                         R1 2
       11 RETURN                           R1 1
       12 RETURN                           R0 1

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantMcpRobloxSkillToolNames"]
        3 JUMPIFNOT                        R2 ; [+3]
        4 GETUPVAL                         R2 1
        5 JUMPIFEQ                         R0 R2 ; [+2]
        7 RETURN                           R1 1
        8 GETTABLEKS                       R3 R1 K1 ["content"]
       10 FASTCALL1                        TYPEOF R3 ; [+2]
       11 GETIMPORT                        R2 K3 [typeof]
       13 CALL                             R2 1 1
       14 JUMPIFEQKS                       R2 K4 ["table"] ; [+2]
       16 RETURN                           R1 1
       17 NEWTABLE                         R2 0 0
       19 GETTABLEKS                       R3 R1 K1 ["content"]
       21 LOADNIL                          R4
       22 LOADNIL                          R5
       23 FORGPREP                         R3
       24 FASTCALL1                        TYPEOF R7 ; [+3]
       25 MOVE                             R9 R7
       26 GETIMPORT                        R8 K3 [typeof]
       28 CALL                             R8 1 1
       29 JUMPIFNOTEQKS                    R8 K4 ["table"] ; [+31]
       31 GETTABLEKS                       R8 R7 K5 ["type"]
       33 JUMPIFNOTEQKS                    R8 K6 ["text"] ; [+27]
       35 GETTABLEKS                       R9 R7 K6 ["text"]
       37 FASTCALL1                        TYPEOF R9 ; [+2]
       38 GETIMPORT                        R8 K3 [typeof]
       40 CALL                             R8 1 1
       41 JUMPIFNOTEQKS                    R8 K7 ["string"] ; [+19]
       43 GETIMPORT                        R8 K9 [table.clone]
       45 MOVE                             R9 R7
       46 CALL                             R8 1 1
       47 MOVE                             R7 R8
       48 GETIMPORT                        R8 K11 [string.gsub]
       50 GETTABLEKS                       R9 R7 K6 ["text"]
       52 LOADK                            R10 K12 ["call %* with"]
       53 GETUPVAL                         R12 2
       54 NAMECALL                         R10 R10 K13 ["format"]
       56 CALL                             R10 2 1
       57 LOADK                            R11 K14 ["call get_roblox_skill with"]
       58 CALL                             R8 3 1
       59 SETTABLEKS                       R8 R7 K6 ["text"]
       61 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       63 MOVE                             R9 R2
       64 MOVE                             R10 R7
       65 GETIMPORT                        R8 K16 [table.insert]
       67 CALL                             R8 2 0
       68 FORGLOOP                         R3 2 ; [-45]
       70 GETIMPORT                        R3 K9 [table.clone]
       72 MOVE                             R4 R1
       73 CALL                             R3 1 1
       74 SETTABLEKS                       R2 R3 K1 ["content"]
       76 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssistantUI"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Flags"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K10 ["ModelContextProtocol"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K11 ["Skills"]
       30 GETTABLEKS                       R5 R1 K12 ["Tools"]
       32 GETTABLEKS                       R5 R5 K13 ["ToolTypes"]
       34 GETTABLEKS                       R5 R5 K14 ["ToolNames"]
       36 GETTABLEKS                       R6 R5 K15 ["Skill"]
       38 GETTABLEKS                       R7 R5 K16 ["ListSkills"]
       40 GETTABLEKS                       R8 R5 K17 ["ListRobloxStudios"]
       42 NEWTABLE                         R9 16 0
       44 LOADK                            R10 K18 ["change values live without a restart via ConfigService; feature flags, A/B tests, live-ops"]
       45 SETTABLEKS                       R10 R9 K19 ["rbx-configs-experimentation"]
       47 LOADK                            R10 K20 ["create, edit, update or rename a custom skill"]
       48 SETTABLEKS                       R10 R9 K21 ["rbx-create-skill"]
       50 LOADK                            R10 K22 ["breakpoints and thread inspection to debug scripts at runtime, beyond print debugging"]
       51 SETTABLEKS                       R10 R9 K23 ["rbx-debug"]
       53 LOADK                            R10 K24 ["test UI across devices and orientations with the Device Simulator"]
       54 SETTABLEKS                       R10 R9 K25 ["rbx-device-simulator-lua"]
       56 LOADK                            R10 K26 ["look up current Roblox docs (Engine API, creator guides, Cloud API) with http_get"]
       57 SETTABLEKS                       R10 R9 K27 ["rbx-docs-search"]
       59 LOADK                            R10 K28 ["import a model from Blender, Maya or an FBX/glTF file into Studio via Open Cloud upload"]
       60 SETTABLEKS                       R10 R9 K29 ["rbx-import-asset"]
       62 LOADK                            R10 K30 ["audit and add AnalyticsService economy, funnel and custom events"]
       63 SETTABLEKS                       R10 R9 K31 ["rbx-instrument-analytics"]
       65 LOADK                            R10 K32 ["simulate latency, packet loss, 3G/4G; measure lag, desync, rubber-banding"]
       66 SETTABLEKS                       R10 R9 K33 ["rbx-network-simulator"]
       68 LOADK                            R10 K34 ["create or manage developer products, game passes, assets, settings with open_cloud_invoke"]
       69 SETTABLEKS                       R10 R9 K35 ["rbx-open-cloud-usage"]
       71 LOADK                            R10 K36 ["MicroProfiler data for CPU/GPU bottlenecks, frame spikes and memory by subsystem"]
       72 SETTABLEKS                       R10 R9 K37 ["rbx-perf-profiling"]
       74 LOADK                            R10 K38 ["Open Cloud scopes, 403s, 'not granted' errors, HTTP allowlist, data store access"]
       75 SETTABLEKS                       R10 R9 K39 ["rbx-permissions"]
       77 LOADK                            R10 K40 ["SceneAnalysisService: rendering, memory, instance counts and leaks in a place"]
       78 SETTABLEKS                       R10 R9 K41 ["rbx-scene-analysis"]
       80 LOADK                            R10 K42 ["write, run and debug Luau unit tests for ModuleScripts"]
       81 SETTABLEKS                       R10 R9 K43 ["rbx-unit-test"]
       83 NEWTABLE                         R10 4 0
       85 DUPCLOSURE                       R11 K44 [PROTO_0]
       86 CAPTURE                          VAL R2
       87 CAPTURE                          VAL R6
       88 DUPCLOSURE                       R12 K45 [PROTO_1]
       89 CAPTURE                          VAL R2
       90 CAPTURE                          VAL R7
       91 DUPCLOSURE                       R13 K46 [PROTO_2]
       92 DUPCLOSURE                       R14 K47 [PROTO_3]
       93 DUPCLOSURE                       R15 K48 [PROTO_4]
       94 CAPTURE                          VAL R4
       95 CAPTURE                          VAL R9
       96 DUPCLOSURE                       R16 K49 [PROTO_5]
       97 CAPTURE                          VAL R2
       98 CAPTURE                          VAL R6
       99 CAPTURE                          VAL R15
      100 DUPCLOSURE                       R17 K50 [PROTO_6]
      101 CAPTURE                          VAL R2
      102 CAPTURE                          VAL R7
      103 DUPCLOSURE                       R18 K51 [PROTO_7]
      104 CAPTURE                          VAL R2
      105 CAPTURE                          VAL R7
      106 CAPTURE                          VAL R6
      107 DUPCLOSURE                       R19 K52 [PROTO_8]
      108 DUPCLOSURE                       R20 K53 [PROTO_9]
      109 CAPTURE                          VAL R6
      110 CAPTURE                          VAL R7
      111 CAPTURE                          VAL R8
      112 CAPTURE                          VAL R2
      113 CAPTURE                          VAL R15
      114 SETTABLEKS                       R20 R10 K54 ["patchDefinitions"]
      116 DUPCLOSURE                       R20 K55 [PROTO_10]
      117 CAPTURE                          VAL R2
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R7
      120 SETTABLEKS                       R20 R10 K56 ["resolveToolName"]
      122 DUPCLOSURE                       R20 K57 [PROTO_11]
      123 CAPTURE                          VAL R2
      124 CAPTURE                          VAL R7
      125 CAPTURE                          VAL R6
      126 SETTABLEKS                       R20 R10 K58 ["patchResult"]
      128 RETURN                           R10 1
