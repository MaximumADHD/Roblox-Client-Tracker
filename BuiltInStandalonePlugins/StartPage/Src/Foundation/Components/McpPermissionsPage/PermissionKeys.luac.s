PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["NETWORK_CAPABILITY"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+5]
        5 LOADK                            R2 K1 ["script-capability:"]
        6 MOVE                             R3 R0
        7 CONCAT                           R1 R2 R3
        8 RETURN                           R1 1
        9 LOADK                            R2 K2 ["open-cloud:"]
       10 MOVE                             R3 R0
       11 CONCAT                           R1 R2 R3
       12 RETURN                           R1 1

PROTO_1:
        0 GETIMPORT                        R1 K2 [table.create]
        2 LENGTH                           R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R2 R0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETUPVAL                         R10 0
        9 GETTABLEKS                       R10 R10 K3 ["NETWORK_CAPABILITY"]
       11 JUMPIFNOTEQ                      R6 R10 ; [+5]
       13 LOADK                            R10 K4 ["script-capability:"]
       14 MOVE                             R11 R6
       15 CONCAT                           R9 R10 R11
       16 JUMP                             ; [+3]
       17 LOADK                            R10 K5 ["open-cloud:"]
       18 MOVE                             R11 R6
       19 CONCAT                           R9 R10 R11
       20 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       22 MOVE                             R8 R1
       23 GETIMPORT                        R7 K7 [table.insert]
       25 CALL                             R7 2 0
       26 FORGLOOP                         R2 2 ; [-19]
       28 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["allScopes"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETIMPORT                        R3 K3 [table.create]
        7 LENGTH                           R4 R2
        8 CALL                             R3 1 1
        9 MOVE                             R1 R3
       10 MOVE                             R3 R2
       11 LOADNIL                          R4
       12 LOADNIL                          R5
       13 FORGPREP                         R3
       14 GETUPVAL                         R11 0
       15 GETTABLEKS                       R11 R11 K4 ["NETWORK_CAPABILITY"]
       17 JUMPIFNOTEQ                      R7 R11 ; [+5]
       19 LOADK                            R11 K5 ["script-capability:"]
       20 MOVE                             R12 R7
       21 CONCAT                           R10 R11 R12
       22 JUMP                             ; [+3]
       23 LOADK                            R11 K6 ["open-cloud:"]
       24 MOVE                             R12 R7
       25 CONCAT                           R10 R11 R12
       26 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       28 MOVE                             R9 R1
       29 GETIMPORT                        R8 K8 [table.insert]
       31 CALL                             R8 2 0
       32 FORGLOOP                         R3 2 ; [-19]
       34 RETURN                           R1 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 LOADB                            R7 1
        7 SETTABLE                         R7 R1 R6
        8 FORGLOOP                         R2 2 ; [-3]
       10 RETURN                           R1 1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 FASTCALL2                        TABLE_INSERT R1 R5 ; [+5]
        8 MOVE                             R8 R1
        9 MOVE                             R9 R5
       10 GETIMPORT                        R7 K2 [table.insert]
       12 CALL                             R7 2 0
       13 FORGLOOP                         R2 1 ; [-8]
       15 GETIMPORT                        R2 K4 [table.sort]
       17 MOVE                             R3 R1
       18 CALL                             R2 1 0
       19 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["allScopes"]
        3 MOVE                             R6 R0
        4 CALL                             R5 1 1
        5 GETIMPORT                        R6 K3 [table.create]
        7 LENGTH                           R7 R5
        8 CALL                             R6 1 1
        9 MOVE                             R2 R6
       10 MOVE                             R6 R5
       11 LOADNIL                          R7
       12 LOADNIL                          R8
       13 FORGPREP                         R6
       14 GETUPVAL                         R14 0
       15 GETTABLEKS                       R14 R14 K4 ["NETWORK_CAPABILITY"]
       17 JUMPIFNOTEQ                      R10 R14 ; [+5]
       19 LOADK                            R14 K5 ["script-capability:"]
       20 MOVE                             R15 R10
       21 CONCAT                           R13 R14 R15
       22 JUMP                             ; [+3]
       23 LOADK                            R14 K6 ["open-cloud:"]
       24 MOVE                             R15 R10
       25 CONCAT                           R13 R14 R15
       26 FASTCALL2                        TABLE_INSERT R2 R13 ; [+4]
       28 MOVE                             R12 R2
       29 GETIMPORT                        R11 K8 [table.insert]
       31 CALL                             R11 2 0
       32 FORGLOOP                         R6 2 ; [-19]
       34 LOADNIL                          R3
       35 LOADNIL                          R4
       36 FORGPREP                         R2
       37 GETTABLE                         R7 R1 R6
       38 JUMPIF                           R7 ; [+2]
       39 LOADB                            R7 0
       40 RETURN                           R7 1
       41 FORGLOOP                         R2 2 ; [-5]
       43 LOADB                            R2 1
       44 RETURN                           R2 1

PROTO_6:
        0 LOADN                            R2 0
        1 MOVE                             R3 R0
        2 LOADNIL                          R4
        3 LOADNIL                          R5
        4 FORGPREP                         R3
        5 GETUPVAL                         R10 0
        6 GETTABLEKS                       R10 R10 K0 ["NETWORK_CAPABILITY"]
        8 JUMPIFNOTEQ                      R7 R10 ; [+5]
       10 LOADK                            R10 K1 ["script-capability:"]
       11 MOVE                             R11 R7
       12 CONCAT                           R9 R10 R11
       13 JUMP                             ; [+3]
       14 LOADK                            R10 K2 ["open-cloud:"]
       15 MOVE                             R11 R7
       16 CONCAT                           R9 R10 R11
       17 GETTABLE                         R8 R1 R9
       18 JUMPIFNOT                        R8 ; [+1]
       19 ADDK                             R2 R2 K3 [1]
       20 FORGLOOP                         R3 2 ; [-16]
       22 RETURN                           R2 1

PROTO_7:
        0 GETTABLEKS                       R3 R0 K0 ["read"]
        2 LOADN                            R2 0
        3 MOVE                             R4 R3
        4 LOADNIL                          R5
        5 LOADNIL                          R6
        6 FORGPREP                         R4
        7 GETUPVAL                         R11 0
        8 GETTABLEKS                       R11 R11 K1 ["NETWORK_CAPABILITY"]
       10 JUMPIFNOTEQ                      R8 R11 ; [+5]
       12 LOADK                            R11 K2 ["script-capability:"]
       13 MOVE                             R12 R8
       14 CONCAT                           R10 R11 R12
       15 JUMP                             ; [+3]
       16 LOADK                            R11 K3 ["open-cloud:"]
       17 MOVE                             R12 R8
       18 CONCAT                           R10 R11 R12
       19 GETTABLE                         R9 R1 R10
       20 JUMPIFNOT                        R9 ; [+1]
       21 ADDK                             R2 R2 K4 [1]
       22 FORGLOOP                         R4 2 ; [-16]
       24 GETTABLEKS                       R4 R0 K5 ["write"]
       26 LOADN                            R3 0
       27 MOVE                             R5 R4
       28 LOADNIL                          R6
       29 LOADNIL                          R7
       30 FORGPREP                         R5
       31 GETUPVAL                         R12 0
       32 GETTABLEKS                       R12 R12 K1 ["NETWORK_CAPABILITY"]
       34 JUMPIFNOTEQ                      R9 R12 ; [+5]
       36 LOADK                            R12 K2 ["script-capability:"]
       37 MOVE                             R13 R9
       38 CONCAT                           R11 R12 R13
       39 JUMP                             ; [+3]
       40 LOADK                            R12 K3 ["open-cloud:"]
       41 MOVE                             R13 R9
       42 CONCAT                           R11 R12 R13
       43 GETTABLE                         R10 R1 R11
       44 JUMPIFNOT                        R10 ; [+1]
       45 ADDK                             R3 R3 K4 [1]
       46 FORGLOOP                         R5 2 ; [-16]
       48 GETTABLEKS                       R5 R0 K5 ["write"]
       50 LENGTH                           R4 R5
       51 JUMPIFNOTEQ                      R3 R4 ; [+14]
       53 GETTABLEKS                       R5 R0 K0 ["read"]
       55 LENGTH                           R4 R5
       56 JUMPIFNOTEQ                      R2 R4 ; [+9]
       58 GETTABLEKS                       R5 R0 K5 ["write"]
       60 LENGTH                           R4 R5
       61 LOADN                            R5 0
       62 JUMPIFNOTLT                      R5 R4 ; [+3]
       64 LOADK                            R4 K6 ["rw"]
       65 RETURN                           R4 1
       66 GETTABLEKS                       R5 R0 K0 ["read"]
       68 LENGTH                           R4 R5
       69 JUMPIFNOTEQ                      R2 R4 ; [+11]
       71 JUMPIFNOTEQKN                    R3 K7 [0] ; [+9]
       73 GETTABLEKS                       R5 R0 K0 ["read"]
       75 LENGTH                           R4 R5
       76 LOADN                            R5 0
       77 JUMPIFNOTLT                      R5 R4 ; [+3]
       79 LOADK                            R4 K0 ["read"]
       80 RETURN                           R4 1
       81 LOADN                            R4 0
       82 JUMPIFLT                         R4 R2 ; [+4]
       84 LOADN                            R4 0
       85 JUMPIFNOTLT                      R4 R3 ; [+3]
       87 LOADK                            R4 K8 ["partial"]
       88 RETURN                           R4 1
       89 LOADK                            R4 K9 ["none"]
       90 RETURN                           R4 1

PROTO_8:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R8 R7 K0 ["key"]
        8 GETUPVAL                         R9 0
        9 MOVE                             R10 R7
       10 MOVE                             R11 R1
       11 CALL                             R9 2 1
       12 SETTABLE                         R9 R2 R8
       13 FORGLOOP                         R3 2 ; [-8]
       15 RETURN                           R2 1

PROTO_9:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R1
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 GETTABLE                         R9 R2 R7
        7 JUMPIFNOT                        R9 ; [+2]
        8 LOADB                            R9 1
        9 SETTABLE                         R9 R3 R7
       10 FORGLOOP                         R4 1 ; [-5]
       12 MOVE                             R4 R0
       13 LOADNIL                          R5
       14 LOADNIL                          R6
       15 FORGPREP                         R4
       16 GETTABLEKS                       R9 R8 K0 ["items"]
       18 LOADNIL                          R10
       19 LOADNIL                          R11
       20 FORGPREP                         R9
       21 GETTABLEKS                       R16 R8 K2 ["values"]
       23 GETTABLEKS                       R17 R13 K3 ["key"]
       25 GETTABLE                         R15 R16 R17
       26 ORK                              R14 R15 K1 ["none"]
       27 GETTABLEKS                       R18 R8 K4 ["baseline"]
       29 GETTABLEKS                       R19 R13 K3 ["key"]
       31 GETTABLE                         R17 R18 R19
       32 ORK                              R16 R17 K1 ["none"]
       33 JUMPIFNOTEQ                      R14 R16 ; [+2]
       35 LOADB                            R15 0 +1
       36 LOADB                            R15 1
       37 JUMPIFEQKS                       R14 K5 ["partial"] ; [+168]
       39 JUMPIFNOT                        R15 ; [+166]
       40 GETUPVAL                         R20 0
       41 GETTABLEKS                       R20 R20 K6 ["allScopes"]
       43 MOVE                             R21 R13
       44 CALL                             R20 1 1
       45 GETIMPORT                        R21 K9 [table.create]
       47 LENGTH                           R22 R20
       48 CALL                             R21 1 1
       49 MOVE                             R17 R21
       50 MOVE                             R21 R20
       51 LOADNIL                          R22
       52 LOADNIL                          R23
       53 FORGPREP                         R21
       54 GETUPVAL                         R29 0
       55 GETTABLEKS                       R29 R29 K10 ["NETWORK_CAPABILITY"]
       57 JUMPIFNOTEQ                      R25 R29 ; [+5]
       59 LOADK                            R29 K11 ["script-capability:"]
       60 MOVE                             R30 R25
       61 CONCAT                           R28 R29 R30
       62 JUMP                             ; [+3]
       63 LOADK                            R29 K12 ["open-cloud:"]
       64 MOVE                             R30 R25
       65 CONCAT                           R28 R29 R30
       66 FASTCALL2                        TABLE_INSERT R17 R28 ; [+4]
       68 MOVE                             R27 R17
       69 GETIMPORT                        R26 K14 [table.insert]
       71 CALL                             R26 2 0
       72 FORGLOOP                         R21 2 ; [-19]
       74 LOADNIL                          R18
       75 LOADNIL                          R19
       76 FORGPREP                         R17
       77 GETTABLE                         R22 R2 R21
       78 JUMPIF                           R22 ; [+2]
       79 LOADB                            R16 0
       80 JUMP                             ; [+3]
       81 FORGLOOP                         R17 2 ; [-5]
       83 LOADB                            R16 1
       84 JUMPIFNOT                        R16 ; [+121]
       85 GETUPVAL                         R19 0
       86 GETTABLEKS                       R19 R19 K6 ["allScopes"]
       88 MOVE                             R20 R13
       89 CALL                             R19 1 1
       90 GETIMPORT                        R20 K9 [table.create]
       92 LENGTH                           R21 R19
       93 CALL                             R20 1 1
       94 MOVE                             R16 R20
       95 MOVE                             R20 R19
       96 LOADNIL                          R21
       97 LOADNIL                          R22
       98 FORGPREP                         R20
       99 GETUPVAL                         R28 0
      100 GETTABLEKS                       R28 R28 K10 ["NETWORK_CAPABILITY"]
      102 JUMPIFNOTEQ                      R24 R28 ; [+5]
      104 LOADK                            R28 K11 ["script-capability:"]
      105 MOVE                             R29 R24
      106 CONCAT                           R27 R28 R29
      107 JUMP                             ; [+3]
      108 LOADK                            R28 K12 ["open-cloud:"]
      109 MOVE                             R29 R24
      110 CONCAT                           R27 R28 R29
      111 FASTCALL2                        TABLE_INSERT R16 R27 ; [+4]
      113 MOVE                             R26 R16
      114 GETIMPORT                        R25 K14 [table.insert]
      116 CALL                             R25 2 0
      117 FORGLOOP                         R20 2 ; [-19]
      119 LOADNIL                          R17
      120 LOADNIL                          R18
      121 FORGPREP                         R16
      122 LOADNIL                          R21
      123 SETTABLE                         R21 R3 R20
      124 FORGLOOP                         R16 2 ; [-3]
      126 JUMPIFEQKS                       R14 K1 ["none"] ; [+39]
      128 GETTABLEKS                       R19 R13 K15 ["read"]
      130 GETIMPORT                        R20 K9 [table.create]
      132 LENGTH                           R21 R19
      133 CALL                             R20 1 1
      134 MOVE                             R16 R20
      135 MOVE                             R20 R19
      136 LOADNIL                          R21
      137 LOADNIL                          R22
      138 FORGPREP                         R20
      139 GETUPVAL                         R28 0
      140 GETTABLEKS                       R28 R28 K10 ["NETWORK_CAPABILITY"]
      142 JUMPIFNOTEQ                      R24 R28 ; [+5]
      144 LOADK                            R28 K11 ["script-capability:"]
      145 MOVE                             R29 R24
      146 CONCAT                           R27 R28 R29
      147 JUMP                             ; [+3]
      148 LOADK                            R28 K12 ["open-cloud:"]
      149 MOVE                             R29 R24
      150 CONCAT                           R27 R28 R29
      151 FASTCALL2                        TABLE_INSERT R16 R27 ; [+4]
      153 MOVE                             R26 R16
      154 GETIMPORT                        R25 K14 [table.insert]
      156 CALL                             R25 2 0
      157 FORGLOOP                         R20 2 ; [-19]
      159 LOADNIL                          R17
      160 LOADNIL                          R18
      161 FORGPREP                         R16
      162 LOADB                            R21 1
      163 SETTABLE                         R21 R3 R20
      164 FORGLOOP                         R16 2 ; [-3]
      166 JUMPIFNOTEQKS                    R14 K16 ["rw"] ; [+39]
      168 GETTABLEKS                       R19 R13 K17 ["write"]
      170 GETIMPORT                        R20 K9 [table.create]
      172 LENGTH                           R21 R19
      173 CALL                             R20 1 1
      174 MOVE                             R16 R20
      175 MOVE                             R20 R19
      176 LOADNIL                          R21
      177 LOADNIL                          R22
      178 FORGPREP                         R20
      179 GETUPVAL                         R28 0
      180 GETTABLEKS                       R28 R28 K10 ["NETWORK_CAPABILITY"]
      182 JUMPIFNOTEQ                      R24 R28 ; [+5]
      184 LOADK                            R28 K11 ["script-capability:"]
      185 MOVE                             R29 R24
      186 CONCAT                           R27 R28 R29
      187 JUMP                             ; [+3]
      188 LOADK                            R28 K12 ["open-cloud:"]
      189 MOVE                             R29 R24
      190 CONCAT                           R27 R28 R29
      191 FASTCALL2                        TABLE_INSERT R16 R27 ; [+4]
      193 MOVE                             R26 R16
      194 GETIMPORT                        R25 K14 [table.insert]
      196 CALL                             R25 2 0
      197 FORGLOOP                         R20 2 ; [-19]
      199 LOADNIL                          R17
      200 LOADNIL                          R18
      201 FORGPREP                         R16
      202 LOADB                            R21 1
      203 SETTABLE                         R21 R3 R20
      204 FORGLOOP                         R16 2 ; [-3]
      206 FORGLOOP                         R9 2 ; [-186]
      208 FORGLOOP                         R4 2 ; [-193]
      210 NEWTABLE                         R4 0 0
      212 MOVE                             R5 R3
      213 LOADNIL                          R6
      214 LOADNIL                          R7
      215 FORGPREP                         R5
      216 FASTCALL2                        TABLE_INSERT R4 R8 ; [+5]
      218 MOVE                             R11 R4
      219 MOVE                             R12 R8
      220 GETIMPORT                        R10 K14 [table.insert]
      222 CALL                             R10 2 0
      223 FORGLOOP                         R5 1 ; [-8]
      225 GETIMPORT                        R5 K19 [table.sort]
      227 MOVE                             R6 R4
      228 CALL                             R5 1 0
      229 RETURN                           R4 1

PROTO_10:
        0 LOADN                            R2 0
        1 MOVE                             R3 R1
        2 LOADNIL                          R4
        3 LOADNIL                          R5
        4 FORGPREP                         R3
        5 ADDK                             R2 R2 K0 [1]
        6 FORGLOOP                         R3 1 ; [-2]
        8 LENGTH                           R3 R0
        9 JUMPIFEQ                         R2 R3 ; [+3]
       11 LOADB                            R3 0
       12 RETURN                           R3 1
       13 MOVE                             R3 R0
       14 LOADNIL                          R4
       15 LOADNIL                          R5
       16 FORGPREP                         R3
       17 GETTABLE                         R8 R1 R7
       18 JUMPIF                           R8 ; [+2]
       19 LOADB                            R8 0
       20 RETURN                           R8 1
       21 FORGLOOP                         R3 2 ; [-5]
       23 LOADB                            R3 1
       24 RETURN                           R3 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 JUMPIFNOTEQ                      R5 R0 ; [+2]
        6 RETURN                           R4 1
        7 FORGLOOP                         R1 2 ; [-4]
        9 LOADNIL                          R1
       10 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["PermissionCatalog"]
        9 CALL                             R0 1 1
       10 DUPTABLE                         R1 K11 [{["readonly"] = "safe", ["balanced"] = "balanced", ["permissive"] = "full-access"}]
       11 DUPCLOSURE                       R2 K12 [PROTO_0]
       12 CAPTURE                          VAL R0
       13 DUPCLOSURE                       R3 K13 [PROTO_1]
       14 CAPTURE                          VAL R0
       15 DUPCLOSURE                       R4 K14 [PROTO_2]
       16 CAPTURE                          VAL R0
       17 DUPCLOSURE                       R5 K15 [PROTO_3]
       18 DUPCLOSURE                       R6 K16 [PROTO_4]
       19 DUPCLOSURE                       R7 K17 [PROTO_5]
       20 CAPTURE                          VAL R0
       21 DUPCLOSURE                       R8 K18 [PROTO_6]
       22 CAPTURE                          VAL R0
       23 DUPCLOSURE                       R9 K19 [PROTO_7]
       24 CAPTURE                          VAL R0
       25 DUPCLOSURE                       R10 K20 [PROTO_8]
       26 CAPTURE                          VAL R9
       27 DUPCLOSURE                       R11 K21 [PROTO_9]
       28 CAPTURE                          VAL R0
       29 DUPCLOSURE                       R12 K22 [PROTO_10]
       30 DUPCLOSURE                       R13 K23 [PROTO_11]
       31 CAPTURE                          VAL R1
       32 DUPTABLE                         R14 K34 [{"PRESET_IDS", "keyOf", "rowKeys", "setOf", "sorted", "isAvailable", "valuesOf", "grantKeys", "sameKeys", "levelOf"}]
       33 SETTABLEKS                       R1 R14 K24 ["PRESET_IDS"]
       35 SETTABLEKS                       R2 R14 K25 ["keyOf"]
       37 SETTABLEKS                       R4 R14 K26 ["rowKeys"]
       39 SETTABLEKS                       R5 R14 K27 ["setOf"]
       41 SETTABLEKS                       R6 R14 K28 ["sorted"]
       43 SETTABLEKS                       R7 R14 K29 ["isAvailable"]
       45 SETTABLEKS                       R10 R14 K30 ["valuesOf"]
       47 SETTABLEKS                       R11 R14 K31 ["grantKeys"]
       49 SETTABLEKS                       R12 R14 K32 ["sameKeys"]
       51 SETTABLEKS                       R13 R14 K33 ["levelOf"]
       53 RETURN                           R14 1
