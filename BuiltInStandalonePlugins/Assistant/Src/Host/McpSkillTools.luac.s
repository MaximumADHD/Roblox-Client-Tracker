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
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantMcpRobloxSkillToolNames"]
        3 JUMPIFNOT                        R2 ; [+2]
        4 LOADK                            R1 K1 ["get_roblox_skill"]
        5 JUMP                             ; [+1]
        6 GETUPVAL                         R1 1
        7 JUMPIFNOT                        R0 ; [+2]
        8 LOADK                            R2 K2 ["Call this before"]
        9 JUMP                             ; [+1]
       10 LOADK                            R2 K3 ["Call this first, before"]
       11 JUMPIFNOT                        R0 ; [+8]
       12 LOADK                            R3 K4 ["step-by-step procedures and scripts, written to be followed as is. For which engine APIs and systems to use and what they replace, call %*."]
       13 GETUPVAL                         R5 2
       14 GETTABLEKS                       R5 R5 K5 ["BestPractices"]
       16 NAMECALL                         R3 R3 K6 ["format"]
       18 CALL                             R3 2 1
       19 JUMP                             ; [+1]
       20 LOADK                            R3 K7 ["the APIs to use, best practices, step-by-step procedures and scripts, written to be followed as is."]
       21 LOADK                            R4 K8 ["%* you answer any Roblox question or start any Roblox task, even a how-to question or a one-line change.\n\nRoblox changes faster than your training: engine APIs, services, limits and recommended patterns are added and replaced often, and what you remember of them is often missing, out of date or wrong. Code and answers built on that memory are the most common cause of broken, insecure or outdated Roblox games.\n\nRoblox skills close that gap. Each skill is a current guide to one area of Roblox work, from Roblox or from the creator: %*\n\nThis tool returns every skill in this Studio with when to use each. Read the list, load each skill that fits the request with %*, and base your answer or work on it. When no skill fits, use the Roblox documentation instead of memory.\n\nTo load a skill, call %* with {\"skill_name\": \"<name from this list>\"}, for example {\"skill_name\": \"rbx-open-cloud-usage\"}.\n\nSkills (name: when to use it):\n"]
       22 MOVE                             R6 R2
       23 MOVE                             R7 R3
       24 MOVE                             R8 R1
       25 MOVE                             R9 R1
       26 NAMECALL                         R4 R4 K6 ["format"]
       28 CALL                             R4 5 1
       29 MOVE                             R6 R4
       30 GETUPVAL                         R7 3
       31 LENGTH                           R9 R4
       32 SUBRK                            R8 K9 [4096] R9
       33 CALL                             R7 1 1
       34 CONCAT                           R5 R6 R7
       35 RETURN                           R5 1

PROTO_6:
        0 JUMPIFNOT                        R0 ; [+2]
        1 LOADK                            R1 K0 ["step-by-step guide, with procedures and scripts,"]
        2 JUMP                             ; [+1]
        3 LOADK                            R1 K1 ["guide with the APIs, best practices, procedures and scripts"]
        4 LOADK                            R2 K2 ["Loads a Roblox skill by its name from %*: a current %* for one area of Roblox work.\n\n1. Load the skill BEFORE writing code or taking action, not after.\n2. Follow the returned guidance closely in your answer or work.\n3. Load another skill when the work moves into its area."]
        5 GETUPVAL                         R5 0
        6 GETTABLEKS                       R5 R5 K3 ["FFlagAssistantMcpRobloxSkillToolNames"]
        8 JUMPIFNOT                        R5 ; [+2]
        9 LOADK                            R4 K4 ["list_roblox_skills"]
       10 JUMP                             ; [+1]
       11 GETUPVAL                         R4 1
       12 MOVE                             R5 R1
       13 NAMECALL                         R2 R2 K5 ["format"]
       15 CALL                             R2 3 1
       16 RETURN                           R2 1

PROTO_7:
        0 JUMPIFNOT                        R0 ; [+2]
        1 LOADK                            R1 K0 ["step-by-step guides and scripts for Roblox tasks"]
        2 JUMP                             ; [+1]
        3 LOADK                            R1 K1 ["current guides to Roblox APIs, best practices and scripts"]
        4 LOADK                            R2 K2 ["Before you answer any Roblox question or start any Roblox task, call %* for the Roblox skills, %*, and load the one that fits with %*.\n\n"]
        5 GETUPVAL                         R5 0
        6 GETTABLEKS                       R5 R5 K3 ["FFlagAssistantMcpRobloxSkillToolNames"]
        8 JUMPIFNOT                        R5 ; [+2]
        9 LOADK                            R4 K4 ["list_roblox_skills"]
       10 JUMP                             ; [+1]
       11 GETUPVAL                         R4 1
       12 MOVE                             R5 R1
       13 GETUPVAL                         R7 0
       14 GETTABLEKS                       R7 R7 K3 ["FFlagAssistantMcpRobloxSkillToolNames"]
       16 JUMPIFNOT                        R7 ; [+2]
       17 LOADK                            R6 K5 ["get_roblox_skill"]
       18 JUMP                             ; [+1]
       19 GETUPVAL                         R6 2
       20 NAMECALL                         R2 R2 K6 ["format"]
       22 CALL                             R2 4 1
       23 RETURN                           R2 1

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
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isListed"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 NEWTABLE                         R2 0 0
        7 MOVE                             R3 R0
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 FORGPREP                         R3
       11 GETTABLEKS                       R8 R7 K1 ["name"]
       13 GETUPVAL                         R9 1
       14 JUMPIFEQ                         R8 R9 ; [+7]
       16 GETUPVAL                         R9 2
       17 JUMPIFEQ                         R8 R9 ; [+4]
       19 GETUPVAL                         R9 3
       20 JUMPIFNOTEQ                      R8 R9 ; [+161]
       22 GETIMPORT                        R9 K4 [table.clone]
       24 MOVE                             R10 R7
       25 CALL                             R9 1 1
       26 GETUPVAL                         R10 4
       27 GETTABLEKS                       R10 R10 K5 ["FFlagAssistantMcpSkillToolDescriptions"]
       29 JUMPIFNOT                        R10 ; [+94]
       30 GETUPVAL                         R10 1
       31 JUMPIFNOTEQ                      R8 R10 ; [+21]
       33 JUMPIFNOT                        R1 ; [+2]
       34 LOADK                            R11 K6 ["step-by-step guide, with procedures and scripts,"]
       35 JUMP                             ; [+1]
       36 LOADK                            R11 K7 ["guide with the APIs, best practices, procedures and scripts"]
       37 LOADK                            R12 K8 ["Loads a Roblox skill by its name from %*: a current %* for one area of Roblox work.\n\n1. Load the skill BEFORE writing code or taking action, not after.\n2. Follow the returned guidance closely in your answer or work.\n3. Load another skill when the work moves into its area."]
       38 GETUPVAL                         R15 4
       39 GETTABLEKS                       R15 R15 K9 ["FFlagAssistantMcpRobloxSkillToolNames"]
       41 JUMPIFNOT                        R15 ; [+2]
       42 LOADK                            R14 K10 ["list_roblox_skills"]
       43 JUMP                             ; [+1]
       44 GETUPVAL                         R14 2
       45 MOVE                             R15 R11
       46 NAMECALL                         R12 R12 K11 ["format"]
       48 CALL                             R12 3 1
       49 MOVE                             R10 R12
       50 SETTABLEKS                       R10 R9 K12 ["description"]
       52 JUMP                             ; [+71]
       53 GETUPVAL                         R10 2
       54 JUMPIFNOTEQ                      R8 R10 ; [+39]
       56 GETUPVAL                         R12 4
       57 GETTABLEKS                       R12 R12 K9 ["FFlagAssistantMcpRobloxSkillToolNames"]
       59 JUMPIFNOT                        R12 ; [+2]
       60 LOADK                            R11 K13 ["get_roblox_skill"]
       61 JUMP                             ; [+1]
       62 GETUPVAL                         R11 1
       63 JUMPIFNOT                        R1 ; [+2]
       64 LOADK                            R12 K14 ["Call this before"]
       65 JUMP                             ; [+1]
       66 LOADK                            R12 K15 ["Call this first, before"]
       67 JUMPIFNOT                        R1 ; [+8]
       68 LOADK                            R13 K16 ["step-by-step procedures and scripts, written to be followed as is. For which engine APIs and systems to use and what they replace, call %*."]
       69 GETUPVAL                         R15 5
       70 GETTABLEKS                       R15 R15 K17 ["BestPractices"]
       72 NAMECALL                         R13 R13 K11 ["format"]
       74 CALL                             R13 2 1
       75 JUMP                             ; [+1]
       76 LOADK                            R13 K18 ["the APIs to use, best practices, step-by-step procedures and scripts, written to be followed as is."]
       77 LOADK                            R14 K19 ["%* you answer any Roblox question or start any Roblox task, even a how-to question or a one-line change.\n\nRoblox changes faster than your training: engine APIs, services, limits and recommended patterns are added and replaced often, and what you remember of them is often missing, out of date or wrong. Code and answers built on that memory are the most common cause of broken, insecure or outdated Roblox games.\n\nRoblox skills close that gap. Each skill is a current guide to one area of Roblox work, from Roblox or from the creator: %*\n\nThis tool returns every skill in this Studio with when to use each. Read the list, load each skill that fits the request with %*, and base your answer or work on it. When no skill fits, use the Roblox documentation instead of memory.\n\nTo load a skill, call %* with {\"skill_name\": \"<name from this list>\"}, for example {\"skill_name\": \"rbx-open-cloud-usage\"}.\n\nSkills (name: when to use it):\n"]
       78 MOVE                             R16 R12
       79 MOVE                             R17 R13
       80 MOVE                             R18 R11
       81 MOVE                             R19 R11
       82 NAMECALL                         R14 R14 K11 ["format"]
       84 CALL                             R14 5 1
       85 MOVE                             R15 R14
       86 GETUPVAL                         R16 6
       87 LENGTH                           R18 R14
       88 SUBRK                            R17 K20 [4096] R18
       89 CALL                             R16 1 1
       90 CONCAT                           R10 R15 R16
       91 SETTABLEKS                       R10 R9 K12 ["description"]
       93 JUMP                             ; [+30]
       94 JUMPIFNOT                        R1 ; [+2]
       95 LOADK                            R12 K21 ["step-by-step guides and scripts for Roblox tasks"]
       96 JUMP                             ; [+1]
       97 LOADK                            R12 K22 ["current guides to Roblox APIs, best practices and scripts"]
       98 LOADK                            R13 K23 ["Before you answer any Roblox question or start any Roblox task, call %* for the Roblox skills, %*, and load the one that fits with %*.\n\n"]
       99 GETUPVAL                         R16 4
      100 GETTABLEKS                       R16 R16 K9 ["FFlagAssistantMcpRobloxSkillToolNames"]
      102 JUMPIFNOT                        R16 ; [+2]
      103 LOADK                            R15 K10 ["list_roblox_skills"]
      104 JUMP                             ; [+1]
      105 GETUPVAL                         R15 2
      106 MOVE                             R16 R12
      107 GETUPVAL                         R18 4
      108 GETTABLEKS                       R18 R18 K9 ["FFlagAssistantMcpRobloxSkillToolNames"]
      110 JUMPIFNOT                        R18 ; [+2]
      111 LOADK                            R17 K13 ["get_roblox_skill"]
      112 JUMP                             ; [+1]
      113 GETUPVAL                         R17 1
      114 NAMECALL                         R13 R13 K11 ["format"]
      116 CALL                             R13 4 1
      117 MOVE                             R11 R13
      118 GETTABLEKS                       R13 R9 K12 ["description"]
      120 ORK                              R12 R13 K24 [""]
      121 CONCAT                           R10 R11 R12
      122 SETTABLEKS                       R10 R9 K12 ["description"]
      124 GETUPVAL                         R10 4
      125 GETTABLEKS                       R10 R10 K25 ["FFlagAssistantMcpPinSkillTools"]
      127 JUMPIFNOT                        R10 ; [+21]
      128 GETTABLEKS                       R12 R9 K26 ["_meta"]
      130 FASTCALL1                        TYPEOF R12 ; [+2]
      131 GETIMPORT                        R11 K28 [typeof]
      133 CALL                             R11 1 1
      134 JUMPIFNOTEQKS                    R11 K2 ["table"] ; [+7]
      136 GETIMPORT                        R10 K4 [table.clone]
      138 GETTABLEKS                       R11 R9 K26 ["_meta"]
      140 CALL                             R10 1 1
      141 JUMP                             ; [+2]
      142 NEWTABLE                         R10 0 0
      144 LOADB                            R11 1
      145 SETTABLEKS                       R11 R10 K29 ["anthropic/alwaysLoad"]
      147 SETTABLEKS                       R10 R9 K26 ["_meta"]
      149 GETUPVAL                         R10 1
      150 JUMPIFNOTEQ                      R8 R10 ; [+11]
      152 GETUPVAL                         R11 4
      153 GETTABLEKS                       R11 R11 K9 ["FFlagAssistantMcpRobloxSkillToolNames"]
      155 JUMPIFNOT                        R11 ; [+2]
      156 LOADK                            R10 K13 ["get_roblox_skill"]
      157 JUMP                             ; [+1]
      158 GETUPVAL                         R10 1
      159 SETTABLEKS                       R10 R9 K1 ["name"]
      161 JUMP                             ; [+12]
      162 GETUPVAL                         R10 2
      163 JUMPIFNOTEQ                      R8 R10 ; [+10]
      165 GETUPVAL                         R11 4
      166 GETTABLEKS                       R11 R11 K9 ["FFlagAssistantMcpRobloxSkillToolNames"]
      168 JUMPIFNOT                        R11 ; [+2]
      169 LOADK                            R10 K10 ["list_roblox_skills"]
      170 JUMP                             ; [+1]
      171 GETUPVAL                         R10 2
      172 SETTABLEKS                       R10 R9 K1 ["name"]
      174 FASTCALL2                        TABLE_INSERT R2 R9 ; [+5]
      176 MOVE                             R11 R2
      177 MOVE                             R12 R9
      178 GETIMPORT                        R10 K31 [table.insert]
      180 CALL                             R10 2 0
      181 JUMP                             ; [+7]
      182 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
      184 MOVE                             R10 R2
      185 MOVE                             R11 R7
      186 GETIMPORT                        R9 K31 [table.insert]
      188 CALL                             R9 2 0
      189 FORGLOOP                         R3 2 ; [-179]
      191 RETURN                           R2 1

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
       28 GETTABLEKS                       R4 R1 K11 ["Tools"]
       30 GETTABLEKS                       R4 R4 K12 ["BestPracticesHint"]
       32 GETTABLEKS                       R5 R1 K13 ["Skills"]
       34 GETTABLEKS                       R6 R1 K11 ["Tools"]
       36 GETTABLEKS                       R6 R6 K14 ["ToolTypes"]
       38 GETTABLEKS                       R6 R6 K15 ["ToolNames"]
       40 GETTABLEKS                       R7 R6 K16 ["Skill"]
       42 GETTABLEKS                       R8 R6 K17 ["ListSkills"]
       44 GETTABLEKS                       R9 R6 K18 ["ListRobloxStudios"]
       46 NEWTABLE                         R10 16 0
       48 LOADK                            R11 K19 ["change values live without a restart via ConfigService; feature flags, A/B tests, live-ops"]
       49 SETTABLEKS                       R11 R10 K20 ["rbx-configs-experimentation"]
       51 LOADK                            R11 K21 ["create, edit, update or rename a custom skill"]
       52 SETTABLEKS                       R11 R10 K22 ["rbx-create-skill"]
       54 LOADK                            R11 K23 ["breakpoints and thread inspection to debug scripts at runtime, beyond print debugging"]
       55 SETTABLEKS                       R11 R10 K24 ["rbx-debug"]
       57 LOADK                            R11 K25 ["test UI across devices and orientations with the Device Simulator"]
       58 SETTABLEKS                       R11 R10 K26 ["rbx-device-simulator-lua"]
       60 LOADK                            R11 K27 ["look up current Roblox docs (Engine API, creator guides, Cloud API) with http_get"]
       61 SETTABLEKS                       R11 R10 K28 ["rbx-docs-search"]
       63 LOADK                            R11 K29 ["import a model from Blender, Maya or an FBX/glTF file into Studio via Open Cloud upload"]
       64 SETTABLEKS                       R11 R10 K30 ["rbx-import-asset"]
       66 LOADK                            R11 K31 ["audit and add AnalyticsService economy, funnel and custom events"]
       67 SETTABLEKS                       R11 R10 K32 ["rbx-instrument-analytics"]
       69 LOADK                            R11 K33 ["simulate latency, packet loss, 3G/4G; measure lag, desync, rubber-banding"]
       70 SETTABLEKS                       R11 R10 K34 ["rbx-network-simulator"]
       72 LOADK                            R11 K35 ["create or manage developer products, game passes, assets, settings with open_cloud_invoke"]
       73 SETTABLEKS                       R11 R10 K36 ["rbx-open-cloud-usage"]
       75 LOADK                            R11 K37 ["MicroProfiler data for CPU/GPU bottlenecks, frame spikes and memory by subsystem"]
       76 SETTABLEKS                       R11 R10 K38 ["rbx-perf-profiling"]
       78 LOADK                            R11 K39 ["Open Cloud scopes, 403s, 'not granted' errors, HTTP allowlist, data store access"]
       79 SETTABLEKS                       R11 R10 K40 ["rbx-permissions"]
       81 LOADK                            R11 K41 ["SceneAnalysisService: rendering, memory, instance counts and leaks in a place"]
       82 SETTABLEKS                       R11 R10 K42 ["rbx-scene-analysis"]
       84 LOADK                            R11 K43 ["write, run and debug Luau unit tests for ModuleScripts"]
       85 SETTABLEKS                       R11 R10 K44 ["rbx-unit-test"]
       87 NEWTABLE                         R11 4 0
       89 DUPCLOSURE                       R12 K45 [PROTO_0]
       90 CAPTURE                          VAL R2
       91 CAPTURE                          VAL R7
       92 DUPCLOSURE                       R13 K46 [PROTO_1]
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R8
       95 DUPCLOSURE                       R14 K47 [PROTO_2]
       96 DUPCLOSURE                       R15 K48 [PROTO_3]
       97 DUPCLOSURE                       R16 K49 [PROTO_4]
       98 CAPTURE                          VAL R5
       99 CAPTURE                          VAL R10
      100 DUPCLOSURE                       R17 K50 [PROTO_5]
      101 CAPTURE                          VAL R2
      102 CAPTURE                          VAL R7
      103 CAPTURE                          VAL R6
      104 CAPTURE                          VAL R16
      105 DUPCLOSURE                       R18 K51 [PROTO_6]
      106 CAPTURE                          VAL R2
      107 CAPTURE                          VAL R8
      108 DUPCLOSURE                       R19 K52 [PROTO_7]
      109 CAPTURE                          VAL R2
      110 CAPTURE                          VAL R8
      111 CAPTURE                          VAL R7
      112 DUPCLOSURE                       R20 K53 [PROTO_8]
      113 DUPCLOSURE                       R21 K54 [PROTO_9]
      114 CAPTURE                          VAL R4
      115 CAPTURE                          VAL R7
      116 CAPTURE                          VAL R8
      117 CAPTURE                          VAL R9
      118 CAPTURE                          VAL R2
      119 CAPTURE                          VAL R6
      120 CAPTURE                          VAL R16
      121 SETTABLEKS                       R21 R11 K55 ["patchDefinitions"]
      123 DUPCLOSURE                       R21 K56 [PROTO_10]
      124 CAPTURE                          VAL R2
      125 CAPTURE                          VAL R7
      126 CAPTURE                          VAL R8
      127 SETTABLEKS                       R21 R11 K57 ["resolveToolName"]
      129 DUPCLOSURE                       R21 K58 [PROTO_11]
      130 CAPTURE                          VAL R2
      131 CAPTURE                          VAL R8
      132 CAPTURE                          VAL R7
      133 SETTABLEKS                       R21 R11 K59 ["patchResult"]
      135 RETURN                           R11 1
