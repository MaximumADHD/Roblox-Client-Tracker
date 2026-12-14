PROTO_0:
        0 GETTABLEKS                       R4 R0 K0 ["success"]
        2 NOT                              R3 R4
        3 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        5 LOADK                            R4 K1 ["throwError should only be called with failed results"]
        6 GETIMPORT                        R2 K3 [assert]
        8 CALL                             R2 2 0
        9 JUMPIFNOT                        R1 ; [+6]
       10 LOADK                            R2 K4 ["Operation %* failed"]
       11 MOVE                             R4 R1
       12 NAMECALL                         R2 R2 K5 ["format"]
       14 CALL                             R2 2 1
       15 JUMP                             ; [+1]
       16 LOADK                            R2 K6 ["Operation failed"]
       17 GETTABLEKS                       R3 R0 K7 ["errorDetails"]
       19 FASTCALL1                        TYPEOF R3 ; [+3]
       20 MOVE                             R5 R3
       21 GETIMPORT                        R4 K9 [typeof]
       23 CALL                             R4 1 1
       24 JUMPIFNOTEQKS                    R4 K10 ["table"] ; [+9]
       26 GETTABLEKS                       R5 R3 K11 ["kind"]
       28 FASTCALL1                        TYPEOF R5 ; [+2]
       29 GETIMPORT                        R4 K9 [typeof]
       31 CALL                             R4 1 1
       32 JUMPIFEQKS                       R4 K12 ["string"] ; [+10]
       34 GETIMPORT                        R4 K14 [error]
       36 LOADK                            R5 K15 ["%* with unknown HTTP error"]
       37 MOVE                             R7 R2
       38 NAMECALL                         R5 R5 K5 ["format"]
       40 CALL                             R5 2 1
       41 LOADN                            R6 0
       42 CALL                             R4 2 0
       43 GETTABLEKS                       R4 R3 K11 ["kind"]
       45 JUMPIFNOTEQKS                    R4 K16 ["HttpStatusCode"] ; [+15]
       47 GETTABLEKS                       R5 R3 K18 ["statusMessage"]
       49 ORK                              R4 R5 K17 ["Unknown"]
       50 GETIMPORT                        R5 K14 [error]
       52 LOADK                            R6 K19 ["%*: %*"]
       53 MOVE                             R8 R2
       54 MOVE                             R9 R4
       55 NAMECALL                         R6 R6 K5 ["format"]
       57 CALL                             R6 3 1
       58 LOADN                            R7 0
       59 CALL                             R5 2 0
       60 JUMP                             ; [+47]
       61 GETTABLEKS                       R4 R3 K11 ["kind"]
       63 JUMPIFEQKS                       R4 K20 ["Validation"] ; [+5]
       65 GETTABLEKS                       R4 R3 K11 ["kind"]
       67 JUMPIFNOTEQKS                    R4 K21 ["InvalidRequest"] ; [+23]
       69 GETTABLEKS                       R5 R3 K22 ["validationErrors"]
       71 JUMPIFNOT                        R5 ; [+7]
       72 GETIMPORT                        R4 K24 [table.concat]
       74 GETTABLEKS                       R5 R3 K22 ["validationErrors"]
       76 LOADK                            R6 K25 [", "]
       77 CALL                             R4 2 1
       78 JUMPIF                           R4 ; [+1]
       79 LOADK                            R4 K17 ["Unknown"]
       80 GETIMPORT                        R5 K14 [error]
       82 LOADK                            R6 K26 ["%* with validation error (%*)"]
       83 MOVE                             R8 R2
       84 MOVE                             R9 R4
       85 NAMECALL                         R6 R6 K5 ["format"]
       87 CALL                             R6 3 1
       88 LOADN                            R7 0
       89 CALL                             R5 2 0
       90 JUMP                             ; [+17]
       91 GETTABLEKS                       R4 R3 K11 ["kind"]
       93 JUMPIFNOTEQKS                    R4 K27 ["Network"] ; [+14]
       95 GETTABLEKS                       R5 R3 K28 ["networkError"]
       97 ORK                              R4 R5 K17 ["Unknown"]
       98 GETIMPORT                        R5 K14 [error]
      100 LOADK                            R6 K29 ["%* with network error (%*)"]
      101 MOVE                             R8 R2
      102 MOVE                             R9 R4
      103 NAMECALL                         R6 R6 K5 ["format"]
      105 CALL                             R6 3 1
      106 LOADN                            R7 0
      107 CALL                             R5 2 0
      108 GETIMPORT                        R4 K14 [error]
      110 LOADK                            R5 K15 ["%* with unknown HTTP error"]
      111 MOVE                             R7 R2
      112 NAMECALL                         R5 R5 K5 ["format"]
      114 CALL                             R5 2 1
      115 LOADN                            R6 0
      116 CALL                             R4 2 0
      117 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R2 K2 [task.wait]
        2 GETUPVAL                         R4 0
        3 DIVK                             R3 R4 K3 [1000]
        4 CALL                             R2 1 0
        5 MOVE                             R2 R1
        6 LOADK                            R3 K4 ["Operation timed out"]
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R0 K2 [table.create]
        2 LOADN                            R1 2
        3 CALL                             R0 1 1
        4 MOVE                             R2 R0
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K3 ["new"]
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          UPVAL U1
       10 CALL                             R3 1 -1
       11 FASTCALL                         TABLE_INSERT ; [+2]
       12 GETIMPORT                        R1 K5 [table.insert]
       14 CALL                             R1 -1 0
       15 GETUPVAL                         R1 2
       16 JUMPIFNOT                        R1 ; [+11]
       17 MOVE                             R2 R0
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K3 ["new"]
       21 NEWCLOSURE                       R4 P1
       22 CAPTURE                          UPVAL U2
       23 CALL                             R3 1 -1
       24 FASTCALL                         TABLE_INSERT ; [+2]
       25 GETIMPORT                        R1 K5 [table.insert]
       27 CALL                             R1 -1 0
       28 GETUPVAL                         R1 0
       29 GETTABLEKS                       R1 R1 K6 ["race"]
       31 MOVE                             R2 R0
       32 CALL                             R1 1 -1
       33 RETURN                           R1 -1

PROTO_5:
        0 GETTABLEKS                       R3 R1 K1 ["timeoutMs"]
        2 ORK                              R2 R3 K0 []
        3 GETTABLEKS                       R4 R1 K3 ["retryCount"]
        5 ORK                              R3 R4 K2 [0]
        6 NEWCLOSURE                       R4 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          VAL R0
        9 CAPTURE                          VAL R2
       10 LOADNIL                          R5
       11 LOADN                            R7 1
       12 ADD                              R6 R7 R3
       13 LOADN                            R7 0
       14 JUMPIFNOTLT                      R7 R6 ; [+48]
       16 NEWTABLE                         R7 0 1
       18 MOVE                             R8 R4
       19 CALL                             R8 0 1
       20 NAMECALL                         R8 R8 K4 ["await"]
       22 CALL                             R8 1 -1
       23 SETLIST                          R7 R8 -1 [1]
       25 MOVE                             R5 R7
       26 GETTABLEN                        R7 R5 1
       27 JUMPIF                           R7 ; [+35]
       28 SUBK                             R6 R6 K5 [1]
       29 LOADN                            R7 0
       30 JUMPIFNOTLT                      R7 R6 ; [+31]
       32 GETTABLEKS                       R8 R1 K6 ["useExponentialBackoff"]
       34 JUMPIFNOT                        R8 ; [+8]
       35 LOADN                            R8 2
       36 SUB                              R9 R3 R6
       37 FASTCALL2                        MATH_POW R8 R9 ; [+3]
       39 GETIMPORT                        R7 K9 [math.pow]
       41 CALL                             R7 2 1
       42 JUMP                             ; [+3]
       43 GETTABLEKS                       R8 R1 K10 ["retryIntervalSeconds"]
       45 ORK                              R7 R8 K5 [1]
       46 GETTABLEKS                       R8 R1 K11 ["maxRetryTimeSeconds"]
       48 JUMPIFNOT                        R8 ; [+9]
       49 GETTABLEKS                       R10 R1 K11 ["maxRetryTimeSeconds"]
       51 FASTCALL2                        MATH_MIN R7 R10 ; [+4]
       53 MOVE                             R9 R7
       54 GETIMPORT                        R8 K13 [math.min]
       56 CALL                             R8 2 1
       57 MOVE                             R7 R8
       58 GETIMPORT                        R8 K16 [task.wait]
       60 MOVE                             R9 R7
       61 CALL                             R8 1 0
       62 JUMPBACK                         ; [-50]
       63 GETTABLEN                        R7 R5 1
       64 JUMPIF                           R7 ; [+13]
       65 DUPTABLE                         R7 K20 [{["success"] = False, ["errorDetails"]}]
       66 DUPTABLE                         R8 K24 [{["kind"] = "Network", ["networkError"]}]
       67 LOADK                            R9 K25 ["Operation failed after %* attempt(s). Last error: %*"]
       68 ADDK                             R11 R3 K5 [1]
       69 GETTABLEN                        R12 R5 2
       70 NAMECALL                         R9 R9 K26 ["format"]
       72 CALL                             R9 3 1
       73 SETTABLEKS                       R9 R8 K23 ["networkError"]
       75 SETTABLEKS                       R8 R7 K19 ["errorDetails"]
       77 RETURN                           R7 1
       78 GETIMPORT                        R7 K28 [select]
       80 LOADN                            R8 2
       81 FASTCALL1                        TABLE_UNPACK R5 ; [+3]
       82 MOVE                             R10 R5
       83 GETIMPORT                        R9 K31 [table.unpack]
       85 CALL                             R9 1 -1
       86 CALL                             R7 -1 -1
       87 RETURN                           R7 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["JSONDecode"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_7:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIF                           R1 ; [+3]
        8 NEWTABLE                         R3 0 0
       10 RETURN                           R3 1
       11 RETURN                           R2 1

PROTO_8:
        0 LOADNIL                          R2
        1 JUMPIFNOT                        R0 ; [+25]
        2 NEWTABLE                         R3 0 0
        4 GETTABLEKS                       R4 R0 K0 ["fromResponse"]
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          VAL R1
        9 FASTPCALL                        pcall 1 ; [+2]
       10 GETIMPORT                        R6 K2 [pcall]
       12 CALL                             R6 1 2
       13 JUMPIF                           R6 ; [+3]
       14 NEWTABLE                         R5 0 0
       16 JUMP                             ; [+1]
       17 MOVE                             R5 R7
       18 MOVE                             R6 R3
       19 LOADK                            R7 K3 [""]
       20 CALL                             R4 3 1
       21 MOVE                             R2 R4
       22 LENGTH                           R4 R3
       23 LOADN                            R5 0
       24 JUMPIFNOTLT                      R5 R4 ; [+2]
       26 RETURN                           R0 0
       27 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["body"]
        4 NAMECALL                         R0 R0 K1 ["JSONDecode"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_10:
        0 GETTABLEKS                       R1 R0 K0 ["success"]
        2 JUMPIFNOT                        R1 ; [+2]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 GETTABLEKS                       R1 R0 K1 ["errorDetails"]
        7 FASTCALL1                        TYPEOF R1 ; [+3]
        8 MOVE                             R3 R1
        9 GETIMPORT                        R2 K3 [typeof]
       11 CALL                             R2 1 1
       12 JUMPIFNOTEQKS                    R2 K4 ["table"] ; [+13]
       14 GETTABLEKS                       R2 R1 K5 ["kind"]
       16 JUMPIFNOTEQKS                    R2 K6 ["Validation"] ; [+9]
       18 GETTABLEKS                       R3 R1 K7 ["body"]
       20 FASTCALL1                        TYPEOF R3 ; [+2]
       21 GETIMPORT                        R2 K3 [typeof]
       23 CALL                             R2 1 1
       24 JUMPIFEQKS                       R2 K8 ["string"] ; [+3]
       26 LOADNIL                          R2
       27 RETURN                           R2 1
       28 NEWCLOSURE                       R3 P0
       29 CAPTURE                          UPVAL U0
       30 CAPTURE                          VAL R1
       31 FASTPCALL                        pcall 1 ; [+2]
       32 GETIMPORT                        R2 K10 [pcall]
       34 CALL                             R2 1 2
       35 JUMPIFNOT                        R2 ; [+7]
       36 FASTCALL1                        TYPEOF R3 ; [+3]
       37 MOVE                             R5 R3
       38 GETIMPORT                        R4 K3 [typeof]
       40 CALL                             R4 1 1
       41 JUMPIFEQKS                       R4 K4 ["table"] ; [+3]
       43 LOADNIL                          R4
       44 RETURN                           R4 1
       45 RETURN                           R3 1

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
       17 GETTABLEKS                       R3 R3 K11 ["HttpWrapper"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["Promise"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["StudioOpenApi"]
       33 CALL                             R4 1 1
       34 DUPCLOSURE                       R5 K14 [PROTO_0]
       35 DUPCLOSURE                       R6 K15 [PROTO_5]
       36 CAPTURE                          VAL R3
       37 DUPCLOSURE                       R7 K16 [PROTO_7]
       38 CAPTURE                          VAL R1
       39 DUPCLOSURE                       R8 K17 [PROTO_8]
       40 CAPTURE                          VAL R1
       41 DUPCLOSURE                       R9 K18 [PROTO_10]
       42 CAPTURE                          VAL R1
       43 DUPTABLE                         R10 K23 [{"throwError", "callWithOptions", "parseResponseModel", "decodeValidationFailureBody"}]
       44 SETTABLEKS                       R5 R10 K19 ["throwError"]
       46 SETTABLEKS                       R6 R10 K20 ["callWithOptions"]
       48 SETTABLEKS                       R8 R10 K21 ["parseResponseModel"]
       50 SETTABLEKS                       R9 R10 K22 ["decodeValidationFailureBody"]
       52 RETURN                           R10 1
