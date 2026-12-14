PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getSystemReminder"]
        3 LOADK                            R1 K1 ["The slash command's skill tool has already been executed and its result is above. Follow that result without invoking the skill tool again."]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+12]
        7 GETTABLEKS                       R1 R0 K3 ["isError"]
        9 JUMPIF                           R1 ; [+8]
       10 GETTABLEKS                       R2 R0 K4 ["content"]
       12 FASTCALL1                        TYPEOF R2 ; [+2]
       13 GETIMPORT                        R1 K1 [typeof]
       15 CALL                             R1 1 1
       16 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
       18 LOADNIL                          R1
       19 RETURN                           R1 1
       20 NEWTABLE                         R1 0 0
       22 GETTABLEKS                       R2 R0 K4 ["content"]
       24 LOADNIL                          R3
       25 LOADNIL                          R4
       26 FORGPREP                         R2
       27 FASTCALL1                        TYPEOF R6 ; [+3]
       28 MOVE                             R8 R6
       29 GETIMPORT                        R7 K1 [typeof]
       31 CALL                             R7 1 1
       32 JUMPIFNOTEQKS                    R7 K2 ["table"] ; [+21]
       34 GETTABLEKS                       R7 R6 K5 ["type"]
       36 JUMPIFNOTEQKS                    R7 K6 ["text"] ; [+17]
       38 GETTABLEKS                       R8 R6 K6 ["text"]
       40 FASTCALL1                        TYPEOF R8 ; [+2]
       41 GETIMPORT                        R7 K1 [typeof]
       43 CALL                             R7 1 1
       44 JUMPIFNOTEQKS                    R7 K7 ["string"] ; [+9]
       46 GETTABLEKS                       R9 R6 K6 ["text"]
       48 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       50 MOVE                             R8 R1
       51 GETIMPORT                        R7 K9 [table.insert]
       53 CALL                             R7 2 0
       54 FORGLOOP                         R2 2 ; [-28]
       56 LENGTH                           R2 R1
       57 JUMPIFNOTEQKN                    R2 K10 [0] ; [+3]
       59 LOADNIL                          R2
       60 RETURN                           R2 1
       61 GETUPVAL                         R2 0
       62 GETTABLEKS                       R2 R2 K11 ["getSystemReminder"]
       64 LOADK                            R4 K12 ["The slash command's skill tool has already been executed. "]
       65 LOADK                            R5 K13 ["Follow the tool result below without invoking the skill tool again.\n\n"]
       66 GETIMPORT                        R6 K15 [table.concat]
       68 MOVE                             R7 R1
       69 LOADK                            R8 K16 ["\n"]
       70 CALL                             R6 2 1
       71 CONCAT                           R3 R4 R6
       72 CALL                             R2 1 -1
       73 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 DUPTABLE                         R1 K3 [{"role", "hidden", "threadId"}]
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K4 ["ROLE"]
       10 GETTABLEKS                       R2 R2 K5 ["User"]
       12 SETTABLEKS                       R2 R1 K0 ["role"]
       14 GETUPVAL                         R3 3
       15 GETTABLEKS                       R3 R3 K1 ["hidden"]
       17 JUMPIFEQKB                       R3 TRUE ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 SETTABLEKS                       R2 R1 K1 ["hidden"]
       23 GETUPVAL                         R2 4
       24 SETTABLEKS                       R2 R1 K2 ["threadId"]
       26 CALL                             R0 1 1
       27 GETUPVAL                         R1 3
       28 GETTABLEKS                       R1 R1 K6 ["images"]
       30 JUMPIFNOT                        R1 ; [+28]
       31 GETUPVAL                         R2 3
       32 GETTABLEKS                       R2 R2 K6 ["images"]
       34 LENGTH                           R1 R2
       35 LOADN                            R2 0
       36 JUMPIFNOTLT                      R2 R1 ; [+22]
       38 GETUPVAL                         R1 5
       39 DUPTABLE                         R2 K9 [{"messageId", "threadId", "content"}]
       40 SETTABLEKS                       R0 R2 K7 ["messageId"]
       42 GETUPVAL                         R3 4
       43 SETTABLEKS                       R3 R2 K2 ["threadId"]
       45 DUPTABLE                         R3 K14 [{["type"], ["imageContents"], ["expanded"] = False}]
       46 GETUPVAL                         R4 6
       47 GETTABLEKS                       R4 R4 K15 ["Type"]
       49 SETTABLEKS                       R4 R3 K10 ["type"]
       51 GETUPVAL                         R4 3
       52 GETTABLEKS                       R4 R4 K6 ["images"]
       54 SETTABLEKS                       R4 R3 K11 ["imageContents"]
       56 SETTABLEKS                       R3 R2 K8 ["content"]
       58 CALL                             R1 1 0
       59 GETUPVAL                         R2 3
       60 GETTABLEKS                       R2 R2 K16 ["text"]
       62 LENGTH                           R1 R2
       63 LOADN                            R2 0
       64 JUMPIFNOTLT                      R2 R1 ; [+22]
       66 GETUPVAL                         R1 5
       67 DUPTABLE                         R2 K9 [{"messageId", "threadId", "content"}]
       68 SETTABLEKS                       R0 R2 K7 ["messageId"]
       70 GETUPVAL                         R3 4
       71 SETTABLEKS                       R3 R2 K2 ["threadId"]
       73 DUPTABLE                         R3 K17 [{"type", "text"}]
       74 GETUPVAL                         R4 7
       75 GETTABLEKS                       R4 R4 K15 ["Type"]
       77 SETTABLEKS                       R4 R3 K10 ["type"]
       79 GETUPVAL                         R4 3
       80 GETTABLEKS                       R4 R4 K16 ["text"]
       82 SETTABLEKS                       R4 R3 K16 ["text"]
       84 SETTABLEKS                       R3 R2 K8 ["content"]
       86 CALL                             R1 1 0
       87 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_4:
        0 LOADB                            R4 0
        1 NEWCLOSURE                       R5 P0
        2 CAPTURE                          REF R4
        3 CAPTURE                          VAL R1
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R3
        7 CAPTURE                          VAL R2
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 MOVE                             R6 R5
       11 NEWCLOSURE                       R7 P1
       12 CAPTURE                          REF R4
       13 CLOSEUPVALS                      R4
       14 RETURN                           R6 2

PROTO_5:
        0 MOVE                             R2 R0
        1 DUPTABLE                         R3 K1 [{"tools"}]
        2 MOVE                             R4 R1
        3 JUMPIF                           R4 ; [+2]
        4 NEWTABLE                         R4 0 0
        6 SETTABLEKS                       R4 R3 K0 ["tools"]
        8 CALL                             R2 1 -1
        9 RETURN                           R2 -1

PROTO_6:
        0 JUMPIFNOT                        R1 ; [+6]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["getSystemReminderResourceBlock"]
        4 MOVE                             R3 R0
        5 CALL                             R2 1 -1
        6 RETURN                           R2 -1
        7 DUPTABLE                         R2 K3 [{["type"] = "text", ["text"]}]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K4 ["getSystemReminder"]
       11 MOVE                             R4 R0
       12 CALL                             R3 1 1
       13 SETTABLEKS                       R3 R2 K2 ["text"]
       15 RETURN                           R2 1

PROTO_7:
        0 JUMPIFNOT                        R0 ; [+4]
        1 GETTABLEKS                       R1 R0 K0 ["total"]
        3 JUMPIFNOTEQKN                    R1 K1 [0] ; [+3]
        5 LOADNIL                          R1
        6 RETURN                           R1 1
        7 NEWTABLE                         R1 0 1
        9 LOADK                            R2 K2 ["The user has these objects selected in the %* DataModel in Studio:"]
       10 GETTABLEKS                       R4 R0 K3 ["dataModelType"]
       12 NAMECALL                         R2 R2 K4 ["format"]
       14 CALL                             R2 2 1
       15 SETLIST                          R1 R2 1 [1]
       17 GETTABLEKS                       R2 R0 K5 ["instances"]
       19 LOADNIL                          R3
       20 LOADNIL                          R4
       21 FORGPREP                         R2
       22 LOADK                            R9 K6 ["- %* (%*)"]
       23 GETTABLEKS                       R11 R6 K7 ["fullName"]
       25 GETTABLEKS                       R12 R6 K8 ["className"]
       27 NAMECALL                         R9 R9 K4 ["format"]
       29 CALL                             R9 3 1
       30 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       32 MOVE                             R8 R1
       33 GETIMPORT                        R7 K11 [table.insert]
       35 CALL                             R7 2 0
       36 FORGLOOP                         R2 2 ; [-15]
       38 GETTABLEKS                       R3 R0 K0 ["total"]
       40 GETTABLEKS                       R5 R0 K5 ["instances"]
       42 LENGTH                           R4 R5
       43 SUB                              R2 R3 R4
       44 LOADN                            R3 0
       45 JUMPIFNOTLT                      R3 R2 ; [+12]
       47 LOADK                            R5 K12 ["- and %* more"]
       48 MOVE                             R7 R2
       49 NAMECALL                         R5 R5 K4 ["format"]
       51 CALL                             R5 2 1
       52 FASTCALL2                        TABLE_INSERT R1 R5 ; [+4]
       54 MOVE                             R4 R1
       55 GETIMPORT                        R3 K11 [table.insert]
       57 CALL                             R3 2 0
       58 GETIMPORT                        R3 K14 [table.concat]
       60 MOVE                             R4 R1
       61 LOADK                            R5 K15 ["\n"]
       62 CALL                             R3 2 -1
       63 RETURN                           R3 -1

PROTO_8:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["type"]
        6 JUMPIFEQKS                       R6 K1 ["text"] ; [+5]
        8 GETTABLEKS                       R6 R5 K0 ["type"]
       10 JUMPIFNOTEQKS                    R6 K2 ["image"] ; [+2]
       12 RETURN                           R0 1
       13 FORGLOOP                         R1 2 ; [-10]
       15 DUPTABLE                         R3 K3 [{[1] = "text", ["text"]}]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K4 ["getSystemReminder"]
       19 LOADK                            R5 K5 ["Continue."]
       20 CALL                             R4 1 1
       21 SETTABLEKS                       R4 R3 K1 ["text"]
       23 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
       25 MOVE                             R2 R0
       26 GETIMPORT                        R1 K8 [table.insert]
       28 CALL                             R1 2 0
       29 RETURN                           R0 1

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
       16 GETTABLEKS                       R3 R0 K8 ["Components"]
       18 GETTABLEKS                       R3 R3 K9 ["ContentWidgets"]
       20 GETTABLEKS                       R3 R3 K10 ["ImageContentWidget"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Components"]
       27 GETTABLEKS                       R4 R4 K9 ["ContentWidgets"]
       29 GETTABLEKS                       R4 R4 K11 ["TextContentWidget"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K12 ["Types"]
       36 CALL                             R4 1 1
       37 NEWTABLE                         R5 8 0
       39 DUPCLOSURE                       R6 K13 [PROTO_0]
       40 CAPTURE                          VAL R4
       41 SETTABLEKS                       R6 R5 K14 ["buildSkillContinuationReminder"]
       43 DUPCLOSURE                       R6 K15 [PROTO_1]
       44 CAPTURE                          VAL R4
       45 SETTABLEKS                       R6 R5 K16 ["buildSkillResultContext"]
       47 DUPCLOSURE                       R6 K17 [PROTO_4]
       48 CAPTURE                          VAL R4
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R3
       51 SETTABLEKS                       R6 R5 K18 ["createSlashCommandUserMessageRenderer"]
       53 DUPCLOSURE                       R6 K19 [PROTO_5]
       54 SETTABLEKS                       R6 R5 K20 ["buildSystemReminders"]
       56 DUPCLOSURE                       R6 K21 [PROTO_6]
       57 CAPTURE                          VAL R4
       58 SETTABLEKS                       R6 R5 K22 ["buildReminderBlock"]
       60 DUPCLOSURE                       R6 K23 [PROTO_7]
       61 SETTABLEKS                       R6 R5 K24 ["buildSelectionContext"]
       63 DUPCLOSURE                       R6 K25 [PROTO_8]
       64 CAPTURE                          VAL R4
       65 SETTABLEKS                       R6 R5 K26 ["ensurePromptText"]
       67 RETURN                           R5 1
