PROTO_0:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+5]
        7 JUMPIFEQKS                       R0 K3 [""] ; [+3]
        9 MOVE                             R1 R0
       10 RETURN                           R1 1
       11 LOADNIL                          R1
       12 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["getMCPProxyTokensAsync"]
        6 CALL                             R0 0 1
        7 GETTABLEKS                       R1 R0 K2 ["source"]
        9 DUPTABLE                         R2 K5 [{"token", "otherToken", "source"}]
       10 GETTABLEKS                       R4 R0 K3 ["token"]
       12 FASTCALL1                        TYPE R4 ; [+3]
       13 MOVE                             R6 R4
       14 GETIMPORT                        R5 K7 [type]
       16 CALL                             R5 1 1
       17 JUMPIFNOTEQKS                    R5 K8 ["string"] ; [+5]
       19 JUMPIFEQKS                       R4 K9 [""] ; [+3]
       21 MOVE                             R3 R4
       22 JUMP                             ; [+1]
       23 LOADNIL                          R3
       24 SETTABLEKS                       R3 R2 K3 ["token"]
       26 GETTABLEKS                       R4 R0 K4 ["otherToken"]
       28 FASTCALL1                        TYPE R4 ; [+3]
       29 MOVE                             R6 R4
       30 GETIMPORT                        R5 K7 [type]
       32 CALL                             R5 1 1
       33 JUMPIFNOTEQKS                    R5 K8 ["string"] ; [+5]
       35 JUMPIFEQKS                       R4 K9 [""] ; [+3]
       37 MOVE                             R3 R4
       38 JUMP                             ; [+1]
       39 LOADNIL                          R3
       40 SETTABLEKS                       R3 R2 K4 ["otherToken"]
       42 JUMPIFEQKS                       R1 K10 ["shared"] ; [+5]
       44 JUMPIFEQKS                       R1 K11 ["legacy"] ; [+3]
       46 JUMPIFNOTEQKS                    R1 K12 ["none"] ; [+3]
       48 MOVE                             R3 R1
       49 JUMP                             ; [+1]
       50 LOADNIL                          R3
       51 SETTABLEKS                       R3 R2 K2 ["source"]
       53 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["EventLogger"]
        6 GETTABLEKS                       R0 R0 K2 ["logMCPProxyTokenRead"]
        8 GETUPVAL                         R1 1
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K1 [pcall]
        4 CALL                             R0 1 2
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 NEWTABLE                         R4 0 0
        9 JUMPIF                           R0 ; [+8]
       10 LOADK                            R2 K2 ["threw"]
       11 FASTCALL1                        TOSTRING R1 ; [+3]
       12 MOVE                             R6 R1
       13 GETIMPORT                        R5 K4 [tostring]
       15 CALL                             R5 1 1
       16 MOVE                             R3 R5
       17 JUMP                             ; [+7]
       18 MOVE                             R4 R1
       19 GETTABLEKS                       R5 R4 K5 ["token"]
       21 JUMPIFNOT                        R5 ; [+2]
       22 LOADK                            R2 K6 ["ok"]
       23 JUMP                             ; [+1]
       24 LOADK                            R2 K7 ["missing"]
       25 GETUPVAL                         R5 2
       26 JUMPIFNOT                        R5 ; [+6]
       27 GETTABLEKS                       R6 R4 K8 ["otherToken"]
       29 JUMPIFNOTEQKNIL                  R6 ; [+2]
       31 LOADB                            R5 0 +1
       32 LOADB                            R5 1
       33 SETUPVAL                         R5 1
       34 GETUPVAL                         R6 1
       35 JUMPIFNOT                        R6 ; [+3]
       36 GETTABLEKS                       R5 R4 K8 ["otherToken"]
       38 JUMP                             ; [+2]
       39 GETTABLEKS                       R5 R4 K5 ["token"]
       41 GETUPVAL                         R6 3
       42 JUMPIFNOTEQ                      R6 R2 ; [+6]
       44 GETUPVAL                         R6 4
       45 GETTABLEKS                       R7 R4 K9 ["source"]
       47 JUMPIFEQ                         R6 R7 ; [+29]
       49 SETUPVAL                         R2 3
       50 GETTABLEKS                       R6 R4 K9 ["source"]
       52 SETUPVAL                         R6 4
       53 DUPTABLE                         R6 K13 [{"outcome", "errorMessage", "source", "copiesDiffer"}]
       54 SETTABLEKS                       R2 R6 K10 ["outcome"]
       56 SETTABLEKS                       R3 R6 K11 ["errorMessage"]
       58 GETTABLEKS                       R7 R4 K9 ["source"]
       60 SETTABLEKS                       R7 R6 K9 ["source"]
       62 GETTABLEKS                       R8 R4 K8 ["otherToken"]
       64 JUMPIFNOTEQKNIL                  R8 ; [+2]
       66 LOADB                            R7 0 +1
       67 LOADB                            R7 1
       68 SETTABLEKS                       R7 R6 K12 ["copiesDiffer"]
       70 NEWCLOSURE                       R8 P0
       71 CAPTURE                          UPVAL U5
       72 CAPTURE                          VAL R6
       73 FASTPCALL                        pcall 1 ; [+2]
       74 GETIMPORT                        R7 K1 [pcall]
       76 CALL                             R7 1 0
       77 JUMPIFNOT                        R5 ; [+9]
       78 DUPTABLE                         R6 K15 [{"authorization"}]
       79 LOADK                            R7 K16 ["Bearer %*"]
       80 MOVE                             R9 R5
       81 NAMECALL                         R7 R7 K17 ["format"]
       83 CALL                             R7 2 1
       84 SETTABLEKS                       R7 R6 K14 ["authorization"]
       86 RETURN                           R6 1
       87 LOADNIL                          R6
       88 RETURN                           R6 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 NOT                              R0 R1
        2 SETUPVAL                         R0 0
        3 LOADB                            R0 0
        4 SETUPVAL                         R0 1
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 LOADB                            R0 1
        6 SETUPVAL                         R0 1
        7 DUPTABLE                         R0 K5 [{[1] = "ok", ["source"], ["fallbackUsed"] = True}]
        8 GETUPVAL                         R1 2
        9 SETTABLEKS                       R1 R0 K2 ["source"]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          VAL R0
       14 FASTPCALL                        pcall 1 ; [+2]
       15 GETIMPORT                        R1 K7 [pcall]
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_7:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["string"] ; [+13]
        7 GETIMPORT                        R1 K4 [string.find]
        9 MOVE                             R2 R0
       10 LOADK                            R3 K5 ["^401"]
       11 CALL                             R1 2 1
       12 JUMPIFEQKNIL                     R1 ; [+6]
       14 GETUPVAL                         R2 0
       15 NOT                              R1 R2
       16 SETUPVAL                         R1 0
       17 LOADB                            R1 0
       18 SETUPVAL                         R1 1
       19 RETURN                           R0 0

PROTO_8:
        0 JUMPIFNOT                        R0 ; [+18]
        1 GETUPVAL                         R1 0
        2 JUMPIFNOT                        R1 ; [+16]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOT                        R1 ; [+1]
        5 RETURN                           R0 0
        6 LOADB                            R1 1
        7 SETUPVAL                         R1 1
        8 DUPTABLE                         R1 K5 [{[1] = "ok", ["source"], ["fallbackUsed"] = True}]
        9 GETUPVAL                         R2 2
       10 SETTABLEKS                       R2 R1 K2 ["source"]
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          VAL R1
       15 FASTPCALL                        pcall 1 ; [+2]
       16 GETIMPORT                        R2 K7 [pcall]
       18 CALL                             R2 1 0
       19 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Disconnect"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R1 R0 K0 ["transport"]
        2 GETTABLEKS                       R1 R1 K1 ["onTransportError"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 NAMECALL                         R1 R1 K2 ["Connect"]
        9 CALL                             R1 2 1
       10 GETTABLEKS                       R2 R0 K3 ["isActive"]
       12 NEWCLOSURE                       R4 P1
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 NAMECALL                         R2 R2 K4 ["connect"]
       19 CALL                             R2 2 1
       20 NEWCLOSURE                       R3 P2
       21 CAPTURE                          VAL R1
       22 CAPTURE                          VAL R2
       23 RETURN                           R3 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_12:
        0 LOADNIL                          R0
        1 LOADNIL                          R1
        2 LOADB                            R2 0
        3 LOADB                            R3 0
        4 LOADB                            R4 0
        5 NEWCLOSURE                       R5 P0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          REF R3
        8 CAPTURE                          REF R2
        9 CAPTURE                          REF R0
       10 CAPTURE                          REF R1
       11 CAPTURE                          UPVAL U1
       12 NEWCLOSURE                       R6 P1
       13 CAPTURE                          REF R2
       14 CAPTURE                          REF R4
       15 NEWCLOSURE                       R7 P2
       16 CAPTURE                          REF R3
       17 CAPTURE                          REF R4
       18 CAPTURE                          REF R1
       19 CAPTURE                          UPVAL U1
       20 NEWCLOSURE                       R8 P3
       21 CAPTURE                          REF R2
       22 CAPTURE                          REF R4
       23 CAPTURE                          REF R3
       24 CAPTURE                          REF R1
       25 CAPTURE                          UPVAL U1
       26 NEWCLOSURE                       R9 P4
       27 CAPTURE                          REF R0
       28 DUPTABLE                         R10 K3 [{"getAuthHeaders", "watchTransport", "getLastOutcome"}]
       29 SETTABLEKS                       R5 R10 K0 ["getAuthHeaders"]
       31 SETTABLEKS                       R8 R10 K1 ["watchTransport"]
       33 SETTABLEKS                       R9 R10 K2 ["getLastOutcome"]
       35 CLOSEUPVALS                      R0
       36 RETURN                           R10 1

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
       21 GETTABLEKS                       R3 R1 K9 ["Guest"]
       23 GETTABLEKS                       R3 R3 K10 ["Environment"]
       25 DUPCLOSURE                       R4 K11 [PROTO_0]
       26 DUPCLOSURE                       R5 K12 [PROTO_1]
       27 CAPTURE                          VAL R3
       28 DUPCLOSURE                       R6 K13 [PROTO_3]
       29 CAPTURE                          VAL R3
       30 DUPCLOSURE                       R7 K14 [PROTO_12]
       31 CAPTURE                          VAL R5
       32 CAPTURE                          VAL R3
       33 DUPTABLE                         R8 K16 [{"new"}]
       34 SETTABLEKS                       R7 R8 K15 ["new"]
       36 RETURN                           R8 1
