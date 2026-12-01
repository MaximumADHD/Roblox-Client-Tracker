PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FStringDebugCASBaseUrlOverride"]
        3 JUMPIFEQKS                       R0 K1 [""] ; [+2]
        5 RETURN                           R0 1
        6 LOADNIL                          R1
        7 RETURN                           R1 1

PROTO_1:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K2 [table.pack]
        3 GETVARARGS                       R1 -1
        4 CALL                             R0 -1 1
        5 GETIMPORT                        R1 K4 [table.create]
        7 GETTABLEKS                       R2 R0 K5 ["n"]
        9 CALL                             R1 1 1
       10 LOADN                            R4 1
       11 GETTABLEKS                       R2 R0 K5 ["n"]
       13 LOADN                            R3 1
       14 FORNPREP                         R2
       15 GETTABLE                         R6 R0 R4
       16 FASTCALL1                        TOSTRING R6 ; [+2]
       17 GETIMPORT                        R5 K7 [tostring]
       19 CALL                             R5 1 1
       20 SETTABLE                         R5 R1 R4
       21 FORNLOOP                         R2
       22 LOADK                            R2 K8 ["[remote-acp-agent] %*"]
       23 GETIMPORT                        R4 K10 [table.concat]
       25 MOVE                             R5 R1
       26 LOADK                            R6 K11 [" "]
       27 CALL                             R4 2 1
       28 NAMECALL                         R2 R2 K12 ["format"]
       30 CALL                             R2 2 1
       31 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["FFlagDebugLogAssistantUI"]
        6 JUMPIFNOT                        R3 ; [+5]
        7 GETIMPORT                        R3 K2 [warn]
        9 MOVE                             R4 R2
       10 CALL                             R3 1 0
       11 RETURN                           R0 0
       12 JUMPIFNOT                        R1 ; [+12]
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K3 ["get"]
       16 FASTPCALL                        pcall 1 ; [+2]
       17 GETIMPORT                        R3 K5 [pcall]
       19 CALL                             R3 1 2
       20 JUMPIFNOT                        R3 ; [+4]
       21 GETTABLEKS                       R5 R4 K6 ["printToStudioLogAsync"]
       23 MOVE                             R6 R2
       24 CALL                             R5 1 0
       25 RETURN                           R0 0

PROTO_3:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [warn]
        3 LOADK                            R1 K2 ["[remote-acp-agent]"]
        4 GETVARARGS                       R2 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["method"]
        2 FASTCALL1                        TYPEOF R2 ; [+2]
        3 GETIMPORT                        R1 K2 [typeof]
        5 CALL                             R1 1 1
        6 JUMPIFNOTEQKS                    R1 K3 ["string"] ; [+4]
        8 GETTABLEKS                       R1 R0 K0 ["method"]
       10 RETURN                           R1 1
       11 LOADK                            R1 K4 ["tool_result"]
       12 RETURN                           R1 1

PROTO_5:
        0 LOADK                            R1 K0 ["%*/acp"]
        1 LOADK                            R5 K1 ["/+$"]
        2 LOADK                            R6 K2 [""]
        3 NAMECALL                         R3 R0 K3 ["gsub"]
        5 CALL                             R3 3 1
        6 NAMECALL                         R1 R1 K4 ["format"]
        8 CALL                             R1 2 1
        9 RETURN                           R1 1

PROTO_6:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_7:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETUPVAL                         R4 3
        4 NAMECALL                         R0 R0 K0 ["post"]
        6 CALL                             R0 4 1
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U4
        9 NEWCLOSURE                       R3 P1
       10 CAPTURE                          UPVAL U4
       11 NAMECALL                         R0 R0 K1 ["andThen"]
       13 CALL                             R0 3 1
       14 NAMECALL                         R0 R0 K2 ["await"]
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["JSONDecode"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R0 K0 ["body"]
        3 NAMECALL                         R1 R1 K1 ["JSONEncode"]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 1
        7 CALL                             R2 0 1
        8 NEWTABLE                         R3 4 0
       10 LOADK                            R4 K2 ["application/json"]
       11 SETTABLEKS                       R4 R3 K3 ["Content-Type"]
       13 FASTCALL1                        TOSTRING R2 ; [+3]
       14 MOVE                             R5 R2
       15 GETIMPORT                        R4 K5 [tostring]
       17 CALL                             R4 1 1
       18 SETTABLEKS                       R4 R3 K6 ["X-Roblox-User-Id"]
       20 FASTCALL1                        TOSTRING R2 ; [+3]
       21 MOVE                             R5 R2
       22 GETIMPORT                        R4 K5 [tostring]
       24 CALL                             R4 1 1
       25 SETTABLEKS                       R4 R3 K7 ["robloxctx-authenticated-userid"]
       27 LOADNIL                          R4
       28 NEWCLOSURE                       R6 P0
       29 CAPTURE                          UPVAL U2
       30 CAPTURE                          UPVAL U3
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R3
       33 CAPTURE                          REF R4
       34 FASTPCALL                        pcall 1 ; [+2]
       35 GETIMPORT                        R5 K9 [pcall]
       37 CALL                             R5 1 2
       38 FASTCALL1                        TYPEOF R4 ; [+3]
       39 MOVE                             R8 R4
       40 GETIMPORT                        R7 K11 [typeof]
       42 CALL                             R7 1 1
       43 JUMPIFEQKS                       R7 K12 ["table"] ; [+21]
       45 DUPTABLE                         R7 K16 [{["success"] = False, ["errorDetails"]}]
       46 DUPTABLE                         R8 K20 [{["kind"] = "Network", ["networkError"]}]
       47 JUMPIFNOT                        R5 ; [+6]
       48 FASTCALL1                        TOSTRING R4 ; [+3]
       49 MOVE                             R10 R4
       50 GETIMPORT                        R9 K5 [tostring]
       52 CALL                             R9 1 1
       53 JUMP                             ; [+5]
       54 FASTCALL1                        TOSTRING R6 ; [+3]
       55 MOVE                             R10 R6
       56 GETIMPORT                        R9 K5 [tostring]
       58 CALL                             R9 1 1
       59 SETTABLEKS                       R9 R8 K19 ["networkError"]
       61 SETTABLEKS                       R8 R7 K15 ["errorDetails"]
       63 CLOSEUPVALS                      R4
       64 RETURN                           R7 1
       65 GETTABLEKS                       R8 R4 K21 ["responseCode"]
       67 FASTCALL1                        TONUMBER R8 ; [+2]
       68 GETIMPORT                        R7 K23 [tonumber]
       70 CALL                             R7 1 1
       71 JUMPIFNOT                        R7 ; [+6]
       72 LOADN                            R8 200
       73 JUMPIFLT                         R7 R8 ; [+4]
       75 LOADN                            R8 300
       76 JUMPIFNOTLE                      R8 R7 ; [+13]
       78 DUPTABLE                         R8 K16 [{["success"] = False, ["errorDetails"]}]
       79 DUPTABLE                         R9 K26 [{["kind"] = "HttpStatusCode", ["statusCode"], [3]}]
       80 SETTABLEKS                       R7 R9 K25 ["statusCode"]
       82 GETTABLEKS                       R10 R4 K27 ["responseBody"]
       84 SETTABLEKS                       R10 R9 K0 ["body"]
       86 SETTABLEKS                       R9 R8 K15 ["errorDetails"]
       88 CLOSEUPVALS                      R4
       89 RETURN                           R8 1
       90 GETTABLEKS                       R8 R4 K27 ["responseBody"]
       92 FASTCALL1                        TYPEOF R8 ; [+3]
       93 MOVE                             R10 R8
       94 GETIMPORT                        R9 K11 [typeof]
       96 CALL                             R9 1 1
       97 JUMPIFNOTEQKS                    R9 K28 ["string"] ; [+3]
       99 JUMPIFNOTEQKS                    R8 K29 [""] ; [+4]
      101 DUPTABLE                         R9 K33 [{["success"] = True, ["data"] = }]
      102 CLOSEUPVALS                      R4
      103 RETURN                           R9 1
      104 NEWCLOSURE                       R10 P1
      105 CAPTURE                          UPVAL U0
      106 CAPTURE                          VAL R8
      107 FASTPCALL                        pcall 1 ; [+2]
      108 GETIMPORT                        R9 K9 [pcall]
      110 CALL                             R9 1 2
      111 DUPTABLE                         R11 K34 [{["success"] = True, ["data"]}]
      112 JUMPIFNOT                        R9 ; [+9]
      113 FASTCALL1                        TYPEOF R10 ; [+3]
      114 MOVE                             R14 R10
      115 GETIMPORT                        R13 K11 [typeof]
      117 CALL                             R13 1 1
      118 JUMPIFNOTEQKS                    R13 K12 ["table"] ; [+3]
      120 MOVE                             R12 R10
      121 JUMP                             ; [+1]
      122 LOADNIL                          R12
      123 SETTABLEKS                       R12 R11 K31 ["data"]
      125 CLOSEUPVALS                      R4
      126 RETURN                           R11 1

PROTO_11:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R2
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 RETURN                           R3 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["getUserSettingsAsync"]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K2 ["Constants"]
        9 GETTABLEKS                       R1 R1 K3 ["AGENT_SPEC_VERSION_KEY"]
       11 CALL                             R0 1 -1
       12 RETURN                           R0 -1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagDebugAssistantAgentSpecPicker"]
        3 JUMPIFNOT                        R0 ; [+18]
        4 DUPCLOSURE                       R1 K1 [PROTO_12]
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R0 K3 [pcall]
       10 CALL                             R0 1 2
       11 JUMPIFNOT                        R0 ; [+10]
       12 FASTCALL1                        TYPEOF R1 ; [+3]
       13 MOVE                             R3 R1
       14 GETIMPORT                        R2 K5 [typeof]
       16 CALL                             R2 1 1
       17 JUMPIFNOTEQKS                    R2 K6 ["string"] ; [+4]
       19 JUMPIFEQKS                       R1 K7 [""] ; [+2]
       21 RETURN                           R1 1
       22 GETUPVAL                         R0 0
       23 GETTABLEKS                       R0 R0 K8 ["FStringDebugRemoteACPExperimentSpecVersion"]
       25 FASTCALL1                        TYPEOF R0 ; [+3]
       26 MOVE                             R2 R0
       27 GETIMPORT                        R1 K5 [typeof]
       29 CALL                             R1 1 1
       30 JUMPIFNOTEQKS                    R1 K6 ["string"] ; [+3]
       32 JUMPIFNOTEQKS                    R0 K7 [""] ; [+3]
       34 LOADNIL                          R1
       35 RETURN                           R1 1
       36 RETURN                           R0 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOTEQKNIL                  R0 ; [+3]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 DUPTABLE                         R1 K4 [{[1] = "studio", ["specVersion"], ["clientToolConfig"]}]
        7 SETTABLEKS                       R0 R1 K2 ["specVersion"]
        9 DUPTABLE                         R2 K8 [{["mode"] = "exclude", ["tools"]}]
       10 NEWTABLE                         R3 0 0
       12 SETTABLEKS                       R3 R2 K7 ["tools"]
       14 SETTABLEKS                       R2 R1 K3 ["clientToolConfig"]
       16 RETURN                           R1 1

PROTO_15:
        0 JUMPIFNOT                        R1 ; [+22]
        1 LOADK                            R2 K0 ["%* agent spec override=%*/%*"]
        2 MOVE                             R4 R0
        3 GETTABLEKS                       R5 R1 K1 ["specName"]
        5 GETTABLEKS                       R6 R1 K2 ["specVersion"]
        7 NAMECALL                         R2 R2 K3 ["format"]
        9 CALL                             R2 4 1
       10 GETUPVAL                         R3 0
       11 MOVE                             R4 R2
       12 CALL                             R3 1 1
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R4 R4 K4 ["FFlagDebugLogAssistantUI"]
       16 JUMPIFNOT                        R4 ; [+23]
       17 GETIMPORT                        R4 K6 [warn]
       19 MOVE                             R5 R3
       20 CALL                             R4 1 0
       21 RETURN                           R0 0
       22 RETURN                           R0 0
       23 LOADK                            R2 K7 ["%* agent spec override=none (CAS default)"]
       24 MOVE                             R4 R0
       25 NAMECALL                         R2 R2 K3 ["format"]
       27 CALL                             R2 2 1
       28 GETUPVAL                         R3 0
       29 MOVE                             R4 R2
       30 CALL                             R3 1 1
       31 GETUPVAL                         R4 1
       32 GETTABLEKS                       R4 R4 K4 ["FFlagDebugLogAssistantUI"]
       34 JUMPIFNOT                        R4 ; [+5]
       35 GETIMPORT                        R4 K6 [warn]
       37 MOVE                             R5 R3
       38 CALL                             R4 1 0
       39 RETURN                           R0 0
       40 RETURN                           R0 0

PROTO_16:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 MOVE                             R4 R1
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R3 K4 [pcall]
        8 CALL                             R3 1 2
        9 JUMPIFNOT                        R3 ; [+4]
       10 JUMPIFNOT                        R4 ; [+3]
       11 GETTABLEKS                       R5 R4 K5 ["universeId"]
       13 JUMP                             ; [+1]
       14 LOADN                            R5 0
       15 JUMPIFNOT                        R3 ; [+4]
       16 JUMPIFNOT                        R4 ; [+3]
       17 GETTABLEKS                       R6 R4 K6 ["placeId"]
       19 JUMP                             ; [+1]
       20 LOADN                            R6 0
       21 GETUPVAL                         R9 0
       22 GETTABLEKS                       R9 R9 K8 ["FStringDebugRemoteACPUniverseId"]
       24 FASTCALL1                        TONUMBER R9 ; [+2]
       25 GETIMPORT                        R8 K10 [tonumber]
       27 CALL                             R8 1 1
       28 ORK                              R7 R8 K7 [0]
       29 GETUPVAL                         R10 0
       30 GETTABLEKS                       R10 R10 K11 ["FStringDebugRemoteACPPlaceId"]
       32 FASTCALL1                        TONUMBER R10 ; [+2]
       33 GETIMPORT                        R9 K10 [tonumber]
       35 CALL                             R9 1 1
       36 ORK                              R8 R9 K7 [0]
       37 JUMPIFEQKN                       R7 K7 [0] ; [+2]
       39 MOVE                             R5 R7
       40 JUMPIFEQKN                       R8 K7 [0] ; [+2]
       42 MOVE                             R6 R8
       43 JUMPIF                           R3 ; [+15]
       44 JUMPIFEQKN                       R7 K7 [0] ; [+3]
       46 JUMPIFNOTEQKN                    R8 K7 [0] ; [+12]
       48 GETUPVAL                         R9 1
       49 LOADK                            R10 K12 ["getGameMetadata failed: %*"]
       50 FASTCALL1                        TOSTRING R4 ; [+3]
       51 MOVE                             R13 R4
       52 GETIMPORT                        R12 K14 [tostring]
       54 CALL                             R12 1 1
       55 NAMECALL                         R10 R10 K15 ["format"]
       57 CALL                             R10 2 1
       58 CALL                             R9 1 0
       59 GETUPVAL                         R9 0
       60 GETTABLEKS                       R9 R9 K16 ["FFlagDebugLogAssistantUI"]
       62 JUMPIFNOT                        R9 ; [+13]
       63 JUMPIFNOTEQKN                    R7 K7 [0] ; [+3]
       65 JUMPIFEQKN                       R8 K7 [0] ; [+10]
       67 GETIMPORT                        R9 K18 [print]
       69 LOADK                            R10 K19 ["[Remote ACP] debug place override universeId=%* placeId=%*"]
       70 MOVE                             R12 R5
       71 MOVE                             R13 R6
       72 NAMECALL                         R10 R10 K15 ["format"]
       74 CALL                             R10 3 1
       75 CALL                             R9 1 0
       76 GETTABLEKS                       R11 R2 K20 ["_meta"]
       78 FASTCALL1                        TYPEOF R11 ; [+2]
       79 GETIMPORT                        R10 K22 [typeof]
       81 CALL                             R10 1 1
       82 JUMPIFNOTEQKS                    R10 K0 ["table"] ; [+7]
       84 GETIMPORT                        R9 K2 [table.clone]
       86 GETTABLEKS                       R10 R2 K20 ["_meta"]
       88 CALL                             R9 1 1
       89 JUMP                             ; [+2]
       90 NEWTABLE                         R9 0 0
       92 GETTABLEKS                       R12 R9 K23 ["_roblox"]
       94 FASTCALL1                        TYPEOF R12 ; [+2]
       95 GETIMPORT                        R11 K22 [typeof]
       97 CALL                             R11 1 1
       98 JUMPIFNOTEQKS                    R11 K0 ["table"] ; [+7]
      100 GETIMPORT                        R10 K2 [table.clone]
      102 GETTABLEKS                       R11 R9 K23 ["_roblox"]
      104 CALL                             R10 1 1
      105 JUMP                             ; [+2]
      106 NEWTABLE                         R10 0 0
      108 SETTABLEKS                       R5 R10 K5 ["universeId"]
      110 SETTABLEKS                       R6 R10 K6 ["placeId"]
      112 LOADK                            R11 K24 ["studio"]
      113 SETTABLEKS                       R11 R10 K25 ["createdApp"]
      115 LOADK                            R11 K24 ["studio"]
      116 SETTABLEKS                       R11 R10 K26 ["application"]
      118 GETUPVAL                         R11 2
      119 CALL                             R11 0 1
      120 JUMPIFNOT                        R11 ; [+21]
      121 LOADK                            R12 K27 ["session/new agent spec override=%*/%*"]
      122 GETTABLEKS                       R14 R11 K28 ["specName"]
      124 GETTABLEKS                       R15 R11 K29 ["specVersion"]
      126 NAMECALL                         R12 R12 K15 ["format"]
      128 CALL                             R12 3 1
      129 GETUPVAL                         R13 3
      130 MOVE                             R14 R12
      131 CALL                             R13 1 1
      132 GETUPVAL                         R14 0
      133 GETTABLEKS                       R14 R14 K16 ["FFlagDebugLogAssistantUI"]
      135 JUMPIFNOT                        R14 ; [+18]
      136 GETIMPORT                        R14 K31 [warn]
      138 MOVE                             R15 R13
      139 CALL                             R14 1 0
      140 JUMP                             ; [+13]
      141 JUMP                             ; [+12]
      142 GETUPVAL                         R12 3
      143 LOADK                            R13 K32 ["session/new agent spec override=none (CAS default)"]
      144 CALL                             R12 1 1
      145 GETUPVAL                         R13 0
      146 GETTABLEKS                       R13 R13 K16 ["FFlagDebugLogAssistantUI"]
      148 JUMPIFNOT                        R13 ; [+5]
      149 GETIMPORT                        R13 K31 [warn]
      151 MOVE                             R14 R12
      152 CALL                             R13 1 0
      153 JUMP                             ; [0]
      154 JUMPIFNOT                        R11 ; [+2]
      155 SETTABLEKS                       R11 R10 K33 ["experiment"]
      157 SETTABLEKS                       R10 R9 K23 ["_roblox"]
      159 SETTABLEKS                       R9 R2 K20 ["_meta"]
      161 RETURN                           R2 1

PROTO_17:
        0 MOVE                             R2 R0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R1 K1 [pcall]
        4 CALL                             R1 1 2
        5 MOVE                             R3 R1
        6 JUMPIFNOT                        R3 ; [+19]
        7 LOADB                            R3 0
        8 JUMPIFEQKNIL                     R2 ; [+17]
       10 LOADB                            R3 0
       11 GETTABLEKS                       R4 R2 K2 ["universeId"]
       13 JUMPIFEQKN                       R4 K3 [0] ; [+12]
       15 LOADB                            R3 0
       16 GETTABLEKS                       R4 R2 K4 ["placeId"]
       18 JUMPIFEQKN                       R4 K3 [0] ; [+7]
       20 GETTABLEKS                       R4 R2 K5 ["teamCreateEnabled"]
       22 JUMPIFEQKB                       R4 TRUE ; [+2]
       24 LOADB                            R3 0 +1
       25 LOADB                            R3 1
       26 RETURN                           R3 1

PROTO_18:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 GETTABLEKS                       R5 R2 K3 ["_meta"]
        6 FASTCALL1                        TYPEOF R5 ; [+2]
        7 GETIMPORT                        R4 K5 [typeof]
        9 CALL                             R4 1 1
       10 JUMPIFNOTEQKS                    R4 K0 ["table"] ; [+7]
       12 GETIMPORT                        R3 K2 [table.clone]
       14 GETTABLEKS                       R4 R2 K3 ["_meta"]
       16 CALL                             R3 1 1
       17 JUMP                             ; [+2]
       18 NEWTABLE                         R3 0 0
       20 GETTABLEKS                       R6 R3 K6 ["_roblox"]
       22 FASTCALL1                        TYPEOF R6 ; [+2]
       23 GETIMPORT                        R5 K5 [typeof]
       25 CALL                             R5 1 1
       26 JUMPIFNOTEQKS                    R5 K0 ["table"] ; [+7]
       28 GETIMPORT                        R4 K2 [table.clone]
       30 GETTABLEKS                       R5 R3 K6 ["_roblox"]
       32 CALL                             R4 1 1
       33 JUMP                             ; [+2]
       34 NEWTABLE                         R4 0 0
       36 GETTABLEKS                       R6 R4 K7 ["allowedTools"]
       38 FASTCALL1                        TYPEOF R6 ; [+2]
       39 GETIMPORT                        R5 K5 [typeof]
       41 CALL                             R5 1 1
       42 JUMPIFNOTEQKS                    R5 K0 ["table"] ; [+31]
       44 NEWTABLE                         R5 0 0
       46 GETTABLEKS                       R6 R4 K7 ["allowedTools"]
       48 LOADNIL                          R7
       49 LOADNIL                          R8
       50 FORGPREP                         R6
       51 FASTCALL1                        TYPEOF R10 ; [+3]
       52 MOVE                             R12 R10
       53 GETIMPORT                        R11 K5 [typeof]
       55 CALL                             R11 1 1
       56 JUMPIFNOTEQKS                    R11 K8 ["string"] ; [+13]
       58 DUPTABLE                         R13 K11 [{"name", "inputSchema"}]
       59 SETTABLEKS                       R10 R13 K9 ["name"]
       61 DUPTABLE                         R14 K14 [{["type"] = "object"}]
       62 SETTABLEKS                       R14 R13 K10 ["inputSchema"]
       64 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       66 MOVE                             R12 R5
       67 GETIMPORT                        R11 K16 [table.insert]
       69 CALL                             R11 2 0
       70 FORGLOOP                         R6 2 ; [-20]
       72 SETTABLEKS                       R5 R4 K17 ["localTools"]
       74 LOADNIL                          R5
       75 SETTABLEKS                       R5 R4 K7 ["allowedTools"]
       77 LOADK                            R5 K18 ["studio"]
       78 SETTABLEKS                       R5 R4 K19 ["application"]
       80 GETUPVAL                         R5 0
       81 GETTABLEKS                       R5 R5 K20 ["FFlagAssistantAttachTeamCreateFieldForCAS"]
       83 JUMPIFNOT                        R5 ; [+28]
       84 MOVE                             R7 R1
       85 FASTPCALL                        pcall 1 ; [+2]
       86 GETIMPORT                        R6 K22 [pcall]
       88 CALL                             R6 1 2
       89 MOVE                             R5 R6
       90 JUMPIFNOT                        R5 ; [+19]
       91 LOADB                            R5 0
       92 JUMPIFEQKNIL                     R7 ; [+17]
       94 LOADB                            R5 0
       95 GETTABLEKS                       R8 R7 K23 ["universeId"]
       97 JUMPIFEQKN                       R8 K24 [0] ; [+12]
       99 LOADB                            R5 0
      100 GETTABLEKS                       R8 R7 K25 ["placeId"]
      102 JUMPIFEQKN                       R8 K24 [0] ; [+7]
      104 GETTABLEKS                       R8 R7 K26 ["teamCreateEnabled"]
      106 JUMPIFEQKB                       R8 TRUE ; [+2]
      108 LOADB                            R5 0 +1
      109 LOADB                            R5 1
      110 SETTABLEKS                       R5 R4 K26 ["teamCreateEnabled"]
      112 GETUPVAL                         R5 1
      113 CALL                             R5 0 1
      114 JUMPIFNOT                        R5 ; [+21]
      115 LOADK                            R6 K27 ["session/prompt agent spec override=%*/%*"]
      116 GETTABLEKS                       R8 R5 K28 ["specName"]
      118 GETTABLEKS                       R9 R5 K29 ["specVersion"]
      120 NAMECALL                         R6 R6 K30 ["format"]
      122 CALL                             R6 3 1
      123 GETUPVAL                         R7 2
      124 MOVE                             R8 R6
      125 CALL                             R7 1 1
      126 GETUPVAL                         R8 0
      127 GETTABLEKS                       R8 R8 K31 ["FFlagDebugLogAssistantUI"]
      129 JUMPIFNOT                        R8 ; [+18]
      130 GETIMPORT                        R8 K33 [warn]
      132 MOVE                             R9 R7
      133 CALL                             R8 1 0
      134 JUMP                             ; [+13]
      135 JUMP                             ; [+12]
      136 GETUPVAL                         R6 2
      137 LOADK                            R7 K34 ["session/prompt agent spec override=none (CAS default)"]
      138 CALL                             R6 1 1
      139 GETUPVAL                         R7 0
      140 GETTABLEKS                       R7 R7 K31 ["FFlagDebugLogAssistantUI"]
      142 JUMPIFNOT                        R7 ; [+5]
      143 GETIMPORT                        R7 K33 [warn]
      145 MOVE                             R8 R6
      146 CALL                             R7 1 0
      147 JUMP                             ; [0]
      148 JUMPIFNOT                        R5 ; [+2]
      149 SETTABLEKS                       R5 R4 K35 ["experiment"]
      151 SETTABLEKS                       R4 R3 K6 ["_roblox"]
      153 SETTABLEKS                       R3 R2 K3 ["_meta"]
      155 RETURN                           R2 1

PROTO_19:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R4 R1 K3 ["_meta"]
        6 FASTCALL1                        TYPEOF R4 ; [+2]
        7 GETIMPORT                        R3 K5 [typeof]
        9 CALL                             R3 1 1
       10 JUMPIFNOTEQKS                    R3 K0 ["table"] ; [+7]
       12 GETIMPORT                        R2 K2 [table.clone]
       14 GETTABLEKS                       R3 R1 K3 ["_meta"]
       16 CALL                             R2 1 1
       17 JUMP                             ; [+2]
       18 NEWTABLE                         R2 0 0
       20 GETTABLEKS                       R5 R2 K6 ["_roblox"]
       22 FASTCALL1                        TYPEOF R5 ; [+2]
       23 GETIMPORT                        R4 K5 [typeof]
       25 CALL                             R4 1 1
       26 JUMPIFNOTEQKS                    R4 K0 ["table"] ; [+7]
       28 GETIMPORT                        R3 K2 [table.clone]
       30 GETTABLEKS                       R4 R2 K6 ["_roblox"]
       32 CALL                             R3 1 1
       33 JUMP                             ; [+2]
       34 NEWTABLE                         R3 0 0
       36 LOADK                            R4 K7 ["studio"]
       37 SETTABLEKS                       R4 R3 K8 ["application"]
       39 SETTABLEKS                       R3 R2 K6 ["_roblox"]
       41 SETTABLEKS                       R2 R1 K3 ["_meta"]
       43 RETURN                           R1 1

PROTO_20:
        0 MOVE                             R3 R1
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R2 K1 [pcall]
        4 CALL                             R2 1 2
        5 JUMPIFNOT                        R2 ; [+4]
        6 JUMPIFNOT                        R3 ; [+3]
        7 GETTABLEKS                       R4 R3 K2 ["universeId"]
        9 JUMP                             ; [+1]
       10 LOADN                            R4 0
       11 GETUPVAL                         R7 0
       12 GETTABLEKS                       R7 R7 K4 ["FStringDebugRemoteACPUniverseId"]
       14 FASTCALL1                        TONUMBER R7 ; [+2]
       15 GETIMPORT                        R6 K6 [tonumber]
       17 CALL                             R6 1 1
       18 ORK                              R5 R6 K3 [0]
       19 JUMPIFEQKN                       R5 K3 [0] ; [+2]
       21 MOVE                             R4 R5
       22 JUMPIFNOTEQKN                    R4 K3 [0] ; [+27]
       24 JUMPIFNOT                        R2 ; [+2]
       25 LOADK                            R6 K7 ["skipping session/list because universeId is 0"]
       26 JUMP                             ; [+9]
       27 LOADK                            R6 K8 ["skipping session/list because game metadata failed: %*"]
       28 FASTCALL1                        TOSTRING R3 ; [+3]
       29 MOVE                             R9 R3
       30 GETIMPORT                        R8 K10 [tostring]
       32 CALL                             R8 1 1
       33 NAMECALL                         R6 R6 K11 ["format"]
       35 CALL                             R6 2 1
       36 GETUPVAL                         R7 1
       37 MOVE                             R8 R6
       38 CALL                             R7 1 1
       39 GETUPVAL                         R8 0
       40 GETTABLEKS                       R8 R8 K12 ["FFlagDebugLogAssistantUI"]
       42 JUMPIFNOT                        R8 ; [+5]
       43 GETIMPORT                        R8 K14 [warn]
       45 MOVE                             R9 R7
       46 CALL                             R8 1 0
       47 JUMP                             ; [0]
       48 LOADNIL                          R6
       49 RETURN                           R6 1
       50 GETIMPORT                        R6 K17 [table.clone]
       52 MOVE                             R7 R0
       53 CALL                             R6 1 1
       54 GETTABLEKS                       R9 R0 K18 ["params"]
       56 FASTCALL1                        TYPEOF R9 ; [+2]
       57 GETIMPORT                        R8 K20 [typeof]
       59 CALL                             R8 1 1
       60 JUMPIFNOTEQKS                    R8 K15 ["table"] ; [+7]
       62 GETIMPORT                        R7 K17 [table.clone]
       64 GETTABLEKS                       R8 R0 K18 ["params"]
       66 CALL                             R7 1 1
       67 JUMP                             ; [+2]
       68 NEWTABLE                         R7 0 0
       70 SETTABLEKS                       R4 R7 K2 ["universeId"]
       72 GETUPVAL                         R8 0
       73 GETTABLEKS                       R8 R8 K21 ["FFlagSendApplicationFieldFromAssistant"]
       75 JUMPIFNOT                        R8 ; [+3]
       76 LOADK                            R8 K22 ["studio"]
       77 SETTABLEKS                       R8 R7 K23 ["application"]
       79 LOADK                            R8 K24 ["_roblox/session/find_by_universe"]
       80 SETTABLEKS                       R8 R6 K25 ["method"]
       82 SETTABLEKS                       R7 R6 K18 ["params"]
       84 RETURN                           R6 1

PROTO_21:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+6]
        7 GETIMPORT                        R1 K4 [table.clone]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 JUMP                             ; [+2]
       12 NEWTABLE                         R1 0 0
       14 GETTABLEKS                       R4 R1 K5 ["_meta"]
       16 FASTCALL1                        TYPEOF R4 ; [+2]
       17 GETIMPORT                        R3 K1 [typeof]
       19 CALL                             R3 1 1
       20 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+7]
       22 GETIMPORT                        R2 K4 [table.clone]
       24 GETTABLEKS                       R3 R1 K5 ["_meta"]
       26 CALL                             R2 1 1
       27 JUMP                             ; [+2]
       28 NEWTABLE                         R2 0 0
       30 GETTABLEKS                       R5 R2 K6 ["_roblox"]
       32 FASTCALL1                        TYPEOF R5 ; [+2]
       33 GETIMPORT                        R4 K1 [typeof]
       35 CALL                             R4 1 1
       36 JUMPIFNOTEQKS                    R4 K2 ["table"] ; [+7]
       38 GETIMPORT                        R3 K4 [table.clone]
       40 GETTABLEKS                       R4 R2 K6 ["_roblox"]
       42 CALL                             R3 1 1
       43 JUMP                             ; [+2]
       44 NEWTABLE                         R3 0 0
       46 LOADK                            R4 K7 ["studio"]
       47 SETTABLEKS                       R4 R3 K8 ["application"]
       49 SETTABLEKS                       R3 R2 K6 ["_roblox"]
       51 SETTABLEKS                       R2 R1 K5 ["_meta"]
       53 RETURN                           R1 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["body"]
        4 NAMECALL                         R0 R0 K1 ["JSONDecode"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_23:
        0 MOVE                             R4 R0
        1 GETTABLEKS                       R5 R0 K0 ["method"]
        3 JUMPIFNOTEQKS                    R5 K1 ["session/new"] ; [+22]
        5 GETTABLEKS                       R6 R0 K2 ["params"]
        7 FASTCALL1                        TYPEOF R6 ; [+2]
        8 GETIMPORT                        R5 K4 [typeof]
       10 CALL                             R5 1 1
       11 JUMPIFNOTEQKS                    R5 K5 ["table"] ; [+14]
       13 GETIMPORT                        R5 K7 [table.clone]
       15 MOVE                             R6 R0
       16 CALL                             R5 1 1
       17 MOVE                             R4 R5
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R6 R0 K2 ["params"]
       21 MOVE                             R7 R2
       22 CALL                             R5 2 1
       23 SETTABLEKS                       R5 R4 K2 ["params"]
       25 JUMP                             ; [+78]
       26 GETTABLEKS                       R5 R0 K0 ["method"]
       28 JUMPIFNOTEQKS                    R5 K8 ["session/prompt"] ; [+22]
       30 GETTABLEKS                       R6 R0 K2 ["params"]
       32 FASTCALL1                        TYPEOF R6 ; [+2]
       33 GETIMPORT                        R5 K4 [typeof]
       35 CALL                             R5 1 1
       36 JUMPIFNOTEQKS                    R5 K5 ["table"] ; [+14]
       38 GETIMPORT                        R5 K7 [table.clone]
       40 MOVE                             R6 R0
       41 CALL                             R5 1 1
       42 MOVE                             R4 R5
       43 GETUPVAL                         R5 1
       44 GETTABLEKS                       R6 R0 K2 ["params"]
       46 MOVE                             R7 R2
       47 CALL                             R5 2 1
       48 SETTABLEKS                       R5 R4 K2 ["params"]
       50 JUMP                             ; [+53]
       51 GETTABLEKS                       R5 R0 K0 ["method"]
       53 JUMPIFNOTEQKS                    R5 K9 ["_roblox/session/tool_call"] ; [+21]
       55 GETTABLEKS                       R6 R0 K2 ["params"]
       57 FASTCALL1                        TYPEOF R6 ; [+2]
       58 GETIMPORT                        R5 K4 [typeof]
       60 CALL                             R5 1 1
       61 JUMPIFNOTEQKS                    R5 K5 ["table"] ; [+13]
       63 GETIMPORT                        R5 K7 [table.clone]
       65 MOVE                             R6 R0
       66 CALL                             R5 1 1
       67 MOVE                             R4 R5
       68 GETUPVAL                         R5 2
       69 GETTABLEKS                       R6 R0 K2 ["params"]
       71 CALL                             R5 1 1
       72 SETTABLEKS                       R5 R4 K2 ["params"]
       74 JUMP                             ; [+29]
       75 GETTABLEKS                       R5 R0 K0 ["method"]
       77 JUMPIFNOTEQKS                    R5 K10 ["session/list"] ; [+26]
       79 GETUPVAL                         R5 3
       80 MOVE                             R6 R0
       81 MOVE                             R7 R2
       82 CALL                             R5 2 1
       83 JUMPIFNOTEQKNIL                  R5 ; [+19]
       85 LOADB                            R6 1
       86 DUPTABLE                         R7 K14 [{"jsonrpc", "id", "result"}]
       87 GETTABLEKS                       R8 R0 K11 ["jsonrpc"]
       89 SETTABLEKS                       R8 R7 K11 ["jsonrpc"]
       91 GETTABLEKS                       R8 R0 K12 ["id"]
       93 SETTABLEKS                       R8 R7 K12 ["id"]
       95 DUPTABLE                         R8 K16 [{"sessions"}]
       96 NEWTABLE                         R9 0 0
       98 SETTABLEKS                       R9 R8 K15 ["sessions"]
      100 SETTABLEKS                       R8 R7 K13 ["result"]
      102 RETURN                           R6 2
      103 MOVE                             R4 R5
      104 GETUPVAL                         R5 4
      105 CALL                             R5 0 1
      106 JUMPIFNOT                        R5 ; [+29]
      107 GETTABLEKS                       R6 R0 K0 ["method"]
      109 FASTCALL1                        TYPEOF R6 ; [+2]
      110 GETIMPORT                        R5 K4 [typeof]
      112 CALL                             R5 1 1
      113 JUMPIFNOTEQKS                    R5 K17 ["string"] ; [+22]
      115 GETIMPORT                        R5 K7 [table.clone]
      117 MOVE                             R6 R4
      118 CALL                             R5 1 1
      119 MOVE                             R4 R5
      120 GETUPVAL                         R5 5
      121 GETTABLEKS                       R8 R4 K2 ["params"]
      123 FASTCALL1                        TYPEOF R8 ; [+2]
      124 GETIMPORT                        R7 K4 [typeof]
      126 CALL                             R7 1 1
      127 JUMPIFNOTEQKS                    R7 K5 ["table"] ; [+4]
      129 GETTABLEKS                       R6 R4 K2 ["params"]
      131 JUMP                             ; [+1]
      132 LOADNIL                          R6
      133 CALL                             R5 1 1
      134 SETTABLEKS                       R5 R4 K2 ["params"]
      136 GETTABLEKS                       R7 R0 K0 ["method"]
      138 FASTCALL1                        TYPEOF R7 ; [+2]
      139 GETIMPORT                        R6 K4 [typeof]
      141 CALL                             R6 1 1
      142 JUMPIFNOTEQKS                    R6 K17 ["string"] ; [+4]
      144 GETTABLEKS                       R5 R0 K0 ["method"]
      146 JUMP                             ; [+1]
      147 LOADK                            R5 K18 ["tool_result"]
      148 LOADK                            R6 K19 ["rpc method=%* endpoint=%*"]
      149 MOVE                             R8 R5
      150 MOVE                             R9 R3
      151 NAMECALL                         R6 R6 K20 ["format"]
      153 CALL                             R6 3 1
      154 GETUPVAL                         R7 6
      155 MOVE                             R8 R6
      156 CALL                             R7 1 1
      157 GETUPVAL                         R8 7
      158 GETTABLEKS                       R8 R8 K21 ["FFlagDebugLogAssistantUI"]
      160 JUMPIFNOT                        R8 ; [+5]
      161 GETIMPORT                        R8 K23 [warn]
      163 MOVE                             R9 R7
      164 CALL                             R8 1 0
      165 JUMP                             ; [0]
      166 GETUPVAL                         R6 7
      167 GETTABLEKS                       R6 R6 K21 ["FFlagDebugLogAssistantUI"]
      169 JUMPIFNOT                        R6 ; [+63]
      170 GETTABLEKS                       R6 R0 K0 ["method"]
      172 JUMPIFNOTEQKS                    R6 K8 ["session/prompt"] ; [+60]
      174 GETTABLEKS                       R8 R4 K2 ["params"]
      176 FASTCALL1                        TYPEOF R8 ; [+2]
      177 GETIMPORT                        R7 K4 [typeof]
      179 CALL                             R7 1 1
      180 JUMPIFNOTEQKS                    R7 K5 ["table"] ; [+18]
      182 GETTABLEKS                       R8 R4 K2 ["params"]
      184 GETTABLEKS                       R8 R8 K24 ["_meta"]
      186 FASTCALL1                        TYPEOF R8 ; [+2]
      187 GETIMPORT                        R7 K4 [typeof]
      189 CALL                             R7 1 1
      190 JUMPIFNOTEQKS                    R7 K5 ["table"] ; [+8]
      192 GETTABLEKS                       R6 R4 K2 ["params"]
      194 GETTABLEKS                       R6 R6 K24 ["_meta"]
      196 GETTABLEKS                       R6 R6 K25 ["_roblox"]
      198 JUMP                             ; [+1]
      199 LOADNIL                          R6
      200 GETUPVAL                         R8 8
      201 GETTABLEKS                       R8 R8 K26 ["JSONEncode"]
      203 GETUPVAL                         R9 8
      204 MOVE                             R10 R6
      205 FASTPCALL                        pcall 3 ; [+2]
      206 GETIMPORT                        R7 K28 [pcall]
      208 CALL                             R7 3 2
      209 LOADK                            R9 K29 ["session/prompt _meta._roblox=%*"]
      210 JUMPIFNOT                        R7 ; [+2]
      211 MOVE                             R11 R8
      212 JUMP                             ; [+5]
      213 FASTCALL1                        TOSTRING R6 ; [+3]
      214 MOVE                             R12 R6
      215 GETIMPORT                        R11 K31 [tostring]
      217 CALL                             R11 1 1
      218 NAMECALL                         R9 R9 K20 ["format"]
      220 CALL                             R9 2 1
      221 GETUPVAL                         R10 6
      222 MOVE                             R11 R9
      223 CALL                             R10 1 1
      224 GETUPVAL                         R11 7
      225 GETTABLEKS                       R11 R11 K21 ["FFlagDebugLogAssistantUI"]
      227 JUMPIFNOT                        R11 ; [+5]
      228 GETIMPORT                        R11 K23 [warn]
      230 MOVE                             R12 R10
      231 CALL                             R11 1 0
      232 JUMP                             ; [0]
      233 MOVE                             R6 R1
      234 DUPTABLE                         R7 K33 [{"body"}]
      235 SETTABLEKS                       R4 R7 K32 ["body"]
      237 CALL                             R6 1 1
      238 GETTABLEKS                       R7 R6 K34 ["success"]
      240 JUMPIFNOT                        R7 ; [+4]
      241 LOADB                            R7 1
      242 GETTABLEKS                       R8 R6 K35 ["data"]
      244 RETURN                           R7 2
      245 GETTABLEKS                       R7 R6 K36 ["errorDetails"]
      247 GETTABLEKS                       R8 R7 K37 ["kind"]
      249 JUMPIFNOTEQKS                    R8 K38 ["Validation"] ; [+35]
      251 GETTABLEKS                       R9 R7 K32 ["body"]
      253 FASTCALL1                        TYPEOF R9 ; [+2]
      254 GETIMPORT                        R8 K4 [typeof]
      256 CALL                             R8 1 1
      257 JUMPIFNOTEQKS                    R8 K17 ["string"] ; [+5]
      259 GETTABLEKS                       R8 R7 K32 ["body"]
      261 JUMPIFNOTEQKS                    R8 K39 [""] ; [+4]
      263 LOADB                            R8 1
      264 LOADNIL                          R9
      265 RETURN                           R8 2
      266 NEWCLOSURE                       R9 P0
      267 CAPTURE                          UPVAL U8
      268 CAPTURE                          VAL R7
      269 FASTPCALL                        pcall 1 ; [+2]
      270 GETIMPORT                        R8 K28 [pcall]
      272 CALL                             R8 1 2
      273 JUMPIFNOT                        R8 ; [+105]
      274 FASTCALL1                        TYPEOF R9 ; [+3]
      275 MOVE                             R11 R9
      276 GETIMPORT                        R10 K4 [typeof]
      278 CALL                             R10 1 1
      279 JUMPIFNOTEQKS                    R10 K5 ["table"] ; [+99]
      281 LOADB                            R10 1
      282 MOVE                             R11 R9
      283 RETURN                           R10 2
      284 JUMP                             ; [+94]
      285 GETTABLEKS                       R8 R7 K37 ["kind"]
      287 JUMPIFNOTEQKS                    R8 K40 ["HttpStatusCode"] ; [+78]
      289 GETUPVAL                         R8 9
      290 LOADK                            R9 K41 ["rpc http error method=%* status=%*"]
      291 MOVE                             R11 R5
      292 GETTABLEKS                       R13 R7 K42 ["statusCode"]
      294 FASTCALL1                        TOSTRING R13 ; [+2]
      295 GETIMPORT                        R12 K31 [tostring]
      297 CALL                             R12 1 1
      298 NAMECALL                         R9 R9 K20 ["format"]
      300 CALL                             R9 3 1
      301 CALL                             R8 1 0
      302 LOADK                            R8 K43 ["body=%*"]
      303 GETTABLEKS                       R11 R7 K32 ["body"]
      305 FASTCALL1                        TOSTRING R11 ; [+2]
      306 GETIMPORT                        R10 K31 [tostring]
      308 CALL                             R10 1 1
      309 NAMECALL                         R8 R8 K20 ["format"]
      311 CALL                             R8 2 1
      312 GETUPVAL                         R9 6
      313 MOVE                             R10 R8
      314 CALL                             R9 1 1
      315 GETUPVAL                         R10 7
      316 GETTABLEKS                       R10 R10 K21 ["FFlagDebugLogAssistantUI"]
      318 JUMPIFNOT                        R10 ; [+5]
      319 GETIMPORT                        R10 K23 [warn]
      321 MOVE                             R11 R9
      322 CALL                             R10 1 0
      323 JUMP                             ; [+12]
      324 GETUPVAL                         R11 10
      325 GETTABLEKS                       R11 R11 K44 ["get"]
      327 FASTPCALL                        pcall 1 ; [+2]
      328 GETIMPORT                        R10 K28 [pcall]
      330 CALL                             R10 1 2
      331 JUMPIFNOT                        R10 ; [+4]
      332 GETTABLEKS                       R12 R11 K45 ["printToStudioLogAsync"]
      334 MOVE                             R13 R9
      335 CALL                             R12 1 0
      336 GETTABLEKS                       R9 R7 K32 ["body"]
      338 FASTCALL1                        TYPEOF R9 ; [+2]
      339 GETIMPORT                        R8 K4 [typeof]
      341 CALL                             R8 1 1
      342 JUMPIFNOTEQKS                    R8 K17 ["string"] ; [+36]
      344 GETUPVAL                         R9 8
      345 GETTABLEKS                       R9 R9 K46 ["JSONDecode"]
      347 GETUPVAL                         R10 8
      348 GETTABLEKS                       R11 R7 K32 ["body"]
      350 FASTPCALL                        pcall 3 ; [+2]
      351 GETIMPORT                        R8 K28 [pcall]
      353 CALL                             R8 3 2
      354 JUMPIFNOT                        R8 ; [+24]
      355 FASTCALL1                        TYPEOF R9 ; [+3]
      356 MOVE                             R11 R9
      357 GETIMPORT                        R10 K4 [typeof]
      359 CALL                             R10 1 1
      360 JUMPIFNOTEQKS                    R10 K5 ["table"] ; [+18]
      362 LOADB                            R10 0
      363 MOVE                             R11 R9
      364 RETURN                           R10 2
      365 JUMP                             ; [+13]
      366 GETUPVAL                         R8 9
      367 LOADK                            R9 K47 ["rpc network error method=%* detail=%*"]
      368 MOVE                             R11 R5
      369 GETTABLEKS                       R13 R7 K48 ["networkError"]
      371 FASTCALL1                        TOSTRING R13 ; [+2]
      372 GETIMPORT                        R12 K31 [tostring]
      374 CALL                             R12 1 1
      375 NAMECALL                         R9 R9 K20 ["format"]
      377 CALL                             R9 3 1
      378 CALL                             R8 1 0
      379 LOADB                            R8 0
      380 LOADNIL                          R9
      381 RETURN                           R8 2

PROTO_24:
        0 GETTABLEKS                       R1 R0 K0 ["stallTimer"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 LOADNIL                          R2
        4 SETTABLEKS                       R2 R0 K0 ["stallTimer"]
        6 GETIMPORT                        R2 K3 [task.cancel]
        8 MOVE                             R3 R1
        9 CALL                             R2 1 0
       10 RETURN                           R0 0

PROTO_25:
        0 LOADNIL                          R1
        1 GETTABLEKS                       R2 R0 K0 ["pending"]
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 JUMPIFEQKNIL                     R1 ; [+3]
        8 JUMPIFNOTLT                      R5 R1 ; [+2]
       10 MOVE                             R1 R5
       11 FORGLOOP                         R2 1 ; [-6]
       13 RETURN                           R1 1

PROTO_26:
        0 GETTABLEKS                       R1 R0 K0 ["delivering"]
        2 JUMPIFNOT                        R1 ; [+1]
        3 RETURN                           R0 0
        4 LOADB                            R1 1
        5 SETTABLEKS                       R1 R0 K0 ["delivering"]
        7 GETTABLEKS                       R2 R0 K1 ["pending"]
        9 GETTABLEKS                       R3 R0 K2 ["nextSequence"]
       11 GETTABLE                         R1 R2 R3
       12 JUMPIFEQKNIL                     R1 ; [+16]
       14 GETTABLEKS                       R2 R0 K2 ["nextSequence"]
       16 GETTABLEKS                       R3 R0 K1 ["pending"]
       18 LOADNIL                          R4
       19 SETTABLE                         R4 R3 R2
       20 GETTABLEKS                       R3 R0 K2 ["nextSequence"]
       22 ADDK                             R3 R3 K3 [1]
       23 SETTABLEKS                       R3 R0 K2 ["nextSequence"]
       25 GETUPVAL                         R3 0
       26 MOVE                             R4 R1
       27 CALL                             R3 1 0
       28 JUMPBACK                         ; [-22]
       29 LOADB                            R1 0
       30 SETTABLEKS                       R1 R0 K0 ["delivering"]
       32 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["stallTimer"]
        4 GETUPVAL                         R1 0
        5 LOADNIL                          R0
        6 GETTABLEKS                       R2 R1 K1 ["pending"]
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 FORGPREP                         R2
       11 JUMPIFEQKNIL                     R0 ; [+3]
       13 JUMPIFNOTLT                      R5 R0 ; [+2]
       15 MOVE                             R0 R5
       16 FORGLOOP                         R2 1 ; [-6]
       18 JUMPIFEQKNIL                     R0 ; [+6]
       20 GETUPVAL                         R1 0
       21 GETTABLEKS                       R1 R1 K2 ["nextSequence"]
       23 JUMPIFNOTLE                      R0 R1 ; [+2]
       25 RETURN                           R0 0
       26 GETIMPORT                        R1 K4 [warn]
       28 LOADK                            R2 K5 ["[remote-acp-agent] Missing session updates %*-%* for session %*; continuing from sequence %*. Some content may be missing. Restart Studio to reload the full conversation history."]
       29 GETUPVAL                         R4 0
       30 GETTABLEKS                       R4 R4 K2 ["nextSequence"]
       32 SUBK                             R5 R0 K6 [1]
       33 GETUPVAL                         R6 1
       34 MOVE                             R7 R0
       35 NAMECALL                         R2 R2 K7 ["format"]
       37 CALL                             R2 5 1
       38 CALL                             R1 1 0
       39 GETUPVAL                         R1 0
       40 SETTABLEKS                       R0 R1 K2 ["nextSequence"]
       42 GETUPVAL                         R1 2
       43 GETUPVAL                         R2 0
       44 CALL                             R1 1 0
       45 GETUPVAL                         R1 3
       46 GETUPVAL                         R2 1
       47 GETUPVAL                         R3 0
       48 CALL                             R1 2 0
       49 RETURN                           R0 0

PROTO_28:
        0 GETTABLEKS                       R2 R1 K0 ["stallTimer"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+8]
        4 GETIMPORT                        R2 K2 [next]
        6 GETTABLEKS                       R3 R1 K3 ["pending"]
        8 CALL                             R2 1 1
        9 JUMPIFNOTEQKNIL                  R2 ; [+2]
       11 RETURN                           R0 0
       12 GETIMPORT                        R2 K6 [task.delay]
       14 LOADN                            R3 5
       15 NEWCLOSURE                       R4 P0
       16 CAPTURE                          VAL R1
       17 CAPTURE                          VAL R0
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          UPVAL U1
       20 CALL                             R2 2 1
       21 SETTABLEKS                       R2 R1 K0 ["stallTimer"]
       23 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 JUMPIFNOTEQKNIL                  R3 ; [+24]
        4 DUPTABLE                         R4 K5 [{[1] = 1, ["pending"], ["delivering"] = False}]
        5 NEWTABLE                         R5 0 0
        7 SETTABLEKS                       R5 R4 K2 ["pending"]
        9 MOVE                             R3 R4
       10 GETUPVAL                         R4 0
       11 SETTABLE                         R3 R4 R0
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K6 ["FFlagDebugLogAssistantUI"]
       15 JUMPIFNOT                        R4 ; [+11]
       16 GETIMPORT                        R4 K8 [print]
       18 LOADK                            R5 K9 ["[Remote ACP] sequencer init buffer sessionId=%* nextSequence=%* firstReceived=%*"]
       19 MOVE                             R7 R0
       20 GETTABLEKS                       R8 R3 K0 ["nextSequence"]
       22 MOVE                             R9 R1
       23 NAMECALL                         R5 R5 K10 ["format"]
       25 CALL                             R5 4 1
       26 CALL                             R4 1 0
       27 GETTABLEKS                       R4 R3 K0 ["nextSequence"]
       29 JUMPIFNOTLT                      R1 R4 ; [+2]
       31 RETURN                           R0 0
       32 GETTABLEKS                       R5 R3 K2 ["pending"]
       34 GETTABLE                         R4 R5 R1
       35 JUMPIFEQKNIL                     R4 ; [+2]
       37 RETURN                           R0 0
       38 GETTABLEKS                       R4 R3 K2 ["pending"]
       40 SETTABLE                         R2 R4 R1
       41 GETUPVAL                         R4 2
       42 MOVE                             R5 R3
       43 CALL                             R4 1 0
       44 GETIMPORT                        R4 K12 [next]
       46 GETTABLEKS                       R5 R3 K2 ["pending"]
       48 CALL                             R4 1 1
       49 JUMPIFNOTEQKNIL                  R4 ; [+12]
       51 GETTABLEKS                       R5 R3 K13 ["stallTimer"]
       53 JUMPIFNOT                        R5 ; [+31]
       54 LOADNIL                          R6
       55 SETTABLEKS                       R6 R3 K13 ["stallTimer"]
       57 GETIMPORT                        R6 K16 [task.cancel]
       59 MOVE                             R7 R5
       60 CALL                             R6 1 0
       61 RETURN                           R0 0
       62 GETTABLEKS                       R5 R3 K13 ["stallTimer"]
       64 JUMPIFNOTEQKNIL                  R5 ; [+20]
       66 GETIMPORT                        R5 K12 [next]
       68 GETTABLEKS                       R6 R3 K2 ["pending"]
       70 CALL                             R5 1 1
       71 JUMPIFNOTEQKNIL                  R5 ; [+2]
       73 RETURN                           R0 0
       74 GETIMPORT                        R5 K18 [task.delay]
       76 LOADN                            R6 5
       77 NEWCLOSURE                       R7 P0
       78 CAPTURE                          VAL R3
       79 CAPTURE                          VAL R0
       80 CAPTURE                          UPVAL U2
       81 CAPTURE                          UPVAL U3
       82 CALL                             R5 2 1
       83 SETTABLEKS                       R5 R3 K13 ["stallTimer"]
       85 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+24]
        4 GETUPVAL                         R3 0
        5 DUPTABLE                         R4 K4 [{[1], ["pending"], ["delivering"] = False}]
        6 SETTABLEKS                       R1 R4 K0 ["nextSequence"]
        8 NEWTABLE                         R5 0 0
       10 SETTABLEKS                       R5 R4 K1 ["pending"]
       12 SETTABLE                         R4 R3 R0
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K5 ["FFlagDebugLogAssistantUI"]
       16 JUMPIFNOT                        R3 ; [+9]
       17 GETIMPORT                        R3 K7 [print]
       19 LOADK                            R4 K8 ["[Remote ACP] sequencer initialize sessionId=%* nextSequence=%*"]
       20 MOVE                             R6 R0
       21 MOVE                             R7 R1
       22 NAMECALL                         R4 R4 K9 ["format"]
       24 CALL                             R4 3 1
       25 CALL                             R3 1 0
       26 RETURN                           R0 0
       27 GETTABLEKS                       R3 R2 K0 ["nextSequence"]
       29 JUMPIFNOTLE                      R1 R3 ; [+2]
       31 RETURN                           R0 0
       32 SETTABLEKS                       R1 R2 K0 ["nextSequence"]
       34 GETTABLEKS                       R3 R2 K1 ["pending"]
       36 LOADNIL                          R4
       37 LOADNIL                          R5
       38 FORGPREP                         R3
       39 JUMPIFNOTLT                      R6 R1 ; [+5]
       41 GETTABLEKS                       R8 R2 K1 ["pending"]
       43 LOADNIL                          R9
       44 SETTABLE                         R9 R8 R6
       45 FORGLOOP                         R3 1 ; [-7]
       47 GETUPVAL                         R3 1
       48 GETTABLEKS                       R3 R3 K5 ["FFlagDebugLogAssistantUI"]
       50 JUMPIFNOT                        R3 ; [+9]
       51 GETIMPORT                        R3 K7 [print]
       53 LOADK                            R4 K10 ["[Remote ACP] sequencer advance sessionId=%* nextSequence=%*"]
       54 MOVE                             R6 R0
       55 MOVE                             R7 R1
       56 NAMECALL                         R4 R4 K9 ["format"]
       58 CALL                             R4 3 1
       59 CALL                             R3 1 0
       60 GETUPVAL                         R3 2
       61 MOVE                             R4 R2
       62 CALL                             R3 1 0
       63 GETIMPORT                        R3 K12 [next]
       65 GETTABLEKS                       R4 R2 K1 ["pending"]
       67 CALL                             R3 1 1
       68 JUMPIFNOTEQKNIL                  R3 ; [+12]
       70 GETTABLEKS                       R3 R2 K13 ["stallTimer"]
       72 JUMPIFNOT                        R3 ; [+31]
       73 LOADNIL                          R4
       74 SETTABLEKS                       R4 R2 K13 ["stallTimer"]
       76 GETIMPORT                        R4 K16 [task.cancel]
       78 MOVE                             R5 R3
       79 CALL                             R4 1 0
       80 RETURN                           R0 0
       81 GETTABLEKS                       R3 R2 K13 ["stallTimer"]
       83 JUMPIFNOTEQKNIL                  R3 ; [+20]
       85 GETIMPORT                        R3 K12 [next]
       87 GETTABLEKS                       R4 R2 K1 ["pending"]
       89 CALL                             R3 1 1
       90 JUMPIFNOTEQKNIL                  R3 ; [+2]
       92 RETURN                           R0 0
       93 GETIMPORT                        R3 K18 [task.delay]
       95 LOADN                            R4 5
       96 NEWCLOSURE                       R5 P0
       97 CAPTURE                          VAL R2
       98 CAPTURE                          VAL R0
       99 CAPTURE                          UPVAL U2
      100 CAPTURE                          UPVAL U3
      101 CALL                             R3 2 1
      102 SETTABLEKS                       R3 R2 K13 ["stallTimer"]
      104 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETTABLEKS                       R5 R4 K0 ["stallTimer"]
        6 JUMPIFNOT                        R5 ; [+7]
        7 LOADNIL                          R6
        8 SETTABLEKS                       R6 R4 K0 ["stallTimer"]
       10 GETIMPORT                        R6 K3 [task.cancel]
       12 MOVE                             R7 R5
       13 CALL                             R6 1 0
       14 FORGLOOP                         R0 2 ; [-11]
       16 GETIMPORT                        R0 K6 [table.clear]
       18 GETUPVAL                         R1 0
       19 CALL                             R0 1 0
       20 RETURN                           R0 0

PROTO_32:
        0 NEWTABLE                         R1 0 0
        2 DUPCLOSURE                       R2 K0 [PROTO_24]
        3 DUPCLOSURE                       R3 K1 [PROTO_25]
        4 NEWCLOSURE                       R4 P2
        5 CAPTURE                          VAL R0
        6 NEWCLOSURE                       R5 P3
        7 CAPTURE                          VAL R4
        8 CAPTURE                          VAL R5
        9 NEWCLOSURE                       R6 P4
       10 CAPTURE                          VAL R1
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          VAL R4
       13 CAPTURE                          VAL R5
       14 NEWCLOSURE                       R7 P5
       15 CAPTURE                          VAL R1
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          VAL R4
       18 CAPTURE                          VAL R5
       19 NEWCLOSURE                       R8 P6
       20 CAPTURE                          VAL R1
       21 DUPTABLE                         R9 K5 [{"initialize", "push", "reset"}]
       22 SETTABLEKS                       R7 R9 K2 ["initialize"]
       24 SETTABLEKS                       R6 R9 K3 ["push"]
       26 SETTABLEKS                       R8 R9 K4 ["reset"]
       28 RETURN                           R9 1

PROTO_33:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+3]
        2 MOVE                             R2 R1
        3 MOVE                             R3 R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["detail"]
        4 NAMECALL                         R0 R0 K1 ["JSONDecode"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["message"]
        4 NAMECALL                         R0 R0 K1 ["JSONDecode"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_36:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+7]
        8 FASTCALL1                        TYPEOF R2 ; [+3]
        9 MOVE                             R4 R2
       10 GETIMPORT                        R3 K3 [typeof]
       12 CALL                             R3 1 1
       13 JUMPIFEQKS                       R3 K4 ["table"] ; [+2]
       15 RETURN                           R0 0
       16 GETTABLEKS                       R3 R2 K5 ["source"]
       18 JUMPIFEQKNIL                     R3 ; [+6]
       20 GETTABLEKS                       R3 R2 K5 ["source"]
       22 JUMPIFEQKS                       R3 K6 ["CAPStudioAssistant"] ; [+2]
       24 RETURN                           R0 0
       25 GETTABLEKS                       R3 R2 K7 ["created_app"]
       27 JUMPIFEQKNIL                     R3 ; [+6]
       29 GETTABLEKS                       R3 R2 K7 ["created_app"]
       31 JUMPIFEQKS                       R3 K8 ["studio"] ; [+2]
       33 RETURN                           R0 0
       34 NEWCLOSURE                       R4 P1
       35 CAPTURE                          UPVAL U0
       36 CAPTURE                          VAL R2
       37 FASTPCALL                        pcall 1 ; [+2]
       38 GETIMPORT                        R3 K1 [pcall]
       40 CALL                             R3 1 2
       41 JUMPIFNOT                        R3 ; [+7]
       42 FASTCALL1                        TYPEOF R4 ; [+3]
       43 MOVE                             R6 R4
       44 GETIMPORT                        R5 K3 [typeof]
       46 CALL                             R5 1 1
       47 JUMPIFEQKS                       R5 K4 ["table"] ; [+2]
       49 RETURN                           R0 0
       50 GETTABLEKS                       R5 R2 K9 ["request_id"]
       52 GETTABLEKS                       R7 R2 K10 ["sequence_number"]
       54 FASTCALL1                        TONUMBER R7 ; [+2]
       55 GETIMPORT                        R6 K12 [tonumber]
       57 CALL                             R6 1 1
       58 JUMPIF                           R6 ; [+6]
       59 GETTABLEKS                       R7 R2 K13 ["sequenceNumber"]
       61 FASTCALL1                        TONUMBER R7 ; [+2]
       62 GETIMPORT                        R6 K12 [tonumber]
       64 CALL                             R6 1 1
       65 GETUPVAL                         R7 1
       66 GETTABLEKS                       R7 R7 K14 ["FFlagDebugLogAssistantUI"]
       68 JUMPIFNOT                        R7 ; [+12]
       69 GETIMPORT                        R7 K16 [print]
       71 LOADK                            R8 K17 ["[Remote ACP] received notification %*"]
       72 GETUPVAL                         R10 0
       73 MOVE                             R12 R2
       74 NAMECALL                         R10 R10 K18 ["JSONEncode"]
       76 CALL                             R10 2 1
       77 NAMECALL                         R8 R8 K19 ["format"]
       79 CALL                             R8 2 1
       80 CALL                             R7 1 0
       81 FASTCALL1                        TYPEOF R5 ; [+3]
       82 MOVE                             R8 R5
       83 GETIMPORT                        R7 K3 [typeof]
       85 CALL                             R7 1 1
       86 JUMPIFNOTEQKS                    R7 K20 ["string"] ; [+16]
       88 FASTCALL1                        TYPEOF R6 ; [+3]
       89 MOVE                             R8 R6
       90 GETIMPORT                        R7 K3 [typeof]
       92 CALL                             R7 1 1
       93 JUMPIFNOTEQKS                    R7 K21 ["number"] ; [+9]
       95 GETUPVAL                         R7 2
       96 GETTABLEKS                       R7 R7 K22 ["push"]
       98 MOVE                             R8 R5
       99 MOVE                             R9 R6
      100 MOVE                             R10 R4
      101 CALL                             R7 3 0
      102 RETURN                           R0 0
      103 GETUPVAL                         R7 3
      104 MOVE                             R8 R4
      105 CALL                             R7 1 0
      106 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagDebugLogAssistantUI"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETIMPORT                        R0 K2 [print]
        6 LOADK                            R1 K3 ["[Remote ACP] unsubscribe from backend notifications"]
        7 CALL                             R0 1 0
        8 LOADNIL                          R0
        9 SETUPVAL                         R0 1
       10 GETUPVAL                         R0 2
       11 GETTABLEKS                       R0 R0 K4 ["reset"]
       13 CALL                             R0 0 0
       14 GETUPVAL                         R0 3
       15 JUMPIFNOT                        R0 ; [+6]
       16 GETUPVAL                         R0 3
       17 NAMECALL                         R0 R0 K5 ["Disconnect"]
       19 CALL                             R0 1 0
       20 LOADNIL                          R0
       21 SETUPVAL                         R0 3
       22 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagDebugLogAssistantUI"]
        3 JUMPIFNOT                        R1 ; [+4]
        4 GETIMPORT                        R1 K2 [print]
        6 LOADK                            R2 K3 ["[Remote ACP] subscribe namespace=AssistantPlugin"]
        7 CALL                             R1 1 0
        8 SETUPVAL                         R0 1
        9 NEWCLOSURE                       R1 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          VAL R0
       14 GETUPVAL                         R2 4
       15 GETTABLEKS                       R2 R2 K4 ["get"]
       17 CALL                             R2 0 1
       18 GETTABLEKS                       R2 R2 K5 ["listen"]
       20 LOADK                            R3 K6 ["AssistantPlugin"]
       21 MOVE                             R4 R1
       22 CALL                             R2 2 1
       23 NEWCLOSURE                       R3 P1
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          UPVAL U1
       26 CAPTURE                          UPVAL U3
       27 CAPTURE                          REF R2
       28 CLOSEUPVALS                      R2
       29 RETURN                           R3 1

PROTO_39:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETUPVAL                         R4 2
        4 GETUPVAL                         R6 3
        5 ORK                              R5 R6 K0 ["injected"]
        6 CALL                             R1 4 2
        7 JUMPIFNOT                        R1 ; [+7]
        8 FASTCALL1                        TYPEOF R2 ; [+3]
        9 MOVE                             R4 R2
       10 GETIMPORT                        R3 K2 [typeof]
       12 CALL                             R3 1 1
       13 JUMPIFEQKS                       R3 K3 ["table"] ; [+2]
       15 RETURN                           R1 2
       16 GETTABLEKS                       R3 R2 K4 ["result"]
       18 GETTABLEKS                       R4 R0 K5 ["method"]
       20 JUMPIFNOTEQKS                    R4 K6 ["session/new"] ; [+24]
       22 FASTCALL1                        TYPEOF R3 ; [+3]
       23 MOVE                             R5 R3
       24 GETIMPORT                        R4 K2 [typeof]
       26 CALL                             R4 1 1
       27 JUMPIFNOTEQKS                    R4 K3 ["table"] ; [+17]
       29 GETTABLEKS                       R4 R3 K7 ["sessionId"]
       31 FASTCALL1                        TYPEOF R4 ; [+3]
       32 MOVE                             R6 R4
       33 GETIMPORT                        R5 K2 [typeof]
       35 CALL                             R5 1 1
       36 JUMPIFNOTEQKS                    R5 K8 ["string"] ; [+79]
       38 GETUPVAL                         R5 4
       39 GETTABLEKS                       R5 R5 K9 ["initialize"]
       41 MOVE                             R6 R4
       42 LOADN                            R7 1
       43 CALL                             R5 2 0
       44 RETURN                           R1 2
       45 GETTABLEKS                       R4 R0 K5 ["method"]
       47 JUMPIFNOTEQKS                    R4 K10 ["session/load"] ; [+68]
       49 GETTABLEKS                       R5 R0 K11 ["params"]
       51 FASTCALL1                        TYPEOF R5 ; [+2]
       52 GETIMPORT                        R4 K2 [typeof]
       54 CALL                             R4 1 1
       55 JUMPIFNOTEQKS                    R4 K3 ["table"] ; [+60]
       57 FASTCALL1                        TYPEOF R3 ; [+3]
       58 MOVE                             R5 R3
       59 GETIMPORT                        R4 K2 [typeof]
       61 CALL                             R4 1 1
       62 JUMPIFNOTEQKS                    R4 K3 ["table"] ; [+53]
       64 GETTABLEKS                       R4 R0 K11 ["params"]
       66 GETTABLEKS                       R4 R4 K7 ["sessionId"]
       68 GETTABLEKS                       R5 R3 K12 ["history"]
       70 FASTCALL1                        TYPEOF R4 ; [+3]
       71 MOVE                             R7 R4
       72 GETIMPORT                        R6 K2 [typeof]
       74 CALL                             R6 1 1
       75 JUMPIFNOTEQKS                    R6 K8 ["string"] ; [+40]
       77 LOADN                            R6 0
       78 FASTCALL1                        TYPEOF R5 ; [+3]
       79 MOVE                             R8 R5
       80 GETIMPORT                        R7 K2 [typeof]
       82 CALL                             R7 1 1
       83 JUMPIFNOTEQKS                    R7 K3 ["table"] ; [+26]
       85 MOVE                             R7 R5
       86 LOADNIL                          R8
       87 LOADNIL                          R9
       88 FORGPREP                         R7
       89 FASTCALL1                        TYPEOF R11 ; [+3]
       90 MOVE                             R14 R11
       91 GETIMPORT                        R13 K2 [typeof]
       93 CALL                             R13 1 1
       94 JUMPIFNOTEQKS                    R13 K3 ["table"] ; [+8]
       96 GETTABLEKS                       R13 R11 K13 ["sequenceId"]
       98 FASTCALL1                        TONUMBER R13 ; [+2]
       99 GETIMPORT                        R12 K15 [tonumber]
      101 CALL                             R12 1 1
      102 JUMP                             ; [+1]
      103 LOADNIL                          R12
      104 JUMPIFNOT                        R12 ; [+3]
      105 JUMPIFNOTLT                      R6 R12 ; [+2]
      107 MOVE                             R6 R12
      108 FORGLOOP                         R7 2 ; [-20]
      110 GETUPVAL                         R7 4
      111 GETTABLEKS                       R7 R7 K9 ["initialize"]
      113 MOVE                             R8 R4
      114 ADDK                             R9 R6 K16 [1]
      115 CALL                             R7 2 0
      116 RETURN                           R1 2

PROTO_40:
        0 LOADNIL                          R3
        1 GETUPVAL                         R4 0
        2 NEWCLOSURE                       R5 P0
        3 CAPTURE                          REF R3
        4 CALL                             R4 1 1
        5 NEWCLOSURE                       R5 P1
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          REF R3
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          VAL R4
       10 CAPTURE                          UPVAL U3
       11 DUPTABLE                         R6 K2 [{"postAcp", "subscribe"}]
       12 NEWCLOSURE                       R7 P2
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          VAL R0
       15 CAPTURE                          VAL R1
       16 CAPTURE                          VAL R2
       17 CAPTURE                          VAL R4
       18 SETTABLEKS                       R7 R6 K0 ["postAcp"]
       20 SETTABLEKS                       R5 R6 K1 ["subscribe"]
       22 CLOSEUPVALS                      R3
       23 RETURN                           R6 1

PROTO_41:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FStringDebugCASBaseUrlOverride"]
        3 JUMPIFEQKS                       R1 K1 [""] ; [+3]
        5 MOVE                             R0 R1
        6 JUMP                             ; [+1]
        7 LOADNIL                          R0
        8 LOADK                            R1 K2 ["%*/creator-agents-service/v1"]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K3 ["get"]
       12 CALL                             R3 0 1
       13 GETTABLEKS                       R3 R3 K4 ["apisUrl"]
       15 LOADK                            R5 K5 ["/+$"]
       16 LOADK                            R6 K1 [""]
       17 NAMECALL                         R3 R3 K6 ["gsub"]
       19 CALL                             R3 3 1
       20 NAMECALL                         R1 R1 K7 ["format"]
       22 CALL                             R1 2 1
       23 OR                               R3 R0 R1
       24 LOADK                            R4 K8 ["%*/acp"]
       25 LOADK                            R8 K5 ["/+$"]
       26 LOADK                            R9 K1 [""]
       27 NAMECALL                         R6 R3 K6 ["gsub"]
       29 CALL                             R6 3 1
       30 NAMECALL                         R4 R4 K7 ["format"]
       32 CALL                             R4 2 1
       33 MOVE                             R2 R4
       34 JUMPIFNOT                        R0 ; [+13]
       35 GETUPVAL                         R4 2
       36 GETUPVAL                         R5 1
       37 GETTABLEKS                       R5 R5 K3 ["get"]
       39 CALL                             R5 0 1
       40 GETTABLEKS                       R5 R5 K9 ["getUserId"]
       42 NEWCLOSURE                       R3 P0
       43 CAPTURE                          UPVAL U3
       44 CAPTURE                          VAL R5
       45 CAPTURE                          VAL R4
       46 CAPTURE                          VAL R2
       47 JUMP                             ; [+5]
       48 GETUPVAL                         R3 4
       49 GETTABLEKS                       R3 R3 K10 ["Acp"]
       51 GETTABLEKS                       R3 R3 K11 ["postAcpAsync"]
       53 GETUPVAL                         R4 0
       54 GETTABLEKS                       R4 R4 K12 ["FFlagDebugLogAssistantUI"]
       56 JUMPIFNOT                        R4 ; [+16]
       57 GETIMPORT                        R4 K14 [print]
       59 LOADK                            R5 K15 ["[Remote ACP] create deps endpoint=%* localOverride=%*"]
       60 MOVE                             R7 R2
       61 JUMPIFNOTEQKNIL                  R0 ; [+2]
       63 LOADB                            R9 0 +1
       64 LOADB                            R9 1
       65 FASTCALL1                        TOSTRING R9 ; [+2]
       66 GETIMPORT                        R8 K17 [tostring]
       68 CALL                             R8 1 1
       69 NAMECALL                         R5 R5 K7 ["format"]
       71 CALL                             R5 3 1
       72 CALL                             R4 1 0
       73 GETUPVAL                         R4 5
       74 MOVE                             R5 R3
       75 GETUPVAL                         R6 6
       76 GETTABLEKS                       R6 R6 K18 ["getGameMetadata"]
       78 MOVE                             R7 R2
       79 CALL                             R4 3 1
       80 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["AssistantUI"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Flags"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K14 ["Framework"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R0 K12 ["Src"]
       38 GETTABLEKS                       R6 R6 K15 ["Util"]
       40 GETTABLEKS                       R6 R6 K16 ["NotificationManagerStore"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R0 K10 ["Packages"]
       47 GETTABLEKS                       R7 R7 K17 ["OpenApiCreatorAgentsService"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K9 [require]
       52 GETTABLEKS                       R8 R0 K12 ["Src"]
       54 GETTABLEKS                       R8 R8 K15 ["Util"]
       56 GETTABLEKS                       R8 R8 K18 ["StudioGameMetadata"]
       58 CALL                             R7 1 1
       59 GETTABLEKS                       R8 R2 K19 ["Guest"]
       61 GETTABLEKS                       R8 R8 K20 ["Environment"]
       63 GETTABLEKS                       R9 R2 K21 ["FlagUtils"]
       65 GETTABLEKS                       R9 R9 K22 ["getIsCreditMeteringEnabled"]
       67 GETTABLEKS                       R10 R4 K23 ["Http"]
       69 GETTABLEKS                       R10 R10 K24 ["Networking"]
       71 GETTABLEKS                       R10 R10 K25 ["new"]
       73 DUPTABLE                         R11 K29 [{["isInternal"] = True, ["loggingLevel"]}]
       74 GETTABLEKS                       R13 R3 K30 ["FFlagDebugLogAssistantUI"]
       76 JUMPIFNOT                        R13 ; [+2]
       77 LOADN                            R12 4
       78 JUMP                             ; [+1]
       79 LOADN                            R12 0
       80 SETTABLEKS                       R12 R11 K28 ["loggingLevel"]
       82 CALL                             R10 1 1
       83 DUPCLOSURE                       R11 K31 [PROTO_0]
       84 CAPTURE                          VAL R3
       85 DUPCLOSURE                       R12 K32 [PROTO_1]
       86 DUPCLOSURE                       R13 K33 [PROTO_2]
       87 CAPTURE                          VAL R12
       88 CAPTURE                          VAL R3
       89 CAPTURE                          VAL R8
       90 DUPCLOSURE                       R14 K34 [PROTO_3]
       91 DUPCLOSURE                       R15 K35 [PROTO_4]
       92 DUPCLOSURE                       R16 K36 [PROTO_5]
       93 DUPCLOSURE                       R17 K37 [PROTO_11]
       94 CAPTURE                          VAL R1
       95 DUPCLOSURE                       R18 K38 [PROTO_13]
       96 CAPTURE                          VAL R3
       97 CAPTURE                          VAL R8
       98 CAPTURE                          VAL R2
       99 DUPCLOSURE                       R19 K39 [PROTO_14]
      100 CAPTURE                          VAL R18
      101 DUPCLOSURE                       R20 K40 [PROTO_15]
      102 CAPTURE                          VAL R12
      103 CAPTURE                          VAL R3
      104 DUPCLOSURE                       R21 K41 [PROTO_16]
      105 CAPTURE                          VAL R3
      106 CAPTURE                          VAL R14
      107 CAPTURE                          VAL R19
      108 CAPTURE                          VAL R12
      109 DUPCLOSURE                       R22 K42 [PROTO_17]
      110 DUPCLOSURE                       R23 K43 [PROTO_18]
      111 CAPTURE                          VAL R3
      112 CAPTURE                          VAL R19
      113 CAPTURE                          VAL R12
      114 DUPCLOSURE                       R24 K44 [PROTO_19]
      115 DUPCLOSURE                       R25 K45 [PROTO_20]
      116 CAPTURE                          VAL R3
      117 CAPTURE                          VAL R12
      118 DUPCLOSURE                       R26 K46 [PROTO_21]
      119 DUPCLOSURE                       R27 K47 [PROTO_23]
      120 CAPTURE                          VAL R21
      121 CAPTURE                          VAL R23
      122 CAPTURE                          VAL R24
      123 CAPTURE                          VAL R25
      124 CAPTURE                          VAL R9
      125 CAPTURE                          VAL R26
      126 CAPTURE                          VAL R12
      127 CAPTURE                          VAL R3
      128 CAPTURE                          VAL R1
      129 CAPTURE                          VAL R14
      130 CAPTURE                          VAL R8
      131 DUPCLOSURE                       R28 K48 [PROTO_32]
      132 CAPTURE                          VAL R3
      133 DUPCLOSURE                       R29 K49 [PROTO_40]
      134 CAPTURE                          VAL R28
      135 CAPTURE                          VAL R3
      136 CAPTURE                          VAL R1
      137 CAPTURE                          VAL R5
      138 CAPTURE                          VAL R27
      139 DUPCLOSURE                       R30 K50 [PROTO_41]
      140 CAPTURE                          VAL R3
      141 CAPTURE                          VAL R8
      142 CAPTURE                          VAL R10
      143 CAPTURE                          VAL R1
      144 CAPTURE                          VAL R6
      145 CAPTURE                          VAL R29
      146 CAPTURE                          VAL R7
      147 DUPTABLE                         R31 K56 [{"createRemoteACPAgentDeps", "createSessionUpdateSequencer", "makeAcpEndpoint", "makeLocalPostAcpAsync", "makeRemoteACPAgentDeps"}]
      148 SETTABLEKS                       R30 R31 K51 ["createRemoteACPAgentDeps"]
      150 SETTABLEKS                       R28 R31 K52 ["createSessionUpdateSequencer"]
      152 SETTABLEKS                       R16 R31 K53 ["makeAcpEndpoint"]
      154 SETTABLEKS                       R17 R31 K54 ["makeLocalPostAcpAsync"]
      156 SETTABLEKS                       R29 R31 K55 ["makeRemoteACPAgentDeps"]
      158 RETURN                           R31 1
