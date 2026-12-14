PROTO_0:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 ORK                              R2 R3 K0 ["open-cloud:"]
        3 MOVE                             R3 R0
        4 CONCAT                           R1 R2 R3
        5 RETURN                           R1 1

PROTO_1:
        0 GETIMPORT                        R1 K2 [table.create]
        2 LENGTH                           R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R2 R0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETUPVAL                         R12 0
        9 GETTABLE                         R11 R12 R6
       10 ORK                              R10 R11 K3 ["open-cloud:"]
       11 MOVE                             R11 R6
       12 CONCAT                           R9 R10 R11
       13 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       15 MOVE                             R8 R1
       16 GETIMPORT                        R7 K5 [table.insert]
       18 CALL                             R7 2 0
       19 FORGLOOP                         R2 2 ; [-12]
       21 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["write"]
        2 GETTABLEN                        R2 R3 1
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["NETWORK_CAPABILITY"]
        6 JUMPIFEQ                         R2 R3 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_3:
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
       14 GETUPVAL                         R13 1
       15 GETTABLE                         R12 R13 R7
       16 ORK                              R11 R12 K4 ["open-cloud:"]
       17 MOVE                             R12 R7
       18 CONCAT                           R10 R11 R12
       19 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       21 MOVE                             R9 R1
       22 GETIMPORT                        R8 K6 [table.insert]
       24 CALL                             R8 2 0
       25 FORGLOOP                         R3 2 ; [-12]
       27 RETURN                           R1 1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 LOADB                            R7 1
        7 SETTABLE                         R7 R1 R6
        8 FORGLOOP                         R2 2 ; [-3]
       10 RETURN                           R1 1

PROTO_5:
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

PROTO_6:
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
       14 GETUPVAL                         R16 1
       15 GETTABLE                         R15 R16 R10
       16 ORK                              R14 R15 K4 ["open-cloud:"]
       17 MOVE                             R15 R10
       18 CONCAT                           R13 R14 R15
       19 FASTCALL2                        TABLE_INSERT R2 R13 ; [+4]
       21 MOVE                             R12 R2
       22 GETIMPORT                        R11 K6 [table.insert]
       24 CALL                             R11 2 0
       25 FORGLOOP                         R6 2 ; [-12]
       27 LOADNIL                          R3
       28 LOADNIL                          R4
       29 FORGPREP                         R2
       30 GETTABLE                         R7 R1 R6
       31 JUMPIF                           R7 ; [+2]
       32 LOADB                            R7 0
       33 RETURN                           R7 1
       34 FORGLOOP                         R2 2 ; [-5]
       36 LOADB                            R2 1
       37 RETURN                           R2 1

PROTO_7:
        0 LOADN                            R2 0
        1 MOVE                             R3 R0
        2 LOADNIL                          R4
        3 LOADNIL                          R5
        4 FORGPREP                         R3
        5 GETUPVAL                         R12 0
        6 GETTABLE                         R11 R12 R7
        7 ORK                              R10 R11 K0 ["open-cloud:"]
        8 MOVE                             R11 R7
        9 CONCAT                           R9 R10 R11
       10 GETTABLE                         R8 R1 R9
       11 JUMPIFNOT                        R8 ; [+1]
       12 ADDK                             R2 R2 K1 [1]
       13 FORGLOOP                         R3 2 ; [-9]
       15 RETURN                           R2 1

PROTO_8:
        0 GETTABLEKS                       R3 R0 K0 ["read"]
        2 LOADN                            R2 0
        3 MOVE                             R4 R3
        4 LOADNIL                          R5
        5 LOADNIL                          R6
        6 FORGPREP                         R4
        7 GETUPVAL                         R13 0
        8 GETTABLE                         R12 R13 R8
        9 ORK                              R11 R12 K1 ["open-cloud:"]
       10 MOVE                             R12 R8
       11 CONCAT                           R10 R11 R12
       12 GETTABLE                         R9 R1 R10
       13 JUMPIFNOT                        R9 ; [+1]
       14 ADDK                             R2 R2 K2 [1]
       15 FORGLOOP                         R4 2 ; [-9]
       17 GETTABLEKS                       R4 R0 K3 ["write"]
       19 LOADN                            R3 0
       20 MOVE                             R5 R4
       21 LOADNIL                          R6
       22 LOADNIL                          R7
       23 FORGPREP                         R5
       24 GETUPVAL                         R14 0
       25 GETTABLE                         R13 R14 R9
       26 ORK                              R12 R13 K1 ["open-cloud:"]
       27 MOVE                             R13 R9
       28 CONCAT                           R11 R12 R13
       29 GETTABLE                         R10 R1 R11
       30 JUMPIFNOT                        R10 ; [+1]
       31 ADDK                             R3 R3 K2 [1]
       32 FORGLOOP                         R5 2 ; [-9]
       34 GETTABLEKS                       R5 R0 K3 ["write"]
       36 LENGTH                           R4 R5
       37 JUMPIFNOTEQ                      R3 R4 ; [+14]
       39 GETTABLEKS                       R5 R0 K0 ["read"]
       41 LENGTH                           R4 R5
       42 JUMPIFNOTEQ                      R2 R4 ; [+9]
       44 GETTABLEKS                       R5 R0 K3 ["write"]
       46 LENGTH                           R4 R5
       47 LOADN                            R5 0
       48 JUMPIFNOTLT                      R5 R4 ; [+3]
       50 LOADK                            R4 K4 ["rw"]
       51 RETURN                           R4 1
       52 GETTABLEKS                       R5 R0 K0 ["read"]
       54 LENGTH                           R4 R5
       55 JUMPIFNOTEQ                      R2 R4 ; [+11]
       57 JUMPIFNOTEQKN                    R3 K5 [0] ; [+9]
       59 GETTABLEKS                       R5 R0 K0 ["read"]
       61 LENGTH                           R4 R5
       62 LOADN                            R5 0
       63 JUMPIFNOTLT                      R5 R4 ; [+3]
       65 LOADK                            R4 K0 ["read"]
       66 RETURN                           R4 1
       67 LOADN                            R4 0
       68 JUMPIFLT                         R4 R2 ; [+4]
       70 LOADN                            R4 0
       71 JUMPIFNOTLT                      R4 R3 ; [+3]
       73 LOADK                            R4 K6 ["partial"]
       74 RETURN                           R4 1
       75 LOADK                            R4 K7 ["none"]
       76 RETURN                           R4 1

PROTO_9:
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

PROTO_10:
        0 JUMPIFNOT                        R2 ; [+3]
        1 GETUPVAL                         R4 0
        2 GETTABLE                         R3 R1 R4
        3 JUMPIF                           R3 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R3 0
        6 LOADNIL                          R4
        7 SETTABLE                         R4 R0 R3
        8 GETIMPORT                        R3 K1 [next]
       10 MOVE                             R4 R0
       11 CALL                             R3 1 1
       12 JUMPIFEQKNIL                     R3 ; [+4]
       14 GETUPVAL                         R3 0
       15 LOADB                            R4 1
       16 SETTABLE                         R4 R0 R3
       17 RETURN                           R0 0

PROTO_11:
        0 NEWTABLE                         R4 0 0
        2 MOVE                             R5 R1
        3 LOADNIL                          R6
        4 LOADNIL                          R7
        5 FORGPREP                         R5
        6 GETTABLE                         R10 R2 R8
        7 JUMPIFNOT                        R10 ; [+2]
        8 LOADB                            R10 1
        9 SETTABLE                         R10 R4 R8
       10 FORGLOOP                         R5 1 ; [-5]
       12 MOVE                             R5 R0
       13 LOADNIL                          R6
       14 LOADNIL                          R7
       15 FORGPREP                         R5
       16 GETTABLEKS                       R10 R9 K0 ["items"]
       18 LOADNIL                          R11
       19 LOADNIL                          R12
       20 FORGPREP                         R10
       21 GETTABLEKS                       R17 R9 K2 ["values"]
       23 GETTABLEKS                       R18 R14 K3 ["key"]
       25 GETTABLE                         R16 R17 R18
       26 ORK                              R15 R16 K1 ["none"]
       27 GETTABLEKS                       R19 R9 K4 ["baseline"]
       29 GETTABLEKS                       R20 R14 K3 ["key"]
       31 GETTABLE                         R18 R19 R20
       32 ORK                              R17 R18 K1 ["none"]
       33 JUMPIFNOTEQ                      R15 R17 ; [+2]
       35 LOADB                            R16 0 +1
       36 LOADB                            R16 1
       37 JUMPIFEQKS                       R15 K5 ["partial"] ; [+152]
       39 JUMPIFNOT                        R16 ; [+150]
       40 GETUPVAL                         R21 0
       41 GETTABLEKS                       R21 R21 K6 ["allScopes"]
       43 MOVE                             R22 R14
       44 CALL                             R21 1 1
       45 GETIMPORT                        R22 K9 [table.create]
       47 LENGTH                           R23 R21
       48 CALL                             R22 1 1
       49 MOVE                             R18 R22
       50 MOVE                             R22 R21
       51 LOADNIL                          R23
       52 LOADNIL                          R24
       53 FORGPREP                         R22
       54 GETUPVAL                         R32 1
       55 GETTABLE                         R31 R32 R26
       56 ORK                              R30 R31 K10 ["open-cloud:"]
       57 MOVE                             R31 R26
       58 CONCAT                           R29 R30 R31
       59 FASTCALL2                        TABLE_INSERT R18 R29 ; [+4]
       61 MOVE                             R28 R18
       62 GETIMPORT                        R27 K12 [table.insert]
       64 CALL                             R27 2 0
       65 FORGLOOP                         R22 2 ; [-12]
       67 LOADNIL                          R19
       68 LOADNIL                          R20
       69 FORGPREP                         R18
       70 GETTABLE                         R23 R2 R22
       71 JUMPIF                           R23 ; [+2]
       72 LOADB                            R17 0
       73 JUMP                             ; [+3]
       74 FORGLOOP                         R18 2 ; [-5]
       76 LOADB                            R17 1
       77 JUMPIFNOT                        R17 ; [+112]
       78 JUMPIFNOT                        R3 ; [+11]
       79 GETTABLEKS                       R19 R14 K13 ["write"]
       81 GETTABLEN                        R18 R19 1
       82 GETUPVAL                         R19 0
       83 GETTABLEKS                       R19 R19 K14 ["NETWORK_CAPABILITY"]
       85 JUMPIFEQ                         R18 R19 ; [+2]
       87 LOADB                            R17 0 +1
       88 LOADB                            R17 1
       89 JUMPIF                           R17 ; [+100]
       90 GETUPVAL                         R20 0
       91 GETTABLEKS                       R20 R20 K6 ["allScopes"]
       93 MOVE                             R21 R14
       94 CALL                             R20 1 1
       95 GETIMPORT                        R21 K9 [table.create]
       97 LENGTH                           R22 R20
       98 CALL                             R21 1 1
       99 MOVE                             R17 R21
      100 MOVE                             R21 R20
      101 LOADNIL                          R22
      102 LOADNIL                          R23
      103 FORGPREP                         R21
      104 GETUPVAL                         R31 1
      105 GETTABLE                         R30 R31 R25
      106 ORK                              R29 R30 K10 ["open-cloud:"]
      107 MOVE                             R30 R25
      108 CONCAT                           R28 R29 R30
      109 FASTCALL2                        TABLE_INSERT R17 R28 ; [+4]
      111 MOVE                             R27 R17
      112 GETIMPORT                        R26 K12 [table.insert]
      114 CALL                             R26 2 0
      115 FORGLOOP                         R21 2 ; [-12]
      117 LOADNIL                          R18
      118 LOADNIL                          R19
      119 FORGPREP                         R17
      120 LOADNIL                          R22
      121 SETTABLE                         R22 R4 R21
      122 FORGLOOP                         R17 2 ; [-3]
      124 JUMPIFEQKS                       R15 K1 ["none"] ; [+32]
      126 GETTABLEKS                       R20 R14 K15 ["read"]
      128 GETIMPORT                        R21 K9 [table.create]
      130 LENGTH                           R22 R20
      131 CALL                             R21 1 1
      132 MOVE                             R17 R21
      133 MOVE                             R21 R20
      134 LOADNIL                          R22
      135 LOADNIL                          R23
      136 FORGPREP                         R21
      137 GETUPVAL                         R31 1
      138 GETTABLE                         R30 R31 R25
      139 ORK                              R29 R30 K10 ["open-cloud:"]
      140 MOVE                             R30 R25
      141 CONCAT                           R28 R29 R30
      142 FASTCALL2                        TABLE_INSERT R17 R28 ; [+4]
      144 MOVE                             R27 R17
      145 GETIMPORT                        R26 K12 [table.insert]
      147 CALL                             R26 2 0
      148 FORGLOOP                         R21 2 ; [-12]
      150 LOADNIL                          R18
      151 LOADNIL                          R19
      152 FORGPREP                         R17
      153 LOADB                            R22 1
      154 SETTABLE                         R22 R4 R21
      155 FORGLOOP                         R17 2 ; [-3]
      157 JUMPIFNOTEQKS                    R15 K16 ["rw"] ; [+32]
      159 GETTABLEKS                       R20 R14 K13 ["write"]
      161 GETIMPORT                        R21 K9 [table.create]
      163 LENGTH                           R22 R20
      164 CALL                             R21 1 1
      165 MOVE                             R17 R21
      166 MOVE                             R21 R20
      167 LOADNIL                          R22
      168 LOADNIL                          R23
      169 FORGPREP                         R21
      170 GETUPVAL                         R31 1
      171 GETTABLE                         R30 R31 R25
      172 ORK                              R29 R30 K10 ["open-cloud:"]
      173 MOVE                             R30 R25
      174 CONCAT                           R28 R29 R30
      175 FASTCALL2                        TABLE_INSERT R17 R28 ; [+4]
      177 MOVE                             R27 R17
      178 GETIMPORT                        R26 K12 [table.insert]
      180 CALL                             R26 2 0
      181 FORGLOOP                         R21 2 ; [-12]
      183 LOADNIL                          R18
      184 LOADNIL                          R19
      185 FORGPREP                         R17
      186 LOADB                            R22 1
      187 SETTABLE                         R22 R4 R21
      188 FORGLOOP                         R17 2 ; [-3]
      190 FORGLOOP                         R10 2 ; [-170]
      192 FORGLOOP                         R5 2 ; [-177]
      194 JUMPIFNOT                        R3 ; [+16]
      195 GETUPVAL                         R6 2
      196 GETTABLE                         R5 R2 R6
      197 JUMPIF                           R5 ; [+1]
      198 JUMP                             ; [+12]
      199 GETUPVAL                         R5 2
      200 LOADNIL                          R6
      201 SETTABLE                         R6 R4 R5
      202 GETIMPORT                        R5 K18 [next]
      204 MOVE                             R6 R4
      205 CALL                             R5 1 1
      206 JUMPIFEQKNIL                     R5 ; [+4]
      208 GETUPVAL                         R5 2
      209 LOADB                            R6 1
      210 SETTABLE                         R6 R4 R5
      211 NEWTABLE                         R5 0 0
      213 MOVE                             R6 R4
      214 LOADNIL                          R7
      215 LOADNIL                          R8
      216 FORGPREP                         R6
      217 FASTCALL2                        TABLE_INSERT R5 R9 ; [+5]
      219 MOVE                             R12 R5
      220 MOVE                             R13 R9
      221 GETIMPORT                        R11 K12 [table.insert]
      223 CALL                             R11 2 0
      224 FORGLOOP                         R6 1 ; [-8]
      226 GETIMPORT                        R6 K20 [table.sort]
      228 MOVE                             R7 R5
      229 CALL                             R6 1 0
      230 RETURN                           R5 1

PROTO_12:
        0 GETIMPORT                        R3 K2 [table.clone]
        2 MOVE                             R4 R0
        3 CALL                             R3 1 1
        4 JUMPIFNOT                        R2 ; [+16]
        5 GETUPVAL                         R5 0
        6 GETTABLE                         R4 R1 R5
        7 JUMPIF                           R4 ; [+1]
        8 JUMP                             ; [+12]
        9 GETUPVAL                         R4 0
       10 LOADNIL                          R5
       11 SETTABLE                         R5 R3 R4
       12 GETIMPORT                        R4 K4 [next]
       14 MOVE                             R5 R3
       15 CALL                             R4 1 1
       16 JUMPIFEQKNIL                     R4 ; [+4]
       18 GETUPVAL                         R4 0
       19 LOADB                            R5 1
       20 SETTABLE                         R5 R3 R4
       21 NEWTABLE                         R4 0 0
       23 MOVE                             R5 R3
       24 LOADNIL                          R6
       25 LOADNIL                          R7
       26 FORGPREP                         R5
       27 FASTCALL2                        TABLE_INSERT R4 R8 ; [+5]
       29 MOVE                             R11 R4
       30 MOVE                             R12 R8
       31 GETIMPORT                        R10 K6 [table.insert]
       33 CALL                             R10 2 0
       34 FORGLOOP                         R5 1 ; [-8]
       36 GETIMPORT                        R5 K8 [table.sort]
       38 MOVE                             R6 R4
       39 CALL                             R5 1 0
       40 RETURN                           R4 1

PROTO_13:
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

PROTO_14:
        0 JUMPIFNOT                        R3 ; [+5]
        1 GETUPVAL                         R6 0
        2 GETTABLE                         R5 R2 R6
        3 JUMPIFNOT                        R5 ; [+2]
        4 GETUPVAL                         R4 0
        5 JUMP                             ; [+1]
        6 LOADNIL                          R4
        7 NEWTABLE                         R5 0 0
        9 MOVE                             R6 R0
       10 LOADNIL                          R7
       11 LOADNIL                          R8
       12 FORGPREP                         R6
       13 LOADB                            R11 1
       14 SETTABLE                         R11 R5 R10
       15 FORGLOOP                         R6 2 ; [-3]
       17 MOVE                             R6 R5
       18 LOADNIL                          R7
       19 LOADNIL                          R8
       20 FORGPREP                         R6
       21 JUMPIFEQ                         R9 R4 ; [+5]
       23 GETTABLE                         R11 R1 R9
       24 JUMPIF                           R11 ; [+2]
       25 LOADB                            R11 0
       26 RETURN                           R11 1
       27 FORGLOOP                         R6 1 ; [-7]
       29 MOVE                             R6 R1
       30 LOADNIL                          R7
       31 LOADNIL                          R8
       32 FORGPREP                         R6
       33 JUMPIFEQ                         R9 R4 ; [+5]
       35 GETTABLE                         R11 R5 R9
       36 JUMPIF                           R11 ; [+2]
       37 LOADB                            R11 0
       38 RETURN                           R11 1
       39 FORGLOOP                         R6 1 ; [-7]
       41 LOADB                            R6 1
       42 RETURN                           R6 1

PROTO_15:
        0 GETTABLEKS                       R3 R0 K0 ["key"]
        2 GETTABLEKS                       R4 R1 K0 ["key"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_16:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 3
        4 GETUPVAL                         R6 0
        5 GETTABLEKS                       R6 R6 K0 ["ACCOUNT"]
        7 GETUPVAL                         R7 0
        8 GETTABLEKS                       R7 R7 K1 ["ASSETS"]
       10 GETUPVAL                         R8 0
       11 GETTABLEKS                       R8 R8 K2 ["UNIVERSE"]
       13 SETLIST                          R3 R6 3 [1]
       15 LOADNIL                          R4
       16 LOADNIL                          R5
       17 FORGPREP                         R3
       18 MOVE                             R8 R7
       19 LOADNIL                          R9
       20 LOADNIL                          R10
       21 FORGPREP                         R8
       22 GETUPVAL                         R16 0
       23 GETTABLEKS                       R16 R16 K3 ["allScopes"]
       25 MOVE                             R17 R12
       26 CALL                             R16 1 1
       27 GETIMPORT                        R17 K6 [table.create]
       29 LENGTH                           R18 R16
       30 CALL                             R17 1 1
       31 MOVE                             R13 R17
       32 MOVE                             R17 R16
       33 LOADNIL                          R18
       34 LOADNIL                          R19
       35 FORGPREP                         R17
       36 GETUPVAL                         R27 1
       37 GETTABLE                         R26 R27 R21
       38 ORK                              R25 R26 K7 ["open-cloud:"]
       39 MOVE                             R26 R21
       40 CONCAT                           R24 R25 R26
       41 FASTCALL2                        TABLE_INSERT R13 R24 ; [+4]
       43 MOVE                             R23 R13
       44 GETIMPORT                        R22 K9 [table.insert]
       46 CALL                             R22 2 0
       47 FORGLOOP                         R17 2 ; [-12]
       49 LOADNIL                          R14
       50 LOADNIL                          R15
       51 FORGPREP                         R13
       52 LOADB                            R18 1
       53 SETTABLE                         R18 R2 R17
       54 FORGLOOP                         R13 2 ; [-3]
       56 FORGLOOP                         R8 2 ; [-35]
       58 FORGLOOP                         R3 2 ; [-41]
       60 NEWTABLE                         R3 0 0
       62 NEWTABLE                         R4 0 0
       64 MOVE                             R5 R0
       65 LOADNIL                          R6
       66 LOADNIL                          R7
       67 FORGPREP                         R5
       68 GETTABLEKS                       R10 R9 K10 ["key"]
       70 GETTABLE                         R11 R2 R10
       71 JUMPIF                           R11 ; [+100]
       72 LOADN                            R13 1
       73 LOADN                            R14 11
       74 FASTCALL3                        STRING_SUB R10 R13 R14
       76 MOVE                             R12 R10
       77 GETIMPORT                        R11 K13 [string.sub]
       79 CALL                             R11 3 1
       80 JUMPIFNOTEQKS                    R11 K7 ["open-cloud:"] ; [+91]
       82 FASTCALL2K                       STRING_SUB R10 K14 ; [+5]
       84 MOVE                             R12 R10
       85 LOADK                            R13 K14 [12]
       86 GETIMPORT                        R11 K13 [string.sub]
       88 CALL                             R11 2 1
       89 GETIMPORT                        R12 K16 [string.match]
       91 MOVE                             R13 R11
       92 LOADK                            R14 K17 ["^(.+):([^:]+)$"]
       93 CALL                             R12 2 2
       94 JUMPIFNOT                        R12 ; [+77]
       95 JUMPIFNOT                        R13 ; [+76]
       96 GETTABLE                         R14 R4 R11
       97 JUMPIF                           R14 ; [+74]
       98 GETTABLE                         R14 R3 R12
       99 JUMPIF                           R14 ; [+32]
      100 DUPTABLE                         R15 K22 [{"key", "read", "write", "section", "title"}]
      101 JUMPIFNOT                        R1 ; [+6]
      102 LOADK                            R16 K23 ["other-account:%*"]
      103 MOVE                             R18 R12
      104 NAMECALL                         R16 R16 K24 ["format"]
      106 CALL                             R16 2 1
      107 JUMP                             ; [+5]
      108 LOADK                            R16 K25 ["other:%*"]
      109 MOVE                             R18 R12
      110 NAMECALL                         R16 R16 K24 ["format"]
      112 CALL                             R16 2 1
      113 SETTABLEKS                       R16 R15 K10 ["key"]
      115 NEWTABLE                         R16 0 0
      117 SETTABLEKS                       R16 R15 K18 ["read"]
      119 NEWTABLE                         R16 0 0
      121 SETTABLEKS                       R16 R15 K19 ["write"]
      123 GETUPVAL                         R16 0
      124 GETTABLEKS                       R16 R16 K26 ["OTHER_SECTION"]
      126 SETTABLEKS                       R16 R15 K20 ["section"]
      128 SETTABLEKS                       R12 R15 K21 ["title"]
      130 MOVE                             R14 R15
      131 SETTABLE                         R14 R3 R12
      132 GETTABLEKS                       R16 R9 K27 ["category"]
      134 JUMPIFNOT                        R16 ; [+8]
      135 JUMPIF                           R1 ; [+7]
      136 GETUPVAL                         R16 0
      137 GETTABLEKS                       R16 R16 K28 ["SECTION_BY_CATEGORY"]
      139 GETTABLEKS                       R17 R9 K27 ["category"]
      141 GETTABLE                         R15 R16 R17
      142 JUMP                             ; [+1]
      143 LOADNIL                          R15
      144 JUMPIFNOT                        R15 ; [+9]
      145 GETTABLEKS                       R16 R14 K20 ["section"]
      147 GETUPVAL                         R17 0
      148 GETTABLEKS                       R17 R17 K26 ["OTHER_SECTION"]
      150 JUMPIFNOTEQ                      R16 R17 ; [+3]
      152 SETTABLEKS                       R15 R14 K20 ["section"]
      154 GETUPVAL                         R19 2
      155 GETTABLE                         R18 R19 R13
      156 JUMPIFNOT                        R18 ; [+3]
      157 GETTABLEKS                       R17 R14 K18 ["read"]
      159 JUMP                             ; [+2]
      160 GETTABLEKS                       R17 R14 K19 ["write"]
      162 FASTCALL2                        TABLE_INSERT R17 R11 ; [+4]
      164 MOVE                             R18 R11
      165 GETIMPORT                        R16 K9 [table.insert]
      167 CALL                             R16 2 0
      168 GETTABLEKS                       R17 R9 K30 ["description"]
      170 ORK                              R16 R17 K29 [""]
      171 SETTABLE                         R16 R4 R11
      172 FORGLOOP                         R5 2 ; [-105]
      174 NEWTABLE                         R5 0 0
      176 MOVE                             R6 R3
      177 LOADNIL                          R7
      178 LOADNIL                          R8
      179 FORGPREP                         R6
      180 GETIMPORT                        R11 K32 [table.sort]
      182 GETTABLEKS                       R12 R10 K18 ["read"]
      184 CALL                             R11 1 0
      185 GETIMPORT                        R11 K32 [table.sort]
      187 GETTABLEKS                       R12 R10 K19 ["write"]
      189 CALL                             R11 1 0
      190 NEWTABLE                         R11 0 0
      192 GETUPVAL                         R12 0
      193 GETTABLEKS                       R12 R12 K3 ["allScopes"]
      195 MOVE                             R13 R10
      196 CALL                             R12 1 3
      197 FORGPREP                         R12
      198 GETTABLE                         R17 R4 R16
      199 JUMPIFEQKS                       R17 K29 [""] ; [+14]
      201 GETIMPORT                        R18 K34 [table.find]
      203 MOVE                             R19 R11
      204 MOVE                             R20 R17
      205 CALL                             R18 2 1
      206 JUMPIF                           R18 ; [+7]
      207 FASTCALL2                        TABLE_INSERT R11 R17 ; [+5]
      209 MOVE                             R19 R11
      210 MOVE                             R20 R17
      211 GETIMPORT                        R18 K9 [table.insert]
      213 CALL                             R18 2 0
      214 FORGLOOP                         R12 2 ; [-17]
      216 LENGTH                           R13 R11
      217 LOADN                            R14 0
      218 JUMPIFNOTLT                      R14 R13 ; [+7]
      220 GETIMPORT                        R12 K36 [table.concat]
      222 MOVE                             R13 R11
      223 LOADK                            R14 K37 [" · "]
      224 CALL                             R12 2 1
      225 JUMP                             ; [+1]
      226 LOADNIL                          R12
      227 SETTABLEKS                       R12 R10 K30 ["description"]
      229 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
      231 MOVE                             R13 R5
      232 MOVE                             R14 R10
      233 GETIMPORT                        R12 K9 [table.insert]
      235 CALL                             R12 2 0
      236 FORGLOOP                         R6 2 ; [-57]
      238 GETIMPORT                        R6 K32 [table.sort]
      240 MOVE                             R7 R5
      241 DUPCLOSURE                       R8 K38 [PROTO_15]
      242 CALL                             R6 2 0
      243 NEWTABLE                         R6 0 0
      245 MOVE                             R7 R0
      246 LOADNIL                          R8
      247 LOADNIL                          R9
      248 FORGPREP                         R7
      249 GETTABLEKS                       R12 R11 K10 ["key"]
      251 SETTABLE                         R11 R6 R12
      252 FORGLOOP                         R7 2 ; [-4]
      254 GETUPVAL                         R7 0
      255 GETTABLEKS                       R7 R7 K39 ["FEATURE_PERMISSIONS"]
      257 LOADNIL                          R8
      258 LOADNIL                          R9
      259 FORGPREP                         R7
      260 GETTABLEKS                       R13 R11 K19 ["write"]
      262 GETTABLEN                        R12 R13 1
      263 GETUPVAL                         R17 1
      264 GETTABLE                         R16 R17 R12
      265 ORK                              R15 R16 K7 ["open-cloud:"]
      266 MOVE                             R16 R12
      267 CONCAT                           R14 R15 R16
      268 GETTABLE                         R13 R6 R14
      269 JUMPIFNOT                        R13 ; [+65]
      270 GETIMPORT                        R14 K41 [table.clone]
      272 MOVE                             R15 R11
      273 CALL                             R14 1 1
      274 GETTABLEKS                       R16 R13 K30 ["description"]
      276 JUMPIFEQKS                       R16 K29 [""] ; [+4]
      278 GETTABLEKS                       R15 R13 K30 ["description"]
      280 JUMP                             ; [+1]
      281 LOADNIL                          R15
      282 SETTABLEKS                       R15 R14 K30 ["description"]
      284 GETIMPORT                        R17 K16 [string.match]
      286 MOVE                             R18 R12
      287 LOADK                            R19 K42 ["^(.+):[^:]+$"]
      288 CALL                             R17 2 1
      289 ORK                              R16 R17 K29 [""]
      290 GETTABLE                         R15 R3 R16
      291 JUMPIFNOT                        R15 ; [+18]
      292 GETTABLEKS                       R16 R15 K20 ["section"]
      294 SETTABLEKS                       R16 R14 K20 ["section"]
      296 GETIMPORT                        R19 K34 [table.find]
      298 MOVE                             R20 R5
      299 MOVE                             R21 R15
      300 CALL                             R19 2 1
      301 ADDK                             R18 R19 K43 [1]
      302 FASTCALL3                        TABLE_INSERT R5 R18 R14
      304 MOVE                             R17 R5
      305 MOVE                             R19 R14
      306 GETIMPORT                        R16 K9 [table.insert]
      308 CALL                             R16 3 0
      309 JUMP                             ; [+25]
      310 GETTABLEKS                       R17 R13 K27 ["category"]
      312 JUMPIFNOT                        R17 ; [+7]
      313 GETUPVAL                         R17 0
      314 GETTABLEKS                       R17 R17 K28 ["SECTION_BY_CATEGORY"]
      316 GETTABLEKS                       R18 R13 K27 ["category"]
      318 GETTABLE                         R16 R17 R18
      319 JUMP                             ; [+1]
      320 LOADNIL                          R16
      321 MOVE                             R17 R16
      322 JUMPIF                           R17 ; [+3]
      323 GETUPVAL                         R17 0
      324 GETTABLEKS                       R17 R17 K26 ["OTHER_SECTION"]
      326 SETTABLEKS                       R17 R14 K20 ["section"]
      328 FASTCALL2                        TABLE_INSERT R5 R14 ; [+5]
      330 MOVE                             R18 R5
      331 MOVE                             R19 R14
      332 GETIMPORT                        R17 K9 [table.insert]
      334 CALL                             R17 2 0
      335 FORGLOOP                         R7 2 ; [-76]
      337 RETURN                           R5 1

PROTO_17:
        0 NEWTABLE                         R7 0 0
        2 NEWTABLE                         R8 0 0
        4 GETTABLEKS                       R9 R0 K0 ["read"]
        6 LOADNIL                          R10
        7 LOADNIL                          R11
        8 FORGPREP                         R9
        9 GETUPVAL                         R17 0
       10 GETTABLE                         R16 R17 R13
       11 ORK                              R15 R16 K1 ["open-cloud:"]
       12 MOVE                             R16 R13
       13 CONCAT                           R14 R15 R16
       14 GETTABLE                         R15 R2 R14
       15 JUMPIFNOT                        R15 ; [+1]
       16 JUMP                             ; [+17]
       17 GETTABLE                         R15 R1 R14
       18 JUMPIFNOT                        R15 ; [+8]
       19 FASTCALL2                        TABLE_INSERT R7 R13 ; [+5]
       21 MOVE                             R16 R7
       22 MOVE                             R17 R13
       23 GETIMPORT                        R15 K4 [table.insert]
       25 CALL                             R15 2 0
       26 JUMP                             ; [+7]
       27 FASTCALL2                        TABLE_INSERT R8 R13 ; [+5]
       29 MOVE                             R16 R8
       30 MOVE                             R17 R13
       31 GETIMPORT                        R15 K4 [table.insert]
       33 CALL                             R15 2 0
       34 FORGLOOP                         R9 2 ; [-26]
       36 NEWTABLE                         R9 0 0
       38 NEWTABLE                         R10 0 0
       40 GETTABLEKS                       R11 R0 K5 ["write"]
       42 LOADNIL                          R12
       43 LOADNIL                          R13
       44 FORGPREP                         R11
       45 GETUPVAL                         R19 0
       46 GETTABLE                         R18 R19 R15
       47 ORK                              R17 R18 K1 ["open-cloud:"]
       48 MOVE                             R18 R15
       49 CONCAT                           R16 R17 R18
       50 GETTABLE                         R17 R2 R16
       51 JUMPIFNOT                        R17 ; [+1]
       52 JUMP                             ; [+17]
       53 GETTABLE                         R17 R1 R16
       54 JUMPIFNOT                        R17 ; [+8]
       55 FASTCALL2                        TABLE_INSERT R9 R15 ; [+5]
       57 MOVE                             R18 R9
       58 MOVE                             R19 R15
       59 GETIMPORT                        R17 K4 [table.insert]
       61 CALL                             R17 2 0
       62 JUMP                             ; [+7]
       63 FASTCALL2                        TABLE_INSERT R10 R15 ; [+5]
       65 MOVE                             R18 R10
       66 MOVE                             R19 R15
       67 GETIMPORT                        R17 K4 [table.insert]
       69 CALL                             R17 2 0
       70 FORGLOOP                         R11 2 ; [-26]
       72 LOADB                            R11 1
       73 LENGTH                           R12 R7
       74 LOADN                            R13 0
       75 JUMPIFLT                         R13 R12 ; [+7]
       77 LENGTH                           R12 R9
       78 LOADN                            R13 0
       79 JUMPIFLT                         R13 R12 ; [+2]
       81 LOADB                            R11 0 +1
       82 LOADB                            R11 1
       83 LOADB                            R12 1
       84 LENGTH                           R13 R8
       85 LOADN                            R14 0
       86 JUMPIFLT                         R14 R13 ; [+7]
       88 LENGTH                           R13 R10
       89 LOADN                            R14 0
       90 JUMPIFLT                         R14 R13 ; [+2]
       92 LOADB                            R12 0 +1
       93 LOADB                            R12 1
       94 JUMPIFNOT                        R11 ; [+19]
       95 JUMPIF                           R12 ; [+18]
       96 GETIMPORT                        R13 K7 [table.clone]
       98 MOVE                             R14 R0
       99 CALL                             R13 1 1
      100 SETTABLEKS                       R7 R13 K0 ["read"]
      102 SETTABLEKS                       R9 R13 K5 ["write"]
      104 SETTABLEKS                       R5 R13 K8 ["section"]
      106 FASTCALL2                        TABLE_INSERT R3 R13 ; [+5]
      108 MOVE                             R15 R3
      109 MOVE                             R16 R13
      110 GETIMPORT                        R14 K4 [table.insert]
      112 CALL                             R14 2 0
      113 RETURN                           R0 0
      114 JUMPIFNOT                        R12 ; [+19]
      115 JUMPIF                           R11 ; [+18]
      116 GETIMPORT                        R13 K7 [table.clone]
      118 MOVE                             R14 R0
      119 CALL                             R13 1 1
      120 SETTABLEKS                       R8 R13 K0 ["read"]
      122 SETTABLEKS                       R10 R13 K5 ["write"]
      124 SETTABLEKS                       R6 R13 K8 ["section"]
      126 FASTCALL2                        TABLE_INSERT R4 R13 ; [+5]
      128 MOVE                             R15 R4
      129 MOVE                             R16 R13
      130 GETIMPORT                        R14 K4 [table.insert]
      132 CALL                             R14 2 0
      133 RETURN                           R0 0
      134 JUMPIFNOT                        R11 ; [+55]
      135 JUMPIFNOT                        R12 ; [+54]
      136 DUPTABLE                         R15 K12 [{"key", "titleKey", "read", "write", "isNew", "section"}]
      137 LOADK                            R16 K13 ["account:%*"]
      138 GETTABLEKS                       R18 R0 K9 ["key"]
      140 NAMECALL                         R16 R16 K14 ["format"]
      142 CALL                             R16 2 1
      143 SETTABLEKS                       R16 R15 K9 ["key"]
      145 GETTABLEKS                       R16 R0 K9 ["key"]
      147 SETTABLEKS                       R16 R15 K10 ["titleKey"]
      149 SETTABLEKS                       R7 R15 K0 ["read"]
      151 SETTABLEKS                       R9 R15 K5 ["write"]
      153 GETTABLEKS                       R16 R0 K11 ["isNew"]
      155 SETTABLEKS                       R16 R15 K11 ["isNew"]
      157 SETTABLEKS                       R5 R15 K8 ["section"]
      159 FASTCALL2                        TABLE_INSERT R3 R15 ; [+4]
      161 MOVE                             R14 R3
      162 GETIMPORT                        R13 K4 [table.insert]
      164 CALL                             R13 2 0
      165 DUPTABLE                         R15 K12 [{"key", "titleKey", "read", "write", "isNew", "section"}]
      166 GETTABLEKS                       R16 R0 K9 ["key"]
      168 SETTABLEKS                       R16 R15 K9 ["key"]
      170 GETTABLEKS                       R16 R0 K9 ["key"]
      172 SETTABLEKS                       R16 R15 K10 ["titleKey"]
      174 SETTABLEKS                       R8 R15 K0 ["read"]
      176 SETTABLEKS                       R10 R15 K5 ["write"]
      178 GETTABLEKS                       R16 R0 K11 ["isNew"]
      180 SETTABLEKS                       R16 R15 K11 ["isNew"]
      182 SETTABLEKS                       R6 R15 K8 ["section"]
      184 FASTCALL2                        TABLE_INSERT R4 R15 ; [+4]
      186 MOVE                             R14 R4
      187 GETIMPORT                        R13 K4 [table.insert]
      189 CALL                             R13 2 0
      190 RETURN                           R0 0

PROTO_18:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 NEWTABLE                         R3 0 0
        6 NEWTABLE                         R4 0 0
        8 MOVE                             R5 R0
        9 LOADNIL                          R6
       10 LOADNIL                          R7
       11 FORGPREP                         R5
       12 GETTABLEKS                       R10 R9 K0 ["isHidden"]
       14 JUMPIFNOT                        R10 ; [+5]
       15 GETTABLEKS                       R10 R9 K1 ["key"]
       17 LOADB                            R11 1
       18 SETTABLE                         R11 R2 R10
       19 JUMP                             ; [+22]
       20 GETTABLEKS                       R10 R9 K2 ["isAccountOnly"]
       22 JUMPIFNOT                        R10 ; [+12]
       23 GETTABLEKS                       R10 R9 K1 ["key"]
       25 LOADB                            R11 1
       26 SETTABLE                         R11 R1 R10
       27 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       29 MOVE                             R11 R4
       30 MOVE                             R12 R9
       31 GETIMPORT                        R10 K5 [table.insert]
       33 CALL                             R10 2 0
       34 JUMP                             ; [+7]
       35 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       37 MOVE                             R11 R3
       38 MOVE                             R12 R9
       39 GETIMPORT                        R10 K5 [table.insert]
       41 CALL                             R10 2 0
       42 FORGLOOP                         R5 2 ; [-31]
       44 NEWTABLE                         R5 0 0
       46 NEWTABLE                         R6 0 0
       48 NEWTABLE                         R7 0 0
       50 NEWTABLE                         R8 0 0
       52 GETUPVAL                         R9 0
       53 GETTABLEKS                       R9 R9 K6 ["ACCOUNT"]
       55 LOADNIL                          R10
       56 LOADNIL                          R11
       57 FORGPREP                         R9
       58 GETUPVAL                         R14 1
       59 MOVE                             R15 R13
       60 MOVE                             R16 R1
       61 MOVE                             R17 R2
       62 MOVE                             R18 R5
       63 MOVE                             R19 R8
       64 GETTABLEKS                       R20 R13 K7 ["section"]
       66 JUMPIF                           R20 ; [+3]
       67 GETUPVAL                         R20 0
       68 GETTABLEKS                       R20 R20 K8 ["OTHER_SECTION"]
       70 GETUPVAL                         R21 0
       71 GETTABLEKS                       R21 R21 K8 ["OTHER_SECTION"]
       73 CALL                             R14 7 0
       74 FORGLOOP                         R9 2 ; [-17]
       76 GETUPVAL                         R9 0
       77 GETTABLEKS                       R9 R9 K9 ["ASSETS"]
       79 LOADNIL                          R10
       80 LOADNIL                          R11
       81 FORGPREP                         R9
       82 GETUPVAL                         R14 1
       83 MOVE                             R15 R13
       84 MOVE                             R16 R1
       85 MOVE                             R17 R2
       86 MOVE                             R18 R6
       87 MOVE                             R19 R8
       88 GETTABLEKS                       R20 R13 K7 ["section"]
       90 JUMPIF                           R20 ; [+3]
       91 GETUPVAL                         R20 0
       92 GETTABLEKS                       R20 R20 K8 ["OTHER_SECTION"]
       94 GETUPVAL                         R21 0
       95 GETTABLEKS                       R21 R21 K8 ["OTHER_SECTION"]
       97 CALL                             R14 7 0
       98 FORGLOOP                         R9 2 ; [-17]
      100 GETUPVAL                         R9 0
      101 GETTABLEKS                       R9 R9 K10 ["UNIVERSE"]
      103 LOADNIL                          R10
      104 LOADNIL                          R11
      105 FORGPREP                         R9
      106 GETUPVAL                         R14 1
      107 MOVE                             R15 R13
      108 MOVE                             R16 R1
      109 MOVE                             R17 R2
      110 MOVE                             R18 R7
      111 MOVE                             R19 R8
      112 GETUPVAL                         R20 0
      113 GETTABLEKS                       R20 R20 K8 ["OTHER_SECTION"]
      115 GETTABLEKS                       R21 R13 K7 ["section"]
      117 JUMPIF                           R21 ; [+3]
      118 GETUPVAL                         R21 0
      119 GETTABLEKS                       R21 R21 K8 ["OTHER_SECTION"]
      121 CALL                             R14 7 0
      122 FORGLOOP                         R9 2 ; [-17]
      124 GETUPVAL                         R9 2
      125 MOVE                             R10 R4
      126 LOADB                            R11 1
      127 CALL                             R9 2 3
      128 FORGPREP                         R9
      129 FASTCALL2                        TABLE_INSERT R7 R13 ; [+5]
      131 MOVE                             R15 R7
      132 MOVE                             R16 R13
      133 GETIMPORT                        R14 K5 [table.insert]
      135 CALL                             R14 2 0
      136 FORGLOOP                         R9 2 ; [-8]
      138 GETUPVAL                         R9 2
      139 MOVE                             R10 R3
      140 CALL                             R9 1 3
      141 FORGPREP                         R9
      142 FASTCALL2                        TABLE_INSERT R8 R13 ; [+5]
      144 MOVE                             R15 R8
      145 MOVE                             R16 R13
      146 GETIMPORT                        R14 K5 [table.insert]
      148 CALL                             R14 2 0
      149 FORGLOOP                         R9 2 ; [-8]
      151 NEWTABLE                         R9 0 0
      153 MOVE                             R10 R0
      154 LOADNIL                          R11
      155 LOADNIL                          R12
      156 FORGPREP                         R10
      157 GETTABLEKS                       R15 R14 K1 ["key"]
      159 LOADB                            R16 1
      160 SETTABLE                         R16 R9 R15
      161 FORGLOOP                         R10 2 ; [-5]
      163 GETIMPORT                        R10 K12 [table.clone]
      165 MOVE                             R11 R1
      166 CALL                             R10 1 1
      167 MOVE                             R11 R8
      168 LOADNIL                          R12
      169 LOADNIL                          R13
      170 FORGPREP                         R11
      171 GETUPVAL                         R20 0
      172 GETTABLEKS                       R20 R20 K13 ["allScopes"]
      174 MOVE                             R21 R15
      175 CALL                             R20 1 1
      176 GETIMPORT                        R21 K15 [table.create]
      178 LENGTH                           R22 R20
      179 CALL                             R21 1 1
      180 MOVE                             R17 R21
      181 MOVE                             R21 R20
      182 LOADNIL                          R22
      183 LOADNIL                          R23
      184 FORGPREP                         R21
      185 GETUPVAL                         R31 3
      186 GETTABLE                         R30 R31 R25
      187 ORK                              R29 R30 K16 ["open-cloud:"]
      188 MOVE                             R30 R25
      189 CONCAT                           R28 R29 R30
      190 FASTCALL2                        TABLE_INSERT R17 R28 ; [+4]
      192 MOVE                             R27 R17
      193 GETIMPORT                        R26 K5 [table.insert]
      195 CALL                             R26 2 0
      196 FORGLOOP                         R21 2 ; [-12]
      198 LOADNIL                          R18
      199 LOADNIL                          R19
      200 FORGPREP                         R17
      201 GETTABLE                         R22 R9 R21
      202 JUMPIF                           R22 ; [+2]
      203 LOADB                            R16 0
      204 JUMP                             ; [+3]
      205 FORGLOOP                         R17 2 ; [-5]
      207 LOADB                            R16 1
      208 JUMPIFNOT                        R16 ; [+34]
      209 GETUPVAL                         R19 0
      210 GETTABLEKS                       R19 R19 K13 ["allScopes"]
      212 MOVE                             R20 R15
      213 CALL                             R19 1 1
      214 GETIMPORT                        R20 K15 [table.create]
      216 LENGTH                           R21 R19
      217 CALL                             R20 1 1
      218 MOVE                             R16 R20
      219 MOVE                             R20 R19
      220 LOADNIL                          R21
      221 LOADNIL                          R22
      222 FORGPREP                         R20
      223 GETUPVAL                         R30 3
      224 GETTABLE                         R29 R30 R24
      225 ORK                              R28 R29 K16 ["open-cloud:"]
      226 MOVE                             R29 R24
      227 CONCAT                           R27 R28 R29
      228 FASTCALL2                        TABLE_INSERT R16 R27 ; [+4]
      230 MOVE                             R26 R16
      231 GETIMPORT                        R25 K5 [table.insert]
      233 CALL                             R25 2 0
      234 FORGLOOP                         R20 2 ; [-12]
      236 LOADNIL                          R17
      237 LOADNIL                          R18
      238 FORGPREP                         R16
      239 LOADNIL                          R21
      240 SETTABLE                         R21 R10 R20
      241 FORGLOOP                         R16 2 ; [-3]
      243 FORGLOOP                         R11 2 ; [-73]
      245 DUPTABLE                         R11 K22 [{"account", "assets", "accountOther", "universe", "accountLevelKeys"}]
      246 SETTABLEKS                       R5 R11 K17 ["account"]
      248 SETTABLEKS                       R6 R11 K18 ["assets"]
      250 SETTABLEKS                       R7 R11 K19 ["accountOther"]
      252 SETTABLEKS                       R8 R11 K20 ["universe"]
      254 SETTABLEKS                       R10 R11 K21 ["accountLevelKeys"]
      256 RETURN                           R11 1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 JUMPIFNOTEQ                      R5 R0 ; [+2]
        6 RETURN                           R4 1
        7 FORGLOOP                         R1 2 ; [-4]
        9 LOADNIL                          R1
       10 RETURN                           R1 1

PROTO_20:
        0 JUMPIFNOT                        R4 ; [+3]
        1 GETUPVAL                         R6 0
        2 GETTABLE                         R5 R2 R6
        3 JUMPIF                           R5 ; [+12]
        4 GETUPVAL                         R6 1
        5 LOADNIL                          R7
        6 LOADNIL                          R8
        7 FORGPREP                         R6
        8 JUMPIFNOTEQ                      R10 R0 ; [+3]
       10 MOVE                             R5 R9
       11 RETURN                           R5 1
       12 FORGLOOP                         R6 2 ; [-5]
       14 LOADNIL                          R5
       15 RETURN                           R5 1
       16 GETUPVAL                         R5 2
       17 GETTABLEKS                       R5 R5 K0 ["LEVELS"]
       19 LOADNIL                          R6
       20 LOADNIL                          R7
       21 FORGPREP                         R5
       22 GETTABLE                         R10 R3 R9
       23 LOADB                            R11 1
       24 MOVE                             R12 R2
       25 LOADNIL                          R13
       26 LOADNIL                          R14
       27 FORGPREP                         R12
       28 GETUPVAL                         R17 0
       29 JUMPIFEQ                         R15 R17 ; [+15]
       31 GETTABLE                         R18 R1 R15
       32 JUMPIFEQKB                       R18 TRUE ; [+2]
       34 LOADB                            R17 0 +1
       35 LOADB                            R17 1
       36 GETTABLE                         R19 R10 R15
       37 JUMPIFEQKB                       R19 TRUE ; [+2]
       39 LOADB                            R18 0 +1
       40 LOADB                            R18 1
       41 JUMPIFEQ                         R17 R18 ; [+3]
       43 LOADB                            R11 0
       44 JUMP                             ; [+2]
       45 FORGLOOP                         R12 1 ; [-18]
       47 JUMPIFNOT                        R11 ; [+1]
       48 RETURN                           R9 1
       49 FORGLOOP                         R5 2 ; [-28]
       51 LOADNIL                          R5
       52 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["PermissionCatalog"]
        9 CALL                             R0 1 1
       10 DUPTABLE                         R1 K11 [{["readonly"] = "safe", ["balanced"] = "balanced", ["permissive"] = "full-access"}]
       11 NEWTABLE                         R2 1 0
       13 GETTABLEKS                       R3 R0 K12 ["NETWORK_CAPABILITY"]
       15 LOADK                            R4 K13 ["script-capability:"]
       16 SETTABLE                         R4 R2 R3
       17 GETTABLEKS                       R3 R0 K14 ["FEATURE_PERMISSIONS"]
       19 LOADNIL                          R4
       20 LOADNIL                          R5
       21 FORGPREP                         R3
       22 GETTABLEKS                       R9 R7 K15 ["write"]
       24 GETTABLEN                        R8 R9 1
       25 LOADK                            R9 K16 ["feature-permission:"]
       26 SETTABLE                         R9 R2 R8
       27 FORGLOOP                         R3 2 ; [-6]
       29 DUPCLOSURE                       R3 K17 [PROTO_0]
       30 CAPTURE                          VAL R2
       31 GETTABLEKS                       R5 R0 K12 ["NETWORK_CAPABILITY"]
       33 GETTABLE                         R7 R2 R5
       34 ORK                              R6 R7 K18 ["open-cloud:"]
       35 MOVE                             R7 R5
       36 CONCAT                           R4 R6 R7
       37 DUPCLOSURE                       R5 K19 [PROTO_1]
       38 CAPTURE                          VAL R2
       39 DUPCLOSURE                       R6 K20 [PROTO_2]
       40 CAPTURE                          VAL R0
       41 DUPCLOSURE                       R7 K21 [PROTO_3]
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R2
       44 DUPCLOSURE                       R8 K22 [PROTO_4]
       45 DUPCLOSURE                       R9 K23 [PROTO_5]
       46 DUPCLOSURE                       R10 K24 [PROTO_6]
       47 CAPTURE                          VAL R0
       48 CAPTURE                          VAL R2
       49 DUPCLOSURE                       R11 K25 [PROTO_7]
       50 CAPTURE                          VAL R2
       51 DUPCLOSURE                       R12 K26 [PROTO_8]
       52 CAPTURE                          VAL R2
       53 DUPCLOSURE                       R13 K27 [PROTO_9]
       54 CAPTURE                          VAL R12
       55 DUPCLOSURE                       R14 K28 [PROTO_10]
       56 CAPTURE                          VAL R4
       57 DUPCLOSURE                       R15 K29 [PROTO_11]
       58 CAPTURE                          VAL R0
       59 CAPTURE                          VAL R2
       60 CAPTURE                          VAL R4
       61 DUPCLOSURE                       R16 K30 [PROTO_12]
       62 CAPTURE                          VAL R4
       63 DUPCLOSURE                       R17 K31 [PROTO_13]
       64 DUPCLOSURE                       R18 K32 [PROTO_14]
       65 CAPTURE                          VAL R4
       66 DUPTABLE                         R19 K37 [{["read"] = True, ["list"] = True, ["get"] = True}]
       67 DUPCLOSURE                       R20 K38 [PROTO_16]
       68 CAPTURE                          VAL R0
       69 CAPTURE                          VAL R2
       70 CAPTURE                          VAL R19
       71 DUPCLOSURE                       R21 K39 [PROTO_17]
       72 CAPTURE                          VAL R2
       73 DUPCLOSURE                       R22 K40 [PROTO_18]
       74 CAPTURE                          VAL R0
       75 CAPTURE                          VAL R21
       76 CAPTURE                          VAL R20
       77 CAPTURE                          VAL R2
       78 DUPCLOSURE                       R23 K41 [PROTO_19]
       79 CAPTURE                          VAL R1
       80 DUPCLOSURE                       R24 K42 [PROTO_20]
       81 CAPTURE                          VAL R4
       82 CAPTURE                          VAL R1
       83 CAPTURE                          VAL R0
       84 DUPTABLE                         R25 K59 [{"PRESET_IDS", "NETWORK_KEY", "keyOf", "rowKeys", "setOf", "sorted", "isAvailable", "valuesOf", "grantKeys", "presetKeys", "sameKeys", "sameGrant", "uncataloguedItems", "placeRows", "levelOf", "storedLevel"}]
       85 SETTABLEKS                       R1 R25 K43 ["PRESET_IDS"]
       87 SETTABLEKS                       R4 R25 K44 ["NETWORK_KEY"]
       89 SETTABLEKS                       R3 R25 K45 ["keyOf"]
       91 SETTABLEKS                       R7 R25 K46 ["rowKeys"]
       93 SETTABLEKS                       R8 R25 K47 ["setOf"]
       95 SETTABLEKS                       R9 R25 K48 ["sorted"]
       97 SETTABLEKS                       R10 R25 K49 ["isAvailable"]
       99 SETTABLEKS                       R13 R25 K50 ["valuesOf"]
      101 SETTABLEKS                       R15 R25 K51 ["grantKeys"]
      103 SETTABLEKS                       R16 R25 K52 ["presetKeys"]
      105 SETTABLEKS                       R17 R25 K53 ["sameKeys"]
      107 SETTABLEKS                       R18 R25 K54 ["sameGrant"]
      109 SETTABLEKS                       R20 R25 K55 ["uncataloguedItems"]
      111 SETTABLEKS                       R22 R25 K56 ["placeRows"]
      113 SETTABLEKS                       R23 R25 K57 ["levelOf"]
      115 SETTABLEKS                       R24 R25 K58 ["storedLevel"]
      117 RETURN                           R25 1
