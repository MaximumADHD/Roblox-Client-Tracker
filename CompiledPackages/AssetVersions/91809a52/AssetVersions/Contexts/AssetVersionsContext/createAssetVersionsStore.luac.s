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
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+10]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["createSignal"]
        7 LOADB                            R2 0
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

PROTO_11:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R4 1
        5 GETTABLE                         R3 R4 R0
        6 JUMPIFNOTEQKNIL                  R3 ; [+10]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K0 ["createSignal"]
       11 LOADB                            R4 0
       12 CALL                             R3 1 2
       13 GETUPVAL                         R5 1
       14 SETTABLE                         R3 R5 R0
       15 GETUPVAL                         R5 3
       16 SETTABLE                         R4 R5 R0
       17 GETUPVAL                         R3 1
       18 GETTABLE                         R1 R3 R0
       19 GETUPVAL                         R3 3
       20 GETTABLE                         R2 R3 R0
       21 MOVE                             R3 R2
       22 LOADB                            R4 1
       23 GETUPVAL                         R6 4
       24 GETTABLE                         R5 R6 R0
       25 JUMPIFNOTEQKNIL                  R5 ; [+7]
       27 GETUPVAL                         R6 5
       28 GETTABLE                         R5 R6 R0
       29 JUMPIFEQKB                       R5 TRUE ; [+2]
       31 LOADB                            R4 0 +1
       32 LOADB                            R4 1
       33 CALL                             R3 1 0
       34 RETURN                           R0 0

PROTO_12:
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

PROTO_13:
        0 JUMPIFNOTEQKS                    R0 K0 ["Interactive"] ; [+3]
        2 GETUPVAL                         R1 0
        3 RETURN                           R1 1
        4 GETUPVAL                         R1 1
        5 RETURN                           R1 1

PROTO_14:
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

PROTO_15:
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

PROTO_16:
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

PROTO_17:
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
       17 JUMPIFNOT                        R4 ; [+16]
       18 GETUPVAL                         R5 2
       19 GETTABLEKS                       R5 R5 K6 ["getNewestVersion"]
       21 GETTABLEKS                       R7 R0 K7 ["assetId"]
       23 GETUPVAL                         R9 3
       24 GETTABLE                         R8 R9 R7
       25 JUMPIFNOT                        R8 ; [+5]
       26 MOVE                             R9 R8
       27 LOADB                            R10 0
       28 CALL                             R9 1 1
       29 MOVE                             R6 R9
       30 JUMP                             ; [+1]
       31 LOADNIL                          R6
       32 CALL                             R5 1 1
       33 MOVE                             R3 R5
       34 GETUPVAL                         R5 4
       35 GETTABLEKS                       R6 R0 K7 ["assetId"]
       37 GETUPVAL                         R7 5
       38 CALL                             R7 0 1
       39 SETTABLE                         R7 R5 R6
       40 LOADB                            R5 1
       41 SETTABLEKS                       R5 R0 K8 ["isFetching"]
       43 GETUPVAL                         R5 6
       44 GETUPVAL                         R6 7
       45 GETTABLEKS                       R7 R0 K7 ["assetId"]
       47 MOVE                             R8 R3
       48 CALL                             R5 3 1
       49 LOADB                            R6 0
       50 SETTABLEKS                       R6 R0 K8 ["isFetching"]
       52 GETUPVAL                         R6 0
       53 LOADNIL                          R7
       54 SETTABLE                         R7 R6 R2
       55 GETUPVAL                         R6 8
       56 JUMPIFNOT                        R6 ; [+1]
       57 RETURN                           R0 0
       58 GETTABLEKS                       R6 R1 K9 ["runningCount"]
       60 SUBK                             R6 R6 K10 [1]
       61 SETTABLEKS                       R6 R1 K9 ["runningCount"]
       63 GETUPVAL                         R6 9
       64 MOVE                             R7 R0
       65 MOVE                             R8 R5
       66 CALL                             R6 2 0
       67 GETUPVAL                         R7 10
       68 GETTABLEKS                       R8 R0 K7 ["assetId"]
       70 GETTABLE                         R6 R7 R8
       71 JUMPIFNOTEQKNIL                  R6 ; [+15]
       73 GETUPVAL                         R7 11
       74 GETTABLEKS                       R8 R0 K7 ["assetId"]
       76 GETTABLE                         R6 R7 R8
       77 JUMPIFNOT                        R6 ; [+9]
       78 GETUPVAL                         R6 11
       79 GETTABLEKS                       R7 R0 K7 ["assetId"]
       81 LOADNIL                          R8
       82 SETTABLE                         R8 R6 R7
       83 GETUPVAL                         R6 12
       84 GETTABLEKS                       R7 R0 K7 ["assetId"]
       86 CALL                             R6 1 0
       87 GETTABLEKS                       R6 R0 K7 ["assetId"]
       89 GETUPVAL                         R7 13
       90 CALL                             R7 0 1
       91 JUMPIF                           R7 ; [+1]
       92 JUMP                             ; [+30]
       93 GETUPVAL                         R10 14
       94 GETTABLE                         R9 R10 R6
       95 JUMPIFNOTEQKNIL                  R9 ; [+10]
       97 GETUPVAL                         R9 15
       98 GETTABLEKS                       R9 R9 K11 ["createSignal"]
      100 LOADB                            R10 0
      101 CALL                             R9 1 2
      102 GETUPVAL                         R11 14
      103 SETTABLE                         R9 R11 R6
      104 GETUPVAL                         R11 16
      105 SETTABLE                         R10 R11 R6
      106 GETUPVAL                         R9 14
      107 GETTABLE                         R7 R9 R6
      108 GETUPVAL                         R9 16
      109 GETTABLE                         R8 R9 R6
      110 MOVE                             R9 R8
      111 LOADB                            R10 1
      112 GETUPVAL                         R12 10
      113 GETTABLE                         R11 R12 R6
      114 JUMPIFNOTEQKNIL                  R11 ; [+7]
      116 GETUPVAL                         R12 17
      117 GETTABLE                         R11 R12 R6
      118 JUMPIFEQKB                       R11 TRUE ; [+2]
      120 LOADB                            R10 0 +1
      121 LOADB                            R10 1
      122 CALL                             R9 1 0
      123 GETUPVAL                         R6 18
      124 CALL                             R6 0 0
      125 RETURN                           R0 0

PROTO_18:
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

PROTO_19:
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

PROTO_20:
        0 DUPTABLE                         R3 K6 [{[1], ["jobMode"], ["priority"], ["isRetry"] = False, ["isFetching"] = False}]
        1 SETTABLEKS                       R0 R3 K0 ["assetId"]
        3 SETTABLEKS                       R1 R3 K1 ["jobMode"]
        5 SETTABLEKS                       R2 R3 K2 ["priority"]
        7 GETUPVAL                         R4 0
        8 SETTABLE                         R3 R4 R0
        9 GETUPVAL                         R4 1
       10 CALL                             R4 0 1
       11 JUMPIF                           R4 ; [+1]
       12 JUMP                             ; [+30]
       13 GETUPVAL                         R7 2
       14 GETTABLE                         R6 R7 R0
       15 JUMPIFNOTEQKNIL                  R6 ; [+10]
       17 GETUPVAL                         R6 3
       18 GETTABLEKS                       R6 R6 K7 ["createSignal"]
       20 LOADB                            R7 0
       21 CALL                             R6 1 2
       22 GETUPVAL                         R8 2
       23 SETTABLE                         R6 R8 R0
       24 GETUPVAL                         R8 4
       25 SETTABLE                         R7 R8 R0
       26 GETUPVAL                         R6 2
       27 GETTABLE                         R4 R6 R0
       28 GETUPVAL                         R6 4
       29 GETTABLE                         R5 R6 R0
       30 MOVE                             R6 R5
       31 LOADB                            R7 1
       32 GETUPVAL                         R9 0
       33 GETTABLE                         R8 R9 R0
       34 JUMPIFNOTEQKNIL                  R8 ; [+7]
       36 GETUPVAL                         R9 5
       37 GETTABLE                         R8 R9 R0
       38 JUMPIFEQKB                       R8 TRUE ; [+2]
       40 LOADB                            R7 0 +1
       41 LOADB                            R7 1
       42 CALL                             R6 1 0
       43 GETTABLEKS                       R6 R3 K2 ["priority"]
       45 JUMPIFNOTEQKS                    R6 K8 ["Interactive"] ; [+3]
       47 GETUPVAL                         R5 6
       48 JUMP                             ; [+1]
       49 GETUPVAL                         R5 7
       50 GETTABLEKS                       R5 R5 K9 ["queue"]
       52 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       54 MOVE                             R6 R3
       55 GETIMPORT                        R4 K12 [table.insert]
       57 CALL                             R4 2 0
       58 GETUPVAL                         R4 8
       59 CALL                             R4 0 0
       60 RETURN                           R0 0

PROTO_21:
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

PROTO_22:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 LOADNIL                          R3
        6 FORGPREP                         R1
        7 GETUPVAL                         R8 2
        8 GETTABLE                         R7 R8 R4
        9 JUMPIFNOTEQKNIL                  R7 ; [+10]
       11 GETUPVAL                         R7 3
       12 GETTABLEKS                       R7 R7 K0 ["createSignal"]
       14 LOADB                            R8 0
       15 CALL                             R7 1 2
       16 GETUPVAL                         R9 2
       17 SETTABLE                         R7 R9 R4
       18 GETUPVAL                         R9 4
       19 SETTABLE                         R8 R9 R4
       20 GETUPVAL                         R7 2
       21 GETTABLE                         R6 R7 R4
       22 GETUPVAL                         R8 4
       23 GETTABLE                         R7 R8 R4
       24 MOVE                             R7 R6
       25 MOVE                             R8 R0
       26 CALL                             R7 1 1
       27 JUMPIFNOT                        R7 ; [+1]
       28 RETURN                           R0 0
       29 FORGLOOP                         R1 1 ; [-23]
       31 LOADB                            R1 1
       32 SETUPVAL                         R1 0
       33 GETIMPORT                        R1 K3 [task.spawn]
       35 NEWCLOSURE                       R2 P0
       36 CAPTURE                          UPVAL U5
       37 CALL                             R1 1 0
       38 RETURN                           R0 0

PROTO_24:
        0 LOADB                            R2 0
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K0 ["createEffect"]
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          REF R2
        6 CAPTURE                          VAL R0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          VAL R1
       11 CALL                             R3 1 -1
       12 CLOSEUPVALS                      R2
       13 RETURN                           R3 -1

PROTO_25:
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
       90 GETUPVAL                         R5 9
       91 CALL                             R5 0 1
       92 JUMPIF                           R5 ; [+1]
       93 JUMP                             ; [+30]
       94 GETUPVAL                         R8 10
       95 GETTABLE                         R7 R8 R0
       96 JUMPIFNOTEQKNIL                  R7 ; [+10]
       98 GETUPVAL                         R7 7
       99 GETTABLEKS                       R7 R7 K11 ["createSignal"]
      101 LOADB                            R8 0
      102 CALL                             R7 1 2
      103 GETUPVAL                         R9 10
      104 SETTABLE                         R7 R9 R0
      105 GETUPVAL                         R9 11
      106 SETTABLE                         R8 R9 R0
      107 GETUPVAL                         R7 10
      108 GETTABLE                         R5 R7 R0
      109 GETUPVAL                         R7 11
      110 GETTABLE                         R6 R7 R0
      111 MOVE                             R7 R6
      112 LOADB                            R8 1
      113 GETUPVAL                         R10 1
      114 GETTABLE                         R9 R10 R0
      115 JUMPIFNOTEQKNIL                  R9 ; [+7]
      117 GETUPVAL                         R10 12
      118 GETTABLE                         R9 R10 R0
      119 JUMPIFEQKB                       R9 TRUE ; [+2]
      121 LOADB                            R8 0 +1
      122 LOADB                            R8 1
      123 CALL                             R7 1 0
      124 GETTABLEKS                       R7 R4 K2 ["priority"]
      126 JUMPIFNOTEQKS                    R7 K1 ["Interactive"] ; [+3]
      128 GETUPVAL                         R6 3
      129 JUMP                             ; [+1]
      130 GETUPVAL                         R6 2
      131 GETTABLEKS                       R6 R6 K6 ["queue"]
      133 FASTCALL2                        TABLE_INSERT R6 R4 ; [+4]
      135 MOVE                             R7 R4
      136 GETIMPORT                        R5 K10 [table.insert]
      138 CALL                             R5 2 0
      139 GETUPVAL                         R5 4
      140 CALL                             R5 0 0
      141 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 SETTABLE                         R2 R0 R1
        4 GETUPVAL                         R0 2
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 1
        8 GETUPVAL                         R1 3
        9 CALL                             R1 0 1
       10 JUMPIF                           R1 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R4 4
       13 GETTABLE                         R3 R4 R0
       14 JUMPIFNOTEQKNIL                  R3 ; [+10]
       16 GETUPVAL                         R3 5
       17 GETTABLEKS                       R3 R3 K0 ["createSignal"]
       19 LOADB                            R4 0
       20 CALL                             R3 1 2
       21 GETUPVAL                         R5 4
       22 SETTABLE                         R3 R5 R0
       23 GETUPVAL                         R5 6
       24 SETTABLE                         R4 R5 R0
       25 GETUPVAL                         R3 4
       26 GETTABLE                         R1 R3 R0
       27 GETUPVAL                         R3 6
       28 GETTABLE                         R2 R3 R0
       29 MOVE                             R3 R2
       30 LOADB                            R4 1
       31 GETUPVAL                         R6 7
       32 GETTABLE                         R5 R6 R0
       33 JUMPIFNOTEQKNIL                  R5 ; [+7]
       35 GETUPVAL                         R6 0
       36 GETTABLE                         R5 R6 R0
       37 JUMPIFEQKB                       R5 TRUE ; [+2]
       39 LOADB                            R4 0 +1
       40 LOADB                            R4 1
       41 CALL                             R3 1 0
       42 RETURN                           R0 0

PROTO_27:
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
       12 JUMPIFNOTEQKNIL                  R1 ; [+138]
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
       35 JUMPIFNOT                        R3 ; [+114]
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
       99 GETUPVAL                         R4 9
      100 CALL                             R4 0 1
      101 JUMPIF                           R4 ; [+1]
      102 JUMP                             ; [+30]
      103 GETUPVAL                         R7 10
      104 GETTABLE                         R6 R7 R0
      105 JUMPIFNOTEQKNIL                  R6 ; [+10]
      107 GETUPVAL                         R6 7
      108 GETTABLEKS                       R6 R6 K10 ["createSignal"]
      110 LOADB                            R7 0
      111 CALL                             R6 1 2
      112 GETUPVAL                         R8 10
      113 SETTABLE                         R6 R8 R0
      114 GETUPVAL                         R8 11
      115 SETTABLE                         R7 R8 R0
      116 GETUPVAL                         R6 10
      117 GETTABLE                         R4 R6 R0
      118 GETUPVAL                         R6 11
      119 GETTABLE                         R5 R6 R0
      120 MOVE                             R6 R5
      121 LOADB                            R7 1
      122 GETUPVAL                         R9 2
      123 GETTABLE                         R8 R9 R0
      124 JUMPIFNOTEQKNIL                  R8 ; [+7]
      126 GETUPVAL                         R9 12
      127 GETTABLE                         R8 R9 R0
      128 JUMPIFEQKB                       R8 TRUE ; [+2]
      130 LOADB                            R7 0 +1
      131 LOADB                            R7 1
      132 CALL                             R6 1 0
      133 GETTABLEKS                       R6 R3 K0 ["priority"]
      135 JUMPIFNOTEQKS                    R6 K1 ["Interactive"] ; [+3]
      137 GETUPVAL                         R5 4
      138 JUMP                             ; [+1]
      139 GETUPVAL                         R5 3
      140 GETTABLEKS                       R5 R5 K5 ["queue"]
      142 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
      144 MOVE                             R6 R3
      145 GETIMPORT                        R4 K9 [table.insert]
      147 CALL                             R4 2 0
      148 GETUPVAL                         R4 5
      149 CALL                             R4 0 0
      150 RETURN                           R0 0
      151 GETUPVAL                         R3 2
      152 GETTABLE                         R2 R3 R0
      153 JUMPIFNOT                        R2 ; [+47]
      154 GETTABLEKS                       R3 R2 K0 ["priority"]
      156 JUMPIFNOTEQKS                    R3 K1 ["Interactive"] ; [+2]
      158 JUMP                             ; [+35]
      159 LOADK                            R3 K1 ["Interactive"]
      160 SETTABLEKS                       R3 R2 K0 ["priority"]
      162 GETIMPORT                        R3 K4 [table.find]
      164 GETUPVAL                         R4 3
      165 GETTABLEKS                       R4 R4 K5 ["queue"]
      167 MOVE                             R5 R2
      168 CALL                             R3 2 1
      169 JUMPIFNOT                        R3 ; [+24]
      170 GETIMPORT                        R4 K7 [table.remove]
      172 GETUPVAL                         R5 3
      173 GETTABLEKS                       R5 R5 K5 ["queue"]
      175 MOVE                             R6 R3
      176 CALL                             R4 2 0
      177 GETTABLEKS                       R6 R2 K0 ["priority"]
      179 JUMPIFNOTEQKS                    R6 K1 ["Interactive"] ; [+3]
      181 GETUPVAL                         R5 4
      182 JUMP                             ; [+1]
      183 GETUPVAL                         R5 3
      184 GETTABLEKS                       R5 R5 K5 ["queue"]
      186 FASTCALL2                        TABLE_INSERT R5 R2 ; [+4]
      188 MOVE                             R6 R2
      189 GETIMPORT                        R4 K9 [table.insert]
      191 CALL                             R4 2 0
      192 GETUPVAL                         R4 5
      193 CALL                             R4 0 0
      194 GETTABLEKS                       R3 R2 K16 ["isFetching"]
      196 JUMPIFNOT                        R3 ; [+3]
      197 GETUPVAL                         R3 13
      198 LOADB                            R4 1
      199 SETTABLE                         R4 R3 R0
      200 RETURN                           R0 0
      201 GETTABLEKS                       R3 R1 K18 ["status"]
      203 JUMPIFEQKS                       R3 K19 ["ok"] ; [+2]
      205 RETURN                           R0 0
      206 GETUPVAL                         R4 14
      207 GETTABLE                         R3 R4 R0
      208 JUMPIFNOT                        R3 ; [+6]
      209 GETUPVAL                         R5 15
      210 GETUPVAL                         R7 16
      211 CALL                             R7 0 1
      212 SUB                              R6 R7 R3
      213 SUB                              R4 R5 R6
      214 JUMP                             ; [+1]
      215 LOADN                            R4 0
      216 LOADN                            R5 0
      217 JUMPIFNOTLT                      R5 R4 ; [+54]
      219 GETUPVAL                         R6 12
      220 GETTABLE                         R5 R6 R0
      221 JUMPIF                           R5 ; [+49]
      222 GETUPVAL                         R5 12
      223 LOADB                            R6 1
      224 SETTABLE                         R6 R5 R0
      225 GETUPVAL                         R5 9
      226 CALL                             R5 0 1
      227 JUMPIF                           R5 ; [+1]
      228 JUMP                             ; [+30]
      229 GETUPVAL                         R8 10
      230 GETTABLE                         R7 R8 R0
      231 JUMPIFNOTEQKNIL                  R7 ; [+10]
      233 GETUPVAL                         R7 7
      234 GETTABLEKS                       R7 R7 K10 ["createSignal"]
      236 LOADB                            R8 0
      237 CALL                             R7 1 2
      238 GETUPVAL                         R9 10
      239 SETTABLE                         R7 R9 R0
      240 GETUPVAL                         R9 11
      241 SETTABLE                         R8 R9 R0
      242 GETUPVAL                         R7 10
      243 GETTABLE                         R5 R7 R0
      244 GETUPVAL                         R7 11
      245 GETTABLE                         R6 R7 R0
      246 MOVE                             R7 R6
      247 LOADB                            R8 1
      248 GETUPVAL                         R10 2
      249 GETTABLE                         R9 R10 R0
      250 JUMPIFNOTEQKNIL                  R9 ; [+7]
      252 GETUPVAL                         R10 12
      253 GETTABLE                         R9 R10 R0
      254 JUMPIFEQKB                       R9 TRUE ; [+2]
      256 LOADB                            R8 0 +1
      257 LOADB                            R8 1
      258 CALL                             R7 1 0
      259 GETUPVAL                         R5 17
      260 MOVE                             R6 R4
      261 NEWCLOSURE                       R7 P0
      262 CAPTURE                          UPVAL U12
      263 CAPTURE                          VAL R0
      264 CAPTURE                          UPVAL U18
      265 CAPTURE                          UPVAL U9
      266 CAPTURE                          UPVAL U10
      267 CAPTURE                          UPVAL U7
      268 CAPTURE                          UPVAL U11
      269 CAPTURE                          UPVAL U2
      270 CALL                             R5 2 0
      271 RETURN                           R0 0
      272 DUPTABLE                         R5 K21 [{["assetId"], ["jobMode"] = "Refresh", [3] = "Interactive", ["isRetry"] = False, ["isFetching"] = False}]
      273 SETTABLEKS                       R0 R5 K11 ["assetId"]
      275 GETUPVAL                         R6 2
      276 SETTABLE                         R5 R6 R0
      277 GETUPVAL                         R6 9
      278 CALL                             R6 0 1
      279 JUMPIF                           R6 ; [+1]
      280 JUMP                             ; [+30]
      281 GETUPVAL                         R9 10
      282 GETTABLE                         R8 R9 R0
      283 JUMPIFNOTEQKNIL                  R8 ; [+10]
      285 GETUPVAL                         R8 7
      286 GETTABLEKS                       R8 R8 K10 ["createSignal"]
      288 LOADB                            R9 0
      289 CALL                             R8 1 2
      290 GETUPVAL                         R10 10
      291 SETTABLE                         R8 R10 R0
      292 GETUPVAL                         R10 11
      293 SETTABLE                         R9 R10 R0
      294 GETUPVAL                         R8 10
      295 GETTABLE                         R6 R8 R0
      296 GETUPVAL                         R8 11
      297 GETTABLE                         R7 R8 R0
      298 MOVE                             R8 R7
      299 LOADB                            R9 1
      300 GETUPVAL                         R11 2
      301 GETTABLE                         R10 R11 R0
      302 JUMPIFNOTEQKNIL                  R10 ; [+7]
      304 GETUPVAL                         R11 12
      305 GETTABLE                         R10 R11 R0
      306 JUMPIFEQKB                       R10 TRUE ; [+2]
      308 LOADB                            R9 0 +1
      309 LOADB                            R9 1
      310 CALL                             R8 1 0
      311 GETTABLEKS                       R8 R5 K0 ["priority"]
      313 JUMPIFNOTEQKS                    R8 K1 ["Interactive"] ; [+3]
      315 GETUPVAL                         R7 4
      316 JUMP                             ; [+1]
      317 GETUPVAL                         R7 3
      318 GETTABLEKS                       R7 R7 K5 ["queue"]
      320 FASTCALL2                        TABLE_INSERT R7 R5 ; [+4]
      322 MOVE                             R8 R5
      323 GETIMPORT                        R6 K9 [table.insert]
      325 CALL                             R6 2 0
      326 GETUPVAL                         R6 5
      327 CALL                             R6 0 0
      328 RETURN                           R0 0

PROTO_28:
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
       52 GETUPVAL                         R3 7
       53 CALL                             R3 0 1
       54 JUMPIF                           R3 ; [+1]
       55 JUMP                             ; [+30]
       56 GETUPVAL                         R6 8
       57 GETTABLE                         R5 R6 R0
       58 JUMPIFNOTEQKNIL                  R5 ; [+10]
       60 GETUPVAL                         R5 5
       61 GETTABLEKS                       R5 R5 K2 ["createSignal"]
       63 LOADB                            R6 0
       64 CALL                             R5 1 2
       65 GETUPVAL                         R7 8
       66 SETTABLE                         R5 R7 R0
       67 GETUPVAL                         R7 9
       68 SETTABLE                         R6 R7 R0
       69 GETUPVAL                         R5 8
       70 GETTABLE                         R3 R5 R0
       71 GETUPVAL                         R5 9
       72 GETTABLE                         R4 R5 R0
       73 MOVE                             R5 R4
       74 LOADB                            R6 1
       75 GETUPVAL                         R8 2
       76 GETTABLE                         R7 R8 R0
       77 JUMPIFNOTEQKNIL                  R7 ; [+7]
       79 GETUPVAL                         R8 10
       80 GETTABLE                         R7 R8 R0
       81 JUMPIFEQKB                       R7 TRUE ; [+2]
       83 LOADB                            R6 0 +1
       84 LOADB                            R6 1
       85 CALL                             R5 1 0
       86 GETTABLEKS                       R5 R2 K6 ["priority"]
       88 JUMPIFNOTEQKS                    R5 K7 ["Interactive"] ; [+3]
       90 GETUPVAL                         R4 11
       91 JUMP                             ; [+1]
       92 GETUPVAL                         R4 12
       93 GETTABLEKS                       R4 R4 K12 ["queue"]
       95 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       97 MOVE                             R5 R2
       98 GETIMPORT                        R3 K15 [table.insert]
      100 CALL                             R3 2 0
      101 GETUPVAL                         R3 13
      102 CALL                             R3 0 0
      103 RETURN                           R0 0

PROTO_29:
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

PROTO_30:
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
       57 NEWTABLE                         R16 0 0
       59 NEWTABLE                         R17 0 0
       61 LOADK                            R18 K20 ["Unknown"]
       62 LOADB                            R19 0
       63 NEWCLOSURE                       R20 P1
       64 CAPTURE                          VAL R9
       65 CAPTURE                          UPVAL U0
       66 CAPTURE                          VAL R10
       67 NEWCLOSURE                       R21 P2
       68 CAPTURE                          VAL R9
       69 NEWCLOSURE                       R22 P3
       70 CAPTURE                          VAL R9
       71 CAPTURE                          UPVAL U0
       72 CAPTURE                          VAL R10
       73 NEWCLOSURE                       R23 P4
       74 CAPTURE                          VAL R11
       75 CAPTURE                          UPVAL U0
       76 CAPTURE                          VAL R12
       77 NEWCLOSURE                       R24 P5
       78 CAPTURE                          UPVAL U1
       79 CAPTURE                          VAL R11
       80 CAPTURE                          UPVAL U0
       81 CAPTURE                          VAL R12
       82 CAPTURE                          VAL R13
       83 CAPTURE                          VAL R16
       84 NEWCLOSURE                       R25 P6
       85 CAPTURE                          REF R18
       86 NEWCLOSURE                       R26 P7
       87 CAPTURE                          VAL R3
       88 CAPTURE                          VAL R2
       89 LOADNIL                          R27
       90 LOADNIL                          R28
       91 NEWCLOSURE                       R29 P8
       92 CAPTURE                          VAL R3
       93 CAPTURE                          VAL R2
       94 CAPTURE                          REF R27
       95 NEWCLOSURE                       R30 P9
       96 CAPTURE                          VAL R13
       97 CAPTURE                          REF R18
       98 CAPTURE                          VAL R9
       99 CAPTURE                          UPVAL U2
      100 CAPTURE                          UPVAL U3
      101 CAPTURE                          UPVAL U0
      102 CAPTURE                          VAL R10
      103 CAPTURE                          VAL R8
      104 CAPTURE                          VAL R6
      105 CAPTURE                          REF R19
      106 CAPTURE                          VAL R3
      107 CAPTURE                          VAL R2
      108 CAPTURE                          REF R27
      109 CAPTURE                          UPVAL U4
      110 NEWCLOSURE                       R31 P10
      111 CAPTURE                          VAL R17
      112 CAPTURE                          REF R18
      113 CAPTURE                          UPVAL U5
      114 CAPTURE                          VAL R9
      115 CAPTURE                          VAL R14
      116 CAPTURE                          VAL R7
      117 CAPTURE                          UPVAL U6
      118 CAPTURE                          VAL R1
      119 CAPTURE                          REF R19
      120 CAPTURE                          VAL R30
      121 CAPTURE                          VAL R13
      122 CAPTURE                          VAL R15
      123 CAPTURE                          REF R28
      124 CAPTURE                          UPVAL U1
      125 CAPTURE                          VAL R11
      126 CAPTURE                          UPVAL U0
      127 CAPTURE                          VAL R12
      128 CAPTURE                          VAL R16
      129 CAPTURE                          REF R27
      130 NEWCLOSURE                       R27 P11
      131 CAPTURE                          REF R19
      132 CAPTURE                          VAL R4
      133 CAPTURE                          VAL R31
      134 NEWCLOSURE                       R32 P12
      135 CAPTURE                          VAL R2
      136 CAPTURE                          VAL R3
      137 CAPTURE                          REF R27
      138 NEWCLOSURE                       R33 P13
      139 CAPTURE                          VAL R13
      140 CAPTURE                          UPVAL U1
      141 CAPTURE                          VAL R11
      142 CAPTURE                          UPVAL U0
      143 CAPTURE                          VAL R12
      144 CAPTURE                          VAL R16
      145 CAPTURE                          VAL R3
      146 CAPTURE                          VAL R2
      147 CAPTURE                          REF R27
      148 NEWCLOSURE                       R34 P14
      149 CAPTURE                          VAL R9
      150 CAPTURE                          UPVAL U0
      151 CAPTURE                          VAL R10
      152 NEWCLOSURE                       R35 P15
      153 CAPTURE                          UPVAL U0
      154 CAPTURE                          VAL R11
      155 CAPTURE                          VAL R12
      156 NEWCLOSURE                       R36 P16
      157 CAPTURE                          REF R19
      158 CAPTURE                          VAL R13
      159 CAPTURE                          VAL R2
      160 CAPTURE                          VAL R3
      161 CAPTURE                          REF R27
      162 CAPTURE                          VAL R9
      163 CAPTURE                          UPVAL U7
      164 CAPTURE                          UPVAL U0
      165 CAPTURE                          VAL R10
      166 CAPTURE                          UPVAL U1
      167 CAPTURE                          VAL R11
      168 CAPTURE                          VAL R12
      169 CAPTURE                          VAL R16
      170 NEWCLOSURE                       R28 P17
      171 CAPTURE                          REF R19
      172 CAPTURE                          VAL R9
      173 CAPTURE                          VAL R13
      174 CAPTURE                          VAL R2
      175 CAPTURE                          VAL R3
      176 CAPTURE                          REF R27
      177 CAPTURE                          UPVAL U7
      178 CAPTURE                          UPVAL U0
      179 CAPTURE                          VAL R10
      180 CAPTURE                          UPVAL U1
      181 CAPTURE                          VAL R11
      182 CAPTURE                          VAL R12
      183 CAPTURE                          VAL R16
      184 CAPTURE                          VAL R15
      185 CAPTURE                          VAL R14
      186 CAPTURE                          VAL R5
      187 CAPTURE                          VAL R7
      188 CAPTURE                          VAL R8
      189 CAPTURE                          REF R28
      190 NEWCLOSURE                       R37 P18
      191 CAPTURE                          REF R19
      192 CAPTURE                          VAL R9
      193 CAPTURE                          VAL R13
      194 CAPTURE                          REF R28
      195 CAPTURE                          UPVAL U7
      196 CAPTURE                          UPVAL U0
      197 CAPTURE                          VAL R10
      198 CAPTURE                          UPVAL U1
      199 CAPTURE                          VAL R11
      200 CAPTURE                          VAL R12
      201 CAPTURE                          VAL R16
      202 CAPTURE                          VAL R3
      203 CAPTURE                          VAL R2
      204 CAPTURE                          REF R27
      205 NEWCLOSURE                       R38 P19
      206 CAPTURE                          REF R19
      207 CAPTURE                          VAL R2
      208 CAPTURE                          VAL R3
      209 CAPTURE                          VAL R13
      210 CAPTURE                          VAL R15
      211 CAPTURE                          VAL R16
      212 CAPTURE                          VAL R17
      213 DUPTABLE                         R39 K28 [{"observeAssetVersions", "onFetched", "getAssetVersions", "requestLoad", "refreshVersions", "retryLoad", "destroy"}]
      214 SETTABLEKS                       R34 R39 K21 ["observeAssetVersions"]
      216 SETTABLEKS                       R35 R39 K22 ["onFetched"]
      218 SETTABLEKS                       R21 R39 K23 ["getAssetVersions"]
      220 SETTABLEKS                       R36 R39 K24 ["requestLoad"]
      222 SETTABLEKS                       R28 R39 K25 ["refreshVersions"]
      224 SETTABLEKS                       R37 R39 K26 ["retryLoad"]
      226 SETTABLEKS                       R38 R39 K27 ["destroy"]
      228 CLOSEUPVALS                      R18
      229 RETURN                           R39 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetVersions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetIdUtils"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["Signals"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Types"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K11 ["Contexts"]
       30 GETTABLEKS                       R5 R5 K12 ["AssetVersionsContext"]
       32 GETTABLEKS                       R5 R5 K13 ["fetchVersionPages"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K14 ["Flags"]
       39 GETTABLEKS                       R6 R6 K15 ["getFFlagEnableAssetVersionsInternalLibrary"]
       41 CALL                             R5 1 1
       42 DUPCLOSURE                       R6 K16 [PROTO_0]
       43 DUPCLOSURE                       R7 K17 [PROTO_2]
       44 DUPCLOSURE                       R8 K18 [PROTO_3]
       45 DUPTABLE                         R9 K21 [{["status"] = "loading"}]
       46 GETIMPORT                        R10 K24 [table.freeze]
       48 MOVE                             R11 R9
       49 CALL                             R10 1 1
       50 DUPCLOSURE                       R11 K25 [PROTO_4]
       51 DUPCLOSURE                       R12 K26 [PROTO_5]
       52 DUPCLOSURE                       R13 K27 [PROTO_30]
       53 CAPTURE                          VAL R2
       54 CAPTURE                          VAL R5
       55 CAPTURE                          VAL R7
       56 CAPTURE                          VAL R8
       57 CAPTURE                          VAL R12
       58 CAPTURE                          VAL R1
       59 CAPTURE                          VAL R4
       60 CAPTURE                          VAL R10
       61 RETURN                           R13 1
