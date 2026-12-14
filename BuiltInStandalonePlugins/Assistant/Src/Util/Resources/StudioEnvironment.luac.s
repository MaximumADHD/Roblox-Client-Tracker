PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+3]
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 0
        6 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["AssetUploadOps"]
        3 GETTABLEKS                       R1 R1 K1 ["publishAsync"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R4 2
        7 JUMPIF                           R4 ; [+3]
        8 GETUPVAL                         R4 3
        9 CALL                             R4 0 1
       10 SETUPVAL                         R4 2
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K2 ["Upload"]
       14 CALL                             R2 1 1
       15 MOVE                             R3 R0
       16 DUPTABLE                         R4 K5 [{"throwError", "debugLog"}]
       17 GETUPVAL                         R5 4
       18 GETTABLEKS                       R5 R5 K3 ["throwError"]
       20 SETTABLEKS                       R5 R4 K3 ["throwError"]
       22 GETUPVAL                         R5 5
       23 GETTABLEKS                       R5 R5 K6 ["FFlagDebugLogAssistantUI"]
       25 SETTABLEKS                       R5 R4 K4 ["debugLog"]
       27 CALL                             R1 3 -1
       28 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R1
        2 JUMPIFNOT                        R3 ; [+39]
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 RETURN                           R0 1
        6 GETTABLEKS                       R3 R1 K0 ["toRequest"]
        8 MOVE                             R4 R2
        9 CALL                             R3 1 1
       10 JUMPIFEQKNIL                     R3 ; [+30]
       12 FASTCALL1                        TYPE R3 ; [+3]
       13 MOVE                             R5 R3
       14 GETIMPORT                        R4 K2 [type]
       16 CALL                             R4 1 1
       17 JUMPIFNOTEQKS                    R4 K3 ["table"] ; [+16]
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K4 ["Json"]
       22 GETTABLEKS                       R4 R4 K5 ["encode"]
       24 MOVE                             R5 R3
       25 CALL                             R4 1 1
       26 SETTABLEKS                       R4 R0 K6 ["body"]
       28 GETTABLEKS                       R4 R0 K7 ["headers"]
       30 LOADK                            R5 K8 ["application/json"]
       31 SETTABLEKS                       R5 R4 K9 ["Content-Type"]
       33 RETURN                           R0 1
       34 FASTCALL1                        TOSTRING R3 ; [+3]
       35 MOVE                             R5 R3
       36 GETIMPORT                        R4 K11 [tostring]
       38 CALL                             R4 1 1
       39 SETTABLEKS                       R4 R0 K6 ["body"]
       41 RETURN                           R0 1
       42 GETUPVAL                         R3 2
       43 MOVE                             R4 R0
       44 MOVE                             R5 R1
       45 MOVE                             R6 R2
       46 CALL                             R3 3 -1
       47 RETURN                           R3 -1

PROTO_3:
        0 GETIMPORT                        R0 K1 [require]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["_Index"]
        5 GETTABLEKS                       R1 R1 K3 ["OpenApiMcpAssistantApi"]
        7 GETTABLEKS                       R1 R1 K3 ["OpenApiMcpAssistantApi"]
        9 GETTABLEKS                       R1 R1 K4 ["Models"]
       11 GETTABLEKS                       R1 R1 K5 ["CreateConversationRequest"]
       13 CALL                             R0 1 1
       14 GETIMPORT                        R1 K1 [require]
       16 GETUPVAL                         R2 0
       17 GETTABLEKS                       R2 R2 K2 ["_Index"]
       19 GETTABLEKS                       R2 R2 K3 ["OpenApiMcpAssistantApi"]
       21 GETTABLEKS                       R2 R2 K3 ["OpenApiMcpAssistantApi"]
       23 GETTABLEKS                       R2 R2 K4 ["Models"]
       25 GETTABLEKS                       R2 R2 K6 ["SystemPromptRequest"]
       27 CALL                             R1 1 1
       28 NEWTABLE                         R2 2 0
       30 LOADB                            R3 1
       31 SETTABLE                         R3 R2 R0
       32 LOADB                            R3 1
       33 SETTABLE                         R3 R2 R1
       34 GETUPVAL                         R3 1
       35 GETTABLEKS                       R3 R3 K7 ["setBody"]
       37 GETUPVAL                         R4 1
       38 NEWCLOSURE                       R5 P0
       39 CAPTURE                          VAL R2
       40 CAPTURE                          UPVAL U2
       41 CAPTURE                          VAL R3
       42 SETTABLEKS                       R5 R4 K7 ["setBody"]
       44 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AssistantApplication"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["ConvertImageDataToTempIdAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["ReleaseTempIdAsync"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["GetImageDataBase64Async"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["ListPluginGuisAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_9:
        0 LOADB                            R0 1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["BufferStatus"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["NotStarted"]
        7 JUMPIFEQ                         R1 R2 ; [+11]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K0 ["BufferStatus"]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K2 ["Pending"]
       15 JUMPIFEQ                         R1 R2 ; [+2]
       17 LOADB                            R0 0 +1
       18 LOADB                            R0 1
       19 RETURN                           R0 1

PROTO_10:
        0 LOADB                            R0 1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["BufferStatus"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["NotStarted"]
        7 JUMPIFEQ                         R1 R2 ; [+11]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K0 ["BufferStatus"]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K2 ["Pending"]
       15 JUMPIFEQ                         R1 R2 ; [+2]
       17 LOADB                            R0 0 +1
       18 LOADB                            R0 1
       19 JUMPIF                           R0 ; [+6]
       20 GETUPVAL                         R0 2
       21 NAMECALL                         R0 R0 K3 ["Disconnect"]
       23 CALL                             R0 1 0
       24 GETUPVAL                         R0 3
       25 CALL                             R0 0 0
       26 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_12:
        0 LOADNIL                          R3
        1 GETUPVAL                         R4 0
        2 LOADK                            R6 K0 ["BufferStatus"]
        3 NAMECALL                         R4 R4 K1 ["GetPropertyChangedSignal"]
        5 CALL                             R4 2 1
        6 NEWCLOSURE                       R6 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          REF R3
       10 CAPTURE                          VAL R0
       11 NAMECALL                         R4 R4 K2 ["Connect"]
       13 CALL                             R4 2 1
       14 MOVE                             R3 R4
       15 MOVE                             R4 R2
       16 NEWCLOSURE                       R5 P1
       17 CAPTURE                          REF R3
       18 CALL                             R4 1 0
       19 LOADB                            R4 1
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K0 ["BufferStatus"]
       23 GETUPVAL                         R6 1
       24 GETTABLEKS                       R6 R6 K3 ["NotStarted"]
       26 JUMPIFEQ                         R5 R6 ; [+11]
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K0 ["BufferStatus"]
       31 GETUPVAL                         R6 1
       32 GETTABLEKS                       R6 R6 K4 ["Pending"]
       34 JUMPIFEQ                         R5 R6 ; [+2]
       36 LOADB                            R4 0 +1
       37 LOADB                            R4 1
       38 JUMPIF                           R4 ; [+5]
       39 NAMECALL                         R4 R3 K5 ["Disconnect"]
       41 CALL                             R4 1 0
       42 MOVE                             R4 R0
       43 CALL                             R4 0 0
       44 CLOSEUPVALS                      R3
       45 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["IsEdit"]
        3 CALL                             R1 1 1
        4 JUMPIF                           R1 ; [+5]
        5 GETIMPORT                        R1 K2 [error]
        7 LOADK                            R2 K3 ["capturePluginGuiByIdAsync must run on the Edit DataModel"]
        8 LOADN                            R3 0
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 1
       11 MOVE                             R3 R0
       12 NAMECALL                         R1 R1 K4 ["CapturePluginGuiByPluginGuiIdAsync"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K7 [Enum.StudioCaptureBufferStatus]
       17 NEWCLOSURE                       R3 P0
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R2
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K8 ["new"]
       23 NEWCLOSURE                       R5 P1
       24 CAPTURE                          VAL R1
       25 CAPTURE                          VAL R2
       26 CALL                             R4 1 1
       27 LOADN                            R6 15
       28 LOADK                            R7 K9 ["timed out after %*s waiting for the capture buffer"]
       29 LOADN                            R9 15
       30 NAMECALL                         R7 R7 K10 ["format"]
       32 CALL                             R7 2 1
       33 NAMECALL                         R4 R4 K11 ["timeout"]
       35 CALL                             R4 3 1
       36 NAMECALL                         R5 R4 K12 ["await"]
       38 CALL                             R5 1 2
       39 JUMPIF                           R5 ; [+17]
       40 GETIMPORT                        R7 K2 [error]
       42 LOADK                            R8 K13 ["%* (BufferStatus=%*)"]
       43 FASTCALL1                        TOSTRING R6 ; [+3]
       44 MOVE                             R11 R6
       45 GETIMPORT                        R10 K15 [tostring]
       47 CALL                             R10 1 1
       48 GETTABLEKS                       R11 R1 K16 ["BufferStatus"]
       50 GETTABLEKS                       R11 R11 K17 ["Name"]
       52 NAMECALL                         R8 R8 K10 ["format"]
       54 CALL                             R8 3 1
       55 LOADN                            R9 0
       56 CALL                             R7 2 0
       57 GETTABLEKS                       R7 R1 K16 ["BufferStatus"]
       59 GETTABLEKS                       R8 R2 K18 ["Error"]
       61 JUMPIFNOTEQ                      R7 R8 ; [+20]
       63 NAMECALL                         R7 R1 K19 ["GetErrors"]
       65 CALL                             R7 1 1
       66 LENGTH                           R9 R7
       67 LOADN                            R10 0
       68 JUMPIFNOTLT                      R10 R9 ; [+7]
       70 GETIMPORT                        R8 K22 [table.concat]
       72 MOVE                             R9 R7
       73 LOADK                            R10 K23 ["; "]
       74 CALL                             R8 2 1
       75 JUMP                             ; [+1]
       76 LOADK                            R8 K24 ["capture reported no error detail"]
       77 GETIMPORT                        R9 K2 [error]
       79 MOVE                             R10 R8
       80 LOADN                            R11 0
       81 CALL                             R9 2 0
       82 GETUPVAL                         R7 3
       83 GETIMPORT                        R9 K26 [buffer.tostring]
       85 NAMECALL                         R10 R1 K27 ["GetBuffer"]
       87 CALL                             R10 1 -1
       88 CALL                             R9 -1 -1
       89 NAMECALL                         R7 R7 K28 ["Base64EncodeAsync"]
       91 CALL                             R7 -1 -1
       92 RETURN                           R7 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["Panels"]
        2 NAMECALL                         R1 R1 K1 ["GetPluginComponent"]
        4 CALL                             R1 2 1
        5 MOVE                             R4 R0
        6 NAMECALL                         R2 R1 K2 ["FocusAsync"]
        8 CALL                             R2 2 0
        9 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["LoadImageAsync"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetSettingsAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["SetSettingsAsync"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetUserSettingsAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_19:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["SetUserSettingsAsync"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 1
        1 GETUPVAL                         R2 2
        2 NAMECALL                         R0 R0 K0 ["GetSetting"]
        4 CALL                             R0 2 1
        5 SETUPVAL                         R0 0
        6 RETURN                           R0 0

PROTO_21:
        0 LOADNIL                          R1
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          REF R1
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R0
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R2 K1 [pcall]
        8 CALL                             R2 1 0
        9 CLOSEUPVALS                      R1
       10 RETURN                           R1 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["SetSetting"]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_23:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R2 K1 [pcall]
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetSecureSettingsAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_25:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["SetSecureSettingsAsync"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["Base64EncodeAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_27:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GeneratePKCEAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_28:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["StartMCPAuthAsync"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["JsonEncodeAsync"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_30:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["JsonDecodeAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_31:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["SetUpMCPServerAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_32:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIFNOT                        R0 ; [+2]
        7 MOVE                             R2 R1
        8 RETURN                           R2 1
        9 DUPTABLE                         R2 K4 [{["error"] = "MCP Server not supported"}]
       10 RETURN                           R2 1

PROTO_33:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AssistantPermissionsBridge"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_34:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_35:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 LOADK                            R9 K0 ["ids=%*"]
        7 MOVE                             R11 R6
        8 NAMECALL                         R9 R9 K1 ["format"]
       10 CALL                             R9 2 1
       11 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       13 MOVE                             R8 R1
       14 GETIMPORT                        R7 K4 [table.insert]
       16 CALL                             R7 2 0
       17 FORGLOOP                         R2 2 ; [-12]
       19 LOADK                            R2 K5 ["%*v1/universes/multiget?%*"]
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K6 ["DEVELOP_URL"]
       23 GETIMPORT                        R5 K8 [table.concat]
       25 MOVE                             R6 R1
       26 LOADK                            R7 K9 ["&"]
       27 CALL                             R5 2 1
       28 NAMECALL                         R2 R2 K1 ["format"]
       30 CALL                             R2 3 1
       31 GETUPVAL                         R3 1
       32 GETUPVAL                         R5 2
       33 MOVE                             R7 R2
       34 NAMECALL                         R5 R5 K10 ["GetAsyncFullUrl"]
       36 CALL                             R5 2 -1
       37 NAMECALL                         R3 R3 K11 ["JSONDecode"]
       39 CALL                             R3 -1 1
       40 NEWTABLE                         R4 0 0
       42 GETTABLEKS                       R5 R3 K12 ["data"]
       44 JUMPIF                           R5 ; [+2]
       45 NEWTABLE                         R5 0 0
       47 LOADNIL                          R6
       48 LOADNIL                          R7
       49 FORGPREP                         R5
       50 GETTABLEKS                       R11 R9 K13 ["id"]
       52 FASTCALL1                        TYPEOF R11 ; [+2]
       53 GETIMPORT                        R10 K15 [typeof]
       55 CALL                             R10 1 1
       56 JUMPIFNOTEQKS                    R10 K16 ["number"] ; [+14]
       58 GETTABLEKS                       R11 R9 K17 ["name"]
       60 FASTCALL1                        TYPEOF R11 ; [+2]
       61 GETIMPORT                        R10 K15 [typeof]
       63 CALL                             R10 1 1
       64 JUMPIFNOTEQKS                    R10 K18 ["string"] ; [+6]
       66 GETTABLEKS                       R10 R9 K13 ["id"]
       68 GETTABLEKS                       R11 R9 K17 ["name"]
       70 SETTABLE                         R11 R4 R10
       71 FORGLOOP                         R5 2 ; [-22]
       73 RETURN                           R4 1

PROTO_36:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetMCPProxyTokenAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_37:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetMCPProxyTokensAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_38:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["ReportMcpToolCallAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_39:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetMCPCaptureHookCommandAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["QuickConnectFileExistsAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_41:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 AND                              R3 R1 R2
        8 RETURN                           R3 1

PROTO_42:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["QuickConnectReadFileAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_43:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+2]
        8 MOVE                             R3 R2
        9 RETURN                           R3 1
       10 LOADNIL                          R3
       11 RETURN                           R3 1

PROTO_44:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["QuickConnectModifyFileAsync"]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_45:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R2 K1 [pcall]
        7 CALL                             R2 1 2
        8 JUMPIF                           R2 ; [+10]
        9 GETIMPORT                        R4 K3 [warn]
       11 LOADK                            R6 K4 ["QuickConnect modifyFileAsync failed: "]
       12 FASTCALL1                        TOSTRING R3 ; [+3]
       13 MOVE                             R8 R3
       14 GETIMPORT                        R7 K6 [tostring]
       16 CALL                             R7 1 1
       17 CONCAT                           R5 R6 R7
       18 CALL                             R4 1 0
       19 RETURN                           R2 1

PROTO_46:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 MOVE                             R6 R1
        3 MOVE                             R7 R2
        4 NAMECALL                         R3 R3 K0 ["OpenFileDialogAsync"]
        6 CALL                             R3 4 -1
        7 RETURN                           R3 -1

PROTO_47:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["OpenDirectoryDialogAsync"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_48:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["ImportFileBinaryAsync"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_49:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["Info"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["PrintToStudioLogAsync"]
        5 CALL                             R1 3 -1
        6 RETURN                           R1 -1

PROTO_50:
        0 LOADK                            R1 K0 ["%*v1/asset/?id=%*&permissionContext=ignoreUniverse"]
        1 GETUPVAL                         R3 0
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["format"]
        5 CALL                             R1 3 1
        6 RETURN                           R1 1

PROTO_51:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getUserSettingsAsync"]
        3 LOADK                            R1 K1 ["AssistantUserSkillAssets"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_52:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["http"]
        3 GETTABLEKS                       R1 R1 K1 ["requestAsync"]
        5 DUPTABLE                         R2 K5 [{["Url"], ["Method"] = "GET"}]
        6 LOADK                            R3 K6 ["%*v1/asset/?id=%*&permissionContext=ignoreUniverse"]
        7 GETUPVAL                         R5 1
        8 MOVE                             R6 R0
        9 NAMECALL                         R3 R3 K7 ["format"]
       11 CALL                             R3 3 1
       12 SETTABLEKS                       R3 R2 K2 ["Url"]
       14 CALL                             R1 1 1
       15 GETTABLEKS                       R3 R1 K8 ["Success"]
       17 LOADK                            R4 K9 ["Failed to fetch skill asset %*: HTTP %*"]
       18 MOVE                             R6 R0
       19 GETTABLEKS                       R7 R1 K10 ["StatusCode"]
       21 NAMECALL                         R4 R4 K7 ["format"]
       23 CALL                             R4 3 1
       24 FASTCALL2                        ASSERT R3 R4 ; [+3]
       26 GETIMPORT                        R2 K12 [assert]
       28 CALL                             R2 2 0
       29 GETTABLEKS                       R2 R1 K13 ["Body"]
       31 RETURN                           R2 1

PROTO_53:
        0 GETUPVAL                         R3 0
        1 NAMECALL                         R3 R3 K0 ["GetUserId"]
        3 CALL                             R3 1 1
        4 DUPTABLE                         R4 K13 [{["AssetType"], ["AssetName"], ["AssetId"] = 0, ["CreatorId"], ["CreatorType"], ["ContentType"] = "application/octet-stream", ["Description"], ["Token"] = "", ["AdditionalParameters"]}]
        5 GETIMPORT                        R5 K16 [Enum.AssetType.TextDocument]
        7 SETTABLEKS                       R5 R4 K1 ["AssetType"]
        9 SETTABLEKS                       R1 R4 K2 ["AssetName"]
       11 SETTABLEKS                       R3 R4 K5 ["CreatorId"]
       13 GETIMPORT                        R5 K19 [Enum.AssetCreatorType.User]
       15 SETTABLEKS                       R5 R4 K6 ["CreatorType"]
       17 SETTABLEKS                       R2 R4 K9 ["Description"]
       19 NEWTABLE                         R5 0 0
       21 SETTABLEKS                       R5 R4 K12 ["AdditionalParameters"]
       23 GETUPVAL                         R5 1
       24 MOVE                             R7 R0
       25 MOVE                             R8 R4
       26 NAMECALL                         R5 R5 K20 ["CreateAssetOrAssetVersionAndPollAssetWithTelemetryAsyncWithAddParamErrorJson"]
       28 CALL                             R5 3 1
       29 FASTCALL1                        TYPE R5 ; [+3]
       30 MOVE                             R8 R5
       31 GETIMPORT                        R7 K22 [type]
       33 CALL                             R7 1 1
       34 JUMPIFNOTEQKS                    R7 K23 ["table"] ; [+4]
       36 GETTABLEKS                       R6 R5 K3 ["AssetId"]
       38 JUMP                             ; [+1]
       39 MOVE                             R6 R5
       40 DUPTABLE                         R7 K25 [{"assetId"}]
       41 SETTABLEKS                       R6 R7 K24 ["assetId"]
       43 RETURN                           R7 1

PROTO_54:
        0 GETUPVAL                         R4 0
        1 NAMECALL                         R4 R4 K0 ["GetUserId"]
        3 CALL                             R4 1 1
        4 DUPTABLE                         R5 K12 [{["AssetType"], ["AssetName"], ["AssetId"], ["CreatorId"], ["CreatorType"], ["ContentType"] = "application/octet-stream", ["Description"], ["Token"] = "", ["AdditionalParameters"]}]
        5 GETIMPORT                        R6 K15 [Enum.AssetType.TextDocument]
        7 SETTABLEKS                       R6 R5 K1 ["AssetType"]
        9 SETTABLEKS                       R2 R5 K2 ["AssetName"]
       11 SETTABLEKS                       R0 R5 K3 ["AssetId"]
       13 SETTABLEKS                       R4 R5 K4 ["CreatorId"]
       15 GETIMPORT                        R6 K18 [Enum.AssetCreatorType.User]
       17 SETTABLEKS                       R6 R5 K5 ["CreatorType"]
       19 SETTABLEKS                       R3 R5 K8 ["Description"]
       21 NEWTABLE                         R6 0 0
       23 SETTABLEKS                       R6 R5 K11 ["AdditionalParameters"]
       25 GETUPVAL                         R6 1
       26 MOVE                             R8 R1
       27 MOVE                             R9 R5
       28 NAMECALL                         R6 R6 K19 ["CreateAssetOrAssetVersionAndPollAssetWithTelemetryAsyncWithAddParamErrorJson"]
       30 CALL                             R6 3 0
       31 RETURN                           R0 0

PROTO_55:
        0 RETURN                           R0 0

PROTO_56:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["McpAssistantStorage"]
        3 GETTABLEKS                       R0 R0 K1 ["getSkillAssetsAsync"]
        5 DUPTABLE                         R1 K5 [{["cursor"], ["limit"] = 100}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["cursor"]
        9 CALL                             R0 1 -1
       10 RETURN                           R0 -1

PROTO_57:
        0 NEWTABLE                         R0 0 0
        2 LOADNIL                          R1
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K0 ["callWithOptions"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          REF R1
        9 NEWTABLE                         R4 0 0
       11 CALL                             R2 2 1
       12 GETTABLEKS                       R3 R2 K1 ["success"]
       14 JUMPIF                           R3 ; [+3]
       15 LOADNIL                          R3
       16 CLOSEUPVALS                      R1
       17 RETURN                           R3 1
       18 GETTABLEKS                       R3 R2 K2 ["data"]
       20 GETTABLEKS                       R4 R3 K3 ["assets"]
       22 JUMPIFNOT                        R4 ; [+14]
       23 GETTABLEKS                       R4 R3 K3 ["assets"]
       25 LOADNIL                          R5
       26 LOADNIL                          R6
       27 FORGPREP                         R4
       28 FASTCALL2                        TABLE_INSERT R0 R8 ; [+5]
       30 MOVE                             R10 R0
       31 MOVE                             R11 R8
       32 GETIMPORT                        R9 K6 [table.insert]
       34 CALL                             R9 2 0
       35 FORGLOOP                         R4 2 ; [-8]
       37 GETTABLEKS                       R1 R3 K7 ["cursor"]
       39 JUMPIFEQKNIL                     R1 ; [+2]
       41 JUMPBACK                         ; [-39]
       42 CLOSEUPVALS                      R1
       43 RETURN                           R0 1

PROTO_58:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["McpAssistantStorage"]
        3 GETTABLEKS                       R0 R0 K1 ["postUploadSkillAssetsAsync"]
        5 DUPTABLE                         R1 K3 [{"body"}]
        6 DUPTABLE                         R2 K5 [{"assets"}]
        7 GETUPVAL                         R3 1
        8 SETTABLEKS                       R3 R2 K4 ["assets"]
       10 SETTABLEKS                       R2 R1 K2 ["body"]
       12 CALL                             R0 1 -1
       13 RETURN                           R0 -1

PROTO_59:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+4]
       12 GETIMPORT                        R2 K3 [error]
       14 LOADK                            R3 K4 ["Cloud skill asset upload failed"]
       15 CALL                             R2 1 0
       16 LOADB                            R2 1
       17 RETURN                           R2 1

PROTO_60:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["McpAssistantStorage"]
        3 GETTABLEKS                       R0 R0 K1 ["deleteSkillAssetAsync"]
        5 DUPTABLE                         R1 K3 [{"assetId"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["assetId"]
        9 CALL                             R0 1 -1
       10 RETURN                           R0 -1

PROTO_61:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+4]
       12 GETIMPORT                        R2 K3 [error]
       14 LOADK                            R3 K4 ["Cloud skill asset delete failed"]
       15 CALL                             R2 1 0
       16 LOADB                            R2 1
       17 RETURN                           R2 1

PROTO_62:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R1
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R2 K1 [pcall]
        5 CALL                             R2 1 2
        6 JUMPIF                           R2 ; [+1]
        7 RETURN                           R0 0
        8 NEWCLOSURE                       R4 P1
        9 CAPTURE                          VAL R3
       10 SETTABLEKS                       R4 R0 K2 ["convertImageDataToTempIdAsync"]
       12 NEWCLOSURE                       R4 P2
       13 CAPTURE                          VAL R3
       14 SETTABLEKS                       R4 R0 K3 ["releaseTempIdAsync"]
       16 GETTABLEKS                       R4 R0 K4 ["tools"]
       18 GETTABLEKS                       R4 R4 K5 ["screenCapture"]
       20 NEWCLOSURE                       R5 P3
       21 CAPTURE                          VAL R3
       22 SETTABLEKS                       R5 R4 K6 ["getImageDataBase64Async"]
       24 GETTABLEKS                       R4 R0 K4 ["tools"]
       26 GETTABLEKS                       R4 R4 K7 ["pluginCapture"]
       28 DUPCLOSURE                       R5 K8 [PROTO_8]
       29 CAPTURE                          UPVAL U0
       30 SETTABLEKS                       R5 R4 K9 ["listPluginGuisAsync"]
       32 GETTABLEKS                       R4 R0 K4 ["tools"]
       34 GETTABLEKS                       R4 R4 K7 ["pluginCapture"]
       36 NEWCLOSURE                       R5 P5
       37 CAPTURE                          UPVAL U1
       38 CAPTURE                          UPVAL U2
       39 CAPTURE                          UPVAL U3
       40 CAPTURE                          VAL R3
       41 SETTABLEKS                       R5 R4 K10 ["capturePluginGuiByIdAsync"]
       43 GETTABLEKS                       R4 R0 K4 ["tools"]
       45 GETTABLEKS                       R4 R4 K7 ["pluginCapture"]
       47 NEWCLOSURE                       R5 P6
       48 CAPTURE                          VAL R1
       49 SETTABLEKS                       R5 R4 K11 ["focusPanelAsync"]
       51 GETTABLEKS                       R4 R0 K4 ["tools"]
       53 GETTABLEKS                       R4 R4 K12 ["uploadImage"]
       55 NEWCLOSURE                       R5 P7
       56 CAPTURE                          VAL R3
       57 SETTABLEKS                       R5 R4 K13 ["loadImageAsync"]
       59 NEWCLOSURE                       R4 P8
       60 CAPTURE                          VAL R3
       61 SETTABLEKS                       R4 R0 K14 ["getSettingsAsync"]
       63 NEWCLOSURE                       R4 P9
       64 CAPTURE                          VAL R3
       65 SETTABLEKS                       R4 R0 K15 ["setSettingsAsync"]
       67 NEWCLOSURE                       R4 P10
       68 CAPTURE                          VAL R3
       69 SETTABLEKS                       R4 R0 K16 ["getUserSettingsAsync"]
       71 NEWCLOSURE                       R4 P11
       72 CAPTURE                          VAL R3
       73 SETTABLEKS                       R4 R0 K17 ["setUserSettingsAsync"]
       75 NEWCLOSURE                       R4 P12
       76 CAPTURE                          VAL R1
       77 SETTABLEKS                       R4 R0 K18 ["getPluginSetting"]
       79 NEWCLOSURE                       R4 P13
       80 CAPTURE                          VAL R1
       81 SETTABLEKS                       R4 R0 K19 ["setPluginSetting"]
       83 NEWCLOSURE                       R4 P14
       84 CAPTURE                          VAL R3
       85 SETTABLEKS                       R4 R0 K20 ["getSecureSettingsAsync"]
       87 NEWCLOSURE                       R4 P15
       88 CAPTURE                          VAL R3
       89 SETTABLEKS                       R4 R0 K21 ["setSecureSettingsAsync"]
       91 NEWCLOSURE                       R4 P16
       92 CAPTURE                          VAL R3
       93 SETTABLEKS                       R4 R0 K22 ["base64EncodeAsync"]
       95 NEWCLOSURE                       R4 P17
       96 CAPTURE                          VAL R3
       97 SETTABLEKS                       R4 R0 K23 ["generatePKCEAsync"]
       99 NEWCLOSURE                       R4 P18
      100 CAPTURE                          VAL R3
      101 SETTABLEKS                       R4 R0 K24 ["startMCPAuthAsync"]
      103 GETTABLEKS                       R4 R0 K25 ["json"]
      105 NEWCLOSURE                       R5 P19
      106 CAPTURE                          VAL R3
      107 SETTABLEKS                       R5 R4 K26 ["encodeAsync"]
      109 GETTABLEKS                       R4 R0 K25 ["json"]
      111 NEWCLOSURE                       R5 P20
      112 CAPTURE                          VAL R3
      113 SETTABLEKS                       R5 R4 K27 ["decodeAsync"]
      115 NEWCLOSURE                       R4 P21
      116 CAPTURE                          VAL R3
      117 SETTABLEKS                       R4 R0 K28 ["setupMCPServerAsync"]
      119 NEWCLOSURE                       R5 P22
      120 CAPTURE                          VAL R1
      121 FASTPCALL                        pcall 1 ; [+2]
      122 GETIMPORT                        R4 K1 [pcall]
      124 CALL                             R4 1 2
      125 JUMPIFNOT                        R4 ; [+4]
      126 NEWCLOSURE                       R6 P23
      127 CAPTURE                          VAL R5
      128 SETTABLEKS                       R6 R0 K29 ["getAssistantPermissionsBridge"]
      130 DUPCLOSURE                       R6 K30 [PROTO_35]
      131 CAPTURE                          UPVAL U4
      132 CAPTURE                          UPVAL U5
      133 CAPTURE                          UPVAL U6
      134 SETTABLEKS                       R6 R0 K31 ["getUniverseNamesAsync"]
      136 GETUPVAL                         R6 7
      137 GETTABLEKS                       R6 R6 K32 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
      139 JUMPIFNOT                        R6 ; [+4]
      140 NEWCLOSURE                       R6 P25
      141 CAPTURE                          VAL R3
      142 SETTABLEKS                       R6 R0 K33 ["getMCPProxyTokenAsync"]
      144 GETUPVAL                         R6 7
      145 GETTABLEKS                       R6 R6 K34 ["EngineFeatureAssistantMCPProxyTokenSharedReadEnabled"]
      147 JUMPIFNOT                        R6 ; [+4]
      148 NEWCLOSURE                       R6 P26
      149 CAPTURE                          VAL R3
      150 SETTABLEKS                       R6 R0 K35 ["getMCPProxyTokensAsync"]
      152 GETUPVAL                         R6 7
      153 GETTABLEKS                       R6 R6 K36 ["EngineFeatureAssistantMcpActivityReportingEnabled"]
      155 JUMPIFNOT                        R6 ; [+4]
      156 NEWCLOSURE                       R6 P27
      157 CAPTURE                          VAL R3
      158 SETTABLEKS                       R6 R0 K37 ["reportMcpToolCallAsync"]
      160 GETUPVAL                         R6 7
      161 GETTABLEKS                       R6 R6 K38 ["EngineFeatureAssistantMcpCaptureHook"]
      163 JUMPIFNOT                        R6 ; [+4]
      164 NEWCLOSURE                       R6 P28
      165 CAPTURE                          VAL R3
      166 SETTABLEKS                       R6 R0 K39 ["getMCPCaptureHookCommandAsync"]
      168 GETTABLEKS                       R6 R0 K40 ["quickConnect"]
      170 NEWCLOSURE                       R7 P29
      171 CAPTURE                          VAL R3
      172 SETTABLEKS                       R7 R6 K41 ["fileExistsAsync"]
      174 GETTABLEKS                       R6 R0 K40 ["quickConnect"]
      176 NEWCLOSURE                       R7 P30
      177 CAPTURE                          VAL R3
      178 SETTABLEKS                       R7 R6 K42 ["readFileAsync"]
      180 GETTABLEKS                       R6 R0 K40 ["quickConnect"]
      182 NEWCLOSURE                       R7 P31
      183 CAPTURE                          VAL R3
      184 SETTABLEKS                       R7 R6 K43 ["modifyFileAsync"]
      186 NEWCLOSURE                       R6 P32
      187 CAPTURE                          VAL R3
      188 SETTABLEKS                       R6 R0 K44 ["openFileDialogAsync"]
      190 NEWCLOSURE                       R6 P33
      191 CAPTURE                          VAL R3
      192 SETTABLEKS                       R6 R0 K45 ["openDirectoryDialogAsync"]
      194 NEWCLOSURE                       R6 P34
      195 CAPTURE                          VAL R3
      196 SETTABLEKS                       R6 R0 K46 ["importFileBinaryAsync"]
      198 NEWCLOSURE                       R6 P35
      199 CAPTURE                          VAL R3
      200 SETTABLEKS                       R6 R0 K47 ["printToStudioLogAsync"]
      202 GETUPVAL                         R6 4
      203 GETTABLEKS                       R6 R6 K48 ["APIS_URL"]
      205 LOADK                            R8 K49 ["https://apis%.(.+)"]
      206 NAMECALL                         R6 R6 K50 ["match"]
      208 CALL                             R6 2 1
      209 LOADK                            R7 K51 ["https://assetdelivery.%*/"]
      210 MOVE                             R9 R6
      211 NAMECALL                         R7 R7 K52 ["format"]
      213 CALL                             R7 2 1
      214 NEWCLOSURE                       R8 P36
      215 CAPTURE                          VAL R7
      216 GETTABLEKS                       R9 R0 K53 ["userSkillAssets"]
      218 NEWCLOSURE                       R10 P37
      219 CAPTURE                          VAL R0
      220 SETTABLEKS                       R10 R9 K54 ["getManifestAsync"]
      222 GETTABLEKS                       R9 R0 K53 ["userSkillAssets"]
      224 NEWCLOSURE                       R10 P38
      225 CAPTURE                          VAL R0
      226 CAPTURE                          VAL R7
      227 SETTABLEKS                       R10 R9 K55 ["fetchContentAsync"]
      229 GETTABLEKS                       R9 R0 K53 ["userSkillAssets"]
      231 DUPCLOSURE                       R10 K56 [PROTO_53]
      232 CAPTURE                          UPVAL U8
      233 CAPTURE                          UPVAL U9
      234 SETTABLEKS                       R10 R9 K57 ["publishNewAsync"]
      236 GETTABLEKS                       R9 R0 K53 ["userSkillAssets"]
      238 DUPCLOSURE                       R10 K58 [PROTO_54]
      239 CAPTURE                          UPVAL U8
      240 CAPTURE                          UPVAL U9
      241 SETTABLEKS                       R10 R9 K59 ["publishUpdateAsync"]
      243 GETTABLEKS                       R9 R0 K53 ["userSkillAssets"]
      245 DUPCLOSURE                       R10 K60 [PROTO_55]
      246 SETTABLEKS                       R10 R9 K61 ["deleteAsync"]
      248 GETTABLEKS                       R9 R0 K62 ["cloudSkillAssets"]
      250 DUPCLOSURE                       R10 K63 [PROTO_57]
      251 CAPTURE                          UPVAL U10
      252 CAPTURE                          UPVAL U11
      253 SETTABLEKS                       R10 R9 K64 ["getAssetsAsync"]
      255 GETTABLEKS                       R9 R0 K62 ["cloudSkillAssets"]
      257 DUPCLOSURE                       R10 K65 [PROTO_59]
      258 CAPTURE                          UPVAL U10
      259 CAPTURE                          UPVAL U11
      260 SETTABLEKS                       R10 R9 K66 ["uploadAssetsAsync"]
      262 GETTABLEKS                       R9 R0 K62 ["cloudSkillAssets"]
      264 DUPCLOSURE                       R10 K67 [PROTO_61]
      265 CAPTURE                          UPVAL U10
      266 CAPTURE                          UPVAL U11
      267 SETTABLEKS                       R10 R9 K68 ["deleteAssetAsync"]
      269 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetAgentFileAccessGrantsAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_64:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 DUPTABLE                         R6 K1 [{"AccessMode"}]
        4 GETIMPORT                        R7 K5 [Enum.VirtualFileAccessMode.ReadWrite]
        6 SETTABLEKS                       R7 R6 K0 ["AccessMode"]
        8 NAMECALL                         R2 R2 K6 ["PromptAccessDirectoryAsync"]
       10 CALL                             R2 4 -1
       11 RETURN                           R2 -1

PROTO_65:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 DUPTABLE                         R6 K3 [{[1], ["Multiselect"] = True}]
        4 GETIMPORT                        R7 K7 [Enum.VirtualFileAccessMode.ReadWrite]
        6 SETTABLEKS                       R7 R6 K0 ["AccessMode"]
        8 NAMECALL                         R2 R2 K8 ["PromptAccessFilesAsync"]
       10 CALL                             R2 4 -1
       11 RETURN                           R2 -1

PROTO_66:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["RemoveFileAccessGrantAsync"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_67:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_68:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["PermissionsChanged"]
        3 MOVE                             R3 R0
        4 NAMECALL                         R1 R1 K1 ["Connect"]
        6 CALL                             R1 2 1
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          VAL R1
        9 RETURN                           R2 1

PROTO_69:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EngineFeatureVirtualFileSystemAgentGrants"]
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R1 K2 [game]
        7 LOADK                            R3 K3 ["PermissionsService"]
        8 NAMECALL                         R1 R1 K4 ["GetService"]
       10 CALL                             R1 2 1
       11 GETTABLEKS                       R2 R0 K5 ["agentFileAccess"]
       13 NEWCLOSURE                       R3 P0
       14 CAPTURE                          VAL R1
       15 SETTABLEKS                       R3 R2 K6 ["getGrantsAsync"]
       17 DUPCLOSURE                       R3 K7 [PROTO_64]
       18 CAPTURE                          UPVAL U1
       19 SETTABLEKS                       R3 R2 K8 ["promptForDirectoryAsync"]
       21 DUPCLOSURE                       R3 K9 [PROTO_65]
       22 CAPTURE                          UPVAL U1
       23 SETTABLEKS                       R3 R2 K10 ["promptForFilesAsync"]
       25 NEWCLOSURE                       R3 P3
       26 CAPTURE                          VAL R1
       27 SETTABLEKS                       R3 R2 K11 ["removeGrantAsync"]
       29 NEWCLOSURE                       R3 P4
       30 CAPTURE                          VAL R1
       31 SETTABLEKS                       R3 R2 K12 ["subscribeGrantsChanged"]
       33 RETURN                           R0 0

PROTO_70:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AssistantBridge"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_71:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AssistantBridgeStandalone"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_72:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EngineFeatureAssistantExecuteLuauArguments"]
        3 JUMPIFNOT                        R1 ; [+33]
        4 GETUPVAL                         R1 1
        5 JUMPIFNOT                        R1 ; [+20]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K1 ["FFlagAssistantExecLuauTimeout"]
        9 JUMPIFNOT                        R1 ; [+16]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K2 ["EngineFeatureAssistantExecuteLuauTimeout"]
       13 JUMPIFNOT                        R1 ; [+12]
       14 GETUPVAL                         R1 2
       15 GETUPVAL                         R3 3
       16 JUMPIFEQKNIL                     R0 ; [+3]
       18 MOVE                             R4 R0
       19 JUMP                             ; [+1]
       20 LOADNIL                          R4
       21 GETUPVAL                         R5 1
       22 NAMECALL                         R1 R1 K3 ["RunCodeAsync"]
       24 CALL                             R1 4 -1
       25 RETURN                           R1 -1
       26 GETUPVAL                         R1 2
       27 GETUPVAL                         R3 3
       28 JUMPIFEQKNIL                     R0 ; [+3]
       30 MOVE                             R4 R0
       31 JUMP                             ; [+1]
       32 LOADNIL                          R4
       33 NAMECALL                         R1 R1 K3 ["RunCodeAsync"]
       35 CALL                             R1 3 -1
       36 RETURN                           R1 -1
       37 GETUPVAL                         R1 2
       38 GETUPVAL                         R3 3
       39 NAMECALL                         R1 R1 K4 ["RunBoundCodeAsync"]
       41 CALL                             R1 2 -1
       42 RETURN                           R1 -1

PROTO_73:
        0 LOADNIL                          R3
        1 GETUPVAL                         R4 0
        2 JUMPIF                           R4 ; [+12]
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K0 ["EngineFeatureStudioAssistantMcpOriginated"]
        6 JUMPIFNOT                        R4 ; [+8]
        7 GETUPVAL                         R4 2
        8 MOVE                             R6 R0
        9 MOVE                             R7 R1
       10 NAMECALL                         R4 R4 K1 ["BindCodeAsync"]
       12 CALL                             R4 3 1
       13 MOVE                             R3 R4
       14 JUMP                             ; [+6]
       15 GETUPVAL                         R4 2
       16 MOVE                             R6 R0
       17 NAMECALL                         R4 R4 K1 ["BindCodeAsync"]
       19 CALL                             R4 2 1
       20 MOVE                             R3 R4
       21 NEWCLOSURE                       R4 P0
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          VAL R2
       24 CAPTURE                          UPVAL U2
       25 CAPTURE                          REF R3
       26 CLOSEUPVALS                      R3
       27 RETURN                           R3 2

PROTO_74:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["StopCodeAsync"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_75:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["UpdateScriptSourceAsync"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_76:
        0 GETUPVAL                         R1 0
        1 RETURN                           R1 1

PROTO_77:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 NEWCLOSURE                       R5 P0
        3 CAPTURE                          VAL R1
        4 NAMECALL                         R2 R2 K0 ["UpdateSourceAsync"]
        6 CALL                             R2 3 0
        7 RETURN                           R0 0

PROTO_78:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getUserSettingsAsync"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Constants"]
        6 GETTABLEKS                       R1 R1 K2 ["USE_ELEVATED_CAPABILITIES_KEY"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_79:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["hasInternalPermission"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+15]
        5 NEWCLOSURE                       R1 P0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R0 K2 [pcall]
       11 CALL                             R0 1 2
       12 JUMPIFNOT                        R0 ; [+7]
       13 JUMPIFNOTEQKB                    R1 TRUE ; [+6]
       15 GETUPVAL                         R2 2
       16 LOADB                            R4 1
       17 NAMECALL                         R2 R2 K3 ["SetUseElevatedAssistantAsync"]
       19 CALL                             R2 2 0
       20 RETURN                           R0 0

PROTO_80:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R1
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R2 K1 [pcall]
        5 CALL                             R2 1 2
        6 LOADB                            R4 0
        7 JUMPIFNOT                        R2 ; [+1]
        8 JUMPIF                           R3 ; [+19]
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K2 ["EngineFeatureAssistantBridgeStandalone"]
       12 JUMPIFEQKB                       R5 TRUE ; [+3]
       14 CLOSEUPVALS                      R3
       15 RETURN                           R0 0
       16 NEWCLOSURE                       R6 P1
       17 CAPTURE                          VAL R1
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R5 K1 [pcall]
       21 CALL                             R5 1 2
       22 JUMPIFNOT                        R5 ; [+1]
       23 JUMPIF                           R6 ; [+2]
       24 CLOSEUPVALS                      R3
       25 RETURN                           R0 0
       26 MOVE                             R3 R6
       27 LOADB                            R4 1
       28 GETTABLEKS                       R5 R0 K3 ["tools"]
       30 GETTABLEKS                       R5 R5 K4 ["executeLuau"]
       32 NEWCLOSURE                       R6 P2
       33 CAPTURE                          REF R4
       34 CAPTURE                          UPVAL U0
       35 CAPTURE                          REF R3
       36 SETTABLEKS                       R6 R5 K5 ["loadCode"]
       38 GETTABLEKS                       R5 R0 K3 ["tools"]
       40 GETTABLEKS                       R5 R5 K4 ["executeLuau"]
       42 NEWCLOSURE                       R6 P3
       43 CAPTURE                          REF R3
       44 SETTABLEKS                       R6 R5 K6 ["stopCode"]
       46 JUMPIF                           R4 ; [+16]
       47 GETTABLEKS                       R5 R0 K3 ["tools"]
       49 GETTABLEKS                       R5 R5 K7 ["multiEdit"]
       51 NEWCLOSURE                       R6 P4
       52 CAPTURE                          REF R3
       53 SETTABLEKS                       R6 R5 K8 ["updateScriptSourceAsync"]
       55 GETTABLEKS                       R5 R0 K3 ["tools"]
       57 GETTABLEKS                       R5 R5 K7 ["multiEdit"]
       59 DUPCLOSURE                       R6 K9 [PROTO_77]
       60 CAPTURE                          UPVAL U1
       61 SETTABLEKS                       R6 R5 K10 ["applyScriptSourceDirectly"]
       63 GETIMPORT                        R5 K13 [task.spawn]
       65 NEWCLOSURE                       R6 P6
       66 CAPTURE                          VAL R0
       67 CAPTURE                          UPVAL U2
       68 CAPTURE                          REF R3
       69 CALL                             R5 1 0
       70 CLOSEUPVALS                      R3
       71 RETURN                           R0 0

PROTO_81:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Actions"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_82:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["ListAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_83:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_84:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["ActivateAsync"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_85:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R1
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R2 K1 [pcall]
        5 CALL                             R2 1 2
        6 JUMPIFNOT                        R2 ; [+1]
        7 JUMPIF                           R3 ; [+1]
        8 RETURN                           R0 0
        9 GETTABLEKS                       R4 R0 K2 ["tools"]
       11 GETTABLEKS                       R4 R4 K3 ["pluginActivation"]
       13 NEWCLOSURE                       R5 P1
       14 CAPTURE                          VAL R3
       15 SETTABLEKS                       R5 R4 K4 ["listActionsAsync"]
       17 GETTABLEKS                       R4 R0 K2 ["tools"]
       19 GETTABLEKS                       R4 R4 K3 ["pluginActivation"]
       21 NEWCLOSURE                       R5 P2
       22 CAPTURE                          VAL R3
       23 SETTABLEKS                       R5 R4 K5 ["getActionStatesAsync"]
       25 GETTABLEKS                       R4 R0 K2 ["tools"]
       27 GETTABLEKS                       R4 R4 K3 ["pluginActivation"]
       29 NEWCLOSURE                       R5 P3
       30 CAPTURE                          VAL R3
       31 SETTABLEKS                       R5 R4 K6 ["activateActionAsync"]
       33 RETURN                           R0 0

PROTO_86:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["create"]
        3 MOVE                             R3 R1
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R3 R0 K1 ["tools"]
        7 GETTABLEKS                       R3 R3 K2 ["animationGen"]
        9 GETTABLEKS                       R4 R2 K3 ["generateAnimationAsync"]
       11 SETTABLEKS                       R4 R3 K3 ["generateAnimationAsync"]
       13 GETTABLEKS                       R4 R2 K4 ["publishAnimationHeadlessAsync"]
       15 SETTABLEKS                       R4 R3 K4 ["publishAnimationHeadlessAsync"]
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K5 ["FFlagAnimationGenOpenACE"]
       20 JUMPIFNOT                        R4 ; [+4]
       21 GETTABLEKS                       R4 R2 K6 ["openAnimationClipEditorAsync"]
       23 SETTABLEKS                       R4 R3 K6 ["openAnimationClipEditorAsync"]
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K7 ["FFlagAssistantAnimationGenShowPublishButton"]
       28 JUMPIFNOT                        R4 ; [+4]
       29 GETTABLEKS                       R4 R2 K8 ["publishAnimationAsync"]
       31 SETTABLEKS                       R4 R3 K8 ["publishAnimationAsync"]
       33 RETURN                           R0 0

PROTO_87:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["quickConnect"]
        3 GETTABLEKS                       R0 R0 K1 ["fileExistsAsync"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_88:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["importFileBinaryAsync"]
        3 GETUPVAL                         R1 1
        4 LOADN                            R2 0
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_89:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+1]
        8 JUMPIF                           R2 ; [+2]
        9 DUPTABLE                         R3 K4 [{["exists"] = False}]
       10 RETURN                           R3 1
       11 LOADNIL                          R3
       12 NEWCLOSURE                       R5 P1
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          VAL R0
       15 FASTPCALL                        pcall 1 ; [+2]
       16 GETIMPORT                        R4 K1 [pcall]
       18 CALL                             R4 1 2
       19 JUMPIF                           R4 ; [+32]
       20 FASTCALL1                        TOSTRING R5 ; [+3]
       21 MOVE                             R7 R5
       22 GETIMPORT                        R6 K6 [tostring]
       24 CALL                             R6 1 1
       25 GETIMPORT                        R7 K9 [string.match]
       27 MOVE                             R8 R6
       28 LOADK                            R9 K10 ["[Ff]ile size too long:?%s*(%d+)%s*bytes"]
       29 CALL                             R7 2 1
       30 JUMPIF                           R7 ; [+11]
       31 GETIMPORT                        R7 K9 [string.match]
       33 MOVE                             R8 R6
       34 LOADK                            R9 K11 ["[Ff]ile size too long:?%s*(%d+)"]
       35 CALL                             R7 2 1
       36 JUMPIF                           R7 ; [+5]
       37 GETIMPORT                        R7 K9 [string.match]
       39 MOVE                             R8 R6
       40 LOADK                            R9 K12 ["(%d+)%s*bytes"]
       41 CALL                             R7 2 1
       42 JUMPIFNOT                        R7 ; [+7]
       43 FASTCALL1                        TONUMBER R7 ; [+3]
       44 MOVE                             R9 R7
       45 GETIMPORT                        R8 K14 [tonumber]
       47 CALL                             R8 1 1
       48 MOVE                             R3 R8
       49 JUMP                             ; [+10]
       50 LOADNIL                          R3
       51 JUMP                             ; [+8]
       52 FASTCALL1                        TYPEOF R5 ; [+3]
       53 MOVE                             R7 R5
       54 GETIMPORT                        R6 K16 [typeof]
       56 CALL                             R6 1 1
       57 JUMPIFNOTEQKS                    R6 K7 ["string"] ; [+2]
       59 LENGTH                           R3 R5
       60 DUPTABLE                         R6 K21 [{["exists"] = True, ["sizeBytes"], ["parentWritable"] = }]
       61 SETTABLEKS                       R3 R6 K18 ["sizeBytes"]
       63 RETURN                           R6 1

PROTO_90:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+5]
        2 GETIMPORT                        R2 K1 [error]
        4 LOADK                            R3 K2 ["AnimationFromVideoCreatorService is unavailable"]
        5 LOADN                            R4 0
        6 CALL                             R2 2 0
        7 GETUPVAL                         R2 0
        8 MOVE                             R4 R0
        9 MOVE                             R5 R1
       10 NAMECALL                         R2 R2 K3 ["FullProcess"]
       12 CALL                             R2 3 -1
       13 RETURN                           R2 -1

PROTO_91:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+5]
        2 GETIMPORT                        R1 K1 [error]
        4 LOADK                            R2 K2 ["AnimationFromVideoCreatorService is unavailable"]
        5 LOADN                            R3 0
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 MOVE                             R3 R0
        9 NAMECALL                         R1 R1 K3 ["CreateJob"]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 1
       13 MOVE                             R4 R1
       14 NAMECALL                         R2 R2 K4 ["JSONDecode"]
       16 CALL                             R2 2 1
       17 FASTCALL1                        TYPEOF R2 ; [+3]
       18 MOVE                             R5 R2
       19 GETIMPORT                        R4 K6 [typeof]
       21 CALL                             R4 1 1
       22 JUMPIFNOTEQKS                    R4 K7 ["table"] ; [+4]
       24 GETTABLEKS                       R3 R2 K8 ["id"]
       26 JUMP                             ; [+1]
       27 LOADNIL                          R3
       28 FASTCALL1                        TYPEOF R3 ; [+3]
       29 MOVE                             R5 R3
       30 GETIMPORT                        R4 K6 [typeof]
       32 CALL                             R4 1 1
       33 JUMPIFNOTEQKS                    R4 K9 ["string"] ; [+3]
       35 JUMPIFNOTEQKS                    R3 K10 [""] ; [+6]
       37 GETIMPORT                        R4 K1 [error]
       39 LOADK                            R5 K11 ["CreateJob returned no job id"]
       40 LOADN                            R6 0
       41 CALL                             R4 2 0
       42 RETURN                           R3 1

PROTO_92:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+5]
        2 GETIMPORT                        R1 K1 [error]
        4 LOADK                            R2 K2 ["AnimationFromVideoCreatorService is unavailable"]
        5 LOADN                            R3 0
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 MOVE                             R3 R0
        9 NAMECALL                         R1 R1 K3 ["GetJobStatus"]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 1
       13 MOVE                             R4 R1
       14 NAMECALL                         R2 R2 K4 ["JSONDecode"]
       16 CALL                             R2 2 1
       17 FASTCALL1                        TYPEOF R2 ; [+3]
       18 MOVE                             R4 R2
       19 GETIMPORT                        R3 K6 [typeof]
       21 CALL                             R3 1 1
       22 JUMPIFEQKS                       R3 K7 ["table"] ; [+6]
       24 GETIMPORT                        R3 K1 [error]
       26 LOADK                            R4 K8 ["GetJobStatus returned invalid JSON"]
       27 LOADN                            R5 0
       28 CALL                             R3 2 0
       29 DUPTABLE                         R3 K13 [{"statusCode", "progress", "errorMessage", "animationAssetId"}]
       30 GETTABLEKS                       R6 R2 K9 ["statusCode"]
       32 FASTCALL1                        TONUMBER R6 ; [+2]
       33 GETIMPORT                        R5 K16 [tonumber]
       35 CALL                             R5 1 1
       36 ORK                              R4 R5 K14 [-1]
       37 SETTABLEKS                       R4 R3 K9 ["statusCode"]
       39 GETTABLEKS                       R6 R2 K10 ["progress"]
       41 FASTCALL1                        TONUMBER R6 ; [+2]
       42 GETIMPORT                        R5 K16 [tonumber]
       44 CALL                             R5 1 1
       45 ORK                              R4 R5 K17 [0]
       46 SETTABLEKS                       R4 R3 K10 ["progress"]
       48 GETTABLEKS                       R6 R2 K11 ["errorMessage"]
       50 FASTCALL1                        TYPEOF R6 ; [+2]
       51 GETIMPORT                        R5 K6 [typeof]
       53 CALL                             R5 1 1
       54 JUMPIFNOTEQKS                    R5 K18 ["string"] ; [+4]
       56 GETTABLEKS                       R4 R2 K11 ["errorMessage"]
       58 JUMP                             ; [+1]
       59 LOADNIL                          R4
       60 SETTABLEKS                       R4 R3 K11 ["errorMessage"]
       62 GETTABLEKS                       R5 R2 K12 ["animationAssetId"]
       64 FASTCALL1                        TONUMBER R5 ; [+2]
       65 GETIMPORT                        R4 K16 [tonumber]
       67 CALL                             R4 1 1
       68 SETTABLEKS                       R4 R3 K12 ["animationAssetId"]
       70 RETURN                           R3 1

PROTO_93:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+5]
        2 GETIMPORT                        R2 K1 [error]
        4 LOADK                            R3 K2 ["AnimationFromVideoCreatorService is unavailable"]
        5 LOADN                            R4 0
        6 CALL                             R2 2 0
        7 GETUPVAL                         R2 0
        8 MOVE                             R4 R0
        9 MOVE                             R5 R1
       10 NAMECALL                         R2 R2 K3 ["DownloadJobResult"]
       12 CALL                             R2 3 0
       13 RETURN                           R1 1

PROTO_94:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["APIS_URL"]
        5 LOADK                            R3 K4 ["/+$"]
        6 LOADK                            R4 K5 [""]
        7 CALL                             R1 3 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K6 ["http"]
       11 GETTABLEKS                       R2 R2 K7 ["requestAsync"]
       13 DUPTABLE                         R3 K14 [{["Url"], ["Method"] = "POST", ["Headers"], ["Body"] = "{}"}]
       14 LOADK                            R4 K15 ["%*/video-to-animation/v2/jobs/%*/asset"]
       15 MOVE                             R6 R1
       16 MOVE                             R7 R0
       17 NAMECALL                         R4 R4 K16 ["format"]
       19 CALL                             R4 3 1
       20 SETTABLEKS                       R4 R3 K8 ["Url"]
       22 NEWTABLE                         R4 1 0
       24 LOADK                            R5 K17 ["application/json"]
       25 SETTABLEKS                       R5 R4 K18 ["Content-Type"]
       27 SETTABLEKS                       R4 R3 K11 ["Headers"]
       29 CALL                             R2 1 1
       30 GETTABLEKS                       R3 R2 K19 ["Success"]
       32 JUMPIF                           R3 ; [+20]
       33 GETIMPORT                        R3 K21 [error]
       35 LOADK                            R4 K22 ["buildAsset failed status=%* body=%*"]
       36 GETTABLEKS                       R7 R2 K23 ["StatusCode"]
       38 FASTCALL1                        TOSTRING R7 ; [+2]
       39 GETIMPORT                        R6 K25 [tostring]
       41 CALL                             R6 1 1
       42 GETTABLEKS                       R8 R2 K12 ["Body"]
       44 FASTCALL1                        TOSTRING R8 ; [+2]
       45 GETIMPORT                        R7 K25 [tostring]
       47 CALL                             R7 1 1
       48 NAMECALL                         R4 R4 K16 ["format"]
       50 CALL                             R4 3 1
       51 LOADN                            R5 0
       52 CALL                             R3 2 0
       53 GETUPVAL                         R3 2
       54 GETTABLEKS                       R5 R2 K12 ["Body"]
       56 NAMECALL                         R3 R3 K26 ["JSONDecode"]
       58 CALL                             R3 2 1
       59 FASTCALL1                        TYPEOF R3 ; [+3]
       60 MOVE                             R6 R3
       61 GETIMPORT                        R5 K28 [typeof]
       63 CALL                             R5 1 1
       64 JUMPIFNOTEQKS                    R5 K29 ["table"] ; [+8]
       66 GETTABLEKS                       R5 R3 K30 ["assetId"]
       68 FASTCALL1                        TONUMBER R5 ; [+2]
       69 GETIMPORT                        R4 K32 [tonumber]
       71 CALL                             R4 1 1
       72 JUMP                             ; [+1]
       73 LOADNIL                          R4
       74 JUMPIFEQKNIL                     R4 ; [+4]
       76 LOADN                            R5 0
       77 JUMPIFNOTLE                      R4 R5 ; [+6]
       79 GETIMPORT                        R5 K21 [error]
       81 LOADK                            R6 K33 ["buildAsset returned no assetId"]
       82 LOADN                            R7 0
       83 CALL                             R5 2 0
       84 RETURN                           R4 1

PROTO_95:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+5]
        2 GETIMPORT                        R1 K1 [error]
        4 LOADK                            R2 K2 ["AssetImportService is unavailable"]
        5 LOADN                            R3 0
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 MOVE                             R3 R0
        9 NAMECALL                         R1 R1 K3 ["StartSessionWithPathAsync"]
       11 CALL                             R1 2 1
       12 NAMECALL                         R2 R1 K4 ["GetKeyframeSequences"]
       14 CALL                             R2 1 1
       15 NAMECALL                         R3 R1 K5 ["Destroy"]
       17 CALL                             R3 1 0
       18 LENGTH                           R3 R2
       19 JUMPIFNOTEQKN                    R3 K6 [0] ; [+3]
       21 LOADNIL                          R3
       22 RETURN                           R3 1
       23 GETTABLEN                        R3 R2 1
       24 RETURN                           R3 1

PROTO_96:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LoadAsset"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_97:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [tostring]
        4 CALL                             R2 1 1
        5 LOADK                            R4 K2 ["(%d+)"]
        6 NAMECALL                         R2 R2 K3 ["match"]
        8 CALL                             R2 2 -1
        9 FASTCALL                         TONUMBER ; [+2]
       10 GETIMPORT                        R1 K5 [tonumber]
       12 CALL                             R1 -1 1
       13 JUMPIFNOTEQKNIL                  R1 ; [+3]
       15 LOADNIL                          R2
       16 RETURN                           R2 1
       17 NEWCLOSURE                       R3 P0
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          VAL R1
       20 FASTPCALL                        pcall 1 ; [+2]
       21 GETIMPORT                        R2 K7 [pcall]
       23 CALL                             R2 1 2
       24 JUMPIFNOT                        R2 ; [+2]
       25 JUMPIFNOTEQKNIL                  R3 ; [+3]
       27 LOADNIL                          R4
       28 RETURN                           R4 1
       29 LOADNIL                          R4
       30 LOADK                            R7 K8 ["KeyframeSequence"]
       31 NAMECALL                         R5 R3 K9 ["IsA"]
       33 CALL                             R5 2 1
       34 JUMPIFNOT                        R5 ; [+2]
       35 MOVE                             R4 R3
       36 JUMP                             ; [+6]
       37 LOADK                            R7 K8 ["KeyframeSequence"]
       38 LOADB                            R8 1
       39 NAMECALL                         R5 R3 K10 ["FindFirstChildWhichIsA"]
       41 CALL                             R5 3 1
       42 MOVE                             R4 R5
       43 LOADNIL                          R5
       44 JUMPIFEQKNIL                     R4 ; [+5]
       46 NAMECALL                         R6 R4 K11 ["Clone"]
       48 CALL                             R6 1 1
       49 MOVE                             R5 R6
       50 NAMECALL                         R6 R3 K12 ["Destroy"]
       52 CALL                             R6 1 0
       53 RETURN                           R5 1

PROTO_98:
        0 GETTABLEKS                       R2 R0 K0 ["tools"]
        2 GETTABLEKS                       R2 R2 K1 ["animationFromVideo"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["create"]
        7 MOVE                             R4 R1
        8 CALL                             R3 1 1
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R4 R2 K3 ["statFileAsync"]
       13 DUPCLOSURE                       R4 K4 [PROTO_90]
       14 CAPTURE                          UPVAL U1
       15 SETTABLEKS                       R4 R2 K5 ["fullProcessAsync"]
       17 DUPCLOSURE                       R4 K6 [PROTO_91]
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          UPVAL U2
       20 SETTABLEKS                       R4 R2 K7 ["createJobAsync"]
       22 DUPCLOSURE                       R4 K8 [PROTO_92]
       23 CAPTURE                          UPVAL U1
       24 CAPTURE                          UPVAL U2
       25 SETTABLEKS                       R4 R2 K9 ["getJobStatusAsync"]
       27 DUPCLOSURE                       R4 K10 [PROTO_93]
       28 CAPTURE                          UPVAL U1
       29 SETTABLEKS                       R4 R2 K11 ["downloadJobResultAsync"]
       31 NEWCLOSURE                       R4 P5
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          VAL R0
       34 CAPTURE                          UPVAL U2
       35 SETTABLEKS                       R4 R2 K12 ["buildAssetAsync"]
       37 DUPCLOSURE                       R4 K13 [PROTO_95]
       38 CAPTURE                          UPVAL U4
       39 SETTABLEKS                       R4 R2 K14 ["importKeyframeSequenceAsync"]
       41 DUPCLOSURE                       R4 K15 [PROTO_97]
       42 CAPTURE                          UPVAL U5
       43 SETTABLEKS                       R4 R2 K16 ["loadKeyframeSequenceFromAssetIdAsync"]
       45 GETTABLEKS                       R4 R3 K17 ["publishAnimationHeadlessAsync"]
       47 SETTABLEKS                       R4 R2 K17 ["publishAnimationHeadlessAsync"]
       49 RETURN                           R0 0

PROTO_99:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["autoSetupAsync"]
        3 DUPTABLE                         R2 K7 [{"model", "analytics", "options", "classifications", "onProgress", "onNotification"}]
        4 GETTABLEKS                       R3 R0 K1 ["model"]
        6 SETTABLEKS                       R3 R2 K1 ["model"]
        8 DUPTABLE                         R3 K13 [{"onRequested", "onOptions", "onJobInitialized", "onFinish", "onFailure"}]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K14 ["logAvatarAutoSetupRequested"]
       12 SETTABLEKS                       R4 R3 K8 ["onRequested"]
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K15 ["logAvatarAutoSetupOptions"]
       17 SETTABLEKS                       R4 R3 K9 ["onOptions"]
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K16 ["logAvatarAutoSetupJobInitialized"]
       22 SETTABLEKS                       R4 R3 K10 ["onJobInitialized"]
       24 GETUPVAL                         R4 1
       25 GETTABLEKS                       R4 R4 K17 ["logAvatarAutoSetupFinish"]
       27 SETTABLEKS                       R4 R3 K11 ["onFinish"]
       29 GETUPVAL                         R4 1
       30 GETTABLEKS                       R4 R4 K18 ["logAvatarAutoSetupFailure"]
       32 SETTABLEKS                       R4 R3 K12 ["onFailure"]
       34 SETTABLEKS                       R3 R2 K2 ["analytics"]
       36 GETTABLEKS                       R3 R0 K3 ["options"]
       38 SETTABLEKS                       R3 R2 K3 ["options"]
       40 GETTABLEKS                       R3 R0 K4 ["classifications"]
       42 SETTABLEKS                       R3 R2 K4 ["classifications"]
       44 GETTABLEKS                       R3 R0 K5 ["onProgress"]
       46 SETTABLEKS                       R3 R2 K5 ["onProgress"]
       48 GETTABLEKS                       R3 R0 K6 ["onNotification"]
       50 SETTABLEKS                       R3 R2 K6 ["onNotification"]
       52 CALL                             R1 1 -1
       53 RETURN                           R1 -1

PROTO_100:
        0 GETTABLEKS                       R2 R0 K0 ["tools"]
        2 GETTABLEKS                       R2 R2 K1 ["avatarAutoSetup"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["makeStudioTelemetryEvents"]
        7 MOVE                             R4 R1
        8 CALL                             R3 1 1
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          VAL R3
       12 SETTABLEKS                       R4 R2 K3 ["autoSetupAsync"]
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K4 ["cancelAutoSetup"]
       17 SETTABLEKS                       R4 R2 K4 ["cancelAutoSetup"]
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R4 R4 K5 ["getClassificationPlan"]
       22 SETTABLEKS                       R4 R2 K5 ["getClassificationPlan"]
       24 GETUPVAL                         R4 3
       25 GETTABLEKS                       R4 R4 K6 ["findMissing"]
       27 SETTABLEKS                       R4 R2 K7 ["getMissingStageRequirements"]
       29 RETURN                           R0 0

PROTO_101:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K3 [Enum.RibbonTool.Scale]
        3 GETIMPORT                        R3 K6 [UDim2.new]
        5 CALL                             R3 0 -1
        6 NAMECALL                         R0 R0 K7 ["SelectRibbonTool"]
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_102:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+3]
        2 GETUPVAL                         R1 1
        3 CALL                             R1 0 1
        4 SETUPVAL                         R1 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K0 ["ModelGeneration"]
        8 GETTABLEKS                       R0 R0 K1 ["postWorkflowEndpointUploadAsset"]
       10 DUPTABLE                         R1 K4 [{"id", "body"}]
       11 GETUPVAL                         R2 2
       12 SETTABLEKS                       R2 R1 K2 ["id"]
       14 GETUPVAL                         R2 3
       15 SETTABLEKS                       R2 R1 K3 ["body"]
       17 CALL                             R0 1 1
       18 NAMECALL                         R0 R0 K5 ["sendAsync"]
       20 CALL                             R0 1 -1
       21 RETURN                           R0 -1

PROTO_103:
        0 GETIMPORT                        R1 K1 [game]
        2 GETTABLEKS                       R1 R1 K2 ["GameId"]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["FFlagAssistantGen3dAsyncAssetUpload"]
        7 JUMPIFNOT                        R2 ; [+14]
        8 GETUPVAL                         R2 1
        9 DUPTABLE                         R3 K6 [{"generationId", "universeId"}]
       10 SETTABLEKS                       R0 R3 K4 ["generationId"]
       12 LOADN                            R5 0
       13 JUMPIFNOTLT                      R5 R1 ; [+3]
       15 MOVE                             R4 R1
       16 JUMP                             ; [+1]
       17 LOADNIL                          R4
       18 SETTABLEKS                       R4 R3 K5 ["universeId"]
       20 CALL                             R2 1 -1
       21 RETURN                           R2 -1
       22 LOADN                            R3 0
       23 JUMPIFNOTLT                      R3 R1 ; [+5]
       25 DUPTABLE                         R2 K7 [{"universeId"}]
       26 SETTABLEKS                       R1 R2 K5 ["universeId"]
       28 JUMP                             ; [+1]
       29 LOADNIL                          R2
       30 GETUPVAL                         R3 2
       31 GETTABLEKS                       R3 R3 K8 ["callWithOptions"]
       33 NEWCLOSURE                       R4 P0
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          UPVAL U4
       36 CAPTURE                          VAL R0
       37 CAPTURE                          VAL R2
       38 NEWTABLE                         R5 0 0
       40 CALL                             R3 2 1
       41 GETTABLEKS                       R4 R3 K9 ["success"]
       43 JUMPIF                           R4 ; [+6]
       44 GETUPVAL                         R4 2
       45 GETTABLEKS                       R4 R4 K10 ["throwError"]
       47 MOVE                             R5 R3
       48 CALL                             R4 1 -1
       49 RETURN                           R4 -1
       50 GETTABLEKS                       R4 R3 K11 ["data"]
       52 GETTABLEKS                       R4 R4 K12 ["assetId"]
       54 FASTCALL2K                       ASSERT R4 K13 ; [+5]
       56 MOVE                             R6 R4
       57 LOADK                            R7 K13 ["Expected assetId in response from postWorkflowEndpointUploadAsset"]
       58 GETIMPORT                        R5 K15 [assert]
       60 CALL                             R5 2 0
       61 DUPTABLE                         R5 K16 [{"assetId", "generationId"}]
       62 SETTABLEKS                       R4 R5 K12 ["assetId"]
       64 SETTABLEKS                       R0 R5 K4 ["generationId"]
       66 RETURN                           R5 1

PROTO_104:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["ExportMeshToGlbAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_105:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 NAMECALL                         R4 R4 K0 ["GetUserId"]
        5 CALL                             R4 1 -1
        6 NAMECALL                         R1 R1 K1 ["ExportInstanceToGlbAsync"]
        8 CALL                             R1 -1 -1
        9 RETURN                           R1 -1

PROTO_106:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["LoadModelFromUrlAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_107:
        0 GETIMPORT                        R2 K3 [Enum.AssetCreatorType.User]
        2 GETUPVAL                         R3 0
        3 NAMECALL                         R3 R3 K4 ["GetUserId"]
        5 CALL                             R3 1 1
        6 GETIMPORT                        R4 K6 [game]
        8 GETTABLEKS                       R4 R4 K7 ["CreatorType"]
       10 GETIMPORT                        R5 K9 [Enum.CreatorType.Group]
       12 JUMPIFNOTEQ                      R4 R5 ; [+14]
       14 GETIMPORT                        R4 K6 [game]
       16 GETTABLEKS                       R4 R4 K10 ["CreatorId"]
       18 LOADN                            R5 0
       19 JUMPIFNOTLT                      R5 R4 ; [+7]
       21 GETIMPORT                        R2 K11 [Enum.AssetCreatorType.Group]
       23 GETIMPORT                        R4 K6 [game]
       25 GETTABLEKS                       R3 R4 K10 ["CreatorId"]
       27 GETUPVAL                         R4 1
       28 GETTABLEKS                       R4 R4 K12 ["GenerationUtils"]
       30 GETTABLEKS                       R4 R4 K13 ["cloneAsArchivable"]
       32 MOVE                             R5 R0
       33 CALL                             R4 1 1
       34 FASTCALL2K                       ASSERT R4 K14 ; [+5]
       36 MOVE                             R6 R4
       37 LOADK                            R7 K14 ["Failed to clone instance for asset publish"]
       38 GETIMPORT                        R5 K16 [assert]
       40 CALL                             R5 2 0
       41 GETUPVAL                         R5 2
       42 NEWTABLE                         R7 0 1
       44 MOVE                             R8 R4
       45 SETLIST                          R7 R8 1 [1]
       47 NAMECALL                         R5 R5 K17 ["SerializeInstances"]
       49 CALL                             R5 2 1
       50 NAMECALL                         R6 R4 K18 ["Destroy"]
       52 CALL                             R6 1 0
       53 GETUPVAL                         R6 3
       54 MOVE                             R8 R5
       55 DUPTABLE                         R9 K30 [{["AssetType"] = "Model", ["AssetName"], ["Description"], ["AssetId"] = 0, ["CreatorId"], ["CreatorType"], ["ContentType"] = "model/x-rbxm", ["Token"] = "", ["AdditionalParameters"]}]
       56 ORK                              R10 R1 K31 ["Gen3d texture source"]
       57 SETTABLEKS                       R10 R9 K21 ["AssetName"]
       59 ORK                              R10 R1 K31 ["Gen3d texture source"]
       60 SETTABLEKS                       R10 R9 K22 ["Description"]
       62 SETTABLEKS                       R3 R9 K10 ["CreatorId"]
       64 SETTABLEKS                       R2 R9 K7 ["CreatorType"]
       66 DUPTABLE                         R10 K34 [{["PublishAsPackage"] = False}]
       67 SETTABLEKS                       R10 R9 K29 ["AdditionalParameters"]
       69 NAMECALL                         R6 R6 K35 ["CreateAssetOrAssetVersionAndPollAssetWithTelemetryAsyncWithAddParam"]
       71 CALL                             R6 3 1
       72 GETTABLEKS                       R7 R6 K23 ["AssetId"]
       74 RETURN                           R7 1

PROTO_108:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["PostAsyncFullUrl"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_109:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["AssetPermissionOps"]
        3 GETTABLEKS                       R1 R1 K1 ["createChecker"]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["APIS_URL"]
        8 DUPCLOSURE                       R3 K3 [PROTO_108]
        9 CAPTURE                          UPVAL U2
       10 GETUPVAL                         R4 3
       11 NAMECALL                         R4 R4 K4 ["GetUserId"]
       13 CALL                             R4 1 1
       14 GETIMPORT                        R5 K6 [game]
       16 GETTABLEKS                       R5 R5 K7 ["GameId"]
       18 CALL                             R1 4 1
       19 MOVE                             R2 R1
       20 MOVE                             R3 R0
       21 CALL                             R2 1 -1
       22 RETURN                           R2 -1

PROTO_110:
        0 GETTABLEKS                       R2 R0 K0 ["tools"]
        2 GETTABLEKS                       R2 R2 K1 ["meshGen"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R1
        6 SETTABLEKS                       R3 R2 K2 ["activateScaleTool"]
        8 NEWCLOSURE                       R3 P1
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U4
       14 SETTABLEKS                       R3 R2 K3 ["publishModelAsync"]
       16 GETUPVAL                         R3 5
       17 GETTABLEKS                       R3 R3 K4 ["Guest"]
       19 GETTABLEKS                       R3 R3 K5 ["LoadAssetHandlers"]
       21 GETTABLEKS                       R3 R3 K6 ["getRobloxScriptHandler"]
       23 GETIMPORT                        R4 K8 [game]
       25 CALL                             R3 1 1
       26 SETTABLEKS                       R3 R2 K9 ["loadAssetAsync"]
       28 DUPCLOSURE                       R3 K10 [PROTO_104]
       29 CAPTURE                          UPVAL U6
       30 SETTABLEKS                       R3 R2 K11 ["exportMeshToGlbAsync"]
       32 DUPCLOSURE                       R3 K12 [PROTO_105]
       33 CAPTURE                          UPVAL U6
       34 CAPTURE                          UPVAL U7
       35 SETTABLEKS                       R3 R2 K13 ["exportInstanceToGlbAsync"]
       37 DUPCLOSURE                       R3 K14 [PROTO_106]
       38 CAPTURE                          UPVAL U6
       39 SETTABLEKS                       R3 R2 K15 ["loadModelFromUrlAsync"]
       41 DUPCLOSURE                       R3 K16 [PROTO_107]
       42 CAPTURE                          UPVAL U7
       43 CAPTURE                          UPVAL U8
       44 CAPTURE                          UPVAL U9
       45 CAPTURE                          UPVAL U10
       46 SETTABLEKS                       R3 R2 K17 ["publishInstanceAsAssetAsync"]
       48 DUPCLOSURE                       R3 K18 [PROTO_109]
       49 CAPTURE                          UPVAL U8
       50 CAPTURE                          UPVAL U11
       51 CAPTURE                          UPVAL U12
       52 CAPTURE                          UPVAL U7
       53 SETTABLEKS                       R3 R2 K19 ["checkAssetPermissionsAsync"]
       55 RETURN                           R0 0

PROTO_111:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetSelectedRibbonTool"]
        3 CALL                             R0 1 1
        4 GETIMPORT                        R1 K4 [Enum.RibbonTool.Scale]
        6 JUMPIFEQ                         R0 R1 ; [+10]
        8 GETUPVAL                         R0 0
        9 GETIMPORT                        R2 K4 [Enum.RibbonTool.Scale]
       11 GETIMPORT                        R3 K7 [UDim2.new]
       13 CALL                             R3 0 -1
       14 NAMECALL                         R0 R0 K8 ["SelectRibbonTool"]
       16 CALL                             R0 -1 0
       17 RETURN                           R0 0

PROTO_112:
        0 GETTABLEKS                       R2 R0 K0 ["tools"]
        2 GETTABLEKS                       R2 R2 K1 ["layoutGen"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R1
        6 SETTABLEKS                       R3 R2 K2 ["activateScaleTool"]
        8 RETURN                           R0 0

PROTO_113:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["PublishMediator"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_114:
        0 GETIMPORT                        R1 K3 [Enum.PlacePublishType.Publish]
        2 JUMPIFEQ                         R0 R1 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K4 ["Features"]
        8 GETTABLEKS                       R1 R1 K5 ["Gen3dUtils"]
       10 GETTABLEKS                       R1 R1 K6 ["Gen3DAssetTracking"]
       12 GETTABLEKS                       R1 R1 K7 ["reportPublishedAssets"]
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K8 ["EventLogger"]
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_115:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantGen3DAssetPublishTracking"]
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R0 0
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R1
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R2 K2 [pcall]
       10 CALL                             R2 1 2
       11 JUMPIFNOT                        R2 ; [+1]
       12 JUMPIF                           R3 ; [+1]
       13 RETURN                           R0 0
       14 GETTABLEKS                       R4 R3 K3 ["OperationInProgressChanged"]
       16 NEWCLOSURE                       R6 P1
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          VAL R0
       19 NAMECALL                         R4 R4 K4 ["Connect"]
       21 CALL                             R4 2 0
       22 RETURN                           R0 0

PROTO_116:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantInventorySearchRawBodyFallback"]
        3 JUMPIF                           R1 ; [+2]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["decodeValidationFailureBody"]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 -1
       11 RETURN                           R1 -1

PROTO_117:
        0 DUPTABLE                         R0 K4 [{"userId", "gameId", "creatorType", "creatorId"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K5 ["getUserId"]
        4 CALL                             R2 0 -1
        5 FASTCALL                         TOSTRING ; [+2]
        6 GETIMPORT                        R1 K7 [tostring]
        8 CALL                             R1 -1 1
        9 SETTABLEKS                       R1 R0 K0 ["userId"]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K8 ["getGameId"]
       14 CALL                             R1 0 1
       15 SETTABLEKS                       R1 R0 K1 ["gameId"]
       17 GETIMPORT                        R1 K10 [game]
       19 GETTABLEKS                       R1 R1 K11 ["CreatorType"]
       21 SETTABLEKS                       R1 R0 K2 ["creatorType"]
       23 GETIMPORT                        R1 K10 [game]
       25 GETTABLEKS                       R1 R1 K12 ["CreatorId"]
       27 SETTABLEKS                       R1 R0 K3 ["creatorId"]
       29 RETURN                           R0 1

PROTO_118:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CreatorInventory"]
        3 GETTABLEKS                       R0 R0 K1 ["getSearchCreatorInventoryItemsAsync"]
        5 DUPTABLE                         R1 K6 [{"query", "filter", "maxPageSize", "pageToken"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["query"]
        9 GETUPVAL                         R2 2
       10 SETTABLEKS                       R2 R1 K3 ["filter"]
       12 GETUPVAL                         R2 3
       13 SETTABLEKS                       R2 R1 K4 ["maxPageSize"]
       15 GETUPVAL                         R2 4
       16 SETTABLEKS                       R2 R1 K5 ["pageToken"]
       18 CALL                             R0 1 -1
       19 RETURN                           R0 -1

PROTO_119:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R7 R2 K0 ["Type"]
        3 GETTABLE                         R5 R6 R7
        4 LOADK                            R8 K1 ["Invalid inventory source type: %*"]
        5 GETTABLEKS                       R10 R2 K0 ["Type"]
        7 NAMECALL                         R8 R8 K2 ["format"]
        9 CALL                             R8 2 1
       10 FASTCALL2                        ASSERT R5 R8 ; [+4]
       12 MOVE                             R7 R5
       13 GETIMPORT                        R6 K4 [assert]
       15 CALL                             R6 2 0
       16 GETIMPORT                        R6 K7 [table.create]
       18 LOADN                            R7 2
       19 CALL                             R6 1 1
       20 JUMPIFNOT                        R1 ; [+11]
       21 LOADK                            R9 K8 ["assetTypes=%*"]
       22 MOVE                             R11 R1
       23 NAMECALL                         R9 R9 K2 ["format"]
       25 CALL                             R9 2 1
       26 FASTCALL2                        TABLE_INSERT R6 R9 ; [+4]
       28 MOVE                             R8 R6
       29 GETIMPORT                        R7 K10 [table.insert]
       31 CALL                             R7 2 0
       32 LOADK                            R9 K11 ["%*=%*"]
       33 MOVE                             R11 R5
       34 GETTABLEKS                       R12 R2 K12 ["Id"]
       36 NAMECALL                         R9 R9 K2 ["format"]
       38 CALL                             R9 3 1
       39 FASTCALL2                        TABLE_INSERT R6 R9 ; [+4]
       41 MOVE                             R8 R6
       42 GETIMPORT                        R7 K10 [table.insert]
       44 CALL                             R7 2 0
       45 GETIMPORT                        R7 K14 [table.concat]
       47 MOVE                             R8 R6
       48 LOADK                            R9 K15 [";"]
       49 CALL                             R7 2 1
       50 GETUPVAL                         R8 1
       51 GETTABLEKS                       R8 R8 K16 ["callWithOptions"]
       53 NEWCLOSURE                       R9 P0
       54 CAPTURE                          UPVAL U2
       55 CAPTURE                          VAL R0
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R3
       58 CAPTURE                          VAL R4
       59 NEWTABLE                         R10 0 0
       61 CALL                             R8 2 1
       62 GETTABLEKS                       R9 R8 K17 ["success"]
       64 JUMPIF                           R9 ; [+19]
       65 GETUPVAL                         R10 3
       66 GETTABLEKS                       R10 R10 K18 ["FFlagAssistantInventorySearchRawBodyFallback"]
       68 JUMPIF                           R10 ; [+2]
       69 LOADNIL                          R9
       70 JUMP                             ; [+5]
       71 GETUPVAL                         R9 1
       72 GETTABLEKS                       R9 R9 K19 ["decodeValidationFailureBody"]
       74 MOVE                             R10 R8
       75 CALL                             R9 1 1
       76 JUMPIFNOT                        R9 ; [+1]
       77 RETURN                           R9 1
       78 GETUPVAL                         R10 1
       79 GETTABLEKS                       R10 R10 K20 ["throwError"]
       81 MOVE                             R11 R8
       82 CALL                             R10 1 -1
       83 RETURN                           R10 -1
       84 GETTABLEKS                       R9 R8 K21 ["data"]
       86 RETURN                           R9 1

PROTO_120:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Groups"]
        3 GETTABLEKS                       R0 R0 K1 ["getListGroupsAsync"]
        5 DUPTABLE                         R1 K3 [{"surface"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["surface"]
        9 CALL                             R0 1 -1
       10 RETURN                           R0 -1

PROTO_121:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+6]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K2 ["throwError"]
       15 MOVE                             R3 R1
       16 CALL                             R2 1 -1
       17 RETURN                           R2 -1
       18 GETTABLEKS                       R2 R1 K3 ["data"]
       20 GETTABLEKS                       R2 R2 K4 ["groups"]
       22 GETIMPORT                        R3 K7 [table.create]
       24 LENGTH                           R4 R2
       25 CALL                             R3 1 1
       26 MOVE                             R4 R2
       27 LOADNIL                          R5
       28 LOADNIL                          R6
       29 FORGPREP                         R4
       30 DUPTABLE                         R11 K10 [{"id", "name"}]
       31 GETTABLEKS                       R12 R8 K8 ["id"]
       33 SETTABLEKS                       R12 R11 K8 ["id"]
       35 GETTABLEKS                       R12 R8 K9 ["name"]
       37 SETTABLEKS                       R12 R11 K9 ["name"]
       39 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       41 MOVE                             R10 R3
       42 GETIMPORT                        R9 K12 [table.insert]
       44 CALL                             R9 2 0
       45 FORGLOOP                         R4 2 ; [-16]
       47 DUPTABLE                         R4 K13 [{"groups"}]
       48 SETTABLEKS                       R3 R4 K4 ["groups"]
       50 RETURN                           R4 1

PROTO_122:
        0 DUPTABLE                         R1 K13 [{"searchCategoryType", "query", "maxPageSize", "sortDirection", "sortCategory", "includeOnlyVerifiedCreators", "minPriceCents", "maxPriceCents", "facets", "tags", "searchView", "audioSearchFilters", "modelSearchFilters"}]
        1 GETTABLEKS                       R2 R0 K0 ["searchCategoryType"]
        3 SETTABLEKS                       R2 R1 K0 ["searchCategoryType"]
        5 GETTABLEKS                       R2 R0 K1 ["query"]
        7 SETTABLEKS                       R2 R1 K1 ["query"]
        9 GETTABLEKS                       R2 R0 K2 ["maxPageSize"]
       11 SETTABLEKS                       R2 R1 K2 ["maxPageSize"]
       13 GETTABLEKS                       R2 R0 K3 ["sortDirection"]
       15 SETTABLEKS                       R2 R1 K3 ["sortDirection"]
       17 GETTABLEKS                       R2 R0 K4 ["sortCategory"]
       19 SETTABLEKS                       R2 R1 K4 ["sortCategory"]
       21 GETTABLEKS                       R2 R0 K5 ["includeOnlyVerifiedCreators"]
       23 SETTABLEKS                       R2 R1 K5 ["includeOnlyVerifiedCreators"]
       25 GETTABLEKS                       R2 R0 K6 ["minPriceCents"]
       27 SETTABLEKS                       R2 R1 K6 ["minPriceCents"]
       29 GETTABLEKS                       R2 R0 K7 ["maxPriceCents"]
       31 SETTABLEKS                       R2 R1 K7 ["maxPriceCents"]
       33 GETTABLEKS                       R2 R0 K8 ["facets"]
       35 SETTABLEKS                       R2 R1 K8 ["facets"]
       37 GETTABLEKS                       R2 R0 K9 ["tags"]
       39 SETTABLEKS                       R2 R1 K9 ["tags"]
       41 GETTABLEKS                       R2 R0 K10 ["searchView"]
       43 SETTABLEKS                       R2 R1 K10 ["searchView"]
       45 GETTABLEKS                       R3 R0 K11 ["audioSearchFilters"]
       47 JUMPIFNOT                        R3 ; [+14]
       48 DUPTABLE                         R2 K16 [{"minDurationSeconds", "maxDurationSeconds"}]
       49 GETTABLEKS                       R3 R0 K11 ["audioSearchFilters"]
       51 GETTABLEKS                       R3 R3 K14 ["minDurationSeconds"]
       53 SETTABLEKS                       R3 R2 K14 ["minDurationSeconds"]
       55 GETTABLEKS                       R3 R0 K11 ["audioSearchFilters"]
       57 GETTABLEKS                       R3 R3 K15 ["maxDurationSeconds"]
       59 SETTABLEKS                       R3 R2 K15 ["maxDurationSeconds"]
       61 JUMP                             ; [+1]
       62 LOADNIL                          R2
       63 SETTABLEKS                       R2 R1 K11 ["audioSearchFilters"]
       65 GETTABLEKS                       R3 R0 K12 ["modelSearchFilters"]
       67 JUMPIFNOT                        R3 ; [+8]
       68 DUPTABLE                         R2 K18 [{"includedSubTypes"}]
       69 GETTABLEKS                       R3 R0 K12 ["modelSearchFilters"]
       71 GETTABLEKS                       R3 R3 K17 ["includedSubTypes"]
       73 SETTABLEKS                       R3 R2 K17 ["includedSubTypes"]
       75 JUMP                             ; [+1]
       76 LOADNIL                          R2
       77 SETTABLEKS                       R2 R1 K12 ["modelSearchFilters"]
       79 LOADK                            R2 K19 ["%*/toolbox-service/v2/assets:search"]
       80 GETUPVAL                         R4 0
       81 GETTABLEKS                       R4 R4 K20 ["APIS_URL"]
       83 NAMECALL                         R2 R2 K21 ["format"]
       85 CALL                             R2 2 1
       86 GETUPVAL                         R3 1
       87 MOVE                             R5 R2
       88 GETUPVAL                         R6 2
       89 MOVE                             R8 R1
       90 NAMECALL                         R6 R6 K22 ["JSONEncode"]
       92 CALL                             R6 2 -1
       93 NAMECALL                         R3 R3 K23 ["PostAsyncFullUrl"]
       95 CALL                             R3 -1 1
       96 GETUPVAL                         R4 2
       97 MOVE                             R6 R3
       98 NAMECALL                         R4 R4 K24 ["JSONDecode"]
      100 CALL                             R4 2 1
      101 DUPTABLE                         R5 K27 [{"creatorStoreAssets", "queryFacets"}]
      102 GETTABLEKS                       R6 R4 K25 ["creatorStoreAssets"]
      104 SETTABLEKS                       R6 R5 K25 ["creatorStoreAssets"]
      106 GETTABLEKS                       R7 R4 K26 ["queryFacets"]
      108 JUMPIFNOT                        R7 ; [+8]
      109 DUPTABLE                         R6 K29 [{"availableFacets"}]
      110 GETTABLEKS                       R7 R4 K26 ["queryFacets"]
      112 GETTABLEKS                       R7 R7 K28 ["availableFacets"]
      114 SETTABLEKS                       R7 R6 K28 ["availableFacets"]
      116 JUMP                             ; [+1]
      117 LOADNIL                          R6
      118 SETTABLEKS                       R6 R5 K26 ["queryFacets"]
      120 RETURN                           R5 1

PROTO_123:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["THUMBNAILS_URL"]
        3 RETURN                           R0 1

PROTO_124:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CREATOR_HUB_URL"]
        3 RETURN                           R0 1

PROTO_125:
        0 GETTABLEKS                       R1 R0 K0 ["tools"]
        2 GETTABLEKS                       R1 R1 K1 ["assetSearch"]
        4 DUPTABLE                         R2 K8 [{["User"] = "userids", ["Group"] = "groupids", ["Universe"] = "universeids"}]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R0
        7 SETTABLEKS                       R3 R1 K9 ["getStudioIdentity"]
        9 NEWCLOSURE                       R3 P1
       10 CAPTURE                          VAL R2
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U2
       14 SETTABLEKS                       R3 R1 K10 ["searchCreatorInventoryAsync"]
       16 DUPCLOSURE                       R3 K11 [PROTO_121]
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          UPVAL U3
       19 SETTABLEKS                       R3 R1 K12 ["fetchUserGroupsAsync"]
       21 DUPCLOSURE                       R3 K13 [PROTO_122]
       22 CAPTURE                          UPVAL U4
       23 CAPTURE                          UPVAL U5
       24 CAPTURE                          UPVAL U6
       25 SETTABLEKS                       R3 R1 K14 ["searchCreatorStoreAssetsAsync"]
       27 DUPCLOSURE                       R3 K15 [PROTO_123]
       28 CAPTURE                          UPVAL U4
       29 SETTABLEKS                       R3 R1 K16 ["getThumbnailsUrl"]
       31 DUPCLOSURE                       R3 K17 [PROTO_124]
       32 CAPTURE                          UPVAL U4
       33 SETTABLEKS                       R3 R1 K18 ["getCreatorHubUrl"]
       35 RETURN                           R0 0

PROTO_126:
        0 GETIMPORT                        R1 K1 [game]
        2 MOVE                             R3 R0
        3 NAMECALL                         R1 R1 K2 ["GetObjects"]
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_127:
        0 GETIMPORT                        R1 K2 [table.concat]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 [","]
        4 CALL                             R1 2 1
        5 LOADK                            R2 K4 ["%*/toolbox-service/v1/items/details?assetIds=%*"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K5 ["APIS_URL"]
        9 MOVE                             R5 R1
       10 NAMECALL                         R2 R2 K6 ["format"]
       12 CALL                             R2 3 1
       13 GETUPVAL                         R3 1
       14 MOVE                             R5 R2
       15 NAMECALL                         R3 R3 K7 ["GetAsyncFullUrl"]
       17 CALL                             R3 2 1
       18 GETUPVAL                         R4 2
       19 MOVE                             R6 R3
       20 NAMECALL                         R4 R4 K8 ["JSONDecode"]
       22 CALL                             R4 2 1
       23 NEWTABLE                         R5 0 0
       25 GETTABLEKS                       R6 R4 K9 ["data"]
       27 JUMPIFNOT                        R6 ; [+39]
       28 MOVE                             R7 R6
       29 LOADNIL                          R8
       30 LOADNIL                          R9
       31 FORGPREP                         R7
       32 GETTABLEKS                       R12 R11 K10 ["asset"]
       34 JUMPIFNOT                        R12 ; [+30]
       35 DUPTABLE                         R15 K11 [{"asset"}]
       36 DUPTABLE                         R16 K17 [{"id", "name", "typeId", "assetSubTypes", "capabilities"}]
       37 GETTABLEKS                       R17 R12 K12 ["id"]
       39 SETTABLEKS                       R17 R16 K12 ["id"]
       41 GETTABLEKS                       R17 R12 K13 ["name"]
       43 SETTABLEKS                       R17 R16 K13 ["name"]
       45 GETTABLEKS                       R17 R12 K14 ["typeId"]
       47 SETTABLEKS                       R17 R16 K14 ["typeId"]
       49 GETTABLEKS                       R17 R12 K15 ["assetSubTypes"]
       51 SETTABLEKS                       R17 R16 K15 ["assetSubTypes"]
       53 GETTABLEKS                       R17 R12 K16 ["capabilities"]
       55 SETTABLEKS                       R17 R16 K16 ["capabilities"]
       57 SETTABLEKS                       R16 R15 K10 ["asset"]
       59 FASTCALL2                        TABLE_INSERT R5 R15 ; [+4]
       61 MOVE                             R14 R5
       62 GETIMPORT                        R13 K19 [table.insert]
       64 CALL                             R13 2 0
       65 FORGLOOP                         R7 2 ; [-34]
       67 DUPTABLE                         R7 K20 [{"data"}]
       68 SETTABLEKS                       R5 R7 K9 ["data"]
       70 RETURN                           R7 1

PROTO_128:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["LoadPackageAssetAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_129:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetAudioApiByDefault"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_130:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 MOVE                             R6 R1
        3 MOVE                             R7 R2
        4 NAMECALL                         R3 R3 K0 ["InsertAsset"]
        6 CALL                             R3 4 -1
        7 RETURN                           R3 -1

PROTO_131:
        0 SETTABLEKS                       R0 R1 K0 ["SourceAssetId"]
        2 LOADK                            R4 K1 ["Folder"]
        3 NAMECALL                         R2 R1 K2 ["IsA"]
        5 CALL                             R2 2 1
        6 JUMPIFNOT                        R2 ; [+13]
        7 NAMECALL                         R2 R1 K3 ["GetChildren"]
        9 CALL                             R2 1 3
       10 FORGPREP                         R2
       11 LOADK                            R9 K4 ["Model"]
       12 NAMECALL                         R7 R6 K2 ["IsA"]
       14 CALL                             R7 2 1
       15 JUMPIFNOT                        R7 ; [+2]
       16 SETTABLEKS                       R0 R6 K0 ["SourceAssetId"]
       18 FORGLOOP                         R2 2 ; [-8]
       20 RETURN                           R0 0

PROTO_132:
        0 GETTABLEKS                       R1 R0 K0 ["tools"]
        2 GETTABLEKS                       R1 R1 K1 ["assetInsert"]
        4 DUPCLOSURE                       R2 K2 [PROTO_126]
        5 SETTABLEKS                       R2 R1 K3 ["getObjects"]
        7 DUPCLOSURE                       R2 K4 [PROTO_127]
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 SETTABLEKS                       R2 R1 K5 ["getItemDetailsAsync"]
       13 DUPCLOSURE                       R2 K6 [PROTO_128]
       14 CAPTURE                          UPVAL U3
       15 SETTABLEKS                       R2 R1 K7 ["loadPackageAssetAsync"]
       17 DUPCLOSURE                       R2 K8 [PROTO_129]
       18 CAPTURE                          UPVAL U4
       19 SETTABLEKS                       R2 R1 K9 ["getAudioApiByDefault"]
       21 DUPCLOSURE                       R2 K10 [PROTO_130]
       22 CAPTURE                          UPVAL U4
       23 SETTABLEKS                       R2 R1 K11 ["insertAudioAsset"]
       25 DUPCLOSURE                       R2 K12 [PROTO_131]
       26 SETTABLEKS                       R2 R1 K13 ["assignSourceAssetId"]
       28 RETURN                           R0 0

PROTO_133:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETIMPORT                        R1 K2 [string.gsub]
        3 MOVE                             R2 R0
        4 LOADK                            R3 K3 ["Z$"]
        5 LOADK                            R4 K4 [""]
        6 CALL                             R1 3 1
        7 RETURN                           R1 1
        8 LOADNIL                          R1
        9 RETURN                           R1 1

PROTO_134:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R5 R0
        3 NAMECALL                         R3 R3 K0 ["GetAsyncFullUrl"]
        5 CALL                             R3 2 -1
        6 NAMECALL                         R1 R1 K1 ["JSONDecode"]
        8 CALL                             R1 -1 -1
        9 RETURN                           R1 -1

PROTO_135:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StartPageService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_136:
        0 NEWTABLE                         R0 0 0
        2 GETIMPORT                        R4 K1 [game]
        4 LOADK                            R6 K2 ["StartPageService"]
        5 NAMECALL                         R4 R4 K3 ["GetService"]
        7 CALL                             R4 2 1
        8 NAMECALL                         R4 R4 K4 ["getRecentAPIGamesFromRegistry"]
       10 CALL                             R4 1 1
       11 MOVE                             R1 R4
       12 JUMPIF                           R1 ; [+2]
       13 NEWTABLE                         R1 0 0
       15 LOADNIL                          R2
       16 LOADNIL                          R3
       17 FORGPREP                         R1
       18 DUPTABLE                         R8 K8 [{"name", "universeId", "lastOpened"}]
       19 GETTABLEKS                       R9 R5 K9 ["Name"]
       21 SETTABLEKS                       R9 R8 K5 ["name"]
       23 GETTABLEKS                       R10 R5 K10 ["Id"]
       25 FASTCALL1                        TONUMBER R10 ; [+2]
       26 GETIMPORT                        R9 K12 [tonumber]
       28 CALL                             R9 1 1
       29 SETTABLEKS                       R9 R8 K6 ["universeId"]
       31 GETTABLEKS                       R10 R5 K13 ["LastViewed"]
       33 JUMPIFNOT                        R10 ; [+8]
       34 GETIMPORT                        R11 K16 [string.gsub]
       36 MOVE                             R12 R10
       37 LOADK                            R13 K17 ["Z$"]
       38 LOADK                            R14 K18 [""]
       39 CALL                             R11 3 1
       40 MOVE                             R9 R11
       41 JUMP                             ; [+1]
       42 LOADNIL                          R9
       43 SETTABLEKS                       R9 R8 K7 ["lastOpened"]
       45 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       47 MOVE                             R7 R0
       48 GETIMPORT                        R6 K21 [table.insert]
       50 CALL                             R6 2 0
       51 FORGLOOP                         R1 2 ; [-34]
       53 RETURN                           R0 1

PROTO_137:
        0 NEWTABLE                         R0 0 0
        2 GETIMPORT                        R4 K1 [game]
        4 LOADK                            R6 K2 ["StartPageService"]
        5 NAMECALL                         R4 R4 K3 ["GetService"]
        7 CALL                             R4 2 1
        8 NAMECALL                         R4 R4 K4 ["getLocalGamesFromRegistry"]
       10 CALL                             R4 1 1
       11 MOVE                             R1 R4
       12 JUMPIF                           R1 ; [+2]
       13 NEWTABLE                         R1 0 0
       15 LOADNIL                          R2
       16 LOADNIL                          R3
       17 FORGPREP                         R1
       18 DUPTABLE                         R8 K8 [{"name", "filePath", "lastOpened"}]
       19 GETTABLEKS                       R9 R5 K9 ["Name"]
       21 SETTABLEKS                       R9 R8 K5 ["name"]
       23 GETTABLEKS                       R9 R5 K10 ["FilePath"]
       25 SETTABLEKS                       R9 R8 K6 ["filePath"]
       27 GETTABLEKS                       R10 R5 K11 ["LastViewed"]
       29 JUMPIFNOT                        R10 ; [+8]
       30 GETIMPORT                        R11 K14 [string.gsub]
       32 MOVE                             R12 R10
       33 LOADK                            R13 K15 ["Z$"]
       34 LOADK                            R14 K16 [""]
       35 CALL                             R11 3 1
       36 MOVE                             R9 R11
       37 JUMP                             ; [+1]
       38 LOADNIL                          R9
       39 SETTABLEKS                       R9 R8 K7 ["lastOpened"]
       41 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       43 MOVE                             R7 R0
       44 GETIMPORT                        R6 K19 [table.insert]
       46 CALL                             R6 2 0
       47 FORGLOOP                         R1 2 ; [-30]
       49 RETURN                           R0 1

PROTO_138:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 LOADK                            R9 K0 ["ids=%*"]
        7 MOVE                             R11 R6
        8 NAMECALL                         R9 R9 K1 ["format"]
       10 CALL                             R9 2 1
       11 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       13 MOVE                             R8 R1
       14 GETIMPORT                        R7 K4 [table.insert]
       16 CALL                             R7 2 0
       17 FORGLOOP                         R2 2 ; [-12]
       19 LOADK                            R3 K5 ["%*v1/universes/multiget?%*"]
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K6 ["DEVELOP_URL"]
       23 GETIMPORT                        R6 K8 [table.concat]
       25 MOVE                             R7 R1
       26 LOADK                            R8 K9 ["&"]
       27 CALL                             R6 2 1
       28 NAMECALL                         R3 R3 K1 ["format"]
       30 CALL                             R3 3 1
       31 GETUPVAL                         R4 1
       32 GETUPVAL                         R6 2
       33 MOVE                             R8 R3
       34 NAMECALL                         R6 R6 K10 ["GetAsyncFullUrl"]
       36 CALL                             R6 2 -1
       37 NAMECALL                         R4 R4 K11 ["JSONDecode"]
       39 CALL                             R4 -1 1
       40 MOVE                             R2 R4
       41 NEWTABLE                         R3 0 0
       43 GETTABLEKS                       R4 R2 K12 ["data"]
       45 JUMPIF                           R4 ; [+2]
       46 NEWTABLE                         R4 0 0
       48 LOADNIL                          R5
       49 LOADNIL                          R6
       50 FORGPREP                         R4
       51 GETTABLEKS                       R9 R8 K13 ["id"]
       53 GETTABLEKS                       R10 R8 K14 ["rootPlaceId"]
       55 SETTABLE                         R10 R3 R9
       56 FORGLOOP                         R4 2 ; [-6]
       58 RETURN                           R3 1

PROTO_139:
        0 NEWTABLE                         R1 0 10
        2 LOADK                            R2 K0 ["creatorType=%*"]
        3 GETTABLEKS                       R4 R0 K1 ["creatorType"]
        5 NAMECALL                         R2 R2 K2 ["format"]
        7 CALL                             R2 2 1
        8 LOADK                            R3 K3 ["creatorTargetId=%*"]
        9 GETTABLEKS                       R5 R0 K4 ["creatorTargetId"]
       11 NAMECALL                         R3 R3 K2 ["format"]
       13 CALL                             R3 2 1
       14 LOADK                            R4 K5 ["isArchived=false"]
       15 LOADK                            R5 K6 ["isTemplates=false"]
       16 LOADK                            R6 K7 ["searchKey=Experiences"]
       17 LOADK                            R7 K8 ["surface=StudioStartPage"]
       18 LOADK                            R8 K9 ["sortParam=LastUpdated"]
       19 LOADK                            R9 K10 ["sortOrder=Desc"]
       20 LOADK                            R10 K11 ["PageIndex=%*"]
       21 GETTABLEKS                       R12 R0 K12 ["pageIndex"]
       23 NAMECALL                         R10 R10 K2 ["format"]
       25 CALL                             R10 2 1
       26 LOADK                            R11 K13 ["PageSize=%*"]
       27 GETTABLEKS                       R13 R0 K14 ["pageSize"]
       29 NAMECALL                         R11 R11 K2 ["format"]
       31 CALL                             R11 2 1
       32 SETLIST                          R1 R2 10 [1]
       34 GETTABLEKS                       R2 R0 K15 ["search"]
       36 JUMPIFNOT                        R2 ; [+20]
       37 GETTABLEKS                       R2 R0 K15 ["search"]
       39 JUMPIFEQKS                       R2 K16 [""] ; [+17]
       41 LOADK                            R4 K17 ["search=%*"]
       42 GETUPVAL                         R6 0
       43 GETTABLEKS                       R8 R0 K15 ["search"]
       45 NAMECALL                         R6 R6 K18 ["UrlEncode"]
       47 CALL                             R6 2 1
       48 NAMECALL                         R4 R4 K2 ["format"]
       50 CALL                             R4 2 1
       51 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       53 MOVE                             R3 R1
       54 GETIMPORT                        R2 K21 [table.insert]
       56 CALL                             R2 2 0
       57 LOADK                            R3 K22 ["%*universes/v1/search?%*"]
       58 GETUPVAL                         R5 1
       59 GETTABLEKS                       R5 R5 K23 ["APIS_URL"]
       61 GETIMPORT                        R6 K25 [table.concat]
       63 MOVE                             R7 R1
       64 LOADK                            R8 K26 ["&"]
       65 CALL                             R6 2 1
       66 NAMECALL                         R3 R3 K2 ["format"]
       68 CALL                             R3 3 1
       69 GETUPVAL                         R4 0
       70 GETUPVAL                         R6 2
       71 MOVE                             R8 R3
       72 NAMECALL                         R6 R6 K27 ["GetAsyncFullUrl"]
       74 CALL                             R6 2 -1
       75 NAMECALL                         R4 R4 K28 ["JSONDecode"]
       77 CALL                             R4 -1 1
       78 MOVE                             R2 R4
       79 NEWTABLE                         R3 0 0
       81 GETTABLEKS                       R4 R2 K29 ["data"]
       83 JUMPIF                           R4 ; [+2]
       84 NEWTABLE                         R4 0 0
       86 LOADNIL                          R5
       87 LOADNIL                          R6
       88 FORGPREP                         R4
       89 DUPTABLE                         R11 K35 [{"name", "universeId", "placeId", "creatorName", "updated"}]
       90 GETTABLEKS                       R12 R8 K30 ["name"]
       92 SETTABLEKS                       R12 R11 K30 ["name"]
       94 GETTABLEKS                       R12 R8 K36 ["id"]
       96 SETTABLEKS                       R12 R11 K31 ["universeId"]
       98 GETTABLEKS                       R12 R8 K37 ["rootPlaceId"]
      100 SETTABLEKS                       R12 R11 K32 ["placeId"]
      102 GETTABLEKS                       R12 R8 K33 ["creatorName"]
      104 SETTABLEKS                       R12 R11 K33 ["creatorName"]
      106 GETTABLEKS                       R12 R8 K34 ["updated"]
      108 SETTABLEKS                       R12 R11 K34 ["updated"]
      110 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
      112 MOVE                             R10 R3
      113 GETIMPORT                        R9 K21 [table.insert]
      115 CALL                             R9 2 0
      116 FORGLOOP                         R4 2 ; [-28]
      118 DUPTABLE                         R4 K40 [{"entries", "totalResults"}]
      119 SETTABLEKS                       R3 R4 K38 ["entries"]
      121 GETTABLEKS                       R5 R2 K39 ["totalResults"]
      123 JUMPIF                           R5 ; [+1]
      124 LENGTH                           R5 R3
      125 SETTABLEKS                       R5 R4 K39 ["totalResults"]
      127 RETURN                           R4 1

PROTO_140:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K0 ["tools"]
        5 GETTABLEKS                       R4 R4 K1 ["assetSearch"]
        7 GETTABLEKS                       R4 R4 K2 ["fetchUserGroupsAsync"]
        9 LOADK                            R5 K3 ["StudioStartPage"]
       10 CALL                             R4 1 1
       11 MOVE                             R1 R4
       12 GETTABLEKS                       R1 R1 K4 ["groups"]
       14 LOADNIL                          R2
       15 LOADNIL                          R3
       16 FORGPREP                         R1
       17 DUPTABLE                         R8 K7 [{"name", "groupId"}]
       18 GETTABLEKS                       R9 R5 K5 ["name"]
       20 SETTABLEKS                       R9 R8 K5 ["name"]
       22 GETTABLEKS                       R9 R5 K8 ["id"]
       24 SETTABLEKS                       R9 R8 K6 ["groupId"]
       26 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       28 MOVE                             R7 R0
       29 GETIMPORT                        R6 K11 [table.insert]
       31 CALL                             R6 2 0
       32 FORGLOOP                         R1 2 ; [-16]
       34 RETURN                           R0 1

PROTO_141:
        0 LOADK                            R1 K0 ["%*v1/gametemplates"]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K1 ["DEVELOP_URL"]
        4 NAMECALL                         R1 R1 K2 ["format"]
        6 CALL                             R1 2 1
        7 GETUPVAL                         R2 1
        8 GETUPVAL                         R4 2
        9 MOVE                             R6 R1
       10 NAMECALL                         R4 R4 K3 ["GetAsyncFullUrl"]
       12 CALL                             R4 2 -1
       13 NAMECALL                         R2 R2 K4 ["JSONDecode"]
       15 CALL                             R2 -1 1
       16 MOVE                             R0 R2
       17 NEWTABLE                         R1 0 0
       19 GETTABLEKS                       R2 R0 K5 ["data"]
       21 JUMPIF                           R2 ; [+2]
       22 NEWTABLE                         R2 0 0
       24 LOADNIL                          R3
       25 LOADNIL                          R4
       26 FORGPREP                         R2
       27 GETTABLEKS                       R7 R6 K6 ["universe"]
       29 JUMPIFNOT                        R7 ; [+32]
       30 GETTABLEKS                       R8 R7 K7 ["name"]
       32 JUMPIFNOT                        R8 ; [+29]
       33 GETTABLEKS                       R8 R7 K8 ["id"]
       35 JUMPIFNOT                        R8 ; [+26]
       36 GETTABLEKS                       R8 R7 K9 ["rootPlaceId"]
       38 JUMPIFNOT                        R8 ; [+23]
       39 DUPTABLE                         R10 K13 [{"name", "universeId", "placeId", "templateType"}]
       40 GETTABLEKS                       R11 R7 K7 ["name"]
       42 SETTABLEKS                       R11 R10 K7 ["name"]
       44 GETTABLEKS                       R11 R7 K8 ["id"]
       46 SETTABLEKS                       R11 R10 K10 ["universeId"]
       48 GETTABLEKS                       R11 R7 K9 ["rootPlaceId"]
       50 SETTABLEKS                       R11 R10 K11 ["placeId"]
       52 GETTABLEKS                       R11 R6 K14 ["gameTemplateType"]
       54 SETTABLEKS                       R11 R10 K12 ["templateType"]
       56 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       58 MOVE                             R9 R1
       59 GETIMPORT                        R8 K17 [table.insert]
       61 CALL                             R8 2 0
       62 FORGLOOP                         R2 2 ; [-36]
       64 RETURN                           R1 1

PROTO_142:
        0 NEWTABLE                         R1 0 0
        2 LOADNIL                          R2
        3 LOADN                            R5 1
        4 LOADN                            R3 20
        5 LOADN                            R4 1
        6 FORNPREP                         R3
        7 LOADK                            R6 K0 ["%*v1/universes/%*/places?limit=100&sortOrder=Asc"]
        8 GETUPVAL                         R8 0
        9 GETTABLEKS                       R8 R8 K1 ["DEVELOP_URL"]
       11 MOVE                             R9 R0
       12 NAMECALL                         R6 R6 K2 ["format"]
       14 CALL                             R6 3 1
       15 JUMPIFNOT                        R2 ; [+11]
       16 MOVE                             R7 R6
       17 LOADK                            R8 K3 ["&cursor=%*"]
       18 GETUPVAL                         R10 1
       19 MOVE                             R12 R2
       20 NAMECALL                         R10 R10 K4 ["UrlEncode"]
       22 CALL                             R10 2 1
       23 NAMECALL                         R8 R8 K2 ["format"]
       25 CALL                             R8 2 1
       26 CONCAT                           R6 R7 R8
       27 GETUPVAL                         R9 1
       28 GETUPVAL                         R11 2
       29 MOVE                             R13 R6
       30 NAMECALL                         R11 R11 K5 ["GetAsyncFullUrl"]
       32 CALL                             R11 2 -1
       33 NAMECALL                         R9 R9 K6 ["JSONDecode"]
       35 CALL                             R9 -1 1
       36 MOVE                             R7 R9
       37 GETTABLEKS                       R8 R7 K7 ["data"]
       39 JUMPIF                           R8 ; [+2]
       40 NEWTABLE                         R8 0 0
       42 LOADNIL                          R9
       43 LOADNIL                          R10
       44 FORGPREP                         R8
       45 DUPTABLE                         R15 K11 [{"name", "placeId", "universeId"}]
       46 GETTABLEKS                       R16 R12 K8 ["name"]
       48 SETTABLEKS                       R16 R15 K8 ["name"]
       50 GETTABLEKS                       R16 R12 K12 ["id"]
       52 SETTABLEKS                       R16 R15 K9 ["placeId"]
       54 GETTABLEKS                       R16 R12 K10 ["universeId"]
       56 SETTABLEKS                       R16 R15 K10 ["universeId"]
       58 FASTCALL2                        TABLE_INSERT R1 R15 ; [+4]
       60 MOVE                             R14 R1
       61 GETIMPORT                        R13 K15 [table.insert]
       63 CALL                             R13 2 0
       64 FORGLOOP                         R8 2 ; [-20]
       66 GETTABLEKS                       R2 R7 K16 ["nextPageCursor"]
       68 JUMPIFNOT                        R2 ; [+3]
       69 JUMPIFEQKS                       R2 K17 [""] ; [+2]
       71 FORNLOOP                         R3
       72 RETURN                           R1 1

PROTO_143:
        0 GETTABLEKS                       R1 R0 K0 ["tools"]
        2 GETTABLEKS                       R1 R1 K1 ["listPlace"]
        4 DUPCLOSURE                       R2 K2 [PROTO_134]
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 DUPCLOSURE                       R3 K3 [PROTO_135]
        8 DUPCLOSURE                       R4 K4 [PROTO_136]
        9 SETTABLEKS                       R4 R1 K5 ["getRecentPlaces"]
       11 DUPCLOSURE                       R4 K6 [PROTO_137]
       12 SETTABLEKS                       R4 R1 K7 ["getRecentLocalFiles"]
       14 DUPCLOSURE                       R4 K8 [PROTO_138]
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          UPVAL U1
       18 SETTABLEKS                       R4 R1 K9 ["getRootPlaceIdsAsync"]
       20 DUPCLOSURE                       R4 K10 [PROTO_139]
       21 CAPTURE                          UPVAL U0
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          UPVAL U1
       24 SETTABLEKS                       R4 R1 K11 ["searchExperiencesAsync"]
       26 NEWCLOSURE                       R4 P6
       27 CAPTURE                          VAL R0
       28 SETTABLEKS                       R4 R1 K12 ["getGroupsAsync"]
       30 DUPCLOSURE                       R4 K13 [PROTO_141]
       31 CAPTURE                          UPVAL U2
       32 CAPTURE                          UPVAL U0
       33 CAPTURE                          UPVAL U1
       34 SETTABLEKS                       R4 R1 K14 ["getTemplatesAsync"]
       36 DUPCLOSURE                       R4 K15 [PROTO_142]
       37 CAPTURE                          UPVAL U2
       38 CAPTURE                          UPVAL U0
       39 CAPTURE                          UPVAL U1
       40 SETTABLEKS                       R4 R1 K16 ["getUniversePlacesAsync"]
       42 RETURN                           R0 0

PROTO_144:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["PlaceOpener"]
        2 NAMECALL                         R2 R2 K1 ["GetPluginComponent"]
        4 CALL                             R2 2 1
        5 DUPTABLE                         R5 K3 [{"PlaceLaunchInfo"}]
        6 DUPTABLE                         R6 K6 [{"PlaceId", "UniverseId"}]
        7 SETTABLEKS                       R0 R6 K4 ["PlaceId"]
        9 SETTABLEKS                       R1 R6 K5 ["UniverseId"]
       11 SETTABLEKS                       R6 R5 K2 ["PlaceLaunchInfo"]
       13 NAMECALL                         R3 R2 K7 ["OpenPlaceAsync"]
       15 CALL                             R3 2 0
       16 RETURN                           R0 0

PROTO_145:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["PlaceOpener"]
        2 NAMECALL                         R2 R2 K1 ["GetPluginComponent"]
        4 CALL                             R2 2 1
        5 DUPTABLE                         R5 K3 [{"PlaceLaunchInfo"}]
        6 DUPTABLE                         R6 K6 [{"PlaceId", "UniverseId"}]
        7 SETTABLEKS                       R0 R6 K4 ["PlaceId"]
        9 SETTABLEKS                       R1 R6 K5 ["UniverseId"]
       11 SETTABLEKS                       R6 R5 K2 ["PlaceLaunchInfo"]
       13 LOADB                            R6 0
       14 NAMECALL                         R3 R2 K7 ["ReplacePlaceAsync"]
       16 CALL                             R3 3 0
       17 RETURN                           R0 0

PROTO_146:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["PlaceOpener"]
        2 NAMECALL                         R1 R1 K1 ["GetPluginComponent"]
        4 CALL                             R1 2 1
        5 MOVE                             R3 R0
        6 NAMECALL                         R1 R1 K2 ["OpenFileAsync"]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_147:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 LOADK                            R5 K0 ["%*universes/v1/places/%*/universe"]
        3 GETUPVAL                         R7 2
        4 GETTABLEKS                       R7 R7 K1 ["APIS_URL"]
        6 MOVE                             R8 R0
        7 NAMECALL                         R5 R5 K2 ["format"]
        9 CALL                             R5 3 1
       10 NAMECALL                         R3 R3 K3 ["GetAsyncFullUrl"]
       12 CALL                             R3 2 -1
       13 NAMECALL                         R1 R1 K4 ["JSONDecode"]
       15 CALL                             R1 -1 1
       16 GETTABLEKS                       R2 R1 K5 ["universeId"]
       18 FASTCALL1                        TYPEOF R2 ; [+3]
       19 MOVE                             R6 R2
       20 GETIMPORT                        R5 K7 [typeof]
       22 CALL                             R5 1 1
       23 JUMPIFEQKS                       R5 K8 ["number"] ; [+2]
       25 LOADB                            R4 0 +1
       26 LOADB                            R4 1
       27 LOADK                            R5 K9 ["Place %* has no experience"]
       28 MOVE                             R7 R0
       29 NAMECALL                         R5 R5 K2 ["format"]
       31 CALL                             R5 2 1
       32 FASTCALL2                        ASSERT R4 R5 ; [+3]
       34 GETIMPORT                        R3 K11 [assert]
       36 CALL                             R3 2 0
       37 RETURN                           R2 1

PROTO_148:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["PlaceCloser"]
        2 NAMECALL                         R2 R2 K1 ["GetPluginComponent"]
        4 CALL                             R2 2 1
        5 JUMPIF                           R1 ; [+7]
        6 DUPTABLE                         R5 K3 [{"Force"}]
        7 SETTABLEKS                       R0 R5 K2 ["Force"]
        9 NAMECALL                         R3 R2 K4 ["CloseAllPlacesAsync"]
       11 CALL                             R3 2 0
       12 RETURN                           R0 0
       13 NOT                              R4 R0
       14 FASTCALL2K                       ASSERT R4 K5 ; [+4]
       16 LOADK                            R5 K5 ["exitStudio can't be combined with discardUnsavedChanges"]
       17 GETIMPORT                        R3 K7 [assert]
       19 CALL                             R3 2 0
       20 GETUPVAL                         R3 0
       21 LOADK                            R5 K8 ["PlaceSessionBridge"]
       22 NAMECALL                         R3 R3 K1 ["GetPluginComponent"]
       24 CALL                             R3 2 1
       25 NAMECALL                         R4 R3 K9 ["GetFocusedSessionIdAsync"]
       27 CALL                             R4 1 1
       28 MOVE                             R6 R4
       29 JUMPIFNOT                        R6 ; [+4]
       30 JUMPIFNOTEQKS                    R4 K10 [""] ; [+2]
       32 LOADB                            R6 0 +1
       33 LOADB                            R6 1
       34 FASTCALL2K                       ASSERT R6 K11 ; [+4]
       36 LOADK                            R7 K11 ["no focused place session to close"]
       37 GETIMPORT                        R5 K7 [assert]
       39 CALL                             R5 2 0
       40 DUPTABLE                         R7 K16 [{["SessionId"], ["Force"] = False, ["PostAction"] = "CloseStudio"}]
       41 SETTABLEKS                       R4 R7 K12 ["SessionId"]
       43 NAMECALL                         R5 R2 K17 ["ClosePlaceAsync"]
       45 CALL                             R5 2 0
       46 RETURN                           R0 0

PROTO_149:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["PlaceSessionBridge"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R3 R0 K2 ["PlaceSessionStarted"]
        8 GETUPVAL                         R5 2
        9 NAMECALL                         R3 R3 K3 ["Connect"]
       11 CALL                             R3 2 -1
       12 FASTCALL                         TABLE_INSERT ; [+2]
       13 GETIMPORT                        R1 K6 [table.insert]
       15 CALL                             R1 -1 0
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R3 R0 K7 ["PlaceSessionEnded"]
       19 GETUPVAL                         R5 3
       20 NAMECALL                         R3 R3 K3 ["Connect"]
       22 CALL                             R3 2 -1
       23 FASTCALL                         TABLE_INSERT ; [+2]
       24 GETIMPORT                        R1 K6 [table.insert]
       26 CALL                             R1 -1 0
       27 RETURN                           R0 0

PROTO_150:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 RETURN                           R0 0

PROTO_151:
        0 NEWTABLE                         R2 0 0
        2 NEWCLOSURE                       R4 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R2
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R1
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R3 K1 [pcall]
       10 CALL                             R3 1 0
       11 NEWCLOSURE                       R3 P1
       12 CAPTURE                          VAL R2
       13 RETURN                           R3 1

PROTO_152:
        0 GETTABLEKS                       R2 R0 K0 ["tools"]
        2 GETTABLEKS                       R2 R2 K1 ["placeSession"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R1
        6 SETTABLEKS                       R3 R2 K2 ["openPlaceAsync"]
        8 NEWCLOSURE                       R3 P1
        9 CAPTURE                          VAL R1
       10 SETTABLEKS                       R3 R2 K3 ["replacePlaceAsync"]
       12 NEWCLOSURE                       R3 P2
       13 CAPTURE                          VAL R1
       14 SETTABLEKS                       R3 R2 K4 ["openFileAsync"]
       16 DUPCLOSURE                       R3 K5 [PROTO_147]
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          UPVAL U2
       20 SETTABLEKS                       R3 R2 K6 ["getUniverseIdAsync"]
       22 NEWCLOSURE                       R3 P4
       23 CAPTURE                          VAL R1
       24 SETTABLEKS                       R3 R2 K7 ["closePlaceAsync"]
       26 NEWCLOSURE                       R3 P5
       27 CAPTURE                          VAL R1
       28 SETTABLEKS                       R3 R2 K8 ["connectPlaceSessions"]
       30 RETURN                           R0 0

PROTO_153:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 -1
        3 RETURN                           R0 -1

PROTO_154:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetOrCreateUniqueId"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_155:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetInstanceByRfc4122String"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_156:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Utils"]
        3 GETTABLEKS                       R1 R1 K1 ["TestAutomationUtils"]
        5 GETTABLEKS                       R1 R1 K2 ["findInstanceByPath"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 JUMPIFNOTEQKNIL                  R1 ; [+3]
       11 LOADNIL                          R2
       12 RETURN                           R2 1
       13 DUPTABLE                         R2 K6 [{"uniqueId", "name", "className"}]
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K7 ["instances"]
       17 GETTABLEKS                       R3 R3 K8 ["getUniqueId"]
       19 MOVE                             R4 R1
       20 CALL                             R3 1 1
       21 SETTABLEKS                       R3 R2 K3 ["uniqueId"]
       23 GETTABLEKS                       R3 R1 K9 ["Name"]
       25 SETTABLEKS                       R3 R2 K4 ["name"]
       27 GETTABLEKS                       R3 R1 K10 ["ClassName"]
       29 SETTABLEKS                       R3 R2 K5 ["className"]
       31 RETURN                           R2 1

PROTO_157:
        0 MOVE                             R2 R1
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 MOVE                             R9 R6
        5 NAMECALL                         R7 R0 K0 ["IsA"]
        7 CALL                             R7 2 1
        8 JUMPIFNOT                        R7 ; [+2]
        9 LOADB                            R7 1
       10 RETURN                           R7 1
       11 FORGLOOP                         R2 2 ; [-8]
       13 LOADB                            R2 0
       14 RETURN                           R2 1

PROTO_158:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["shouldSelectModel"]
        3 JUMPIFNOTEQKB                    R1 TRUE ; [+3]
        5 LOADB                            R1 1
        6 RETURN                           R1 1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K1 ["isA"]
       10 JUMPIFEQKNIL                     R1 ; [+19]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K1 ["isA"]
       15 MOVE                             R3 R2
       16 LOADNIL                          R4
       17 LOADNIL                          R5
       18 FORGPREP                         R3
       19 MOVE                             R10 R7
       20 NAMECALL                         R8 R0 K2 ["IsA"]
       22 CALL                             R8 2 1
       23 JUMPIFNOT                        R8 ; [+2]
       24 LOADB                            R1 1
       25 RETURN                           R1 1
       26 FORGLOOP                         R3 2 ; [-8]
       28 LOADB                            R1 0
       29 RETURN                           R1 1
       30 LOADB                            R1 1
       31 RETURN                           R1 1

PROTO_159:
        0 GETUPVAL                         R2 0
        1 FASTCALL2K                       ASSERT R2 K0 ; [+4]
        3 LOADK                            R3 K0 ["Instance picker component not found. Cannot pick instance."]
        4 GETIMPORT                        R1 K2 [assert]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K3 ["pickInstanceAsync"]
       10 DUPTABLE                         R2 K5 [{"filter"}]
       11 NEWCLOSURE                       R3 P0
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R3 R2 K4 ["filter"]
       15 CALL                             R1 1 1
       16 JUMPIF                           R1 ; [+2]
       17 LOADNIL                          R2
       18 RETURN                           R2 1
       19 GETTABLEKS                       R2 R0 K6 ["shouldSelectModel"]
       21 JUMPIFNOTEQKB                    R2 TRUE ; [+18]
       23 LOADNIL                          R2
       24 MOVE                             R3 R1
       25 JUMPIFNOT                        R3 ; [+9]
       26 GETTABLEKS                       R4 R3 K7 ["ClassName"]
       28 JUMPIFNOTEQKS                    R4 K8 ["Model"] ; [+3]
       30 MOVE                             R2 R3
       31 JUMP                             ; [+3]
       32 GETTABLEKS                       R3 R3 K9 ["Parent"]
       34 JUMPBACK                         ; [-10]
       35 JUMPIFNOTEQKNIL                  R2 ; [+3]
       37 LOADNIL                          R4
       38 RETURN                           R4 1
       39 MOVE                             R1 R2
       40 GETUPVAL                         R2 1
       41 GETTABLEKS                       R2 R2 K10 ["instances"]
       43 GETTABLEKS                       R2 R2 K11 ["getUniqueId"]
       45 MOVE                             R3 R1
       46 CALL                             R2 1 1
       47 DUPTABLE                         R3 K15 [{"uniqueId", "name", "className"}]
       48 SETTABLEKS                       R2 R3 K12 ["uniqueId"]
       50 GETTABLEKS                       R4 R1 K16 ["Name"]
       52 SETTABLEKS                       R4 R3 K13 ["name"]
       54 GETTABLEKS                       R4 R1 K7 ["ClassName"]
       56 SETTABLEKS                       R4 R3 K14 ["className"]
       58 RETURN                           R3 1

PROTO_160:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 RETURN                           R2 1

PROTO_161:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 RETURN                           R2 1

PROTO_162:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["FOCUSED"]
        4 MOVE                             R4 R0
        5 NAMECALL                         R1 R1 K1 ["InvokeAsync"]
        7 CALL                             R1 3 -1
        8 RETURN                           R1 -1

PROTO_163:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["FOCUSED"]
        4 MOVE                             R4 R0
        5 NAMECALL                         R1 R1 K1 ["InvokeAsync"]
        7 CALL                             R1 3 -1
        8 RETURN                           R1 -1

PROTO_164:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_165:
        0 NEWCLOSURE                       R4 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R3 K1 [pcall]
        6 CALL                             R3 1 3
        7 GETTABLEKS                       R6 R2 K2 ["instances"]
        9 DUPCLOSURE                       R7 K3 [PROTO_154]
       10 CAPTURE                          UPVAL U1
       11 SETTABLEKS                       R7 R6 K4 ["getUniqueId"]
       13 GETTABLEKS                       R6 R2 K2 ["instances"]
       15 DUPCLOSURE                       R7 K5 [PROTO_155]
       16 CAPTURE                          UPVAL U1
       17 SETTABLEKS                       R7 R6 K6 ["getInstanceFromUniqueId"]
       19 NEWCLOSURE                       R6 P3
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          VAL R2
       22 DUPCLOSURE                       R7 K7 [PROTO_157]
       23 NEWCLOSURE                       R8 P5
       24 CAPTURE                          VAL R4
       25 CAPTURE                          VAL R2
       26 GETUPVAL                         R9 3
       27 GETTABLEKS                       R9 R9 K8 ["invoke"]
       29 MOVE                             R10 R1
       30 LOADK                            R11 K9 ["StudioEnvironment.instances.resolveInstanceByPathAsync"]
       31 CALL                             R9 2 1
       32 GETUPVAL                         R10 3
       33 GETTABLEKS                       R10 R10 K8 ["invoke"]
       35 MOVE                             R11 R1
       36 LOADK                            R12 K10 ["StudioEnvironment.instances.pickInstanceAsync"]
       37 CALL                             R10 2 1
       38 GETUPVAL                         R11 4
       39 GETTABLEKS                       R11 R11 K11 ["new"]
       41 CALL                             R11 0 1
       42 MOVE                             R14 R5
       43 JUMPIF                           R14 ; [+3]
       44 GETUPVAL                         R14 4
       45 GETTABLEKS                       R14 R14 K12 ["none"]
       47 NAMECALL                         R12 R11 K13 ["Add"]
       49 CALL                             R12 2 0
       50 NAMECALL                         R12 R1 K14 ["GetIdentity"]
       52 CALL                             R12 1 1
       53 GETUPVAL                         R13 5
       54 GETTABLEKS                       R13 R13 K15 ["Identity"]
       56 GETTABLEKS                       R13 R13 K16 ["Standalone"]
       58 JUMPIFEQ                         R12 R13 ; [+17]
       60 NEWCLOSURE                       R16 P6
       61 CAPTURE                          VAL R6
       62 NAMECALL                         R14 R9 K17 ["Connect"]
       64 CALL                             R14 2 -1
       65 NAMECALL                         R12 R11 K13 ["Add"]
       67 CALL                             R12 -1 0
       68 NEWCLOSURE                       R16 P7
       69 CAPTURE                          VAL R8
       70 NAMECALL                         R14 R10 K17 ["Connect"]
       72 CALL                             R14 2 -1
       73 NAMECALL                         R12 R11 K13 ["Add"]
       75 CALL                             R12 -1 0
       76 GETTABLEKS                       R12 R2 K2 ["instances"]
       78 NEWCLOSURE                       R13 P8
       79 CAPTURE                          VAL R9
       80 CAPTURE                          UPVAL U5
       81 SETTABLEKS                       R13 R12 K18 ["resolveInstanceByPathAsync"]
       83 GETTABLEKS                       R12 R2 K2 ["instances"]
       85 NEWCLOSURE                       R13 P9
       86 CAPTURE                          VAL R10
       87 CAPTURE                          UPVAL U5
       88 SETTABLEKS                       R13 R12 K19 ["pickInstanceAsync"]
       90 GETTABLEKS                       R12 R2 K20 ["Destroying"]
       92 NEWCLOSURE                       R14 P10
       93 CAPTURE                          VAL R11
       94 NAMECALL                         R12 R12 K21 ["Once"]
       96 CALL                             R12 2 0
       97 RETURN                           R0 0

PROTO_166:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["PlaceSessionContextBridge"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_167:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NAMECALL                         R1 R1 K0 ["GetPlaceIsPersistedToCloudAsync"]
        4 CALL                             R1 1 1
        5 SETTABLEKS                       R1 R0 K1 ["isPersistedToCloud"]
        7 RETURN                           R0 0

PROTO_168:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NAMECALL                         R1 R1 K0 ["GetPlaceFilePathAsync"]
        4 CALL                             R1 1 1
        5 SETTABLEKS                       R1 R0 K1 ["file"]
        7 RETURN                           R0 0

PROTO_169:
        0 DUPTABLE                         R1 K2 [{"placeId", "universeId"}]
        1 GETIMPORT                        R3 K4 [game]
        3 GETTABLEKS                       R3 R3 K5 ["PlaceId"]
        5 JUMPIFEQKN                       R3 K6 [0] ; [+6]
        7 GETIMPORT                        R2 K4 [game]
        9 GETTABLEKS                       R2 R2 K5 ["PlaceId"]
       11 JUMP                             ; [+1]
       12 LOADNIL                          R2
       13 SETTABLEKS                       R2 R1 K0 ["placeId"]
       15 GETIMPORT                        R3 K4 [game]
       17 GETTABLEKS                       R3 R3 K7 ["GameId"]
       19 JUMPIFEQKN                       R3 K6 [0] ; [+6]
       21 GETIMPORT                        R2 K4 [game]
       23 GETTABLEKS                       R2 R2 K7 ["GameId"]
       25 JUMP                             ; [+1]
       26 LOADNIL                          R2
       27 SETTABLEKS                       R2 R1 K1 ["universeId"]
       29 NEWCLOSURE                       R3 P0
       30 CAPTURE                          VAL R0
       31 FASTPCALL                        pcall 1 ; [+2]
       32 GETIMPORT                        R2 K9 [pcall]
       34 CALL                             R2 1 2
       35 JUMPIFNOT                        R2 ; [+1]
       36 JUMPIF                           R3 ; [+1]
       37 RETURN                           R1 1
       38 NEWCLOSURE                       R5 P1
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R3
       41 FASTPCALL                        pcall 1 ; [+2]
       42 GETIMPORT                        R4 K9 [pcall]
       44 CALL                             R4 1 0
       45 NEWCLOSURE                       R5 P2
       46 CAPTURE                          VAL R1
       47 CAPTURE                          VAL R3
       48 FASTPCALL                        pcall 1 ; [+2]
       49 GETIMPORT                        R4 K9 [pcall]
       51 CALL                             R4 1 0
       52 RETURN                           R1 1

PROTO_170:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 RETURN                           R0 1

PROTO_171:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_172:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Identity"]
        4 GETTABLEKS                       R2 R2 K1 ["Edit"]
        6 NAMECALL                         R0 R0 K2 ["InvokeAsync"]
        8 CALL                             R0 2 -1
        9 RETURN                           R0 -1

PROTO_173:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["invoke"]
        3 MOVE                             R4 R1
        4 LOADK                            R5 K1 ["StudioEnvironment.getPlaceSessionInfoAsync"]
        5 CALL                             R3 2 1
        6 NAMECALL                         R4 R1 K2 ["GetIdentity"]
        8 CALL                             R4 1 1
        9 GETUPVAL                         R5 1
       10 GETTABLEKS                       R5 R5 K3 ["Identity"]
       12 GETTABLEKS                       R5 R5 K4 ["Standalone"]
       14 JUMPIFEQ                         R4 R5 ; [+14]
       16 NEWCLOSURE                       R6 P0
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          VAL R0
       19 NAMECALL                         R4 R3 K5 ["Connect"]
       21 CALL                             R4 2 1
       22 GETTABLEKS                       R5 R2 K6 ["Destroying"]
       24 NEWCLOSURE                       R7 P1
       25 CAPTURE                          VAL R4
       26 NAMECALL                         R5 R5 K7 ["Once"]
       28 CALL                             R5 2 0
       29 NEWCLOSURE                       R4 P2
       30 CAPTURE                          VAL R3
       31 CAPTURE                          UPVAL U1
       32 SETTABLEKS                       R4 R2 K8 ["getPlaceSessionInfoAsync"]
       34 RETURN                           R0 0

PROTO_174:
        0 GETUPVAL                         R2 0
        1 NAMECALL                         R2 R2 K0 ["Get"]
        3 CALL                             R2 1 1
        4 NEWTABLE                         R3 0 0
        6 LOADN                            R6 1
        7 LENGTH                           R8 R2
        8 FASTCALL2                        MATH_MIN R8 R1 ; [+4]
       10 MOVE                             R9 R1
       11 GETIMPORT                        R7 K3 [math.min]
       13 CALL                             R7 2 1
       14 MOVE                             R4 R7
       15 LOADN                            R5 1
       16 FORNPREP                         R4
       17 GETTABLE                         R7 R2 R6
       18 DUPTABLE                         R10 K6 [{"fullName", "className"}]
       19 NAMECALL                         R11 R7 K7 ["GetFullName"]
       21 CALL                             R11 1 1
       22 SETTABLEKS                       R11 R10 K4 ["fullName"]
       24 GETTABLEKS                       R11 R7 K8 ["ClassName"]
       26 SETTABLEKS                       R11 R10 K5 ["className"]
       28 FASTCALL2                        TABLE_INSERT R3 R10 ; [+4]
       30 MOVE                             R9 R3
       31 GETIMPORT                        R8 K11 [table.insert]
       33 CALL                             R8 2 0
       34 FORNLOOP                         R4
       35 DUPTABLE                         R4 K15 [{"dataModelType", "total", "instances"}]
       36 GETUPVAL                         R5 1
       37 GETTABLEKS                       R5 R5 K16 ["Utils"]
       39 GETTABLEKS                       R5 R5 K17 ["DataModelType"]
       41 GETTABLEKS                       R5 R5 K18 ["getDataModelType"]
       43 CALL                             R5 0 1
       44 SETTABLEKS                       R5 R4 K12 ["dataModelType"]
       46 LENGTH                           R5 R2
       47 SETTABLEKS                       R5 R4 K13 ["total"]
       49 SETTABLEKS                       R3 R4 K14 ["instances"]
       51 RETURN                           R4 1

PROTO_175:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_176:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["FOCUSED"]
        4 GETUPVAL                         R3 2
        5 NAMECALL                         R0 R0 K1 ["InvokeAsync"]
        7 CALL                             R0 3 -1
        8 RETURN                           R0 -1

PROTO_177:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K1 [pcall]
        7 CALL                             R1 1 2
        8 JUMPIFNOT                        R1 ; [+2]
        9 MOVE                             R3 R2
       10 RETURN                           R3 1
       11 LOADNIL                          R3
       12 RETURN                           R3 1

PROTO_178:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["invoke"]
        3 MOVE                             R3 R0
        4 LOADK                            R4 K1 ["StudioEnvironment.getSelectionAsync"]
        5 CALL                             R2 2 1
        6 NAMECALL                         R3 R0 K2 ["GetIdentity"]
        8 CALL                             R3 1 1
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K3 ["Identity"]
       12 GETTABLEKS                       R4 R4 K4 ["Standalone"]
       14 JUMPIFEQ                         R3 R4 ; [+14]
       16 DUPCLOSURE                       R5 K5 [PROTO_174]
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          UPVAL U3
       19 NAMECALL                         R3 R2 K6 ["Connect"]
       21 CALL                             R3 2 1
       22 GETTABLEKS                       R4 R1 K7 ["Destroying"]
       24 NEWCLOSURE                       R6 P1
       25 CAPTURE                          VAL R3
       26 NAMECALL                         R4 R4 K8 ["Once"]
       28 CALL                             R4 2 0
       29 NEWCLOSURE                       R3 P2
       30 CAPTURE                          VAL R2
       31 CAPTURE                          UPVAL U1
       32 SETTABLEKS                       R3 R1 K9 ["getSelectionAsync"]
       34 RETURN                           R0 0

PROTO_179:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_180:
        0 LOADB                            R0 1
        1 RETURN                           R0 1

PROTO_181:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getExperimentFeatureEnabled"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["FStringAssistantDisableContextCompactionKey"]
        6 CALL                             R1 1 1
        7 NOT                              R0 R1
        8 RETURN                           R0 1

PROTO_182:
        0 GETIMPORT                        R1 K1 [game]
        2 MOVE                             R3 R0
        3 NAMECALL                         R1 R1 K2 ["GetEngineFeature"]
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_183:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AssistantExperimentation"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_184:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["CreateWebStreamClientInternal"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_185:
        0 DUPTABLE                         R2 K4 [{"Success", "StatusCode", "Headers", "Body"}]
        1 MOVE                             R3 R0
        2 JUMPIFNOT                        R3 ; [+13]
        3 LOADB                            R3 0
        4 GETTABLEKS                       R4 R1 K1 ["StatusCode"]
        6 LOADN                            R5 200
        7 JUMPIFNOTLE                      R5 R4 ; [+8]
        9 GETTABLEKS                       R4 R1 K1 ["StatusCode"]
       11 LOADN                            R5 300
       12 JUMPIFLT                         R4 R5 ; [+2]
       14 LOADB                            R3 0 +1
       15 LOADB                            R3 1
       16 SETTABLEKS                       R3 R2 K0 ["Success"]
       18 GETTABLEKS                       R3 R1 K1 ["StatusCode"]
       20 SETTABLEKS                       R3 R2 K1 ["StatusCode"]
       22 GETTABLEKS                       R3 R1 K2 ["Headers"]
       24 SETTABLEKS                       R3 R2 K2 ["Headers"]
       26 GETTABLEKS                       R3 R1 K3 ["Body"]
       28 SETTABLEKS                       R3 R2 K3 ["Body"]
       30 GETUPVAL                         R3 0
       31 MOVE                             R4 R2
       32 CALL                             R3 1 0
       33 RETURN                           R0 0

PROTO_186:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R4 P0
        2 CAPTURE                          VAL R0
        3 NAMECALL                         R2 R2 K0 ["Start"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_187:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["RequestInternal"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["new"]
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          VAL R1
       10 CALL                             R2 1 1
       11 NAMECALL                         R2 R2 K2 ["await"]
       13 CALL                             R2 1 2
       14 RETURN                           R3 1

PROTO_188:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["OpenBrowserWindow"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_189:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIF                           R1 ; [+10]
        8 GETIMPORT                        R3 K3 [warn]
       10 LOADK                            R5 K4 ["OpenUrl failed: "]
       11 FASTCALL1                        TOSTRING R2 ; [+3]
       12 MOVE                             R7 R2
       13 GETIMPORT                        R6 K6 [tostring]
       15 CALL                             R6 1 1
       16 CONCAT                           R4 R5 R6
       17 CALL                             R3 1 0
       18 RETURN                           R0 0

PROTO_190:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_191:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["Set"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_192:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 NAMECALL                         R3 R3 K0 ["OpenScriptDocumentAsync"]
        4 CALL                             R3 2 0
        5 JUMPIFNOT                        R1 ; [+20]
        6 GETUPVAL                         R3 0
        7 MOVE                             R5 R0
        8 NAMECALL                         R3 R3 K1 ["FindScriptDocument"]
       10 CALL                             R3 2 1
       11 JUMPIFNOT                        R3 ; [+14]
       12 OR                               R4 R2 R1
       13 MOVE                             R8 R4
       14 NAMECALL                         R6 R3 K3 ["GetLine"]
       16 CALL                             R6 2 1
       17 ORK                              R5 R6 K2 [""]
       18 MOVE                             R8 R1
       19 LOADN                            R9 1
       20 MOVE                             R10 R4
       21 LENGTH                           R12 R5
       22 ADDK                             R11 R12 K4 [1]
       23 NAMECALL                         R6 R3 K5 ["ForceSetSelectionAsync"]
       25 CALL                             R6 5 0
       26 RETURN                           R0 0

PROTO_193:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["destroy"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_194:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["CreateAssetOrAssetVersionAndPollAssetWithTelemetryAsyncWithAddParamErrorJson"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_195:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CreatorInventory"]
        3 GETTABLEKS                       R0 R0 K1 ["getSearchCreatorInventoryItemsAsync"]
        5 DUPTABLE                         R1 K5 [{"query", "filter", "maxPageSize"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["query"]
        9 GETUPVAL                         R2 2
       10 SETTABLEKS                       R2 R1 K3 ["filter"]
       12 GETUPVAL                         R2 3
       13 SETTABLEKS                       R2 R1 K4 ["maxPageSize"]
       15 CALL                             R0 1 -1
       16 RETURN                           R0 -1

PROTO_196:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["FFlagAssistantUseNewOpenAPIClients"]
        3 JUMPIFNOT                        R4 ; [+41]
        4 LOADK                            R4 K1 ["assetTypes=%*;userids=%*"]
        5 MOVE                             R6 R1
        6 MOVE                             R7 R2
        7 NAMECALL                         R4 R4 K2 ["format"]
        9 CALL                             R4 3 1
       10 GETUPVAL                         R5 1
       11 GETTABLEKS                       R5 R5 K3 ["callWithOptions"]
       13 NEWCLOSURE                       R6 P0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R0
       16 CAPTURE                          VAL R4
       17 CAPTURE                          VAL R3
       18 DUPTABLE                         R7 K6 [{["retryCount"] = 3}]
       19 CALL                             R5 2 1
       20 GETTABLEKS                       R6 R5 K7 ["success"]
       22 JUMPIF                           R6 ; [+19]
       23 GETUPVAL                         R7 0
       24 GETTABLEKS                       R7 R7 K8 ["FFlagAssistantInventorySearchRawBodyFallback"]
       26 JUMPIF                           R7 ; [+2]
       27 LOADNIL                          R6
       28 JUMP                             ; [+5]
       29 GETUPVAL                         R6 1
       30 GETTABLEKS                       R6 R6 K9 ["decodeValidationFailureBody"]
       32 MOVE                             R7 R5
       33 CALL                             R6 1 1
       34 JUMPIFNOT                        R6 ; [+1]
       35 RETURN                           R6 1
       36 GETUPVAL                         R7 1
       37 GETTABLEKS                       R7 R7 K10 ["throwError"]
       39 MOVE                             R8 R5
       40 CALL                             R7 1 -1
       41 RETURN                           R7 -1
       42 GETTABLEKS                       R6 R5 K11 ["data"]
       44 RETURN                           R6 1
       45 LOADK                            R4 K12 ["%*/creator-inventory-api/v1/-/creator-inventory-items:search?query=%*&filter=assetTypes=%*;userids=%*&maxPageSize=%*"]
       46 GETUPVAL                         R6 3
       47 GETTABLEKS                       R6 R6 K13 ["APIS_URL"]
       49 MOVE                             R7 R0
       50 MOVE                             R8 R1
       51 MOVE                             R9 R2
       52 MOVE                             R10 R3
       53 NAMECALL                         R4 R4 K2 ["format"]
       55 CALL                             R4 6 1
       56 GETUPVAL                         R5 4
       57 MOVE                             R7 R4
       58 LOADNIL                          R8
       59 NAMECALL                         R5 R5 K14 ["get"]
       61 CALL                             R5 3 1
       62 GETUPVAL                         R6 4
       63 MOVE                             R8 R5
       64 LOADN                            R9 3
       65 LOADB                            R10 0
       66 NAMECALL                         R6 R6 K15 ["handleRetry"]
       68 CALL                             R6 4 1
       69 GETUPVAL                         R7 4
       70 MOVE                             R9 R6
       71 NAMECALL                         R7 R7 K16 ["parseJson"]
       73 CALL                             R7 2 1
       74 NAMECALL                         R7 R7 K17 ["await"]
       76 CALL                             R7 1 1
       77 GETTABLEKS                       R8 R7 K18 ["responseBody"]
       79 RETURN                           R8 1

PROTO_197:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["HasInternalPermission"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_198:
        0 DUPCLOSURE                       R1 K0 [PROTO_197]
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K2 [pcall]
        5 CALL                             R0 1 2
        6 AND                              R2 R0 R1
        7 RETURN                           R2 1

PROTO_199:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["SystemPrompt"]
        3 GETTABLEKS                       R0 R0 K1 ["postGetSystemPromptV1SystemPromptPostAsync"]
        5 DUPTABLE                         R1 K3 [{"body"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["body"]
        9 CALL                             R0 1 -1
       10 RETURN                           R0 -1

PROTO_200:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+6]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K2 ["throwError"]
       15 MOVE                             R3 R1
       16 CALL                             R2 1 -1
       17 RETURN                           R2 -1
       18 GETTABLEKS                       R2 R1 K3 ["data"]
       20 JUMPIFEQKNIL                     R2 ; [+6]
       22 GETTABLEKS                       R3 R1 K3 ["data"]
       24 LENGTH                           R2 R3
       25 JUMPIFNOTEQKN                    R2 K4 [0] ; [+5]
       27 GETIMPORT                        R2 K6 [error]
       29 LOADK                            R3 K7 ["System prompt response contained no data"]
       30 CALL                             R2 1 0
       31 GETTABLEKS                       R2 R1 K3 ["data"]
       33 RETURN                           R2 1

PROTO_201:
        0 NEWTABLE                         R1 4 0
        2 FASTCALL1                        TYPEOF R0 ; [+3]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R2 K1 [typeof]
        6 CALL                             R2 1 1
        7 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+39]
        9 GETTABLEKS                       R3 R0 K3 ["result"]
       11 FASTCALL1                        TYPEOF R3 ; [+2]
       12 GETIMPORT                        R2 K1 [typeof]
       14 CALL                             R2 1 1
       15 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+31]
       17 GETTABLEKS                       R3 R0 K3 ["result"]
       19 GETTABLEKS                       R3 R3 K4 ["image"]
       21 FASTCALL1                        TYPEOF R3 ; [+2]
       22 GETIMPORT                        R2 K1 [typeof]
       24 CALL                             R2 1 1
       25 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+21]
       27 GETTABLEKS                       R2 R0 K3 ["result"]
       29 GETTABLEKS                       R2 R2 K4 ["image"]
       31 GETTABLEKS                       R3 R2 K5 ["presignedUrl"]
       33 SETTABLEKS                       R3 R1 K5 ["presignedUrl"]
       35 GETTABLEKS                       R3 R2 K6 ["widthPx"]
       37 SETTABLEKS                       R3 R1 K6 ["widthPx"]
       39 GETTABLEKS                       R3 R2 K7 ["heightPx"]
       41 SETTABLEKS                       R3 R1 K7 ["heightPx"]
       43 GETTABLEKS                       R3 R2 K8 ["format"]
       45 SETTABLEKS                       R3 R1 K8 ["format"]
       47 RETURN                           R1 1

PROTO_202:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ImageGeneration"]
        3 GETTABLEKS                       R0 R0 K1 ["postWorkflowEndpointGenerateImage"]
        5 DUPTABLE                         R1 K3 [{"body"}]
        6 DUPTABLE                         R2 K10 [{"textPrompt", "model", "aspectRatio", "imageAssetIds", "removeBackground", "seed"}]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K4 ["textPrompt"]
       10 SETTABLEKS                       R3 R2 K4 ["textPrompt"]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K5 ["model"]
       15 SETTABLEKS                       R3 R2 K5 ["model"]
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K6 ["aspectRatio"]
       20 SETTABLEKS                       R3 R2 K6 ["aspectRatio"]
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K7 ["imageAssetIds"]
       25 SETTABLEKS                       R3 R2 K7 ["imageAssetIds"]
       27 GETUPVAL                         R3 1
       28 GETTABLEKS                       R3 R3 K8 ["removeBackground"]
       30 SETTABLEKS                       R3 R2 K8 ["removeBackground"]
       32 GETUPVAL                         R3 1
       33 GETTABLEKS                       R3 R3 K9 ["seed"]
       35 SETTABLEKS                       R3 R2 K9 ["seed"]
       37 SETTABLEKS                       R2 R1 K2 ["body"]
       39 CALL                             R0 1 1
       40 NAMECALL                         R0 R0 K11 ["sendAsync"]
       42 CALL                             R0 1 -1
       43 RETURN                           R0 -1

PROTO_203:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["images"]
        3 JUMPIFEQKNIL                     R2 ; [+18]
        5 LOADB                            R1 0
        6 GETTABLEKS                       R3 R0 K0 ["images"]
        8 LENGTH                           R2 R3
        9 LOADN                            R3 0
       10 JUMPIFNOTLT                      R3 R2 ; [+11]
       12 GETTABLEKS                       R3 R0 K1 ["imageAssetIds"]
       14 JUMPIF                           R3 ; [+2]
       15 NEWTABLE                         R3 0 0
       17 LENGTH                           R2 R3
       18 JUMPIFEQKN                       R2 K2 [0] ; [+2]
       20 LOADB                            R1 0 +1
       21 LOADB                            R1 1
       22 JUMPIFNOT                        R1 ; [+7]
       23 DUPTABLE                         R2 K6 [{["ok"] = False, ["errorMessage"]}]
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K7 ["ImageGenerationReferenceImages"]
       27 SETTABLEKS                       R3 R2 K5 ["errorMessage"]
       29 RETURN                           R2 1
       30 GETUPVAL                         R2 1
       31 GETTABLEKS                       R2 R2 K8 ["callWithOptions"]
       33 NEWCLOSURE                       R3 P0
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          VAL R0
       36 NEWTABLE                         R4 0 0
       38 CALL                             R2 2 1
       39 GETTABLEKS                       R3 R2 K9 ["success"]
       41 JUMPIF                           R3 ; [+54]
       42 GETTABLEKS                       R4 R2 K10 ["httpDetails"]
       44 JUMPIFNOT                        R4 ; [+5]
       45 GETTABLEKS                       R3 R2 K10 ["httpDetails"]
       47 GETTABLEKS                       R3 R3 K11 ["statusCode"]
       49 JUMP                             ; [+1]
       50 LOADNIL                          R3
       51 GETTABLEKS                       R4 R2 K12 ["errorDetails"]
       53 GETTABLEKS                       R6 R4 K13 ["kind"]
       55 JUMPIFEQKS                       R6 K14 ["Network"] ; [+4]
       57 GETTABLEKS                       R5 R4 K15 ["body"]
       59 JUMP                             ; [+1]
       60 LOADNIL                          R5
       61 GETIMPORT                        R6 K17 [warn]
       63 LOADK                            R7 K18 ["[StudioEnvironment] imageGeneration.startAsync -> status=%* body=%*"]
       64 FASTCALL1                        TOSTRING R3 ; [+3]
       65 MOVE                             R10 R3
       66 GETIMPORT                        R9 K20 [tostring]
       68 CALL                             R9 1 1
       69 FASTCALL1                        TOSTRING R5 ; [+3]
       70 MOVE                             R11 R5
       71 GETIMPORT                        R10 K20 [tostring]
       73 CALL                             R10 1 1
       74 NAMECALL                         R7 R7 K21 ["format"]
       76 CALL                             R7 3 1
       77 CALL                             R6 1 0
       78 DUPTABLE                         R6 K22 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       79 SETTABLEKS                       R3 R6 K11 ["statusCode"]
       81 GETIMPORT                        R7 K24 [select]
       83 LOADN                            R8 2
       84 GETUPVAL                         R10 1
       85 GETTABLEKS                       R10 R10 K25 ["throwError"]
       87 MOVE                             R11 R2
       88 FASTPCALL                        pcall 2 ; [+2]
       89 GETIMPORT                        R9 K27 [pcall]
       91 CALL                             R9 2 -1
       92 CALL                             R7 -1 1
       93 SETTABLEKS                       R7 R6 K5 ["errorMessage"]
       95 RETURN                           R6 1
       96 DUPTABLE                         R3 K30 [{["ok"] = True, ["statusCode"], ["imageGenerationId"]}]
       97 GETTABLEKS                       R4 R2 K10 ["httpDetails"]
       99 GETTABLEKS                       R4 R4 K11 ["statusCode"]
      101 SETTABLEKS                       R4 R3 K11 ["statusCode"]
      103 GETTABLEKS                       R4 R2 K31 ["data"]
      105 GETTABLEKS                       R4 R4 K32 ["jobId"]
      107 SETTABLEKS                       R4 R3 K29 ["imageGenerationId"]
      109 RETURN                           R3 1

PROTO_204:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ImageGeneration"]
        3 GETTABLEKS                       R0 R0 K1 ["getWorkflowEndpointGetImageGenerationStatus"]
        5 DUPTABLE                         R1 K3 [{"id"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["id"]
        9 CALL                             R0 1 1
       10 NAMECALL                         R0 R0 K4 ["sendAsync"]
       12 CALL                             R0 1 -1
       13 RETURN                           R0 -1

PROTO_205:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+27]
       12 GETTABLEKS                       R3 R1 K2 ["httpDetails"]
       14 JUMPIFNOT                        R3 ; [+5]
       15 GETTABLEKS                       R2 R1 K2 ["httpDetails"]
       17 GETTABLEKS                       R2 R2 K3 ["statusCode"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R2
       21 DUPTABLE                         R3 K7 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       22 SETTABLEKS                       R2 R3 K3 ["statusCode"]
       24 GETIMPORT                        R4 K9 [select]
       26 LOADN                            R5 2
       27 GETUPVAL                         R7 0
       28 GETTABLEKS                       R7 R7 K10 ["throwError"]
       30 MOVE                             R8 R1
       31 FASTPCALL                        pcall 2 ; [+2]
       32 GETIMPORT                        R6 K12 [pcall]
       34 CALL                             R6 2 -1
       35 CALL                             R4 -1 1
       36 SETTABLEKS                       R4 R3 K6 ["errorMessage"]
       38 RETURN                           R3 1
       39 GETUPVAL                         R2 2
       40 GETTABLEKS                       R3 R1 K13 ["data"]
       42 CALL                             R2 1 1
       43 GETTABLEKS                       R3 R1 K13 ["data"]
       45 DUPTABLE                         R4 K21 [{["ok"] = True, ["statusCode"], ["status"], ["currentStage"], ["presignedUrl"], ["widthPx"], ["heightPx"], ["format"]}]
       46 GETTABLEKS                       R5 R1 K2 ["httpDetails"]
       48 GETTABLEKS                       R5 R5 K3 ["statusCode"]
       50 SETTABLEKS                       R5 R4 K3 ["statusCode"]
       52 GETTABLEKS                       R5 R3 K15 ["status"]
       54 SETTABLEKS                       R5 R4 K15 ["status"]
       56 GETTABLEKS                       R5 R1 K13 ["data"]
       58 GETTABLEKS                       R5 R5 K16 ["currentStage"]
       60 SETTABLEKS                       R5 R4 K16 ["currentStage"]
       62 GETTABLEKS                       R5 R2 K17 ["presignedUrl"]
       64 SETTABLEKS                       R5 R4 K17 ["presignedUrl"]
       66 GETTABLEKS                       R5 R2 K18 ["widthPx"]
       68 SETTABLEKS                       R5 R4 K18 ["widthPx"]
       70 GETTABLEKS                       R5 R2 K19 ["heightPx"]
       72 SETTABLEKS                       R5 R4 K19 ["heightPx"]
       74 GETTABLEKS                       R5 R2 K20 ["format"]
       76 SETTABLEKS                       R5 R4 K20 ["format"]
       78 RETURN                           R4 1

PROTO_206:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TexturePreview"]
        3 GETTABLEKS                       R0 R0 K1 ["postWorkflowEndpointGenerateTexturePreview"]
        5 DUPTABLE                         R1 K3 [{"body"}]
        6 DUPTABLE                         R2 K15 [{"assetId", "imageAssetId", "textPrompt", "n", "temperature", "controlStrength", "resolution", "cameraExtrinsic", "cameraIntrinsic", "partialResults", "previewResolution"}]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K4 ["assetId"]
       10 SETTABLEKS                       R3 R2 K4 ["assetId"]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K5 ["imageAssetId"]
       15 SETTABLEKS                       R3 R2 K5 ["imageAssetId"]
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K6 ["textPrompt"]
       20 SETTABLEKS                       R3 R2 K6 ["textPrompt"]
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K7 ["n"]
       25 SETTABLEKS                       R3 R2 K7 ["n"]
       27 GETUPVAL                         R3 1
       28 GETTABLEKS                       R3 R3 K8 ["temperature"]
       30 SETTABLEKS                       R3 R2 K8 ["temperature"]
       32 GETUPVAL                         R3 1
       33 GETTABLEKS                       R3 R3 K9 ["controlStrength"]
       35 SETTABLEKS                       R3 R2 K9 ["controlStrength"]
       37 GETUPVAL                         R3 1
       38 GETTABLEKS                       R3 R3 K10 ["resolution"]
       40 SETTABLEKS                       R3 R2 K10 ["resolution"]
       42 GETUPVAL                         R3 1
       43 GETTABLEKS                       R3 R3 K11 ["cameraExtrinsic"]
       45 SETTABLEKS                       R3 R2 K11 ["cameraExtrinsic"]
       47 GETUPVAL                         R3 1
       48 GETTABLEKS                       R3 R3 K12 ["cameraIntrinsic"]
       50 SETTABLEKS                       R3 R2 K12 ["cameraIntrinsic"]
       52 GETUPVAL                         R3 1
       53 GETTABLEKS                       R3 R3 K13 ["partialResults"]
       55 SETTABLEKS                       R3 R2 K13 ["partialResults"]
       57 GETUPVAL                         R3 1
       58 GETTABLEKS                       R3 R3 K14 ["previewResolution"]
       60 SETTABLEKS                       R3 R2 K14 ["previewResolution"]
       62 SETTABLEKS                       R2 R1 K2 ["body"]
       64 CALL                             R0 1 1
       65 NAMECALL                         R0 R0 K16 ["sendAsync"]
       67 CALL                             R0 1 -1
       68 RETURN                           R0 -1

PROTO_207:
        0 GETTABLEKS                       R1 R0 K0 ["image"]
        2 JUMPIFEQKNIL                     R1 ; [+5]
        4 GETTABLEKS                       R1 R0 K1 ["imageAssetId"]
        6 JUMPIFEQKNIL                     R1 ; [+9]
        8 GETTABLEKS                       R1 R0 K2 ["glb"]
       10 JUMPIFEQKNIL                     R1 ; [+12]
       12 GETTABLEKS                       R1 R0 K3 ["assetId"]
       14 JUMPIFNOTEQKNIL                  R1 ; [+8]
       16 DUPTABLE                         R1 K7 [{["ok"] = False, ["errorMessage"]}]
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K8 ["TexturePreviewInputs"]
       20 SETTABLEKS                       R2 R1 K6 ["errorMessage"]
       22 RETURN                           R1 1
       23 GETUPVAL                         R1 1
       24 GETTABLEKS                       R1 R1 K9 ["callWithOptions"]
       26 NEWCLOSURE                       R2 P0
       27 CAPTURE                          UPVAL U2
       28 CAPTURE                          VAL R0
       29 NEWTABLE                         R3 0 0
       31 CALL                             R1 2 1
       32 GETTABLEKS                       R2 R1 K10 ["success"]
       34 JUMPIF                           R2 ; [+27]
       35 DUPTABLE                         R2 K12 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       36 GETTABLEKS                       R4 R1 K13 ["httpDetails"]
       38 JUMPIFNOT                        R4 ; [+5]
       39 GETTABLEKS                       R3 R1 K13 ["httpDetails"]
       41 GETTABLEKS                       R3 R3 K11 ["statusCode"]
       43 JUMP                             ; [+1]
       44 LOADNIL                          R3
       45 SETTABLEKS                       R3 R2 K11 ["statusCode"]
       47 GETIMPORT                        R3 K15 [select]
       49 LOADN                            R4 2
       50 GETUPVAL                         R6 1
       51 GETTABLEKS                       R6 R6 K16 ["throwError"]
       53 MOVE                             R7 R1
       54 FASTPCALL                        pcall 2 ; [+2]
       55 GETIMPORT                        R5 K18 [pcall]
       57 CALL                             R5 2 -1
       58 CALL                             R3 -1 1
       59 SETTABLEKS                       R3 R2 K6 ["errorMessage"]
       61 RETURN                           R2 1
       62 DUPTABLE                         R2 K21 [{["ok"] = True, ["statusCode"], ["texturePreviewId"]}]
       63 GETTABLEKS                       R3 R1 K13 ["httpDetails"]
       65 GETTABLEKS                       R3 R3 K11 ["statusCode"]
       67 SETTABLEKS                       R3 R2 K11 ["statusCode"]
       69 GETTABLEKS                       R3 R1 K22 ["data"]
       71 GETTABLEKS                       R3 R3 K23 ["jobId"]
       73 SETTABLEKS                       R3 R2 K20 ["texturePreviewId"]
       75 RETURN                           R2 1

PROTO_208:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TexturePreview"]
        3 GETTABLEKS                       R0 R0 K1 ["getWorkflowEndpointGetTexturePreviewStatus"]
        5 DUPTABLE                         R1 K3 [{"id"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["id"]
        9 CALL                             R0 1 1
       10 NAMECALL                         R0 R0 K4 ["sendAsync"]
       12 CALL                             R0 1 -1
       13 RETURN                           R0 -1

PROTO_209:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+27]
       12 DUPTABLE                         R2 K6 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       13 GETTABLEKS                       R4 R1 K7 ["httpDetails"]
       15 JUMPIFNOT                        R4 ; [+5]
       16 GETTABLEKS                       R3 R1 K7 ["httpDetails"]
       18 GETTABLEKS                       R3 R3 K4 ["statusCode"]
       20 JUMP                             ; [+1]
       21 LOADNIL                          R3
       22 SETTABLEKS                       R3 R2 K4 ["statusCode"]
       24 GETIMPORT                        R3 K9 [select]
       26 LOADN                            R4 2
       27 GETUPVAL                         R6 0
       28 GETTABLEKS                       R6 R6 K10 ["throwError"]
       30 MOVE                             R7 R1
       31 FASTPCALL                        pcall 2 ; [+2]
       32 GETIMPORT                        R5 K12 [pcall]
       34 CALL                             R5 2 -1
       35 CALL                             R3 -1 1
       36 SETTABLEKS                       R3 R2 K5 ["errorMessage"]
       38 RETURN                           R2 1
       39 GETTABLEKS                       R2 R1 K13 ["data"]
       41 GETUPVAL                         R3 2
       42 GETTABLEKS                       R3 R3 K14 ["TexturePreviewResponseOps"]
       44 GETTABLEKS                       R3 R3 K15 ["toGetStatusResult"]
       46 LOADB                            R4 1
       47 GETTABLEKS                       R5 R1 K7 ["httpDetails"]
       49 GETTABLEKS                       R5 R5 K4 ["statusCode"]
       51 MOVE                             R6 R2
       52 LOADNIL                          R7
       53 CALL                             R3 4 -1
       54 RETURN                           R3 -1

PROTO_210:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["SegmentationSuggestionOps"]
        3 GETTABLEKS                       R1 R1 K1 ["suggestAsync"]
        5 GETUPVAL                         R2 1
        6 DUPTABLE                         R3 K4 [{"textPrompt", "segmentationMode"}]
        7 GETTABLEKS                       R4 R0 K2 ["textPrompt"]
        9 SETTABLEKS                       R4 R3 K2 ["textPrompt"]
       11 GETTABLEKS                       R4 R0 K3 ["segmentationMode"]
       13 SETTABLEKS                       R4 R3 K3 ["segmentationMode"]
       15 DUPTABLE                         R4 K8 [{"throwError", "debugLog", "isCanceled"}]
       16 GETUPVAL                         R5 2
       17 GETTABLEKS                       R5 R5 K5 ["throwError"]
       19 SETTABLEKS                       R5 R4 K5 ["throwError"]
       21 GETUPVAL                         R5 3
       22 GETTABLEKS                       R5 R5 K9 ["FFlagDebugLogAssistantUI"]
       24 SETTABLEKS                       R5 R4 K6 ["debugLog"]
       26 GETTABLEKS                       R5 R0 K7 ["isCanceled"]
       28 SETTABLEKS                       R5 R4 K7 ["isCanceled"]
       30 CALL                             R1 3 -1
       31 RETURN                           R1 -1

PROTO_211:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["getFFlagGen3dSegmentMeshAssetIdUpload"]
        3 CALL                             R3 0 1
        4 JUMPIF                           R3 ; [+1]
        5 RETURN                           R0 0
        6 GETTABLEKS                       R5 R0 K1 ["errorDetails"]
        8 FASTCALL1                        TYPEOF R5 ; [+2]
        9 GETIMPORT                        R4 K3 [typeof]
       11 CALL                             R4 1 1
       12 JUMPIFNOTEQKS                    R4 K4 ["table"] ; [+4]
       14 GETTABLEKS                       R3 R0 K1 ["errorDetails"]
       16 JUMP                             ; [+2]
       17 NEWTABLE                         R3 0 0
       19 GETTABLEKS                       R4 R3 K5 ["body"]
       21 MOVE                             R5 R2
       22 JUMPIFNOTEQKNIL                  R5 ; [+35]
       24 FASTCALL1                        TYPEOF R4 ; [+3]
       25 MOVE                             R7 R4
       26 GETIMPORT                        R6 K3 [typeof]
       28 CALL                             R6 1 1
       29 JUMPIFNOTEQKS                    R6 K6 ["string"] ; [+28]
       31 GETUPVAL                         R7 1
       32 GETTABLEKS                       R7 R7 K7 ["JSONDecode"]
       34 GETUPVAL                         R8 1
       35 MOVE                             R9 R4
       36 FASTPCALL                        pcall 3 ; [+2]
       37 GETIMPORT                        R6 K9 [pcall]
       39 CALL                             R6 3 2
       40 JUMPIFNOT                        R6 ; [+17]
       41 FASTCALL1                        TYPEOF R7 ; [+3]
       42 MOVE                             R9 R7
       43 GETIMPORT                        R8 K3 [typeof]
       45 CALL                             R8 1 1
       46 JUMPIFNOTEQKS                    R8 K4 ["table"] ; [+11]
       48 GETTABLEKS                       R9 R7 K10 ["jobId"]
       50 FASTCALL1                        TYPEOF R9 ; [+2]
       51 GETIMPORT                        R8 K3 [typeof]
       53 CALL                             R8 1 1
       54 JUMPIFNOTEQKS                    R8 K6 ["string"] ; [+3]
       56 GETTABLEKS                       R5 R7 K10 ["jobId"]
       58 GETIMPORT                        R6 K12 [warn]
       60 LOADK                            R7 K13 ["[SegmentMesh] %* failed: jobId=%* status=%* body=%*"]
       61 MOVE                             R9 R1
       62 ORK                              R10 R5 K14 ["unknown"]
       63 GETTABLEKS                       R11 R3 K15 ["statusCode"]
       65 MOVE                             R12 R4
       66 NAMECALL                         R7 R7 K16 ["format"]
       68 CALL                             R7 5 1
       69 CALL                             R6 1 0
       70 RETURN                           R0 0

PROTO_212:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointGenerateSegmentMesh"]
        3 DUPTABLE                         R1 K2 [{"body"}]
        4 DUPTABLE                         R2 K6 [{"assetId", "parts", "rotateMesh"}]
        5 GETUPVAL                         R3 1
        6 SETTABLEKS                       R3 R2 K3 ["assetId"]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K7 ["partNames"]
       11 SETTABLEKS                       R3 R2 K4 ["parts"]
       13 GETUPVAL                         R4 3
       14 GETTABLEKS                       R4 R4 K8 ["getFFlagGen3dRotateMeshServerSide"]
       16 CALL                             R4 0 1
       17 JUMPIFNOT                        R4 ; [+2]
       18 LOADB                            R3 1
       19 JUMP                             ; [+1]
       20 LOADNIL                          R3
       21 SETTABLEKS                       R3 R2 K5 ["rotateMesh"]
       23 SETTABLEKS                       R2 R1 K1 ["body"]
       25 CALL                             R0 1 1
       26 NAMECALL                         R0 R0 K9 ["sendAsync"]
       28 CALL                             R0 1 -1
       29 RETURN                           R0 -1

PROTO_213:
        0 GETTABLEKS                       R1 R0 K0 ["assetId"]
        2 FASTCALL2K                       ASSERT R1 K1 ; [+5]
        4 MOVE                             R3 R1
        5 LOADK                            R4 K1 ["SegmentMesh requires an assetId: the gateway no longer accepts a mesh upload"]
        6 GETIMPORT                        R2 K3 [assert]
        8 CALL                             R2 2 0
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K4 ["callWithOptions"]
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          VAL R1
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U2
       17 NEWTABLE                         R4 0 0
       19 CALL                             R2 2 1
       20 GETTABLEKS                       R3 R2 K5 ["success"]
       22 JUMPIF                           R3 ; [+11]
       23 GETUPVAL                         R3 3
       24 MOVE                             R4 R2
       25 LOADK                            R5 K6 ["SegmentMesh.postWorkflowEndpointGenerateSegmentMesh"]
       26 CALL                             R3 2 0
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K7 ["throwError"]
       30 MOVE                             R4 R2
       31 LOADK                            R5 K6 ["SegmentMesh.postWorkflowEndpointGenerateSegmentMesh"]
       32 CALL                             R3 2 -1
       33 RETURN                           R3 -1
       34 GETTABLEKS                       R3 R2 K8 ["data"]
       36 GETTABLEKS                       R3 R3 K9 ["jobId"]
       38 FASTCALL2K                       ASSERT R3 K10 ; [+5]
       40 MOVE                             R5 R3
       41 LOADK                            R6 K10 ["Expected jobId in response from SegmentMesh.postWorkflowEndpointGenerateSegmentMesh"]
       42 GETIMPORT                        R4 K3 [assert]
       44 CALL                             R4 2 0
       45 DUPTABLE                         R4 K12 [{"segmentationId"}]
       46 SETTABLEKS                       R3 R4 K11 ["segmentationId"]
       48 RETURN                           R4 1

PROTO_214:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getWorkflowEndpointGetSegmentMeshStatus"]
        3 DUPTABLE                         R1 K2 [{"id"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 CALL                             R0 1 1
        8 NAMECALL                         R0 R0 K3 ["sendAsync"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_215:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+12]
       12 GETUPVAL                         R2 2
       13 MOVE                             R3 R1
       14 LOADK                            R4 K2 ["SegmentMesh.getWorkflowEndpointGetSegmentMeshStatus"]
       15 MOVE                             R5 R0
       16 CALL                             R2 3 0
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K3 ["throwError"]
       20 MOVE                             R3 R1
       21 LOADK                            R4 K2 ["SegmentMesh.getWorkflowEndpointGetSegmentMeshStatus"]
       22 CALL                             R2 2 -1
       23 RETURN                           R2 -1
       24 GETTABLEKS                       R2 R1 K4 ["data"]
       26 DUPTABLE                         R3 K8 [{"status", "modelGlbUrl", "modelRbxmUrl"}]
       27 GETTABLEKS                       R4 R2 K5 ["status"]
       29 SETTABLEKS                       R4 R3 K5 ["status"]
       31 GETTABLEKS                       R4 R2 K9 ["glbUrl"]
       33 SETTABLEKS                       R4 R3 K6 ["modelGlbUrl"]
       35 GETTABLEKS                       R4 R2 K10 ["rbxmUrl"]
       37 SETTABLEKS                       R4 R3 K7 ["modelRbxmUrl"]
       39 RETURN                           R3 1

PROTO_216:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointUploadAsset"]
        3 DUPTABLE                         R1 K3 [{"id", "body"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 GETUPVAL                         R2 2
        8 SETTABLEKS                       R2 R1 K2 ["body"]
       10 CALL                             R0 1 1
       11 NAMECALL                         R0 R0 K4 ["sendAsync"]
       13 CALL                             R0 1 -1
       14 RETURN                           R0 -1

PROTO_217:
        0 GETIMPORT                        R1 K1 [game]
        2 GETTABLEKS                       R1 R1 K2 ["GameId"]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["FFlagAssistantGen3dAsyncAssetUpload"]
        7 JUMPIFNOT                        R2 ; [+14]
        8 GETUPVAL                         R2 1
        9 DUPTABLE                         R3 K6 [{"generationId", "universeId"}]
       10 SETTABLEKS                       R0 R3 K4 ["generationId"]
       12 LOADN                            R5 0
       13 JUMPIFNOTLT                      R5 R1 ; [+3]
       15 MOVE                             R4 R1
       16 JUMP                             ; [+1]
       17 LOADNIL                          R4
       18 SETTABLEKS                       R4 R3 K5 ["universeId"]
       20 CALL                             R2 1 -1
       21 RETURN                           R2 -1
       22 LOADN                            R3 0
       23 JUMPIFNOTLT                      R3 R1 ; [+5]
       25 DUPTABLE                         R2 K7 [{"universeId"}]
       26 SETTABLEKS                       R1 R2 K5 ["universeId"]
       28 JUMP                             ; [+1]
       29 LOADNIL                          R2
       30 GETUPVAL                         R3 2
       31 GETTABLEKS                       R3 R3 K8 ["callWithOptions"]
       33 NEWCLOSURE                       R4 P0
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          VAL R0
       36 CAPTURE                          VAL R2
       37 NEWTABLE                         R5 0 0
       39 CALL                             R3 2 1
       40 GETTABLEKS                       R4 R3 K9 ["success"]
       42 JUMPIF                           R4 ; [+7]
       43 GETUPVAL                         R4 2
       44 GETTABLEKS                       R4 R4 K10 ["throwError"]
       46 MOVE                             R5 R3
       47 LOADK                            R6 K11 ["SegmentMesh.postWorkflowEndpointUploadAsset"]
       48 CALL                             R4 2 -1
       49 RETURN                           R4 -1
       50 GETTABLEKS                       R4 R3 K12 ["data"]
       52 GETTABLEKS                       R4 R4 K13 ["assetId"]
       54 FASTCALL2K                       ASSERT R4 K14 ; [+5]
       56 MOVE                             R6 R4
       57 LOADK                            R7 K14 ["Expected assetId in response from SegmentMesh.postWorkflowEndpointUploadAsset"]
       58 GETIMPORT                        R5 K16 [assert]
       60 CALL                             R5 2 0
       61 DUPTABLE                         R5 K17 [{"assetId", "generationId"}]
       62 SETTABLEKS                       R4 R5 K13 ["assetId"]
       64 SETTABLEKS                       R0 R5 K4 ["generationId"]
       66 RETURN                           R5 1

PROTO_218:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Guest"]
        3 GETTABLEKS                       R1 R1 K1 ["LoadAssetHandlers"]
        5 GETTABLEKS                       R1 R1 K2 ["getRobloxScriptHandler"]
        7 GETIMPORT                        R2 K4 [game]
        9 CALL                             R1 1 1
       10 FASTCALL1                        TOSTRING R0 ; [+3]
       11 MOVE                             R3 R0
       12 GETIMPORT                        R2 K6 [tostring]
       14 CALL                             R2 1 1
       15 CALL                             R1 1 -1
       16 RETURN                           R1 -1

PROTO_219:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointGenerateTexture"]
        3 DUPTABLE                         R1 K2 [{"body"}]
        4 DUPTABLE                         R2 K13 [{"assetId", "imageAssetId", "textPrompt", "model", "cameraExtrinsic", "cameraIntrinsic", "texturePreviewId", "imageIndex", "keepExistingUv", "rotateMesh"}]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K3 ["assetId"]
        8 SETTABLEKS                       R3 R2 K3 ["assetId"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K4 ["imageAssetId"]
       13 SETTABLEKS                       R3 R2 K4 ["imageAssetId"]
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K5 ["textPrompt"]
       18 SETTABLEKS                       R3 R2 K5 ["textPrompt"]
       20 GETUPVAL                         R3 1
       21 GETTABLEKS                       R3 R3 K6 ["model"]
       23 SETTABLEKS                       R3 R2 K6 ["model"]
       25 GETUPVAL                         R3 1
       26 GETTABLEKS                       R3 R3 K7 ["cameraExtrinsic"]
       28 SETTABLEKS                       R3 R2 K7 ["cameraExtrinsic"]
       30 GETUPVAL                         R3 1
       31 GETTABLEKS                       R3 R3 K8 ["cameraIntrinsic"]
       33 SETTABLEKS                       R3 R2 K8 ["cameraIntrinsic"]
       35 GETUPVAL                         R3 1
       36 GETTABLEKS                       R3 R3 K9 ["texturePreviewId"]
       38 SETTABLEKS                       R3 R2 K9 ["texturePreviewId"]
       40 GETUPVAL                         R3 1
       41 GETTABLEKS                       R3 R3 K10 ["imageIndex"]
       43 SETTABLEKS                       R3 R2 K10 ["imageIndex"]
       45 GETUPVAL                         R3 1
       46 GETTABLEKS                       R3 R3 K11 ["keepExistingUv"]
       48 SETTABLEKS                       R3 R2 K11 ["keepExistingUv"]
       50 GETUPVAL                         R4 2
       51 GETTABLEKS                       R4 R4 K14 ["getFFlagGen3dRotateMeshServerSide"]
       53 CALL                             R4 0 1
       54 JUMPIFNOT                        R4 ; [+2]
       55 LOADB                            R3 1
       56 JUMP                             ; [+1]
       57 LOADNIL                          R3
       58 SETTABLEKS                       R3 R2 K12 ["rotateMesh"]
       60 SETTABLEKS                       R2 R1 K1 ["body"]
       62 CALL                             R0 1 1
       63 NAMECALL                         R0 R0 K15 ["sendAsync"]
       65 CALL                             R0 1 -1
       66 RETURN                           R0 -1

PROTO_220:
        0 GETTABLEKS                       R1 R0 K0 ["image"]
        2 JUMPIFEQKNIL                     R1 ; [+12]
        4 GETTABLEKS                       R1 R0 K1 ["imageAssetId"]
        6 JUMPIFNOTEQKNIL                  R1 ; [+8]
        8 GETIMPORT                        R1 K3 [error]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K4 ["TextureGenerationHintImage"]
       13 LOADN                            R3 0
       14 CALL                             R1 2 0
       15 GETTABLEKS                       R1 R0 K5 ["glb"]
       17 JUMPIFEQKNIL                     R1 ; [+12]
       19 GETTABLEKS                       R1 R0 K6 ["assetId"]
       21 JUMPIFNOTEQKNIL                  R1 ; [+8]
       23 GETIMPORT                        R1 K3 [error]
       25 GETUPVAL                         R2 0
       26 GETTABLEKS                       R2 R2 K7 ["TextureGenerationMesh"]
       28 LOADN                            R3 0
       29 CALL                             R1 2 0
       30 GETUPVAL                         R1 1
       31 GETTABLEKS                       R1 R1 K8 ["callWithOptions"]
       33 NEWCLOSURE                       R2 P0
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          VAL R0
       36 CAPTURE                          UPVAL U3
       37 NEWTABLE                         R3 0 0
       39 CALL                             R1 2 1
       40 GETTABLEKS                       R2 R1 K9 ["success"]
       42 JUMPIF                           R2 ; [+7]
       43 GETUPVAL                         R2 1
       44 GETTABLEKS                       R2 R2 K10 ["throwError"]
       46 MOVE                             R3 R1
       47 LOADK                            R4 K11 ["TextureGeneration.postWorkflowEndpointGenerateTexture"]
       48 CALL                             R2 2 -1
       49 RETURN                           R2 -1
       50 GETTABLEKS                       R2 R1 K12 ["data"]
       52 GETTABLEKS                       R2 R2 K13 ["jobId"]
       54 FASTCALL2K                       ASSERT R2 K14 ; [+5]
       56 MOVE                             R4 R2
       57 LOADK                            R5 K14 ["Expected jobId in response from TextureGeneration.postWorkflowEndpointGenerateTexture"]
       58 GETIMPORT                        R3 K16 [assert]
       60 CALL                             R3 2 0
       61 DUPTABLE                         R3 K18 [{"textureGenerationId"}]
       62 SETTABLEKS                       R2 R3 K17 ["textureGenerationId"]
       64 RETURN                           R3 1

PROTO_221:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getWorkflowEndpointGetTextureGenerationStatus"]
        3 DUPTABLE                         R1 K2 [{"id"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 CALL                             R0 1 1
        8 NAMECALL                         R0 R0 K3 ["sendAsync"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_222:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+7]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K2 ["throwError"]
       15 MOVE                             R3 R1
       16 LOADK                            R4 K3 ["TextureGeneration.getWorkflowEndpointGetTextureGenerationStatus"]
       17 CALL                             R2 2 -1
       18 RETURN                           R2 -1
       19 GETTABLEKS                       R2 R1 K4 ["data"]
       21 GETTABLEKS                       R3 R2 K5 ["result"]
       23 DUPTABLE                         R4 K9 [{"status", "modelGlbUrl", "modelRbxmUrl"}]
       24 GETTABLEKS                       R5 R2 K6 ["status"]
       26 SETTABLEKS                       R5 R4 K6 ["status"]
       28 MOVE                             R5 R3
       29 JUMPIFNOT                        R5 ; [+2]
       30 GETTABLEKS                       R5 R3 K7 ["modelGlbUrl"]
       32 SETTABLEKS                       R5 R4 K7 ["modelGlbUrl"]
       34 MOVE                             R5 R3
       35 JUMPIFNOT                        R5 ; [+2]
       36 GETTABLEKS                       R5 R3 K8 ["modelRbxmUrl"]
       38 SETTABLEKS                       R5 R4 K8 ["modelRbxmUrl"]
       40 RETURN                           R4 1

PROTO_223:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointUploadTextureAsset"]
        3 DUPTABLE                         R1 K2 [{"id"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 CALL                             R0 1 1
        8 NAMECALL                         R0 R0 K3 ["sendAsync"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_224:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantGen3dAsyncAssetUpload"]
        3 JUMPIFNOT                        R1 ; [+18]
        4 GETIMPORT                        R1 K2 [game]
        6 GETTABLEKS                       R1 R1 K3 ["GameId"]
        8 GETUPVAL                         R2 1
        9 DUPTABLE                         R3 K6 [{"generationId", "universeId"}]
       10 SETTABLEKS                       R0 R3 K4 ["generationId"]
       12 LOADN                            R5 0
       13 JUMPIFNOTLT                      R5 R1 ; [+3]
       15 MOVE                             R4 R1
       16 JUMP                             ; [+1]
       17 LOADNIL                          R4
       18 SETTABLEKS                       R4 R3 K5 ["universeId"]
       20 CALL                             R2 1 -1
       21 RETURN                           R2 -1
       22 GETUPVAL                         R1 2
       23 GETTABLEKS                       R1 R1 K7 ["callWithOptions"]
       25 NEWCLOSURE                       R2 P0
       26 CAPTURE                          UPVAL U3
       27 CAPTURE                          VAL R0
       28 NEWTABLE                         R3 0 0
       30 CALL                             R1 2 1
       31 GETTABLEKS                       R2 R1 K8 ["success"]
       33 JUMPIF                           R2 ; [+7]
       34 GETUPVAL                         R2 2
       35 GETTABLEKS                       R2 R2 K9 ["throwError"]
       37 MOVE                             R3 R1
       38 LOADK                            R4 K10 ["TextureGeneration.postWorkflowEndpointUploadTextureAsset"]
       39 CALL                             R2 2 -1
       40 RETURN                           R2 -1
       41 GETTABLEKS                       R2 R1 K11 ["data"]
       43 GETTABLEKS                       R2 R2 K12 ["assetId"]
       45 FASTCALL2K                       ASSERT R2 K13 ; [+5]
       47 MOVE                             R4 R2
       48 LOADK                            R5 K13 ["Expected assetId in response from TextureGeneration.postWorkflowEndpointUploadTextureAsset"]
       49 GETIMPORT                        R3 K15 [assert]
       51 CALL                             R3 2 0
       52 DUPTABLE                         R3 K16 [{"assetId", "generationId"}]
       53 SETTABLEKS                       R2 R3 K12 ["assetId"]
       55 SETTABLEKS                       R0 R3 K4 ["generationId"]
       57 RETURN                           R3 1

PROTO_225:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Guest"]
        3 GETTABLEKS                       R1 R1 K1 ["LoadAssetHandlers"]
        5 GETTABLEKS                       R1 R1 K2 ["getRobloxScriptHandler"]
        7 GETIMPORT                        R2 K4 [game]
        9 CALL                             R1 1 1
       10 FASTCALL1                        TOSTRING R0 ; [+3]
       11 MOVE                             R3 R0
       12 GETIMPORT                        R2 K6 [tostring]
       14 CALL                             R2 1 1
       15 CALL                             R1 1 -1
       16 RETURN                           R1 -1

PROTO_226:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointGenerateScene"]
        3 DUPTABLE                         R1 K2 [{"body"}]
        4 DUPTABLE                         R2 K9 [{"textPrompts", "imageAssetIds", "sceneSize", "originWorldCoordinate", "useMeshGen", "adminOptions"}]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K3 ["textPrompts"]
        8 SETTABLEKS                       R3 R2 K3 ["textPrompts"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K4 ["imageAssetIds"]
       13 SETTABLEKS                       R3 R2 K4 ["imageAssetIds"]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K5 ["sceneSize"]
       18 JUMPIFNOT                        R4 ; [+8]
       19 GETUPVAL                         R3 2
       20 GETUPVAL                         R5 1
       21 GETTABLEKS                       R5 R5 K5 ["sceneSize"]
       23 NAMECALL                         R3 R3 K10 ["JSONDecode"]
       25 CALL                             R3 2 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R3
       28 SETTABLEKS                       R3 R2 K5 ["sceneSize"]
       30 GETUPVAL                         R4 1
       31 GETTABLEKS                       R4 R4 K6 ["originWorldCoordinate"]
       33 JUMPIFNOT                        R4 ; [+8]
       34 GETUPVAL                         R3 2
       35 GETUPVAL                         R5 1
       36 GETTABLEKS                       R5 R5 K6 ["originWorldCoordinate"]
       38 NAMECALL                         R3 R3 K10 ["JSONDecode"]
       40 CALL                             R3 2 1
       41 JUMP                             ; [+1]
       42 LOADNIL                          R3
       43 SETTABLEKS                       R3 R2 K6 ["originWorldCoordinate"]
       45 GETUPVAL                         R3 1
       46 GETTABLEKS                       R3 R3 K7 ["useMeshGen"]
       48 SETTABLEKS                       R3 R2 K7 ["useMeshGen"]
       50 GETUPVAL                         R3 3
       51 GETUPVAL                         R4 1
       52 GETTABLEKS                       R4 R4 K8 ["adminOptions"]
       54 GETUPVAL                         R5 4
       55 GETTABLEKS                       R5 R5 K11 ["FStringCubeGenerationGatewaySceneAdminOptions"]
       57 CALL                             R3 2 1
       58 SETTABLEKS                       R3 R2 K8 ["adminOptions"]
       60 SETTABLEKS                       R2 R1 K1 ["body"]
       62 CALL                             R0 1 1
       63 NAMECALL                         R0 R0 K12 ["sendAsync"]
       65 CALL                             R0 1 -1
       66 RETURN                           R0 -1

PROTO_227:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["images"]
        3 JUMPIFEQKNIL                     R2 ; [+18]
        5 LOADB                            R1 0
        6 GETTABLEKS                       R3 R0 K0 ["images"]
        8 LENGTH                           R2 R3
        9 LOADN                            R3 0
       10 JUMPIFNOTLT                      R3 R2 ; [+11]
       12 GETTABLEKS                       R3 R0 K1 ["imageAssetIds"]
       14 JUMPIF                           R3 ; [+2]
       15 NEWTABLE                         R3 0 0
       17 LENGTH                           R2 R3
       18 JUMPIFEQKN                       R2 K2 [0] ; [+2]
       20 LOADB                            R1 0 +1
       21 LOADB                            R1 1
       22 JUMPIFNOT                        R1 ; [+7]
       23 DUPTABLE                         R2 K6 [{["ok"] = False, ["errorMessage"]}]
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K7 ["SceneReferenceImages"]
       27 SETTABLEKS                       R3 R2 K5 ["errorMessage"]
       29 RETURN                           R2 1
       30 GETUPVAL                         R2 1
       31 GETTABLEKS                       R2 R2 K8 ["callWithOptions"]
       33 NEWCLOSURE                       R3 P0
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          VAL R0
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          UPVAL U4
       38 CAPTURE                          UPVAL U5
       39 NEWTABLE                         R4 0 0
       41 CALL                             R2 2 1
       42 GETTABLEKS                       R3 R2 K9 ["success"]
       44 JUMPIF                           R3 ; [+27]
       45 GETTABLEKS                       R4 R2 K10 ["httpDetails"]
       47 JUMPIFNOT                        R4 ; [+5]
       48 GETTABLEKS                       R3 R2 K10 ["httpDetails"]
       50 GETTABLEKS                       R3 R3 K11 ["statusCode"]
       52 JUMP                             ; [+1]
       53 LOADNIL                          R3
       54 DUPTABLE                         R4 K12 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       55 SETTABLEKS                       R3 R4 K11 ["statusCode"]
       57 GETIMPORT                        R5 K14 [select]
       59 LOADN                            R6 2
       60 GETUPVAL                         R8 1
       61 GETTABLEKS                       R8 R8 K15 ["throwError"]
       63 MOVE                             R9 R2
       64 FASTPCALL                        pcall 2 ; [+2]
       65 GETIMPORT                        R7 K17 [pcall]
       67 CALL                             R7 2 -1
       68 CALL                             R5 -1 1
       69 SETTABLEKS                       R5 R4 K5 ["errorMessage"]
       71 RETURN                           R4 1
       72 DUPTABLE                         R3 K20 [{["ok"] = True, ["statusCode"], ["jobId"]}]
       73 GETTABLEKS                       R4 R2 K10 ["httpDetails"]
       75 GETTABLEKS                       R4 R4 K11 ["statusCode"]
       77 SETTABLEKS                       R4 R3 K11 ["statusCode"]
       79 GETTABLEKS                       R4 R2 K21 ["data"]
       81 GETTABLEKS                       R4 R4 K19 ["jobId"]
       83 SETTABLEKS                       R4 R3 K19 ["jobId"]
       85 RETURN                           R3 1

PROTO_228:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getWorkflowEndpointGetSceneGenerationStatus"]
        3 DUPTABLE                         R1 K2 [{"id"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 CALL                             R0 1 1
        8 NAMECALL                         R0 R0 K3 ["sendAsync"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_229:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+27]
       12 GETTABLEKS                       R3 R1 K2 ["httpDetails"]
       14 JUMPIFNOT                        R3 ; [+5]
       15 GETTABLEKS                       R2 R1 K2 ["httpDetails"]
       17 GETTABLEKS                       R2 R2 K3 ["statusCode"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R2
       21 DUPTABLE                         R3 K7 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       22 SETTABLEKS                       R2 R3 K3 ["statusCode"]
       24 GETIMPORT                        R4 K9 [select]
       26 LOADN                            R5 2
       27 GETUPVAL                         R7 0
       28 GETTABLEKS                       R7 R7 K10 ["throwError"]
       30 MOVE                             R8 R1
       31 FASTPCALL                        pcall 2 ; [+2]
       32 GETIMPORT                        R6 K12 [pcall]
       34 CALL                             R6 2 -1
       35 CALL                             R4 -1 1
       36 SETTABLEKS                       R4 R3 K6 ["errorMessage"]
       38 RETURN                           R3 1
       39 GETTABLEKS                       R2 R1 K13 ["data"]
       41 GETTABLEKS                       R3 R2 K14 ["result"]
       43 DUPTABLE                         R4 K19 [{["ok"] = True, ["statusCode"], ["status"], ["currentStage"], ["scriptUrl"]}]
       44 GETTABLEKS                       R5 R1 K2 ["httpDetails"]
       46 GETTABLEKS                       R5 R5 K3 ["statusCode"]
       48 SETTABLEKS                       R5 R4 K3 ["statusCode"]
       50 GETTABLEKS                       R5 R2 K16 ["status"]
       52 SETTABLEKS                       R5 R4 K16 ["status"]
       54 GETTABLEKS                       R5 R2 K17 ["currentStage"]
       56 SETTABLEKS                       R5 R4 K17 ["currentStage"]
       58 JUMPIFNOT                        R3 ; [+3]
       59 GETTABLEKS                       R5 R3 K18 ["scriptUrl"]
       61 JUMP                             ; [+1]
       62 LOADNIL                          R5
       63 SETTABLEKS                       R5 R4 K18 ["scriptUrl"]
       65 RETURN                           R4 1

PROTO_230:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["PlaceSaver"]
        2 NAMECALL                         R1 R1 K1 ["GetPluginComponent"]
        4 CALL                             R1 2 1
        5 MOVE                             R3 R0
        6 NAMECALL                         R1 R1 K2 ["SaveAsync"]
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_231:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["PlaceVersionHistory"]
        2 NAMECALL                         R2 R2 K1 ["GetPluginComponent"]
        4 CALL                             R2 2 1
        5 GETIMPORT                        R4 K3 [game]
        7 GETTABLEKS                       R4 R4 K4 ["PlaceId"]
        9 MOVE                             R5 R0
       10 DUPTABLE                         R6 K6 [{"Title"}]
       11 SETTABLEKS                       R1 R6 K5 ["Title"]
       13 NAMECALL                         R2 R2 K7 ["SaveVersionNotesAsync"]
       15 CALL                             R2 4 0
       16 RETURN                           R0 0

PROTO_232:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["PVHMaxTitleChars"]
        3 NAMECALL                         R0 R0 K3 ["GetFastInt"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_233:
        0 DUPCLOSURE                       R1 K0 [PROTO_232]
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K2 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+5]
        6 LOADN                            R3 0
        7 JUMPIFNOTLT                      R3 R1 ; [+3]
        9 MOVE                             R2 R1
       10 RETURN                           R2 1
       11 LOADN                            R2 50
       12 RETURN                           R2 1

PROTO_234:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["APIS_URL"]
        5 LOADK                            R3 K4 ["/+$"]
        6 LOADK                            R4 K5 [""]
        7 CALL                             R1 3 1
        8 LOADK                            R2 K6 ["%*/place-version-history-api/v1/notes/validate?text=%*"]
        9 MOVE                             R4 R1
       10 GETUPVAL                         R5 1
       11 MOVE                             R7 R0
       12 NAMECALL                         R5 R5 K7 ["UrlEncode"]
       14 CALL                             R5 2 1
       15 NAMECALL                         R2 R2 K8 ["format"]
       17 CALL                             R2 3 1
       18 GETUPVAL                         R3 1
       19 GETUPVAL                         R5 2
       20 MOVE                             R7 R2
       21 NAMECALL                         R5 R5 K9 ["GetAsyncFullUrl"]
       23 CALL                             R5 2 -1
       24 NAMECALL                         R3 R3 K10 ["JSONDecode"]
       26 CALL                             R3 -1 1
       27 GETTABLEKS                       R5 R3 K11 ["isValid"]
       29 JUMPIFEQKB                       R5 TRUE ; [+2]
       31 LOADB                            R4 0 +1
       32 LOADB                            R4 1
       33 RETURN                           R4 1

PROTO_235:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["CopyToClipboard"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_236:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetClassIcon"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_237:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K3 [Enum.AssetType.Animation]
        3 GETTABLEKS                       R2 R2 K4 ["Name"]
        5 NAMECALL                         R0 R0 K5 ["PromptForExistingAssetId"]
        7 CALL                             R0 2 -1
        8 RETURN                           R0 -1

PROTO_238:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIFNOT                        R0 ; [+2]
        7 JUMPIFNOTEQKN                    R1 K2 [0] ; [+3]
        9 LOADNIL                          R2
       10 RETURN                           R2 1
       11 RETURN                           R1 1

PROTO_239:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 1
        3 GETUPVAL                         R3 1
        4 SETLIST                          R2 R3 1 [1]
        6 NAMECALL                         R0 R0 K0 ["GetAsync"]
        8 CALL                             R0 2 1
        9 GETTABLEN                        R1 R0 1
       10 GETTABLEKS                       R1 R1 K1 ["Checked"]
       12 JUMPIFNOT                        R1 ; [+1]
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 0
       15 GETUPVAL                         R3 1
       16 NAMECALL                         R1 R1 K2 ["ActivateAsync"]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_240:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Actions"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K2 ["fromAction"]
        8 LOADK                            R2 K3 ["AssetManager"]
        9 LOADK                            R3 K4 ["Toggle"]
       10 CALL                             R1 2 1
       11 GETIMPORT                        R2 K7 [task.spawn]
       13 NEWCLOSURE                       R3 P0
       14 CAPTURE                          VAL R0
       15 CAPTURE                          VAL R1
       16 CALL                             R2 1 0
       17 RETURN                           R0 0

PROTO_241:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetEditorSource"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_242:
        0 GETUPVAL                         R0 1
        1 NAMECALL                         R0 R0 K0 ["GetUserId"]
        3 CALL                             R0 1 1
        4 SETUPVAL                         R0 0
        5 RETURN                           R0 0

PROTO_243:
        0 LOADN                            R0 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R0
        3 CAPTURE                          UPVAL U0
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K1 [pcall]
        7 CALL                             R1 1 0
        8 CLOSEUPVALS                      R0
        9 RETURN                           R0 1

PROTO_244:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["GameId"]
        2 GETIMPORT                        R3 K2 [game]
        4 GETTABLEKS                       R3 R3 K0 ["GameId"]
        6 NAMECALL                         R0 R0 K3 ["SetItem"]
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

PROTO_245:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["PlaceId"]
        2 GETIMPORT                        R3 K2 [game]
        4 GETTABLEKS                       R3 R3 K0 ["PlaceId"]
        6 NAMECALL                         R0 R0 K3 ["SetItem"]
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

PROTO_246:
        0 GETUPVAL                         R1 1
        1 LOADK                            R3 K1 ["GameId"]
        2 NAMECALL                         R1 R1 K2 ["GetItem"]
        4 CALL                             R1 2 1
        5 ORK                              R0 R1 K0 [0]
        6 SETUPVAL                         R0 0
        7 RETURN                           R0 0

PROTO_247:
        0 LOADN                            R0 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R0
        3 CAPTURE                          UPVAL U0
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K1 [pcall]
        7 CALL                             R1 1 0
        8 CLOSEUPVALS                      R0
        9 RETURN                           R0 1

PROTO_248:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETUPVAL                         R1 0
        2 NAMECALL                         R1 R1 K0 ["StartPlaySolo"]
        4 CALL                             R1 1 0
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 0
        7 NAMECALL                         R1 R1 K1 ["StopPlaySolo"]
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_249:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["TeamTestSessionBridge"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_250:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIFNOT                        R0 ; [+2]
        7 MOVE                             R2 R1
        8 RETURN                           R2 1
        9 LOADNIL                          R2
       10 RETURN                           R2 1

PROTO_251:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["destroy"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 0
        6 JUMPIFNOTEQ                      R0 R1 ; [+3]
        8 LOADNIL                          R0
        9 SETUPVAL                         R0 1
       10 RETURN                           R0 0

PROTO_252:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 RETURN                           R0 1
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["getTeamTestSessionBridge"]
        7 CALL                             R0 0 1
        8 JUMPIF                           R0 ; [+2]
        9 LOADNIL                          R1
       10 RETURN                           R1 1
       11 GETUPVAL                         R1 2
       12 GETTABLEKS                       R1 R1 K1 ["TeamTestSessionsClient"]
       14 GETTABLEKS                       R1 R1 K2 ["new"]
       16 MOVE                             R2 R0
       17 CALL                             R1 1 1
       18 SETUPVAL                         R1 0
       19 GETUPVAL                         R2 1
       20 GETTABLEKS                       R2 R2 K3 ["Destroying"]
       22 NEWCLOSURE                       R4 P0
       23 CAPTURE                          VAL R1
       24 CAPTURE                          UPVAL U0
       25 NAMECALL                         R2 R2 K4 ["Once"]
       27 CALL                             R2 2 0
       28 RETURN                           R1 1

PROTO_253:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["PlaceSessionBridge"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_254:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIFNOT                        R0 ; [+2]
        7 MOVE                             R2 R1
        8 RETURN                           R2 1
        9 LOADNIL                          R2
       10 RETURN                           R2 1

PROTO_255:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 0
        4 RETURN                           R0 0

PROTO_256:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["MessageOut"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R0
        5 NAMECALL                         R1 R1 K1 ["Connect"]
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1

PROTO_257:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["subscribeGameLoaded"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_258:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["subscribeGameStopped"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_259:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getStudioPlayState"]
        3 CALL                             R0 0 -1
        4 RETURN                           R0 -1

PROTO_260:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getFocusedDataModelType"]
        3 CALL                             R0 0 -1
        4 RETURN                           R0 -1

PROTO_261:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isEditDataModelAvailable"]
        3 CALL                             R0 0 -1
        4 RETURN                           R0 -1

PROTO_262:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["subscribeEditDataModelAvailabilityChanged"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_263:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AssetAccessController"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_264:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["CapabilitiesHandler"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_265:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Src"]
        5 GETTABLEKS                       R2 R2 K3 ["EvalDriver"]
        7 GETTABLEKS                       R2 R2 K4 ["EvalUtils"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["runWithMode"]
       12 LOADK                            R3 K6 ["ServerAndClients"]
       13 MOVE                             R4 R0
       14 CALL                             R2 2 0
       15 RETURN                           R0 0

PROTO_266:
        0 GETIMPORT                        R0 K1 [require]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["Src"]
        5 GETTABLEKS                       R1 R1 K3 ["EvalDriver"]
        7 GETTABLEKS                       R1 R1 K4 ["EvalUtils"]
        9 CALL                             R0 1 1
       10 GETTABLEKS                       R1 R0 K5 ["cleanupServerAndClients"]
       12 CALL                             R1 0 0
       13 RETURN                           R0 0

PROTO_267:
        0 GETIMPORT                        R0 K1 [require]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["Src"]
        5 GETTABLEKS                       R1 R1 K3 ["EvalDriver"]
        7 GETTABLEKS                       R1 R1 K4 ["EvalUtils"]
        9 CALL                             R0 1 1
       10 GETTABLEKS                       R1 R0 K5 ["isCleanupServerAndClientsAvailable"]
       12 CALL                             R1 0 -1
       13 RETURN                           R1 -1

PROTO_268:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["Enabled"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_269:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Src"]
        5 GETTABLEKS                       R2 R2 K3 ["EvalDriver"]
        7 GETTABLEKS                       R2 R2 K4 ["EvalUtils"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["getStopMultiPlayerTestStateChangedSignal"]
       12 CALL                             R2 0 1
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          VAL R0
       15 NAMECALL                         R2 R2 K6 ["Connect"]
       17 CALL                             R2 2 -1
       18 RETURN                           R2 -1

PROTO_270:
        0 GETIMPORT                        R0 K1 [require]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["Src"]
        5 GETTABLEKS                       R1 R1 K3 ["Util"]
        7 GETTABLEKS                       R1 R1 K4 ["MultiPlayersConnection"]
        9 GETTABLEKS                       R1 R1 K5 ["MultiPlayersServer"]
       11 CALL                             R0 1 1
       12 GETTABLEKS                       R1 R0 K6 ["new"]
       14 GETIMPORT                        R2 K8 [game]
       16 LOADK                            R4 K9 ["PluginConnectionService"]
       17 NAMECALL                         R2 R2 K10 ["GetService"]
       19 CALL                             R2 2 -1
       20 CALL                             R1 -1 1
       21 RETURN                           R1 1

PROTO_271:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Src"]
        5 GETTABLEKS                       R2 R2 K3 ["Util"]
        7 GETTABLEKS                       R2 R2 K4 ["MultiPlayersConnection"]
        9 GETTABLEKS                       R2 R2 K5 ["MultiPlayersClient"]
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R2 R1 K6 ["new"]
       14 GETIMPORT                        R3 K8 [game]
       16 LOADK                            R5 K9 ["PluginConnectionService"]
       17 NAMECALL                         R3 R3 K10 ["GetService"]
       19 CALL                             R3 2 1
       20 MOVE                             R4 R0
       21 CALL                             R2 2 1
       22 RETURN                           R2 1

PROTO_272:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getExperimentFeatureEnabled"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_273:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["onceExperimentFeatureEnabled"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_274:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getStudioStateString"]
        3 CALL                             R0 0 -1
        4 RETURN                           R0 -1

PROTO_275:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["Guest"]
        3 GETTABLEKS                       R3 R3 K1 ["Environment"]
        5 GETTABLEKS                       R3 R3 K2 ["new"]
        7 CALL                             R3 0 1
        8 NAMECALL                         R5 R1 K3 ["GetIdentity"]
       10 CALL                             R5 1 1
       11 GETUPVAL                         R6 1
       12 GETTABLEKS                       R6 R6 K4 ["Identity"]
       14 GETTABLEKS                       R6 R6 K5 ["Standalone"]
       16 JUMPIFNOTEQ                      R5 R6 ; [+2]
       18 LOADB                            R4 0 +1
       19 LOADB                            R4 1
       20 GETUPVAL                         R5 2
       21 GETTABLEKS                       R5 R5 K6 ["APIS_URL"]
       23 SETTABLEKS                       R5 R3 K7 ["apisUrl"]
       25 NEWCLOSURE                       R5 P0
       26 CAPTURE                          VAL R2
       27 SETTABLEKS                       R5 R3 K8 ["hasUI"]
       29 DUPCLOSURE                       R5 K9 [PROTO_180]
       30 SETTABLEKS                       R5 R3 K10 ["isRobloxScriptSecurity"]
       32 DUPCLOSURE                       R5 K11 [PROTO_181]
       33 CAPTURE                          UPVAL U3
       34 CAPTURE                          UPVAL U4
       35 SETTABLEKS                       R5 R3 K12 ["isCompactionExperimentEnabled"]
       37 DUPCLOSURE                       R5 K13 [PROTO_182]
       38 SETTABLEKS                       R5 R3 K14 ["getEngineFeature"]
       40 NEWCLOSURE                       R6 P4
       41 CAPTURE                          VAL R0
       42 FASTPCALL                        pcall 1 ; [+2]
       43 GETIMPORT                        R5 K16 [pcall]
       45 CALL                             R5 1 2
       46 JUMPIFNOT                        R5 ; [+2]
       47 MOVE                             R7 R6
       48 JUMPIF                           R7 ; [+1]
       49 LOADNIL                          R7
       50 GETUPVAL                         R8 5
       51 GETTABLEKS                       R8 R8 K17 ["createStudioEventLogger"]
       53 MOVE                             R9 R7
       54 CALL                             R8 1 1
       55 SETTABLEKS                       R8 R3 K18 ["EventLogger"]
       57 GETTABLEKS                       R8 R3 K19 ["http"]
       59 DUPCLOSURE                       R9 K20 [PROTO_184]
       60 CAPTURE                          UPVAL U6
       61 SETTABLEKS                       R9 R8 K21 ["createWebStreamClient"]
       63 GETTABLEKS                       R8 R3 K19 ["http"]
       65 DUPCLOSURE                       R9 K22 [PROTO_187]
       66 CAPTURE                          UPVAL U6
       67 CAPTURE                          UPVAL U7
       68 SETTABLEKS                       R9 R8 K23 ["requestAsync"]
       70 GETTABLEKS                       R8 R3 K19 ["http"]
       72 DUPCLOSURE                       R9 K24 [PROTO_189]
       73 CAPTURE                          UPVAL U8
       74 SETTABLEKS                       R9 R8 K25 ["openUrl"]
       76 GETTABLEKS                       R8 R3 K26 ["selection"]
       78 DUPCLOSURE                       R9 K27 [PROTO_190]
       79 CAPTURE                          UPVAL U9
       80 SETTABLEKS                       R9 R8 K28 ["get"]
       82 GETTABLEKS                       R8 R3 K26 ["selection"]
       84 DUPCLOSURE                       R9 K29 [PROTO_191]
       85 CAPTURE                          UPVAL U9
       86 SETTABLEKS                       R9 R8 K30 ["set"]
       88 DUPCLOSURE                       R8 K31 [PROTO_192]
       89 CAPTURE                          UPVAL U10
       90 SETTABLEKS                       R8 R3 K32 ["openScriptAsync"]
       92 GETTABLEKS                       R8 R3 K33 ["tools"]
       94 GETTABLEKS                       R8 R8 K34 ["marketplaceInsertion"]
       96 GETUPVAL                         R9 0
       97 GETTABLEKS                       R9 R9 K0 ["Guest"]
       99 GETTABLEKS                       R9 R9 K35 ["LoadAssetHandlers"]
      101 GETTABLEKS                       R9 R9 K36 ["getRobloxScriptHandler"]
      103 GETIMPORT                        R10 K38 [game]
      105 CALL                             R9 1 1
      106 SETTABLEKS                       R9 R8 K39 ["loadAssetAsync"]
      108 GETTABLEKS                       R8 R3 K33 ["tools"]
      110 GETTABLEKS                       R8 R8 K40 ["materialGen"]
      112 GETUPVAL                         R9 11
      113 GETTABLEKS                       R9 R9 K41 ["create"]
      115 DUPTABLE                         R10 K45 [{"NotificationManager", "Net", "Telemetry"}]
      116 JUMPIFNOT                        R2 ; [+5]
      117 GETUPVAL                         R11 12
      118 GETTABLEKS                       R11 R11 K28 ["get"]
      120 CALL                             R11 0 1
      121 JUMP                             ; [+1]
      122 LOADNIL                          R11
      123 SETTABLEKS                       R11 R10 K42 ["NotificationManager"]
      125 SETTABLEKS                       R1 R10 K43 ["Net"]
      127 GETUPVAL                         R11 5
      128 GETTABLEKS                       R11 R11 K46 ["makeStudioTelemetryEvents"]
      130 MOVE                             R12 R7
      131 CALL                             R11 1 1
      132 SETTABLEKS                       R11 R10 K44 ["Telemetry"]
      134 CALL                             R9 1 1
      135 GETTABLEKS                       R10 R9 K47 ["generateMaterialVariantsAsync"]
      137 SETTABLEKS                       R10 R8 K47 ["generateMaterialVariantsAsync"]
      139 GETTABLEKS                       R10 R9 K48 ["uploadMaterialsAsync"]
      141 SETTABLEKS                       R10 R8 K48 ["uploadMaterialsAsync"]
      143 GETTABLEKS                       R10 R3 K49 ["Destroying"]
      145 NEWCLOSURE                       R12 P11
      146 CAPTURE                          VAL R9
      147 NAMECALL                         R10 R10 K50 ["Once"]
      149 CALL                             R10 2 0
      150 GETUPVAL                         R8 13
      151 MOVE                             R9 R3
      152 MOVE                             R10 R0
      153 CALL                             R8 2 0
      154 GETTABLEKS                       R8 R3 K33 ["tools"]
      156 GETTABLEKS                       R8 R8 K51 ["layoutGen"]
      158 NEWCLOSURE                       R9 P12
      159 CAPTURE                          VAL R0
      160 SETTABLEKS                       R9 R8 K52 ["activateScaleTool"]
      162 JUMPIFNOT                        R4 ; [+4]
      163 GETUPVAL                         R8 14
      164 MOVE                             R9 R3
      165 MOVE                             R10 R0
      166 CALL                             R8 2 0
      167 GETUPVAL                         R8 15
      168 MOVE                             R9 R3
      169 CALL                             R8 1 0
      170 GETUPVAL                         R8 16
      171 MOVE                             R9 R3
      172 CALL                             R8 1 0
      173 GETUPVAL                         R8 4
      174 GETTABLEKS                       R8 R8 K53 ["FFlagAssistantMcpListPlaceTool"]
      176 JUMPIFNOT                        R8 ; [+3]
      177 GETUPVAL                         R8 17
      178 MOVE                             R9 R3
      179 CALL                             R8 1 0
      180 GETUPVAL                         R8 4
      181 GETTABLEKS                       R8 R8 K54 ["FFlagAssistantMcpOpenPlaceTool"]
      183 JUMPIF                           R8 ; [+4]
      184 GETUPVAL                         R8 4
      185 GETTABLEKS                       R8 R8 K55 ["FFlagAssistantBranchServiceTool"]
      187 JUMPIFNOT                        R8 ; [+4]
      188 GETUPVAL                         R8 18
      189 MOVE                             R9 R3
      190 MOVE                             R10 R0
      191 CALL                             R8 2 0
      192 GETUPVAL                         R8 19
      193 CALL                             R8 0 1
      194 JUMPIFNOT                        R8 ; [+33]
      195 GETUPVAL                         R8 20
      196 GETTABLEKS                       R8 R8 K41 ["create"]
      198 MOVE                             R9 R0
      199 CALL                             R8 1 1
      200 GETTABLEKS                       R9 R3 K33 ["tools"]
      202 GETTABLEKS                       R9 R9 K56 ["animationGen"]
      204 GETTABLEKS                       R10 R8 K57 ["generateAnimationAsync"]
      206 SETTABLEKS                       R10 R9 K57 ["generateAnimationAsync"]
      208 GETTABLEKS                       R10 R8 K58 ["publishAnimationHeadlessAsync"]
      210 SETTABLEKS                       R10 R9 K58 ["publishAnimationHeadlessAsync"]
      212 GETUPVAL                         R10 4
      213 GETTABLEKS                       R10 R10 K59 ["FFlagAnimationGenOpenACE"]
      215 JUMPIFNOT                        R10 ; [+4]
      216 GETTABLEKS                       R10 R8 K60 ["openAnimationClipEditorAsync"]
      218 SETTABLEKS                       R10 R9 K60 ["openAnimationClipEditorAsync"]
      220 GETUPVAL                         R10 4
      221 GETTABLEKS                       R10 R10 K61 ["FFlagAssistantAnimationGenShowPublishButton"]
      223 JUMPIFNOT                        R10 ; [+4]
      224 GETTABLEKS                       R10 R8 K62 ["publishAnimationAsync"]
      226 SETTABLEKS                       R10 R9 K62 ["publishAnimationAsync"]
      228 GETUPVAL                         R8 4
      229 GETTABLEKS                       R8 R8 K63 ["FFlagAssistantAnimationFromVideoTool"]
      231 JUMPIF                           R8 ; [+4]
      232 GETUPVAL                         R8 4
      233 GETTABLEKS                       R8 R8 K64 ["FFlagAssistantAnimationFromVideoEnableExternalMCP"]
      235 JUMPIFNOT                        R8 ; [+4]
      236 GETUPVAL                         R8 21
      237 MOVE                             R9 R3
      238 MOVE                             R10 R0
      239 CALL                             R8 2 0
      240 GETUPVAL                         R8 4
      241 GETTABLEKS                       R8 R8 K65 ["FFlagAssistantAvatarAutoSetupTool"]
      243 JUMPIFNOT                        R8 ; [+29]
      244 GETTABLEKS                       R8 R3 K33 ["tools"]
      246 GETTABLEKS                       R8 R8 K66 ["avatarAutoSetup"]
      248 GETUPVAL                         R9 5
      249 GETTABLEKS                       R9 R9 K46 ["makeStudioTelemetryEvents"]
      251 MOVE                             R10 R7
      252 CALL                             R9 1 1
      253 NEWCLOSURE                       R10 P13
      254 CAPTURE                          UPVAL U22
      255 CAPTURE                          VAL R9
      256 SETTABLEKS                       R10 R8 K67 ["autoSetupAsync"]
      258 GETUPVAL                         R10 22
      259 GETTABLEKS                       R10 R10 K68 ["cancelAutoSetup"]
      261 SETTABLEKS                       R10 R8 K68 ["cancelAutoSetup"]
      263 GETUPVAL                         R10 23
      264 GETTABLEKS                       R10 R10 K69 ["getClassificationPlan"]
      266 SETTABLEKS                       R10 R8 K69 ["getClassificationPlan"]
      268 GETUPVAL                         R10 24
      269 GETTABLEKS                       R10 R10 K70 ["findMissing"]
      271 SETTABLEKS                       R10 R8 K71 ["getMissingStageRequirements"]
      273 GETUPVAL                         R8 4
      274 GETTABLEKS                       R8 R8 K72 ["FFlagAssistantAvatarGenTool"]
      276 JUMPIFNOT                        R8 ; [+9]
      277 GETTABLEKS                       R8 R3 K33 ["tools"]
      279 GETTABLEKS                       R8 R8 K73 ["avatarGen"]
      281 GETUPVAL                         R9 25
      282 GETTABLEKS                       R9 R9 K74 ["generateAvatarAsync"]
      284 SETTABLEKS                       R9 R8 K74 ["generateAvatarAsync"]
      286 GETTABLEKS                       R8 R3 K33 ["tools"]
      288 GETTABLEKS                       R8 R8 K75 ["uploadImage"]
      290 DUPCLOSURE                       R9 K76 [PROTO_194]
      291 CAPTURE                          UPVAL U26
      292 SETTABLEKS                       R9 R8 K77 ["publishAssetAsync"]
      294 DUPCLOSURE                       R9 K78 [PROTO_196]
      295 CAPTURE                          UPVAL U4
      296 CAPTURE                          UPVAL U27
      297 CAPTURE                          UPVAL U28
      298 CAPTURE                          UPVAL U2
      299 CAPTURE                          UPVAL U29
      300 SETTABLEKS                       R9 R8 K79 ["searchAssetAsync"]
      302 DUPCLOSURE                       R8 K80 [PROTO_198]
      303 CAPTURE                          UPVAL U30
      304 SETTABLEKS                       R8 R3 K81 ["hasInternalPermission"]
      306 DUPCLOSURE                       R8 K82 [PROTO_200]
      307 CAPTURE                          UPVAL U27
      308 CAPTURE                          UPVAL U31
      309 SETTABLEKS                       R8 R3 K83 ["fetchSystemPromptAsync"]
      311 GETUPVAL                         R8 32
      312 MOVE                             R9 R3
      313 MOVE                             R10 R0
      314 CALL                             R8 2 0
      315 GETUPVAL                         R8 33
      316 MOVE                             R9 R3
      317 CALL                             R8 1 0
      318 GETUPVAL                         R8 34
      319 MOVE                             R9 R3
      320 MOVE                             R10 R0
      321 CALL                             R8 2 0
      322 GETUPVAL                         R8 4
      323 GETTABLEKS                       R8 R8 K84 ["FFlagAssistantActivatePluginTool"]
      325 JUMPIFNOT                        R8 ; [+4]
      326 GETUPVAL                         R8 35
      327 MOVE                             R9 R3
      328 MOVE                             R10 R0
      329 CALL                             R8 2 0
      330 GETUPVAL                         R8 36
      331 CALL                             R8 0 0
      332 DUPCLOSURE                       R8 K85 [PROTO_201]
      333 GETUPVAL                         R10 37
      334 JUMPIF                           R10 ; [+3]
      335 GETUPVAL                         R10 38
      336 CALL                             R10 0 1
      337 SETUPVAL                         R10 37
      338 GETUPVAL                         R9 37
      339 DUPTABLE                         R10 K88 [{"startAsync", "getStatusAsync"}]
      340 NEWCLOSURE                       R11 P19
      341 CAPTURE                          UPVAL U39
      342 CAPTURE                          UPVAL U27
      343 CAPTURE                          VAL R9
      344 SETTABLEKS                       R11 R10 K86 ["startAsync"]
      346 NEWCLOSURE                       R11 P20
      347 CAPTURE                          UPVAL U27
      348 CAPTURE                          VAL R9
      349 CAPTURE                          VAL R8
      350 SETTABLEKS                       R11 R10 K87 ["getStatusAsync"]
      352 SETTABLEKS                       R10 R3 K89 ["imageGeneration"]
      354 DUPTABLE                         R10 K88 [{"startAsync", "getStatusAsync"}]
      355 NEWCLOSURE                       R11 P21
      356 CAPTURE                          UPVAL U39
      357 CAPTURE                          UPVAL U27
      358 CAPTURE                          VAL R9
      359 SETTABLEKS                       R11 R10 K86 ["startAsync"]
      361 NEWCLOSURE                       R11 P22
      362 CAPTURE                          UPVAL U27
      363 CAPTURE                          VAL R9
      364 CAPTURE                          UPVAL U40
      365 SETTABLEKS                       R11 R10 K87 ["getStatusAsync"]
      367 SETTABLEKS                       R10 R3 K90 ["texturePreview"]
      369 GETUPVAL                         R10 40
      370 GETTABLEKS                       R10 R10 K91 ["SegmentationSuggestionOps"]
      372 GETTABLEKS                       R10 R10 K92 ["apiFromClient"]
      374 GETTABLEKS                       R11 R9 K93 ["SegmentationSuggestion"]
      376 CALL                             R10 1 1
      377 DUPTABLE                         R11 K95 [{"suggestAsync"}]
      378 NEWCLOSURE                       R12 P23
      379 CAPTURE                          UPVAL U40
      380 CAPTURE                          VAL R10
      381 CAPTURE                          UPVAL U27
      382 CAPTURE                          UPVAL U4
      383 SETTABLEKS                       R12 R11 K94 ["suggestAsync"]
      385 SETTABLEKS                       R11 R3 K96 ["segmentationSuggestion"]
      387 GETTABLEKS                       R11 R9 K97 ["SegmentMesh"]
      389 GETTABLEKS                       R12 R9 K98 ["TextureGeneration"]
      391 DUPCLOSURE                       R13 K99 [PROTO_211]
      392 CAPTURE                          UPVAL U40
      393 CAPTURE                          UPVAL U6
      394 DUPTABLE                         R14 K100 [{"startAsync", "getStatusAsync", "publishAssetAsync", "loadAssetAsync"}]
      395 NEWCLOSURE                       R15 P25
      396 CAPTURE                          UPVAL U27
      397 CAPTURE                          VAL R11
      398 CAPTURE                          UPVAL U40
      399 CAPTURE                          VAL R13
      400 SETTABLEKS                       R15 R14 K86 ["startAsync"]
      402 NEWCLOSURE                       R15 P26
      403 CAPTURE                          UPVAL U27
      404 CAPTURE                          VAL R11
      405 CAPTURE                          VAL R13
      406 SETTABLEKS                       R15 R14 K87 ["getStatusAsync"]
      408 NEWCLOSURE                       R15 P27
      409 CAPTURE                          UPVAL U4
      410 CAPTURE                          UPVAL U41
      411 CAPTURE                          UPVAL U27
      412 CAPTURE                          VAL R11
      413 SETTABLEKS                       R15 R14 K77 ["publishAssetAsync"]
      415 DUPCLOSURE                       R15 K101 [PROTO_218]
      416 CAPTURE                          UPVAL U0
      417 SETTABLEKS                       R15 R14 K39 ["loadAssetAsync"]
      419 SETTABLEKS                       R14 R3 K102 ["segmentMesh"]
      421 DUPTABLE                         R14 K100 [{"startAsync", "getStatusAsync", "publishAssetAsync", "loadAssetAsync"}]
      422 NEWCLOSURE                       R15 P29
      423 CAPTURE                          UPVAL U39
      424 CAPTURE                          UPVAL U27
      425 CAPTURE                          VAL R12
      426 CAPTURE                          UPVAL U40
      427 SETTABLEKS                       R15 R14 K86 ["startAsync"]
      429 NEWCLOSURE                       R15 P30
      430 CAPTURE                          UPVAL U27
      431 CAPTURE                          VAL R12
      432 SETTABLEKS                       R15 R14 K87 ["getStatusAsync"]
      434 NEWCLOSURE                       R15 P31
      435 CAPTURE                          UPVAL U4
      436 CAPTURE                          UPVAL U41
      437 CAPTURE                          UPVAL U27
      438 CAPTURE                          VAL R12
      439 SETTABLEKS                       R15 R14 K77 ["publishAssetAsync"]
      441 DUPCLOSURE                       R15 K103 [PROTO_225]
      442 CAPTURE                          UPVAL U0
      443 SETTABLEKS                       R15 R14 K39 ["loadAssetAsync"]
      445 SETTABLEKS                       R14 R3 K104 ["textureGeneration"]
      447 GETTABLEKS                       R14 R9 K105 ["SceneGeneration"]
      449 DUPTABLE                         R15 K88 [{"startAsync", "getStatusAsync"}]
      450 NEWCLOSURE                       R16 P33
      451 CAPTURE                          UPVAL U39
      452 CAPTURE                          UPVAL U27
      453 CAPTURE                          VAL R14
      454 CAPTURE                          UPVAL U6
      455 CAPTURE                          UPVAL U42
      456 CAPTURE                          UPVAL U4
      457 SETTABLEKS                       R16 R15 K86 ["startAsync"]
      459 NEWCLOSURE                       R16 P34
      460 CAPTURE                          UPVAL U27
      461 CAPTURE                          VAL R14
      462 SETTABLEKS                       R16 R15 K87 ["getStatusAsync"]
      464 SETTABLEKS                       R15 R3 K106 ["sceneGeneration"]
      466 GETUPVAL                         R15 4
      467 GETTABLEKS                       R15 R15 K107 ["FFlagAssistantSavePlaceTool"]
      469 JUMPIF                           R15 ; [+4]
      470 GETUPVAL                         R15 4
      471 GETTABLEKS                       R15 R15 K55 ["FFlagAssistantBranchServiceTool"]
      473 JUMPIFNOT                        R15 ; [+20]
      474 DUPTABLE                         R15 K112 [{"saveAsync", "saveVersionNotesAsync", "getMaxNotesTitleLength", "validateVersionNotesAsync"}]
      475 NEWCLOSURE                       R16 P35
      476 CAPTURE                          VAL R0
      477 SETTABLEKS                       R16 R15 K108 ["saveAsync"]
      479 NEWCLOSURE                       R16 P36
      480 CAPTURE                          VAL R0
      481 SETTABLEKS                       R16 R15 K109 ["saveVersionNotesAsync"]
      483 DUPCLOSURE                       R16 K113 [PROTO_233]
      484 SETTABLEKS                       R16 R15 K110 ["getMaxNotesTitleLength"]
      486 DUPCLOSURE                       R16 K114 [PROTO_234]
      487 CAPTURE                          UPVAL U2
      488 CAPTURE                          UPVAL U6
      489 CAPTURE                          UPVAL U43
      490 SETTABLEKS                       R16 R15 K111 ["validateVersionNotesAsync"]
      492 SETTABLEKS                       R15 R3 K115 ["placeSaving"]
      494 DUPCLOSURE                       R15 K116 [PROTO_235]
      495 CAPTURE                          UPVAL U30
      496 SETTABLEKS                       R15 R3 K117 ["copyToClipboard"]
      498 DUPCLOSURE                       R15 K118 [PROTO_236]
      499 CAPTURE                          UPVAL U30
      500 SETTABLEKS                       R15 R3 K119 ["getClassIcon"]
      502 NEWCLOSURE                       R15 P41
      503 CAPTURE                          VAL R0
      504 SETTABLEKS                       R15 R3 K120 ["browseAssetsAsync"]
      506 NEWCLOSURE                       R15 P42
      507 CAPTURE                          VAL R0
      508 CAPTURE                          UPVAL U44
      509 SETTABLEKS                       R15 R3 K121 ["openAssetManager"]
      511 GETUPVAL                         R15 0
      512 GETTABLEKS                       R15 R15 K0 ["Guest"]
      514 GETTABLEKS                       R15 R15 K122 ["RecordingHandlers"]
      516 GETTABLEKS                       R15 R15 K123 ["getPluginHandlers"]
      518 GETUPVAL                         R16 45
      519 CALL                             R15 1 1
      520 GETTABLEKS                       R16 R15 K124 ["startRecording"]
      522 SETTABLEKS                       R16 R3 K124 ["startRecording"]
      524 GETTABLEKS                       R16 R15 K125 ["endRecording"]
      526 SETTABLEKS                       R16 R3 K125 ["endRecording"]
      528 DUPCLOSURE                       R16 K126 [PROTO_241]
      529 CAPTURE                          UPVAL U10
      530 SETTABLEKS                       R16 R3 K127 ["getScriptSource"]
      532 DUPCLOSURE                       R16 K128 [PROTO_243]
      533 CAPTURE                          UPVAL U30
      534 SETTABLEKS                       R16 R3 K129 ["getUserId"]
      536 JUMPIFNOT                        R4 ; [+43]
      537 LOADK                            R18 K130 ["GameId"]
      538 GETIMPORT                        R19 K38 [game]
      540 GETTABLEKS                       R19 R19 K130 ["GameId"]
      542 NAMECALL                         R16 R0 K131 ["SetItem"]
      544 CALL                             R16 3 0
      545 GETIMPORT                        R16 K38 [game]
      547 LOADK                            R18 K130 ["GameId"]
      548 NAMECALL                         R16 R16 K132 ["GetPropertyChangedSignal"]
      550 CALL                             R16 2 1
      551 NEWCLOSURE                       R18 P45
      552 CAPTURE                          VAL R0
      553 NAMECALL                         R16 R16 K133 ["Connect"]
      555 CALL                             R16 2 0
      556 GETUPVAL                         R16 4
      557 GETTABLEKS                       R16 R16 K134 ["FFlagAssistantMcpCapturePerTurn"]
      559 JUMPIFNOT                        R16 ; [+25]
      560 LOADK                            R18 K135 ["PlaceId"]
      561 GETIMPORT                        R19 K38 [game]
      563 GETTABLEKS                       R19 R19 K135 ["PlaceId"]
      565 NAMECALL                         R16 R0 K131 ["SetItem"]
      567 CALL                             R16 3 0
      568 GETIMPORT                        R16 K38 [game]
      570 LOADK                            R18 K135 ["PlaceId"]
      571 NAMECALL                         R16 R16 K132 ["GetPropertyChangedSignal"]
      573 CALL                             R16 2 1
      574 NEWCLOSURE                       R18 P46
      575 CAPTURE                          VAL R0
      576 NAMECALL                         R16 R16 K133 ["Connect"]
      578 CALL                             R16 2 0
      579 JUMP                             ; [+5]
      580 JUMPIFNOT                        R2 ; [+4]
      581 NEWCLOSURE                       R16 P47
      582 CAPTURE                          VAL R0
      583 SETTABLEKS                       R16 R3 K136 ["getGameId"]
      585 DUPCLOSURE                       R16 K137 [PROTO_248]
      586 CAPTURE                          UPVAL U46
      587 SETTABLEKS                       R16 R3 K138 ["startStopPlayAsync"]
      589 NEWCLOSURE                       R16 P49
      590 CAPTURE                          VAL R0
      591 SETTABLEKS                       R16 R3 K139 ["getTeamTestSessionBridge"]
      593 LOADNIL                          R16
      594 NEWCLOSURE                       R17 P50
      595 CAPTURE                          REF R16
      596 CAPTURE                          VAL R3
      597 CAPTURE                          UPVAL U47
      598 SETTABLEKS                       R17 R3 K140 ["getTeamTestSessionsClient"]
      600 NEWCLOSURE                       R17 P51
      601 CAPTURE                          VAL R0
      602 SETTABLEKS                       R17 R3 K141 ["getPlaceSessionBridge"]
      604 DUPCLOSURE                       R17 K142 [PROTO_256]
      605 CAPTURE                          UPVAL U48
      606 SETTABLEKS                       R17 R3 K143 ["subscribeOutput"]
      608 DUPCLOSURE                       R17 K144 [PROTO_257]
      609 CAPTURE                          UPVAL U49
      610 SETTABLEKS                       R17 R3 K145 ["subscribeGameLoaded"]
      612 DUPCLOSURE                       R17 K146 [PROTO_258]
      613 CAPTURE                          UPVAL U50
      614 SETTABLEKS                       R17 R3 K147 ["subscribeGameStopped"]
      616 DUPCLOSURE                       R17 K148 [PROTO_259]
      617 CAPTURE                          UPVAL U51
      618 SETTABLEKS                       R17 R3 K149 ["getStudioPlayState"]
      620 DUPCLOSURE                       R17 K150 [PROTO_260]
      621 CAPTURE                          UPVAL U51
      622 SETTABLEKS                       R17 R3 K151 ["getFocusedDataModelType"]
      624 DUPCLOSURE                       R17 K152 [PROTO_261]
      625 CAPTURE                          UPVAL U51
      626 SETTABLEKS                       R17 R3 K153 ["isEditDataModelAvailable"]
      628 GETUPVAL                         R17 4
      629 GETTABLEKS                       R17 R17 K154 ["FFlagAssistantRestoreMostRecentThread"]
      631 JUMPIF                           R17 ; [+12]
      632 GETUPVAL                         R17 4
      633 GETTABLEKS                       R17 R17 K155 ["FFlagAssistantBuildParityUXExp"]
      635 JUMPIF                           R17 ; [+8]
      636 GETUPVAL                         R17 4
      637 GETTABLEKS                       R17 R17 K156 ["FFlagAssistantBuildParityUX"]
      639 JUMPIF                           R17 ; [+4]
      640 GETUPVAL                         R17 4
      641 GETTABLEKS                       R17 R17 K157 ["FFlagAssistantForceBuildParityUXForInternal"]
      643 JUMPIFNOT                        R17 ; [+4]
      644 DUPCLOSURE                       R17 K158 [PROTO_262]
      645 CAPTURE                          UPVAL U51
      646 SETTABLEKS                       R17 R3 K159 ["subscribeEditDataModelAvailabilityChanged"]
      648 GETUPVAL                         R17 52
      649 MOVE                             R18 R0
      650 MOVE                             R19 R1
      651 MOVE                             R20 R3
      652 CALL                             R17 3 0
      653 GETUPVAL                         R17 53
      654 MOVE                             R18 R1
      655 MOVE                             R19 R3
      656 CALL                             R17 2 0
      657 GETUPVAL                         R17 4
      658 GETTABLEKS                       R17 R17 K160 ["FFlagAssistantMcpListStudiosTool"]
      660 JUMPIFNOT                        R17 ; [+5]
      661 GETUPVAL                         R17 54
      662 MOVE                             R18 R0
      663 MOVE                             R19 R1
      664 MOVE                             R20 R3
      665 CALL                             R17 3 0
      666 NEWCLOSURE                       R18 P59
      667 CAPTURE                          VAL R0
      668 FASTPCALL                        pcall 1 ; [+2]
      669 GETIMPORT                        R17 K16 [pcall]
      671 CALL                             R17 1 2
      672 JUMPIFNOT                        R17 ; [+3]
      673 JUMPIFNOT                        R18 ; [+2]
      674 SETTABLEKS                       R18 R3 K161 ["assetAccessController"]
      676 GETUPVAL                         R19 4
      677 GETTABLEKS                       R19 R19 K162 ["FFlagAssistantInsertAssetSandboxScripts"]
      679 JUMPIFNOT                        R19 ; [+9]
      680 NEWCLOSURE                       R20 P60
      681 CAPTURE                          VAL R0
      682 FASTPCALL                        pcall 1 ; [+2]
      683 GETIMPORT                        R19 K16 [pcall]
      685 CALL                             R19 1 2
      686 JUMPIFNOT                        R20 ; [+2]
      687 SETTABLEKS                       R20 R3 K163 ["capabilitiesHandler"]
      689 DUPCLOSURE                       R19 K164 [PROTO_265]
      690 CAPTURE                          UPVAL U55
      691 SETTABLEKS                       R19 R3 K165 ["startMultiPlayerTest"]
      693 DUPCLOSURE                       R19 K166 [PROTO_266]
      694 CAPTURE                          UPVAL U55
      695 SETTABLEKS                       R19 R3 K167 ["stopMultiPlayerTest"]
      697 DUPCLOSURE                       R19 K168 [PROTO_267]
      698 CAPTURE                          UPVAL U55
      699 SETTABLEKS                       R19 R3 K169 ["isInMultiPlayerTest"]
      701 DUPCLOSURE                       R19 K170 [PROTO_269]
      702 CAPTURE                          UPVAL U55
      703 SETTABLEKS                       R19 R3 K171 ["subscribeStopMultiPlayerTestStateChanged"]
      705 DUPCLOSURE                       R19 K172 [PROTO_270]
      706 CAPTURE                          UPVAL U55
      707 SETTABLEKS                       R19 R3 K173 ["createMultiPlayersServer"]
      709 DUPCLOSURE                       R19 K174 [PROTO_271]
      710 CAPTURE                          UPVAL U55
      711 SETTABLEKS                       R19 R3 K175 ["createMultiPlayersClient"]
      713 DUPCLOSURE                       R19 K176 [PROTO_272]
      714 CAPTURE                          UPVAL U3
      715 SETTABLEKS                       R19 R3 K177 ["getExperimentFeatureEnabled"]
      717 DUPCLOSURE                       R19 K178 [PROTO_273]
      718 CAPTURE                          UPVAL U3
      719 SETTABLEKS                       R19 R3 K179 ["onceExperimentFeatureEnabled"]
      721 DUPCLOSURE                       R19 K180 [PROTO_274]
      722 CAPTURE                          UPVAL U56
      723 SETTABLEKS                       R19 R3 K181 ["getStudioState"]
      725 CLOSEUPVALS                      R16
      726 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R2 K5 [game]
        9 GETTABLEKS                       R2 R2 K6 ["GetService"]
       11 GETIMPORT                        R3 K5 [game]
       13 LOADK                            R4 K7 ["ScriptEditorService"]
       14 FASTPCALL                        pcall 3 ; [+2]
       15 GETIMPORT                        R1 K9 [pcall]
       17 CALL                             R1 3 2
       18 GETIMPORT                        R3 K5 [game]
       20 LOADK                            R5 K10 ["BrowserService"]
       21 NAMECALL                         R3 R3 K6 ["GetService"]
       23 CALL                             R3 2 1
       24 GETIMPORT                        R4 K5 [game]
       26 LOADK                            R6 K11 ["ChangeHistoryService"]
       27 NAMECALL                         R4 R4 K6 ["GetService"]
       29 CALL                             R4 2 1
       30 GETIMPORT                        R6 K5 [game]
       32 GETTABLEKS                       R6 R6 K6 ["GetService"]
       34 GETIMPORT                        R7 K5 [game]
       36 LOADK                            R8 K12 ["AnimationFromVideoCreatorService"]
       37 FASTPCALL                        pcall 3 ; [+2]
       38 GETIMPORT                        R5 K9 [pcall]
       40 CALL                             R5 3 2
       41 GETIMPORT                        R8 K5 [game]
       43 GETTABLEKS                       R8 R8 K6 ["GetService"]
       45 GETIMPORT                        R9 K5 [game]
       47 LOADK                            R10 K13 ["AssetImportService"]
       48 FASTPCALL                        pcall 3 ; [+2]
       49 GETIMPORT                        R7 K9 [pcall]
       51 CALL                             R7 3 2
       52 GETIMPORT                        R10 K5 [game]
       54 GETTABLEKS                       R10 R10 K6 ["GetService"]
       56 GETIMPORT                        R11 K5 [game]
       58 LOADK                            R12 K14 ["GenerationService"]
       59 FASTPCALL                        pcall 3 ; [+2]
       60 GETIMPORT                        R9 K9 [pcall]
       62 CALL                             R9 3 2
       63 GETIMPORT                        R11 K5 [game]
       65 LOADK                            R13 K15 ["HttpRbxApiService"]
       66 NAMECALL                         R11 R11 K6 ["GetService"]
       68 CALL                             R11 2 1
       69 GETIMPORT                        R12 K5 [game]
       71 LOADK                            R14 K16 ["HttpService"]
       72 NAMECALL                         R12 R12 K6 ["GetService"]
       74 CALL                             R12 2 1
       75 GETIMPORT                        R13 K5 [game]
       77 LOADK                            R15 K17 ["InsertService"]
       78 NAMECALL                         R13 R13 K6 ["GetService"]
       80 CALL                             R13 2 1
       81 GETIMPORT                        R14 K5 [game]
       83 LOADK                            R16 K18 ["LogService"]
       84 NAMECALL                         R14 R14 K6 ["GetService"]
       86 CALL                             R14 2 1
       87 GETIMPORT                        R15 K5 [game]
       89 LOADK                            R17 K19 ["PlacesService"]
       90 NAMECALL                         R15 R15 K6 ["GetService"]
       92 CALL                             R15 2 1
       93 GETIMPORT                        R17 K5 [game]
       95 GETTABLEKS                       R17 R17 K6 ["GetService"]
       97 GETIMPORT                        R18 K5 [game]
       99 LOADK                            R19 K20 ["PluginManagementService"]
      100 FASTPCALL                        pcall 3 ; [+2]
      101 GETIMPORT                        R16 K9 [pcall]
      103 CALL                             R16 3 2
      104 GETIMPORT                        R18 K5 [game]
      106 LOADK                            R20 K21 ["PublishService"]
      107 NAMECALL                         R18 R18 K6 ["GetService"]
      109 CALL                             R18 2 1
      110 GETIMPORT                        R19 K5 [game]
      112 LOADK                            R21 K22 ["RunService"]
      113 NAMECALL                         R19 R19 K6 ["GetService"]
      115 CALL                             R19 2 1
      116 GETIMPORT                        R20 K5 [game]
      118 LOADK                            R22 K23 ["Selection"]
      119 NAMECALL                         R20 R20 K6 ["GetService"]
      121 CALL                             R20 2 1
      122 GETIMPORT                        R21 K5 [game]
      124 LOADK                            R23 K24 ["SoundService"]
      125 NAMECALL                         R21 R21 K6 ["GetService"]
      127 CALL                             R21 2 1
      128 GETIMPORT                        R22 K5 [game]
      130 LOADK                            R24 K25 ["StudioAssetService"]
      131 NAMECALL                         R22 R22 K6 ["GetService"]
      133 CALL                             R22 2 1
      134 GETIMPORT                        R24 K5 [game]
      136 GETTABLEKS                       R24 R24 K6 ["GetService"]
      138 GETIMPORT                        R25 K5 [game]
      140 LOADK                            R26 K26 ["StudioCaptureService"]
      141 FASTPCALL                        pcall 3 ; [+2]
      142 GETIMPORT                        R23 K9 [pcall]
      144 CALL                             R23 3 2
      145 GETIMPORT                        R25 K5 [game]
      147 LOADK                            R27 K27 ["StudioService"]
      148 NAMECALL                         R25 R25 K6 ["GetService"]
      150 CALL                             R25 2 1
      151 GETIMPORT                        R26 K5 [game]
      153 LOADK                            R28 K28 ["UniqueIdLookupService"]
      154 NAMECALL                         R26 R26 K6 ["GetService"]
      156 CALL                             R26 2 1
      157 GETTABLEKS                       R27 R0 K29 ["Packages"]
      159 GETIMPORT                        R28 K31 [require]
      161 GETTABLEKS                       R29 R27 K32 ["AssistantUI"]
      163 CALL                             R28 1 1
      164 GETIMPORT                        R29 K31 [require]
      166 GETTABLEKS                       R30 R27 K33 ["Bin"]
      168 CALL                             R29 1 1
      169 GETIMPORT                        R30 K31 [require]
      171 GETTABLEKS                       R31 R27 K34 ["DMNetworking"]
      173 CALL                             R30 1 1
      174 GETIMPORT                        R31 K31 [require]
      176 GETTABLEKS                       R32 R27 K35 ["Framework"]
      178 CALL                             R31 1 1
      179 GETIMPORT                        R32 K31 [require]
      181 GETTABLEKS                       R33 R27 K36 ["Gen3dCore"]
      183 CALL                             R32 1 1
      184 GETIMPORT                        R33 K31 [require]
      186 GETTABLEKS                       R34 R27 K37 ["HttpWrapper"]
      188 CALL                             R33 1 1
      189 GETIMPORT                        R34 K31 [require]
      191 GETTABLEKS                       R35 R27 K38 ["ModelContextProtocol"]
      193 CALL                             R34 1 1
      194 GETIMPORT                        R35 K31 [require]
      196 GETTABLEKS                       R36 R27 K39 ["OpenApiCreatorHomeApi"]
      198 CALL                             R35 1 1
      199 GETIMPORT                        R36 K31 [require]
      201 GETTABLEKS                       R37 R27 K40 ["OpenApiCreatorInventoryApi"]
      203 CALL                             R36 1 1
      204 GETIMPORT                        R37 K31 [require]
      206 GETTABLEKS                       R38 R27 K41 ["OpenApiCubeGenerationGateway"]
      208 CALL                             R37 1 1
      209 GETIMPORT                        R38 K31 [require]
      211 GETTABLEKS                       R39 R27 K42 ["OpenApiMcpAssistantApi"]
      213 CALL                             R38 1 1
      214 GETIMPORT                        R39 K31 [require]
      216 GETTABLEKS                       R40 R27 K43 ["OpenApiMcpAssistantStorageApi"]
      218 CALL                             R39 1 1
      219 GETIMPORT                        R40 K31 [require]
      221 GETTABLEKS                       R41 R27 K44 ["Promise"]
      223 CALL                             R40 1 1
      224 GETIMPORT                        R41 K31 [require]
      226 GETTABLEKS                       R42 R27 K45 ["StudioFoundation"]
      228 CALL                             R41 1 1
      229 GETIMPORT                        R42 K31 [require]
      231 GETTABLEKS                       R43 R27 K46 ["TeamTestSessions"]
      233 CALL                             R42 1 1
      234 GETIMPORT                        R43 K31 [require]
      236 GETTABLEKS                       R44 R0 K47 ["Src"]
      238 GETTABLEKS                       R44 R44 K48 ["Util"]
      240 GETTABLEKS                       R44 R44 K49 ["AvatarAutoSetup"]
      242 GETTABLEKS                       R44 R44 K50 ["Orchestrator"]
      244 CALL                             R43 1 1
      245 GETIMPORT                        R44 K31 [require]
      247 GETTABLEKS                       R45 R0 K47 ["Src"]
      249 GETTABLEKS                       R45 R45 K48 ["Util"]
      251 GETTABLEKS                       R45 R45 K51 ["AvatarGen"]
      253 GETTABLEKS                       R45 R45 K50 ["Orchestrator"]
      255 CALL                             R44 1 1
      256 GETIMPORT                        R45 K31 [require]
      258 GETTABLEKS                       R46 R0 K47 ["Src"]
      260 GETTABLEKS                       R46 R46 K48 ["Util"]
      262 GETTABLEKS                       R46 R46 K49 ["AvatarAutoSetup"]
      264 GETTABLEKS                       R46 R46 K52 ["ClassificationTargetUtils"]
      266 CALL                             R45 1 1
      267 GETIMPORT                        R46 K31 [require]
      269 GETTABLEKS                       R47 R0 K47 ["Src"]
      271 GETTABLEKS                       R47 R47 K48 ["Util"]
      273 GETTABLEKS                       R47 R47 K53 ["ExperimentFeature"]
      275 CALL                             R46 1 1
      276 GETIMPORT                        R47 K31 [require]
      278 GETTABLEKS                       R48 R0 K47 ["Src"]
      280 GETTABLEKS                       R48 R48 K54 ["Flags"]
      282 CALL                             R47 1 1
      283 GETIMPORT                        R48 K31 [require]
      285 GETTABLEKS                       R49 R0 K47 ["Src"]
      287 GETTABLEKS                       R49 R49 K48 ["Util"]
      289 GETTABLEKS                       R49 R49 K55 ["GameLoadedNotifier"]
      291 CALL                             R48 1 1
      292 GETIMPORT                        R49 K31 [require]
      294 GETTABLEKS                       R50 R0 K47 ["Src"]
      296 GETTABLEKS                       R50 R50 K48 ["Util"]
      298 GETTABLEKS                       R50 R50 K56 ["GameStoppedNotifier"]
      300 CALL                             R49 1 1
      301 GETIMPORT                        R50 K31 [require]
      303 GETTABLEKS                       R51 R0 K47 ["Src"]
      305 GETTABLEKS                       R51 R51 K48 ["Util"]
      307 GETTABLEKS                       R51 R51 K57 ["NotificationManagerStore"]
      309 CALL                             R50 1 1
      310 GETIMPORT                        R51 K31 [require]
      312 GETTABLEKS                       R52 R0 K47 ["Src"]
      314 GETTABLEKS                       R52 R52 K48 ["Util"]
      316 GETTABLEKS                       R52 R52 K49 ["AvatarAutoSetup"]
      318 GETTABLEKS                       R52 R52 K58 ["StageRequirements"]
      320 CALL                             R51 1 1
      321 GETIMPORT                        R52 K31 [require]
      323 GETTABLEKS                       R53 R0 K47 ["Src"]
      325 GETTABLEKS                       R53 R53 K48 ["Util"]
      327 GETTABLEKS                       R53 R53 K59 ["StudioAnimationGen"]
      329 CALL                             R52 1 1
      330 GETIMPORT                        R53 K31 [require]
      332 GETTABLEKS                       R54 R0 K47 ["Src"]
      334 GETTABLEKS                       R54 R54 K48 ["Util"]
      336 GETTABLEKS                       R54 R54 K60 ["StudioEndpointUtil"]
      338 CALL                             R53 1 1
      339 GETIMPORT                        R54 K31 [require]
      341 GETTABLEKS                       R55 R0 K47 ["Src"]
      343 GETTABLEKS                       R55 R55 K61 ["Host"]
      345 GETTABLEKS                       R55 R55 K62 ["Resources"]
      347 GETTABLEKS                       R55 R55 K63 ["StudioEventLogger"]
      349 CALL                             R54 1 1
      350 GETIMPORT                        R55 K31 [require]
      352 GETTABLEKS                       R56 R0 K47 ["Src"]
      354 GETTABLEKS                       R56 R56 K64 ["Components"]
      356 GETTABLEKS                       R56 R56 K65 ["Contexts"]
      358 GETTABLEKS                       R56 R56 K66 ["StudioLLM"]
      360 GETTABLEKS                       R56 R56 K67 ["StudioLLMSystemReminder"]
      362 CALL                             R55 1 1
      363 GETIMPORT                        R56 K31 [require]
      365 GETTABLEKS                       R57 R0 K47 ["Src"]
      367 GETTABLEKS                       R57 R57 K48 ["Util"]
      369 GETTABLEKS                       R57 R57 K68 ["StudioMaterialGenerator"]
      371 CALL                             R56 1 1
      372 GETIMPORT                        R57 K31 [require]
      374 GETTABLEKS                       R58 R0 K47 ["Src"]
      376 GETTABLEKS                       R58 R58 K48 ["Util"]
      378 GETTABLEKS                       R58 R58 K69 ["StudioState"]
      380 CALL                             R57 1 1
      381 GETIMPORT                        R58 K31 [require]
      383 GETTABLEKS                       R59 R0 K47 ["Src"]
      385 GETTABLEKS                       R59 R59 K48 ["Util"]
      387 GETTABLEKS                       R59 R59 K70 ["createAssetUploadApi"]
      389 CALL                             R58 1 1
      390 GETIMPORT                        R59 K31 [require]
      392 GETTABLEKS                       R60 R0 K47 ["Src"]
      394 GETTABLEKS                       R60 R60 K48 ["Util"]
      396 GETTABLEKS                       R60 R60 K71 ["createGatewayClient"]
      398 CALL                             R59 1 1
      399 GETIMPORT                        R60 K31 [require]
      401 GETTABLEKS                       R61 R0 K47 ["Src"]
      403 GETTABLEKS                       R61 R61 K48 ["Util"]
      405 GETTABLEKS                       R61 R61 K72 ["createStudioInstancePicker"]
      407 CALL                             R60 1 1
      408 GETIMPORT                        R61 K31 [require]
      410 GETTABLEKS                       R62 R0 K47 ["Src"]
      412 GETTABLEKS                       R62 R62 K48 ["Util"]
      414 GETTABLEKS                       R62 R62 K73 ["mergeSceneAdminOptions"]
      416 CALL                             R61 1 1
      417 GETTABLEKS                       R62 R30 K74 ["Remote"]
      419 GETTABLEKS                       R63 R41 K48 ["Util"]
      421 GETTABLEKS                       R63 R63 K75 ["StudioUri"]
      423 GETTABLEKS                       R64 R28 K76 ["FlagUtils"]
      425 GETTABLEKS                       R64 R64 K77 ["getIsAnimationGenEnabled"]
      427 GETTABLEKS                       R65 R32 K78 ["Constants"]
      429 GETTABLEKS                       R65 R65 K79 ["AssetRequiredErrors"]
      431 GETTABLEKS                       R66 R31 K80 ["Http"]
      433 GETTABLEKS                       R66 R66 K81 ["Networking"]
      435 GETTABLEKS                       R66 R66 K82 ["new"]
      437 DUPTABLE                         R67 K86 [{["isInternal"] = True, ["loggingLevel"]}]
      438 GETTABLEKS                       R69 R47 K87 ["FFlagDebugLogAssistantUI"]
      440 JUMPIFNOT                        R69 ; [+2]
      441 LOADN                            R68 4
      442 JUMP                             ; [+1]
      443 LOADN                            R68 0
      444 SETTABLEKS                       R68 R67 K85 ["loggingLevel"]
      446 CALL                             R66 1 1
      447 GETTABLEKS                       R67 R31 K88 ["Url"]
      449 GETTABLEKS                       R68 R67 K82 ["new"]
      451 LOADNIL                          R69
      452 CALL                             R68 1 1
      453 LOADB                            R69 0
      454 NEWCLOSURE                       R70 P0
      455 CAPTURE                          REF R69
      456 CAPTURE                          VAL R59
      457 NEWCLOSURE                       R71 P1
      458 CAPTURE                          VAL R32
      459 CAPTURE                          VAL R58
      460 CAPTURE                          REF R69
      461 CAPTURE                          VAL R59
      462 CAPTURE                          VAL R53
      463 CAPTURE                          VAL R47
      464 DUPCLOSURE                       R72 K89 [PROTO_3]
      465 CAPTURE                          VAL R27
      466 CAPTURE                          VAL R33
      467 CAPTURE                          VAL R34
      468 DUPCLOSURE                       R73 K90 [PROTO_62]
      469 CAPTURE                          VAL R17
      470 CAPTURE                          VAL R19
      471 CAPTURE                          VAL R24
      472 CAPTURE                          VAL R40
      473 CAPTURE                          VAL R68
      474 CAPTURE                          VAL R12
      475 CAPTURE                          VAL R11
      476 CAPTURE                          VAL R47
      477 CAPTURE                          VAL R25
      478 CAPTURE                          VAL R18
      479 CAPTURE                          VAL R53
      480 CAPTURE                          VAL R39
      481 DUPCLOSURE                       R74 K91 [PROTO_69]
      482 CAPTURE                          VAL R47
      483 CAPTURE                          VAL R25
      484 DUPCLOSURE                       R75 K92 [PROTO_80]
      485 CAPTURE                          VAL R47
      486 CAPTURE                          VAL R2
      487 CAPTURE                          VAL R28
      488 DUPCLOSURE                       R76 K93 [PROTO_85]
      489 DUPCLOSURE                       R77 K94 [PROTO_86]
      490 CAPTURE                          VAL R52
      491 CAPTURE                          VAL R47
      492 DUPCLOSURE                       R78 K95 [PROTO_98]
      493 CAPTURE                          VAL R52
      494 CAPTURE                          VAL R6
      495 CAPTURE                          VAL R12
      496 CAPTURE                          VAL R68
      497 CAPTURE                          VAL R8
      498 CAPTURE                          VAL R13
      499 DUPCLOSURE                       R79 K96 [PROTO_100]
      500 CAPTURE                          VAL R54
      501 CAPTURE                          VAL R43
      502 CAPTURE                          VAL R45
      503 CAPTURE                          VAL R51
      504 NEWCLOSURE                       R80 P10
      505 CAPTURE                          VAL R47
      506 CAPTURE                          VAL R71
      507 CAPTURE                          VAL R53
      508 CAPTURE                          REF R69
      509 CAPTURE                          VAL R59
      510 CAPTURE                          VAL R28
      511 CAPTURE                          VAL R10
      512 CAPTURE                          VAL R25
      513 CAPTURE                          VAL R32
      514 CAPTURE                          VAL R22
      515 CAPTURE                          VAL R18
      516 CAPTURE                          VAL R68
      517 CAPTURE                          VAL R11
      518 DUPCLOSURE                       R81 K97 [PROTO_112]
      519 DUPCLOSURE                       R82 K98 [PROTO_115]
      520 CAPTURE                          VAL R47
      521 CAPTURE                          VAL R28
      522 DUPCLOSURE                       R83 K99 [PROTO_116]
      523 CAPTURE                          VAL R47
      524 CAPTURE                          VAL R53
      525 DUPCLOSURE                       R84 K100 [PROTO_125]
      526 CAPTURE                          VAL R53
      527 CAPTURE                          VAL R36
      528 CAPTURE                          VAL R47
      529 CAPTURE                          VAL R35
      530 CAPTURE                          VAL R68
      531 CAPTURE                          VAL R11
      532 CAPTURE                          VAL R12
      533 DUPCLOSURE                       R85 K101 [PROTO_132]
      534 CAPTURE                          VAL R68
      535 CAPTURE                          VAL R11
      536 CAPTURE                          VAL R12
      537 CAPTURE                          VAL R13
      538 CAPTURE                          VAL R21
      539 DUPCLOSURE                       R86 K102 [PROTO_133]
      540 DUPCLOSURE                       R87 K103 [PROTO_143]
      541 CAPTURE                          VAL R12
      542 CAPTURE                          VAL R11
      543 CAPTURE                          VAL R68
      544 DUPCLOSURE                       R88 K104 [PROTO_152]
      545 CAPTURE                          VAL R12
      546 CAPTURE                          VAL R11
      547 CAPTURE                          VAL R68
      548 DUPCLOSURE                       R89 K105 [PROTO_165]
      549 CAPTURE                          VAL R60
      550 CAPTURE                          VAL R26
      551 CAPTURE                          VAL R28
      552 CAPTURE                          VAL R62
      553 CAPTURE                          VAL R29
      554 CAPTURE                          VAL R30
      555 DUPCLOSURE                       R90 K106 [PROTO_169]
      556 DUPCLOSURE                       R91 K107 [PROTO_173]
      557 CAPTURE                          VAL R62
      558 CAPTURE                          VAL R30
      559 CAPTURE                          VAL R90
      560 DUPCLOSURE                       R92 K108 [PROTO_178]
      561 CAPTURE                          VAL R62
      562 CAPTURE                          VAL R30
      563 CAPTURE                          VAL R20
      564 CAPTURE                          VAL R28
      565 NEWCLOSURE                       R93 P23
      566 CAPTURE                          VAL R28
      567 CAPTURE                          VAL R30
      568 CAPTURE                          VAL R68
      569 CAPTURE                          VAL R46
      570 CAPTURE                          VAL R47
      571 CAPTURE                          VAL R54
      572 CAPTURE                          VAL R12
      573 CAPTURE                          VAL R40
      574 CAPTURE                          VAL R3
      575 CAPTURE                          VAL R20
      576 CAPTURE                          VAL R2
      577 CAPTURE                          VAL R56
      578 CAPTURE                          VAL R50
      579 CAPTURE                          VAL R80
      580 CAPTURE                          VAL R82
      581 CAPTURE                          VAL R84
      582 CAPTURE                          VAL R85
      583 CAPTURE                          VAL R87
      584 CAPTURE                          VAL R88
      585 CAPTURE                          VAL R64
      586 CAPTURE                          VAL R52
      587 CAPTURE                          VAL R78
      588 CAPTURE                          VAL R43
      589 CAPTURE                          VAL R45
      590 CAPTURE                          VAL R51
      591 CAPTURE                          VAL R44
      592 CAPTURE                          VAL R18
      593 CAPTURE                          VAL R53
      594 CAPTURE                          VAL R36
      595 CAPTURE                          VAL R66
      596 CAPTURE                          VAL R25
      597 CAPTURE                          VAL R38
      598 CAPTURE                          VAL R73
      599 CAPTURE                          VAL R74
      600 CAPTURE                          VAL R75
      601 CAPTURE                          VAL R76
      602 CAPTURE                          VAL R72
      603 CAPTURE                          REF R69
      604 CAPTURE                          VAL R59
      605 CAPTURE                          VAL R65
      606 CAPTURE                          VAL R32
      607 CAPTURE                          VAL R71
      608 CAPTURE                          VAL R61
      609 CAPTURE                          VAL R11
      610 CAPTURE                          VAL R63
      611 CAPTURE                          VAL R4
      612 CAPTURE                          VAL R15
      613 CAPTURE                          VAL R42
      614 CAPTURE                          VAL R14
      615 CAPTURE                          VAL R48
      616 CAPTURE                          VAL R49
      617 CAPTURE                          VAL R57
      618 CAPTURE                          VAL R89
      619 CAPTURE                          VAL R92
      620 CAPTURE                          VAL R91
      621 CAPTURE                          VAL R0
      622 CAPTURE                          VAL R55
      623 CLOSEUPVALS                      R69
      624 RETURN                           R93 1
