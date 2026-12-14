PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantBestPracticesTool"]
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 1
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 1
        7 CONCAT                           R1 R2 R3
        8 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R5 0
        1 LENGTH                           R4 R5
        2 MINUS                            R3 R4
        3 FASTCALL2                        STRING_SUB R0 R3 ; [+4]
        5 MOVE                             R2 R0
        6 GETIMPORT                        R1 K2 [string.sub]
        8 CALL                             R1 2 1
        9 GETUPVAL                         R2 0
       10 JUMPIFNOTEQ                      R1 R2 ; [+14]
       12 LOADN                            R3 1
       13 LENGTH                           R5 R0
       14 GETUPVAL                         R7 0
       15 LENGTH                           R6 R7
       16 SUB                              R4 R5 R6
       17 FASTCALL3                        STRING_SUB R0 R3 R4
       19 MOVE                             R2 R0
       20 GETIMPORT                        R1 K2 [string.sub]
       22 CALL                             R1 3 1
       23 MOVE                             R0 R1
       24 JUMPBACK                         ; [-25]
       25 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantBestPracticesTool"]
        3 JUMPIF                           R1 ; [+2]
        4 LOADB                            R1 0
        5 RETURN                           R1 1
        6 MOVE                             R1 R0
        7 LOADNIL                          R2
        8 LOADNIL                          R3
        9 FORGPREP                         R1
       10 GETTABLEKS                       R6 R5 K1 ["name"]
       12 GETUPVAL                         R7 1
       13 GETTABLEKS                       R7 R7 K2 ["BestPractices"]
       15 JUMPIFNOTEQ                      R6 R7 ; [+3]
       17 LOADB                            R6 1
       18 RETURN                           R6 1
       19 FORGLOOP                         R1 2 ; [-10]
       21 LOADB                            R1 0
       22 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantBestPracticesTool"]
        3 JUMPIF                           R2 ; [+2]
        4 LOADB                            R1 0
        5 JUMP                             ; [+16]
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETTABLEKS                       R7 R6 K1 ["name"]
       12 GETUPVAL                         R8 1
       13 GETTABLEKS                       R8 R8 K2 ["BestPractices"]
       15 JUMPIFNOTEQ                      R7 R8 ; [+3]
       17 LOADB                            R1 1
       18 JUMP                             ; [+3]
       19 FORGLOOP                         R2 2 ; [-10]
       21 LOADB                            R1 0
       22 MOVE                             R2 R0
       23 LOADNIL                          R3
       24 LOADNIL                          R4
       25 FORGPREP                         R2
       26 GETUPVAL                         R8 2
       27 GETTABLEKS                       R9 R6 K1 ["name"]
       29 GETTABLE                         R7 R8 R9
       30 JUMPIFNOT                        R7 ; [+18]
       31 GETTABLEKS                       R8 R6 K3 ["description"]
       33 FASTCALL1                        TYPEOF R8 ; [+2]
       34 GETIMPORT                        R7 K5 [typeof]
       36 CALL                             R7 1 1
       37 JUMPIFNOTEQKS                    R7 K6 ["string"] ; [+11]
       39 GETUPVAL                         R7 3
       40 GETTABLEKS                       R8 R6 K3 ["description"]
       42 CALL                             R7 1 1
       43 JUMPIFNOT                        R1 ; [+3]
       44 MOVE                             R8 R7
       45 GETUPVAL                         R9 4
       46 CONCAT                           R7 R8 R9
       47 SETTABLEKS                       R7 R6 K3 ["description"]
       49 FORGLOOP                         R2 2 ; [-24]
       51 RETURN                           R0 0

PROTO_4:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_5:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["table"] ; [+3]
        7 LOADK                            R2 K3 [""]
        8 RETURN                           R2 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K4 ["ExecuteLuau"]
       12 JUMPIFNOTEQ                      R0 R2 ; [+14]
       14 GETTABLEKS                       R4 R1 K5 ["code"]
       16 FASTCALL1                        TYPEOF R4 ; [+2]
       17 GETIMPORT                        R3 K1 [typeof]
       19 CALL                             R3 1 1
       20 JUMPIFNOTEQKS                    R3 K6 ["string"] ; [+4]
       22 GETTABLEKS                       R2 R1 K5 ["code"]
       24 RETURN                           R2 1
       25 LOADK                            R2 K3 [""]
       26 RETURN                           R2 1
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K7 ["MultiEdit"]
       30 JUMPIFNOTEQ                      R0 R2 ; [+47]
       32 GETTABLEKS                       R3 R1 K8 ["edits"]
       34 FASTCALL1                        TYPEOF R3 ; [+2]
       35 GETIMPORT                        R2 K1 [typeof]
       37 CALL                             R2 1 1
       38 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+39]
       40 NEWTABLE                         R2 0 0
       42 GETTABLEKS                       R3 R1 K8 ["edits"]
       44 LOADNIL                          R4
       45 LOADNIL                          R5
       46 FORGPREP                         R3
       47 FASTCALL1                        TYPEOF R7 ; [+3]
       48 MOVE                             R9 R7
       49 GETIMPORT                        R8 K1 [typeof]
       51 CALL                             R8 1 1
       52 JUMPIFNOTEQKS                    R8 K2 ["table"] ; [+17]
       54 GETTABLEKS                       R9 R7 K9 ["new_string"]
       56 FASTCALL1                        TYPEOF R9 ; [+2]
       57 GETIMPORT                        R8 K1 [typeof]
       59 CALL                             R8 1 1
       60 JUMPIFNOTEQKS                    R8 K6 ["string"] ; [+9]
       62 GETTABLEKS                       R10 R7 K9 ["new_string"]
       64 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       66 MOVE                             R9 R2
       67 GETIMPORT                        R8 K11 [table.insert]
       69 CALL                             R8 2 0
       70 FORGLOOP                         R3 2 ; [-24]
       72 GETIMPORT                        R3 K13 [table.concat]
       74 MOVE                             R4 R2
       75 LOADK                            R5 K14 ["\n"]
       76 CALL                             R3 2 -1
       77 RETURN                           R3 -1
       78 LOADK                            R2 K3 [""]
       79 RETURN                           R2 1

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["feature"]
        2 GETTABLEKS                       R3 R0 K1 ["matched"]
        4 JUMPIFNOT                        R3 ; [+7]
        5 LOADK                            R2 K2 ["`%*`"]
        6 GETTABLEKS                       R4 R0 K1 ["matched"]
        8 NAMECALL                         R2 R2 K3 ["format"]
       10 CALL                             R2 2 1
       11 JUMP                             ; [+14]
       12 GETTABLEKS                       R4 R1 K4 ["replaces"]
       14 LENGTH                           R3 R4
       15 LOADN                            R4 0
       16 JUMPIFNOTLT                      R4 R3 ; [+8]
       18 GETIMPORT                        R2 K7 [table.concat]
       20 GETTABLEKS                       R3 R1 K4 ["replaces"]
       22 LOADK                            R4 K8 [" / "]
       23 CALL                             R2 2 1
       24 JUMP                             ; [+1]
       25 LOADK                            R2 K9 ["an API this feature replaces"]
       26 GETTABLEKS                       R4 R1 K10 ["status"]
       28 JUMPIFNOTEQKS                    R4 K11 ["deprecated"] ; [+3]
       30 LOADK                            R3 K12 ["is deprecated"]
       31 JUMP                             ; [+1]
       32 LOADK                            R3 K13 ["has a newer replacement"]
       33 GETTABLEKS                       R4 R1 K14 ["guidance"]
       35 JUMPIF                           R4 ; [+2]
       36 GETTABLEKS                       R4 R1 K15 ["summary"]
       38 GETTABLEKS                       R6 R1 K16 ["docsUrl"]
       40 JUMPIFNOT                        R6 ; [+7]
       41 LOADK                            R5 K17 [" Docs: %*"]
       42 GETTABLEKS                       R7 R1 K16 ["docsUrl"]
       44 NAMECALL                         R5 R5 K3 ["format"]
       46 CALL                             R5 2 1
       47 JUMP                             ; [+1]
       48 LOADK                            R5 K18 [""]
       49 LOADK                            R6 K19 ["Note: this code uses %*, which %* (%*). %*%*"]
       50 MOVE                             R8 R2
       51 MOVE                             R9 R3
       52 GETTABLEKS                       R10 R1 K20 ["name"]
       54 MOVE                             R11 R4
       55 MOVE                             R12 R5
       56 NAMECALL                         R6 R6 K3 ["format"]
       58 CALL                             R6 6 1
       59 RETURN                           R6 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantBestPracticesTool"]
        3 JUMPIFNOT                        R2 ; [+4]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["FFlagAssistantBestPracticesCodeNotes"]
        7 JUMPIF                           R2 ; [+2]
        8 LOADNIL                          R2
        9 RETURN                           R2 1
       10 GETUPVAL                         R2 1
       11 JUMPIF                           R2 ; [+2]
       12 LOADNIL                          R2
       13 RETURN                           R2 1
       14 GETUPVAL                         R2 2
       15 MOVE                             R3 R0
       16 MOVE                             R4 R1
       17 CALL                             R2 2 1
       18 JUMPIFNOTEQKS                    R2 K2 [""] ; [+3]
       20 LOADNIL                          R3
       21 RETURN                           R3 1
       22 GETUPVAL                         R3 1
       23 CALL                             R3 0 1
       24 JUMPIF                           R3 ; [+2]
       25 LOADNIL                          R4
       26 RETURN                           R4 1
       27 GETUPVAL                         R4 3
       28 GETTABLEKS                       R4 R4 K3 ["findReplacedUsage"]
       30 MOVE                             R5 R3
       31 MOVE                             R6 R2
       32 CALL                             R4 2 1
       33 LENGTH                           R5 R4
       34 JUMPIFNOTEQKN                    R5 K4 [0] ; [+3]
       36 LOADNIL                          R5
       37 RETURN                           R5 1
       38 GETIMPORT                        R5 K7 [table.create]
       40 LENGTH                           R6 R4
       41 CALL                             R5 1 1
       42 MOVE                             R6 R4
       43 LOADNIL                          R7
       44 LOADNIL                          R8
       45 FORGPREP                         R6
       46 GETUPVAL                         R13 4
       47 MOVE                             R14 R10
       48 CALL                             R13 1 1
       49 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       51 MOVE                             R12 R5
       52 GETIMPORT                        R11 K9 [table.insert]
       54 CALL                             R11 2 0
       55 FORGLOOP                         R6 2 ; [-10]
       57 GETIMPORT                        R6 K11 [table.concat]
       59 MOVE                             R7 R5
       60 LOADK                            R8 K12 ["\n"]
       61 CALL                             R6 2 -1
       62 RETURN                           R6 -1

PROTO_8:
        0 GETTABLEKS                       R3 R2 K0 ["isError"]
        2 JUMPIFNOT                        R3 ; [+6]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["ExecuteLuau"]
        6 JUMPIFEQ                         R0 R3 ; [+2]
        8 RETURN                           R2 1
        9 GETUPVAL                         R3 1
       10 MOVE                             R4 R0
       11 MOVE                             R5 R1
       12 CALL                             R3 2 1
       13 JUMPIF                           R3 ; [+1]
       14 RETURN                           R2 1
       15 DUPTABLE                         R4 K4 [{["type"] = "text", ["text"]}]
       16 SETTABLEKS                       R3 R4 K3 ["text"]
       18 GETIMPORT                        R5 K7 [table.clone]
       20 MOVE                             R6 R2
       21 CALL                             R5 1 1
       22 GETIMPORT                        R6 K7 [table.clone]
       24 GETTABLEKS                       R7 R2 K8 ["content"]
       26 CALL                             R6 1 1
       27 SETTABLEKS                       R6 R5 K8 ["content"]
       29 GETTABLEKS                       R7 R5 K8 ["content"]
       31 FASTCALL2                        TABLE_INSERT R7 R4 ; [+4]
       33 MOVE                             R8 R4
       34 GETIMPORT                        R6 K10 [table.insert]
       36 CALL                             R6 2 0
       37 RETURN                           R5 1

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
       18 GETTABLEKS                       R4 R4 K4 ["Parent"]
       20 GETTABLEKS                       R4 R4 K8 ["BestPracticesData"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K6 [require]
       25 GETTABLEKS                       R5 R0 K9 ["Flags"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K6 [require]
       30 GETTABLEKS                       R6 R0 K10 ["Tools"]
       32 GETTABLEKS                       R6 R6 K11 ["ToolTypes"]
       34 CALL                             R5 1 1
       35 GETTABLEKS                       R6 R5 K12 ["ToolNames"]
       37 GETTABLEKS                       R7 R6 K13 ["replaceTokens"]
       39 LOADK                            R8 K14 ["Before planning a Roblox system or writing code that uses Roblox APIs, call {ToolNames.BestPractices} for which Roblox APIs and systems to use: the recommended ones, what they replace, and deprecations your training data may not include."]
       40 CALL                             R7 1 1
       41 NEWTABLE                         R8 4 0
       43 GETTABLEKS                       R9 R6 K15 ["ExecuteLuau"]
       45 LOADB                            R10 1
       46 SETTABLE                         R10 R8 R9
       47 GETTABLEKS                       R9 R6 K16 ["MultiEdit"]
       49 LOADB                            R10 1
       50 SETTABLE                         R10 R8 R9
       51 GETTABLEKS                       R9 R6 K17 ["ListRobloxStudios"]
       53 LOADB                            R10 1
       54 SETTABLE                         R10 R8 R9
       55 LOADK                            R9 K18 ["\n\n%*"]
       56 MOVE                             R11 R7
       57 NAMECALL                         R9 R9 K19 ["format"]
       59 CALL                             R9 2 1
       60 LOADNIL                          R10
       61 DUPCLOSURE                       R11 K20 [PROTO_0]
       62 CAPTURE                          VAL R4
       63 CAPTURE                          VAL R9
       64 DUPCLOSURE                       R12 K21 [PROTO_1]
       65 CAPTURE                          VAL R9
       66 DUPCLOSURE                       R13 K22 [PROTO_2]
       67 CAPTURE                          VAL R4
       68 CAPTURE                          VAL R6
       69 DUPCLOSURE                       R14 K23 [PROTO_3]
       70 CAPTURE                          VAL R4
       71 CAPTURE                          VAL R6
       72 CAPTURE                          VAL R8
       73 CAPTURE                          VAL R12
       74 CAPTURE                          VAL R9
       75 NEWCLOSURE                       R15 P4
       76 CAPTURE                          REF R10
       77 DUPCLOSURE                       R16 K24 [PROTO_5]
       78 CAPTURE                          VAL R6
       79 DUPCLOSURE                       R17 K25 [PROTO_6]
       80 NEWCLOSURE                       R18 P7
       81 CAPTURE                          VAL R4
       82 CAPTURE                          REF R10
       83 CAPTURE                          VAL R16
       84 CAPTURE                          VAL R3
       85 CAPTURE                          VAL R17
       86 DUPCLOSURE                       R19 K26 [PROTO_8]
       87 CAPTURE                          VAL R6
       88 CAPTURE                          VAL R18
       89 DUPTABLE                         R20 K33 [{"addCodeNotes", "applyToListedTools", "getCodeNotes", "isListed", "setFeatureSource", "withHint"}]
       90 SETTABLEKS                       R19 R20 K27 ["addCodeNotes"]
       92 SETTABLEKS                       R14 R20 K28 ["applyToListedTools"]
       94 SETTABLEKS                       R18 R20 K29 ["getCodeNotes"]
       96 SETTABLEKS                       R13 R20 K30 ["isListed"]
       98 SETTABLEKS                       R15 R20 K31 ["setFeatureSource"]
      100 SETTABLEKS                       R11 R20 K32 ["withHint"]
      102 CLOSEUPVALS                      R10
      103 RETURN                           R20 1
