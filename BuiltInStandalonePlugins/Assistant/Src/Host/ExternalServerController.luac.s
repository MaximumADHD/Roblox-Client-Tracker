PROTO_0:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+10]
        8 GETIMPORT                        R2 K4 [string.find]
       10 MOVE                             R3 R0
       11 LOADK                            R4 K5 ["^401"]
       12 CALL                             R2 2 1
       13 JUMPIFNOTEQKNIL                  R2 ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 RETURN                           R1 1

PROTO_1:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
        7 DUPTABLE                         R1 K5 [{["error"] = "MCP Server not supported"}]
        8 RETURN                           R1 1
        9 GETTABLEKS                       R2 R0 K3 ["error"]
       11 FASTCALL1                        TYPEOF R2 ; [+2]
       12 GETIMPORT                        R1 K1 [typeof]
       14 CALL                             R1 1 1
       15 JUMPIFNOTEQKS                    R1 K6 ["string"] ; [+7]
       17 DUPTABLE                         R1 K7 [{"error"}]
       18 GETTABLEKS                       R2 R0 K3 ["error"]
       20 SETTABLEKS                       R2 R1 K3 ["error"]
       22 RETURN                           R1 1
       23 GETTABLEKS                       R2 R0 K8 ["mcpServers"]
       25 FASTCALL1                        TYPEOF R2 ; [+2]
       26 GETIMPORT                        R1 K1 [typeof]
       28 CALL                             R1 1 1
       29 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+2]
       31 RETURN                           R0 1
       32 DUPTABLE                         R1 K5 [{["error"] = "MCP Server not supported"}]
       33 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
        3 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["getMCPProxyTokenAsync"]
        6 CALL                             R0 0 -1
        7 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["EventLogger"]
        6 GETTABLEKS                       R0 R0 K2 ["logMCPProxyTokenRead"]
        8 DUPTABLE                         R1 K5 [{"outcome", "errorMessage"}]
        9 GETUPVAL                         R2 1
       10 SETTABLEKS                       R2 R1 K3 ["outcome"]
       12 GETUPVAL                         R2 2
       13 SETTABLEKS                       R2 R1 K4 ["errorMessage"]
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
        3 JUMPIF                           R0 ; [+2]
        4 LOADNIL                          R0
        5 RETURN                           R0 1
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K1 ["EngineFeatureAssistantMCPProxyTokenSharedReadEnabled"]
        9 JUMPIFNOT                        R0 ; [+5]
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R0 R0 K2 ["getAuthHeaders"]
       13 CALL                             R0 0 -1
       14 RETURN                           R0 -1
       15 DUPCLOSURE                       R1 K3 [PROTO_3]
       16 CAPTURE                          UPVAL U2
       17 FASTPCALL                        pcall 1 ; [+2]
       18 GETIMPORT                        R0 K5 [pcall]
       20 CALL                             R0 1 2
       21 LOADNIL                          R2
       22 LOADNIL                          R3
       23 LOADNIL                          R4
       24 JUMPIF                           R0 ; [+8]
       25 LOADK                            R2 K6 ["threw"]
       26 FASTCALL1                        TOSTRING R1 ; [+3]
       27 MOVE                             R6 R1
       28 GETIMPORT                        R5 K8 [tostring]
       30 CALL                             R5 1 1
       31 MOVE                             R3 R5
       32 JUMP                             ; [+13]
       33 FASTCALL1                        TYPE R1 ; [+3]
       34 MOVE                             R6 R1
       35 GETIMPORT                        R5 K10 [type]
       37 CALL                             R5 1 1
       38 JUMPIFNOTEQKS                    R5 K11 ["string"] ; [+3]
       40 JUMPIFNOTEQKS                    R1 K12 [""] ; [+3]
       42 LOADK                            R2 K13 ["missing"]
       43 JUMP                             ; [+2]
       44 LOADK                            R2 K14 ["ok"]
       45 MOVE                             R4 R1
       46 GETUPVAL                         R5 3
       47 JUMPIFEQ                         R5 R2 ; [+10]
       49 SETUPVAL                         R2 3
       50 NEWCLOSURE                       R6 P1
       51 CAPTURE                          UPVAL U2
       52 CAPTURE                          REF R2
       53 CAPTURE                          REF R3
       54 FASTPCALL                        pcall 1 ; [+2]
       55 GETIMPORT                        R5 K5 [pcall]
       57 CALL                             R5 1 0
       58 JUMPIFNOT                        R4 ; [+9]
       59 DUPTABLE                         R5 K16 [{"authorization"}]
       60 LOADK                            R6 K17 ["Bearer %*"]
       61 MOVE                             R8 R4
       62 NAMECALL                         R6 R6 K18 ["format"]
       64 CALL                             R6 2 1
       65 SETTABLEKS                       R6 R5 K15 ["authorization"]
       67 JUMP                             ; [+1]
       68 LOADNIL                          R5
       69 CLOSEUPVALS                      R2
       70 RETURN                           R5 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADNIL                          R0
        4 GETUPVAL                         R1 1
        5 JUMPIF                           R1 ; [+2]
        6 LOADK                            R0 K0 ["off"]
        7 JUMP                             ; [+32]
        8 GETUPVAL                         R1 2
        9 NAMECALL                         R1 R1 K1 ["get"]
       11 CALL                             R1 1 1
       12 JUMPIFEQKNIL                     R1 ; [+3]
       14 LOADK                            R0 K2 ["error"]
       15 JUMP                             ; [+24]
       16 GETUPVAL                         R1 3
       17 JUMPIF                           R1 ; [+2]
       18 LOADK                            R0 K3 ["indeterminate"]
       19 JUMP                             ; [+20]
       20 GETUPVAL                         R1 4
       21 JUMPIFNOT                        R1 ; [+17]
       22 GETUPVAL                         R1 4
       23 GETTABLEKS                       R1 R1 K4 ["isActive"]
       25 NAMECALL                         R1 R1 K1 ["get"]
       27 CALL                             R1 1 1
       28 JUMPIFNOT                        R1 ; [+10]
       29 GETUPVAL                         R2 5
       30 NAMECALL                         R2 R2 K1 ["get"]
       32 CALL                             R2 1 1
       33 LENGTH                           R1 R2
       34 LOADN                            R2 0
       35 JUMPIFNOTLT                      R2 R1 ; [+3]
       37 LOADK                            R0 K5 ["connected"]
       38 JUMP                             ; [+1]
       39 LOADK                            R0 K6 ["ready"]
       40 GETUPVAL                         R1 0
       41 MOVE                             R2 R0
       42 GETUPVAL                         R4 5
       43 NAMECALL                         R4 R4 K1 ["get"]
       45 CALL                             R4 1 1
       46 LENGTH                           R3 R4
       47 CALL                             R1 2 0
       48 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getFocusedDataModelEnum"]
        3 CALL                             R0 0 1
        4 LOADB                            R1 0
        5 GETIMPORT                        R2 K4 [Enum.StudioDataModelType.Edit]
        7 JUMPIFEQ                         R0 R2 ; [+7]
        9 GETIMPORT                        R2 K6 [Enum.StudioDataModelType.None]
       11 JUMPIFNOTEQ                      R0 R2 ; [+2]
       13 LOADB                            R1 0 +1
       14 LOADB                            R1 1
       15 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getFocusedDataModelEnum"]
        3 CALL                             R1 0 1
        4 GETIMPORT                        R2 K4 [Enum.StudioDataModelType.None]
        6 JUMPIFNOTEQ                      R1 R2 ; [+2]
        8 LOADB                            R0 0 +1
        9 LOADB                            R0 1
       10 RETURN                           R0 1

PROTO_9:
        0 JUMPIF                           R0 ; [+2]
        1 LOADB                            R1 0
        2 RETURN                           R1 1
        3 GETUPVAL                         R1 0
        4 JUMPIF                           R1 ; [+2]
        5 LOADB                            R1 0
        6 RETURN                           R1 1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["isActive"]
       10 NAMECALL                         R1 R1 K1 ["get"]
       12 CALL                             R1 1 -1
       13 RETURN                           R1 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+9]
        2 GETIMPORT                        R1 K2 [task.cancel]
        4 GETUPVAL                         R2 0
        5 FASTPCALL                        pcall 2 ; [+2]
        6 GETIMPORT                        R0 K4 [pcall]
        8 CALL                             R0 2 0
        9 LOADNIL                          R0
       10 SETUPVAL                         R0 0
       11 RETURN                           R0 0

PROTO_11:
        0 LOADNIL                          R0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["getNameAsync"]
        4 CALL                             R1 0 1
        5 JUMPIFEQ                         R1 R0 ; [+19]
        7 GETUPVAL                         R2 1
        8 DUPTABLE                         R4 K5 [{["_meta"], ["data"], ["level"] = "info"}]
        9 DUPTABLE                         R5 K7 [{"studio_name"}]
       10 SETTABLEKS                       R1 R5 K6 ["studio_name"]
       12 SETTABLEKS                       R5 R4 K1 ["_meta"]
       14 LOADK                            R5 K8 ["Server started for %*"]
       15 MOVE                             R7 R1
       16 NAMECALL                         R5 R5 K9 ["format"]
       18 CALL                             R5 2 1
       19 SETTABLEKS                       R5 R4 K2 ["data"]
       21 NAMECALL                         R2 R2 K10 ["sendLoggingMessage"]
       23 CALL                             R2 2 0
       24 MOVE                             R0 R1
       25 GETIMPORT                        R2 K13 [task.wait]
       27 GETUPVAL                         R3 2
       28 GETTABLEKS                       R3 R3 K14 ["FIntAssistantStudioNameCheckInterval"]
       30 CALL                             R2 1 0
       31 JUMPBACK                         ; [-31]
       32 RETURN                           R0 0

PROTO_12:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U2
        6 CALL                             R1 1 1
        7 SETUPVAL                         R1 0
        8 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+9]
        2 GETIMPORT                        R1 K2 [task.cancel]
        4 GETUPVAL                         R2 0
        5 FASTPCALL                        pcall 2 ; [+2]
        6 GETIMPORT                        R0 K4 [pcall]
        8 CALL                             R0 2 0
        9 LOADNIL                          R0
       10 SETUPVAL                         R0 0
       11 GETUPVAL                         R0 1
       12 JUMPIFNOT                        R0 ; [+6]
       13 GETUPVAL                         R0 1
       14 NAMECALL                         R0 R0 K5 ["Disconnect"]
       16 CALL                             R0 1 0
       17 LOADNIL                          R0
       18 SETUPVAL                         R0 1
       19 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+9]
        2 GETIMPORT                        R1 K2 [task.cancel]
        4 GETUPVAL                         R2 0
        5 FASTPCALL                        pcall 2 ; [+2]
        6 GETIMPORT                        R0 K4 [pcall]
        8 CALL                             R0 2 0
        9 LOADNIL                          R0
       10 SETUPVAL                         R0 0
       11 GETUPVAL                         R0 1
       12 JUMPIFNOT                        R0 ; [+6]
       13 GETUPVAL                         R0 1
       14 NAMECALL                         R0 R0 K5 ["Disconnect"]
       16 CALL                             R0 1 0
       17 LOADNIL                          R0
       18 SETUPVAL                         R0 1
       19 GETUPVAL                         R0 2
       20 JUMPIFNOT                        R0 ; [+6]
       21 GETUPVAL                         R0 2
       22 NAMECALL                         R0 R0 K5 ["Disconnect"]
       24 CALL                             R0 1 0
       25 LOADNIL                          R0
       26 SETUPVAL                         R0 2
       27 RETURN                           R0 0

PROTO_15:
        0 JUMPIFNOT                        R0 ; [+10]
        1 GETUPVAL                         R1 0
        2 GETIMPORT                        R2 K2 [task.spawn]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          VAL R1
        7 CAPTURE                          UPVAL U3
        8 CALL                             R2 1 1
        9 SETUPVAL                         R2 1
       10 RETURN                           R0 0
       11 GETUPVAL                         R1 1
       12 JUMPIFNOT                        R1 ; [+9]
       13 GETIMPORT                        R2 K4 [task.cancel]
       15 GETUPVAL                         R3 1
       16 FASTPCALL                        pcall 2 ; [+2]
       17 GETIMPORT                        R1 K6 [pcall]
       19 CALL                             R1 2 0
       20 LOADNIL                          R1
       21 SETUPVAL                         R1 1
       22 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+9]
        2 GETIMPORT                        R2 K2 [task.cancel]
        4 GETUPVAL                         R3 0
        5 FASTPCALL                        pcall 2 ; [+2]
        6 GETIMPORT                        R1 K4 [pcall]
        8 CALL                             R1 2 0
        9 LOADNIL                          R1
       10 SETUPVAL                         R1 0
       11 GETUPVAL                         R1 1
       12 JUMPIFNOT                        R1 ; [+6]
       13 GETUPVAL                         R1 1
       14 NAMECALL                         R1 R1 K5 ["Disconnect"]
       16 CALL                             R1 1 0
       17 LOADNIL                          R1
       18 SETUPVAL                         R1 1
       19 JUMPIF                           R0 ; [+1]
       20 RETURN                           R0 0
       21 GETUPVAL                         R2 2
       22 FASTCALL2K                       ASSERT R2 K6 ; [+4]
       24 LOADK                            R3 K6 ["WebSocket transport is not set"]
       25 GETIMPORT                        R1 K8 [assert]
       27 CALL                             R1 2 0
       28 GETUPVAL                         R1 2
       29 GETTABLEKS                       R1 R1 K9 ["isActive"]
       31 NEWCLOSURE                       R3 P0
       32 CAPTURE                          VAL R0
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          UPVAL U4
       36 LOADB                            R4 1
       37 NAMECALL                         R1 R1 K10 ["connect"]
       39 CALL                             R1 3 1
       40 SETUPVAL                         R1 1
       41 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clearCache"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+9]
        6 GETIMPORT                        R1 K3 [task.cancel]
        8 GETUPVAL                         R2 1
        9 FASTPCALL                        pcall 2 ; [+2]
       10 GETIMPORT                        R0 K5 [pcall]
       12 CALL                             R0 2 0
       13 LOADNIL                          R0
       14 SETUPVAL                         R0 1
       15 GETUPVAL                         R0 2
       16 JUMPIFNOT                        R0 ; [+6]
       17 GETUPVAL                         R0 2
       18 NAMECALL                         R0 R0 K6 ["Disconnect"]
       20 CALL                             R0 1 0
       21 LOADNIL                          R0
       22 SETUPVAL                         R0 2
       23 GETUPVAL                         R0 3
       24 JUMPIFNOT                        R0 ; [+6]
       25 GETUPVAL                         R0 3
       26 NAMECALL                         R0 R0 K6 ["Disconnect"]
       28 CALL                             R0 1 0
       29 LOADNIL                          R0
       30 SETUPVAL                         R0 3
       31 GETUPVAL                         R1 4
       32 GETTABLEKS                       R1 R1 K7 ["getFocusedDataModelEnum"]
       34 CALL                             R1 0 1
       35 GETIMPORT                        R2 K11 [Enum.StudioDataModelType.None]
       37 JUMPIFNOTEQ                      R1 R2 ; [+2]
       39 LOADB                            R0 0 +1
       40 LOADB                            R0 1
       41 JUMPIF                           R0 ; [+33]
       42 GETUPVAL                         R0 5
       43 NAMECALL                         R0 R0 K12 ["get"]
       45 CALL                             R0 1 1
       46 JUMPIF                           R0 ; [+2]
       47 LOADB                            R1 0
       48 JUMP                             ; [+10]
       49 GETUPVAL                         R2 6
       50 JUMPIF                           R2 ; [+2]
       51 LOADB                            R1 0
       52 JUMP                             ; [+6]
       53 GETUPVAL                         R1 6
       54 GETTABLEKS                       R1 R1 K13 ["isActive"]
       56 NAMECALL                         R1 R1 K12 ["get"]
       58 CALL                             R1 1 1
       59 JUMPIFNOT                        R1 ; [+14]
       60 FASTCALL2K                       ASSERT R0 K14 ; [+5]
       62 MOVE                             R2 R0
       63 LOADK                            R3 K14 ["Server is nil"]
       64 GETIMPORT                        R1 K16 [assert]
       66 CALL                             R1 2 0
       67 DUPTABLE                         R3 K22 [{["_meta"], ["data"] = "Studio is not inside a place", ["level"] = "info"}]
       68 DUPTABLE                         R4 K25 [{["studio_name"] = ""}]
       69 SETTABLEKS                       R4 R3 K17 ["_meta"]
       71 NAMECALL                         R1 R0 K26 ["sendLoggingMessage"]
       73 CALL                             R1 2 0
       74 RETURN                           R0 0
       75 GETUPVAL                         R0 5
       76 NEWCLOSURE                       R2 P0
       77 CAPTURE                          UPVAL U1
       78 CAPTURE                          UPVAL U2
       79 CAPTURE                          UPVAL U6
       80 CAPTURE                          UPVAL U0
       81 CAPTURE                          UPVAL U7
       82 LOADB                            R3 1
       83 NAMECALL                         R0 R0 K27 ["connect"]
       85 CALL                             R0 3 1
       86 SETUPVAL                         R0 3
       87 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["getAssistantPermissionsBridge"]
        6 CALL                             R0 0 1
        7 JUMPIFNOT                        R0 ; [+16]
        8 NAMECALL                         R1 R0 K2 ["SyncPermissionsAsync"]
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K3 ["FFlagStudioAssistantPermissionsHideNetwork"]
       14 JUMPIFNOT                        R1 ; [+9]
       15 GETUPVAL                         R1 2
       16 GETTABLEKS                       R1 R1 K4 ["IntegrationManagement"]
       18 GETTABLEKS                       R1 R1 K5 ["ForcedExecutionPermissions"]
       20 GETTABLEKS                       R1 R1 K6 ["grantAsync"]
       22 MOVE                             R2 R0
       23 CALL                             R1 1 0
       24 RETURN                           R0 0

PROTO_19:
        0 DUPCLOSURE                       R1 K0 [PROTO_18]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R0 K2 [pcall]
        7 CALL                             R0 1 2
        8 JUMPIF                           R0 ; [+12]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K3 ["FFlagDebugLogAssistantUI"]
       12 JUMPIFNOT                        R2 ; [+8]
       13 GETIMPORT                        R2 K5 [warn]
       15 FASTCALL1                        TOSTRING R1 ; [+3]
       16 MOVE                             R4 R1
       17 GETIMPORT                        R3 K7 [tostring]
       19 CALL                             R3 1 1
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EngineFeatureStudioAssistantPermissions"]
        3 FASTCALL2K                       ASSERT R1 K1 ; [+4]
        5 LOADK                            R2 K1 ["syncAssistantPermissions requires EngineFeatureStudioAssistantPermissions"]
        6 GETIMPORT                        R0 K3 [assert]
        8 CALL                             R0 2 0
        9 GETIMPORT                        R0 K6 [task.spawn]
       11 DUPCLOSURE                       R1 K7 [PROTO_19]
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          UPVAL U2
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["set"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["set"]
        4 CALL                             R1 2 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["FFlagMCPClientCountAsASetting"]
        8 JUMPIFNOT                        R1 ; [+2]
        9 GETUPVAL                         R1 2
       10 CALL                             R1 0 0
       11 RETURN                           R0 0

PROTO_23:
        0 GETTABLEKS                       R1 R0 K0 ["connectionCountObservable"]
        2 JUMPIFNOT                        R1 ; [+9]
        3 GETTABLEKS                       R1 R0 K0 ["connectionCountObservable"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          UPVAL U1
        7 LOADB                            R4 1
        8 NAMECALL                         R1 R1 K1 ["connect"]
       10 CALL                             R1 3 1
       11 SETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R0 K2 ["activeConnectionsObservable"]
       14 JUMPIFNOT                        R1 ; [+11]
       15 GETTABLEKS                       R1 R0 K2 ["activeConnectionsObservable"]
       17 NEWCLOSURE                       R3 P1
       18 CAPTURE                          UPVAL U3
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          UPVAL U5
       21 LOADB                            R4 1
       22 NAMECALL                         R1 R1 K1 ["connect"]
       24 CALL                             R1 3 1
       25 SETUPVAL                         R1 2
       26 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagMCPClientCountAsASetting"]
        3 JUMPIFNOT                        R0 ; [+8]
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K1 ["Disconnect"]
        9 CALL                             R0 1 0
       10 LOADNIL                          R0
       11 SETUPVAL                         R0 1
       12 GETUPVAL                         R0 2
       13 JUMPIFNOT                        R0 ; [+6]
       14 GETUPVAL                         R0 2
       15 NAMECALL                         R0 R0 K1 ["Disconnect"]
       17 CALL                             R0 1 0
       18 LOADNIL                          R0
       19 SETUPVAL                         R0 2
       20 GETUPVAL                         R0 3
       21 JUMPIFNOT                        R0 ; [+6]
       22 GETUPVAL                         R0 3
       23 NAMECALL                         R0 R0 K1 ["Disconnect"]
       25 CALL                             R0 1 0
       26 LOADNIL                          R0
       27 SETUPVAL                         R0 3
       28 GETUPVAL                         R0 4
       29 LOADN                            R2 0
       30 NAMECALL                         R0 R0 K2 ["set"]
       32 CALL                             R0 2 0
       33 GETUPVAL                         R0 5
       34 NEWTABLE                         R2 0 0
       36 NAMECALL                         R0 R0 K2 ["set"]
       38 CALL                             R0 2 0
       39 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["EventLogger"]
        6 GETTABLEKS                       R0 R0 K2 ["logMCPProxyAuthRejected"]
        8 DUPTABLE                         R1 K5 [{"sendTokenEnabled", "tokenOutcome"}]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K6 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
       12 SETTABLEKS                       R2 R1 K3 ["sendTokenEnabled"]
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K7 ["EngineFeatureAssistantMCPProxyTokenSharedReadEnabled"]
       17 JUMPIFNOT                        R3 ; [+11]
       18 GETUPVAL                         R3 1
       19 GETTABLEKS                       R3 R3 K6 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
       21 JUMPIFNOT                        R3 ; [+5]
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R2 R2 K8 ["getLastOutcome"]
       25 CALL                             R2 0 1
       26 JUMP                             ; [+3]
       27 LOADNIL                          R2
       28 JUMP                             ; [+1]
       29 GETUPVAL                         R2 3
       30 SETTABLEKS                       R2 R1 K4 ["tokenOutcome"]
       32 CALL                             R0 1 0
       33 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 ADDK                             R0 R0 K0 [1]
        2 SETUPVAL                         R0 0
        3 GETUPVAL                         R0 0
        4 LOADN                            R1 2
        5 JUMPIFLT                         R0 R1 ; [+7]
        7 GETUPVAL                         R0 1
        8 NAMECALL                         R0 R0 K1 ["get"]
       10 CALL                             R0 1 1
       11 JUMPIFEQKNIL                     R0 ; [+2]
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K2 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
       17 JUMPIFNOT                        R1 ; [+2]
       18 LOADK                            R0 K3 ["authFailed"]
       19 JUMP                             ; [+1]
       20 LOADK                            R0 K4 ["restartRequired"]
       21 GETUPVAL                         R1 1
       22 MOVE                             R3 R0
       23 NAMECALL                         R1 R1 K5 ["set"]
       25 CALL                             R1 2 0
       26 GETIMPORT                        R1 K7 [warn]
       28 GETUPVAL                         R3 3
       29 GETTABLE                         R2 R3 R0
       30 CALL                             R1 1 0
       31 NEWCLOSURE                       R2 P0
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          UPVAL U6
       36 FASTPCALL                        pcall 1 ; [+2]
       37 GETIMPORT                        R1 K9 [pcall]
       39 CALL                             R1 1 0
       40 RETURN                           R0 0

PROTO_27:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+10]
        8 GETIMPORT                        R2 K4 [string.find]
       10 MOVE                             R3 R0
       11 LOADK                            R4 K5 ["^401"]
       12 CALL                             R2 2 1
       13 JUMPIFNOTEQKNIL                  R2 ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 JUMPIFNOT                        R1 ; [+2]
       18 GETUPVAL                         R1 0
       19 CALL                             R1 0 0
       20 RETURN                           R0 0

PROTO_28:
        0 JUMPIFNOT                        R0 ; [+7]
        1 LOADN                            R1 0
        2 SETUPVAL                         R1 0
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R3
        5 NAMECALL                         R1 R1 K0 ["set"]
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagMCPClientCountAsASetting"]
        3 JUMPIFNOT                        R0 ; [+12]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 JUMPIFNOTEQ                      R0 R1 ; [+9]
        8 GETUPVAL                         R0 3
        9 JUMPIFNOT                        R0 ; [+6]
       10 GETUPVAL                         R0 3
       11 NAMECALL                         R0 R0 K1 ["Disconnect"]
       13 CALL                             R0 1 0
       14 LOADNIL                          R0
       15 SETUPVAL                         R0 3
       16 GETUPVAL                         R0 4
       17 JUMPIFNOT                        R0 ; [+6]
       18 GETUPVAL                         R0 4
       19 NAMECALL                         R0 R0 K1 ["Disconnect"]
       21 CALL                             R0 1 0
       22 LOADNIL                          R0
       23 SETUPVAL                         R0 4
       24 GETUPVAL                         R0 5
       25 JUMPIFNOT                        R0 ; [+6]
       26 GETUPVAL                         R0 5
       27 NAMECALL                         R0 R0 K1 ["Disconnect"]
       29 CALL                             R0 1 0
       30 LOADNIL                          R0
       31 SETUPVAL                         R0 5
       32 GETUPVAL                         R0 6
       33 JUMPIFNOT                        R0 ; [+4]
       34 GETUPVAL                         R0 6
       35 CALL                             R0 0 0
       36 LOADNIL                          R0
       37 SETUPVAL                         R0 6
       38 GETUPVAL                         R0 7
       39 GETTABLEKS                       R0 R0 K2 ["destructor"]
       41 CALL                             R0 0 0
       42 GETUPVAL                         R0 2
       43 NAMECALL                         R0 R0 K3 ["close"]
       45 CALL                             R0 1 0
       46 GETUPVAL                         R0 1
       47 GETUPVAL                         R1 2
       48 JUMPIFNOTEQ                      R0 R1 ; [+8]
       50 GETUPVAL                         R0 8
       51 LOADNIL                          R2
       52 NAMECALL                         R0 R0 K4 ["set"]
       54 CALL                             R0 2 0
       55 LOADNIL                          R0
       56 SETUPVAL                         R0 1
       57 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagMCPClientCountAsASetting"]
        3 JUMPIFNOT                        R0 ; [+8]
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K1 ["Disconnect"]
        9 CALL                             R0 1 0
       10 LOADNIL                          R0
       11 SETUPVAL                         R0 1
       12 GETUPVAL                         R0 2
       13 GETTABLEKS                       R0 R0 K2 ["new"]
       15 DUPTABLE                         R1 K6 [{["url"] = "ws://localhost:13469/studio", ["getHeadersAsync"]}]
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K7 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
       19 JUMPIFNOT                        R3 ; [+2]
       20 GETUPVAL                         R2 3
       21 JUMP                             ; [+1]
       22 LOADNIL                          R2
       23 SETTABLEKS                       R2 R1 K5 ["getHeadersAsync"]
       25 CALL                             R0 1 1
       26 SETUPVAL                         R0 4
       27 GETUPVAL                         R1 0
       28 GETTABLEKS                       R1 R1 K0 ["FFlagMCPClientCountAsASetting"]
       30 JUMPIFNOT                        R1 ; [+9]
       31 GETUPVAL                         R1 5
       32 JUMPIFNOT                        R1 ; [+7]
       33 GETTABLEKS                       R1 R0 K8 ["isActive"]
       35 GETUPVAL                         R3 6
       36 NAMECALL                         R1 R1 K9 ["connect"]
       38 CALL                             R1 2 1
       39 SETUPVAL                         R1 1
       40 LOADNIL                          R1
       41 LOADNIL                          R2
       42 GETUPVAL                         R3 0
       43 GETTABLEKS                       R3 R3 K10 ["FFlagAssistantMCPProxyAuthRejectedWarn"]
       45 JUMPIFNOT                        R3 ; [+21]
       46 LOADN                            R3 0
       47 SETUPVAL                         R3 7
       48 GETTABLEKS                       R3 R0 K11 ["transport"]
       50 GETTABLEKS                       R3 R3 K12 ["onTransportError"]
       52 NEWCLOSURE                       R5 P0
       53 CAPTURE                          UPVAL U8
       54 NAMECALL                         R3 R3 K13 ["Connect"]
       56 CALL                             R3 2 1
       57 MOVE                             R1 R3
       58 GETTABLEKS                       R3 R0 K8 ["isActive"]
       60 NEWCLOSURE                       R5 P1
       61 CAPTURE                          UPVAL U7
       62 CAPTURE                          UPVAL U9
       63 NAMECALL                         R3 R3 K9 ["connect"]
       65 CALL                             R3 2 1
       66 MOVE                             R2 R3
       67 GETUPVAL                         R4 0
       68 GETTABLEKS                       R4 R4 K7 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
       70 JUMPIFNOT                        R4 ; [+10]
       71 GETUPVAL                         R4 0
       72 GETTABLEKS                       R4 R4 K14 ["EngineFeatureAssistantMCPProxyTokenSharedReadEnabled"]
       74 JUMPIFNOT                        R4 ; [+6]
       75 GETUPVAL                         R3 10
       76 GETTABLEKS                       R3 R3 K15 ["watchTransport"]
       78 MOVE                             R4 R0
       79 CALL                             R3 1 1
       80 JUMP                             ; [+1]
       81 LOADNIL                          R3
       82 GETUPVAL                         R4 11
       83 GETTABLEKS                       R4 R4 K16 ["startExternalServer"]
       85 MOVE                             R5 R0
       86 GETUPVAL                         R6 12
       87 CALL                             R4 2 1
       88 GETTABLEKS                       R5 R4 K17 ["promise"]
       90 NAMECALL                         R5 R5 K18 ["await"]
       92 CALL                             R5 1 2
       93 NEWCLOSURE                       R7 P2
       94 CAPTURE                          UPVAL U0
       95 CAPTURE                          UPVAL U4
       96 CAPTURE                          VAL R0
       97 CAPTURE                          UPVAL U1
       98 CAPTURE                          REF R1
       99 CAPTURE                          REF R2
      100 CAPTURE                          REF R3
      101 CAPTURE                          VAL R4
      102 CAPTURE                          UPVAL U13
      103 JUMPIF                           R5 ; [+13]
      104 GETIMPORT                        R8 K20 [warn]
      106 LOADK                            R9 K21 ["Failed to start external server: %*"]
      107 MOVE                             R11 R6
      108 NAMECALL                         R9 R9 K22 ["format"]
      110 CALL                             R9 2 1
      111 CALL                             R8 1 0
      112 MOVE                             R8 R7
      113 CALL                             R8 0 0
      114 LOADNIL                          R8
      115 CLOSEUPVALS                      R1
      116 RETURN                           R8 1
      117 GETUPVAL                         R8 4
      118 JUMPIFNOTEQ                      R8 R0 ; [+7]
      120 GETUPVAL                         R8 13
      121 GETTABLEKS                       R10 R4 K23 ["server"]
      123 NAMECALL                         R8 R8 K24 ["set"]
      125 CALL                             R8 2 0
      126 DUPTABLE                         R8 K28 [{"disconnect", "connectionCountObservable", "activeConnectionsObservable"}]
      127 SETTABLEKS                       R7 R8 K25 ["disconnect"]
      129 GETTABLEKS                       R9 R4 K26 ["connectionCountObservable"]
      131 SETTABLEKS                       R9 R8 K26 ["connectionCountObservable"]
      133 GETTABLEKS                       R9 R4 K27 ["activeConnectionsObservable"]
      135 SETTABLEKS                       R9 R8 K27 ["activeConnectionsObservable"]
      137 CLOSEUPVALS                      R1
      138 RETURN                           R8 1

PROTO_31:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setUserSettingsAsync"]
        3 LOADK                            R1 K1 ["mcp-server"]
        4 NEWTABLE                         R2 1 0
        6 GETUPVAL                         R3 1
        7 SETTABLEKS                       R3 R2 K2 ["enabled"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setPluginSetting"]
        3 LOADK                            R1 K1 ["Assistant-ExternalMCPEnabled"]
        4 GETUPVAL                         R2 1
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["get"]
        3 CALL                             R1 0 1
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R1
        6 CAPTURE                          VAL R0
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R2 K2 [pcall]
       10 CALL                             R2 1 2
       11 JUMPIF                           R2 ; [+8]
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K3 ["FFlagDebugLogAssistantUI"]
       15 JUMPIFNOT                        R4 ; [+4]
       16 GETIMPORT                        R4 K5 [warn]
       18 MOVE                             R5 R3
       19 CALL                             R4 1 0
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K6 ["FFlagAssistantExternalMCPPluginSettingRedundancy"]
       23 JUMPIFNOT                        R4 ; [+18]
       24 NEWCLOSURE                       R5 P1
       25 CAPTURE                          VAL R1
       26 CAPTURE                          VAL R0
       27 FASTPCALL                        pcall 1 ; [+2]
       28 GETIMPORT                        R4 K2 [pcall]
       30 CALL                             R4 1 2
       31 MOVE                             R2 R4
       32 MOVE                             R3 R5
       33 JUMPIF                           R2 ; [+8]
       34 GETUPVAL                         R4 1
       35 GETTABLEKS                       R4 R4 K3 ["FFlagDebugLogAssistantUI"]
       37 JUMPIFNOT                        R4 ; [+4]
       38 GETIMPORT                        R4 K5 [warn]
       40 MOVE                             R5 R3
       41 CALL                             R4 1 0
       42 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["setupMCPServerAsync"]
        6 CALL                             R0 0 -1
        7 RETURN                           R0 -1

PROTO_35:
        0 DUPCLOSURE                       R1 K0 [PROTO_34]
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K2 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIFNOT                        R0 ; [+4]
        7 GETUPVAL                         R2 1
        8 MOVE                             R3 R1
        9 CALL                             R2 1 1
       10 JUMP                             ; [+1]
       11 DUPTABLE                         R2 K5 [{["error"] = "MCP Server not supported"}]
       12 GETUPVAL                         R3 2
       13 MOVE                             R5 R2
       14 NAMECALL                         R3 R3 K6 ["set"]
       16 CALL                             R3 2 0
       17 GETTABLEKS                       R3 R2 K3 ["error"]
       19 JUMPIFNOT                        R3 ; [+2]
       20 LOADB                            R3 0
       21 SETUPVAL                         R3 3
       22 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETIMPORT                        R0 K2 [task.spawn]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U0
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOTEQ                      R0 R1 ; [+3]
        4 GETUPVAL                         R0 2
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R1 0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K1 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+2]
        6 MOVE                             R2 R1
        7 JUMP                             ; [+1]
        8 LOADNIL                          R2
        9 JUMPIF                           R0 ; [+12]
       10 GETIMPORT                        R3 K3 [warn]
       12 LOADK                            R4 K4 ["Failed to start external server: %*"]
       13 FASTCALL1                        TOSTRING R1 ; [+3]
       14 MOVE                             R7 R1
       15 GETIMPORT                        R6 K6 [tostring]
       17 CALL                             R6 1 1
       18 NAMECALL                         R4 R4 K7 ["format"]
       20 CALL                             R4 2 1
       21 CALL                             R3 1 0
       22 JUMPIFNOT                        R2 ; [+10]
       23 GETUPVAL                         R3 1
       24 JUMPIF                           R3 ; [+4]
       25 GETUPVAL                         R3 2
       26 GETUPVAL                         R4 3
       27 JUMPIFEQ                         R3 R4 ; [+5]
       29 GETTABLEKS                       R3 R2 K8 ["disconnect"]
       31 CALL                             R3 0 0
       32 LOADNIL                          R2
       33 GETUPVAL                         R3 2
       34 GETUPVAL                         R4 3
       35 JUMPIFEQ                         R3 R4 ; [+2]
       37 RETURN                           R0 0
       38 LOADB                            R3 0
       39 SETUPVAL                         R3 4
       40 JUMPIFNOT                        R2 ; [+17]
       41 LOADN                            R3 0
       42 SETUPVAL                         R3 5
       43 SETUPVAL                         R2 6
       44 GETUPVAL                         R3 7
       45 MOVE                             R4 R2
       46 CALL                             R3 1 0
       47 GETUPVAL                         R3 8
       48 LOADK                            R5 K9 ["connected"]
       49 NAMECALL                         R3 R3 K10 ["set"]
       51 CALL                             R3 2 0
       52 GETUPVAL                         R3 9
       53 CALL                             R3 0 0
       54 GETUPVAL                         R3 10
       55 LOADB                            R4 1
       56 CALL                             R3 1 0
       57 JUMP                             ; [+40]
       58 GETUPVAL                         R3 11
       59 GETTABLEKS                       R3 R3 K11 ["FFlagAssistantExternalMCPRetryOnStartFailure"]
       61 JUMPIFNOT                        R3 ; [+23]
       62 GETUPVAL                         R3 5
       63 ADDK                             R3 R3 K12 [1]
       64 SETUPVAL                         R3 5
       65 LOADN                            R6 2
       66 GETUPVAL                         R8 5
       67 SUBK                             R7 R8 K12 [1]
       68 POW                              R5 R6 R7
       69 MULK                             R4 R5 K13 [2]
       70 LOADN                            R5 1
       71 LOADN                            R6 20
       72 FASTCALL                         MATH_CLAMP ; [+2]
       73 GETIMPORT                        R3 K16 [math.clamp]
       75 CALL                             R3 3 1
       76 GETIMPORT                        R4 K19 [task.delay]
       78 MOVE                             R5 R3
       79 NEWCLOSURE                       R6 P0
       80 CAPTURE                          UPVAL U2
       81 CAPTURE                          UPVAL U3
       82 CAPTURE                          UPVAL U12
       83 CALL                             R4 2 0
       84 JUMP                             ; [+13]
       85 GETUPVAL                         R3 11
       86 GETTABLEKS                       R3 R3 K20 ["FFlagMCPClientCountAsASetting"]
       88 JUMPIFNOT                        R3 ; [+2]
       89 LOADB                            R3 0
       90 SETUPVAL                         R3 13
       91 GETUPVAL                         R3 14
       92 JUMPIFNOT                        R3 ; [+5]
       93 GETUPVAL                         R3 14
       94 GETTABLEKS                       R3 R3 K21 ["publish"]
       96 LOADB                            R4 0
       97 CALL                             R3 1 0
       98 GETUPVAL                         R3 11
       99 GETTABLEKS                       R3 R3 K20 ["FFlagMCPClientCountAsASetting"]
      101 JUMPIFNOT                        R3 ; [+2]
      102 GETUPVAL                         R3 15
      103 CALL                             R3 0 0
      104 GETUPVAL                         R3 16
      105 LOADB                            R5 0
      106 NAMECALL                         R3 R3 K10 ["set"]
      108 CALL                             R3 2 0
      109 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 JUMPIFNOT                        R0 ; [+1]
        7 JUMP                             ; [+10]
        8 LOADB                            R0 1
        9 SETUPVAL                         R0 2
       10 GETIMPORT                        R0 K2 [task.spawn]
       12 NEWCLOSURE                       R1 P0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U2
       17 CALL                             R0 1 0
       18 GETUPVAL                         R0 6
       19 ADDK                             R0 R0 K3 [1]
       20 SETUPVAL                         R0 6
       21 GETUPVAL                         R0 6
       22 LOADB                            R1 1
       23 SETUPVAL                         R1 1
       24 GETUPVAL                         R1 7
       25 GETTABLEKS                       R1 R1 K4 ["FFlagMCPClientCountAsASetting"]
       27 JUMPIFNOT                        R1 ; [+4]
       28 LOADB                            R1 1
       29 SETUPVAL                         R1 8
       30 GETUPVAL                         R1 9
       31 CALL                             R1 0 0
       32 GETUPVAL                         R1 10
       33 JUMPIFNOT                        R1 ; [+5]
       34 GETUPVAL                         R1 10
       35 GETTABLEKS                       R1 R1 K5 ["publish"]
       37 LOADB                            R2 1
       38 CALL                             R1 1 0
       39 GETUPVAL                         R1 11
       40 LOADB                            R3 1
       41 NAMECALL                         R1 R1 K6 ["set"]
       43 CALL                             R1 2 0
       44 GETUPVAL                         R1 7
       45 GETTABLEKS                       R1 R1 K7 ["FFlagAssistantExternalMCPRetryOnStartFailure"]
       47 JUMPIFNOT                        R1 ; [+5]
       48 GETUPVAL                         R1 12
       49 LOADK                            R3 K8 ["connecting"]
       50 NAMECALL                         R1 R1 K6 ["set"]
       52 CALL                             R1 2 0
       53 GETIMPORT                        R1 K2 [task.spawn]
       55 NEWCLOSURE                       R2 P1
       56 CAPTURE                          UPVAL U13
       57 CAPTURE                          UPVAL U14
       58 CAPTURE                          VAL R0
       59 CAPTURE                          UPVAL U6
       60 CAPTURE                          UPVAL U1
       61 CAPTURE                          UPVAL U15
       62 CAPTURE                          UPVAL U0
       63 CAPTURE                          UPVAL U16
       64 CAPTURE                          UPVAL U12
       65 CAPTURE                          UPVAL U17
       66 CAPTURE                          UPVAL U18
       67 CAPTURE                          UPVAL U7
       68 CAPTURE                          UPVAL U19
       69 CAPTURE                          UPVAL U8
       70 CAPTURE                          UPVAL U10
       71 CAPTURE                          UPVAL U9
       72 CAPTURE                          UPVAL U11
       73 CALL                             R1 1 0
       74 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETUPVAL                         R1 2
        5 JUMPIFNOTEQ                      R0 R1 ; [+6]
        7 GETUPVAL                         R0 3
        8 LOADB                            R2 0
        9 NAMECALL                         R0 R0 K0 ["set"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagMCPClientCountAsASetting"]
        3 JUMPIFNOT                        R0 ; [+2]
        4 LOADB                            R0 0
        5 SETUPVAL                         R0 1
        6 GETUPVAL                         R0 2
        7 JUMPIFNOT                        R0 ; [+5]
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K1 ["publish"]
       11 LOADB                            R1 0
       12 CALL                             R0 1 0
       13 LOADB                            R0 0
       14 SETUPVAL                         R0 3
       15 GETUPVAL                         R0 4
       16 ADDK                             R0 R0 K2 [1]
       17 SETUPVAL                         R0 4
       18 LOADN                            R0 0
       19 SETUPVAL                         R0 5
       20 GETUPVAL                         R0 4
       21 GETUPVAL                         R1 6
       22 JUMPIFNOT                        R1 ; [+9]
       23 GETIMPORT                        R2 K5 [task.cancel]
       25 GETUPVAL                         R3 6
       26 FASTPCALL                        pcall 2 ; [+2]
       27 GETIMPORT                        R1 K7 [pcall]
       29 CALL                             R1 2 0
       30 LOADNIL                          R1
       31 SETUPVAL                         R1 6
       32 GETUPVAL                         R1 7
       33 JUMPIFNOT                        R1 ; [+6]
       34 GETUPVAL                         R1 7
       35 NAMECALL                         R1 R1 K8 ["Disconnect"]
       37 CALL                             R1 1 0
       38 LOADNIL                          R1
       39 SETUPVAL                         R1 7
       40 GETUPVAL                         R1 8
       41 JUMPIFNOT                        R1 ; [+6]
       42 GETUPVAL                         R1 8
       43 NAMECALL                         R1 R1 K8 ["Disconnect"]
       45 CALL                             R1 1 0
       46 LOADNIL                          R1
       47 SETUPVAL                         R1 8
       48 GETUPVAL                         R1 9
       49 JUMPIFNOT                        R1 ; [+6]
       50 GETUPVAL                         R1 9
       51 GETTABLEKS                       R1 R1 K9 ["disconnect"]
       53 CALL                             R1 0 0
       54 LOADNIL                          R1
       55 SETUPVAL                         R1 9
       56 GETUPVAL                         R1 10
       57 CALL                             R1 0 0
       58 GETUPVAL                         R1 0
       59 GETTABLEKS                       R1 R1 K10 ["FFlagAssistantMCPProxyAuthRejectedWarn"]
       61 JUMPIFNOT                        R1 ; [+5]
       62 GETUPVAL                         R1 11
       63 LOADNIL                          R3
       64 NAMECALL                         R1 R1 K11 ["set"]
       66 CALL                             R1 2 0
       67 GETUPVAL                         R1 12
       68 LOADK                            R3 K12 ["disconnected"]
       69 NAMECALL                         R1 R1 K11 ["set"]
       71 CALL                             R1 2 0
       72 GETUPVAL                         R1 0
       73 GETTABLEKS                       R1 R1 K0 ["FFlagMCPClientCountAsASetting"]
       75 JUMPIFNOT                        R1 ; [+2]
       76 GETUPVAL                         R1 13
       77 CALL                             R1 0 0
       78 GETUPVAL                         R1 14
       79 LOADB                            R3 1
       80 NAMECALL                         R1 R1 K11 ["set"]
       82 CALL                             R1 2 0
       83 GETIMPORT                        R1 K14 [task.spawn]
       85 NEWCLOSURE                       R2 P0
       86 CAPTURE                          UPVAL U15
       87 CAPTURE                          VAL R0
       88 CAPTURE                          UPVAL U4
       89 CAPTURE                          UPVAL U14
       90 CALL                             R1 1 0
       91 RETURN                           R0 0

PROTO_42:
        0 JUMPIFNOT                        R0 ; [+22]
        1 GETUPVAL                         R1 0
        2 CALL                             R1 0 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantMcpCapturePerTurn"]
        6 JUMPIFNOT                        R1 ; [+18]
        7 GETIMPORT                        R1 K3 [task.spawn]
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K4 ["IntegrationManagement"]
       12 GETTABLEKS                       R2 R2 K5 ["McpCaptureConsent"]
       14 GETTABLEKS                       R2 R2 K6 ["saveDefaultAsync"]
       16 GETUPVAL                         R3 3
       17 GETTABLEKS                       R3 R3 K7 ["get"]
       19 CALL                             R3 0 1
       20 LOADB                            R4 1
       21 CALL                             R1 3 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R1 4
       24 CALL                             R1 0 0
       25 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["resetStudioSessionId"]
        6 CALL                             R0 0 0
        7 GETUPVAL                         R0 1
        8 JUMPIF                           R0 ; [+3]
        9 GETUPVAL                         R0 2
       10 JUMPIF                           R0 ; [+1]
       11 RETURN                           R0 0
       12 LOADB                            R0 0
       13 SETUPVAL                         R0 2
       14 GETUPVAL                         R0 3
       15 ADDK                             R0 R0 K2 [1]
       16 SETUPVAL                         R0 3
       17 GETUPVAL                         R0 4
       18 JUMPIFNOT                        R0 ; [+9]
       19 GETIMPORT                        R1 K5 [task.cancel]
       21 GETUPVAL                         R2 4
       22 FASTPCALL                        pcall 2 ; [+2]
       23 GETIMPORT                        R0 K7 [pcall]
       25 CALL                             R0 2 0
       26 LOADNIL                          R0
       27 SETUPVAL                         R0 4
       28 GETUPVAL                         R0 5
       29 JUMPIFNOT                        R0 ; [+6]
       30 GETUPVAL                         R0 5
       31 NAMECALL                         R0 R0 K8 ["Disconnect"]
       33 CALL                             R0 1 0
       34 LOADNIL                          R0
       35 SETUPVAL                         R0 5
       36 GETUPVAL                         R0 6
       37 JUMPIFNOT                        R0 ; [+6]
       38 GETUPVAL                         R0 6
       39 NAMECALL                         R0 R0 K8 ["Disconnect"]
       41 CALL                             R0 1 0
       42 LOADNIL                          R0
       43 SETUPVAL                         R0 6
       44 GETUPVAL                         R0 1
       45 JUMPIFNOT                        R0 ; [+6]
       46 GETUPVAL                         R0 1
       47 GETTABLEKS                       R0 R0 K9 ["disconnect"]
       49 CALL                             R0 0 0
       50 LOADNIL                          R0
       51 SETUPVAL                         R0 1
       52 GETUPVAL                         R0 7
       53 CALL                             R0 0 0
       54 GETUPVAL                         R0 8
       55 GETTABLEKS                       R0 R0 K10 ["FFlagAssistantMCPProxyAuthRejectedWarn"]
       57 JUMPIFNOT                        R0 ; [+5]
       58 GETUPVAL                         R0 9
       59 LOADNIL                          R2
       60 NAMECALL                         R0 R0 K11 ["set"]
       62 CALL                             R0 2 0
       63 GETUPVAL                         R0 10
       64 LOADK                            R2 K12 ["disconnected"]
       65 NAMECALL                         R0 R0 K11 ["set"]
       67 CALL                             R0 2 0
       68 GETUPVAL                         R0 11
       69 CALL                             R0 0 0
       70 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getUserSettingsAsync"]
        3 LOADK                            R1 K1 ["mcp-server"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_45:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getPluginSetting"]
        3 LOADK                            R1 K1 ["Assistant-ExternalMCPEnabled"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_46:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setUserSettingsAsync"]
        3 LOADK                            R1 K1 ["mcp-server"]
        4 NEWTABLE                         R2 1 0
        6 LOADB                            R3 1
        7 SETTABLEKS                       R3 R2 K2 ["enabled"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setPluginSetting"]
        3 LOADK                            R1 K1 ["Assistant-ExternalMCPEnabled"]
        4 LOADB                            R2 1
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getUserSettingsAsync"]
        3 LOADK                            R1 K1 ["mcp-server"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_49:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["FFlagAssistantExternalMCPPluginSettingRedundancy"]
        7 JUMPIFNOT                        R1 ; [+95]
        8 NEWCLOSURE                       R2 P0
        9 CAPTURE                          VAL R0
       10 FASTPCALL                        pcall 1 ; [+2]
       11 GETIMPORT                        R1 K3 [pcall]
       13 CALL                             R1 1 2
       14 JUMPIF                           R1 ; [+12]
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K4 ["FFlagDebugLogAssistantUI"]
       18 JUMPIFNOT                        R3 ; [+8]
       19 GETIMPORT                        R3 K6 [warn]
       21 FASTCALL1                        TOSTRING R2 ; [+3]
       22 MOVE                             R5 R2
       23 GETIMPORT                        R4 K8 [tostring]
       25 CALL                             R4 1 1
       26 CALL                             R3 1 0
       27 JUMPIFNOT                        R1 ; [+4]
       28 JUMPIFNOT                        R2 ; [+3]
       29 GETTABLEKS                       R3 R2 K9 ["enabled"]
       31 JUMP                             ; [+1]
       32 LOADNIL                          R3
       33 NEWCLOSURE                       R5 P1
       34 CAPTURE                          VAL R0
       35 FASTPCALL                        pcall 1 ; [+2]
       36 GETIMPORT                        R4 K3 [pcall]
       38 CALL                             R4 1 2
       39 JUMPIF                           R4 ; [+12]
       40 GETUPVAL                         R6 1
       41 GETTABLEKS                       R6 R6 K4 ["FFlagDebugLogAssistantUI"]
       43 JUMPIFNOT                        R6 ; [+8]
       44 GETIMPORT                        R6 K6 [warn]
       46 FASTCALL1                        TOSTRING R5 ; [+3]
       47 MOVE                             R8 R5
       48 GETIMPORT                        R7 K8 [tostring]
       50 CALL                             R7 1 1
       51 CALL                             R6 1 0
       52 JUMPIF                           R4 ; [+1]
       53 LOADNIL                          R5
       54 OR                               R7 R3 R5
       55 JUMPIFEQKB                       R7 TRUE ; [+2]
       57 LOADB                            R6 0 +1
       58 LOADB                            R6 1
       59 JUMPIFNOT                        R6 ; [+42]
       60 JUMPIFEQ                         R3 R5 ; [+41]
       62 JUMPIF                           R3 ; [+19]
       63 NEWCLOSURE                       R8 P2
       64 CAPTURE                          VAL R0
       65 FASTPCALL                        pcall 1 ; [+2]
       66 GETIMPORT                        R7 K3 [pcall]
       68 CALL                             R7 1 2
       69 JUMPIF                           R7 ; [+12]
       70 GETUPVAL                         R9 1
       71 GETTABLEKS                       R9 R9 K4 ["FFlagDebugLogAssistantUI"]
       73 JUMPIFNOT                        R9 ; [+8]
       74 GETIMPORT                        R9 K6 [warn]
       76 FASTCALL1                        TOSTRING R8 ; [+3]
       77 MOVE                             R11 R8
       78 GETIMPORT                        R10 K8 [tostring]
       80 CALL                             R10 1 1
       81 CALL                             R9 1 0
       82 JUMPIF                           R5 ; [+19]
       83 NEWCLOSURE                       R8 P3
       84 CAPTURE                          VAL R0
       85 FASTPCALL                        pcall 1 ; [+2]
       86 GETIMPORT                        R7 K3 [pcall]
       88 CALL                             R7 1 2
       89 JUMPIF                           R7 ; [+12]
       90 GETUPVAL                         R9 1
       91 GETTABLEKS                       R9 R9 K4 ["FFlagDebugLogAssistantUI"]
       93 JUMPIFNOT                        R9 ; [+8]
       94 GETIMPORT                        R9 K6 [warn]
       96 FASTCALL1                        TOSTRING R8 ; [+3]
       97 MOVE                             R11 R8
       98 GETIMPORT                        R10 K8 [tostring]
      100 CALL                             R10 1 1
      101 CALL                             R9 1 0
      102 RETURN                           R6 1
      103 NEWCLOSURE                       R2 P4
      104 CAPTURE                          VAL R0
      105 FASTPCALL                        pcall 1 ; [+2]
      106 GETIMPORT                        R1 K3 [pcall]
      108 CALL                             R1 1 2
      109 JUMPIF                           R1 ; [+12]
      110 GETUPVAL                         R3 1
      111 GETTABLEKS                       R3 R3 K4 ["FFlagDebugLogAssistantUI"]
      113 JUMPIFNOT                        R3 ; [+8]
      114 GETIMPORT                        R3 K6 [warn]
      116 FASTCALL1                        TOSTRING R2 ; [+3]
      117 MOVE                             R5 R2
      118 GETIMPORT                        R4 K8 [tostring]
      120 CALL                             R4 1 1
      121 CALL                             R3 1 0
      122 MOVE                             R4 R1
      123 JUMPIFNOT                        R4 ; [+4]
      124 MOVE                             R4 R2
      125 JUMPIFNOT                        R4 ; [+2]
      126 GETTABLEKS                       R4 R2 K9 ["enabled"]
      128 JUMPIFEQKB                       R4 TRUE ; [+2]
      130 LOADB                            R3 0 +1
      131 LOADB                            R3 1
      132 RETURN                           R3 1

PROTO_50:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["waitForExternalToolCallsAsync"]
        3 LOADN                            R1 10
        4 LOADN                            R2 210
        5 CALL                             R0 2 0
        6 GETUPVAL                         R0 1
        7 JUMPIF                           R0 ; [+10]
        8 GETUPVAL                         R0 2
        9 GETUPVAL                         R1 3
       10 JUMPIFNOTEQ                      R0 R1 ; [+7]
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K1 ["clearExternalToolCalls"]
       15 CALL                             R0 0 0
       16 GETUPVAL                         R0 4
       17 CALL                             R0 0 0
       18 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getFocusedDataModelEnum"]
        3 CALL                             R1 0 1
        4 GETIMPORT                        R2 K4 [Enum.StudioDataModelType.None]
        6 JUMPIFNOTEQ                      R1 R2 ; [+2]
        8 LOADB                            R0 0 +1
        9 LOADB                            R0 1
       10 GETUPVAL                         R1 1
       11 JUMPIFNOTEQ                      R0 R1 ; [+2]
       13 RETURN                           R0 0
       14 SETUPVAL                         R0 1
       15 GETUPVAL                         R1 2
       16 CALL                             R1 0 0
       17 GETUPVAL                         R1 3
       18 GETTABLEKS                       R1 R1 K5 ["EngineFeatureStudioAssistantPermissions"]
       20 JUMPIFNOT                        R1 ; [+19]
       21 JUMPIFNOT                        R0 ; [+18]
       22 GETUPVAL                         R1 4
       23 JUMPIFNOT                        R1 ; [+16]
       24 GETUPVAL                         R2 3
       25 GETTABLEKS                       R2 R2 K5 ["EngineFeatureStudioAssistantPermissions"]
       27 FASTCALL2K                       ASSERT R2 K6 ; [+4]
       29 LOADK                            R3 K6 ["syncAssistantPermissions requires EngineFeatureStudioAssistantPermissions"]
       30 GETIMPORT                        R1 K8 [assert]
       32 CALL                             R1 2 0
       33 GETIMPORT                        R1 K11 [task.spawn]
       35 DUPCLOSURE                       R2 K12 [PROTO_19]
       36 CAPTURE                          UPVAL U5
       37 CAPTURE                          UPVAL U3
       38 CAPTURE                          UPVAL U6
       39 CALL                             R1 1 0
       40 GETUPVAL                         R1 3
       41 GETTABLEKS                       R1 R1 K13 ["FFlagAssistantResetMcpSessionOnPlaceClose"]
       43 JUMPIFNOT                        R1 ; [+28]
       44 JUMPIF                           R0 ; [+27]
       45 GETUPVAL                         R1 3
       46 GETTABLEKS                       R1 R1 K14 ["FFlagAssistantMcpOpenPlaceTool"]
       48 JUMPIFNOT                        R1 ; [+21]
       49 GETUPVAL                         R1 5
       50 GETTABLEKS                       R1 R1 K15 ["get"]
       52 CALL                             R1 0 1
       53 GETTABLEKS                       R1 R1 K16 ["reserveNextStudioSessionId"]
       55 CALL                             R1 0 0
       56 GETUPVAL                         R1 7
       57 ADDK                             R1 R1 K17 [1]
       58 SETUPVAL                         R1 7
       59 GETUPVAL                         R1 7
       60 GETIMPORT                        R2 K11 [task.spawn]
       62 NEWCLOSURE                       R3 P1
       63 CAPTURE                          UPVAL U8
       64 CAPTURE                          UPVAL U9
       65 CAPTURE                          VAL R1
       66 CAPTURE                          UPVAL U7
       67 CAPTURE                          UPVAL U10
       68 CALL                             R2 1 0
       69 RETURN                           R0 0
       70 GETUPVAL                         R1 10
       71 CALL                             R1 0 0
       72 RETURN                           R0 0

PROTO_52:
        0 LENGTH                           R2 R0
        1 LOADN                            R3 0
        2 JUMPIFLT                         R3 R2 ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 JUMPIFNOT                        R1 ; [+29]
        7 GETUPVAL                         R2 0
        8 JUMPIF                           R2 ; [+27]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K0 ["getFocusedDataModelEnum"]
       12 CALL                             R3 0 1
       13 GETIMPORT                        R4 K4 [Enum.StudioDataModelType.None]
       15 JUMPIFNOTEQ                      R3 R4 ; [+2]
       17 LOADB                            R2 0 +1
       18 LOADB                            R2 1
       19 JUMPIFNOT                        R2 ; [+16]
       20 GETUPVAL                         R3 2
       21 GETTABLEKS                       R3 R3 K5 ["EngineFeatureStudioAssistantPermissions"]
       23 FASTCALL2K                       ASSERT R3 K6 ; [+4]
       25 LOADK                            R4 K6 ["syncAssistantPermissions requires EngineFeatureStudioAssistantPermissions"]
       26 GETIMPORT                        R2 K8 [assert]
       28 CALL                             R2 2 0
       29 GETIMPORT                        R2 K11 [task.spawn]
       31 DUPCLOSURE                       R3 K12 [PROTO_19]
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          UPVAL U4
       35 CALL                             R2 1 0
       36 SETUPVAL                         R1 0
       37 RETURN                           R0 0

PROTO_53:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETUPVAL                         R1 1
        3 GETUPVAL                         R2 2
        4 JUMPIFEQ                         R1 R2 ; [+2]
        6 RETURN                           R0 0
        7 JUMPIFNOT                        R0 ; [+3]
        8 GETUPVAL                         R1 3
        9 CALL                             R1 0 0
       10 RETURN                           R0 0
       11 GETUPVAL                         R1 4
       12 JUMPIFNOT                        R1 ; [+5]
       13 GETUPVAL                         R1 4
       14 GETTABLEKS                       R1 R1 K0 ["publish"]
       16 LOADB                            R2 0
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_54:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["FFlagMCPClientCountAsASetting"]
        8 JUMPIFNOT                        R0 ; [+2]
        9 GETUPVAL                         R0 2
       10 CALL                             R0 0 0
       11 GETUPVAL                         R1 3
       12 GETTABLEKS                       R1 R1 K1 ["getFocusedDataModelEnum"]
       14 CALL                             R1 0 1
       15 GETIMPORT                        R2 K5 [Enum.StudioDataModelType.None]
       17 JUMPIFNOTEQ                      R1 R2 ; [+2]
       19 LOADB                            R0 0 +1
       20 LOADB                            R0 1
       21 GETUPVAL                         R1 3
       22 GETTABLEKS                       R1 R1 K6 ["subscribeFocusedDataModelTypeChanged"]
       24 NEWCLOSURE                       R2 P0
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          REF R0
       27 CAPTURE                          UPVAL U5
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          UPVAL U6
       30 CAPTURE                          UPVAL U7
       31 CAPTURE                          UPVAL U8
       32 CAPTURE                          UPVAL U9
       33 CAPTURE                          UPVAL U10
       34 CAPTURE                          UPVAL U11
       35 CAPTURE                          UPVAL U12
       36 CALL                             R1 1 1
       37 SETUPVAL                         R1 4
       38 GETUPVAL                         R1 1
       39 GETTABLEKS                       R1 R1 K7 ["EngineFeatureStudioAssistantPermissions"]
       41 JUMPIFNOT                        R1 ; [+11]
       42 GETUPVAL                         R1 14
       43 NEWCLOSURE                       R3 P1
       44 CAPTURE                          UPVAL U6
       45 CAPTURE                          UPVAL U3
       46 CAPTURE                          UPVAL U1
       47 CAPTURE                          UPVAL U7
       48 CAPTURE                          UPVAL U8
       49 NAMECALL                         R1 R1 K8 ["connect"]
       51 CALL                             R1 2 1
       52 SETUPVAL                         R1 13
       53 GETUPVAL                         R1 15
       54 GETIMPORT                        R2 K11 [task.spawn]
       56 NEWCLOSURE                       R3 P2
       57 CAPTURE                          UPVAL U16
       58 CAPTURE                          VAL R1
       59 CAPTURE                          UPVAL U15
       60 CAPTURE                          UPVAL U17
       61 CAPTURE                          UPVAL U18
       62 CALL                             R2 1 0
       63 CLOSEUPVALS                      R0
       64 RETURN                           R0 0

PROTO_55:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["destroy"]
        7 CALL                             R0 0 0
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K1 ["FFlagMCPClientCountAsASetting"]
       11 JUMPIFNOT                        R0 ; [+2]
       12 LOADB                            R0 0
       13 SETUPVAL                         R0 3
       14 GETUPVAL                         R0 2
       15 GETTABLEKS                       R0 R0 K1 ["FFlagMCPClientCountAsASetting"]
       17 JUMPIFNOT                        R0 ; [+8]
       18 GETUPVAL                         R0 4
       19 JUMPIFNOT                        R0 ; [+6]
       20 GETUPVAL                         R0 4
       21 NAMECALL                         R0 R0 K2 ["Disconnect"]
       23 CALL                             R0 1 0
       24 LOADNIL                          R0
       25 SETUPVAL                         R0 4
       26 LOADB                            R0 0
       27 SETUPVAL                         R0 5
       28 GETUPVAL                         R0 6
       29 ADDK                             R0 R0 K3 [1]
       30 SETUPVAL                         R0 6
       31 GETUPVAL                         R0 7
       32 JUMPIFNOT                        R0 ; [+9]
       33 GETIMPORT                        R1 K6 [task.cancel]
       35 GETUPVAL                         R2 7
       36 FASTPCALL                        pcall 2 ; [+2]
       37 GETIMPORT                        R0 K8 [pcall]
       39 CALL                             R0 2 0
       40 LOADNIL                          R0
       41 SETUPVAL                         R0 7
       42 GETUPVAL                         R0 8
       43 JUMPIFNOT                        R0 ; [+6]
       44 GETUPVAL                         R0 8
       45 NAMECALL                         R0 R0 K2 ["Disconnect"]
       47 CALL                             R0 1 0
       48 LOADNIL                          R0
       49 SETUPVAL                         R0 8
       50 GETUPVAL                         R0 9
       51 JUMPIFNOT                        R0 ; [+6]
       52 GETUPVAL                         R0 9
       53 NAMECALL                         R0 R0 K2 ["Disconnect"]
       55 CALL                             R0 1 0
       56 LOADNIL                          R0
       57 SETUPVAL                         R0 9
       58 GETUPVAL                         R0 10
       59 JUMPIFNOT                        R0 ; [+4]
       60 GETUPVAL                         R0 10
       61 CALL                             R0 0 0
       62 LOADNIL                          R0
       63 SETUPVAL                         R0 10
       64 GETUPVAL                         R0 2
       65 GETTABLEKS                       R0 R0 K9 ["EngineFeatureStudioAssistantPermissions"]
       67 JUMPIFNOT                        R0 ; [+8]
       68 GETUPVAL                         R0 11
       69 JUMPIFNOT                        R0 ; [+6]
       70 GETUPVAL                         R0 11
       71 NAMECALL                         R0 R0 K2 ["Disconnect"]
       73 CALL                             R0 1 0
       74 LOADNIL                          R0
       75 SETUPVAL                         R0 11
       76 GETUPVAL                         R0 12
       77 JUMPIFNOT                        R0 ; [+6]
       78 GETUPVAL                         R0 12
       79 GETTABLEKS                       R0 R0 K10 ["disconnect"]
       81 CALL                             R0 0 0
       82 LOADNIL                          R0
       83 SETUPVAL                         R0 12
       84 GETUPVAL                         R0 13
       85 CALL                             R0 0 0
       86 GETUPVAL                         R0 2
       87 GETTABLEKS                       R0 R0 K11 ["FFlagAssistantMCPProxyAuthRejectedWarn"]
       89 JUMPIFNOT                        R0 ; [+5]
       90 GETUPVAL                         R0 14
       91 LOADNIL                          R2
       92 NAMECALL                         R0 R0 K12 ["set"]
       94 CALL                             R0 2 0
       95 GETUPVAL                         R0 15
       96 LOADK                            R2 K13 ["disconnected"]
       97 NAMECALL                         R0 R0 K12 ["set"]
       99 CALL                             R0 2 0
      100 GETUPVAL                         R0 2
      101 GETTABLEKS                       R0 R0 K1 ["FFlagMCPClientCountAsASetting"]
      103 JUMPIFNOT                        R0 ; [+2]
      104 GETUPVAL                         R0 16
      105 CALL                             R0 0 0
      106 RETURN                           R0 0

PROTO_56:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 LOADK                            R2 K1 ["disconnected"]
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["new"]
        8 LOADB                            R3 0
        9 CALL                             R2 1 1
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K0 ["new"]
       13 LOADNIL                          R4
       14 CALL                             R3 1 1
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K0 ["new"]
       18 LOADN                            R5 0
       19 CALL                             R4 1 1
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K0 ["new"]
       23 NEWTABLE                         R6 0 0
       25 CALL                             R5 1 1
       26 GETUPVAL                         R6 0
       27 GETTABLEKS                       R6 R6 K0 ["new"]
       29 LOADNIL                          R7
       30 CALL                             R6 1 1
       31 LOADN                            R7 0
       32 GETUPVAL                         R8 0
       33 GETTABLEKS                       R8 R8 K0 ["new"]
       35 LOADNIL                          R9
       36 CALL                             R8 1 1
       37 LOADNIL                          R9
       38 LOADNIL                          R10
       39 GETUPVAL                         R11 1
       40 GETTABLEKS                       R11 R11 K0 ["new"]
       42 CALL                             R11 0 1
       43 DUPCLOSURE                       R12 K2 [PROTO_2]
       44 CAPTURE                          UPVAL U2
       45 NEWCLOSURE                       R13 P1
       46 CAPTURE                          UPVAL U2
       47 CAPTURE                          VAL R11
       48 CAPTURE                          UPVAL U3
       49 CAPTURE                          REF R10
       50 LOADNIL                          R14
       51 LOADNIL                          R15
       52 LOADNIL                          R16
       53 LOADNIL                          R17
       54 LOADNIL                          R18
       55 LOADNIL                          R19
       56 LOADNIL                          R20
       57 LOADB                            R21 0
       58 LOADNIL                          R22
       59 LOADB                            R23 0
       60 LOADB                            R24 0
       61 LOADB                            R25 0
       62 LOADB                            R26 0
       63 LOADN                            R27 0
       64 LOADN                            R28 0
       65 LOADB                            R29 0
       66 LOADNIL                          R30
       67 LOADNIL                          R31
       68 GETUPVAL                         R32 2
       69 GETTABLEKS                       R32 R32 K3 ["FFlagMCPClientCountAsASetting"]
       71 JUMPIFNOT                        R32 ; [+14]
       72 FASTCALL2K                       ASSERT R0 K4 ; [+5]
       74 MOVE                             R33 R0
       75 LOADK                            R34 K4 ["Plugin is required when FFlagMCPClientCountAsASetting is enabled"]
       76 GETIMPORT                        R32 K6 [assert]
       78 CALL                             R32 2 0
       79 GETUPVAL                         R32 4
       80 GETTABLEKS                       R32 R32 K0 ["new"]
       82 MOVE                             R33 R0
       83 GETUPVAL                         R34 5
       84 CALL                             R32 2 1
       85 MOVE                             R31 R32
       86 LOADNIL                          R32
       87 NEWCLOSURE                       R33 P2
       88 CAPTURE                          REF R31
       89 CAPTURE                          REF R29
       90 CAPTURE                          VAL R6
       91 CAPTURE                          REF R14
       92 CAPTURE                          REF R9
       93 CAPTURE                          VAL R5
       94 JUMPIFNOT                        R31 ; [+5]
       95 MOVE                             R36 R33
       96 NAMECALL                         R34 R6 K7 ["connect"]
       98 CALL                             R34 2 1
       99 JUMP                             ; [+1]
      100 LOADNIL                          R34
      101 DUPCLOSURE                       R35 K8 [PROTO_7]
      102 CAPTURE                          UPVAL U6
      103 DUPCLOSURE                       R36 K9 [PROTO_8]
      104 CAPTURE                          UPVAL U6
      105 NEWCLOSURE                       R37 P5
      106 CAPTURE                          REF R9
      107 NEWCLOSURE                       R38 P6
      108 CAPTURE                          REF R19
      109 NEWCLOSURE                       R39 P7
      110 CAPTURE                          REF R19
      111 CAPTURE                          UPVAL U7
      112 CAPTURE                          UPVAL U2
      113 NEWCLOSURE                       R40 P8
      114 CAPTURE                          REF R19
      115 CAPTURE                          REF R18
      116 NEWCLOSURE                       R41 P9
      117 CAPTURE                          REF R19
      118 CAPTURE                          REF R18
      119 CAPTURE                          REF R17
      120 NEWCLOSURE                       R42 P10
      121 CAPTURE                          UPVAL U7
      122 CAPTURE                          REF R19
      123 CAPTURE                          REF R18
      124 CAPTURE                          REF R17
      125 CAPTURE                          UPVAL U6
      126 CAPTURE                          VAL R8
      127 CAPTURE                          REF R9
      128 CAPTURE                          UPVAL U2
      129 DUPCLOSURE                       R43 K10 [PROTO_20]
      130 CAPTURE                          UPVAL U2
      131 CAPTURE                          UPVAL U3
      132 CAPTURE                          UPVAL U8
      133 NEWCLOSURE                       R44 P12
      134 CAPTURE                          REF R15
      135 CAPTURE                          VAL R4
      136 CAPTURE                          REF R16
      137 CAPTURE                          VAL R5
      138 CAPTURE                          UPVAL U2
      139 CAPTURE                          VAL R33
      140 NEWCLOSURE                       R45 P13
      141 CAPTURE                          UPVAL U2
      142 CAPTURE                          REF R30
      143 CAPTURE                          REF R15
      144 CAPTURE                          REF R16
      145 CAPTURE                          VAL R4
      146 CAPTURE                          VAL R5
      147 NEWCLOSURE                       R46 P14
      148 CAPTURE                          REF R7
      149 CAPTURE                          VAL R6
      150 CAPTURE                          UPVAL U2
      151 CAPTURE                          UPVAL U9
      152 CAPTURE                          UPVAL U3
      153 CAPTURE                          VAL R11
      154 CAPTURE                          REF R10
      155 NEWCLOSURE                       R47 P15
      156 CAPTURE                          UPVAL U2
      157 CAPTURE                          REF R30
      158 CAPTURE                          UPVAL U10
      159 CAPTURE                          VAL R13
      160 CAPTURE                          REF R9
      161 CAPTURE                          REF R31
      162 CAPTURE                          VAL R33
      163 CAPTURE                          REF R7
      164 CAPTURE                          VAL R46
      165 CAPTURE                          VAL R6
      166 CAPTURE                          VAL R11
      167 CAPTURE                          UPVAL U11
      168 CAPTURE                          VAL R35
      169 CAPTURE                          VAL R8
      170 DUPCLOSURE                       R48 K11 [PROTO_33]
      171 CAPTURE                          UPVAL U3
      172 CAPTURE                          UPVAL U2
      173 NEWCLOSURE                       R49 P17
      174 CAPTURE                          REF R25
      175 CAPTURE                          UPVAL U3
      176 CAPTURE                          UPVAL U12
      177 CAPTURE                          VAL R3
      178 NEWCLOSURE                       R50 P18
      179 CAPTURE                          REF R14
      180 CAPTURE                          REF R26
      181 CAPTURE                          REF R25
      182 CAPTURE                          UPVAL U3
      183 CAPTURE                          UPVAL U12
      184 CAPTURE                          VAL R3
      185 CAPTURE                          REF R27
      186 CAPTURE                          UPVAL U2
      187 CAPTURE                          REF R29
      188 CAPTURE                          VAL R33
      189 CAPTURE                          REF R32
      190 CAPTURE                          VAL R2
      191 CAPTURE                          VAL R1
      192 CAPTURE                          VAL R47
      193 CAPTURE                          REF R24
      194 CAPTURE                          REF R28
      195 CAPTURE                          VAL R44
      196 CAPTURE                          VAL R42
      197 CAPTURE                          VAL R48
      198 CAPTURE                          VAL R50
      199 NEWCLOSURE                       R51 P19
      200 CAPTURE                          UPVAL U2
      201 CAPTURE                          REF R29
      202 CAPTURE                          REF R32
      203 CAPTURE                          REF R26
      204 CAPTURE                          REF R27
      205 CAPTURE                          REF R28
      206 CAPTURE                          REF R19
      207 CAPTURE                          REF R18
      208 CAPTURE                          REF R17
      209 CAPTURE                          REF R14
      210 CAPTURE                          VAL R45
      211 CAPTURE                          VAL R6
      212 CAPTURE                          VAL R1
      213 CAPTURE                          VAL R33
      214 CAPTURE                          VAL R2
      215 CAPTURE                          VAL R48
      216 GETUPVAL                         R52 2
      217 GETTABLEKS                       R52 R52 K12 ["FFlagAssistantMcpEnabledSetting"]
      219 JUMPIFNOT                        R52 ; [+20]
      220 FASTCALL2K                       ASSERT R0 K13 ; [+5]
      222 MOVE                             R53 R0
      223 LOADK                            R54 K13 ["Plugin is required when FFlagAssistantMcpEnabledSetting is enabled"]
      224 GETIMPORT                        R52 K6 [assert]
      226 CALL                             R52 2 0
      227 GETUPVAL                         R52 13
      228 GETTABLEKS                       R52 R52 K0 ["new"]
      230 MOVE                             R53 R0
      231 GETUPVAL                         R54 5
      232 NEWCLOSURE                       R55 P20
      233 CAPTURE                          VAL R50
      234 CAPTURE                          UPVAL U2
      235 CAPTURE                          UPVAL U8
      236 CAPTURE                          UPVAL U3
      237 CAPTURE                          VAL R51
      238 CALL                             R52 3 1
      239 MOVE                             R32 R52
      240 LOADN                            R52 0
      241 NEWCLOSURE                       R53 P21
      242 CAPTURE                          UPVAL U3
      243 CAPTURE                          REF R14
      244 CAPTURE                          REF R26
      245 CAPTURE                          REF R27
      246 CAPTURE                          REF R19
      247 CAPTURE                          REF R18
      248 CAPTURE                          REF R17
      249 CAPTURE                          VAL R45
      250 CAPTURE                          UPVAL U2
      251 CAPTURE                          VAL R6
      252 CAPTURE                          VAL R1
      253 CAPTURE                          VAL R50
      254 DUPCLOSURE                       R54 K14 [PROTO_49]
      255 CAPTURE                          UPVAL U3
      256 CAPTURE                          UPVAL U2
      257 NEWCLOSURE                       R55 P23
      258 CAPTURE                          REF R23
      259 CAPTURE                          UPVAL U2
      260 CAPTURE                          VAL R33
      261 CAPTURE                          UPVAL U6
      262 CAPTURE                          REF R20
      263 CAPTURE                          VAL R42
      264 CAPTURE                          REF R21
      265 CAPTURE                          UPVAL U3
      266 CAPTURE                          UPVAL U8
      267 CAPTURE                          REF R52
      268 CAPTURE                          UPVAL U11
      269 CAPTURE                          REF R24
      270 CAPTURE                          VAL R53
      271 CAPTURE                          REF R22
      272 CAPTURE                          VAL R5
      273 CAPTURE                          REF R27
      274 CAPTURE                          VAL R54
      275 CAPTURE                          VAL R50
      276 CAPTURE                          REF R32
      277 NEWCLOSURE                       R56 P24
      278 CAPTURE                          REF R24
      279 CAPTURE                          REF R32
      280 CAPTURE                          UPVAL U2
      281 CAPTURE                          REF R29
      282 CAPTURE                          REF R34
      283 CAPTURE                          REF R26
      284 CAPTURE                          REF R27
      285 CAPTURE                          REF R19
      286 CAPTURE                          REF R18
      287 CAPTURE                          REF R17
      288 CAPTURE                          REF R20
      289 CAPTURE                          REF R22
      290 CAPTURE                          REF R14
      291 CAPTURE                          VAL R45
      292 CAPTURE                          VAL R6
      293 CAPTURE                          VAL R1
      294 CAPTURE                          VAL R33
      295 DUPTABLE                         R57 K27 [{"init", "destroy", "start", "stop", "readIsEnabledAsync", "ensureSetupInstructionsLoaded", "stateObservable", "isBusyObservable", "setupInstructionsObservable", "connectionCountObservable", "activeConnectionsObservable", "authRejectedObservable"}]
      296 SETTABLEKS                       R55 R57 K15 ["init"]
      298 SETTABLEKS                       R56 R57 K16 ["destroy"]
      300 SETTABLEKS                       R50 R57 K17 ["start"]
      302 SETTABLEKS                       R51 R57 K18 ["stop"]
      304 SETTABLEKS                       R54 R57 K19 ["readIsEnabledAsync"]
      306 SETTABLEKS                       R49 R57 K20 ["ensureSetupInstructionsLoaded"]
      308 SETTABLEKS                       R1 R57 K21 ["stateObservable"]
      310 SETTABLEKS                       R2 R57 K22 ["isBusyObservable"]
      312 SETTABLEKS                       R3 R57 K23 ["setupInstructionsObservable"]
      314 SETTABLEKS                       R4 R57 K24 ["connectionCountObservable"]
      316 SETTABLEKS                       R5 R57 K25 ["activeConnectionsObservable"]
      318 SETTABLEKS                       R6 R57 K26 ["authRejectedObservable"]
      320 CLOSEUPVALS                      R7
      321 RETURN                           R57 1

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
       18 GETTABLEKS                       R3 R3 K8 ["ModelContextProtocol"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Signal"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Flags"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K10 ["Src"]
       39 GETTABLEKS                       R6 R6 K12 ["Resources"]
       41 GETTABLEKS                       R6 R6 K13 ["Localization"]
       43 GETTABLEKS                       R6 R6 K13 ["Localization"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K10 ["Src"]
       50 GETTABLEKS                       R7 R7 K14 ["Host"]
       52 GETTABLEKS                       R7 R7 K15 ["MCPProxyTokenReader"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K10 ["Src"]
       59 GETTABLEKS                       R8 R8 K14 ["Host"]
       61 GETTABLEKS                       R8 R8 K16 ["McpEnabledSetting"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K10 ["Src"]
       68 GETTABLEKS                       R9 R9 K14 ["Host"]
       70 GETTABLEKS                       R9 R9 K17 ["McpStatusSetting"]
       72 CALL                             R8 1 1
       73 GETIMPORT                        R9 K5 [require]
       75 GETTABLEKS                       R10 R0 K10 ["Src"]
       77 GETTABLEKS                       R10 R10 K18 ["Util"]
       79 GETTABLEKS                       R10 R10 K19 ["StudioIdentification"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K10 ["Src"]
       86 GETTABLEKS                       R11 R11 K18 ["Util"]
       88 GETTABLEKS                       R11 R11 K20 ["StudioState"]
       90 CALL                             R10 1 1
       91 GETIMPORT                        R11 K5 [require]
       93 GETTABLEKS                       R12 R0 K10 ["Src"]
       95 GETTABLEKS                       R12 R12 K14 ["Host"]
       97 GETTABLEKS                       R12 R12 K21 ["startMcpHost"]
       99 CALL                             R11 1 1
      100 GETTABLEKS                       R12 R1 K22 ["Guest"]
      102 GETTABLEKS                       R12 R12 K23 ["Environment"]
      104 GETTABLEKS                       R13 R2 K18 ["Util"]
      106 GETTABLEKS                       R13 R13 K24 ["Observable"]
      108 GETTABLEKS                       R14 R2 K25 ["WebSocketTransport"]
      110 GETTABLEKS                       R14 R14 K25 ["WebSocketTransport"]
      112 DUPTABLE                         R15 K32 [{["Disconnected"] = "disconnected", ["Connecting"] = "connecting", ["Connected"] = "connected"}]
      113 DUPTABLE                         R16 K37 [{["restartRequired"] = "The MCP server rejected this Studio session because it is using older settings. Restart Studio to reconnect.", ["authFailed"] = "Studio couldn't authenticate with the MCP server. Restart your AI clients, then try again."}]
      114 DUPCLOSURE                       R17 K38 [PROTO_0]
      115 DUPCLOSURE                       R18 K39 [PROTO_1]
      116 DUPCLOSURE                       R19 K40 [PROTO_56]
      117 CAPTURE                          VAL R13
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R4
      120 CAPTURE                          VAL R12
      121 CAPTURE                          VAL R8
      122 CAPTURE                          VAL R5
      123 CAPTURE                          VAL R10
      124 CAPTURE                          VAL R9
      125 CAPTURE                          VAL R1
      126 CAPTURE                          VAL R16
      127 CAPTURE                          VAL R14
      128 CAPTURE                          VAL R11
      129 CAPTURE                          VAL R18
      130 CAPTURE                          VAL R7
      131 DUPTABLE                         R20 K42 [{"new"}]
      132 SETTABLEKS                       R19 R20 K41 ["new"]
      134 RETURN                           R20 1
