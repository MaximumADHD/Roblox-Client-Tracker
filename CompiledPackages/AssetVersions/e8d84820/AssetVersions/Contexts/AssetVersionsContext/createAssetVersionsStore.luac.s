PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["kind"]
        2 JUMPIFNOTEQKS                    R1 K1 ["Network"] ; [+3]
        4 LOADB                            R1 1
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K0 ["kind"]
        8 JUMPIFNOTEQKS                    R1 K2 ["HttpStatusCode"] ; [+15]
       10 GETTABLEKS                       R1 R0 K3 ["statusCode"]
       12 LOADB                            R2 1
       13 JUMPIFEQKN                       R1 K4 [408] ; [+9]
       15 LOADB                            R2 1
       16 JUMPIFEQKN                       R1 K5 [429] ; [+6]
       18 LOADN                            R3 500
       19 JUMPIFLE                         R3 R1 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 RETURN                           R2 1
       24 LOADB                            R1 0
       25 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R3 R0 K0 ["number"]
        2 GETTABLEKS                       R4 R1 K0 ["number"]
        4 JUMPIFLT                         R4 R3 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_2:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R7 R6 K0 ["number"]
        8 SETTABLE                         R6 R1 R7
        9 FORGLOOP                         R2 2 ; [-4]
       11 NEWTABLE                         R2 0 0
       13 MOVE                             R3 R1
       14 LOADNIL                          R4
       15 LOADNIL                          R5
       16 FORGPREP                         R3
       17 GETTABLEKS                       R8 R7 K1 ["moderationState"]
       19 JUMPIFEQKS                       R8 K2 ["Rejected"] ; [+13]
       21 MOVE                             R9 R2
       22 GETIMPORT                        R10 K5 [table.freeze]
       24 GETIMPORT                        R11 K7 [table.clone]
       26 MOVE                             R12 R7
       27 CALL                             R11 1 -1
       28 CALL                             R10 -1 -1
       29 FASTCALL                         TABLE_INSERT ; [+2]
       30 GETIMPORT                        R8 K9 [table.insert]
       32 CALL                             R8 -1 0
       33 FORGLOOP                         R3 2 ; [-17]
       35 GETIMPORT                        R3 K11 [table.sort]
       37 MOVE                             R4 R2
       38 DUPCLOSURE                       R5 K12 [PROTO_1]
       39 CALL                             R3 2 0
       40 RETURN                           R2 1

PROTO_3:
        0 LENGTH                           R2 R0
        1 LENGTH                           R3 R1
        2 JUMPIFEQ                         R2 R3 ; [+3]
        4 LOADB                            R2 0
        5 RETURN                           R2 1
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETTABLE                         R7 R1 R5
       11 GETTABLEKS                       R8 R6 K0 ["number"]
       13 GETTABLEKS                       R9 R7 K0 ["number"]
       15 JUMPIFNOTEQ                      R8 R9 ; [+7]
       17 GETTABLEKS                       R8 R6 K1 ["moderationState"]
       19 GETTABLEKS                       R9 R7 K1 ["moderationState"]
       21 JUMPIFEQ                         R8 R9 ; [+3]
       23 LOADB                            R8 0
       24 RETURN                           R8 1
       25 FORGLOOP                         R2 2 ; [-16]
       27 LOADB                            R2 1
       28 RETURN                           R2 1

PROTO_4:
        0 DUPTABLE                         R1 K3 [{[1] = "ok", ["versions"]}]
        1 GETIMPORT                        R2 K6 [table.freeze]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 SETTABLEKS                       R2 R1 K2 ["versions"]
        7 GETIMPORT                        R2 K6 [table.freeze]
        9 MOVE                             R3 R1
       10 CALL                             R2 1 -1
       11 RETURN                           R2 -1

PROTO_5:
        0 DUPTABLE                         R1 K2 [{[1] = "error", ["error"]}]
        1 GETIMPORT                        R2 K5 [table.freeze]
        3 GETIMPORT                        R3 K7 [table.clone]
        5 MOVE                             R4 R0
        6 CALL                             R3 1 -1
        7 CALL                             R2 -1 1
        8 SETTABLEKS                       R2 R1 K1 ["error"]
       10 GETIMPORT                        R2 K5 [table.freeze]
       12 MOVE                             R3 R1
       13 CALL                             R2 1 -1
       14 RETURN                           R2 -1

PROTO_6:
        0 GETIMPORT                        R2 K2 [task.delay]
        2 MOVE                             R3 R0
        3 MOVE                             R4 R1
        4 CALL                             R2 2 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+10]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["createSignal"]
        7 LOADNIL                          R2
        8 CALL                             R1 1 2
        9 GETUPVAL                         R3 0
       10 SETTABLE                         R1 R3 R0
       11 GETUPVAL                         R3 2
       12 SETTABLE                         R2 R3 R0
       13 GETUPVAL                         R2 0
       14 GETTABLE                         R1 R2 R0
       15 GETUPVAL                         R3 2
       16 GETTABLE                         R2 R3 R0
       17 RETURN                           R1 2

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+4]
        3 MOVE                             R2 R1
        4 LOADB                            R3 0
        5 CALL                             R2 1 1
        6 RETURN                           R2 1
        7 LOADNIL                          R2
        8 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R5 0
        1 GETTABLE                         R4 R5 R0
        2 JUMPIFNOTEQKNIL                  R4 ; [+10]
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K0 ["createSignal"]
        7 LOADNIL                          R5
        8 CALL                             R4 1 2
        9 GETUPVAL                         R6 0
       10 SETTABLE                         R4 R6 R0
       11 GETUPVAL                         R6 2
       12 SETTABLE                         R5 R6 R0
       13 GETUPVAL                         R4 0
       14 GETTABLE                         R2 R4 R0
       15 GETUPVAL                         R4 2
       16 GETTABLE                         R3 R4 R0
       17 MOVE                             R4 R3
       18 MOVE                             R5 R1
       19 CALL                             R4 1 0
       20 RETURN                           R0 0

PROTO_10:
        0 JUMPIFNOTEQKS                    R0 K0 ["OldestFirst"] ; [+4]
        2 LOADK                            R1 K0 ["OldestFirst"]
        3 SETUPVAL                         R1 0
        4 RETURN                           R0 0
        5 JUMPIFNOTEQKS                    R0 K1 ["NewestFirst"] ; [+6]
        7 GETUPVAL                         R1 0
        8 JUMPIFNOTEQKS                    R1 K2 ["Unknown"] ; [+3]
       10 LOADK                            R1 K1 ["NewestFirst"]
       11 SETUPVAL                         R1 0
       12 RETURN                           R0 0

PROTO_11:
        0 JUMPIFNOTEQKS                    R0 K0 ["Interactive"] ; [+3]
        2 GETUPVAL                         R1 0
        3 RETURN                           R1 1
        4 GETUPVAL                         R1 1
        5 RETURN                           R1 1

PROTO_12:
        0 GETTABLEKS                       R3 R0 K0 ["priority"]
        2 JUMPIFNOTEQKS                    R3 K1 ["Interactive"] ; [+3]
        4 GETUPVAL                         R2 0
        5 JUMP                             ; [+1]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["queue"]
        9 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
       11 MOVE                             R3 R0
       12 GETIMPORT                        R1 K5 [table.insert]
       14 CALL                             R1 2 0
       15 GETUPVAL                         R1 2
       16 CALL                             R1 0 0
       17 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+26]
        2 GETUPVAL                         R1 1
        3 GETUPVAL                         R2 2
        4 GETTABLEKS                       R2 R2 K0 ["assetId"]
        6 GETTABLE                         R0 R1 R2
        7 GETUPVAL                         R1 2
        8 JUMPIFNOTEQ                      R0 R1 ; [+19]
       10 GETUPVAL                         R0 2
       11 GETTABLEKS                       R3 R0 K1 ["priority"]
       13 JUMPIFNOTEQKS                    R3 K2 ["Interactive"] ; [+3]
       15 GETUPVAL                         R2 3
       16 JUMP                             ; [+1]
       17 GETUPVAL                         R2 4
       18 GETTABLEKS                       R2 R2 K3 ["queue"]
       20 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
       22 MOVE                             R3 R0
       23 GETIMPORT                        R1 K6 [table.insert]
       25 CALL                             R1 2 0
       26 GETUPVAL                         R1 5
       27 CALL                             R1 0 0
       28 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R2 R1 K0 ["success"]
        2 JUMPIFNOT                        R2 ; [+112]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R3 R0 K1 ["assetId"]
        6 LOADNIL                          R4
        7 SETTABLE                         R4 R2 R3
        8 GETTABLEKS                       R2 R1 K2 ["versionOrder"]
       10 JUMPIFNOTEQKS                    R2 K3 ["OldestFirst"] ; [+4]
       12 LOADK                            R3 K3 ["OldestFirst"]
       13 SETUPVAL                         R3 1
       14 JUMP                             ; [+7]
       15 JUMPIFNOTEQKS                    R2 K4 ["NewestFirst"] ; [+6]
       17 GETUPVAL                         R3 1
       18 JUMPIFNOTEQKS                    R3 K5 ["Unknown"] ; [+3]
       20 LOADK                            R3 K4 ["NewestFirst"]
       21 SETUPVAL                         R3 1
       22 GETTABLEKS                       R3 R0 K1 ["assetId"]
       24 GETUPVAL                         R5 2
       25 GETTABLE                         R4 R5 R3
       26 JUMPIFNOT                        R4 ; [+5]
       27 MOVE                             R5 R4
       28 LOADB                            R6 0
       29 CALL                             R5 1 1
       30 MOVE                             R2 R5
       31 JUMP                             ; [+1]
       32 LOADNIL                          R2
       33 JUMPIFNOT                        R2 ; [+7]
       34 GETTABLEKS                       R4 R2 K6 ["status"]
       36 JUMPIFNOTEQKS                    R4 K7 ["ok"] ; [+4]
       38 GETTABLEKS                       R3 R2 K8 ["versions"]
       40 JUMP                             ; [+1]
       41 LOADNIL                          R3
       42 LOADNIL                          R4
       43 GETTABLEKS                       R5 R1 K9 ["isPartial"]
       45 JUMPIFNOT                        R5 ; [+22]
       46 JUMPIFNOT                        R3 ; [+21]
       47 GETIMPORT                        R5 K12 [table.clone]
       49 MOVE                             R6 R3
       50 CALL                             R5 1 1
       51 GETIMPORT                        R6 K14 [table.move]
       53 GETTABLEKS                       R7 R1 K8 ["versions"]
       55 LOADN                            R8 1
       56 GETTABLEKS                       R10 R1 K8 ["versions"]
       58 LENGTH                           R9 R10
       59 LENGTH                           R11 R5
       60 ADDK                             R10 R11 K15 [1]
       61 MOVE                             R11 R5
       62 CALL                             R6 5 0
       63 GETUPVAL                         R6 3
       64 MOVE                             R7 R5
       65 CALL                             R6 1 1
       66 MOVE                             R4 R6
       67 JUMP                             ; [+5]
       68 GETUPVAL                         R5 3
       69 GETTABLEKS                       R6 R1 K8 ["versions"]
       71 CALL                             R5 1 1
       72 MOVE                             R4 R5
       73 JUMPIFEQKNIL                     R3 ; [+6]
       75 GETUPVAL                         R5 4
       76 MOVE                             R6 R3
       77 MOVE                             R7 R4
       78 CALL                             R5 2 1
       79 JUMPIF                           R5 ; [+34]
       80 GETTABLEKS                       R5 R0 K1 ["assetId"]
       82 DUPTABLE                         R8 K16 [{["status"] = "ok", ["versions"]}]
       83 GETIMPORT                        R9 K18 [table.freeze]
       85 MOVE                             R10 R4
       86 CALL                             R9 1 1
       87 SETTABLEKS                       R9 R8 K8 ["versions"]
       89 GETIMPORT                        R9 K18 [table.freeze]
       91 MOVE                             R10 R8
       92 CALL                             R9 1 1
       93 MOVE                             R6 R9
       94 GETUPVAL                         R10 2
       95 GETTABLE                         R9 R10 R5
       96 JUMPIFNOTEQKNIL                  R9 ; [+10]
       98 GETUPVAL                         R9 5
       99 GETTABLEKS                       R9 R9 K19 ["createSignal"]
      101 LOADNIL                          R10
      102 CALL                             R9 1 2
      103 GETUPVAL                         R11 2
      104 SETTABLE                         R9 R11 R5
      105 GETUPVAL                         R11 6
      106 SETTABLE                         R10 R11 R5
      107 GETUPVAL                         R9 2
      108 GETTABLE                         R7 R9 R5
      109 GETUPVAL                         R9 6
      110 GETTABLE                         R8 R9 R5
      111 MOVE                             R9 R8
      112 MOVE                             R10 R6
      113 CALL                             R9 1 0
      114 RETURN                           R0 0
      115 GETTABLEKS                       R3 R1 K20 ["error"]
      117 GETTABLEKS                       R4 R3 K21 ["kind"]
      119 JUMPIFNOTEQKS                    R4 K22 ["Network"] ; [+3]
      121 LOADB                            R2 1
      122 JUMP                             ; [+19]
      123 GETTABLEKS                       R4 R3 K21 ["kind"]
      125 JUMPIFNOTEQKS                    R4 K23 ["HttpStatusCode"] ; [+15]
      127 GETTABLEKS                       R4 R3 K24 ["statusCode"]
      129 LOADB                            R2 1
      130 JUMPIFEQKN                       R4 K25 [408] ; [+11]
      132 LOADB                            R2 1
      133 JUMPIFEQKN                       R4 K26 [429] ; [+8]
      135 LOADN                            R5 500
      136 JUMPIFLE                         R5 R4 ; [+2]
      138 LOADB                            R2 0 +1
      139 LOADB                            R2 1
      140 JUMP                             ; [+1]
      141 LOADB                            R2 0
      142 JUMPIFNOT                        R2 ; [+17]
      143 GETTABLEKS                       R2 R0 K27 ["isRetry"]
      145 JUMPIF                           R2 ; [+14]
      146 LOADB                            R2 1
      147 SETTABLEKS                       R2 R0 K27 ["isRetry"]
      149 GETUPVAL                         R2 7
      150 GETUPVAL                         R3 8
      151 NEWCLOSURE                       R4 P0
      152 CAPTURE                          UPVAL U9
      153 CAPTURE                          UPVAL U0
      154 CAPTURE                          VAL R0
      155 CAPTURE                          UPVAL U10
      156 CAPTURE                          UPVAL U11
      157 CAPTURE                          UPVAL U12
      158 CALL                             R2 2 0
      159 RETURN                           R0 0
      160 GETUPVAL                         R2 0
      161 GETTABLEKS                       R3 R0 K1 ["assetId"]
      163 LOADNIL                          R4
      164 SETTABLE                         R4 R2 R3
      165 GETTABLEKS                       R2 R0 K28 ["jobMode"]
      167 JUMPIFNOTEQKS                    R2 K29 ["Load"] ; [+27]
      169 GETTABLEKS                       R2 R0 K1 ["assetId"]
      171 GETUPVAL                         R3 13
      172 GETTABLEKS                       R4 R1 K20 ["error"]
      174 CALL                             R3 1 1
      175 GETUPVAL                         R7 2
      176 GETTABLE                         R6 R7 R2
      177 JUMPIFNOTEQKNIL                  R6 ; [+10]
      179 GETUPVAL                         R6 5
      180 GETTABLEKS                       R6 R6 K19 ["createSignal"]
      182 LOADNIL                          R7
      183 CALL                             R6 1 2
      184 GETUPVAL                         R8 2
      185 SETTABLE                         R6 R8 R2
      186 GETUPVAL                         R8 6
      187 SETTABLE                         R7 R8 R2
      188 GETUPVAL                         R6 2
      189 GETTABLE                         R4 R6 R2
      190 GETUPVAL                         R6 6
      191 GETTABLE                         R5 R6 R2
      192 MOVE                             R6 R5
      193 MOVE                             R7 R3
      194 CALL                             R6 1 0
      195 RETURN                           R0 0

PROTO_15:
        0 GETIMPORT                        R2 K2 [coroutine.running]
        2 CALL                             R2 0 1
        3 GETUPVAL                         R3 0
        4 LOADB                            R4 1
        5 SETTABLE                         R4 R3 R2
        6 LOADNIL                          R3
        7 LOADB                            R4 0
        8 GETTABLEKS                       R5 R0 K3 ["jobMode"]
       10 JUMPIFNOTEQKS                    R5 K4 ["Refresh"] ; [+6]
       12 GETUPVAL                         R5 1
       13 JUMPIFEQKS                       R5 K5 ["NewestFirst"] ; [+2]
       15 LOADB                            R4 0 +1
       16 LOADB                            R4 1
       17 JUMPIFNOT                        R4 ; [+26]
       18 GETTABLEKS                       R6 R0 K6 ["assetId"]
       20 GETUPVAL                         R8 2
       21 GETTABLE                         R7 R8 R6
       22 JUMPIFNOT                        R7 ; [+5]
       23 MOVE                             R8 R7
       24 LOADB                            R9 0
       25 CALL                             R8 1 1
       26 MOVE                             R5 R8
       27 JUMP                             ; [+1]
       28 LOADNIL                          R5
       29 JUMPIFNOT                        R5 ; [+8]
       30 GETTABLEKS                       R7 R5 K7 ["status"]
       32 JUMPIFNOTEQKS                    R7 K8 ["ok"] ; [+5]
       34 GETTABLEKS                       R7 R5 K9 ["versions"]
       36 GETTABLEN                        R6 R7 1
       37 JUMP                             ; [+1]
       38 LOADNIL                          R6
       39 JUMPIFNOT                        R6 ; [+3]
       40 GETTABLEKS                       R3 R6 K10 ["number"]
       42 JUMP                             ; [+1]
       43 LOADNIL                          R3
       44 GETUPVAL                         R5 3
       45 GETTABLEKS                       R6 R0 K6 ["assetId"]
       47 GETUPVAL                         R7 4
       48 CALL                             R7 0 1
       49 SETTABLE                         R7 R5 R6
       50 LOADB                            R5 1
       51 SETTABLEKS                       R5 R0 K11 ["isFetching"]
       53 GETUPVAL                         R5 5
       54 GETUPVAL                         R6 6
       55 GETTABLEKS                       R7 R0 K6 ["assetId"]
       57 MOVE                             R8 R3
       58 CALL                             R5 3 1
       59 LOADB                            R6 0
       60 SETTABLEKS                       R6 R0 K11 ["isFetching"]
       62 GETUPVAL                         R6 0
       63 LOADNIL                          R7
       64 SETTABLE                         R7 R6 R2
       65 GETUPVAL                         R6 7
       66 JUMPIFNOT                        R6 ; [+1]
       67 RETURN                           R0 0
       68 GETTABLEKS                       R6 R1 K12 ["runningCount"]
       70 SUBK                             R6 R6 K13 [1]
       71 SETTABLEKS                       R6 R1 K12 ["runningCount"]
       73 GETUPVAL                         R6 8
       74 MOVE                             R7 R0
       75 MOVE                             R8 R5
       76 CALL                             R6 2 0
       77 GETUPVAL                         R7 9
       78 GETTABLEKS                       R8 R0 K6 ["assetId"]
       80 GETTABLE                         R6 R7 R8
       81 JUMPIFNOTEQKNIL                  R6 ; [+15]
       83 GETUPVAL                         R7 10
       84 GETTABLEKS                       R8 R0 K6 ["assetId"]
       86 GETTABLE                         R6 R7 R8
       87 JUMPIFNOT                        R6 ; [+9]
       88 GETUPVAL                         R6 10
       89 GETTABLEKS                       R7 R0 K6 ["assetId"]
       91 LOADNIL                          R8
       92 SETTABLE                         R8 R6 R7
       93 GETUPVAL                         R6 11
       94 GETTABLEKS                       R7 R0 K6 ["assetId"]
       96 CALL                             R6 1 0
       97 GETUPVAL                         R6 12
       98 CALL                             R6 0 0
       99 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 LOADNIL                          R2
        6 FORGPREP                         R0
        7 GETTABLEKS                       R5 R4 K0 ["runningCount"]
        9 GETTABLEKS                       R6 R4 K1 ["concurrency"]
       11 JUMPIFNOTLT                      R5 R6 ; [+25]
       13 GETTABLEKS                       R6 R4 K2 ["queue"]
       15 LENGTH                           R5 R6
       16 LOADN                            R6 0
       17 JUMPIFNOTLT                      R6 R5 ; [+19]
       19 GETIMPORT                        R5 K5 [table.remove]
       21 GETTABLEKS                       R6 R4 K2 ["queue"]
       23 LOADN                            R7 1
       24 CALL                             R5 2 1
       25 GETTABLEKS                       R6 R4 K0 ["runningCount"]
       27 ADDK                             R6 R6 K6 [1]
       28 SETTABLEKS                       R6 R4 K0 ["runningCount"]
       30 GETIMPORT                        R6 K9 [task.spawn]
       32 GETUPVAL                         R7 2
       33 MOVE                             R8 R5
       34 MOVE                             R9 R4
       35 CALL                             R6 3 0
       36 JUMPBACK                         ; [-30]
       37 FORGLOOP                         R0 2 ; [-31]
       39 RETURN                           R0 0

PROTO_17:
        0 JUMPIFNOTEQKS                    R1 K0 ["Interactive"] ; [+5]
        2 GETTABLEKS                       R2 R0 K1 ["priority"]
        4 JUMPIFNOTEQKS                    R2 K0 ["Interactive"] ; [+2]
        6 RETURN                           R0 0
        7 LOADK                            R2 K0 ["Interactive"]
        8 SETTABLEKS                       R2 R0 K1 ["priority"]
       10 GETIMPORT                        R2 K4 [table.find]
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K5 ["queue"]
       15 MOVE                             R4 R0
       16 CALL                             R2 2 1
       17 JUMPIFNOT                        R2 ; [+24]
       18 GETIMPORT                        R3 K7 [table.remove]
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K5 ["queue"]
       23 MOVE                             R5 R2
       24 CALL                             R3 2 0
       25 GETTABLEKS                       R5 R0 K1 ["priority"]
       27 JUMPIFNOTEQKS                    R5 K0 ["Interactive"] ; [+3]
       29 GETUPVAL                         R4 1
       30 JUMP                             ; [+1]
       31 GETUPVAL                         R4 0
       32 GETTABLEKS                       R4 R4 K5 ["queue"]
       34 FASTCALL2                        TABLE_INSERT R4 R0 ; [+4]
       36 MOVE                             R5 R0
       37 GETIMPORT                        R3 K9 [table.insert]
       39 CALL                             R3 2 0
       40 GETUPVAL                         R3 2
       41 CALL                             R3 0 0
       42 RETURN                           R0 0

PROTO_18:
        0 DUPTABLE                         R3 K6 [{[1], ["jobMode"], ["priority"], ["isRetry"] = False, ["isFetching"] = False}]
        1 SETTABLEKS                       R0 R3 K0 ["assetId"]
        3 SETTABLEKS                       R1 R3 K1 ["jobMode"]
        5 SETTABLEKS                       R2 R3 K2 ["priority"]
        7 GETUPVAL                         R4 0
        8 SETTABLE                         R3 R4 R0
        9 GETTABLEKS                       R6 R3 K2 ["priority"]
       11 JUMPIFNOTEQKS                    R6 K7 ["Interactive"] ; [+3]
       13 GETUPVAL                         R5 1
       14 JUMP                             ; [+1]
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K8 ["queue"]
       18 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       20 MOVE                             R6 R3
       21 GETIMPORT                        R4 K11 [table.insert]
       23 CALL                             R4 2 0
       24 GETUPVAL                         R4 3
       25 CALL                             R4 0 0
       26 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+10]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["createSignal"]
        7 LOADNIL                          R3
        8 CALL                             R2 1 2
        9 GETUPVAL                         R4 0
       10 SETTABLE                         R2 R4 R0
       11 GETUPVAL                         R4 2
       12 SETTABLE                         R3 R4 R0
       13 GETUPVAL                         R2 0
       14 GETTABLE                         R1 R2 R0
       15 GETUPVAL                         R3 2
       16 GETTABLE                         R2 R3 R0
       17 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+1]
        2 RETURN                           R0 0
        3 ORK                              R2 R1 K0 ["Bulk"]
        4 GETUPVAL                         R4 1
        5 GETTABLE                         R3 R4 R0
        6 JUMPIFNOT                        R3 ; [+43]
        7 JUMPIFNOTEQKS                    R2 K1 ["Interactive"] ; [+41]
        9 GETTABLEKS                       R4 R3 K2 ["priority"]
       11 JUMPIFNOTEQKS                    R4 K1 ["Interactive"] ; [+2]
       13 RETURN                           R0 0
       14 LOADK                            R4 K1 ["Interactive"]
       15 SETTABLEKS                       R4 R3 K2 ["priority"]
       17 GETIMPORT                        R4 K5 [table.find]
       19 GETUPVAL                         R5 2
       20 GETTABLEKS                       R5 R5 K6 ["queue"]
       22 MOVE                             R6 R3
       23 CALL                             R4 2 1
       24 JUMPIFNOT                        R4 ; [+24]
       25 GETIMPORT                        R5 K8 [table.remove]
       27 GETUPVAL                         R6 2
       28 GETTABLEKS                       R6 R6 K6 ["queue"]
       30 MOVE                             R7 R4
       31 CALL                             R5 2 0
       32 GETTABLEKS                       R7 R3 K2 ["priority"]
       34 JUMPIFNOTEQKS                    R7 K1 ["Interactive"] ; [+3]
       36 GETUPVAL                         R6 3
       37 JUMP                             ; [+1]
       38 GETUPVAL                         R6 2
       39 GETTABLEKS                       R6 R6 K6 ["queue"]
       41 FASTCALL2                        TABLE_INSERT R6 R3 ; [+4]
       43 MOVE                             R7 R3
       44 GETIMPORT                        R5 K10 [table.insert]
       46 CALL                             R5 2 0
       47 GETUPVAL                         R5 4
       48 CALL                             R5 0 0
       49 RETURN                           R0 0
       50 GETUPVAL                         R6 5
       51 GETTABLE                         R5 R6 R0
       52 JUMPIFNOT                        R5 ; [+5]
       53 MOVE                             R6 R5
       54 LOADB                            R7 0
       55 CALL                             R6 1 1
       56 MOVE                             R4 R6
       57 JUMP                             ; [+1]
       58 LOADNIL                          R4
       59 JUMPIFEQKNIL                     R4 ; [+2]
       61 RETURN                           R0 0
       62 GETUPVAL                         R4 6
       63 GETUPVAL                         R8 5
       64 GETTABLE                         R7 R8 R0
       65 JUMPIFNOTEQKNIL                  R7 ; [+10]
       67 GETUPVAL                         R7 7
       68 GETTABLEKS                       R7 R7 K11 ["createSignal"]
       70 LOADNIL                          R8
       71 CALL                             R7 1 2
       72 GETUPVAL                         R9 5
       73 SETTABLE                         R7 R9 R0
       74 GETUPVAL                         R9 8
       75 SETTABLE                         R8 R9 R0
       76 GETUPVAL                         R7 5
       77 GETTABLE                         R5 R7 R0
       78 GETUPVAL                         R7 8
       79 GETTABLE                         R6 R7 R0
       80 MOVE                             R7 R6
       81 MOVE                             R8 R4
       82 CALL                             R7 1 0
       83 DUPTABLE                         R4 K18 [{["assetId"], ["jobMode"] = "Load", ["priority"], ["isRetry"] = False, ["isFetching"] = False}]
       84 SETTABLEKS                       R0 R4 K12 ["assetId"]
       86 SETTABLEKS                       R2 R4 K2 ["priority"]
       88 GETUPVAL                         R5 1
       89 SETTABLE                         R4 R5 R0
       90 GETTABLEKS                       R7 R4 K2 ["priority"]
       92 JUMPIFNOTEQKS                    R7 K1 ["Interactive"] ; [+3]
       94 GETUPVAL                         R6 3
       95 JUMP                             ; [+1]
       96 GETUPVAL                         R6 2
       97 GETTABLEKS                       R6 R6 K6 ["queue"]
       99 FASTCALL2                        TABLE_INSERT R6 R4 ; [+4]
      101 MOVE                             R7 R4
      102 GETIMPORT                        R5 K10 [table.insert]
      104 CALL                             R5 2 0
      105 GETUPVAL                         R5 4
      106 CALL                             R5 0 0
      107 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 SETTABLE                         R2 R0 R1
        4 GETUPVAL                         R0 2
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R3 1
        4 GETTABLE                         R2 R3 R0
        5 JUMPIFNOT                        R2 ; [+5]
        6 MOVE                             R3 R2
        7 LOADB                            R4 0
        8 CALL                             R3 1 1
        9 MOVE                             R1 R3
       10 JUMP                             ; [+1]
       11 LOADNIL                          R1
       12 JUMPIFNOTEQKNIL                  R1 ; [+104]
       14 GETUPVAL                         R2 0
       15 JUMPIFNOT                        R2 ; [+1]
       16 RETURN                           R0 0
       17 GETUPVAL                         R3 2
       18 GETTABLE                         R2 R3 R0
       19 JUMPIFNOT                        R2 ; [+41]
       20 GETTABLEKS                       R3 R2 K0 ["priority"]
       22 JUMPIFNOTEQKS                    R3 K1 ["Interactive"] ; [+2]
       24 RETURN                           R0 0
       25 LOADK                            R3 K1 ["Interactive"]
       26 SETTABLEKS                       R3 R2 K0 ["priority"]
       28 GETIMPORT                        R3 K4 [table.find]
       30 GETUPVAL                         R4 3
       31 GETTABLEKS                       R4 R4 K5 ["queue"]
       33 MOVE                             R5 R2
       34 CALL                             R3 2 1
       35 JUMPIFNOT                        R3 ; [+80]
       36 GETIMPORT                        R4 K7 [table.remove]
       38 GETUPVAL                         R5 3
       39 GETTABLEKS                       R5 R5 K5 ["queue"]
       41 MOVE                             R6 R3
       42 CALL                             R4 2 0
       43 GETTABLEKS                       R6 R2 K0 ["priority"]
       45 JUMPIFNOTEQKS                    R6 K1 ["Interactive"] ; [+3]
       47 GETUPVAL                         R5 4
       48 JUMP                             ; [+1]
       49 GETUPVAL                         R5 3
       50 GETTABLEKS                       R5 R5 K5 ["queue"]
       52 FASTCALL2                        TABLE_INSERT R5 R2 ; [+4]
       54 MOVE                             R6 R2
       55 GETIMPORT                        R4 K9 [table.insert]
       57 CALL                             R4 2 0
       58 GETUPVAL                         R4 5
       59 CALL                             R4 0 0
       60 RETURN                           R0 0
       61 GETUPVAL                         R5 1
       62 GETTABLE                         R4 R5 R0
       63 JUMPIFNOT                        R4 ; [+5]
       64 MOVE                             R5 R4
       65 LOADB                            R6 0
       66 CALL                             R5 1 1
       67 MOVE                             R3 R5
       68 JUMP                             ; [+1]
       69 LOADNIL                          R3
       70 JUMPIFEQKNIL                     R3 ; [+2]
       72 RETURN                           R0 0
       73 GETUPVAL                         R3 6
       74 GETUPVAL                         R7 1
       75 GETTABLE                         R6 R7 R0
       76 JUMPIFNOTEQKNIL                  R6 ; [+10]
       78 GETUPVAL                         R6 7
       79 GETTABLEKS                       R6 R6 K10 ["createSignal"]
       81 LOADNIL                          R7
       82 CALL                             R6 1 2
       83 GETUPVAL                         R8 1
       84 SETTABLE                         R6 R8 R0
       85 GETUPVAL                         R8 8
       86 SETTABLE                         R7 R8 R0
       87 GETUPVAL                         R6 1
       88 GETTABLE                         R4 R6 R0
       89 GETUPVAL                         R6 8
       90 GETTABLE                         R5 R6 R0
       91 MOVE                             R6 R5
       92 MOVE                             R7 R3
       93 CALL                             R6 1 0
       94 DUPTABLE                         R3 K17 [{["assetId"], ["jobMode"] = "Load", [3] = "Interactive", ["isRetry"] = False, ["isFetching"] = False}]
       95 SETTABLEKS                       R0 R3 K11 ["assetId"]
       97 GETUPVAL                         R4 2
       98 SETTABLE                         R3 R4 R0
       99 GETTABLEKS                       R6 R3 K0 ["priority"]
      101 JUMPIFNOTEQKS                    R6 K1 ["Interactive"] ; [+3]
      103 GETUPVAL                         R5 4
      104 JUMP                             ; [+1]
      105 GETUPVAL                         R5 3
      106 GETTABLEKS                       R5 R5 K5 ["queue"]
      108 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
      110 MOVE                             R6 R3
      111 GETIMPORT                        R4 K9 [table.insert]
      113 CALL                             R4 2 0
      114 GETUPVAL                         R4 5
      115 CALL                             R4 0 0
      116 RETURN                           R0 0
      117 GETUPVAL                         R3 2
      118 GETTABLE                         R2 R3 R0
      119 JUMPIFNOT                        R2 ; [+47]
      120 GETTABLEKS                       R3 R2 K0 ["priority"]
      122 JUMPIFNOTEQKS                    R3 K1 ["Interactive"] ; [+2]
      124 JUMP                             ; [+35]
      125 LOADK                            R3 K1 ["Interactive"]
      126 SETTABLEKS                       R3 R2 K0 ["priority"]
      128 GETIMPORT                        R3 K4 [table.find]
      130 GETUPVAL                         R4 3
      131 GETTABLEKS                       R4 R4 K5 ["queue"]
      133 MOVE                             R5 R2
      134 CALL                             R3 2 1
      135 JUMPIFNOT                        R3 ; [+24]
      136 GETIMPORT                        R4 K7 [table.remove]
      138 GETUPVAL                         R5 3
      139 GETTABLEKS                       R5 R5 K5 ["queue"]
      141 MOVE                             R6 R3
      142 CALL                             R4 2 0
      143 GETTABLEKS                       R6 R2 K0 ["priority"]
      145 JUMPIFNOTEQKS                    R6 K1 ["Interactive"] ; [+3]
      147 GETUPVAL                         R5 4
      148 JUMP                             ; [+1]
      149 GETUPVAL                         R5 3
      150 GETTABLEKS                       R5 R5 K5 ["queue"]
      152 FASTCALL2                        TABLE_INSERT R5 R2 ; [+4]
      154 MOVE                             R6 R2
      155 GETIMPORT                        R4 K9 [table.insert]
      157 CALL                             R4 2 0
      158 GETUPVAL                         R4 5
      159 CALL                             R4 0 0
      160 GETTABLEKS                       R3 R2 K16 ["isFetching"]
      162 JUMPIFNOT                        R3 ; [+3]
      163 GETUPVAL                         R3 9
      164 LOADB                            R4 1
      165 SETTABLE                         R4 R3 R0
      166 RETURN                           R0 0
      167 GETTABLEKS                       R3 R1 K18 ["status"]
      169 JUMPIFEQKS                       R3 K19 ["ok"] ; [+2]
      171 RETURN                           R0 0
      172 GETUPVAL                         R4 10
      173 GETTABLE                         R3 R4 R0
      174 JUMPIFNOT                        R3 ; [+6]
      175 GETUPVAL                         R5 11
      176 GETUPVAL                         R7 12
      177 CALL                             R7 0 1
      178 SUB                              R6 R7 R3
      179 SUB                              R4 R5 R6
      180 JUMP                             ; [+1]
      181 LOADN                            R4 0
      182 LOADN                            R5 0
      183 JUMPIFNOTLT                      R5 R4 ; [+15]
      185 GETUPVAL                         R6 13
      186 GETTABLE                         R5 R6 R0
      187 JUMPIF                           R5 ; [+10]
      188 GETUPVAL                         R5 13
      189 LOADB                            R6 1
      190 SETTABLE                         R6 R5 R0
      191 GETUPVAL                         R5 14
      192 MOVE                             R6 R4
      193 NEWCLOSURE                       R7 P0
      194 CAPTURE                          UPVAL U13
      195 CAPTURE                          VAL R0
      196 CAPTURE                          UPVAL U15
      197 CALL                             R5 2 0
      198 RETURN                           R0 0
      199 DUPTABLE                         R5 K21 [{["assetId"], ["jobMode"] = "Refresh", [3] = "Interactive", ["isRetry"] = False, ["isFetching"] = False}]
      200 SETTABLEKS                       R0 R5 K11 ["assetId"]
      202 GETUPVAL                         R6 2
      203 SETTABLE                         R5 R6 R0
      204 GETTABLEKS                       R8 R5 K0 ["priority"]
      206 JUMPIFNOTEQKS                    R8 K1 ["Interactive"] ; [+3]
      208 GETUPVAL                         R7 4
      209 JUMP                             ; [+1]
      210 GETUPVAL                         R7 3
      211 GETTABLEKS                       R7 R7 K5 ["queue"]
      213 FASTCALL2                        TABLE_INSERT R7 R5 ; [+4]
      215 MOVE                             R8 R5
      216 GETIMPORT                        R6 K9 [table.insert]
      218 CALL                             R6 2 0
      219 GETUPVAL                         R6 5
      220 CALL                             R6 0 0
      221 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R3 1
        4 GETTABLE                         R2 R3 R0
        5 JUMPIFNOT                        R2 ; [+5]
        6 MOVE                             R3 R2
        7 LOADB                            R4 0
        8 CALL                             R3 1 1
        9 MOVE                             R1 R3
       10 JUMP                             ; [+1]
       11 LOADNIL                          R1
       12 JUMPIFEQKNIL                     R1 ; [+9]
       14 GETTABLEKS                       R2 R1 K0 ["status"]
       16 JUMPIFNOTEQKS                    R2 K1 ["error"] ; [+5]
       18 GETUPVAL                         R3 2
       19 GETTABLE                         R2 R3 R0
       20 JUMPIFEQKNIL                     R2 ; [+5]
       22 GETUPVAL                         R2 3
       23 MOVE                             R3 R0
       24 CALL                             R2 1 0
       25 RETURN                           R0 0
       26 GETUPVAL                         R2 4
       27 GETUPVAL                         R6 1
       28 GETTABLE                         R5 R6 R0
       29 JUMPIFNOTEQKNIL                  R5 ; [+10]
       31 GETUPVAL                         R5 5
       32 GETTABLEKS                       R5 R5 K2 ["createSignal"]
       34 LOADNIL                          R6
       35 CALL                             R5 1 2
       36 GETUPVAL                         R7 1
       37 SETTABLE                         R5 R7 R0
       38 GETUPVAL                         R7 6
       39 SETTABLE                         R6 R7 R0
       40 GETUPVAL                         R5 1
       41 GETTABLE                         R3 R5 R0
       42 GETUPVAL                         R5 6
       43 GETTABLE                         R4 R5 R0
       44 MOVE                             R5 R4
       45 MOVE                             R6 R2
       46 CALL                             R5 1 0
       47 DUPTABLE                         R2 K11 [{["assetId"], ["jobMode"] = "Load", ["priority"] = "Interactive", ["isRetry"] = False, ["isFetching"] = False}]
       48 SETTABLEKS                       R0 R2 K3 ["assetId"]
       50 GETUPVAL                         R3 2
       51 SETTABLE                         R2 R3 R0
       52 GETTABLEKS                       R5 R2 K6 ["priority"]
       54 JUMPIFNOTEQKS                    R5 K7 ["Interactive"] ; [+3]
       56 GETUPVAL                         R4 7
       57 JUMP                             ; [+1]
       58 GETUPVAL                         R4 8
       59 GETTABLEKS                       R4 R4 K12 ["queue"]
       61 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       63 MOVE                             R5 R2
       64 GETIMPORT                        R3 K15 [table.insert]
       66 CALL                             R3 2 0
       67 GETUPVAL                         R3 9
       68 CALL                             R3 0 0
       69 RETURN                           R0 0

PROTO_24:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETIMPORT                        R0 K2 [table.clear]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K3 ["queue"]
        7 CALL                             R0 1 0
        8 GETIMPORT                        R0 K2 [table.clear]
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K3 ["queue"]
       13 CALL                             R0 1 0
       14 GETIMPORT                        R0 K2 [table.clear]
       16 GETUPVAL                         R1 3
       17 CALL                             R0 1 0
       18 GETIMPORT                        R0 K2 [table.clear]
       20 GETUPVAL                         R1 4
       21 CALL                             R0 1 0
       22 GETIMPORT                        R0 K2 [table.clear]
       24 GETUPVAL                         R1 5
       25 CALL                             R0 1 0
       26 GETIMPORT                        R0 K6 [coroutine.running]
       28 CALL                             R0 0 1
       29 GETUPVAL                         R1 6
       30 LOADNIL                          R2
       31 LOADNIL                          R3
       32 FORGPREP                         R1
       33 JUMPIFEQ                         R4 R0 ; [+5]
       35 GETIMPORT                        R6 K9 [task.cancel]
       37 MOVE                             R7 R4
       38 CALL                             R6 1 0
       39 FORGLOOP                         R1 1 ; [-7]
       41 GETIMPORT                        R1 K2 [table.clear]
       43 GETUPVAL                         R2 6
       44 CALL                             R1 1 0
       45 RETURN                           R0 0

PROTO_25:
        0 GETTABLEKS                       R1 R0 K0 ["fetchPageAsync"]
        2 DUPTABLE                         R2 K5 [{["queue"], ["runningCount"] = 0, ["concurrency"]}]
        3 NEWTABLE                         R3 0 0
        5 SETTABLEKS                       R3 R2 K1 ["queue"]
        7 GETTABLEKS                       R4 R0 K7 ["bulkConcurrency"]
        9 ORK                              R3 R4 K6 [8]
       10 SETTABLEKS                       R3 R2 K4 ["concurrency"]
       12 DUPTABLE                         R3 K5 [{["queue"], ["runningCount"] = 0, ["concurrency"]}]
       13 NEWTABLE                         R4 0 0
       15 SETTABLEKS                       R4 R3 K1 ["queue"]
       17 GETTABLEKS                       R5 R0 K9 ["interactiveConcurrency"]
       19 ORK                              R4 R5 K8 [4]
       20 SETTABLEKS                       R4 R3 K4 ["concurrency"]
       22 NEWTABLE                         R4 0 2
       24 MOVE                             R5 R3
       25 MOVE                             R6 R2
       26 SETLIST                          R4 R5 2 [1]
       28 GETTABLEKS                       R6 R0 K11 ["refreshThrottleSeconds"]
       30 ORK                              R5 R6 K10 [15]
       31 GETTABLEKS                       R7 R0 K13 ["retryDelaySeconds"]
       33 ORK                              R6 R7 K12 [2]
       34 GETTABLEKS                       R7 R0 K14 ["now"]
       36 JUMPIF                           R7 ; [+2]
       37 GETIMPORT                        R7 K17 [os.clock]
       39 GETTABLEKS                       R8 R0 K18 ["delay"]
       41 JUMPIF                           R8 ; [+1]
       42 DUPCLOSURE                       R8 K19 [PROTO_6]
       43 NEWTABLE                         R9 0 0
       45 NEWTABLE                         R10 0 0
       47 NEWTABLE                         R11 0 0
       49 NEWTABLE                         R12 0 0
       51 NEWTABLE                         R13 0 0
       53 NEWTABLE                         R14 0 0
       55 NEWTABLE                         R15 0 0
       57 LOADK                            R16 K20 ["Unknown"]
       58 LOADB                            R17 0
       59 NEWCLOSURE                       R18 P1
       60 CAPTURE                          VAL R9
       61 CAPTURE                          UPVAL U0
       62 CAPTURE                          VAL R10
       63 NEWCLOSURE                       R19 P2
       64 CAPTURE                          VAL R9
       65 NEWCLOSURE                       R20 P3
       66 CAPTURE                          VAL R9
       67 CAPTURE                          UPVAL U0
       68 CAPTURE                          VAL R10
       69 NEWCLOSURE                       R21 P4
       70 CAPTURE                          REF R16
       71 NEWCLOSURE                       R22 P5
       72 CAPTURE                          VAL R3
       73 CAPTURE                          VAL R2
       74 LOADNIL                          R23
       75 LOADNIL                          R24
       76 NEWCLOSURE                       R25 P6
       77 CAPTURE                          VAL R3
       78 CAPTURE                          VAL R2
       79 CAPTURE                          REF R23
       80 NEWCLOSURE                       R26 P7
       81 CAPTURE                          VAL R11
       82 CAPTURE                          REF R16
       83 CAPTURE                          VAL R9
       84 CAPTURE                          UPVAL U1
       85 CAPTURE                          UPVAL U2
       86 CAPTURE                          UPVAL U0
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R8
       89 CAPTURE                          VAL R6
       90 CAPTURE                          REF R17
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R2
       93 CAPTURE                          REF R23
       94 CAPTURE                          UPVAL U3
       95 NEWCLOSURE                       R27 P8
       96 CAPTURE                          VAL R15
       97 CAPTURE                          REF R16
       98 CAPTURE                          VAL R9
       99 CAPTURE                          VAL R12
      100 CAPTURE                          VAL R7
      101 CAPTURE                          UPVAL U4
      102 CAPTURE                          VAL R1
      103 CAPTURE                          REF R17
      104 CAPTURE                          VAL R26
      105 CAPTURE                          VAL R11
      106 CAPTURE                          VAL R13
      107 CAPTURE                          REF R24
      108 CAPTURE                          REF R23
      109 NEWCLOSURE                       R23 P9
      110 CAPTURE                          REF R17
      111 CAPTURE                          VAL R4
      112 CAPTURE                          VAL R27
      113 NEWCLOSURE                       R28 P10
      114 CAPTURE                          VAL R2
      115 CAPTURE                          VAL R3
      116 CAPTURE                          REF R23
      117 NEWCLOSURE                       R29 P11
      118 CAPTURE                          VAL R11
      119 CAPTURE                          VAL R3
      120 CAPTURE                          VAL R2
      121 CAPTURE                          REF R23
      122 NEWCLOSURE                       R30 P12
      123 CAPTURE                          VAL R9
      124 CAPTURE                          UPVAL U0
      125 CAPTURE                          VAL R10
      126 NEWCLOSURE                       R31 P13
      127 CAPTURE                          REF R17
      128 CAPTURE                          VAL R11
      129 CAPTURE                          VAL R2
      130 CAPTURE                          VAL R3
      131 CAPTURE                          REF R23
      132 CAPTURE                          VAL R9
      133 CAPTURE                          UPVAL U5
      134 CAPTURE                          UPVAL U0
      135 CAPTURE                          VAL R10
      136 NEWCLOSURE                       R24 P14
      137 CAPTURE                          REF R17
      138 CAPTURE                          VAL R9
      139 CAPTURE                          VAL R11
      140 CAPTURE                          VAL R2
      141 CAPTURE                          VAL R3
      142 CAPTURE                          REF R23
      143 CAPTURE                          UPVAL U5
      144 CAPTURE                          UPVAL U0
      145 CAPTURE                          VAL R10
      146 CAPTURE                          VAL R13
      147 CAPTURE                          VAL R12
      148 CAPTURE                          VAL R5
      149 CAPTURE                          VAL R7
      150 CAPTURE                          VAL R14
      151 CAPTURE                          VAL R8
      152 CAPTURE                          REF R24
      153 NEWCLOSURE                       R32 P15
      154 CAPTURE                          REF R17
      155 CAPTURE                          VAL R9
      156 CAPTURE                          VAL R11
      157 CAPTURE                          REF R24
      158 CAPTURE                          UPVAL U5
      159 CAPTURE                          UPVAL U0
      160 CAPTURE                          VAL R10
      161 CAPTURE                          VAL R3
      162 CAPTURE                          VAL R2
      163 CAPTURE                          REF R23
      164 NEWCLOSURE                       R33 P16
      165 CAPTURE                          REF R17
      166 CAPTURE                          VAL R2
      167 CAPTURE                          VAL R3
      168 CAPTURE                          VAL R11
      169 CAPTURE                          VAL R13
      170 CAPTURE                          VAL R14
      171 CAPTURE                          VAL R15
      172 DUPTABLE                         R34 K27 [{"observeAssetVersions", "getAssetVersions", "requestLoad", "refreshVersions", "retryLoad", "destroy"}]
      173 SETTABLEKS                       R30 R34 K21 ["observeAssetVersions"]
      175 SETTABLEKS                       R19 R34 K22 ["getAssetVersions"]
      177 SETTABLEKS                       R31 R34 K23 ["requestLoad"]
      179 SETTABLEKS                       R24 R34 K24 ["refreshVersions"]
      181 SETTABLEKS                       R32 R34 K25 ["retryLoad"]
      183 SETTABLEKS                       R33 R34 K26 ["destroy"]
      185 CLOSEUPVALS                      R16
      186 RETURN                           R34 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetVersions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Signals"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Types"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Contexts"]
       23 GETTABLEKS                       R4 R4 K10 ["AssetVersionsContext"]
       25 GETTABLEKS                       R4 R4 K11 ["fetchVersionPages"]
       27 CALL                             R3 1 1
       28 DUPCLOSURE                       R4 K12 [PROTO_0]
       29 DUPCLOSURE                       R5 K13 [PROTO_2]
       30 DUPCLOSURE                       R6 K14 [PROTO_3]
       31 DUPTABLE                         R7 K17 [{["status"] = "loading"}]
       32 GETIMPORT                        R8 K20 [table.freeze]
       34 MOVE                             R9 R7
       35 CALL                             R8 1 1
       36 DUPCLOSURE                       R9 K21 [PROTO_4]
       37 DUPCLOSURE                       R10 K22 [PROTO_5]
       38 DUPCLOSURE                       R11 K23 [PROTO_25]
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R5
       41 CAPTURE                          VAL R6
       42 CAPTURE                          VAL R10
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R8
       45 RETURN                           R11 1
