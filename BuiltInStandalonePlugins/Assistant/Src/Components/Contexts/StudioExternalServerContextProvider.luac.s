PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["get"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 LOADB                            R3 1
        4 NAMECALL                         R0 R0 K0 ["connect"]
        6 CALL                             R0 3 1
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CALL                             R1 1 2
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["useEffect"]
        9 NEWCLOSURE                       R4 P1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R2
       12 NEWTABLE                         R5 0 1
       14 MOVE                             R6 R0
       15 SETLIST                          R5 R6 1 [1]
       17 CALL                             R3 2 0
       18 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ensureSetupInstructionsLoaded"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_6:
        0 DUPTABLE                         R0 K8 [{"state", "isBusy", "start", "stop", "setupInstructions", "connectionCountObservable", "activeConnectionsObservable", "authRejectedObservable"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["state"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["isBusy"]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K2 ["start"]
       10 SETTABLEKS                       R1 R0 K2 ["start"]
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K3 ["stop"]
       15 SETTABLEKS                       R1 R0 K3 ["stop"]
       17 GETUPVAL                         R1 3
       18 SETTABLEKS                       R1 R0 K4 ["setupInstructions"]
       20 GETUPVAL                         R1 2
       21 GETTABLEKS                       R1 R1 K5 ["connectionCountObservable"]
       23 SETTABLEKS                       R1 R0 K5 ["connectionCountObservable"]
       25 GETUPVAL                         R1 2
       26 GETTABLEKS                       R1 R1 K6 ["activeConnectionsObservable"]
       28 SETTABLEKS                       R1 R0 K6 ["activeConnectionsObservable"]
       30 GETUPVAL                         R2 4
       31 GETTABLEKS                       R2 R2 K9 ["FFlagAssistantMCPProxyAuthRejectedWarn"]
       33 JUMPIFNOT                        R2 ; [+4]
       34 GETUPVAL                         R1 2
       35 GETTABLEKS                       R1 R1 K7 ["authRejectedObservable"]
       37 JUMP                             ; [+1]
       38 LOADNIL                          R1
       39 SETTABLEKS                       R1 R0 K7 ["authRejectedObservable"]
       41 RETURN                           R0 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["controller"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R3 R1 K1 ["stateObservable"]
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R4 R1 K2 ["isBusyObservable"]
        9 CALL                             R3 1 1
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R5 R1 K3 ["setupInstructionsObservable"]
       13 CALL                             R4 1 1
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K4 ["useEffect"]
       17 NEWCLOSURE                       R6 P0
       18 CAPTURE                          VAL R1
       19 NEWTABLE                         R7 0 1
       21 MOVE                             R8 R1
       22 SETLIST                          R7 R8 1 [1]
       24 CALL                             R5 2 0
       25 GETUPVAL                         R5 1
       26 GETTABLEKS                       R5 R5 K5 ["useMemo"]
       28 NEWCLOSURE                       R6 P1
       29 CAPTURE                          VAL R2
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R4
       33 CAPTURE                          UPVAL U2
       34 NEWTABLE                         R7 0 4
       36 MOVE                             R8 R1
       37 MOVE                             R9 R2
       38 MOVE                             R10 R3
       39 MOVE                             R11 R4
       40 SETLIST                          R7 R8 4 [1]
       42 CALL                             R5 2 1
       43 GETUPVAL                         R6 3
       44 GETUPVAL                         R7 4
       45 GETTABLEKS                       R7 R7 K6 ["Context"]
       47 GETTABLEKS                       R7 R7 K7 ["Provider"]
       49 DUPTABLE                         R8 K9 [{"value"}]
       50 SETTABLEKS                       R5 R8 K8 ["value"]
       52 GETTABLEKS                       R9 R0 K10 ["children"]
       54 CALL                             R6 3 -1
       55 RETURN                           R6 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 JUMPIF                           R2 ; [+2]
        3 LOADK                            R1 K0 ["off"]
        4 JUMP                             ; [+22]
        5 GETUPVAL                         R2 2
        6 JUMPIF                           R2 ; [+2]
        7 LOADK                            R1 K1 ["indeterminate"]
        8 JUMP                             ; [+18]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K2 ["isActive"]
       12 NAMECALL                         R2 R2 K3 ["get"]
       14 CALL                             R2 1 1
       15 JUMPIFNOT                        R2 ; [+10]
       16 GETUPVAL                         R3 2
       17 NAMECALL                         R3 R3 K3 ["get"]
       19 CALL                             R3 1 1
       20 LENGTH                           R2 R3
       21 LOADN                            R3 0
       22 JUMPIFNOTLT                      R3 R2 ; [+3]
       24 LOADK                            R1 K4 ["connected"]
       25 JUMP                             ; [+1]
       26 LOADK                            R1 K5 ["ready"]
       27 GETUPVAL                         R3 2
       28 JUMPIFNOT                        R3 ; [+6]
       29 GETUPVAL                         R3 2
       30 NAMECALL                         R3 R3 K3 ["get"]
       32 CALL                             R3 1 1
       33 LENGTH                           R2 R3
       34 JUMP                             ; [+1]
       35 LOADN                            R2 0
       36 CALL                             R0 2 0
       37 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 1
        7 JUMPIFNOT                        R0 ; [+4]
        8 GETUPVAL                         R0 1
        9 NAMECALL                         R0 R0 K0 ["Disconnect"]
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_11:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 MOVE                             R1 R0
        5 CALL                             R1 0 0
        6 GETUPVAL                         R2 1
        7 JUMPIFNOT                        R2 ; [+8]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K0 ["isActive"]
       11 MOVE                             R3 R0
       12 NAMECALL                         R1 R1 K1 ["connect"]
       14 CALL                             R1 2 1
       15 JUMP                             ; [+1]
       16 LOADNIL                          R1
       17 GETUPVAL                         R3 2
       18 JUMPIFNOT                        R3 ; [+6]
       19 GETUPVAL                         R2 2
       20 MOVE                             R4 R0
       21 NAMECALL                         R2 R2 K1 ["connect"]
       23 CALL                             R2 2 1
       24 JUMP                             ; [+1]
       25 LOADNIL                          R2
       26 NEWCLOSURE                       R3 P1
       27 CAPTURE                          VAL R1
       28 CAPTURE                          VAL R2
       29 RETURN                           R3 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["off"]
        2 LOADN                            R2 0
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_13:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clearCache"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 DUPCLOSURE                       R0 K1 [PROTO_14]
        5 CAPTURE                          UPVAL U2
        6 RETURN                           R0 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 LOADB                            R1 0
        4 JUMPIFEQKNIL                     R0 ; [+12]
        6 LOADB                            R1 0
        7 GETIMPORT                        R2 K4 [Enum.StudioDataModelType.Edit]
        9 JUMPIFEQ                         R0 R2 ; [+7]
       11 GETIMPORT                        R2 K6 [Enum.StudioDataModelType.None]
       13 JUMPIFNOTEQ                      R0 R2 ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 RETURN                           R1 1

PROTO_17:
        0 JUMPIF                           R0 ; [+2]
        1 LOADB                            R1 0
        2 RETURN                           R1 1
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K0 ["current"]
        6 JUMPIF                           R1 ; [+2]
        7 LOADB                            R2 0
        8 RETURN                           R2 1
        9 GETTABLEKS                       R2 R1 K1 ["isActive"]
       11 NAMECALL                         R2 R2 K2 ["get"]
       13 CALL                             R2 1 -1
       14 RETURN                           R2 -1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
        3 RETURN                           R0 1

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["getMCPProxyTokenAsync"]
        6 CALL                             R0 0 -1
        7 RETURN                           R0 -1

PROTO_20:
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

PROTO_21:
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
       15 DUPCLOSURE                       R1 K3 [PROTO_19]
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
       47 GETTABLEKS                       R5 R5 K15 ["current"]
       49 JUMPIFEQ                         R5 R2 ; [+12]
       51 GETUPVAL                         R5 3
       52 SETTABLEKS                       R2 R5 K15 ["current"]
       54 NEWCLOSURE                       R6 P1
       55 CAPTURE                          UPVAL U2
       56 CAPTURE                          REF R2
       57 CAPTURE                          REF R3
       58 FASTPCALL                        pcall 1 ; [+2]
       59 GETIMPORT                        R5 K5 [pcall]
       61 CALL                             R5 1 0
       62 JUMPIFNOT                        R4 ; [+9]
       63 DUPTABLE                         R5 K17 [{"authorization"}]
       64 LOADK                            R6 K18 ["Bearer %*"]
       65 MOVE                             R8 R4
       66 NAMECALL                         R6 R6 K19 ["format"]
       68 CALL                             R6 2 1
       69 SETTABLEKS                       R6 R5 K16 ["authorization"]
       71 JUMP                             ; [+1]
       72 LOADNIL                          R5
       73 CLOSEUPVALS                      R2
       74 RETURN                           R5 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 LOADNIL                          R0
        5 SETUPVAL                         R0 0
        6 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["startExternalServer"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_24:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 LOADNIL                          R0
        5 SETUPVAL                         R0 0
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K0 ["destructor"]
        9 CALL                             R0 0 0
       10 GETUPVAL                         R0 2
       11 NAMECALL                         R0 R0 K1 ["close"]
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 3
       15 GETTABLEKS                       R0 R0 K2 ["current"]
       17 LOADNIL                          R2
       18 NAMECALL                         R0 R0 K3 ["set"]
       20 CALL                             R0 2 0
       21 GETUPVAL                         R0 4
       22 LOADNIL                          R1
       23 SETTABLEKS                       R1 R0 K2 ["current"]
       25 GETUPVAL                         R0 5
       26 GETTABLEKS                       R0 R0 K4 ["FFlagMCPClientCountAsASetting"]
       28 JUMPIFNOT                        R0 ; [+15]
       29 GETUPVAL                         R1 6
       30 JUMPIFNOT                        R1 ; [+1]
       31 GETUPVAL                         R1 7
       32 FASTCALL2K                       ASSERT R1 K5 ; [+4]
       34 LOADK                            R2 K5 ["MCP status setters are not initialized"]
       35 GETIMPORT                        R0 K7 [assert]
       37 CALL                             R0 2 0
       38 GETUPVAL                         R0 6
       39 LOADNIL                          R1
       40 CALL                             R0 1 0
       41 GETUPVAL                         R0 7
       42 LOADNIL                          R1
       43 CALL                             R0 1 0
       44 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 DUPTABLE                         R1 K4 [{["url"] = "ws://localhost:13469/studio", ["getHeadersAsync"]}]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K5 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
        7 JUMPIFNOT                        R3 ; [+2]
        8 GETUPVAL                         R2 2
        9 JUMP                             ; [+1]
       10 LOADNIL                          R2
       11 SETTABLEKS                       R2 R1 K3 ["getHeadersAsync"]
       13 CALL                             R0 1 1
       14 GETUPVAL                         R1 3
       15 SETTABLEKS                       R0 R1 K6 ["current"]
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K5 ["EngineFeatureAssistantMCPProxyTokenEnabled"]
       20 JUMPIFNOT                        R2 ; [+10]
       21 GETUPVAL                         R2 1
       22 GETTABLEKS                       R2 R2 K7 ["EngineFeatureAssistantMCPProxyTokenSharedReadEnabled"]
       24 JUMPIFNOT                        R2 ; [+6]
       25 GETUPVAL                         R1 4
       26 GETTABLEKS                       R1 R1 K8 ["watchTransport"]
       28 MOVE                             R2 R0
       29 CALL                             R1 1 1
       30 JUMP                             ; [+1]
       31 LOADNIL                          R1
       32 NEWCLOSURE                       R2 P0
       33 CAPTURE                          REF R1
       34 GETUPVAL                         R3 1
       35 GETTABLEKS                       R3 R3 K9 ["FFlagMCPClientCountAsASetting"]
       37 JUMPIFNOT                        R3 ; [+10]
       38 GETUPVAL                         R4 5
       39 FASTCALL2K                       ASSERT R4 K10 ; [+4]
       41 LOADK                            R5 K10 ["MCP status transport setter is not initialized"]
       42 GETIMPORT                        R3 K12 [assert]
       44 CALL                             R3 2 0
       45 GETUPVAL                         R3 5
       46 MOVE                             R4 R0
       47 CALL                             R3 1 0
       48 LOADNIL                          R3
       49 GETUPVAL                         R4 1
       50 GETTABLEKS                       R4 R4 K9 ["FFlagMCPClientCountAsASetting"]
       52 JUMPIFNOT                        R4 ; [+41]
       53 NEWCLOSURE                       R5 P1
       54 CAPTURE                          UPVAL U6
       55 CAPTURE                          VAL R0
       56 CAPTURE                          UPVAL U7
       57 FASTPCALL                        pcall 1 ; [+2]
       58 GETIMPORT                        R4 K14 [pcall]
       60 CALL                             R4 1 2
       61 JUMPIF                           R4 ; [+30]
       62 JUMPIFNOT                        R1 ; [+3]
       63 MOVE                             R6 R1
       64 CALL                             R6 0 0
       65 LOADNIL                          R1
       66 NAMECALL                         R6 R0 K15 ["close"]
       68 CALL                             R6 1 0
       69 GETUPVAL                         R6 3
       70 LOADNIL                          R7
       71 SETTABLEKS                       R7 R6 K6 ["current"]
       73 GETUPVAL                         R7 5
       74 JUMPIFNOT                        R7 ; [+1]
       75 GETUPVAL                         R7 8
       76 FASTCALL2K                       ASSERT R7 K16 ; [+4]
       78 LOADK                            R8 K16 ["MCP status setters are not initialized"]
       79 GETIMPORT                        R6 K12 [assert]
       81 CALL                             R6 2 0
       82 GETUPVAL                         R6 5
       83 LOADNIL                          R7
       84 CALL                             R6 1 0
       85 GETUPVAL                         R6 8
       86 LOADNIL                          R7
       87 CALL                             R6 1 0
       88 GETIMPORT                        R6 K18 [error]
       90 MOVE                             R7 R5
       91 CALL                             R6 1 0
       92 MOVE                             R3 R5
       93 JUMP                             ; [+7]
       94 GETUPVAL                         R4 6
       95 GETTABLEKS                       R4 R4 K19 ["startExternalServer"]
       97 MOVE                             R5 R0
       98 GETUPVAL                         R6 7
       99 CALL                             R4 2 1
      100 MOVE                             R3 R4
      101 GETTABLEKS                       R4 R3 K20 ["promise"]
      103 NAMECALL                         R4 R4 K21 ["await"]
      105 CALL                             R4 1 2
      106 NEWCLOSURE                       R6 P2
      107 CAPTURE                          REF R1
      108 CAPTURE                          REF R3
      109 CAPTURE                          VAL R0
      110 CAPTURE                          UPVAL U9
      111 CAPTURE                          UPVAL U3
      112 CAPTURE                          UPVAL U1
      113 CAPTURE                          UPVAL U5
      114 CAPTURE                          UPVAL U8
      115 JUMPIF                           R4 ; [+13]
      116 GETIMPORT                        R7 K23 [warn]
      118 LOADK                            R8 K24 ["Failed to start external server: %*"]
      119 MOVE                             R10 R5
      120 NAMECALL                         R8 R8 K25 ["format"]
      122 CALL                             R8 2 1
      123 CALL                             R7 1 0
      124 MOVE                             R7 R6
      125 CALL                             R7 0 0
      126 LOADNIL                          R7
      127 CLOSEUPVALS                      R1
      128 RETURN                           R7 1
      129 GETUPVAL                         R7 9
      130 GETTABLEKS                       R7 R7 K6 ["current"]
      132 GETTABLEKS                       R9 R3 K26 ["server"]
      134 NAMECALL                         R7 R7 K27 ["set"]
      136 CALL                             R7 2 0
      137 GETUPVAL                         R7 1
      138 GETTABLEKS                       R7 R7 K9 ["FFlagMCPClientCountAsASetting"]
      140 JUMPIFNOT                        R7 ; [+11]
      141 GETUPVAL                         R8 8
      142 FASTCALL2K                       ASSERT R8 K28 ; [+4]
      144 LOADK                            R9 K28 ["MCP status clients setter is not initialized"]
      145 GETIMPORT                        R7 K12 [assert]
      147 CALL                             R7 2 0
      148 GETUPVAL                         R7 8
      149 GETTABLEKS                       R8 R3 K29 ["activeConnectionsObservable"]
      151 CALL                             R7 1 0
      152 DUPTABLE                         R7 K32 [{"disconnect", "connectionCountObservable", "activeConnectionsObservable"}]
      153 SETTABLEKS                       R6 R7 K30 ["disconnect"]
      155 GETTABLEKS                       R8 R3 K31 ["connectionCountObservable"]
      157 SETTABLEKS                       R8 R7 K31 ["connectionCountObservable"]
      159 GETTABLEKS                       R8 R3 K29 ["activeConnectionsObservable"]
      161 SETTABLEKS                       R8 R7 K29 ["activeConnectionsObservable"]
      163 CLOSEUPVALS                      R1
      164 RETURN                           R7 1

PROTO_26:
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

PROTO_27:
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

PROTO_28:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U2
        6 CALL                             R1 1 1
        7 SETUPVAL                         R1 0
        8 RETURN                           R0 0

PROTO_29:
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

PROTO_30:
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

PROTO_31:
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
       21 GETUPVAL                         R1 2
       22 GETTABLEKS                       R1 R1 K6 ["current"]
       24 FASTCALL2K                       ASSERT R1 K7 ; [+5]
       26 MOVE                             R3 R1
       27 LOADK                            R4 K7 ["WebSocket transport is not set"]
       28 GETIMPORT                        R2 K9 [assert]
       30 CALL                             R2 2 0
       31 GETTABLEKS                       R2 R1 K10 ["isActive"]
       33 NEWCLOSURE                       R4 P0
       34 CAPTURE                          VAL R0
       35 CAPTURE                          UPVAL U0
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          UPVAL U4
       38 LOADB                            R5 1
       39 NAMECALL                         R2 R2 K11 ["connect"]
       41 CALL                             R2 3 1
       42 SETUPVAL                         R2 1
       43 RETURN                           R0 0

PROTO_32:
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
       20 NAMECALL                         R0 R0 K5 ["Disconnect"]
       22 CALL                             R0 1 0
       23 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+25]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["current"]
        5 NAMECALL                         R0 R0 K1 ["get"]
        7 CALL                             R0 1 1
        8 GETUPVAL                         R1 2
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 JUMPIFNOT                        R1 ; [+14]
       12 FASTCALL2K                       ASSERT R0 K2 ; [+5]
       14 MOVE                             R2 R0
       15 LOADK                            R3 K2 ["Server is nil"]
       16 GETIMPORT                        R1 K4 [assert]
       18 CALL                             R1 2 0
       19 DUPTABLE                         R3 K10 [{["_meta"], ["data"] = "Studio is not inside a place", ["level"] = "info"}]
       20 DUPTABLE                         R4 K13 [{["studio_name"] = ""}]
       21 SETTABLEKS                       R4 R3 K5 ["_meta"]
       23 NAMECALL                         R1 R0 K14 ["sendLoggingMessage"]
       25 CALL                             R1 2 0
       26 RETURN                           R0 0
       27 LOADNIL                          R0
       28 LOADNIL                          R1
       29 NEWCLOSURE                       R2 P0
       30 CAPTURE                          REF R0
       31 NEWCLOSURE                       R3 P1
       32 CAPTURE                          REF R0
       33 CAPTURE                          UPVAL U3
       34 CAPTURE                          UPVAL U4
       35 NEWCLOSURE                       R4 P2
       36 CAPTURE                          REF R0
       37 CAPTURE                          REF R1
       38 GETUPVAL                         R5 1
       39 GETTABLEKS                       R5 R5 K0 ["current"]
       41 NEWCLOSURE                       R7 P3
       42 CAPTURE                          REF R0
       43 CAPTURE                          REF R1
       44 CAPTURE                          UPVAL U5
       45 CAPTURE                          UPVAL U3
       46 CAPTURE                          UPVAL U4
       47 LOADB                            R8 1
       48 NAMECALL                         R5 R5 K15 ["connect"]
       50 CALL                             R5 3 1
       51 NEWCLOSURE                       R6 P4
       52 CAPTURE                          REF R0
       53 CAPTURE                          REF R1
       54 CAPTURE                          VAL R5
       55 CLOSEUPVALS                      R0
       56 RETURN                           R6 1

PROTO_34:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K0 ["FFlagMCPClientCountAsASetting"]
        7 JUMPIFNOT                        R4 ; [+58]
        8 GETUPVAL                         R4 2
        9 NAMECALL                         R4 R4 K1 ["use"]
       11 CALL                             R4 1 1
       12 NAMECALL                         R4 R4 K2 ["get"]
       14 CALL                             R4 1 1
       15 GETUPVAL                         R5 3
       16 GETTABLEKS                       R5 R5 K3 ["useState"]
       18 LOADNIL                          R6
       19 CALL                             R5 1 2
       20 GETUPVAL                         R7 3
       21 GETTABLEKS                       R7 R7 K3 ["useState"]
       23 LOADNIL                          R8
       24 CALL                             R7 1 2
       25 GETUPVAL                         R9 3
       26 GETTABLEKS                       R9 R9 K4 ["useMemo"]
       28 NEWCLOSURE                       R10 P0
       29 CAPTURE                          UPVAL U4
       30 CAPTURE                          VAL R4
       31 CAPTURE                          UPVAL U5
       32 NEWTABLE                         R11 0 1
       34 MOVE                             R12 R4
       35 SETLIST                          R11 R12 1 [1]
       37 CALL                             R9 2 1
       38 GETUPVAL                         R10 3
       39 GETTABLEKS                       R10 R10 K5 ["useEffect"]
       41 NEWCLOSURE                       R11 P1
       42 CAPTURE                          VAL R9
       43 CAPTURE                          VAL R5
       44 CAPTURE                          VAL R7
       45 NEWTABLE                         R12 0 3
       47 MOVE                             R13 R9
       48 MOVE                             R14 R5
       49 MOVE                             R15 R7
       50 SETLIST                          R12 R13 3 [1]
       52 CALL                             R10 2 0
       53 GETUPVAL                         R10 3
       54 GETTABLEKS                       R10 R10 K5 ["useEffect"]
       56 NEWCLOSURE                       R11 P2
       57 CAPTURE                          VAL R9
       58 NEWTABLE                         R12 0 1
       60 MOVE                             R13 R9
       61 SETLIST                          R12 R13 1 [1]
       63 CALL                             R10 2 0
       64 MOVE                             R2 R6
       65 MOVE                             R3 R8
       66 GETUPVAL                         R4 3
       67 GETTABLEKS                       R4 R4 K6 ["useRef"]
       69 GETUPVAL                         R5 6
       70 GETTABLEKS                       R5 R5 K7 ["new"]
       72 LOADNIL                          R6
       73 CALL                             R5 1 -1
       74 CALL                             R4 -1 1
       75 GETUPVAL                         R5 3
       76 GETTABLEKS                       R5 R5 K6 ["useRef"]
       78 LOADNIL                          R6
       79 CALL                             R5 1 1
       80 GETUPVAL                         R6 3
       81 GETTABLEKS                       R6 R6 K6 ["useRef"]
       83 MOVE                             R7 R1
       84 CALL                             R6 1 1
       85 GETUPVAL                         R7 3
       86 GETTABLEKS                       R7 R7 K5 ["useEffect"]
       88 NEWCLOSURE                       R8 P3
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R1
       91 CAPTURE                          UPVAL U7
       92 NEWTABLE                         R9 0 1
       94 MOVE                             R10 R1
       95 SETLIST                          R9 R10 1 [1]
       97 CALL                             R7 2 0
       98 NEWCLOSURE                       R7 P4
       99 CAPTURE                          VAL R6
      100 GETUPVAL                         R8 3
      101 GETTABLEKS                       R8 R8 K8 ["useCallback"]
      103 NEWCLOSURE                       R9 P5
      104 CAPTURE                          VAL R5
      105 NEWTABLE                         R10 0 0
      107 CALL                             R8 2 1
      108 GETUPVAL                         R9 3
      109 GETTABLEKS                       R9 R9 K6 ["useRef"]
      111 LOADNIL                          R10
      112 CALL                             R9 1 1
      113 GETUPVAL                         R10 3
      114 GETTABLEKS                       R10 R10 K4 ["useMemo"]
      116 GETUPVAL                         R11 8
      117 GETTABLEKS                       R11 R11 K7 ["new"]
      119 NEWTABLE                         R12 0 0
      121 CALL                             R10 2 1
      122 DUPCLOSURE                       R11 K9 [PROTO_18]
      123 CAPTURE                          UPVAL U1
      124 GETUPVAL                         R12 3
      125 GETTABLEKS                       R12 R12 K8 ["useCallback"]
      127 NEWCLOSURE                       R13 P7
      128 CAPTURE                          UPVAL U1
      129 CAPTURE                          VAL R10
      130 CAPTURE                          UPVAL U9
      131 CAPTURE                          VAL R9
      132 NEWTABLE                         R14 0 1
      134 MOVE                             R15 R10
      135 SETLIST                          R14 R15 1 [1]
      137 CALL                             R12 2 1
      138 GETUPVAL                         R13 3
      139 GETTABLEKS                       R13 R13 K8 ["useCallback"]
      141 NEWCLOSURE                       R14 P8
      142 CAPTURE                          UPVAL U10
      143 CAPTURE                          UPVAL U1
      144 CAPTURE                          VAL R12
      145 CAPTURE                          VAL R5
      146 CAPTURE                          VAL R10
      147 CAPTURE                          REF R2
      148 CAPTURE                          UPVAL U11
      149 CAPTURE                          VAL R7
      150 CAPTURE                          REF R3
      151 CAPTURE                          VAL R4
      152 NEWTABLE                         R15 0 4
      154 MOVE                             R16 R12
      155 MOVE                             R17 R10
      156 MOVE                             R18 R2
      157 MOVE                             R19 R3
      158 SETLIST                          R15 R16 4 [1]
      160 CALL                             R13 2 1
      161 GETIMPORT                        R15 K13 [Enum.StudioDataModelType.None]
      163 JUMPIFNOTEQ                      R1 R15 ; [+2]
      165 LOADB                            R14 0 +1
      166 LOADB                            R14 1
      167 GETUPVAL                         R15 3
      168 GETTABLEKS                       R15 R15 K5 ["useEffect"]
      170 NEWCLOSURE                       R16 P9
      171 CAPTURE                          VAL R14
      172 CAPTURE                          VAL R4
      173 CAPTURE                          VAL R8
      174 CAPTURE                          UPVAL U7
      175 CAPTURE                          UPVAL U1
      176 CAPTURE                          VAL R5
      177 NEWTABLE                         R17 0 2
      179 MOVE                             R18 R14
      180 MOVE                             R19 R8
      181 SETLIST                          R17 R18 2 [1]
      183 CALL                             R15 2 0
      184 GETUPVAL                         R15 12
      185 GETUPVAL                         R16 13
      186 GETTABLEKS                       R16 R16 K14 ["Provider"]
      188 DUPTABLE                         R17 K16 [{"onConnect"}]
      189 SETTABLEKS                       R13 R17 K15 ["onConnect"]
      191 GETTABLEKS                       R18 R0 K17 ["children"]
      193 CALL                             R15 3 -1
      194 CLOSEUPVALS                      R2
      195 RETURN                           R15 -1

PROTO_35:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantStartMcpServerWithoutUI"]
        3 JUMPIFNOT                        R1 ; [+14]
        4 GETTABLEKS                       R1 R0 K1 ["externalServerController"]
        6 JUMPIFNOT                        R1 ; [+11]
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 2
        9 DUPTABLE                         R3 K3 [{"controller"}]
       10 GETTABLEKS                       R4 R0 K1 ["externalServerController"]
       12 SETTABLEKS                       R4 R3 K2 ["controller"]
       14 GETTABLEKS                       R4 R0 K4 ["children"]
       16 CALL                             R1 3 -1
       17 RETURN                           R1 -1
       18 GETUPVAL                         R1 1
       19 GETUPVAL                         R2 3
       20 LOADNIL                          R3
       21 GETTABLEKS                       R4 R0 K4 ["children"]
       23 CALL                             R1 3 -1
       24 RETURN                           R1 -1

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
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Host"]
       20 GETTABLEKS                       R3 R3 K10 ["ExternalServerController"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Flags"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Packages"]
       34 GETTABLEKS                       R5 R5 K12 ["Framework"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K8 ["Src"]
       41 GETTABLEKS                       R6 R6 K13 ["Resources"]
       43 GETTABLEKS                       R6 R6 K14 ["Localization"]
       45 GETTABLEKS                       R6 R6 K14 ["Localization"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K8 ["Src"]
       52 GETTABLEKS                       R7 R7 K9 ["Host"]
       54 GETTABLEKS                       R7 R7 K15 ["MCPProxyTokenReader"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K8 ["Src"]
       61 GETTABLEKS                       R8 R8 K9 ["Host"]
       63 GETTABLEKS                       R8 R8 K16 ["McpStatusSetting"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K6 ["Packages"]
       70 GETTABLEKS                       R9 R9 K17 ["ModelContextProtocol"]
       72 CALL                             R8 1 1
       73 GETIMPORT                        R9 K5 [require]
       75 GETTABLEKS                       R10 R0 K6 ["Packages"]
       77 GETTABLEKS                       R10 R10 K18 ["React"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K5 [require]
       82 GETTABLEKS                       R11 R0 K6 ["Packages"]
       84 GETTABLEKS                       R11 R11 K19 ["Signal"]
       86 CALL                             R10 1 1
       87 GETIMPORT                        R11 K5 [require]
       89 GETTABLEKS                       R12 R0 K8 ["Src"]
       91 GETTABLEKS                       R12 R12 K20 ["Util"]
       93 GETTABLEKS                       R12 R12 K21 ["StudioIdentification"]
       95 CALL                             R11 1 1
       96 GETIMPORT                        R12 K5 [require]
       98 GETTABLEKS                       R13 R0 K8 ["Src"]
      100 GETTABLEKS                       R13 R13 K9 ["Host"]
      102 GETTABLEKS                       R13 R13 K22 ["startMcpHost"]
      104 CALL                             R12 1 1
      105 GETIMPORT                        R13 K5 [require]
      107 GETTABLEKS                       R14 R0 K8 ["Src"]
      109 GETTABLEKS                       R14 R14 K23 ["Hooks"]
      111 GETTABLEKS                       R14 R14 K24 ["useFocusedDataModelType"]
      113 CALL                             R13 1 1
      114 GETTABLEKS                       R14 R8 K20 ["Util"]
      116 GETTABLEKS                       R14 R14 K25 ["Observable"]
      118 GETTABLEKS                       R15 R1 K26 ["Components"]
      120 GETTABLEKS                       R15 R15 K27 ["Contexts"]
      122 GETTABLEKS                       R15 R15 K28 ["ExternalServerContext"]
      124 GETTABLEKS                       R16 R1 K29 ["Guest"]
      126 GETTABLEKS                       R16 R16 K30 ["Environment"]
      128 GETTABLEKS                       R17 R4 K31 ["ContextServices"]
      130 GETTABLEKS                       R17 R17 K32 ["Plugin"]
      132 GETTABLEKS                       R18 R8 K33 ["WebSocketTransport"]
      134 GETTABLEKS                       R18 R18 K33 ["WebSocketTransport"]
      136 GETTABLEKS                       R19 R9 K34 ["createElement"]
      138 DUPCLOSURE                       R20 K35 [PROTO_4]
      139 CAPTURE                          VAL R9
      140 DUPCLOSURE                       R21 K36 [PROTO_7]
      141 CAPTURE                          VAL R20
      142 CAPTURE                          VAL R9
      143 CAPTURE                          VAL R3
      144 CAPTURE                          VAL R19
      145 CAPTURE                          VAL R15
      146 DUPCLOSURE                       R22 K37 [PROTO_34]
      147 CAPTURE                          VAL R13
      148 CAPTURE                          VAL R3
      149 CAPTURE                          VAL R17
      150 CAPTURE                          VAL R9
      151 CAPTURE                          VAL R7
      152 CAPTURE                          VAL R5
      153 CAPTURE                          VAL R14
      154 CAPTURE                          VAL R11
      155 CAPTURE                          VAL R6
      156 CAPTURE                          VAL R16
      157 CAPTURE                          VAL R18
      158 CAPTURE                          VAL R12
      159 CAPTURE                          VAL R19
      160 CAPTURE                          VAL R15
      161 DUPCLOSURE                       R23 K38 [PROTO_35]
      162 CAPTURE                          VAL R3
      163 CAPTURE                          VAL R19
      164 CAPTURE                          VAL R21
      165 CAPTURE                          VAL R22
      166 RETURN                           R23 1
