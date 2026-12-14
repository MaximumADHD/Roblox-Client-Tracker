PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetAgentFileAccessGrantsAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["PermissionsService"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R1 K2 [pcall]
        8 CALL                             R1 1 2
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K3 ["current"]
       12 JUMPIFNOT                        R3 ; [+6]
       13 GETUPVAL                         R3 2
       14 GETUPVAL                         R4 3
       15 GETTABLEKS                       R4 R4 K3 ["current"]
       17 JUMPIFEQ                         R3 R4 ; [+2]
       19 RETURN                           R0 0
       20 JUMPIF                           R1 ; [+16]
       21 GETIMPORT                        R3 K5 [warn]
       23 LOADK                            R4 K6 ["[StartPage] Failed to load the agent's file access grants: %*"]
       24 FASTCALL1                        TOSTRING R2 ; [+3]
       25 MOVE                             R7 R2
       26 GETIMPORT                        R6 K8 [tostring]
       28 CALL                             R6 1 1
       29 NAMECALL                         R4 R4 K9 ["format"]
       31 CALL                             R4 2 1
       32 CALL                             R3 1 0
       33 GETUPVAL                         R3 4
       34 LOADK                            R4 K10 ["loadFailed"]
       35 CALL                             R3 1 0
       36 RETURN                           R0 0
       37 GETUPVAL                         R3 5
       38 GETUPVAL                         R4 6
       39 GETTABLEKS                       R4 R4 K11 ["sortGrants"]
       41 MOVE                             R5 R2
       42 CALL                             R4 1 -1
       43 CALL                             R3 -1 0
       44 GETUPVAL                         R3 4
       45 LOADK                            R4 K12 ["loaded"]
       46 CALL                             R3 1 0
       47 RETURN                           R0 0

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
        1 GETTABLEKS                       R0 R0 K0 ["PermissionsService"]
        3 GETTABLEKS                       R0 R0 K1 ["PermissionsChanged"]
        5 GETUPVAL                         R2 1
        6 NAMECALL                         R0 R0 K2 ["Connect"]
        8 CALL                             R0 2 -1
        9 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R0 2
        7 JUMPIFNOT                        R0 ; [+4]
        8 GETUPVAL                         R0 2
        9 NAMECALL                         R0 R0 K1 ["Disconnect"]
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 GETUPVAL                         R0 1
        5 LOADB                            R1 1
        6 SETTABLEKS                       R1 R0 K0 ["current"]
        8 GETUPVAL                         R0 2
        9 CALL                             R0 0 0
       10 NEWCLOSURE                       R1 P0
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U2
       13 FASTPCALL                        pcall 1 ; [+2]
       14 GETIMPORT                        R0 K2 [pcall]
       16 CALL                             R0 1 2
       17 NEWCLOSURE                       R2 P1
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          VAL R0
       20 CAPTURE                          VAL R1
       21 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["loading"]
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 RETURN                           R0 0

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
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["PluginId"]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["Path"]
        7 NAMECALL                         R0 R0 K2 ["RemoveFileAccessGrantAsync"]
        9 CALL                             R0 3 -1
       10 RETURN                           R0 -1

PROTO_9:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["Path"]
        7 LOADNIL                          R3
        8 SETTABLE                         R3 R1 R2
        9 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["PermissionsService"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R1 K2 [pcall]
        9 CALL                             R1 1 2
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K3 ["current"]
       13 JUMPIF                           R3 ; [+1]
       14 RETURN                           R0 0
       15 GETUPVAL                         R3 3
       16 NEWCLOSURE                       R4 P1
       17 CAPTURE                          UPVAL U1
       18 CALL                             R3 1 0
       19 JUMPIF                           R1 ; [+19]
       20 GETIMPORT                        R3 K5 [warn]
       22 LOADK                            R4 K6 ["[StartPage] Failed to remove the agent's access to %*: %*"]
       23 GETUPVAL                         R6 1
       24 GETTABLEKS                       R6 R6 K7 ["RealPath"]
       26 FASTCALL1                        TOSTRING R2 ; [+3]
       27 MOVE                             R8 R2
       28 GETIMPORT                        R7 K9 [tostring]
       30 CALL                             R7 1 1
       31 NAMECALL                         R4 R4 K10 ["format"]
       33 CALL                             R4 3 1
       34 CALL                             R3 1 0
       35 GETUPVAL                         R3 4
       36 LOADK                            R4 K11 ["LocalFolderRemoveFailed"]
       37 CALL                             R3 1 0
       38 JUMP                             ; [+5]
       39 JUMPIFEQKB                       R2 TRUE ; [+4]
       41 GETUPVAL                         R3 4
       42 LOADK                            R4 K12 ["LocalFolderRemoveIncomplete"]
       43 CALL                             R3 1 0
       44 GETUPVAL                         R3 5
       45 CALL                             R3 0 0
       46 RETURN                           R0 0

PROTO_11:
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
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_12:
        0 GETIMPORT                        R0 K3 [Enum.VirtualFileAccessMode.ReadWrite]
        2 GETUPVAL                         R1 0
        3 JUMPIFNOTEQKS                    R1 K4 ["files"] ; [+11]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R3 2
        7 GETUPVAL                         R4 3
        8 DUPTABLE                         R5 K8 [{["AccessMode"], ["Multiselect"] = True}]
        9 SETTABLEKS                       R0 R5 K5 ["AccessMode"]
       11 NAMECALL                         R1 R1 K9 ["PromptAccessFilesAsync"]
       13 CALL                             R1 4 -1
       14 RETURN                           R1 -1
       15 GETUPVAL                         R1 1
       16 GETUPVAL                         R3 2
       17 GETUPVAL                         R4 3
       18 DUPTABLE                         R5 K10 [{"AccessMode"}]
       19 SETTABLEKS                       R0 R5 K5 ["AccessMode"]
       21 NAMECALL                         R1 R1 K11 ["PromptAccessDirectoryAsync"]
       23 CALL                             R1 4 -1
       24 RETURN                           R1 -1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["StudioService"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["createMountDir"]
        6 GETUPVAL                         R2 2
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K2 ["clampReason"]
       11 GETUPVAL                         R3 3
       12 CALL                             R2 1 1
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R0
       16 CAPTURE                          VAL R2
       17 CAPTURE                          VAL R1
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R3 K4 [pcall]
       21 CALL                             R3 1 2
       22 GETUPVAL                         R5 4
       23 GETTABLEKS                       R5 R5 K5 ["current"]
       25 JUMPIF                           R5 ; [+1]
       26 RETURN                           R0 0
       27 GETUPVAL                         R5 5
       28 LOADB                            R6 0
       29 CALL                             R5 1 0
       30 JUMPIFNOT                        R3 ; [+5]
       31 JUMPIFEQKNIL                     R4 ; [+3]
       33 GETUPVAL                         R5 6
       34 CALL                             R5 0 0
       35 RETURN                           R0 0
       36 GETUPVAL                         R6 7
       37 GETUPVAL                         R7 2
       38 GETTABLE                         R5 R6 R7
       39 GETUPVAL                         R6 1
       40 GETTABLEKS                       R6 R6 K6 ["getErrorCode"]
       42 MOVE                             R7 R4
       43 CALL                             R6 1 1
       44 JUMPIFNOTEQKS                    R6 K7 ["RATE_LIMITED"] ; [+5]
       46 GETUPVAL                         R7 8
       47 LOADK                            R8 K8 ["LocalFolderRateLimited"]
       48 CALL                             R7 1 0
       49 RETURN                           R0 0
       50 JUMPIFNOTEQKS                    R6 K9 ["ACCESS_DENIED"] ; [+6]
       52 GETUPVAL                         R7 8
       53 GETTABLEKS                       R8 R5 K10 ["accessDenied"]
       55 CALL                             R7 1 0
       56 RETURN                           R0 0
       57 JUMPIFNOTEQKS                    R6 K11 ["INVALID_PATH"] ; [+9]
       59 GETTABLEKS                       R7 R5 K12 ["blockedType"]
       61 JUMPIFNOT                        R7 ; [+5]
       62 GETUPVAL                         R7 8
       63 GETTABLEKS                       R8 R5 K12 ["blockedType"]
       65 CALL                             R7 1 0
       66 RETURN                           R0 0
       67 GETIMPORT                        R7 K14 [warn]
       69 LOADK                            R8 K15 ["[StartPage] Failed to add %* for the agent: %*"]
       70 GETUPVAL                         R10 2
       71 FASTCALL1                        TOSTRING R4 ; [+3]
       72 MOVE                             R12 R4
       73 GETIMPORT                        R11 K17 [tostring]
       75 CALL                             R11 1 1
       76 NAMECALL                         R8 R8 K18 ["format"]
       78 CALL                             R8 3 1
       79 CALL                             R7 1 0
       80 GETUPVAL                         R7 8
       81 GETTABLEKS                       R8 R5 K19 ["addFailed"]
       83 CALL                             R7 1 0
       84 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 LOADB                            R3 1
        2 CALL                             R2 1 0
        3 GETUPVAL                         R2 1
        4 LOADNIL                          R3
        5 CALL                             R2 1 0
        6 GETIMPORT                        R2 K2 [task.spawn]
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          VAL R0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          UPVAL U1
       18 CALL                             R2 1 0
       19 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 NEWTABLE                         R2 0 0
        5 CALL                             R1 1 2
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K0 ["useState"]
        9 LOADK                            R4 K1 ["loading"]
       10 CALL                             R3 1 2
       11 GETUPVAL                         R5 0
       12 GETTABLEKS                       R5 R5 K0 ["useState"]
       14 NEWTABLE                         R6 0 0
       16 CALL                             R5 1 2
       17 GETUPVAL                         R7 0
       18 GETTABLEKS                       R7 R7 K0 ["useState"]
       20 LOADB                            R8 0
       21 CALL                             R7 1 2
       22 GETUPVAL                         R9 0
       23 GETTABLEKS                       R9 R9 K0 ["useState"]
       25 LOADNIL                          R10
       26 CALL                             R9 1 2
       27 GETUPVAL                         R11 0
       28 GETTABLEKS                       R11 R11 K2 ["useRef"]
       30 LOADB                            R12 1
       31 CALL                             R11 1 1
       32 GETUPVAL                         R12 0
       33 GETTABLEKS                       R12 R12 K2 ["useRef"]
       35 LOADN                            R13 0
       36 CALL                             R12 1 1
       37 GETUPVAL                         R13 0
       38 GETTABLEKS                       R13 R13 K3 ["useCallback"]
       40 NEWCLOSURE                       R14 P0
       41 CAPTURE                          VAL R12
       42 CAPTURE                          UPVAL U1
       43 CAPTURE                          VAL R11
       44 CAPTURE                          VAL R4
       45 CAPTURE                          VAL R2
       46 CAPTURE                          UPVAL U2
       47 NEWTABLE                         R15 0 0
       49 CALL                             R13 2 1
       50 GETUPVAL                         R14 0
       51 GETTABLEKS                       R14 R14 K4 ["useEffect"]
       53 NEWCLOSURE                       R15 P1
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R11
       56 CAPTURE                          VAL R13
       57 CAPTURE                          UPVAL U1
       58 NEWTABLE                         R16 0 2
       60 MOVE                             R17 R0
       61 MOVE                             R18 R13
       62 SETLIST                          R16 R17 2 [1]
       64 CALL                             R14 2 0
       65 GETUPVAL                         R14 0
       66 GETTABLEKS                       R14 R14 K3 ["useCallback"]
       68 NEWCLOSURE                       R15 P2
       69 CAPTURE                          VAL R4
       70 CAPTURE                          VAL R13
       71 NEWTABLE                         R16 0 1
       73 MOVE                             R17 R13
       74 SETLIST                          R16 R17 1 [1]
       76 CALL                             R14 2 1
       77 GETUPVAL                         R15 0
       78 GETTABLEKS                       R15 R15 K3 ["useCallback"]
       80 NEWCLOSURE                       R16 P3
       81 CAPTURE                          VAL R10
       82 CAPTURE                          VAL R6
       83 CAPTURE                          UPVAL U1
       84 CAPTURE                          VAL R11
       85 CAPTURE                          VAL R13
       86 NEWTABLE                         R17 0 1
       88 MOVE                             R18 R13
       89 SETLIST                          R17 R18 1 [1]
       91 CALL                             R15 2 1
       92 GETUPVAL                         R16 0
       93 GETTABLEKS                       R16 R16 K3 ["useCallback"]
       95 NEWCLOSURE                       R17 P4
       96 CAPTURE                          VAL R8
       97 CAPTURE                          VAL R10
       98 CAPTURE                          UPVAL U1
       99 CAPTURE                          UPVAL U2
      100 CAPTURE                          VAL R11
      101 CAPTURE                          VAL R13
      102 CAPTURE                          UPVAL U3
      103 NEWTABLE                         R18 0 1
      105 MOVE                             R19 R13
      106 SETLIST                          R18 R19 1 [1]
      108 CALL                             R16 2 1
      109 DUPTABLE                         R17 K13 [{"status", "grants", "removingPaths", "isPrompting", "message", "retry", "remove", "add"}]
      110 SETTABLEKS                       R3 R17 K5 ["status"]
      112 SETTABLEKS                       R1 R17 K6 ["grants"]
      114 SETTABLEKS                       R5 R17 K7 ["removingPaths"]
      116 SETTABLEKS                       R7 R17 K8 ["isPrompting"]
      118 SETTABLEKS                       R9 R17 K9 ["message"]
      120 SETTABLEKS                       R14 R17 K10 ["retry"]
      122 SETTABLEKS                       R15 R17 K11 ["remove"]
      124 SETTABLEKS                       R16 R17 K12 ["add"]
      126 RETURN                           R17 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["Services"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Foundation"]
       29 GETTABLEKS                       R4 R4 K12 ["Components"]
       31 GETTABLEKS                       R4 R4 K13 ["McpPermissionsPage"]
       33 GETTABLEKS                       R4 R4 K14 ["AgentFileAccess"]
       35 CALL                             R3 1 1
       36 DUPTABLE                         R4 K17 [{"directory", "files"}]
       37 DUPTABLE                         R5 K22 [{["accessDenied"] = "LocalFolderDirectoryAccessDenied", ["addFailed"] = "LocalFolderDirectoryAddFailed"}]
       38 SETTABLEKS                       R5 R4 K15 ["directory"]
       40 DUPTABLE                         R5 K27 [{["accessDenied"] = "LocalFolderFilesAccessDenied", ["addFailed"] = "LocalFolderFilesAddFailed", ["blockedType"] = "LocalFolderFilesBlockedType"}]
       41 SETTABLEKS                       R5 R4 K16 ["files"]
       43 DUPCLOSURE                       R5 K28 [PROTO_15]
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R2
       46 CAPTURE                          VAL R3
       47 CAPTURE                          VAL R4
       48 RETURN                           R5 1
