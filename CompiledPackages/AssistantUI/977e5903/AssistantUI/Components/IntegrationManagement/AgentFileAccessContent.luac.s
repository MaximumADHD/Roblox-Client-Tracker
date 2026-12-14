PROTO_0:
        0 DUPTABLE                         R0 K11 [{"Header", "Description", "NoGrants", "Loading", "LoadError", "Retry", "RateLimited", "RemoveError", "RemoveIncomplete", "directory", "files"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K12 ["Permissions"]
        3 LOADK                            R4 K13 ["AgentFileAccessHeader"]
        4 NAMECALL                         R1 R1 K14 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["Header"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R3 K12 ["Permissions"]
       11 LOADK                            R4 K15 ["AgentFileAccessDescription"]
       12 NAMECALL                         R1 R1 K14 ["getText"]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["Description"]
       17 GETUPVAL                         R1 0
       18 LOADK                            R3 K12 ["Permissions"]
       19 LOADK                            R4 K16 ["NoAgentFileAccess"]
       20 NAMECALL                         R1 R1 K14 ["getText"]
       22 CALL                             R1 3 1
       23 SETTABLEKS                       R1 R0 K2 ["NoGrants"]
       25 GETUPVAL                         R1 0
       26 LOADK                            R3 K12 ["Permissions"]
       27 LOADK                            R4 K3 ["Loading"]
       28 NAMECALL                         R1 R1 K14 ["getText"]
       30 CALL                             R1 3 1
       31 SETTABLEKS                       R1 R0 K3 ["Loading"]
       33 GETUPVAL                         R1 0
       34 LOADK                            R3 K12 ["Permissions"]
       35 LOADK                            R4 K17 ["AgentFileAccessLoadError"]
       36 NAMECALL                         R1 R1 K14 ["getText"]
       38 CALL                             R1 3 1
       39 SETTABLEKS                       R1 R0 K4 ["LoadError"]
       41 GETUPVAL                         R1 0
       42 LOADK                            R3 K12 ["Permissions"]
       43 LOADK                            R4 K5 ["Retry"]
       44 NAMECALL                         R1 R1 K14 ["getText"]
       46 CALL                             R1 3 1
       47 SETTABLEKS                       R1 R0 K5 ["Retry"]
       49 GETUPVAL                         R1 0
       50 LOADK                            R3 K12 ["Permissions"]
       51 LOADK                            R4 K18 ["AgentFileAccessRateLimited"]
       52 NAMECALL                         R1 R1 K14 ["getText"]
       54 CALL                             R1 3 1
       55 SETTABLEKS                       R1 R0 K6 ["RateLimited"]
       57 GETUPVAL                         R1 0
       58 LOADK                            R3 K12 ["Permissions"]
       59 LOADK                            R4 K19 ["AgentFileAccessRemoveError"]
       60 NAMECALL                         R1 R1 K14 ["getText"]
       62 CALL                             R1 3 1
       63 SETTABLEKS                       R1 R0 K7 ["RemoveError"]
       65 GETUPVAL                         R1 0
       66 LOADK                            R3 K12 ["Permissions"]
       67 LOADK                            R4 K20 ["AgentFileAccessRemoveIncomplete"]
       68 NAMECALL                         R1 R1 K14 ["getText"]
       70 CALL                             R1 3 1
       71 SETTABLEKS                       R1 R0 K8 ["RemoveIncomplete"]
       73 DUPTABLE                         R1 K27 [{["Add"], ["PromptReason"], ["AccessDenied"], ["AddError"], ["BlockedType"] = }]
       74 GETUPVAL                         R2 0
       75 LOADK                            R4 K12 ["Permissions"]
       76 LOADK                            R5 K28 ["AddAgentDirectory"]
       77 NAMECALL                         R2 R2 K14 ["getText"]
       79 CALL                             R2 3 1
       80 SETTABLEKS                       R2 R1 K21 ["Add"]
       82 GETUPVAL                         R2 1
       83 GETTABLEKS                       R2 R2 K29 ["clampReason"]
       85 GETUPVAL                         R3 0
       86 LOADK                            R5 K12 ["Permissions"]
       87 LOADK                            R6 K30 ["AgentDirectoryPromptReason"]
       88 NAMECALL                         R3 R3 K14 ["getText"]
       90 CALL                             R3 3 -1
       91 CALL                             R2 -1 1
       92 SETTABLEKS                       R2 R1 K22 ["PromptReason"]
       94 GETUPVAL                         R2 0
       95 LOADK                            R4 K12 ["Permissions"]
       96 LOADK                            R5 K31 ["AgentDirectoryAccessDenied"]
       97 NAMECALL                         R2 R2 K14 ["getText"]
       99 CALL                             R2 3 1
      100 SETTABLEKS                       R2 R1 K23 ["AccessDenied"]
      102 GETUPVAL                         R2 0
      103 LOADK                            R4 K12 ["Permissions"]
      104 LOADK                            R5 K32 ["AgentDirectoryAddError"]
      105 NAMECALL                         R2 R2 K14 ["getText"]
      107 CALL                             R2 3 1
      108 SETTABLEKS                       R2 R1 K24 ["AddError"]
      110 SETTABLEKS                       R1 R0 K9 ["directory"]
      112 DUPTABLE                         R1 K33 [{"Add", "PromptReason", "AccessDenied", "AddError", "BlockedType"}]
      113 GETUPVAL                         R2 0
      114 LOADK                            R4 K12 ["Permissions"]
      115 LOADK                            R5 K34 ["AddAgentFiles"]
      116 NAMECALL                         R2 R2 K14 ["getText"]
      118 CALL                             R2 3 1
      119 SETTABLEKS                       R2 R1 K21 ["Add"]
      121 GETUPVAL                         R2 1
      122 GETTABLEKS                       R2 R2 K29 ["clampReason"]
      124 GETUPVAL                         R3 0
      125 LOADK                            R5 K12 ["Permissions"]
      126 LOADK                            R6 K35 ["AgentFilesPromptReason"]
      127 NAMECALL                         R3 R3 K14 ["getText"]
      129 CALL                             R3 3 -1
      130 CALL                             R2 -1 1
      131 SETTABLEKS                       R2 R1 K22 ["PromptReason"]
      133 GETUPVAL                         R2 0
      134 LOADK                            R4 K12 ["Permissions"]
      135 LOADK                            R5 K36 ["AgentFilesAccessDenied"]
      136 NAMECALL                         R2 R2 K14 ["getText"]
      138 CALL                             R2 3 1
      139 SETTABLEKS                       R2 R1 K23 ["AccessDenied"]
      141 GETUPVAL                         R2 0
      142 LOADK                            R4 K12 ["Permissions"]
      143 LOADK                            R5 K37 ["AgentFilesAddError"]
      144 NAMECALL                         R2 R2 K14 ["getText"]
      146 CALL                             R2 3 1
      147 SETTABLEKS                       R2 R1 K24 ["AddError"]
      149 GETUPVAL                         R2 0
      150 LOADK                            R4 K12 ["Permissions"]
      151 LOADK                            R5 K38 ["AgentFilesBlockedType"]
      152 NAMECALL                         R2 R2 K14 ["getText"]
      154 CALL                             R2 3 1
      155 SETTABLEKS                       R2 R1 K25 ["BlockedType"]
      157 SETTABLEKS                       R1 R0 K10 ["files"]
      159 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["get"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R1 R1 K1 ["agentFileAccess"]
        6 GETTABLEKS                       R1 R1 K2 ["getGrantsAsync"]
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R0 K4 [pcall]
       11 CALL                             R0 1 2
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K5 ["current"]
       15 JUMPIFNOT                        R2 ; [+6]
       16 GETUPVAL                         R2 2
       17 GETUPVAL                         R3 3
       18 GETTABLEKS                       R3 R3 K5 ["current"]
       20 JUMPIFEQ                         R2 R3 ; [+2]
       22 RETURN                           R0 0
       23 JUMPIF                           R0 ; [+16]
       24 GETIMPORT                        R2 K7 [warn]
       26 LOADK                            R3 K8 ["[Assistant] Failed to load the agent's file access grants: %*"]
       27 FASTCALL1                        TOSTRING R1 ; [+3]
       28 MOVE                             R6 R1
       29 GETIMPORT                        R5 K10 [tostring]
       31 CALL                             R5 1 1
       32 NAMECALL                         R3 R3 K11 ["format"]
       34 CALL                             R3 2 1
       35 CALL                             R2 1 0
       36 GETUPVAL                         R2 4
       37 LOADK                            R3 K12 ["loadFailed"]
       38 CALL                             R2 1 0
       39 RETURN                           R0 0
       40 GETUPVAL                         R2 5
       41 GETUPVAL                         R3 6
       42 GETTABLEKS                       R3 R3 K13 ["sortGrants"]
       44 MOVE                             R4 R1
       45 CALL                             R3 1 -1
       46 CALL                             R2 -1 0
       47 GETUPVAL                         R2 4
       48 LOADK                            R3 K14 ["loaded"]
       49 CALL                             R2 1 0
       50 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["current"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["current"]
        9 GETIMPORT                        R1 K4 [task.spawn]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U5
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 GETUPVAL                         R0 2
        7 GETTABLEKS                       R0 R0 K1 ["get"]
        9 CALL                             R0 0 1
       10 GETTABLEKS                       R0 R0 K2 ["agentFileAccess"]
       12 GETTABLEKS                       R0 R0 K3 ["subscribeGrantsChanged"]
       14 GETUPVAL                         R1 1
       15 CALL                             R0 1 1
       16 NEWCLOSURE                       R1 P0
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          VAL R0
       19 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["agentFileAccess"]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K2 ["createMountDir"]
        9 GETUPVAL                         R2 2
       10 CALL                             R1 1 1
       11 LOADNIL                          R2
       12 LOADNIL                          R3
       13 GETUPVAL                         R4 2
       14 JUMPIFNOTEQKS                    R4 K3 ["files"] ; [+14]
       16 GETTABLEKS                       R5 R0 K4 ["promptForFilesAsync"]
       18 GETUPVAL                         R6 3
       19 GETTABLEKS                       R6 R6 K5 ["PromptReason"]
       21 MOVE                             R7 R1
       22 FASTPCALL                        pcall 3 ; [+2]
       23 GETIMPORT                        R4 K7 [pcall]
       25 CALL                             R4 3 2
       26 MOVE                             R2 R4
       27 MOVE                             R3 R5
       28 JUMP                             ; [+12]
       29 GETTABLEKS                       R5 R0 K8 ["promptForDirectoryAsync"]
       31 GETUPVAL                         R6 3
       32 GETTABLEKS                       R6 R6 K5 ["PromptReason"]
       34 MOVE                             R7 R1
       35 FASTPCALL                        pcall 3 ; [+2]
       36 GETIMPORT                        R4 K7 [pcall]
       38 CALL                             R4 3 2
       39 MOVE                             R2 R4
       40 MOVE                             R3 R5
       41 GETUPVAL                         R4 4
       42 GETTABLEKS                       R4 R4 K9 ["current"]
       44 JUMPIF                           R4 ; [+1]
       45 RETURN                           R0 0
       46 GETUPVAL                         R4 5
       47 LOADB                            R5 0
       48 CALL                             R4 1 0
       49 JUMPIFNOT                        R2 ; [+5]
       50 JUMPIFEQKNIL                     R3 ; [+3]
       52 GETUPVAL                         R4 6
       53 CALL                             R4 0 0
       54 RETURN                           R0 0
       55 GETUPVAL                         R4 1
       56 GETTABLEKS                       R4 R4 K10 ["getErrorCode"]
       58 MOVE                             R5 R3
       59 CALL                             R4 1 1
       60 JUMPIFNOTEQKS                    R4 K11 ["RATE_LIMITED"] ; [+7]
       62 GETUPVAL                         R5 7
       63 GETUPVAL                         R6 8
       64 GETTABLEKS                       R6 R6 K12 ["RateLimited"]
       66 CALL                             R5 1 0
       67 RETURN                           R0 0
       68 JUMPIFNOTEQKS                    R4 K13 ["ACCESS_DENIED"] ; [+7]
       70 GETUPVAL                         R5 7
       71 GETUPVAL                         R6 3
       72 GETTABLEKS                       R6 R6 K14 ["AccessDenied"]
       74 CALL                             R5 1 0
       75 RETURN                           R0 0
       76 JUMPIFNOTEQKS                    R4 K15 ["INVALID_PATH"] ; [+11]
       78 GETUPVAL                         R5 3
       79 GETTABLEKS                       R5 R5 K16 ["BlockedType"]
       81 JUMPIFNOT                        R5 ; [+6]
       82 GETUPVAL                         R5 7
       83 GETUPVAL                         R6 3
       84 GETTABLEKS                       R6 R6 K16 ["BlockedType"]
       86 CALL                             R5 1 0
       87 RETURN                           R0 0
       88 GETIMPORT                        R5 K18 [warn]
       90 LOADK                            R6 K19 ["[Assistant] Failed to add %* for the agent: %*"]
       91 GETUPVAL                         R8 2
       92 FASTCALL1                        TOSTRING R3 ; [+3]
       93 MOVE                             R10 R3
       94 GETIMPORT                        R9 K21 [tostring]
       96 CALL                             R9 1 1
       97 NAMECALL                         R6 R6 K22 ["format"]
       99 CALL                             R6 3 1
      100 CALL                             R5 1 0
      101 GETUPVAL                         R5 7
      102 GETUPVAL                         R6 3
      103 GETTABLEKS                       R6 R6 K23 ["AddError"]
      105 CALL                             R5 1 0
      106 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 GETUPVAL                         R2 1
        3 LOADB                            R3 1
        4 CALL                             R2 1 0
        5 GETUPVAL                         R2 2
        6 LOADNIL                          R3
        7 CALL                             R2 1 0
        8 GETIMPORT                        R2 K2 [task.spawn]
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          VAL R0
       14 CAPTURE                          VAL R1
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          UPVAL U6
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          UPVAL U0
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["Path"]
        7 LOADB                            R3 1
        8 SETTABLE                         R3 R1 R2
        9 RETURN                           R1 1

PROTO_8:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["Path"]
        7 LOADNIL                          R3
        8 SETTABLE                         R3 R1 R2
        9 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["get"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R1 R1 K1 ["agentFileAccess"]
        6 GETTABLEKS                       R1 R1 K2 ["removeGrantAsync"]
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["PluginId"]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K4 ["Path"]
       14 FASTPCALL                        pcall 3 ; [+2]
       15 GETIMPORT                        R0 K6 [pcall]
       17 CALL                             R0 3 2
       18 GETUPVAL                         R2 2
       19 GETTABLEKS                       R2 R2 K7 ["current"]
       21 JUMPIF                           R2 ; [+1]
       22 RETURN                           R0 0
       23 GETUPVAL                         R2 3
       24 NEWCLOSURE                       R3 P0
       25 CAPTURE                          UPVAL U1
       26 CALL                             R2 1 0
       27 JUMPIF                           R0 ; [+21]
       28 GETIMPORT                        R2 K9 [warn]
       30 LOADK                            R3 K10 ["[Assistant] Failed to remove the agent's access to %*: %*"]
       31 GETUPVAL                         R5 1
       32 GETTABLEKS                       R5 R5 K11 ["RealPath"]
       34 FASTCALL1                        TOSTRING R1 ; [+3]
       35 MOVE                             R7 R1
       36 GETIMPORT                        R6 K13 [tostring]
       38 CALL                             R6 1 1
       39 NAMECALL                         R3 R3 K14 ["format"]
       41 CALL                             R3 3 1
       42 CALL                             R2 1 0
       43 GETUPVAL                         R2 4
       44 GETUPVAL                         R3 5
       45 GETTABLEKS                       R3 R3 K15 ["RemoveError"]
       47 CALL                             R2 1 0
       48 JUMP                             ; [+7]
       49 JUMPIFEQKB                       R1 TRUE ; [+6]
       51 GETUPVAL                         R2 4
       52 GETUPVAL                         R3 5
       53 GETTABLEKS                       R3 R3 K16 ["RemoveIncomplete"]
       55 CALL                             R2 1 0
       56 GETUPVAL                         R2 6
       57 CALL                             R2 0 0
       58 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R0
        6 CALL                             R1 1 0
        7 GETIMPORT                        R1 K2 [task.spawn]
        9 NEWCLOSURE                       R2 P1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_12:
        0 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["directory"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["files"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useMemo"]
        3 DUPCLOSURE                       R2 K1 [PROTO_0]
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 NEWTABLE                         R3 0 1
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K2 ["locale"]
       11 SETLIST                          R3 R4 1 [1]
       13 CALL                             R1 2 1
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K3 ["useState"]
       17 NEWTABLE                         R3 0 0
       19 CALL                             R2 1 2
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K3 ["useState"]
       23 LOADK                            R5 K4 ["loading"]
       24 CALL                             R4 1 2
       25 GETUPVAL                         R6 0
       26 GETTABLEKS                       R6 R6 K3 ["useState"]
       28 LOADB                            R7 0
       29 CALL                             R6 1 2
       30 GETUPVAL                         R8 0
       31 GETTABLEKS                       R8 R8 K3 ["useState"]
       33 NEWTABLE                         R9 0 0
       35 CALL                             R8 1 2
       36 GETUPVAL                         R10 0
       37 GETTABLEKS                       R10 R10 K3 ["useState"]
       39 LOADNIL                          R11
       40 CALL                             R10 1 2
       41 GETUPVAL                         R12 0
       42 GETTABLEKS                       R12 R12 K5 ["useRef"]
       44 LOADB                            R13 1
       45 CALL                             R12 1 1
       46 GETUPVAL                         R13 0
       47 GETTABLEKS                       R13 R13 K5 ["useRef"]
       49 LOADN                            R14 0
       50 CALL                             R13 1 1
       51 GETUPVAL                         R14 0
       52 GETTABLEKS                       R14 R14 K6 ["useCallback"]
       54 NEWCLOSURE                       R15 P1
       55 CAPTURE                          VAL R13
       56 CAPTURE                          UPVAL U3
       57 CAPTURE                          VAL R12
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R3
       60 CAPTURE                          UPVAL U2
       61 NEWTABLE                         R16 0 0
       63 CALL                             R14 2 1
       64 GETUPVAL                         R15 0
       65 GETTABLEKS                       R15 R15 K7 ["useEffect"]
       67 NEWCLOSURE                       R16 P2
       68 CAPTURE                          VAL R12
       69 CAPTURE                          VAL R14
       70 CAPTURE                          UPVAL U3
       71 NEWTABLE                         R17 0 1
       73 MOVE                             R18 R14
       74 SETLIST                          R17 R18 1 [1]
       76 CALL                             R15 2 0
       77 GETUPVAL                         R15 0
       78 GETTABLEKS                       R15 R15 K6 ["useCallback"]
       80 NEWCLOSURE                       R16 P3
       81 CAPTURE                          VAL R1
       82 CAPTURE                          VAL R7
       83 CAPTURE                          VAL R11
       84 CAPTURE                          UPVAL U3
       85 CAPTURE                          UPVAL U2
       86 CAPTURE                          VAL R12
       87 CAPTURE                          VAL R14
       88 NEWTABLE                         R17 0 2
       90 MOVE                             R18 R1
       91 MOVE                             R19 R14
       92 SETLIST                          R17 R18 2 [1]
       94 CALL                             R15 2 1
       95 GETUPVAL                         R16 0
       96 GETTABLEKS                       R16 R16 K6 ["useCallback"]
       98 NEWCLOSURE                       R17 P4
       99 CAPTURE                          VAL R11
      100 CAPTURE                          VAL R9
      101 CAPTURE                          UPVAL U3
      102 CAPTURE                          VAL R12
      103 CAPTURE                          VAL R1
      104 CAPTURE                          VAL R14
      105 NEWTABLE                         R18 0 2
      107 MOVE                             R19 R1
      108 MOVE                             R20 R14
      109 SETLIST                          R18 R19 2 [1]
      111 CALL                             R16 2 1
      112 LOADNIL                          R17
      113 JUMPIFNOTEQKS                    R4 K4 ["loading"] ; [+11]
      115 GETUPVAL                         R18 4
      116 GETUPVAL                         R19 5
      117 DUPTABLE                         R20 K13 [{["tag"] = "auto-xy text-body-small text-align-x-left content-muted", ["Text"], ["LayoutOrder"] = 3}]
      118 GETTABLEKS                       R21 R1 K14 ["Loading"]
      120 SETTABLEKS                       R21 R20 K10 ["Text"]
      122 CALL                             R18 2 1
      123 MOVE                             R17 R18
      124 JUMP                             ; [+161]
      125 JUMPIFNOTEQKS                    R4 K15 ["loadFailed"] ; [+54]
      127 GETUPVAL                         R18 4
      128 GETUPVAL                         R19 6
      129 DUPTABLE                         R20 K18 [{["tag"] = "col gap-small size-full-0 auto-y", ["testId"], ["LayoutOrder"] = 3}]
      130 GETUPVAL                         R21 7
      131 GETTABLEKS                       R21 R21 K19 ["AgentFileAccess"]
      133 GETTABLEKS                       R21 R21 K20 ["LoadError"]
      135 SETTABLEKS                       R21 R20 K17 ["testId"]
      137 DUPTABLE                         R21 K23 [{"Message", "RetryButton"}]
      138 GETUPVAL                         R22 4
      139 GETUPVAL                         R23 5
      140 DUPTABLE                         R24 K26 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert", ["Text"], ["LayoutOrder"] = 1}]
      141 GETTABLEKS                       R25 R1 K20 ["LoadError"]
      143 SETTABLEKS                       R25 R24 K10 ["Text"]
      145 CALL                             R22 2 1
      146 SETTABLEKS                       R22 R21 K21 ["Message"]
      148 GETUPVAL                         R22 4
      149 GETUPVAL                         R23 8
      150 DUPTABLE                         R24 K32 [{["text"], ["size"], ["variant"], ["onActivated"], ["testId"], ["LayoutOrder"] = 2}]
      151 GETTABLEKS                       R25 R1 K33 ["Retry"]
      153 SETTABLEKS                       R25 R24 K27 ["text"]
      155 GETUPVAL                         R25 9
      156 GETTABLEKS                       R25 R25 K34 ["Small"]
      158 SETTABLEKS                       R25 R24 K28 ["size"]
      160 GETUPVAL                         R25 10
      161 GETTABLEKS                       R25 R25 K35 ["Standard"]
      163 SETTABLEKS                       R25 R24 K29 ["variant"]
      165 SETTABLEKS                       R14 R24 K30 ["onActivated"]
      167 GETUPVAL                         R25 7
      168 GETTABLEKS                       R25 R25 K19 ["AgentFileAccess"]
      170 GETTABLEKS                       R25 R25 K22 ["RetryButton"]
      172 SETTABLEKS                       R25 R24 K17 ["testId"]
      174 CALL                             R22 2 1
      175 SETTABLEKS                       R22 R21 K22 ["RetryButton"]
      177 CALL                             R18 3 1
      178 MOVE                             R17 R18
      179 JUMP                             ; [+106]
      180 LENGTH                           R18 R2
      181 JUMPIFNOTEQKN                    R18 K36 [0] ; [+18]
      183 GETUPVAL                         R18 4
      184 GETUPVAL                         R19 5
      185 DUPTABLE                         R20 K38 [{["tag"] = "size-full-0 auto-y padding-top-xsmall text-body-small text-align-x-left content-muted", ["Text"], ["testId"], ["LayoutOrder"] = 3}]
      186 GETTABLEKS                       R21 R1 K39 ["NoGrants"]
      188 SETTABLEKS                       R21 R20 K10 ["Text"]
      190 GETUPVAL                         R21 7
      191 GETTABLEKS                       R21 R21 K19 ["AgentFileAccess"]
      193 GETTABLEKS                       R21 R21 K40 ["EmptyState"]
      195 SETTABLEKS                       R21 R20 K17 ["testId"]
      197 CALL                             R18 2 1
      198 MOVE                             R17 R18
      199 JUMP                             ; [+86]
      200 NEWTABLE                         R18 0 0
      202 MOVE                             R19 R2
      203 LOADNIL                          R20
      204 LOADNIL                          R21
      205 FORGPREP                         R19
      206 GETTABLEKS                       R24 R23 K41 ["Path"]
      208 GETUPVAL                         R25 4
      209 GETUPVAL                         R26 11
      210 DUPTABLE                         R27 K46 [{["text"], ["trailing"], ["onActivated"], ["isChecked"] = False, ["isDisabled"], ["variant"], ["size"], ["testId"], ["LayoutOrder"]}]
      211 GETTABLEKS                       R28 R23 K47 ["RealPath"]
      213 SETTABLEKS                       R28 R27 K27 ["text"]
      215 DUPTABLE                         R28 K49 [{"iconName", "onActivated"}]
      216 GETUPVAL                         R29 12
      217 GETTABLEKS                       R29 R29 K50 ["X"]
      219 SETTABLEKS                       R29 R28 K48 ["iconName"]
      221 NEWCLOSURE                       R29 P5
      222 CAPTURE                          VAL R16
      223 CAPTURE                          VAL R23
      224 SETTABLEKS                       R29 R28 K30 ["onActivated"]
      226 SETTABLEKS                       R28 R27 K42 ["trailing"]
      228 DUPCLOSURE                       R28 K51 [PROTO_12]
      229 SETTABLEKS                       R28 R27 K30 ["onActivated"]
      231 GETTABLEKS                       R30 R23 K41 ["Path"]
      233 GETTABLE                         R29 R8 R30
      234 JUMPIFEQKB                       R29 TRUE ; [+2]
      236 LOADB                            R28 0 +1
      237 LOADB                            R28 1
      238 SETTABLEKS                       R28 R27 K45 ["isDisabled"]
      240 GETUPVAL                         R28 13
      241 GETTABLEKS                       R28 R28 K35 ["Standard"]
      243 SETTABLEKS                       R28 R27 K29 ["variant"]
      245 GETUPVAL                         R28 14
      246 GETTABLEKS                       R28 R28 K34 ["Small"]
      248 SETTABLEKS                       R28 R27 K28 ["size"]
      250 GETUPVAL                         R28 7
      251 GETTABLEKS                       R28 R28 K19 ["AgentFileAccess"]
      253 GETTABLEKS                       R28 R28 K52 ["GrantRow"]
      255 GETTABLEKS                       R29 R23 K41 ["Path"]
      257 CALL                             R28 1 1
      258 SETTABLEKS                       R28 R27 K17 ["testId"]
      260 SETTABLEKS                       R22 R27 K11 ["LayoutOrder"]
      262 CALL                             R25 2 1
      263 SETTABLE                         R25 R18 R24
      264 FORGLOOP                         R19 2 ; [-59]
      266 GETUPVAL                         R19 4
      267 GETUPVAL                         R20 6
      268 DUPTABLE                         R21 K55 [{["tag"] = "size-full-0 auto-xy", ["layout"], ["LayoutOrder"] = 3}]
      269 DUPTABLE                         R22 K60 [{["FillDirection"], ["Padding"], ["Wraps"] = True}]
      270 GETIMPORT                        R23 K63 [Enum.FillDirection.Horizontal]
      272 SETTABLEKS                       R23 R22 K56 ["FillDirection"]
      274 GETIMPORT                        R23 K66 [UDim.new]
      276 LOADN                            R24 0
      277 LOADN                            R25 8
      278 CALL                             R23 2 1
      279 SETTABLEKS                       R23 R22 K57 ["Padding"]
      281 SETTABLEKS                       R22 R21 K54 ["layout"]
      283 MOVE                             R22 R18
      284 CALL                             R19 3 1
      285 MOVE                             R17 R19
      286 GETUPVAL                         R18 4
      287 GETUPVAL                         R19 6
      288 DUPTABLE                         R20 K68 [{["tag"] = "col gap-xsmall size-full-0 auto-y padding-right-medium", ["testId"], ["LayoutOrder"]}]
      289 GETUPVAL                         R21 7
      290 GETTABLEKS                       R21 R21 K19 ["AgentFileAccess"]
      292 GETTABLEKS                       R21 R21 K69 ["Container"]
      294 SETTABLEKS                       R21 R20 K17 ["testId"]
      296 GETTABLEKS                       R21 R0 K11 ["LayoutOrder"]
      298 SETTABLEKS                       R21 R20 K11 ["LayoutOrder"]
      300 DUPTABLE                         R21 K74 [{"Header", "Description", "Body", "Message", "AddButtons"}]
      301 GETUPVAL                         R22 4
      302 GETUPVAL                         R23 5
      303 DUPTABLE                         R24 K77 [{["tag"] = "size-full-0 auto-y text-label-small text-wrap text-align-x-left content-emphasis", ["fontStyle"], ["Text"], ["LayoutOrder"] = 1}]
      304 DUPTABLE                         R25 K79 [{"Font"}]
      305 GETIMPORT                        R26 K81 [Enum.Font.BuilderSansBold]
      307 SETTABLEKS                       R26 R25 K78 ["Font"]
      309 SETTABLEKS                       R25 R24 K76 ["fontStyle"]
      311 GETTABLEKS                       R25 R1 K70 ["Header"]
      313 SETTABLEKS                       R25 R24 K10 ["Text"]
      315 CALL                             R22 2 1
      316 SETTABLEKS                       R22 R21 K70 ["Header"]
      318 GETUPVAL                         R22 4
      319 GETUPVAL                         R23 5
      320 DUPTABLE                         R24 K83 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["Text"], ["LayoutOrder"] = 2}]
      321 GETTABLEKS                       R25 R1 K71 ["Description"]
      323 SETTABLEKS                       R25 R24 K10 ["Text"]
      325 CALL                             R22 2 1
      326 SETTABLEKS                       R22 R21 K71 ["Description"]
      328 SETTABLEKS                       R17 R21 K72 ["Body"]
      330 JUMPIFNOT                        R10 ; [+14]
      331 GETUPVAL                         R22 4
      332 GETUPVAL                         R23 5
      333 DUPTABLE                         R24 K85 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert", ["Text"], ["testId"], ["LayoutOrder"] = 4}]
      334 SETTABLEKS                       R10 R24 K10 ["Text"]
      336 GETUPVAL                         R25 7
      337 GETTABLEKS                       R25 R25 K19 ["AgentFileAccess"]
      339 GETTABLEKS                       R25 R25 K21 ["Message"]
      341 SETTABLEKS                       R25 R24 K17 ["testId"]
      343 CALL                             R22 2 1
      344 JUMP                             ; [+1]
      345 LOADNIL                          R22
      346 SETTABLEKS                       R22 R21 K21 ["Message"]
      348 GETUPVAL                         R22 4
      349 GETUPVAL                         R23 6
      350 DUPTABLE                         R24 K88 [{["tag"] = "row gap-small auto-xy", ["LayoutOrder"] = 5}]
      351 DUPTABLE                         R25 K91 [{"AddDirectoryButton", "AddFilesButton"}]
      352 GETUPVAL                         R26 4
      353 GETUPVAL                         R27 8
      354 DUPTABLE                         R28 K93 [{["text"], ["icon"], ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["testId"], ["LayoutOrder"] = 1}]
      355 GETTABLEKS                       R29 R1 K94 ["directory"]
      357 GETTABLEKS                       R29 R29 K95 ["Add"]
      359 SETTABLEKS                       R29 R28 K27 ["text"]
      361 GETUPVAL                         R29 12
      362 GETTABLEKS                       R29 R29 K96 ["PlusSmall"]
      364 SETTABLEKS                       R29 R28 K92 ["icon"]
      366 GETUPVAL                         R29 9
      367 GETTABLEKS                       R29 R29 K34 ["Small"]
      369 SETTABLEKS                       R29 R28 K28 ["size"]
      371 GETUPVAL                         R29 10
      372 GETTABLEKS                       R29 R29 K35 ["Standard"]
      374 SETTABLEKS                       R29 R28 K29 ["variant"]
      376 SETTABLEKS                       R6 R28 K45 ["isDisabled"]
      378 NEWCLOSURE                       R29 P7
      379 CAPTURE                          VAL R15
      380 SETTABLEKS                       R29 R28 K30 ["onActivated"]
      382 GETUPVAL                         R29 7
      383 GETTABLEKS                       R29 R29 K19 ["AgentFileAccess"]
      385 GETTABLEKS                       R29 R29 K97 ["AddButton"]
      387 SETTABLEKS                       R29 R28 K17 ["testId"]
      389 CALL                             R26 2 1
      390 SETTABLEKS                       R26 R25 K89 ["AddDirectoryButton"]
      392 GETUPVAL                         R26 4
      393 GETUPVAL                         R27 8
      394 DUPTABLE                         R28 K98 [{["text"], ["icon"], ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["testId"], ["LayoutOrder"] = 2}]
      395 GETTABLEKS                       R29 R1 K99 ["files"]
      397 GETTABLEKS                       R29 R29 K95 ["Add"]
      399 SETTABLEKS                       R29 R28 K27 ["text"]
      401 GETUPVAL                         R29 12
      402 GETTABLEKS                       R29 R29 K96 ["PlusSmall"]
      404 SETTABLEKS                       R29 R28 K92 ["icon"]
      406 GETUPVAL                         R29 9
      407 GETTABLEKS                       R29 R29 K34 ["Small"]
      409 SETTABLEKS                       R29 R28 K28 ["size"]
      411 GETUPVAL                         R29 10
      412 GETTABLEKS                       R29 R29 K35 ["Standard"]
      414 SETTABLEKS                       R29 R28 K29 ["variant"]
      416 SETTABLEKS                       R6 R28 K45 ["isDisabled"]
      418 NEWCLOSURE                       R29 P8
      419 CAPTURE                          VAL R15
      420 SETTABLEKS                       R29 R28 K30 ["onActivated"]
      422 GETUPVAL                         R29 7
      423 GETTABLEKS                       R29 R29 K19 ["AgentFileAccess"]
      425 GETTABLEKS                       R29 R29 K90 ["AddFilesButton"]
      427 SETTABLEKS                       R29 R28 K17 ["testId"]
      429 CALL                             R26 2 1
      430 SETTABLEKS                       R26 R25 K90 ["AddFilesButton"]
      432 CALL                             R22 3 1
      433 SETTABLEKS                       R22 R21 K73 ["AddButtons"]
      435 CALL                             R18 3 -1
      436 RETURN                           R18 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["AgentFileAccess"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Guest"]
       18 GETTABLEKS                       R3 R3 K9 ["Environment"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Util"]
       25 GETTABLEKS                       R4 R4 K10 ["TestIds"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["Resources"]
       32 GETTABLEKS                       R5 R5 K12 ["Localization"]
       34 GETTABLEKS                       R5 R5 K13 ["Translator"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K14 ["Parent"]
       41 GETTABLEKS                       R6 R6 K15 ["Foundation"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K14 ["Parent"]
       48 GETTABLEKS                       R7 R7 K16 ["React"]
       50 CALL                             R6 1 1
       51 GETTABLEKS                       R7 R5 K17 ["Button"]
       53 GETTABLEKS                       R8 R5 K18 ["Chip"]
       55 GETTABLEKS                       R9 R5 K19 ["Text"]
       57 GETTABLEKS                       R10 R5 K20 ["View"]
       59 GETTABLEKS                       R11 R5 K21 ["Enums"]
       61 GETTABLEKS                       R11 R11 K22 ["ButtonSize"]
       63 GETTABLEKS                       R12 R5 K21 ["Enums"]
       65 GETTABLEKS                       R12 R12 K23 ["ButtonVariant"]
       67 GETTABLEKS                       R13 R5 K21 ["Enums"]
       69 GETTABLEKS                       R13 R13 K24 ["ChipSize"]
       71 GETTABLEKS                       R14 R5 K21 ["Enums"]
       73 GETTABLEKS                       R14 R14 K25 ["ChipVariant"]
       75 GETTABLEKS                       R15 R5 K21 ["Enums"]
       77 GETTABLEKS                       R15 R15 K26 ["IconName"]
       79 GETTABLEKS                       R16 R6 K27 ["createElement"]
       81 DUPCLOSURE                       R17 K28 [PROTO_15]
       82 CAPTURE                          VAL R6
       83 CAPTURE                          VAL R4
       84 CAPTURE                          VAL R1
       85 CAPTURE                          VAL R2
       86 CAPTURE                          VAL R16
       87 CAPTURE                          VAL R9
       88 CAPTURE                          VAL R10
       89 CAPTURE                          VAL R3
       90 CAPTURE                          VAL R7
       91 CAPTURE                          VAL R11
       92 CAPTURE                          VAL R12
       93 CAPTURE                          VAL R8
       94 CAPTURE                          VAL R15
       95 CAPTURE                          VAL R14
       96 CAPTURE                          VAL R13
       97 RETURN                           R17 1
