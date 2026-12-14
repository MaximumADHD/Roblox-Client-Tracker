PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["EngineFeatureAssistantBridgeStandalone"]
        3 JUMPIFEQKB                       R0 TRUE ; [+3]
        5 LOADB                            R0 0
        6 RETURN                           R0 1
        7 GETUPVAL                         R0 1
        8 GETTABLEKS                       R0 R0 K1 ["get"]
       10 CALL                             R0 0 1
       11 GETTABLEKS                       R0 R0 K2 ["hasInternalPermission"]
       13 CALL                             R0 0 -1
       14 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getServerMemoryMB"]
        3 CALL                             R0 0 1
        4 JUMPIF                           R0 ; [+2]
        5 LOADNIL                          R1
        6 RETURN                           R1 1
        7 LOADK                            R1 K1 ["Server memory usage: %*MB."]
        8 MOVE                             R3 R0
        9 NAMECALL                         R1 R1 K2 ["format"]
       11 CALL                             R1 2 1
       12 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getFocusedDataModelType"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K1 ["getStudioPlayState"]
        7 CALL                             R1 0 1
        8 JUMPIFNOT                        R1 ; [+15]
        9 NEWTABLE                         R2 0 2
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K2 ["Types"]
       14 GETTABLEKS                       R3 R3 K3 ["Client"]
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K2 ["Types"]
       19 GETTABLEKS                       R4 R4 K4 ["Server"]
       21 SETLIST                          R2 R3 2 [1]
       23 JUMP                             ; [+9]
       24 NEWTABLE                         R2 0 1
       26 GETUPVAL                         R3 1
       27 GETTABLEKS                       R3 R3 K2 ["Types"]
       29 GETTABLEKS                       R3 R3 K5 ["Edit"]
       31 SETLIST                          R2 R3 1 [1]
       33 GETUPVAL                         R4 2
       34 GETTABLEKS                       R4 R4 K6 ["EngineFeatureAssistantBridgeStandalone"]
       36 JUMPIFEQKB                       R4 TRUE ; [+3]
       38 LOADB                            R3 0
       39 JUMP                             ; [+7]
       40 GETUPVAL                         R3 3
       41 GETTABLEKS                       R3 R3 K7 ["get"]
       43 CALL                             R3 0 1
       44 GETTABLEKS                       R3 R3 K8 ["hasInternalPermission"]
       46 CALL                             R3 0 1
       47 JUMPIFNOT                        R3 ; [+11]
       48 GETUPVAL                         R5 1
       49 GETTABLEKS                       R5 R5 K2 ["Types"]
       51 GETTABLEKS                       R5 R5 K9 ["Standalone"]
       53 FASTCALL2                        TABLE_INSERT R2 R5 ; [+4]
       55 MOVE                             R4 R2
       56 GETIMPORT                        R3 K12 [table.insert]
       58 CALL                             R3 2 0
       59 LOADK                            R4 K13 ["- Current Studio Mode: %*\n"]
       60 JUMPIFNOT                        R1 ; [+2]
       61 LOADK                            R6 K14 ["Play"]
       62 JUMP                             ; [+1]
       63 LOADK                            R6 K5 ["Edit"]
       64 NAMECALL                         R4 R4 K15 ["format"]
       66 CALL                             R4 2 1
       67 LOADK                            R5 K16 ["- Available DataModels: %*\n"]
       68 GETIMPORT                        R7 K18 [table.concat]
       70 MOVE                             R8 R2
       71 LOADK                            R9 K19 [", "]
       72 CALL                             R7 2 1
       73 NAMECALL                         R5 R5 K15 ["format"]
       75 CALL                             R5 2 1
       76 LOADK                            R6 K20 ["- Focused DataModel in the viewport: %*"]
       77 MOVE                             R8 R0
       78 NAMECALL                         R6 R6 K15 ["format"]
       80 CALL                             R6 2 1
       81 CONCAT                           R3 R4 R6
       82 JUMPIFNOT                        R1 ; [+7]
       83 GETUPVAL                         R4 2
       84 GETTABLEKS                       R4 R4 K21 ["FFlagAssistantEditDataModelDuringPlay"]
       86 JUMPIFNOT                        R4 ; [+3]
       87 MOVE                             R4 R3
       88 LOADK                            R5 K22 ["\n- Edit is also available during this playtest to tools whose datamodel_type description says so"]
       89 CONCAT                           R3 R4 R5
       90 GETUPVAL                         R4 2
       91 GETTABLEKS                       R4 R4 K23 ["FFlagMCPReportServerMemory"]
       93 JUMPIFNOT                        R4 ; [+21]
       94 GETUPVAL                         R5 4
       95 GETTABLEKS                       R5 R5 K24 ["getServerMemoryMB"]
       97 CALL                             R5 0 1
       98 JUMPIF                           R5 ; [+2]
       99 LOADNIL                          R4
      100 JUMP                             ; [+6]
      101 LOADK                            R6 K25 ["Server memory usage: %*MB."]
      102 MOVE                             R8 R5
      103 NAMECALL                         R6 R6 K15 ["format"]
      105 CALL                             R6 2 1
      106 MOVE                             R4 R6
      107 JUMPIFNOT                        R4 ; [+7]
      108 MOVE                             R5 R3
      109 LOADK                            R6 K26 ["\n- %*"]
      110 MOVE                             R8 R4
      111 NAMECALL                         R6 R6 K15 ["format"]
      113 CALL                             R6 2 1
      114 CONCAT                           R3 R5 R6
      115 RETURN                           R3 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["tools"]
        4 GETUPVAL                         R3 0
        5 CALL                             R3 0 1
        6 JUMPIFNOT                        R3 ; [+7]
        7 FASTCALL2                        TABLE_INSERT R1 R3 ; [+5]
        9 MOVE                             R5 R1
       10 MOVE                             R6 R3
       11 GETIMPORT                        R4 K3 [table.insert]
       13 CALL                             R4 2 0
       14 GETUPVAL                         R4 1
       15 CALL                             R4 0 1
       16 JUMPIFNOT                        R4 ; [+7]
       17 FASTCALL2                        TABLE_INSERT R1 R4 ; [+5]
       19 MOVE                             R6 R1
       20 MOVE                             R7 R4
       21 GETIMPORT                        R5 K3 [table.insert]
       23 CALL                             R5 2 0
       24 GETUPVAL                         R7 2
       25 CALL                             R7 0 1
       26 FASTCALL2                        TABLE_INSERT R1 R7 ; [+4]
       28 MOVE                             R6 R1
       29 GETIMPORT                        R5 K3 [table.insert]
       31 CALL                             R5 2 0
       32 GETUPVAL                         R5 3
       33 CALL                             R5 0 1
       34 JUMPIFNOT                        R5 ; [+7]
       35 FASTCALL2                        TABLE_INSERT R1 R5 ; [+5]
       37 MOVE                             R7 R1
       38 MOVE                             R8 R5
       39 GETIMPORT                        R6 K3 [table.insert]
       41 CALL                             R6 2 0
       42 GETUPVAL                         R6 4
       43 MOVE                             R7 R2
       44 CALL                             R6 1 3
       45 FORGPREP                         R6
       46 FASTCALL2                        TABLE_INSERT R1 R10 ; [+5]
       48 MOVE                             R12 R1
       49 MOVE                             R13 R10
       50 GETIMPORT                        R11 K3 [table.insert]
       52 CALL                             R11 2 0
       53 FORGLOOP                         R6 2 ; [-8]
       55 GETUPVAL                         R6 5
       56 GETTABLEKS                       R6 R6 K4 ["FFlagDebugLogAssistantUI"]
       58 JUMPIFNOT                        R6 ; [+5]
       59 GETIMPORT                        R6 K6 [print]
       61 LOADK                            R7 K7 ["[StudioLLMSystemReminder] Collected system reminders"]
       62 MOVE                             R8 R1
       63 CALL                             R6 2 0
       64 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETUPVAL                         R1 1
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 2
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 3
        7 CALL                             R3 0 1
        8 GETUPVAL                         R4 4
        9 CALL                             R4 0 1
       10 GETUPVAL                         R5 5
       11 GETTABLEKS                       R5 R5 K0 ["useCallback"]
       13 NEWCLOSURE                       R6 P0
       14 CAPTURE                          VAL R2
       15 CAPTURE                          VAL R4
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          VAL R3
       18 CAPTURE                          VAL R1
       19 CAPTURE                          UPVAL U7
       20 NEWTABLE                         R7 0 5
       22 MOVE                             R8 R0
       23 MOVE                             R9 R1
       24 MOVE                             R10 R3
       25 MOVE                             R11 R2
       26 MOVE                             R12 R4
       27 SETLIST                          R7 R8 5 [1]
       29 CALL                             R5 2 -1
       30 RETURN                           R5 -1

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
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["StudioPerformance"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Src"]
       34 GETTABLEKS                       R5 R5 K10 ["Util"]
       36 GETTABLEKS                       R5 R5 K12 ["StudioState"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K9 ["Src"]
       43 GETTABLEKS                       R6 R6 K13 ["Flags"]
       45 CALL                             R5 1 1
       46 GETTABLEKS                       R6 R1 K14 ["Utils"]
       48 GETTABLEKS                       R6 R6 K15 ["DataModelType"]
       50 GETTABLEKS                       R7 R1 K16 ["Guest"]
       52 GETTABLEKS                       R7 R7 K17 ["Environment"]
       54 GETTABLEKS                       R8 R1 K18 ["Components"]
       56 GETTABLEKS                       R8 R8 K19 ["Hooks"]
       58 GETTABLEKS                       R8 R8 K20 ["useAssistantMode"]
       60 GETTABLEKS                       R9 R1 K18 ["Components"]
       62 GETTABLEKS                       R9 R9 K19 ["Hooks"]
       64 GETTABLEKS                       R9 R9 K21 ["SystemReminders"]
       66 GETTABLEKS                       R9 R9 K22 ["usePersistentPlanSystemReminder"]
       68 GETTABLEKS                       R10 R1 K18 ["Components"]
       70 GETTABLEKS                       R10 R10 K19 ["Hooks"]
       72 GETTABLEKS                       R10 R10 K21 ["SystemReminders"]
       74 GETTABLEKS                       R10 R10 K23 ["usePlanModeSystemReminder"]
       76 GETTABLEKS                       R11 R1 K18 ["Components"]
       78 GETTABLEKS                       R11 R11 K19 ["Hooks"]
       80 GETTABLEKS                       R11 R11 K21 ["SystemReminders"]
       82 GETTABLEKS                       R11 R11 K24 ["useSystemSkillsStateSystemReminder"]
       84 GETTABLEKS                       R12 R1 K18 ["Components"]
       86 GETTABLEKS                       R12 R12 K19 ["Hooks"]
       88 GETTABLEKS                       R12 R12 K21 ["SystemReminders"]
       90 GETTABLEKS                       R12 R12 K25 ["useToolsChangedSystemReminders"]
       92 DUPCLOSURE                       R13 K26 [PROTO_0]
       93 CAPTURE                          VAL R5
       94 CAPTURE                          VAL R7
       95 DUPCLOSURE                       R14 K27 [PROTO_1]
       96 CAPTURE                          VAL R3
       97 DUPCLOSURE                       R15 K28 [PROTO_2]
       98 CAPTURE                          VAL R4
       99 CAPTURE                          VAL R6
      100 CAPTURE                          VAL R5
      101 CAPTURE                          VAL R7
      102 CAPTURE                          VAL R3
      103 DUPCLOSURE                       R16 K29 [PROTO_4]
      104 CAPTURE                          VAL R8
      105 CAPTURE                          VAL R12
      106 CAPTURE                          VAL R9
      107 CAPTURE                          VAL R10
      108 CAPTURE                          VAL R11
      109 CAPTURE                          VAL R2
      110 CAPTURE                          VAL R15
      111 CAPTURE                          VAL R5
      112 DUPTABLE                         R17 K32 [{"useGetSystemReminders", "getStudioStateString"}]
      113 SETTABLEKS                       R16 R17 K30 ["useGetSystemReminders"]
      115 SETTABLEKS                       R15 R17 K31 ["getStudioStateString"]
      117 RETURN                           R17 1
