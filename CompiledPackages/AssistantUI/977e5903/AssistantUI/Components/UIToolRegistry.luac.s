PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["slashCommands"]
        2 JUMPIFNOT                        R1 ; [+58]
        3 MOVE                             R2 R1
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETTABLEKS                       R7 R6 K1 ["command"]
        9 GETUPVAL                         R10 0
       10 GETTABLE                         R9 R10 R7
       11 JUMPIFNOTEQKNIL                  R9 ; [+2]
       13 LOADB                            R8 0 +1
       14 LOADB                            R8 1
       15 JUMPIFNOT                        R8 ; [+8]
       16 GETIMPORT                        R9 K3 [error]
       18 LOADK                            R10 K4 ["Slash command %* already registered"]
       19 MOVE                             R12 R7
       20 NAMECALL                         R10 R10 K5 ["format"]
       22 CALL                             R10 2 1
       23 CALL                             R9 1 0
       24 GETUPVAL                         R11 1
       25 GETTABLEKS                       R11 R11 K6 ["CommandDelimiter"]
       27 NAMECALL                         R9 R7 K7 ["find"]
       29 CALL                             R9 2 1
       30 JUMPIFNOT                        R9 ; [+11]
       31 GETIMPORT                        R9 K3 [error]
       33 LOADK                            R10 K8 ["Slash command %* cannot contain the delimiter \"%*\""]
       34 MOVE                             R12 R7
       35 GETUPVAL                         R13 1
       36 GETTABLEKS                       R13 R13 K6 ["CommandDelimiter"]
       38 NAMECALL                         R10 R10 K5 ["format"]
       40 CALL                             R10 3 1
       41 CALL                             R9 1 0
       42 GETUPVAL                         R9 2
       43 GETTABLEKS                       R10 R6 K9 ["getDescription"]
       45 SETTABLE                         R10 R9 R7
       46 GETUPVAL                         R9 0
       47 SETTABLE                         R6 R9 R7
       48 GETUPVAL                         R10 3
       49 FASTCALL2                        TABLE_INSERT R10 R7 ; [+4]
       51 MOVE                             R11 R7
       52 GETIMPORT                        R9 K12 [table.insert]
       54 CALL                             R9 2 0
       55 FORGLOOP                         R2 2 ; [-49]
       57 GETIMPORT                        R2 K14 [table.sort]
       59 GETUPVAL                         R3 3
       60 CALL                             R2 1 0
       61 GETTABLEKS                       R2 R0 K15 ["getPreExecuteWarning"]
       63 JUMPIFNOT                        R2 ; [+10]
       64 GETUPVAL                         R2 4
       65 GETTABLEKS                       R3 R0 K16 ["definition"]
       67 GETTABLEKS                       R3 R3 K16 ["definition"]
       69 GETTABLEKS                       R3 R3 K17 ["name"]
       71 GETTABLEKS                       R4 R0 K15 ["getPreExecuteWarning"]
       73 SETTABLE                         R4 R2 R3
       74 GETTABLEKS                       R2 R0 K18 ["toolCallOptions"]
       76 JUMPIFNOT                        R2 ; [+10]
       77 GETUPVAL                         R2 5
       78 GETTABLEKS                       R3 R0 K16 ["definition"]
       80 GETTABLEKS                       R3 R3 K16 ["definition"]
       82 GETTABLEKS                       R3 R3 K17 ["name"]
       84 GETTABLEKS                       R4 R0 K18 ["toolCallOptions"]
       86 SETTABLE                         R4 R2 R3
       87 GETTABLEKS                       R2 R0 K19 ["availableDataModelTypes"]
       89 JUMPIFNOT                        R2 ; [+10]
       90 GETUPVAL                         R2 6
       91 GETTABLEKS                       R3 R0 K16 ["definition"]
       93 GETTABLEKS                       R3 R3 K16 ["definition"]
       95 GETTABLEKS                       R3 R3 K17 ["name"]
       97 GETTABLEKS                       R4 R0 K19 ["availableDataModelTypes"]
       99 SETTABLE                         R4 R2 R3
      100 GETTABLEKS                       R2 R0 K9 ["getDescription"]
      102 JUMPIFNOT                        R2 ; [+10]
      103 GETUPVAL                         R2 7
      104 GETTABLEKS                       R3 R0 K16 ["definition"]
      106 GETTABLEKS                       R3 R3 K16 ["definition"]
      108 GETTABLEKS                       R3 R3 K17 ["name"]
      110 GETTABLEKS                       R4 R0 K9 ["getDescription"]
      112 SETTABLE                         R4 R2 R3
      113 GETUPVAL                         R2 8
      114 GETTABLEKS                       R2 R2 K20 ["addTool"]
      116 GETTABLEKS                       R3 R0 K16 ["definition"]
      118 CALL                             R2 1 0
      119 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["removeTool"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 SETTABLE                         R2 R1 R0
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 SETTABLE                         R2 R1 R0
        6 GETUPVAL                         R1 2
        7 LOADNIL                          R2
        8 SETTABLE                         R2 R1 R0
        9 GETUPVAL                         R1 3
       10 LOADNIL                          R2
       11 SETTABLE                         R2 R1 R0
       12 NEWCLOSURE                       R2 P0
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          VAL R0
       15 FASTPCALL                        pcall 1 ; [+2]
       16 GETIMPORT                        R1 K1 [pcall]
       18 CALL                             R1 1 0
       19 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 -1
        3 RETURN                           R0 -1

PROTO_4:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETIMPORT                        R7 K2 [string.lower]
        6 MOVE                             R8 R6
        7 CALL                             R7 1 1
        8 GETUPVAL                         R10 0
        9 GETTABLE                         R9 R10 R7
       10 JUMPIFNOTEQKNIL                  R9 ; [+2]
       12 LOADB                            R8 0 +1
       13 LOADB                            R8 1
       14 JUMPIFNOT                        R8 ; [+8]
       15 GETIMPORT                        R9 K4 [error]
       17 LOADK                            R10 K5 ["Mode command %* collides with an existing tool slash command"]
       18 MOVE                             R12 R7
       19 NAMECALL                         R10 R10 K6 ["format"]
       21 CALL                             R10 2 1
       22 CALL                             R9 1 0
       23 GETUPVAL                         R10 1
       24 GETTABLE                         R9 R10 R7
       25 JUMPIFNOT                        R9 ; [+8]
       26 GETIMPORT                        R9 K4 [error]
       28 LOADK                            R10 K7 ["Mode command %* already registered"]
       29 MOVE                             R12 R7
       30 NAMECALL                         R10 R10 K6 ["format"]
       32 CALL                             R10 2 1
       33 CALL                             R9 1 0
       34 GETUPVAL                         R9 1
       35 SETTABLE                         R6 R9 R7
       36 GETUPVAL                         R10 2
       37 FASTCALL2                        TABLE_INSERT R10 R7 ; [+4]
       39 MOVE                             R11 R7
       40 GETIMPORT                        R9 K10 [table.insert]
       42 CALL                             R9 2 0
       43 JUMPIFNOT                        R1 ; [+5]
       44 GETUPVAL                         R9 3
       45 NEWCLOSURE                       R10 P0
       46 CAPTURE                          VAL R1
       47 CAPTURE                          VAL R6
       48 SETTABLE                         R10 R9 R7
       49 FORGLOOP                         R2 2 ; [-46]
       51 GETIMPORT                        R2 K12 [table.sort]
       53 GETUPVAL                         R3 2
       54 CALL                             R2 1 0
       55 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 NOT                              R0 R1
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 1
        6 NOT                              R0 R1
        7 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+9]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["getBySource"]
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K1 ["User"]
        9 MOVE                             R3 R0
       10 CALL                             R1 2 -1
       11 RETURN                           R1 -1
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K2 ["get"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 -1
       17 RETURN                           R1 -1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 NOT                              R1 R2
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 NOT                              R1 R2
        7 JUMPIF                           R1 ; [+2]
        8 LOADNIL                          R1
        9 RETURN                           R1 1
       10 GETUPVAL                         R2 2
       11 GETTABLE                         R1 R2 R0
       12 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+8]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["getAllBySource"]
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K1 ["User"]
        9 CALL                             R1 1 1
       10 JUMP                             ; [+4]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K2 ["getAll"]
       14 CALL                             R1 0 1
       15 GETUPVAL                         R3 3
       16 CALL                             R3 0 1
       17 NOT                              R2 R3
       18 JUMPIFNOT                        R2 ; [+3]
       19 GETUPVAL                         R3 0
       20 CALL                             R3 0 1
       21 NOT                              R2 R3
       22 NEWTABLE                         R3 0 0
       24 MOVE                             R4 R1
       25 LOADNIL                          R5
       26 LOADNIL                          R6
       27 FORGPREP                         R4
       28 NOT                              R9 R0
       29 JUMPIFNOT                        R9 ; [+6]
       30 GETUPVAL                         R11 4
       31 GETTABLE                         R10 R11 R7
       32 JUMPIFNOTEQKNIL                  R10 ; [+2]
       34 LOADB                            R9 0 +1
       35 LOADB                            R9 1
       36 MOVE                             R10 R2
       37 JUMPIFNOT                        R10 ; [+6]
       38 GETUPVAL                         R12 5
       39 GETTABLE                         R11 R12 R7
       40 JUMPIFNOTEQKNIL                  R11 ; [+2]
       42 LOADB                            R10 0 +1
       43 LOADB                            R10 1
       44 JUMPIF                           R9 ; [+8]
       45 JUMPIF                           R10 ; [+7]
       46 FASTCALL2                        TABLE_INSERT R3 R7 ; [+5]
       48 MOVE                             R12 R3
       49 MOVE                             R13 R7
       50 GETIMPORT                        R11 K5 [table.insert]
       52 CALL                             R11 2 0
       53 FORGLOOP                         R4 2 ; [-26]
       55 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+3]
        3 NEWTABLE                         R1 0 0
        5 JUMP                             ; [+4]
        6 GETIMPORT                        R1 K2 [table.clone]
        8 GETUPVAL                         R2 1
        9 CALL                             R1 1 1
       10 GETUPVAL                         R2 2
       11 CALL                             R2 0 3
       12 FORGPREP                         R2
       13 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       15 MOVE                             R8 R1
       16 MOVE                             R9 R6
       17 GETIMPORT                        R7 K4 [table.insert]
       19 CALL                             R7 2 0
       20 FORGLOOP                         R2 2 ; [-8]
       22 GETUPVAL                         R3 3
       23 CALL                             R3 0 1
       24 NOT                              R2 R3
       25 JUMPIFNOT                        R2 ; [+3]
       26 GETUPVAL                         R3 0
       27 CALL                             R3 0 1
       28 NOT                              R2 R3
       29 JUMPIFNOT                        R2 ; [+22]
       30 JUMPIFNOT                        R0 ; [+5]
       31 GETIMPORT                        R2 K7 [string.lower]
       33 MOVE                             R3 R0
       34 CALL                             R2 1 1
       35 JUMP                             ; [+1]
       36 LOADNIL                          R2
       37 GETUPVAL                         R3 4
       38 LOADNIL                          R4
       39 LOADNIL                          R5
       40 FORGPREP                         R3
       41 JUMPIFEQ                         R7 R2 ; [+8]
       43 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       45 MOVE                             R9 R1
       46 MOVE                             R10 R7
       47 GETIMPORT                        R8 K4 [table.insert]
       49 CALL                             R8 2 0
       50 FORGLOOP                         R3 2 ; [-10]
       52 GETIMPORT                        R2 K9 [table.sort]
       54 MOVE                             R3 R1
       55 CALL                             R2 1 0
       56 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["description"]
        3 RETURN                           R0 1

PROTO_11:
        0 DUPTABLE                         R1 K2 [{"name", "arguments"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K3 ["Skill"]
        4 SETTABLEKS                       R2 R1 K0 ["name"]
        6 DUPTABLE                         R2 K5 [{"skill_name"}]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K0 ["name"]
       10 SETTABLEKS                       R3 R2 K4 ["skill_name"]
       12 SETTABLEKS                       R2 R1 K1 ["arguments"]
       14 RETURN                           R1 1

PROTO_12:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 NEWTABLE                         R1 0 1
        5 MOVE                             R2 R0
        6 SETLIST                          R1 R2 1 [1]
        8 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+2]
        3 LOADNIL                          R1
        4 JUMP                             ; [+2]
        5 GETUPVAL                         R2 1
        6 GETTABLE                         R1 R2 R0
        7 JUMPIFNOT                        R1 ; [+1]
        8 RETURN                           R1 1
        9 GETUPVAL                         R3 0
       10 CALL                             R3 0 1
       11 JUMPIFNOT                        R3 ; [+9]
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R2 R2 K0 ["getBySource"]
       15 GETUPVAL                         R3 3
       16 GETTABLEKS                       R3 R3 K1 ["User"]
       18 MOVE                             R4 R0
       19 CALL                             R2 2 1
       20 JUMP                             ; [+5]
       21 GETUPVAL                         R2 2
       22 GETTABLEKS                       R2 R2 K2 ["get"]
       24 MOVE                             R3 R0
       25 CALL                             R2 1 1
       26 JUMPIFNOT                        R2 ; [+15]
       27 DUPTABLE                         R3 K8 [{["command"], ["continueWithLLM"] = True, ["getDescription"], ["runToolChain"]}]
       28 GETTABLEKS                       R4 R2 K9 ["name"]
       30 SETTABLEKS                       R4 R3 K3 ["command"]
       32 NEWCLOSURE                       R4 P0
       33 CAPTURE                          VAL R2
       34 SETTABLEKS                       R4 R3 K6 ["getDescription"]
       36 NEWCLOSURE                       R4 P1
       37 CAPTURE                          UPVAL U4
       38 CAPTURE                          VAL R2
       39 SETTABLEKS                       R4 R3 K7 ["runToolChain"]
       41 RETURN                           R3 1
       42 LOADNIL                          R3
       43 RETURN                           R3 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getSlashCommandDefinition"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 LOADB                            R2 0
        6 JUMPIFEQKNIL                     R1 ; [+7]
        8 GETTABLEKS                       R3 R1 K1 ["researchPreview"]
       10 JUMPIFEQKB                       R3 TRUE ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+2]
        3 LOADNIL                          R1
        4 JUMP                             ; [+2]
        5 GETUPVAL                         R2 1
        6 GETTABLE                         R1 R2 R0
        7 JUMPIFNOT                        R1 ; [+3]
        8 MOVE                             R2 R1
        9 CALL                             R2 0 -1
       10 RETURN                           R2 -1
       11 GETUPVAL                         R4 2
       12 CALL                             R4 0 1
       13 NOT                              R3 R4
       14 JUMPIFNOT                        R3 ; [+3]
       15 GETUPVAL                         R4 0
       16 CALL                             R4 0 1
       17 NOT                              R3 R4
       18 JUMPIFNOT                        R3 ; [+3]
       19 GETUPVAL                         R3 3
       20 GETTABLE                         R2 R3 R0
       21 JUMP                             ; [+1]
       22 LOADNIL                          R2
       23 JUMPIFNOT                        R2 ; [+3]
       24 MOVE                             R3 R2
       25 CALL                             R3 0 -1
       26 RETURN                           R3 -1
       27 GETUPVAL                         R4 0
       28 CALL                             R4 0 1
       29 JUMPIFNOT                        R4 ; [+9]
       30 GETUPVAL                         R3 4
       31 GETTABLEKS                       R3 R3 K0 ["getBySource"]
       33 GETUPVAL                         R4 5
       34 GETTABLEKS                       R4 R4 K1 ["User"]
       36 MOVE                             R5 R0
       37 CALL                             R3 2 1
       38 JUMP                             ; [+5]
       39 GETUPVAL                         R3 4
       40 GETTABLEKS                       R3 R3 K2 ["get"]
       42 MOVE                             R4 R0
       43 CALL                             R3 1 1
       44 JUMPIFNOT                        R3 ; [+3]
       45 GETTABLEKS                       R4 R3 K3 ["description"]
       47 RETURN                           R4 1
       48 LOADNIL                          R4
       49 RETURN                           R4 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getHandler"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_17:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOT                        R2 ; [+2]
        3 DUPTABLE                         R2 K2 [{[1] = False}]
        4 RETURN                           R2 1
        5 GETUPVAL                         R3 1
        6 GETTABLE                         R2 R3 R0
        7 JUMPIFNOT                        R2 ; [+5]
        8 MOVE                             R3 R2
        9 MOVE                             R4 R0
       10 MOVE                             R5 R1
       11 CALL                             R3 2 -1
       12 RETURN                           R3 -1
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R0
       16 FASTPCALL                        pcall 1 ; [+2]
       17 GETIMPORT                        R3 K4 [pcall]
       19 CALL                             R3 1 2
       20 JUMPIFNOT                        R3 ; [+2]
       21 JUMPIFNOTEQKNIL                  R4 ; [+3]
       23 DUPTABLE                         R5 K6 [{[1] = True}]
       24 RETURN                           R5 1
       25 LOADNIL                          R5
       26 RETURN                           R5 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLE                         R2 R1 R0
        3 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 RETURN                           R1 1

PROTO_21:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 RETURN                           R1 1

PROTO_22:
        0 NEWTABLE                         R0 0 0
        2 SETUPVAL                         R0 0
        3 RETURN                           R0 0

PROTO_23:
        0 NEWTABLE                         R0 0 0
        2 SETUPVAL                         R0 0
        3 NEWTABLE                         R0 0 0
        5 SETUPVAL                         R0 1
        6 NEWTABLE                         R0 0 0
        8 SETUPVAL                         R0 2
        9 NEWTABLE                         R0 0 0
       11 SETUPVAL                         R0 3
       12 NEWTABLE                         R0 0 0
       14 SETUPVAL                         R0 4
       15 NEWTABLE                         R0 0 0
       17 SETUPVAL                         R0 5
       18 NEWTABLE                         R0 0 0
       20 SETUPVAL                         R0 6
       21 NEWTABLE                         R0 0 0
       23 SETUPVAL                         R0 7
       24 NEWTABLE                         R0 0 0
       26 SETUPVAL                         R0 8
       27 GETUPVAL                         R0 9
       28 GETTABLEKS                       R0 R0 K0 ["clear"]
       30 CALL                             R0 0 0
       31 RETURN                           R0 0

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
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["DataModelType"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K10 ["ModelContextProtocol"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["Skills"]
       32 GETTABLEKS                       R5 R5 K12 ["SkillDefinition"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Skills"]
       39 GETTABLEKS                       R6 R6 K13 ["SkillRegistry"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R6 R1 K14 ["Engine"]
       44 GETTABLEKS                       R6 R6 K15 ["Providers"]
       46 GETTABLEKS                       R6 R6 K16 ["ToolNames"]
       48 GETIMPORT                        R7 K5 [require]
       50 GETTABLEKS                       R8 R0 K17 ["Types"]
       52 CALL                             R7 1 1
       53 GETIMPORT                        R8 K5 [require]
       55 GETTABLEKS                       R9 R0 K18 ["FlagUtils"]
       57 GETTABLEKS                       R9 R9 K19 ["getIsAssistantBuildParityUX"]
       59 CALL                             R8 1 1
       60 GETTABLEKS                       R8 R8 K20 ["get"]
       62 GETIMPORT                        R9 K5 [require]
       64 GETTABLEKS                       R10 R0 K18 ["FlagUtils"]
       66 GETTABLEKS                       R10 R10 K21 ["getIsAssistantUseRemoteService"]
       68 CALL                             R9 1 1
       69 GETTABLEKS                       R9 R9 K20 ["get"]
       71 GETTABLEKS                       R10 R4 K22 ["Sources"]
       73 GETTABLEKS                       R11 R3 K23 ["ToolRegistry"]
       75 DUPTABLE                         R12 K28 [{["CommandPrefix"] = "/", ["CommandDelimiter"] = " "}]
       76 NEWTABLE                         R13 0 0
       78 NEWTABLE                         R14 0 0
       80 NEWTABLE                         R15 0 0
       82 NEWTABLE                         R16 0 0
       84 NEWTABLE                         R17 0 0
       86 NEWTABLE                         R18 0 0
       88 NEWTABLE                         R19 0 0
       90 NEWTABLE                         R20 0 0
       92 NEWTABLE                         R21 0 0
       94 NEWTABLE                         R22 0 0
       96 NEWTABLE                         R23 0 0
       98 NEWCLOSURE                       R24 P0
       99 CAPTURE                          REF R14
      100 CAPTURE                          VAL R12
      101 CAPTURE                          REF R13
      102 CAPTURE                          REF R15
      103 CAPTURE                          REF R19
      104 CAPTURE                          VAL R21
      105 CAPTURE                          REF R20
      106 CAPTURE                          VAL R23
      107 CAPTURE                          VAL R11
      108 SETTABLEKS                       R24 R12 K29 ["registerTool"]
      110 NEWCLOSURE                       R24 P1
      111 CAPTURE                          REF R19
      112 CAPTURE                          VAL R21
      113 CAPTURE                          REF R22
      114 CAPTURE                          REF R20
      115 CAPTURE                          VAL R11
      116 SETTABLEKS                       R24 R12 K30 ["unregisterTool"]
      118 NEWCLOSURE                       R24 P2
      119 CAPTURE                          REF R14
      120 CAPTURE                          REF R16
      121 CAPTURE                          REF R17
      122 CAPTURE                          REF R18
      123 SETTABLEKS                       R24 R12 K31 ["registerModeCommands"]
      125 DUPCLOSURE                       R24 K32 [PROTO_5]
      126 CAPTURE                          VAL R9
      127 CAPTURE                          VAL R8
      128 DUPCLOSURE                       R25 K33 [PROTO_6]
      129 CAPTURE                          VAL R8
      130 CAPTURE                          VAL R5
      131 CAPTURE                          VAL R10
      132 NEWCLOSURE                       R26 P5
      133 CAPTURE                          VAL R9
      134 CAPTURE                          VAL R8
      135 CAPTURE                          REF R16
      136 SETTABLEKS                       R26 R12 K34 ["getModeForCommand"]
      138 NEWCLOSURE                       R26 P6
      139 CAPTURE                          VAL R8
      140 CAPTURE                          VAL R5
      141 CAPTURE                          VAL R10
      142 CAPTURE                          VAL R9
      143 CAPTURE                          REF R14
      144 CAPTURE                          REF R16
      145 NEWCLOSURE                       R27 P7
      146 CAPTURE                          VAL R8
      147 CAPTURE                          REF R15
      148 CAPTURE                          VAL R26
      149 CAPTURE                          VAL R9
      150 CAPTURE                          REF R17
      151 SETTABLEKS                       R27 R12 K35 ["getRegisteredSlashCommands"]
      153 NEWCLOSURE                       R27 P8
      154 CAPTURE                          VAL R8
      155 CAPTURE                          REF R14
      156 CAPTURE                          VAL R5
      157 CAPTURE                          VAL R10
      158 CAPTURE                          VAL R6
      159 SETTABLEKS                       R27 R12 K36 ["getSlashCommandDefinition"]
      161 DUPCLOSURE                       R27 K37 [PROTO_14]
      162 CAPTURE                          VAL R12
      163 SETTABLEKS                       R27 R12 K38 ["isSlashCommandResearchPreview"]
      165 NEWCLOSURE                       R27 P10
      166 CAPTURE                          VAL R8
      167 CAPTURE                          REF R13
      168 CAPTURE                          VAL R9
      169 CAPTURE                          REF R18
      170 CAPTURE                          VAL R5
      171 CAPTURE                          VAL R10
      172 SETTABLEKS                       R27 R12 K39 ["getSlashCommandDescription"]
      174 NEWCLOSURE                       R27 P11
      175 CAPTURE                          REF R22
      176 CAPTURE                          REF R19
      177 CAPTURE                          VAL R11
      178 SETTABLEKS                       R27 R12 K40 ["getPreExecuteWarningResult"]
      180 NEWCLOSURE                       R27 P12
      181 CAPTURE                          REF R22
      182 SETTABLEKS                       R27 R12 K41 ["setToolAlwaysAccepted"]
      184 DUPCLOSURE                       R27 K42 [PROTO_19]
      185 CAPTURE                          VAL R21
      186 SETTABLEKS                       R27 R12 K43 ["getToolCallOptions"]
      188 NEWCLOSURE                       R27 P14
      189 CAPTURE                          REF R20
      190 SETTABLEKS                       R27 R12 K44 ["getToolAvailableDataModelTypes"]
      192 DUPCLOSURE                       R27 K45 [PROTO_21]
      193 CAPTURE                          VAL R23
      194 SETTABLEKS                       R27 R12 K46 ["getToolGetDescriptionFunction"]
      196 NEWCLOSURE                       R27 P16
      197 CAPTURE                          REF R22
      198 SETTABLEKS                       R27 R12 K47 ["clearAlwaysAcceptedTools"]
      200 NEWCLOSURE                       R27 P17
      201 CAPTURE                          REF R15
      202 CAPTURE                          REF R14
      203 CAPTURE                          REF R13
      204 CAPTURE                          REF R16
      205 CAPTURE                          REF R17
      206 CAPTURE                          REF R18
      207 CAPTURE                          REF R19
      208 CAPTURE                          REF R20
      209 CAPTURE                          REF R22
      210 CAPTURE                          VAL R11
      211 SETTABLEKS                       R27 R12 K48 ["clear"]
      213 CLOSEUPVALS                      R13
      214 RETURN                           R12 1
