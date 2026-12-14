PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagDebugAssistantMcpCaptureLogging"]
        3 JUMPIFNOT                        R1 ; [+8]
        4 GETIMPORT                        R1 K2 [warn]
        6 LOADK                            R2 K3 ["[McpCaptureController] %*"]
        7 MOVE                             R4 R0
        8 NAMECALL                         R2 R2 K4 ["format"]
       10 CALL                             R2 2 1
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 NEWCLOSURE                       R8 P0
        5 CAPTURE                          VAL R1
        6 CAPTURE                          VAL R6
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R7 K1 [pcall]
       10 CALL                             R7 1 2
       11 JUMPIF                           R7 ; [+22]
       12 LOADK                            R9 K2 ["Failed to %*: %*"]
       13 MOVE                             R11 R0
       14 FASTCALL1                        TOSTRING R8 ; [+3]
       15 MOVE                             R13 R8
       16 GETIMPORT                        R12 K4 [tostring]
       18 CALL                             R12 1 1
       19 NAMECALL                         R9 R9 K5 ["format"]
       21 CALL                             R9 3 1
       22 GETUPVAL                         R10 1
       23 GETTABLEKS                       R10 R10 K6 ["FFlagDebugAssistantMcpCaptureLogging"]
       25 JUMPIFNOT                        R10 ; [+8]
       26 GETIMPORT                        R10 K8 [warn]
       28 LOADK                            R11 K9 ["[McpCaptureController] %*"]
       29 MOVE                             R13 R9
       30 NAMECALL                         R11 R11 K5 ["format"]
       32 CALL                             R11 2 1
       33 CALL                             R10 1 0
       34 FORGLOOP                         R2 2 ; [-31]
       36 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+1]
        2 RETURN                           R0 0
        3 NEWCLOSURE                       R4 P0
        4 CAPTURE                          VAL R2
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R1
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R3 K1 [pcall]
       10 CALL                             R3 1 2
       11 JUMPIF                           R3 ; [+22]
       12 LOADK                            R5 K2 ["Failed to send %*: %*"]
       13 MOVE                             R7 R0
       14 FASTCALL1                        TOSTRING R4 ; [+3]
       15 MOVE                             R9 R4
       16 GETIMPORT                        R8 K4 [tostring]
       18 CALL                             R8 1 1
       19 NAMECALL                         R5 R5 K5 ["format"]
       21 CALL                             R5 3 1
       22 GETUPVAL                         R6 1
       23 GETTABLEKS                       R6 R6 K6 ["FFlagDebugAssistantMcpCaptureLogging"]
       25 JUMPIFNOT                        R6 ; [+8]
       26 GETIMPORT                        R6 K8 [warn]
       28 LOADK                            R7 K9 ["[McpCaptureController] %*"]
       29 MOVE                             R9 R5
       30 NAMECALL                         R7 R7 K5 ["format"]
       32 CALL                             R7 2 1
       33 CALL                             R6 1 0
       34 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["onNotifierChanged"]
        2 CALL                             R1 0 0
        3 RETURN                           R0 0

PROTO_6:
        0 SETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADK                            R2 K0 ["update the capture state"]
        3 DUPCLOSURE                       R3 K1 [PROTO_5]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQ                      R1 R0 ; [+7]
        3 LOADNIL                          R1
        4 SETUPVAL                         R1 0
        5 GETUPVAL                         R1 1
        6 LOADK                            R2 K0 ["update the capture state"]
        7 DUPCLOSURE                       R3 K1 [PROTO_5]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["onExecution"]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R0 K2 [table.remove]
        2 GETUPVAL                         R1 0
        3 LOADN                            R2 1
        4 CALL                             R0 2 1
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R1 1
        7 LOADK                            R2 K3 ["record a Studio tool call"]
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          VAL R0
       10 CALL                             R1 2 0
       11 JUMPBACK                         ; [-12]
       12 LOADB                            R0 0
       13 SETUPVAL                         R0 2
       14 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R1 K2 [table.insert]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 1
        8 JUMPIF                           R1 ; [+6]
        9 LOADB                            R1 1
       10 SETUPVAL                         R1 1
       11 GETIMPORT                        R1 K5 [task.defer]
       13 GETUPVAL                         R2 2
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["onRecord"]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["read a prompt record"]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R0
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["onRemoteExecution"]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["read a Studio tool call"]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R0
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["onSharingChanged"]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["apply a sharing change"]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R0
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["JSONEncode"]
        3 GETUPVAL                         R3 0
        4 MOVE                             R4 R0
        5 FASTPCALL                        pcall 3 ; [+2]
        6 GETIMPORT                        R1 K2 [pcall]
        8 CALL                             R1 3 2
        9 JUMPIFNOT                        R1 ; [+2]
       10 MOVE                             R3 R2
       11 RETURN                           R3 1
       12 FASTCALL1                        TOSTRING R0 ; [+3]
       13 MOVE                             R4 R0
       14 GETIMPORT                        R3 K4 [tostring]
       16 CALL                             R3 1 1
       17 RETURN                           R3 1

PROTO_18:
        0 LENGTH                           R2 R0
        1 JUMPIFNOTLE                      R2 R1 ; [+4]
        3 MOVE                             R2 R0
        4 LOADB                            R3 0
        5 RETURN                           R2 2
        6 GETUPVAL                         R2 0
        7 MOVE                             R3 R0
        8 MOVE                             R4 R1
        9 CALL                             R2 2 1
       10 LOADB                            R3 1
       11 RETURN                           R2 2

PROTO_19:
        0 MOVE                             R3 R1
        1 MOVE                             R4 R2
        2 LOADB                            R5 0
        3 LOADB                            R6 0
        4 LOADN                            R9 1
        5 LOADN                            R7 3
        6 LOADN                            R8 1
        7 FORNPREP                         R7
        8 LOADNIL                          R10
        9 GETUPVAL                         R11 0
       10 GETTABLEKS                       R11 R11 K0 ["redactValue"]
       12 MOVE                             R12 R0
       13 MOVE                             R13 R3
       14 CALL                             R11 2 3
       15 MOVE                             R10 R11
       16 MOVE                             R5 R12
       17 MOVE                             R6 R13
       18 JUMPIFNOTEQKNIL                  R10 ; [+3]
       20 MOVE                             R4 R2
       21 JUMP                             ; [+18]
       22 GETUPVAL                         R13 1
       23 GETTABLEKS                       R13 R13 K1 ["JSONEncode"]
       25 GETUPVAL                         R14 1
       26 MOVE                             R15 R10
       27 FASTPCALL                        pcall 3 ; [+2]
       28 GETIMPORT                        R12 K3 [pcall]
       30 CALL                             R12 3 2
       31 JUMPIFNOT                        R12 ; [+2]
       32 MOVE                             R4 R13
       33 JUMP                             ; [+6]
       34 FASTCALL1                        TOSTRING R10 ; [+3]
       35 MOVE                             R15 R10
       36 GETIMPORT                        R14 K5 [tostring]
       38 CALL                             R14 1 1
       39 MOVE                             R4 R14
       40 LENGTH                           R11 R4
       41 JUMPIFLE                         R11 R1 ; [+11]
       43 MUL                              R14 R3 R1
       44 LENGTH                           R15 R4
       45 DIV                              R13 R14 R15
       46 MULK                             R12 R13 K6 [0.9]
       47 FASTCALL1                        MATH_FLOOR R12 ; [+2]
       48 GETIMPORT                        R11 K9 [math.floor]
       50 CALL                             R11 1 1
       51 MOVE                             R3 R11
       52 FORNLOOP                         R7
       53 RETURN                           R4 3

PROTO_20:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["content"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 FASTCALL1                        TYPEOF R6 ; [+3]
        8 MOVE                             R8 R6
        9 GETIMPORT                        R7 K2 [typeof]
       11 CALL                             R7 1 1
       12 JUMPIFNOTEQKS                    R7 K3 ["table"] ; [+16]
       14 GETTABLEKS                       R7 R6 K4 ["type"]
       16 JUMPIFEQKS                       R7 K5 ["image"] ; [+5]
       18 GETTABLEKS                       R7 R6 K4 ["type"]
       20 JUMPIFNOTEQKS                    R7 K6 ["audio"] ; [+8]
       22 DUPTABLE                         R7 K9 [{["type"], ["omitted"] = True}]
       23 GETTABLEKS                       R8 R6 K4 ["type"]
       25 SETTABLEKS                       R8 R7 K4 ["type"]
       27 SETTABLE                         R7 R1 R5
       28 JUMP                             ; [+1]
       29 SETTABLE                         R6 R1 R5
       30 FORGLOOP                         R2 2 ; [-24]
       32 RETURN                           R1 1

PROTO_21:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["PlaceId"]
        2 NAMECALL                         R0 R0 K1 ["GetItem"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R1 0
        6 LOADK                            R3 K2 ["GameId"]
        7 NAMECALL                         R1 R1 K1 ["GetItem"]
        9 CALL                             R1 2 -1
       10 RETURN                           R0 -1

PROTO_22:
        0 JUMPIF                           R0 ; [+3]
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 RETURN                           R1 2
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R0
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R1 K1 [pcall]
        9 CALL                             R1 1 3
       10 JUMPIF                           R1 ; [+3]
       11 LOADNIL                          R4
       12 LOADNIL                          R5
       13 RETURN                           R4 2
       14 FASTCALL1                        TYPEOF R2 ; [+3]
       15 MOVE                             R6 R2
       16 GETIMPORT                        R5 K3 [typeof]
       18 CALL                             R5 1 1
       19 JUMPIFNOTEQKS                    R5 K4 ["number"] ; [+5]
       21 JUMPIFEQKN                       R2 K5 [0] ; [+3]
       23 MOVE                             R4 R2
       24 JUMP                             ; [+1]
       25 LOADNIL                          R4
       26 FASTCALL1                        TYPEOF R3 ; [+3]
       27 MOVE                             R7 R3
       28 GETIMPORT                        R6 K3 [typeof]
       30 CALL                             R6 1 1
       31 JUMPIFNOTEQKS                    R6 K4 ["number"] ; [+5]
       33 JUMPIFEQKN                       R3 K5 [0] ; [+3]
       35 MOVE                             R5 R3
       36 RETURN                           R4 2
       37 LOADNIL                          R5
       38 RETURN                           R4 2

PROTO_23:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["FFlagAssistantMcpCaptureAllToolCalls"]
        3 JUMPIF                           R4 ; [+46]
        4 GETTABLEKS                       R4 R0 K1 ["toolName"]
        6 GETUPVAL                         R5 1
        7 GETTABLEKS                       R5 R5 K2 ["ExecuteLuau"]
        9 JUMPIFEQ                         R4 R5 ; [+40]
       11 GETTABLEKS                       R4 R0 K3 ["result"]
       13 DUPTABLE                         R5 K15 [{["callId"], ["toolId"], ["toolName"], ["arguments"] = "{}", ["result"] = , ["truncated"] = False, ["redacted"] = False, ["isError"], ["placeId"], ["universeId"]}]
       14 SETTABLEKS                       R1 R5 K4 ["callId"]
       16 GETTABLEKS                       R6 R0 K5 ["toolId"]
       18 SETTABLEKS                       R6 R5 K5 ["toolId"]
       20 GETTABLEKS                       R6 R0 K1 ["toolName"]
       22 SETTABLEKS                       R6 R5 K1 ["toolName"]
       24 LOADB                            R6 1
       25 GETTABLEKS                       R7 R0 K16 ["errorMessage"]
       27 JUMPIFNOTEQKNIL                  R7 ; [+15]
       29 LOADB                            R6 0
       30 FASTCALL1                        TYPEOF R4 ; [+3]
       31 MOVE                             R8 R4
       32 GETIMPORT                        R7 K18 [typeof]
       34 CALL                             R7 1 1
       35 JUMPIFNOTEQKS                    R7 K19 ["table"] ; [+7]
       37 GETTABLEKS                       R7 R4 K12 ["isError"]
       39 JUMPIFEQKB                       R7 TRUE ; [+2]
       41 LOADB                            R6 0 +1
       42 LOADB                            R6 1
       43 SETTABLEKS                       R6 R5 K12 ["isError"]
       45 SETTABLEKS                       R2 R5 K13 ["placeId"]
       47 SETTABLEKS                       R3 R5 K14 ["universeId"]
       49 RETURN                           R5 1
       50 GETTABLEKS                       R4 R0 K20 ["args"]
       52 FASTCALL1                        TYPEOF R4 ; [+3]
       53 MOVE                             R6 R4
       54 GETIMPORT                        R5 K18 [typeof]
       56 CALL                             R5 1 1
       57 JUMPIFNOTEQKS                    R5 K19 ["table"] ; [+9]
       59 GETIMPORT                        R5 K22 [table.clone]
       61 MOVE                             R6 R4
       62 CALL                             R5 1 1
       63 MOVE                             R4 R5
       64 LOADNIL                          R5
       65 SETTABLEKS                       R5 R4 K23 ["studio_id"]
       67 GETUPVAL                         R5 2
       68 MOVE                             R6 R4
       69 LOADN                            R7 20000
       70 LOADK                            R8 K7 ["{}"]
       71 CALL                             R5 3 3
       72 LENGTH                           R10 R5
       73 LOADN                            R11 20000
       74 JUMPIFNOTLE                      R10 R11 ; [+4]
       76 MOVE                             R8 R5
       77 LOADB                            R9 0
       78 JUMP                             ; [+6]
       79 GETUPVAL                         R10 3
       80 MOVE                             R11 R5
       81 LOADN                            R12 20000
       82 CALL                             R10 2 1
       83 MOVE                             R8 R10
       84 LOADB                            R9 1
       85 LOADNIL                          R10
       86 LOADNIL                          R11
       87 LOADNIL                          R12
       88 LOADNIL                          R13
       89 GETTABLEKS                       R14 R0 K16 ["errorMessage"]
       91 JUMPIFNOT                        R14 ; [+12]
       92 GETUPVAL                         R14 4
       93 GETTABLEKS                       R14 R14 K24 ["redactPrefix"]
       95 GETTABLEKS                       R15 R0 K16 ["errorMessage"]
       97 LOADK                            R16 K25 [50000]
       98 CALL                             R14 2 3
       99 MOVE                             R10 R14
      100 MOVE                             R11 R15
      101 MOVE                             R12 R16
      102 LOADB                            R13 1
      103 JUMP                             ; [+55]
      104 GETTABLEKS                       R14 R0 K3 ["result"]
      106 MOVE                             R15 R14
      107 FASTCALL1                        TYPEOF R14 ; [+3]
      108 MOVE                             R17 R14
      109 GETIMPORT                        R16 K18 [typeof]
      111 CALL                             R16 1 1
      112 JUMPIFNOTEQKS                    R16 K19 ["table"] ; [+23]
      114 GETTABLEKS                       R17 R14 K26 ["content"]
      116 FASTCALL1                        TYPEOF R17 ; [+2]
      117 GETIMPORT                        R16 K18 [typeof]
      119 CALL                             R16 1 1
      120 JUMPIFNOTEQKS                    R16 K19 ["table"] ; [+6]
      122 GETUPVAL                         R16 5
      123 MOVE                             R17 R14
      124 CALL                             R16 1 1
      125 MOVE                             R15 R16
      126 JUMP                             ; [+9]
      127 GETTABLEKS                       R16 R14 K26 ["content"]
      129 JUMPIFEQKNIL                     R16 ; [+4]
      131 GETTABLEKS                       R15 R14 K26 ["content"]
      133 JUMP                             ; [+2]
      134 GETTABLEKS                       R15 R14 K27 ["structuredContent"]
      136 GETUPVAL                         R16 2
      137 MOVE                             R17 R15
      138 LOADK                            R18 K25 [50000]
      139 LOADK                            R19 K28 ["null"]
      140 CALL                             R16 3 3
      141 MOVE                             R10 R16
      142 MOVE                             R11 R17
      143 MOVE                             R12 R18
      144 LOADB                            R16 0
      145 FASTCALL1                        TYPEOF R14 ; [+3]
      146 MOVE                             R18 R14
      147 GETIMPORT                        R17 K18 [typeof]
      149 CALL                             R17 1 1
      150 JUMPIFNOTEQKS                    R17 K19 ["table"] ; [+7]
      152 GETTABLEKS                       R17 R14 K12 ["isError"]
      154 JUMPIFEQKB                       R17 TRUE ; [+2]
      156 LOADB                            R16 0 +1
      157 LOADB                            R16 1
      158 MOVE                             R13 R16
      159 LENGTH                           R17 R10
      160 LOADK                            R18 K25 [50000]
      161 JUMPIFNOTLE                      R17 R18 ; [+4]
      163 MOVE                             R14 R10
      164 LOADB                            R15 0
      165 JUMP                             ; [+6]
      166 GETUPVAL                         R17 3
      167 MOVE                             R18 R10
      168 LOADK                            R19 K25 [50000]
      169 CALL                             R17 2 1
      170 MOVE                             R14 R17
      171 LOADB                            R15 1
      172 DUPTABLE                         R16 K29 [{"callId", "toolId", "toolName", "arguments", "result", "truncated", "redacted", "isError", "placeId", "universeId"}]
      173 SETTABLEKS                       R1 R16 K4 ["callId"]
      175 GETTABLEKS                       R17 R0 K5 ["toolId"]
      177 SETTABLEKS                       R17 R16 K5 ["toolId"]
      179 GETTABLEKS                       R17 R0 K1 ["toolName"]
      181 SETTABLEKS                       R17 R16 K1 ["toolName"]
      183 SETTABLEKS                       R8 R16 K6 ["arguments"]
      185 SETTABLEKS                       R14 R16 K3 ["result"]
      187 MOVE                             R17 R7
      188 JUMPIF                           R17 ; [+5]
      189 MOVE                             R17 R9
      190 JUMPIF                           R17 ; [+3]
      191 MOVE                             R17 R12
      192 JUMPIF                           R17 ; [+1]
      193 MOVE                             R17 R15
      194 SETTABLEKS                       R17 R16 K9 ["truncated"]
      196 OR                               R17 R6 R11
      197 SETTABLEKS                       R17 R16 K11 ["redacted"]
      199 SETTABLEKS                       R13 R16 K12 ["isError"]
      201 SETTABLEKS                       R2 R16 K13 ["placeId"]
      203 SETTABLEKS                       R3 R16 K14 ["universeId"]
      205 RETURN                           R16 1

PROTO_24:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 GETTABLEKS                       R1 R0 K3 ["callId"]
       11 GETTABLEKS                       R2 R0 K4 ["toolId"]
       13 GETTABLEKS                       R3 R0 K5 ["toolName"]
       15 GETTABLEKS                       R4 R0 K6 ["arguments"]
       17 FASTCALL1                        TYPEOF R1 ; [+3]
       18 MOVE                             R6 R1
       19 GETIMPORT                        R5 K1 [typeof]
       21 CALL                             R5 1 1
       22 JUMPIFNOTEQKS                    R5 K7 ["string"] ; [+22]
       24 FASTCALL1                        TYPEOF R2 ; [+3]
       25 MOVE                             R6 R2
       26 GETIMPORT                        R5 K1 [typeof]
       28 CALL                             R5 1 1
       29 JUMPIFNOTEQKS                    R5 K7 ["string"] ; [+15]
       31 FASTCALL1                        TYPEOF R3 ; [+3]
       32 MOVE                             R6 R3
       33 GETIMPORT                        R5 K1 [typeof]
       35 CALL                             R5 1 1
       36 JUMPIFNOTEQKS                    R5 K7 ["string"] ; [+8]
       38 FASTCALL1                        TYPEOF R4 ; [+3]
       39 MOVE                             R6 R4
       40 GETIMPORT                        R5 K1 [typeof]
       42 CALL                             R5 1 1
       43 JUMPIFEQKS                       R5 K7 ["string"] ; [+3]
       45 LOADNIL                          R5
       46 RETURN                           R5 1
       47 GETTABLEKS                       R5 R0 K8 ["result"]
       49 GETTABLEKS                       R6 R0 K9 ["placeId"]
       51 GETTABLEKS                       R7 R0 K10 ["universeId"]
       53 DUPTABLE                         R8 K14 [{"callId", "toolId", "toolName", "arguments", "result", "truncated", "redacted", "isError", "placeId", "universeId"}]
       54 SETTABLEKS                       R1 R8 K3 ["callId"]
       56 SETTABLEKS                       R2 R8 K4 ["toolId"]
       58 SETTABLEKS                       R3 R8 K5 ["toolName"]
       60 SETTABLEKS                       R4 R8 K6 ["arguments"]
       62 FASTCALL1                        TYPEOF R5 ; [+3]
       63 MOVE                             R11 R5
       64 GETIMPORT                        R10 K1 [typeof]
       66 CALL                             R10 1 1
       67 JUMPIFNOTEQKS                    R10 K7 ["string"] ; [+3]
       69 MOVE                             R9 R5
       70 JUMP                             ; [+1]
       71 LOADNIL                          R9
       72 SETTABLEKS                       R9 R8 K8 ["result"]
       74 GETTABLEKS                       R10 R0 K11 ["truncated"]
       76 JUMPIFEQKB                       R10 TRUE ; [+2]
       78 LOADB                            R9 0 +1
       79 LOADB                            R9 1
       80 SETTABLEKS                       R9 R8 K11 ["truncated"]
       82 GETTABLEKS                       R10 R0 K12 ["redacted"]
       84 JUMPIFEQKB                       R10 TRUE ; [+2]
       86 LOADB                            R9 0 +1
       87 LOADB                            R9 1
       88 SETTABLEKS                       R9 R8 K12 ["redacted"]
       90 GETTABLEKS                       R10 R0 K13 ["isError"]
       92 JUMPIFEQKB                       R10 TRUE ; [+2]
       94 LOADB                            R9 0 +1
       95 LOADB                            R9 1
       96 SETTABLEKS                       R9 R8 K13 ["isError"]
       98 FASTCALL1                        TYPEOF R6 ; [+3]
       99 MOVE                             R11 R6
      100 GETIMPORT                        R10 K1 [typeof]
      102 CALL                             R10 1 1
      103 JUMPIFNOTEQKS                    R10 K15 ["number"] ; [+3]
      105 MOVE                             R9 R6
      106 JUMP                             ; [+1]
      107 LOADNIL                          R9
      108 SETTABLEKS                       R9 R8 K9 ["placeId"]
      110 FASTCALL1                        TYPEOF R7 ; [+3]
      111 MOVE                             R11 R7
      112 GETIMPORT                        R10 K1 [typeof]
      114 CALL                             R10 1 1
      115 JUMPIFNOTEQKS                    R10 K15 ["number"] ; [+3]
      117 MOVE                             R9 R7
      118 JUMP                             ; [+1]
      119 LOADNIL                          R9
      120 SETTABLEKS                       R9 R8 K10 ["universeId"]
      122 RETURN                           R8 1

PROTO_25:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 JUMPIFNOTEQKNIL                  R1 ; [+6]
        4 JUMPIFEQ                         R0 R1 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1
        9 LENGTH                           R2 R0
       10 LENGTH                           R3 R1
       11 JUMPIFEQ                         R2 R3 ; [+3]
       13 LOADB                            R2 0
       14 RETURN                           R2 1
       15 MOVE                             R2 R0
       16 LOADNIL                          R3
       17 LOADNIL                          R4
       18 FORGPREP                         R2
       19 GETIMPORT                        R7 K2 [table.find]
       21 MOVE                             R8 R1
       22 MOVE                             R9 R6
       23 CALL                             R7 2 1
       24 JUMPIF                           R7 ; [+2]
       25 LOADB                            R7 0
       26 RETURN                           R7 1
       27 FORGLOOP                         R2 2 ; [-9]
       29 LOADB                            R2 1
       30 RETURN                           R2 1

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["plugin"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setEnabledAsync"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 1
        6 GETUPVAL                         R1 2
        7 JUMPIFNOT                        R1 ; [+12]
        8 JUMPIF                           R0 ; [+11]
        9 GETUPVAL                         R1 3
       10 JUMPIFNOT                        R1 ; [+8]
       11 GETUPVAL                         R1 3
       12 GETTABLEKS                       R1 R1 K1 ["publish"]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K2 ["isEnabled"]
       17 CALL                             R2 0 -1
       18 CALL                             R1 -1 0
       19 RETURN                           R0 0
       20 GETUPVAL                         R1 2
       21 JUMPIF                           R1 ; [+30]
       22 GETUPVAL                         R2 4
       23 GETTABLEKS                       R2 R2 K3 ["uninstallAsync"]
       25 GETUPVAL                         R3 1
       26 FASTPCALL                        pcall 2 ; [+2]
       27 GETIMPORT                        R1 K5 [pcall]
       29 CALL                             R1 2 2
       30 JUMPIF                           R1 ; [+21]
       31 LOADK                            R3 K6 ["Failed to remove MCP capture hooks: %*"]
       32 FASTCALL1                        TOSTRING R2 ; [+3]
       33 MOVE                             R6 R2
       34 GETIMPORT                        R5 K8 [tostring]
       36 CALL                             R5 1 1
       37 NAMECALL                         R3 R3 K9 ["format"]
       39 CALL                             R3 2 1
       40 GETUPVAL                         R4 5
       41 GETTABLEKS                       R4 R4 K10 ["FFlagDebugAssistantMcpCaptureLogging"]
       43 JUMPIFNOT                        R4 ; [+8]
       44 GETIMPORT                        R4 K12 [warn]
       46 LOADK                            R5 K13 ["[McpCaptureController] %*"]
       47 MOVE                             R7 R3
       48 NAMECALL                         R5 R5 K9 ["format"]
       50 CALL                             R5 2 1
       51 CALL                             R4 1 0
       52 RETURN                           R0 0

PROTO_28:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setupInstructionsObservable"]
        3 NAMECALL                         R0 R0 K1 ["get"]
        5 CALL                             R0 1 1
        6 JUMPIFEQKNIL                     R0 ; [+5]
        8 GETTABLEKS                       R1 R0 K2 ["error"]
       10 JUMPIFEQKNIL                     R1 ; [+3]
       12 LOADNIL                          R1
       13 RETURN                           R1 1
       14 RETURN                           R0 1

PROTO_30:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["serverStateObservable"]
        3 NAMECALL                         R1 R1 K1 ["get"]
        5 CALL                             R1 1 1
        6 JUMPIFEQKS                       R1 K2 ["connected"] ; [+2]
        8 LOADB                            R0 0 +1
        9 LOADB                            R0 1
       10 RETURN                           R0 1

PROTO_31:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getStatusAsync"]
        3 GETUPVAL                         R2 1
        4 FASTPCALL                        pcall 2 ; [+2]
        5 GETIMPORT                        R0 K2 [pcall]
        7 CALL                             R0 2 2
        8 JUMPIF                           R0 ; [+2]
        9 LOADB                            R2 0
       10 RETURN                           R2 1
       11 MOVE                             R2 R1
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 JUMPIFNOTEQKS                    R6 K3 ["notInstalled"] ; [+3]
       17 LOADB                            R7 1
       18 RETURN                           R7 1
       19 FORGLOOP                         R2 2 ; [-5]
       21 LOADB                            R2 0
       22 RETURN                           R2 1

PROTO_32:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["findStudioServerNamesAsync"]
        3 GETUPVAL                         R3 1
        4 MOVE                             R4 R0
        5 FASTPCALL                        pcall 3 ; [+2]
        6 GETIMPORT                        R1 K2 [pcall]
        8 CALL                             R1 3 2
        9 MOVE                             R3 R1
       10 JUMPIFNOT                        R3 ; [+5]
       11 GETUPVAL                         R4 2
       12 MOVE                             R5 R2
       13 GETUPVAL                         R6 3
       14 CALL                             R4 2 1
       15 NOT                              R3 R4
       16 RETURN                           R3 1

PROTO_33:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["installAsync"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K1 ["findStudioServerNamesAsync"]
        9 GETUPVAL                         R2 1
       10 GETUPVAL                         R3 2
       11 CALL                             R1 2 1
       12 SETUPVAL                         R1 3
       13 LOADB                            R1 0
       14 MOVE                             R2 R0
       15 LOADNIL                          R3
       16 LOADNIL                          R4
       17 FORGPREP                         R2
       18 MOVE                             R7 R1
       19 JUMPIF                           R7 ; [+4]
       20 JUMPIFEQKS                       R6 K2 ["failed"] ; [+2]
       22 LOADB                            R7 0 +1
       23 LOADB                            R7 1
       24 MOVE                             R1 R7
       25 FORGLOOP                         R2 2 ; [-8]
       27 GETUPVAL                         R2 4
       28 GETTABLEKS                       R2 R2 K3 ["FFlagDebugAssistantMcpCaptureLogging"]
       30 JUMPIFNOT                        R2 ; [+34]
       31 NEWTABLE                         R2 0 0
       33 GETUPVAL                         R3 0
       34 GETTABLEKS                       R3 R3 K4 ["HARNESS_IDS"]
       36 LOADNIL                          R4
       37 LOADNIL                          R5
       38 FORGPREP                         R3
       39 LOADK                            R10 K5 ["%*=%*"]
       40 MOVE                             R12 R7
       41 GETTABLE                         R13 R0 R7
       42 NAMECALL                         R10 R10 K6 ["format"]
       44 CALL                             R10 3 1
       45 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       47 MOVE                             R9 R2
       48 GETIMPORT                        R8 K9 [table.insert]
       50 CALL                             R8 2 0
       51 FORGLOOP                         R3 2 ; [-13]
       53 GETIMPORT                        R3 K11 [print]
       55 LOADK                            R4 K12 ["[McpCaptureController] installed hooks: %*"]
       56 GETIMPORT                        R6 K14 [table.concat]
       58 MOVE                             R7 R2
       59 LOADK                            R8 K15 [", "]
       60 CALL                             R6 2 1
       61 NAMECALL                         R4 R4 K6 ["format"]
       63 CALL                             R4 2 1
       64 CALL                             R3 1 0
       65 JUMPIFNOT                        R1 ; [+2]
       66 LOADNIL                          R2
       67 JUMP                             ; [+1]
       68 GETUPVAL                         R2 6
       69 SETUPVAL                         R2 5
       70 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+2]
        2 GETUPVAL                         R1 1
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K0 ["isEnabled"]
        8 CALL                             R1 0 1
        9 JUMPIFNOT                        R1 ; [+11]
       10 GETUPVAL                         R2 3
       11 GETTABLEKS                       R2 R2 K1 ["serverStateObservable"]
       13 NAMECALL                         R2 R2 K2 ["get"]
       15 CALL                             R2 1 1
       16 JUMPIFEQKS                       R2 K3 ["connected"] ; [+2]
       18 LOADB                            R1 0 +1
       19 LOADB                            R1 1
       20 JUMPIF                           R1 ; [+1]
       21 RETURN                           R0 0
       22 GETUPVAL                         R2 3
       23 GETTABLEKS                       R2 R2 K4 ["setupInstructionsObservable"]
       25 NAMECALL                         R2 R2 K2 ["get"]
       27 CALL                             R2 1 1
       28 JUMPIFEQKNIL                     R2 ; [+5]
       30 GETTABLEKS                       R3 R2 K5 ["error"]
       32 JUMPIFEQKNIL                     R3 ; [+3]
       34 LOADNIL                          R1
       35 JUMP                             ; [+1]
       36 MOVE                             R1 R2
       37 JUMPIF                           R1 ; [+1]
       38 RETURN                           R0 0
       39 GETUPVAL                         R2 4
       40 GETTABLEKS                       R2 R2 K6 ["getServerEntry"]
       42 MOVE                             R3 R1
       43 CALL                             R2 1 1
       44 GETUPVAL                         R3 5
       45 JUMPIFNOTEQ                      R3 R2 ; [+43]
       47 JUMPIFNOT                        R0 ; [+40]
       48 GETUPVAL                         R5 4
       49 GETTABLEKS                       R5 R5 K7 ["getStatusAsync"]
       51 GETUPVAL                         R6 6
       52 FASTPCALL                        pcall 2 ; [+2]
       53 GETIMPORT                        R4 K9 [pcall]
       55 CALL                             R4 2 2
       56 JUMPIF                           R4 ; [+2]
       57 LOADB                            R3 0
       58 JUMP                             ; [+11]
       59 MOVE                             R6 R5
       60 LOADNIL                          R7
       61 LOADNIL                          R8
       62 FORGPREP                         R6
       63 JUMPIFNOTEQKS                    R10 K10 ["notInstalled"] ; [+3]
       65 LOADB                            R3 1
       66 JUMP                             ; [+3]
       67 FORGLOOP                         R6 2 ; [-5]
       69 LOADB                            R3 0
       70 JUMPIF                           R3 ; [+18]
       71 GETUPVAL                         R5 4
       72 GETTABLEKS                       R5 R5 K11 ["findStudioServerNamesAsync"]
       74 GETUPVAL                         R6 6
       75 MOVE                             R7 R1
       76 FASTPCALL                        pcall 3 ; [+2]
       77 GETIMPORT                        R4 K9 [pcall]
       79 CALL                             R4 3 2
       80 MOVE                             R3 R4
       81 JUMPIFNOT                        R3 ; [+5]
       82 GETUPVAL                         R6 7
       83 MOVE                             R7 R5
       84 GETUPVAL                         R8 8
       85 CALL                             R6 2 1
       86 NOT                              R3 R6
       87 JUMPIF                           R3 ; [+1]
       88 RETURN                           R0 0
       89 LOADB                            R3 1
       90 SETUPVAL                         R3 1
       91 JUMPIFNOT                        R0 ; [+13]
       92 GETUPVAL                         R3 2
       93 GETTABLEKS                       R3 R3 K12 ["loadAsync"]
       95 GETUPVAL                         R4 6
       96 CALL                             R3 1 0
       97 GETUPVAL                         R3 2
       98 GETTABLEKS                       R3 R3 K0 ["isEnabled"]
      100 CALL                             R3 0 1
      101 JUMPIF                           R3 ; [+3]
      102 LOADB                            R3 0
      103 SETUPVAL                         R3 1
      104 RETURN                           R0 0
      105 NEWCLOSURE                       R4 P0
      106 CAPTURE                          UPVAL U4
      107 CAPTURE                          UPVAL U6
      108 CAPTURE                          VAL R1
      109 CAPTURE                          UPVAL U8
      110 CAPTURE                          UPVAL U9
      111 CAPTURE                          UPVAL U5
      112 CAPTURE                          VAL R2
      113 FASTPCALL                        pcall 1 ; [+2]
      114 GETIMPORT                        R3 K9 [pcall]
      116 CALL                             R3 1 2
      117 LOADB                            R5 0
      118 SETUPVAL                         R5 1
      119 JUMPIF                           R3 ; [+21]
      120 LOADK                            R5 K13 ["Failed to install MCP capture hooks: %*"]
      121 FASTCALL1                        TOSTRING R4 ; [+3]
      122 MOVE                             R8 R4
      123 GETIMPORT                        R7 K15 [tostring]
      125 CALL                             R7 1 1
      126 NAMECALL                         R5 R5 K16 ["format"]
      128 CALL                             R5 2 1
      129 GETUPVAL                         R6 9
      130 GETTABLEKS                       R6 R6 K17 ["FFlagDebugAssistantMcpCaptureLogging"]
      132 JUMPIFNOT                        R6 ; [+8]
      133 GETIMPORT                        R6 K19 [warn]
      135 LOADK                            R7 K20 ["[McpCaptureController] %*"]
      136 MOVE                             R9 R5
      137 NAMECALL                         R7 R7 K16 ["format"]
      139 CALL                             R7 2 1
      140 CALL                             R6 1 0
      141 RETURN                           R0 0

PROTO_35:
        0 DUPTABLE                         R1 K2 [{"enabled", "changed"}]
        1 GETUPVAL                         R3 0
        2 NOT                              R2 R3
        3 JUMPIFNOT                        R2 ; [+4]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K3 ["isEnabled"]
        7 CALL                             R2 0 1
        8 SETTABLEKS                       R2 R1 K0 ["enabled"]
       10 JUMPIFNOT                        R0 ; [+2]
       11 LOADB                            R2 1
       12 JUMP                             ; [+1]
       13 LOADNIL                          R2
       14 SETTABLEKS                       R2 R1 K1 ["changed"]
       16 GETUPVAL                         R2 2
       17 JUMPIF                           R2 ; [+1]
       18 RETURN                           R0 0
       19 LOADK                            R5 K4 ["notifications/roblox/captureState"]
       20 NEWCLOSURE                       R4 P0
       21 CAPTURE                          VAL R2
       22 CAPTURE                          VAL R5
       23 CAPTURE                          VAL R1
       24 FASTPCALL                        pcall 1 ; [+2]
       25 GETIMPORT                        R3 K6 [pcall]
       27 CALL                             R3 1 2
       28 JUMPIF                           R3 ; [+21]
       29 LOADK                            R5 K7 ["Failed to send notifications/roblox/captureState: %*"]
       30 FASTCALL1                        TOSTRING R4 ; [+3]
       31 MOVE                             R8 R4
       32 GETIMPORT                        R7 K9 [tostring]
       34 CALL                             R7 1 1
       35 NAMECALL                         R5 R5 K10 ["format"]
       37 CALL                             R5 2 1
       38 GETUPVAL                         R6 3
       39 GETTABLEKS                       R6 R6 K11 ["FFlagDebugAssistantMcpCaptureLogging"]
       41 JUMPIFNOT                        R6 ; [+8]
       42 GETIMPORT                        R6 K13 [warn]
       44 LOADK                            R7 K14 ["[McpCaptureController] %*"]
       45 MOVE                             R9 R5
       46 NAMECALL                         R7 R7 K10 ["format"]
       48 CALL                             R7 2 1
       49 CALL                             R6 1 0
       50 RETURN                           R0 0

PROTO_36:
        0 DUPTABLE                         R0 K3 [{[1], ["changed"] = }]
        1 GETUPVAL                         R2 0
        2 NOT                              R1 R2
        3 JUMPIFNOT                        R1 ; [+4]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K4 ["isEnabled"]
        7 CALL                             R1 0 1
        8 SETTABLEKS                       R1 R0 K0 ["enabled"]
       10 GETUPVAL                         R1 2
       11 JUMPIF                           R1 ; [+1]
       12 JUMP                             ; [+31]
       13 LOADK                            R4 K5 ["notifications/roblox/captureState"]
       14 NEWCLOSURE                       R3 P0
       15 CAPTURE                          VAL R1
       16 CAPTURE                          VAL R4
       17 CAPTURE                          VAL R0
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R2 K7 [pcall]
       21 CALL                             R2 1 2
       22 JUMPIF                           R2 ; [+21]
       23 LOADK                            R4 K8 ["Failed to send notifications/roblox/captureState: %*"]
       24 FASTCALL1                        TOSTRING R3 ; [+3]
       25 MOVE                             R7 R3
       26 GETIMPORT                        R6 K10 [tostring]
       28 CALL                             R6 1 1
       29 NAMECALL                         R4 R4 K11 ["format"]
       31 CALL                             R4 2 1
       32 GETUPVAL                         R5 3
       33 GETTABLEKS                       R5 R5 K12 ["FFlagDebugAssistantMcpCaptureLogging"]
       35 JUMPIFNOT                        R5 ; [+8]
       36 GETIMPORT                        R5 K14 [warn]
       38 LOADK                            R6 K15 ["[McpCaptureController] %*"]
       39 MOVE                             R8 R4
       40 NAMECALL                         R6 R6 K11 ["format"]
       42 CALL                             R6 2 1
       43 CALL                             R5 1 0
       44 GETUPVAL                         R0 2
       45 JUMPIFNOT                        R0 ; [+9]
       46 GETUPVAL                         R0 0
       47 JUMPIF                           R0 ; [+7]
       48 GETIMPORT                        R0 K18 [task.spawn]
       50 GETUPVAL                         R1 1
       51 GETTABLEKS                       R1 R1 K19 ["loadAsync"]
       53 GETUPVAL                         R2 4
       54 CALL                             R0 2 0
       55 RETURN                           R0 0

PROTO_37:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R2 R0 K3 ["enabled"]
        9 FASTCALL1                        TYPEOF R2 ; [+2]
       10 GETIMPORT                        R1 K1 [typeof]
       12 CALL                             R1 1 1
       13 JUMPIFEQKS                       R1 K4 ["boolean"] ; [+2]
       15 RETURN                           R0 0
       16 GETIMPORT                        R1 K7 [task.spawn]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K8 ["applyRemoteChangeAsync"]
       21 GETUPVAL                         R3 1
       22 GETTABLEKS                       R4 R0 K3 ["enabled"]
       24 CALL                             R1 3 0
       25 RETURN                           R0 0

PROTO_38:
        0 GETTABLEKS                       R1 R0 K0 ["callId"]
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["isEnabled"]
        6 CALL                             R2 0 1
        7 JUMPIF                           R2 ; [+1]
        8 RETURN                           R0 0
        9 GETUPVAL                         R2 1
       10 CALL                             R2 0 2
       11 GETUPVAL                         R4 2
       12 MOVE                             R5 R0
       13 MOVE                             R6 R1
       14 MOVE                             R7 R2
       15 MOVE                             R8 R3
       16 CALL                             R4 4 1
       17 GETUPVAL                         R5 3
       18 JUMPIF                           R5 ; [+1]
       19 RETURN                           R0 0
       20 LOADK                            R8 K2 ["notifications/roblox/captureExecution"]
       21 NEWCLOSURE                       R7 P0
       22 CAPTURE                          VAL R5
       23 CAPTURE                          VAL R8
       24 CAPTURE                          VAL R4
       25 FASTPCALL                        pcall 1 ; [+2]
       26 GETIMPORT                        R6 K4 [pcall]
       28 CALL                             R6 1 2
       29 JUMPIF                           R6 ; [+21]
       30 LOADK                            R8 K5 ["Failed to send notifications/roblox/captureExecution: %*"]
       31 FASTCALL1                        TOSTRING R7 ; [+3]
       32 MOVE                             R11 R7
       33 GETIMPORT                        R10 K7 [tostring]
       35 CALL                             R10 1 1
       36 NAMECALL                         R8 R8 K8 ["format"]
       38 CALL                             R8 2 1
       39 GETUPVAL                         R9 4
       40 GETTABLEKS                       R9 R9 K9 ["FFlagDebugAssistantMcpCaptureLogging"]
       42 JUMPIFNOT                        R9 ; [+8]
       43 GETIMPORT                        R9 K11 [warn]
       45 LOADK                            R10 K12 ["[McpCaptureController] %*"]
       46 MOVE                             R12 R8
       47 NAMECALL                         R10 R10 K8 ["format"]
       49 CALL                             R10 2 1
       50 CALL                             R9 1 0
       51 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isEnabled"]
        3 CALL                             R1 0 1
        4 JUMPIF                           R1 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 JUMPIFNOT                        R1 ; [+5]
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K1 ["recordStudioToolExecution"]
       13 MOVE                             R3 R1
       14 CALL                             R2 1 0
       15 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isEnabled"]
        3 CALL                             R1 0 1
        4 JUMPIF                           R1 ; [+5]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["clear"]
        8 CALL                             R1 0 0
        9 RETURN                           R0 0
       10 FASTCALL1                        TYPEOF R0 ; [+3]
       11 MOVE                             R2 R0
       12 GETIMPORT                        R1 K3 [typeof]
       14 CALL                             R1 1 1
       15 JUMPIFEQKS                       R1 K4 ["table"] ; [+2]
       17 RETURN                           R0 0
       18 GETTABLEKS                       R1 R0 K5 ["payload"]
       20 GETTABLEKS                       R2 R0 K6 ["harness"]
       22 JUMPIFNOTEQKS                    R2 K7 ["claude_code"] ; [+13]
       24 FASTCALL1                        TYPEOF R1 ; [+3]
       25 MOVE                             R3 R1
       26 GETIMPORT                        R2 K3 [typeof]
       28 CALL                             R2 1 1
       29 JUMPIFNOTEQKS                    R2 K4 ["table"] ; [+6]
       31 GETTABLEKS                       R2 R1 K8 ["cursor_version"]
       33 JUMPIFEQKNIL                     R2 ; [+2]
       35 RETURN                           R0 0
       36 GETUPVAL                         R2 2
       37 GETTABLEKS                       R2 R2 K9 ["FFlagDebugAssistantMcpCaptureLogging"]
       39 JUMPIFNOT                        R2 ; [+19]
       40 GETIMPORT                        R2 K11 [print]
       42 LOADK                            R3 K12 ["[McpCaptureController] received %*:%*"]
       43 GETTABLEKS                       R6 R0 K6 ["harness"]
       45 FASTCALL1                        TOSTRING R6 ; [+2]
       46 GETIMPORT                        R5 K14 [tostring]
       48 CALL                             R5 1 1
       49 GETTABLEKS                       R7 R0 K15 ["kind"]
       51 FASTCALL1                        TOSTRING R7 ; [+2]
       52 GETIMPORT                        R6 K14 [tostring]
       54 CALL                             R6 1 1
       55 NAMECALL                         R3 R3 K16 ["format"]
       57 CALL                             R3 3 1
       58 CALL                             R2 1 0
       59 GETUPVAL                         R2 1
       60 GETTABLEKS                       R2 R2 K17 ["ingestRecord"]
       62 MOVE                             R3 R0
       63 GETUPVAL                         R4 3
       64 CALL                             R2 2 0
       65 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 SUB                              R0 R1 R2
        4 LOADN                            R1 600
        5 JUMPIFNOTLE                      R1 R0 ; [+7]
        7 GETUPVAL                         R0 0
        8 CALL                             R0 0 1
        9 SETUPVAL                         R0 1
       10 GETUPVAL                         R0 2
       11 LOADB                            R1 1
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 3
       14 GETTABLEKS                       R0 R0 K0 ["isEnabled"]
       16 CALL                             R0 0 1
       17 JUMPIFNOT                        R0 ; [+5]
       18 GETUPVAL                         R0 4
       19 GETTABLEKS                       R0 R0 K1 ["flushExpired"]
       21 CALL                             R0 0 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R0 4
       24 GETTABLEKS                       R0 R0 K2 ["clear"]
       26 CALL                             R0 0 0
       27 RETURN                           R0 0

PROTO_42:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETIMPORT                        R1 K2 [task.spawn]
        3 GETUPVAL                         R2 0
        4 CALL                             R1 1 0
        5 JUMP                             ; [+8]
        6 LOADNIL                          R1
        7 SETUPVAL                         R1 1
        8 LOADNIL                          R1
        9 SETUPVAL                         R1 2
       10 GETUPVAL                         R1 3
       11 GETTABLEKS                       R1 R1 K3 ["clear"]
       13 CALL                             R1 0 0
       14 GETUPVAL                         R1 4
       15 JUMPIFNOT                        R1 ; [+5]
       16 GETUPVAL                         R1 4
       17 GETTABLEKS                       R1 R1 K4 ["publish"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 DUPTABLE                         R1 K8 [{["enabled"], ["changed"] = }]
       22 GETUPVAL                         R3 5
       23 NOT                              R2 R3
       24 JUMPIFNOT                        R2 ; [+4]
       25 GETUPVAL                         R2 6
       26 GETTABLEKS                       R2 R2 K9 ["isEnabled"]
       28 CALL                             R2 0 1
       29 SETTABLEKS                       R2 R1 K5 ["enabled"]
       31 GETUPVAL                         R2 7
       32 JUMPIF                           R2 ; [+1]
       33 RETURN                           R0 0
       34 LOADK                            R5 K10 ["notifications/roblox/captureState"]
       35 NEWCLOSURE                       R4 P0
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R5
       38 CAPTURE                          VAL R1
       39 FASTPCALL                        pcall 1 ; [+2]
       40 GETIMPORT                        R3 K12 [pcall]
       42 CALL                             R3 1 2
       43 JUMPIF                           R3 ; [+21]
       44 LOADK                            R5 K13 ["Failed to send notifications/roblox/captureState: %*"]
       45 FASTCALL1                        TOSTRING R4 ; [+3]
       46 MOVE                             R8 R4
       47 GETIMPORT                        R7 K15 [tostring]
       49 CALL                             R7 1 1
       50 NAMECALL                         R5 R5 K16 ["format"]
       52 CALL                             R5 2 1
       53 GETUPVAL                         R6 8
       54 GETTABLEKS                       R6 R6 K17 ["FFlagDebugAssistantMcpCaptureLogging"]
       56 JUMPIFNOT                        R6 ; [+8]
       57 GETIMPORT                        R6 K19 [warn]
       59 LOADK                            R7 K20 ["[McpCaptureController] %*"]
       60 MOVE                             R9 R5
       61 NAMECALL                         R7 R7 K16 ["format"]
       63 CALL                             R7 2 1
       64 CALL                             R6 1 0
       65 RETURN                           R0 0

PROTO_43:
        0 DUPTABLE                         R0 K3 [{[1], ["changed"] = True}]
        1 GETUPVAL                         R2 0
        2 NOT                              R1 R2
        3 JUMPIFNOT                        R1 ; [+4]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K4 ["isEnabled"]
        7 CALL                             R1 0 1
        8 SETTABLEKS                       R1 R0 K0 ["enabled"]
       10 GETUPVAL                         R1 2
       11 JUMPIF                           R1 ; [+1]
       12 RETURN                           R0 0
       13 LOADK                            R4 K5 ["notifications/roblox/captureState"]
       14 NEWCLOSURE                       R3 P0
       15 CAPTURE                          VAL R1
       16 CAPTURE                          VAL R4
       17 CAPTURE                          VAL R0
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R2 K7 [pcall]
       21 CALL                             R2 1 2
       22 JUMPIF                           R2 ; [+21]
       23 LOADK                            R4 K8 ["Failed to send notifications/roblox/captureState: %*"]
       24 FASTCALL1                        TOSTRING R3 ; [+3]
       25 MOVE                             R7 R3
       26 GETIMPORT                        R6 K10 [tostring]
       28 CALL                             R6 1 1
       29 NAMECALL                         R4 R4 K11 ["format"]
       31 CALL                             R4 2 1
       32 GETUPVAL                         R5 3
       33 GETTABLEKS                       R5 R5 K12 ["FFlagDebugAssistantMcpCaptureLogging"]
       35 JUMPIFNOT                        R5 ; [+8]
       36 GETIMPORT                        R5 K14 [warn]
       38 LOADK                            R6 K15 ["[McpCaptureController] %*"]
       39 MOVE                             R8 R4
       40 NAMECALL                         R6 R6 K11 ["format"]
       42 CALL                             R6 2 1
       43 CALL                             R5 1 0
       44 RETURN                           R0 0

PROTO_44:
        0 GETIMPORT                        R0 K2 [task.spawn]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["serverStateObservable"]
        3 NAMECALL                         R1 R1 K1 ["get"]
        5 CALL                             R1 1 1
        6 JUMPIFEQKS                       R1 K2 ["connected"] ; [+2]
        8 LOADB                            R0 0 +1
        9 LOADB                            R0 1
       10 JUMPIFNOT                        R0 ; [+4]
       11 GETIMPORT                        R0 K5 [task.spawn]
       13 GETUPVAL                         R1 1
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["readSavedAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R1 ; [+17]
        6 JUMPIFNOTEQKNIL                  R0 ; [+16]
        8 GETUPVAL                         R2 2
        9 GETTABLEKS                       R2 R2 K1 ["isServerEnabledAsync"]
       11 JUMPIFNOT                        R2 ; [+11]
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R2 R2 K1 ["isServerEnabledAsync"]
       15 CALL                             R2 0 1
       16 JUMPIFNOT                        R2 ; [+6]
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K2 ["saveDefaultAsync"]
       20 GETUPVAL                         R3 1
       21 LOADB                            R4 0
       22 CALL                             R2 2 0
       23 GETUPVAL                         R2 3
       24 JUMPIFNOT                        R2 ; [+1]
       25 RETURN                           R0 0
       26 GETUPVAL                         R2 0
       27 GETTABLEKS                       R2 R2 K3 ["loadAsync"]
       29 GETUPVAL                         R3 1
       30 CALL                             R2 1 2
       31 GETUPVAL                         R4 3
       32 JUMPIFNOT                        R4 ; [+1]
       33 RETURN                           R0 0
       34 JUMPIFNOT                        R3 ; [+6]
       35 JUMPIF                           R2 ; [+5]
       36 GETUPVAL                         R4 4
       37 GETTABLEKS                       R4 R4 K4 ["cleanUpIfInstalledAsync"]
       39 GETUPVAL                         R5 1
       40 CALL                             R4 1 0
       41 GETUPVAL                         R4 3
       42 JUMPIFNOT                        R4 ; [+1]
       43 RETURN                           R0 0
       44 DUPTABLE                         R4 K8 [{["enabled"], ["changed"] = }]
       45 GETUPVAL                         R6 3
       46 NOT                              R5 R6
       47 JUMPIFNOT                        R5 ; [+4]
       48 GETUPVAL                         R5 0
       49 GETTABLEKS                       R5 R5 K9 ["isEnabled"]
       51 CALL                             R5 0 1
       52 SETTABLEKS                       R5 R4 K5 ["enabled"]
       54 GETUPVAL                         R5 5
       55 JUMPIF                           R5 ; [+1]
       56 JUMP                             ; [+31]
       57 LOADK                            R8 K10 ["notifications/roblox/captureState"]
       58 NEWCLOSURE                       R7 P0
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R8
       61 CAPTURE                          VAL R4
       62 FASTPCALL                        pcall 1 ; [+2]
       63 GETIMPORT                        R6 K12 [pcall]
       65 CALL                             R6 1 2
       66 JUMPIF                           R6 ; [+21]
       67 LOADK                            R8 K13 ["Failed to send notifications/roblox/captureState: %*"]
       68 FASTCALL1                        TOSTRING R7 ; [+3]
       69 MOVE                             R11 R7
       70 GETIMPORT                        R10 K15 [tostring]
       72 CALL                             R10 1 1
       73 NAMECALL                         R8 R8 K16 ["format"]
       75 CALL                             R8 2 1
       76 GETUPVAL                         R9 6
       77 GETTABLEKS                       R9 R9 K17 ["FFlagDebugAssistantMcpCaptureLogging"]
       79 JUMPIFNOT                        R9 ; [+8]
       80 GETIMPORT                        R9 K19 [warn]
       82 LOADK                            R10 K20 ["[McpCaptureController] %*"]
       83 MOVE                             R12 R8
       84 NAMECALL                         R10 R10 K16 ["format"]
       86 CALL                             R10 2 1
       87 CALL                             R9 1 0
       88 GETUPVAL                         R4 7
       89 JUMPIFNOT                        R4 ; [+8]
       90 GETUPVAL                         R4 7
       91 GETTABLEKS                       R4 R4 K21 ["publish"]
       93 GETUPVAL                         R5 0
       94 GETTABLEKS                       R5 R5 K9 ["isEnabled"]
       96 CALL                             R5 0 -1
       97 CALL                             R4 -1 0
       98 GETUPVAL                         R5 8
       99 GETUPVAL                         R6 0
      100 GETTABLEKS                       R6 R6 K22 ["enabledObservable"]
      102 NEWCLOSURE                       R8 P1
      103 CAPTURE                          UPVAL U9
      104 CAPTURE                          UPVAL U10
      105 CAPTURE                          UPVAL U11
      106 CAPTURE                          UPVAL U12
      107 CAPTURE                          UPVAL U7
      108 CAPTURE                          UPVAL U3
      109 CAPTURE                          UPVAL U0
      110 CAPTURE                          UPVAL U5
      111 CAPTURE                          UPVAL U6
      112 NAMECALL                         R6 R6 K23 ["connect"]
      114 CALL                             R6 2 -1
      115 FASTCALL                         TABLE_INSERT ; [+2]
      116 GETIMPORT                        R4 K26 [table.insert]
      118 CALL                             R4 -1 0
      119 GETUPVAL                         R5 8
      120 GETUPVAL                         R6 0
      121 GETTABLEKS                       R6 R6 K27 ["changedHere"]
      123 NEWCLOSURE                       R8 P2
      124 CAPTURE                          UPVAL U3
      125 CAPTURE                          UPVAL U0
      126 CAPTURE                          UPVAL U5
      127 CAPTURE                          UPVAL U6
      128 NAMECALL                         R6 R6 K28 ["Connect"]
      130 CALL                             R6 2 -1
      131 FASTCALL                         TABLE_INSERT ; [+2]
      132 GETIMPORT                        R4 K26 [table.insert]
      134 CALL                             R4 -1 0
      135 GETUPVAL                         R5 8
      136 GETUPVAL                         R6 2
      137 GETTABLEKS                       R6 R6 K29 ["setupInstructionsObservable"]
      139 NEWCLOSURE                       R8 P3
      140 CAPTURE                          UPVAL U9
      141 LOADB                            R9 1
      142 NAMECALL                         R6 R6 K23 ["connect"]
      144 CALL                             R6 3 -1
      145 FASTCALL                         TABLE_INSERT ; [+2]
      146 GETIMPORT                        R4 K26 [table.insert]
      148 CALL                             R4 -1 0
      149 GETUPVAL                         R5 8
      150 GETUPVAL                         R6 2
      151 GETTABLEKS                       R6 R6 K30 ["serverStateObservable"]
      153 NEWCLOSURE                       R8 P4
      154 CAPTURE                          UPVAL U2
      155 CAPTURE                          UPVAL U9
      156 NAMECALL                         R6 R6 K23 ["connect"]
      158 CALL                             R6 2 -1
      159 FASTCALL                         TABLE_INSERT ; [+2]
      160 GETIMPORT                        R4 K26 [table.insert]
      162 CALL                             R4 -1 0
      163 GETUPVAL                         R4 3
      164 JUMPIF                           R4 ; [+34]
      165 GETIMPORT                        R4 K33 [task.wait]
      167 GETUPVAL                         R5 13
      168 CALL                             R4 1 0
      169 GETUPVAL                         R4 3
      170 JUMPIF                           R4 ; [+27]
      171 GETUPVAL                         R5 14
      172 CALL                             R5 0 1
      173 GETUPVAL                         R6 15
      174 SUB                              R4 R5 R6
      175 LOADN                            R5 600
      176 JUMPIFNOTLE                      R5 R4 ; [+7]
      178 GETUPVAL                         R4 14
      179 CALL                             R4 0 1
      180 SETUPVAL                         R4 15
      181 GETUPVAL                         R4 9
      182 LOADB                            R5 1
      183 CALL                             R4 1 0
      184 GETUPVAL                         R4 0
      185 GETTABLEKS                       R4 R4 K9 ["isEnabled"]
      187 CALL                             R4 0 1
      188 JUMPIFNOT                        R4 ; [+5]
      189 GETUPVAL                         R4 12
      190 GETTABLEKS                       R4 R4 K34 ["flushExpired"]
      192 CALL                             R4 0 0
      193 JUMP                             ; [+4]
      194 GETUPVAL                         R4 12
      195 GETTABLEKS                       R4 R4 K35 ["clear"]
      197 CALL                             R4 0 0
      198 JUMPBACK                         ; [-36]
      199 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 GETUPVAL                         R1 3
        7 DUPTABLE                         R2 K5 [{"onExecution", "onRecord", "onRemoteExecution", "onSharingChanged", "onNotifierChanged"}]
        8 GETUPVAL                         R3 4
        9 SETTABLEKS                       R3 R2 K0 ["onExecution"]
       11 GETUPVAL                         R3 5
       12 SETTABLEKS                       R3 R2 K1 ["onRecord"]
       14 GETUPVAL                         R3 6
       15 SETTABLEKS                       R3 R2 K2 ["onRemoteExecution"]
       17 GETUPVAL                         R3 7
       18 SETTABLEKS                       R3 R2 K3 ["onSharingChanged"]
       20 GETUPVAL                         R3 8
       21 SETTABLEKS                       R3 R2 K4 ["onNotifierChanged"]
       23 SETTABLE                         R2 R0 R1
       24 GETIMPORT                        R0 K8 [task.spawn]
       26 NEWCLOSURE                       R1 P0
       27 CAPTURE                          UPVAL U9
       28 CAPTURE                          UPVAL U10
       29 CAPTURE                          UPVAL U11
       30 CAPTURE                          UPVAL U1
       31 CAPTURE                          UPVAL U12
       32 CAPTURE                          UPVAL U13
       33 CAPTURE                          UPVAL U14
       34 CAPTURE                          UPVAL U15
       35 CAPTURE                          UPVAL U16
       36 CAPTURE                          UPVAL U17
       37 CAPTURE                          UPVAL U18
       38 CAPTURE                          UPVAL U19
       39 CAPTURE                          UPVAL U20
       40 CAPTURE                          UPVAL U21
       41 CAPTURE                          UPVAL U22
       42 CAPTURE                          UPVAL U23
       43 CALL                             R0 1 1
       44 SETUPVAL                         R0 0
       45 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+46]
        2 LOADB                            R0 1
        3 SETUPVAL                         R0 0
        4 DUPTABLE                         R0 K3 [{[1], ["changed"] = }]
        5 GETUPVAL                         R2 0
        6 NOT                              R1 R2
        7 JUMPIFNOT                        R1 ; [+4]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K4 ["isEnabled"]
       11 CALL                             R1 0 1
       12 SETTABLEKS                       R1 R0 K0 ["enabled"]
       14 GETUPVAL                         R1 2
       15 JUMPIF                           R1 ; [+1]
       16 JUMP                             ; [+31]
       17 LOADK                            R4 K5 ["notifications/roblox/captureState"]
       18 NEWCLOSURE                       R3 P0
       19 CAPTURE                          VAL R1
       20 CAPTURE                          VAL R4
       21 CAPTURE                          VAL R0
       22 FASTPCALL                        pcall 1 ; [+2]
       23 GETIMPORT                        R2 K7 [pcall]
       25 CALL                             R2 1 2
       26 JUMPIF                           R2 ; [+21]
       27 LOADK                            R4 K8 ["Failed to send notifications/roblox/captureState: %*"]
       28 FASTCALL1                        TOSTRING R3 ; [+3]
       29 MOVE                             R7 R3
       30 GETIMPORT                        R6 K10 [tostring]
       32 CALL                             R6 1 1
       33 NAMECALL                         R4 R4 K11 ["format"]
       35 CALL                             R4 2 1
       36 GETUPVAL                         R5 3
       37 GETTABLEKS                       R5 R5 K12 ["FFlagDebugAssistantMcpCaptureLogging"]
       39 JUMPIFNOT                        R5 ; [+8]
       40 GETIMPORT                        R5 K14 [warn]
       42 LOADK                            R6 K15 ["[McpCaptureController] %*"]
       43 MOVE                             R8 R4
       44 NAMECALL                         R6 R6 K11 ["format"]
       46 CALL                             R6 2 1
       47 CALL                             R5 1 0
       48 GETUPVAL                         R0 4
       49 JUMPIFNOT                        R0 ; [+4]
       50 GETUPVAL                         R0 4
       51 GETTABLEKS                       R0 R0 K16 ["destroy"]
       53 CALL                             R0 0 0
       54 GETUPVAL                         R0 5
       55 GETUPVAL                         R1 6
       56 LOADNIL                          R2
       57 SETTABLE                         R2 R0 R1
       58 GETUPVAL                         R0 7
       59 LOADNIL                          R1
       60 LOADNIL                          R2
       61 FORGPREP                         R0
       62 NAMECALL                         R5 R4 K17 ["Disconnect"]
       64 CALL                             R5 1 0
       65 FORGLOOP                         R0 2 ; [-4]
       67 GETIMPORT                        R0 K20 [table.clear]
       69 GETUPVAL                         R1 7
       70 CALL                             R0 1 0
       71 GETUPVAL                         R0 8
       72 JUMPIFNOT                        R0 ; [+13]
       73 GETIMPORT                        R0 K23 [coroutine.running]
       75 CALL                             R0 0 1
       76 GETUPVAL                         R1 8
       77 JUMPIFEQ                         R0 R1 ; [+8]
       79 GETIMPORT                        R1 K26 [task.cancel]
       81 GETUPVAL                         R2 8
       82 FASTPCALL                        pcall 2 ; [+2]
       83 GETIMPORT                        R0 K7 [pcall]
       85 CALL                             R0 2 0
       86 LOADNIL                          R0
       87 SETUPVAL                         R0 8
       88 RETURN                           R0 0

PROTO_49:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 JUMPIF                           R1 ; [+4]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["get"]
        6 CALL                             R1 0 1
        7 GETTABLEKS                       R2 R0 K2 ["store"]
        9 JUMPIF                           R2 ; [+4]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K3 ["getDefault"]
       13 CALL                             R2 0 1
       14 GETTABLEKS                       R3 R0 K4 ["intervalSeconds"]
       16 JUMPIF                           R3 ; [+3]
       17 GETUPVAL                         R3 2
       18 GETTABLEKS                       R3 R3 K5 ["FIntAssistantMcpCaptureIntervalSeconds"]
       20 GETTABLEKS                       R4 R0 K6 ["now"]
       22 JUMPIF                           R4 ; [+2]
       23 GETIMPORT                        R4 K9 [os.clock]
       25 GETTABLEKS                       R5 R0 K10 ["getPlace"]
       27 JUMPIF                           R5 ; [+3]
       28 NEWCLOSURE                       R5 P0
       29 CAPTURE                          UPVAL U3
       30 CAPTURE                          VAL R0
       31 MOVE                             R6 R4
       32 CALL                             R6 0 1
       33 NEWTABLE                         R7 0 0
       35 LOADNIL                          R8
       36 LOADB                            R9 0
       37 LOADB                            R10 0
       38 LOADNIL                          R11
       39 LOADNIL                          R12
       40 NEWTABLE                         R13 0 0
       42 LOADNIL                          R14
       43 GETUPVAL                         R15 2
       44 GETTABLEKS                       R15 R15 K11 ["FFlagAssistantMcpEnabledSetting"]
       46 JUMPIFNOT                        R15 ; [+21]
       47 GETUPVAL                         R15 2
       48 GETTABLEKS                       R15 R15 K12 ["FFlagAssistantMcpCapturePerTurn"]
       50 JUMPIFNOT                        R15 ; [+17]
       51 GETTABLEKS                       R15 R0 K13 ["plugin"]
       53 JUMPIFNOT                        R15 ; [+14]
       54 GETUPVAL                         R15 4
       55 GETTABLEKS                       R15 R15 K14 ["newDataAccess"]
       57 GETTABLEKS                       R16 R0 K13 ["plugin"]
       59 GETUPVAL                         R17 5
       60 NEWCLOSURE                       R18 P1
       61 CAPTURE                          UPVAL U6
       62 CAPTURE                          VAL R1
       63 CAPTURE                          REF R14
       64 CAPTURE                          UPVAL U7
       65 CAPTURE                          UPVAL U2
       66 CALL                             R15 3 1
       67 MOVE                             R14 R15
       68 NEWCLOSURE                       R15 P2
       69 CAPTURE                          VAL R0
       70 NEWCLOSURE                       R16 P3
       71 CAPTURE                          VAL R0
       72 NEWCLOSURE                       R17 P4
       73 CAPTURE                          UPVAL U7
       74 CAPTURE                          VAL R1
       75 NEWCLOSURE                       R18 P5
       76 CAPTURE                          UPVAL U7
       77 CAPTURE                          VAL R1
       78 CAPTURE                          UPVAL U8
       79 CAPTURE                          REF R12
       80 NEWCLOSURE                       R19 P6
       81 CAPTURE                          REF R9
       82 CAPTURE                          REF R10
       83 CAPTURE                          UPVAL U6
       84 CAPTURE                          VAL R0
       85 CAPTURE                          UPVAL U7
       86 CAPTURE                          REF R11
       87 CAPTURE                          VAL R1
       88 CAPTURE                          UPVAL U8
       89 CAPTURE                          REF R12
       90 CAPTURE                          UPVAL U2
       91 NEWCLOSURE                       R20 P7
       92 CAPTURE                          REF R9
       93 CAPTURE                          UPVAL U6
       94 CAPTURE                          UPVAL U9
       95 CAPTURE                          UPVAL U2
       96 NEWCLOSURE                       R21 P8
       97 CAPTURE                          REF R9
       98 CAPTURE                          UPVAL U6
       99 CAPTURE                          UPVAL U9
      100 CAPTURE                          UPVAL U2
      101 CAPTURE                          VAL R1
      102 NEWCLOSURE                       R22 P9
      103 CAPTURE                          UPVAL U6
      104 CAPTURE                          VAL R1
      105 NEWCLOSURE                       R23 P10
      106 CAPTURE                          UPVAL U6
      107 CAPTURE                          VAL R5
      108 CAPTURE                          UPVAL U10
      109 CAPTURE                          UPVAL U9
      110 CAPTURE                          UPVAL U2
      111 NEWCLOSURE                       R24 P11
      112 CAPTURE                          UPVAL U6
      113 CAPTURE                          UPVAL U11
      114 CAPTURE                          VAL R2
      115 NEWCLOSURE                       R25 P12
      116 CAPTURE                          UPVAL U6
      117 CAPTURE                          VAL R2
      118 CAPTURE                          UPVAL U2
      119 CAPTURE                          REF R12
      120 NEWCLOSURE                       R26 P13
      121 CAPTURE                          VAL R4
      122 CAPTURE                          REF R6
      123 CAPTURE                          VAL R19
      124 CAPTURE                          UPVAL U6
      125 CAPTURE                          VAL R2
      126 NEWCLOSURE                       R27 P14
      127 CAPTURE                          REF R8
      128 CAPTURE                          REF R9
      129 CAPTURE                          UPVAL U12
      130 CAPTURE                          VAL R13
      131 CAPTURE                          VAL R23
      132 CAPTURE                          VAL R25
      133 CAPTURE                          VAL R24
      134 CAPTURE                          VAL R22
      135 CAPTURE                          VAL R21
      136 CAPTURE                          UPVAL U6
      137 CAPTURE                          VAL R1
      138 CAPTURE                          VAL R0
      139 CAPTURE                          UPVAL U7
      140 CAPTURE                          UPVAL U9
      141 CAPTURE                          UPVAL U2
      142 CAPTURE                          REF R14
      143 CAPTURE                          VAL R7
      144 CAPTURE                          VAL R19
      145 CAPTURE                          REF R11
      146 CAPTURE                          REF R12
      147 CAPTURE                          VAL R2
      148 CAPTURE                          VAL R3
      149 CAPTURE                          VAL R4
      150 CAPTURE                          REF R6
      151 NEWCLOSURE                       R28 P15
      152 CAPTURE                          REF R9
      153 CAPTURE                          UPVAL U6
      154 CAPTURE                          UPVAL U9
      155 CAPTURE                          UPVAL U2
      156 CAPTURE                          REF R14
      157 CAPTURE                          UPVAL U12
      158 CAPTURE                          VAL R13
      159 CAPTURE                          VAL R7
      160 CAPTURE                          REF R8
      161 DUPTABLE                         R29 K23 [{"init", "destroy", "pollAsync", "recordStudioToolExecutionAsync", "receiveRecord", "receiveExecution", "receiveSharingChange", "sendState"}]
      162 SETTABLEKS                       R27 R29 K15 ["init"]
      164 SETTABLEKS                       R28 R29 K16 ["destroy"]
      166 SETTABLEKS                       R26 R29 K17 ["pollAsync"]
      168 SETTABLEKS                       R23 R29 K18 ["recordStudioToolExecutionAsync"]
      170 SETTABLEKS                       R25 R29 K19 ["receiveRecord"]
      172 SETTABLEKS                       R24 R29 K20 ["receiveExecution"]
      174 SETTABLEKS                       R22 R29 K21 ["receiveSharingChange"]
      176 SETTABLEKS                       R20 R29 K22 ["sendState"]
      178 CLOSEUPVALS                      R6
      179 RETURN                           R29 1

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
       22 GETTABLEKS                       R4 R0 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["ModelContextProtocol"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["Signal"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R0 K14 ["Src"]
       38 GETTABLEKS                       R6 R6 K15 ["Flags"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R0 K14 ["Src"]
       45 GETTABLEKS                       R7 R7 K16 ["Resources"]
       47 GETTABLEKS                       R7 R7 K17 ["Localization"]
       49 GETTABLEKS                       R7 R7 K17 ["Localization"]
       51 CALL                             R6 1 1
       52 GETIMPORT                        R7 K9 [require]
       54 GETIMPORT                        R8 K1 [script]
       56 GETTABLEKS                       R8 R8 K18 ["Parent"]
       58 GETTABLEKS                       R8 R8 K19 ["McpCaptureRedactor"]
       60 CALL                             R7 1 1
       61 GETIMPORT                        R8 K9 [require]
       63 GETIMPORT                        R9 K1 [script]
       65 GETTABLEKS                       R9 R9 K18 ["Parent"]
       67 GETTABLEKS                       R9 R9 K20 ["McpCaptureStore"]
       69 CALL                             R8 1 1
       70 GETIMPORT                        R9 K9 [require]
       72 GETTABLEKS                       R10 R0 K14 ["Src"]
       74 GETTABLEKS                       R10 R10 K21 ["Host"]
       76 GETTABLEKS                       R10 R10 K22 ["McpEnabledSetting"]
       78 CALL                             R9 1 1
       79 GETTABLEKS                       R10 R2 K23 ["Guest"]
       81 GETTABLEKS                       R10 R10 K24 ["Environment"]
       83 GETTABLEKS                       R11 R2 K25 ["IntegrationManagement"]
       85 GETTABLEKS                       R11 R11 K26 ["McpCaptureConsent"]
       87 GETTABLEKS                       R12 R2 K25 ["IntegrationManagement"]
       89 GETTABLEKS                       R12 R12 K27 ["McpCaptureHooks"]
       91 GETTABLEKS                       R13 R2 K28 ["Tools"]
       93 GETTABLEKS                       R13 R13 K29 ["ToolTypes"]
       95 GETTABLEKS                       R13 R13 K30 ["ToolNames"]
       97 GETTABLEKS                       R14 R2 K31 ["Utils"]
       99 GETTABLEKS                       R14 R14 K32 ["truncateUtf8Safe"]
      101 NEWTABLE                         R15 0 0
      103 LOADNIL                          R16
      104 NEWTABLE                         R17 0 0
      106 LOADB                            R18 0
      107 DUPCLOSURE                       R19 K33 [PROTO_0]
      108 CAPTURE                          VAL R5
      109 DUPCLOSURE                       R20 K34 [PROTO_2]
      110 CAPTURE                          VAL R15
      111 CAPTURE                          VAL R5
      112 NEWCLOSURE                       R21 P2
      113 CAPTURE                          REF R16
      114 CAPTURE                          VAL R5
      115 NEWCLOSURE                       R22 P3
      116 CAPTURE                          REF R16
      117 CAPTURE                          VAL R20
      118 NEWCLOSURE                       R23 P4
      119 CAPTURE                          REF R16
      120 CAPTURE                          VAL R20
      121 NEWCLOSURE                       R24 P5
      122 CAPTURE                          VAL R17
      123 CAPTURE                          VAL R20
      124 CAPTURE                          REF R18
      125 NEWCLOSURE                       R25 P6
      126 CAPTURE                          VAL R17
      127 CAPTURE                          REF R18
      128 CAPTURE                          VAL R24
      129 DUPCLOSURE                       R26 K35 [PROTO_12]
      130 CAPTURE                          VAL R20
      131 DUPCLOSURE                       R27 K36 [PROTO_14]
      132 CAPTURE                          VAL R20
      133 DUPCLOSURE                       R28 K37 [PROTO_16]
      134 CAPTURE                          VAL R20
      135 DUPCLOSURE                       R29 K38 [PROTO_17]
      136 CAPTURE                          VAL R1
      137 DUPCLOSURE                       R30 K39 [PROTO_18]
      138 CAPTURE                          VAL R14
      139 DUPCLOSURE                       R31 K40 [PROTO_19]
      140 CAPTURE                          VAL R7
      141 CAPTURE                          VAL R1
      142 DUPCLOSURE                       R32 K41 [PROTO_20]
      143 DUPCLOSURE                       R33 K42 [PROTO_22]
      144 DUPCLOSURE                       R34 K43 [PROTO_23]
      145 CAPTURE                          VAL R5
      146 CAPTURE                          VAL R13
      147 CAPTURE                          VAL R31
      148 CAPTURE                          VAL R14
      149 CAPTURE                          VAL R7
      150 CAPTURE                          VAL R32
      151 DUPCLOSURE                       R35 K44 [PROTO_24]
      152 DUPCLOSURE                       R36 K45 [PROTO_25]
      153 NEWCLOSURE                       R37 P18
      154 CAPTURE                          VAL R10
      155 CAPTURE                          VAL R8
      156 CAPTURE                          VAL R5
      157 CAPTURE                          VAL R33
      158 CAPTURE                          VAL R9
      159 CAPTURE                          VAL R6
      160 CAPTURE                          VAL R11
      161 CAPTURE                          VAL R12
      162 CAPTURE                          VAL R36
      163 CAPTURE                          REF R16
      164 CAPTURE                          VAL R34
      165 CAPTURE                          VAL R35
      166 CAPTURE                          VAL R15
      167 DUPTABLE                         R38 K62 [{["new"], ["buildExecution"], ["setNotifier"], ["clearNotifier"], ["recordStudioToolExecution"], ["receiveRecord"], ["receiveExecution"], ["receiveSharingChange"], ["CAPTURE_RECORD_METHOD"] = "notifications/roblox/captureRecord", ["CAPTURE_EXECUTION_METHOD"] = "notifications/roblox/captureExecution", ["CAPTURE_STATE_METHOD"] = "notifications/roblox/captureState", ["CAPTURE_SHARING_METHOD"] = "notifications/roblox/captureSharingChanged"}]
      168 SETTABLEKS                       R37 R38 K46 ["new"]
      170 SETTABLEKS                       R34 R38 K47 ["buildExecution"]
      172 SETTABLEKS                       R22 R38 K48 ["setNotifier"]
      174 SETTABLEKS                       R23 R38 K49 ["clearNotifier"]
      176 SETTABLEKS                       R25 R38 K50 ["recordStudioToolExecution"]
      178 SETTABLEKS                       R26 R38 K51 ["receiveRecord"]
      180 SETTABLEKS                       R27 R38 K52 ["receiveExecution"]
      182 SETTABLEKS                       R28 R38 K53 ["receiveSharingChange"]
      184 CLOSEUPVALS                      R16
      185 RETURN                           R38 1
