PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R0 K29 [{[1] = 0, ["mountTime"] = 0, ["updateCount"] = 0, ["unmountCount"] = 0, ["unmountTime"] = 0, ["effectFlushCount"] = 0, ["effectFlushTime"] = 0, ["createInstanceCount"] = 0, ["createInstanceTime"] = 0, ["workQueueDrainCount"] = 0, ["workQueueFrameCount"] = 0, ["peakQueueSize"] = 0, ["signalSetCount"] = 0, ["signalNotifyCount"] = 0, ["computedEvalCount"] = 0, ["computedEvalTime"] = 0, ["effectRunCount"] = 0, ["effectRunTime"] = 0, ["batchCount"] = 0, ["continuationCount"] = 0, ["cursorCreateCount"] = 0, ["cursorComputedCreateCount"] = 0, ["storeWriteCount"] = 0, ["storeDirtyMarkCount"] = 0, ["effectCreateCount"] = 0, ["staticReadCount"] = 0, ["constMemoCount"] = 0, ["constRunIfCount"] = 0}]
        1 RETURN                           R0 1

PROTO_2:
        0 LENGTH                           R1 R0
        1 JUMPIFNOTEQKN                    R1 K0 [0] ; [+3]
        3 LOADK                            R1 K1 ["(root)"]
        4 RETURN                           R1 1
        5 NEWTABLE                         R1 0 0
        7 MOVE                             R2 R0
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 FORGPREP                         R2
       11 FASTCALL1                        TYPEOF R6 ; [+3]
       12 MOVE                             R8 R6
       13 GETIMPORT                        R7 K3 [typeof]
       15 CALL                             R7 1 1
       16 JUMPIFNOTEQKS                    R7 K4 ["function"] ; [+9]
       18 FASTCALL2K                       TABLE_INSERT R1 K5 ; [+5]
       20 MOVE                             R8 R1
       21 LOADK                            R9 K5 ["(fn)"]
       22 GETIMPORT                        R7 K8 [table.insert]
       24 CALL                             R7 2 0
       25 JUMP                             ; [+11]
       26 FASTCALL1                        TOSTRING R6 ; [+3]
       27 MOVE                             R10 R6
       28 GETIMPORT                        R9 K10 [tostring]
       30 CALL                             R9 1 1
       31 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       33 MOVE                             R8 R1
       34 GETIMPORT                        R7 K8 [table.insert]
       36 CALL                             R7 2 0
       37 FORGLOOP                         R2 2 ; [-27]
       39 GETIMPORT                        R2 K12 [table.concat]
       41 MOVE                             R3 R1
       42 LOADK                            R4 K13 ["."]
       43 CALL                             R2 2 -1
       44 RETURN                           R2 -1

PROTO_3:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 SETTABLE                         R5 R0 R4
        7 FORGLOOP                         R1 2 ; [-2]
        9 RETURN                           R0 1

PROTO_4:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 DUPTABLE                         R6 K2 [{"created", "computeds"}]
        7 GETTABLEKS                       R7 R5 K0 ["created"]
        9 SETTABLEKS                       R7 R6 K0 ["created"]
       11 GETTABLEKS                       R7 R5 K1 ["computeds"]
       13 SETTABLEKS                       R7 R6 K1 ["computeds"]
       15 SETTABLE                         R6 R0 R4
       16 FORGLOOP                         R1 2 ; [-11]
       18 RETURN                           R0 1

PROTO_5:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLE                         R8 R1 R6
        7 GETTABLEKS                       R10 R7 K0 ["created"]
        9 JUMPIFNOT                        R8 ; [+3]
       10 GETTABLEKS                       R11 R8 K0 ["created"]
       12 JUMP                             ; [+1]
       13 LOADN                            R11 0
       14 SUB                              R9 R10 R11
       15 GETTABLEKS                       R11 R7 K1 ["computeds"]
       17 JUMPIFNOT                        R8 ; [+3]
       18 GETTABLEKS                       R12 R8 K1 ["computeds"]
       20 JUMP                             ; [+1]
       21 LOADN                            R12 0
       22 SUB                              R10 R11 R12
       23 LOADN                            R11 0
       24 JUMPIFLT                         R11 R9 ; [+4]
       26 LOADN                            R11 0
       27 JUMPIFNOTLT                      R11 R10 ; [+7]
       29 DUPTABLE                         R11 K2 [{"created", "computeds"}]
       30 SETTABLEKS                       R9 R11 K0 ["created"]
       32 SETTABLEKS                       R10 R11 K1 ["computeds"]
       34 SETTABLE                         R11 R2 R6
       35 FORGLOOP                         R3 2 ; [-30]
       37 RETURN                           R2 1

PROTO_6:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 DUPTABLE                         R6 K2 [{"runs", "time"}]
        7 GETTABLEKS                       R7 R5 K0 ["runs"]
        9 SETTABLEKS                       R7 R6 K0 ["runs"]
       11 GETTABLEKS                       R7 R5 K1 ["time"]
       13 SETTABLEKS                       R7 R6 K1 ["time"]
       15 SETTABLE                         R6 R0 R4
       16 FORGLOOP                         R1 2 ; [-11]
       18 RETURN                           R0 1

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLE                         R8 R1 R6
        7 GETTABLEKS                       R10 R7 K0 ["runs"]
        9 JUMPIFNOT                        R8 ; [+3]
       10 GETTABLEKS                       R11 R8 K0 ["runs"]
       12 JUMP                             ; [+1]
       13 LOADN                            R11 0
       14 SUB                              R9 R10 R11
       15 GETTABLEKS                       R11 R7 K1 ["time"]
       17 JUMPIFNOT                        R8 ; [+3]
       18 GETTABLEKS                       R12 R8 K1 ["time"]
       20 JUMP                             ; [+1]
       21 LOADN                            R12 0
       22 SUB                              R10 R11 R12
       23 LOADN                            R11 0
       24 JUMPIFNOTLT                      R11 R9 ; [+7]
       26 DUPTABLE                         R11 K2 [{"runs", "time"}]
       27 SETTABLEKS                       R9 R11 K0 ["runs"]
       29 SETTABLEKS                       R10 R11 K1 ["time"]
       31 SETTABLE                         R11 R2 R6
       32 FORGLOOP                         R3 2 ; [-27]
       34 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R5 0
        5 LOADN                            R6 0
        6 SETTABLE                         R6 R5 R3
        7 FORGLOOP                         R0 1 ; [-4]
        9 GETIMPORT                        R0 K2 [table.clear]
       11 GETUPVAL                         R1 1
       12 CALL                             R0 1 0
       13 GETIMPORT                        R0 K2 [table.clear]
       15 GETUPVAL                         R1 2
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_9:
        0 NEWTABLE                         R2 1 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLE                         R10 R1 R6
        7 ORK                              R9 R10 K0 [0]
        8 SUB                              R8 R7 R9
        9 SETTABLE                         R8 R2 R6
       10 FORGLOOP                         R3 2 ; [-5]
       12 GETTABLEKS                       R3 R0 K1 ["peakQueueSize"]
       14 SETTABLEKS                       R3 R2 K1 ["peakQueueSize"]
       16 RETURN                           R2 1

PROTO_10:
        0 GETIMPORT                        R1 K2 [string.format]
        2 LOADK                            R2 K3 ["%.1fms"]
        3 MULK                             R3 R0 K4 [1000]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_11:
        0 JUMPIFNOTEQKN                    R1 K0 [0] ; [+3]
        2 LOADK                            R2 K1 [""]
        3 RETURN                           R2 1
        4 GETIMPORT                        R2 K4 [string.format]
        6 LOADK                            R3 K5 [" (avg %s)"]
        7 GETUPVAL                         R4 0
        8 DIV                              R5 R0 R1
        9 CALL                             R4 1 -1
       10 CALL                             R2 -1 -1
       11 RETURN                           R2 -1

PROTO_12:
        0 GETTABLEKS                       R3 R0 K0 ["created"]
        2 GETTABLEKS                       R4 R1 K0 ["created"]
        4 JUMPIFLT                         R4 R3 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_13:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 DUPTABLE                         R10 K3 [{"path", "created", "computeds"}]
        7 SETTABLEKS                       R6 R10 K0 ["path"]
        9 GETTABLEKS                       R11 R7 K1 ["created"]
       11 SETTABLEKS                       R11 R10 K1 ["created"]
       13 GETTABLEKS                       R11 R7 K2 ["computeds"]
       15 SETTABLEKS                       R11 R10 K2 ["computeds"]
       17 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       19 MOVE                             R9 R2
       20 GETIMPORT                        R8 K6 [table.insert]
       22 CALL                             R8 2 0
       23 FORGLOOP                         R3 2 ; [-18]
       25 LENGTH                           R3 R2
       26 JUMPIFNOTEQKN                    R3 K7 [0] ; [+2]
       28 RETURN                           R0 0
       29 GETIMPORT                        R3 K9 [table.sort]
       31 MOVE                             R4 R2
       32 DUPCLOSURE                       R5 K10 [PROTO_12]
       33 CALL                             R3 2 0
       34 FASTCALL2K                       TABLE_INSERT R1 K11 ; [+5]
       36 MOVE                             R4 R1
       37 LOADK                            R5 K11 ["  ─── cursor paths ───"]
       38 GETIMPORT                        R3 K6 [table.insert]
       40 CALL                             R3 2 0
       41 LOADN                            R3 0
       42 MOVE                             R4 R2
       43 LOADNIL                          R5
       44 LOADNIL                          R6
       45 FORGPREP                         R4
       46 LOADN                            R9 30
       47 JUMPIFNOTLE                      R9 R3 ; [+13]
       49 MOVE                             R10 R1
       50 GETIMPORT                        R11 K14 [string.format]
       52 LOADK                            R12 K15 ["    ... and %d more paths"]
       53 LENGTH                           R14 R2
       54 SUB                              R13 R14 R3
       55 CALL                             R11 2 -1
       56 FASTCALL                         TABLE_INSERT ; [+2]
       57 GETIMPORT                        R9 K6 [table.insert]
       59 CALL                             R9 -1 0
       60 RETURN                           R0 0
       61 GETTABLEKS                       R10 R8 K2 ["computeds"]
       63 LOADN                            R11 0
       64 JUMPIFNOTLT                      R11 R10 ; [+8]
       66 GETIMPORT                        R9 K14 [string.format]
       68 LOADK                            R10 K16 ["  (%d observed)"]
       69 GETTABLEKS                       R11 R8 K2 ["computeds"]
       71 CALL                             R9 2 1
       72 JUMP                             ; [+1]
       73 LOADK                            R9 K17 [""]
       74 MOVE                             R11 R1
       75 GETIMPORT                        R12 K14 [string.format]
       77 LOADK                            R13 K18 ["    %4d  %s%s"]
       78 GETTABLEKS                       R14 R8 K1 ["created"]
       80 GETTABLEKS                       R15 R8 K0 ["path"]
       82 MOVE                             R16 R9
       83 CALL                             R12 4 -1
       84 FASTCALL                         TABLE_INSERT ; [+2]
       85 GETIMPORT                        R10 K6 [table.insert]
       87 CALL                             R10 -1 0
       88 ADDK                             R3 R3 K19 [1]
       89 FORGLOOP                         R4 2 ; [-44]
       91 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R3 R0 K0 ["time"]
        2 GETTABLEKS                       R4 R1 K0 ["time"]
        4 JUMPIFLT                         R4 R3 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_15:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 DUPTABLE                         R10 K3 [{"name", "runs", "time"}]
        7 SETTABLEKS                       R6 R10 K0 ["name"]
        9 GETTABLEKS                       R11 R7 K1 ["runs"]
       11 SETTABLEKS                       R11 R10 K1 ["runs"]
       13 GETTABLEKS                       R11 R7 K2 ["time"]
       15 SETTABLEKS                       R11 R10 K2 ["time"]
       17 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       19 MOVE                             R9 R2
       20 GETIMPORT                        R8 K6 [table.insert]
       22 CALL                             R8 2 0
       23 FORGLOOP                         R3 2 ; [-18]
       25 LENGTH                           R3 R2
       26 JUMPIFNOTEQKN                    R3 K7 [0] ; [+2]
       28 RETURN                           R0 0
       29 GETIMPORT                        R3 K9 [table.sort]
       31 MOVE                             R4 R2
       32 DUPCLOSURE                       R5 K10 [PROTO_14]
       33 CALL                             R3 2 0
       34 FASTCALL2K                       TABLE_INSERT R1 K11 ; [+5]
       36 MOVE                             R4 R1
       37 LOADK                            R5 K11 ["  ─── effect breakdown (by time) ───"]
       38 GETIMPORT                        R3 K6 [table.insert]
       40 CALL                             R3 2 0
       41 LOADN                            R3 0
       42 MOVE                             R4 R2
       43 LOADNIL                          R5
       44 LOADNIL                          R6
       45 FORGPREP                         R4
       46 LOADN                            R9 15
       47 JUMPIFNOTLE                      R9 R3 ; [+17]
       49 LENGTH                           R10 R2
       50 SUB                              R9 R10 R3
       51 LOADN                            R10 0
       52 JUMPIFNOTLT                      R10 R9 ; [+45]
       54 MOVE                             R11 R1
       55 GETIMPORT                        R12 K14 [string.format]
       57 LOADK                            R13 K15 ["    ... and %d more effects"]
       58 MOVE                             R14 R9
       59 CALL                             R12 2 -1
       60 FASTCALL                         TABLE_INSERT ; [+2]
       61 GETIMPORT                        R10 K6 [table.insert]
       63 CALL                             R10 -1 0
       64 RETURN                           R0 0
       65 GETTABLEKS                       R10 R8 K1 ["runs"]
       67 LOADN                            R11 0
       68 JUMPIFNOTLT                      R11 R10 ; [+8]
       70 GETTABLEKS                       R11 R8 K2 ["time"]
       72 GETTABLEKS                       R12 R8 K1 ["runs"]
       74 DIV                              R10 R11 R12
       75 MULK                             R9 R10 K16 [1000]
       76 JUMP                             ; [+1]
       77 LOADN                            R9 0
       78 MOVE                             R11 R1
       79 GETIMPORT                        R12 K14 [string.format]
       81 LOADK                            R13 K17 ["    %7.1fms  %3dx  avg %5.2fms  %s"]
       82 GETTABLEKS                       R15 R8 K2 ["time"]
       84 MULK                             R14 R15 K16 [1000]
       85 GETTABLEKS                       R15 R8 K1 ["runs"]
       87 MOVE                             R16 R9
       88 GETTABLEKS                       R17 R8 K0 ["name"]
       90 CALL                             R12 5 -1
       91 FASTCALL                         TABLE_INSERT ; [+2]
       92 GETIMPORT                        R10 K6 [table.insert]
       94 CALL                             R10 -1 0
       95 ADDK                             R3 R3 K18 [1]
       96 FORGLOOP                         R4 2 ; [-51]
       98 RETURN                           R0 0

PROTO_16:
        0 NEWTABLE                         R5 0 1
        2 LOADK                            R8 K0 ["[Blox::Profiler] %*"]
        3 MOVE                             R10 R1
        4 NAMECALL                         R8 R8 K1 ["format"]
        6 CALL                             R8 2 1
        7 FASTCALL2                        TABLE_INSERT R5 R8 ; [+4]
        9 MOVE                             R7 R5
       10 GETIMPORT                        R6 K4 [table.insert]
       12 CALL                             R6 2 0
       13 LOADB                            R6 1
       14 GETTABLEKS                       R7 R0 K5 ["mountCount"]
       16 LOADN                            R8 0
       17 JUMPIFLT                         R8 R7 ; [+32]
       19 LOADB                            R6 1
       20 GETTABLEKS                       R7 R0 K6 ["updateCount"]
       22 LOADN                            R8 0
       23 JUMPIFLT                         R8 R7 ; [+26]
       25 LOADB                            R6 1
       26 GETTABLEKS                       R7 R0 K7 ["unmountCount"]
       28 LOADN                            R8 0
       29 JUMPIFLT                         R8 R7 ; [+20]
       31 LOADB                            R6 1
       32 GETTABLEKS                       R7 R0 K8 ["effectFlushCount"]
       34 LOADN                            R8 0
       35 JUMPIFLT                         R8 R7 ; [+14]
       37 LOADB                            R6 1
       38 GETTABLEKS                       R7 R0 K9 ["createInstanceCount"]
       40 LOADN                            R8 0
       41 JUMPIFLT                         R8 R7 ; [+8]
       43 GETTABLEKS                       R7 R0 K10 ["workQueueDrainCount"]
       45 LOADN                            R8 0
       46 JUMPIFLT                         R8 R7 ; [+2]
       48 LOADB                            R6 0 +1
       49 LOADB                            R6 1
       50 LOADB                            R7 1
       51 GETTABLEKS                       R8 R0 K11 ["signalSetCount"]
       53 LOADN                            R9 0
       54 JUMPIFLT                         R9 R8 ; [+44]
       56 LOADB                            R7 1
       57 GETTABLEKS                       R8 R0 K12 ["computedEvalCount"]
       59 LOADN                            R9 0
       60 JUMPIFLT                         R9 R8 ; [+38]
       62 LOADB                            R7 1
       63 GETTABLEKS                       R8 R0 K13 ["effectRunCount"]
       65 LOADN                            R9 0
       66 JUMPIFLT                         R9 R8 ; [+32]
       68 LOADB                            R7 1
       69 GETTABLEKS                       R8 R0 K14 ["batchCount"]
       71 LOADN                            R9 0
       72 JUMPIFLT                         R9 R8 ; [+26]
       74 LOADB                            R7 1
       75 GETTABLEKS                       R8 R0 K15 ["effectCreateCount"]
       77 LOADN                            R9 0
       78 JUMPIFLT                         R9 R8 ; [+20]
       80 LOADB                            R7 1
       81 GETTABLEKS                       R8 R0 K16 ["staticReadCount"]
       83 LOADN                            R9 0
       84 JUMPIFLT                         R9 R8 ; [+14]
       86 LOADB                            R7 1
       87 GETTABLEKS                       R8 R0 K17 ["constMemoCount"]
       89 LOADN                            R9 0
       90 JUMPIFLT                         R9 R8 ; [+8]
       92 GETTABLEKS                       R8 R0 K18 ["constRunIfCount"]
       94 LOADN                            R9 0
       95 JUMPIFLT                         R9 R8 ; [+2]
       97 LOADB                            R7 0 +1
       98 LOADB                            R7 1
       99 LOADB                            R8 1
      100 GETTABLEKS                       R9 R0 K19 ["cursorCreateCount"]
      102 LOADN                            R10 0
      103 JUMPIFLT                         R10 R9 ; [+14]
      105 LOADB                            R8 1
      106 GETTABLEKS                       R9 R0 K20 ["storeWriteCount"]
      108 LOADN                            R10 0
      109 JUMPIFLT                         R10 R9 ; [+8]
      111 GETTABLEKS                       R9 R0 K21 ["storeDirtyMarkCount"]
      113 LOADN                            R10 0
      114 JUMPIFLT                         R10 R9 ; [+2]
      116 LOADB                            R8 0 +1
      117 LOADB                            R8 1
      118 JUMPIF                           R6 ; [+4]
      119 JUMPIF                           R7 ; [+3]
      120 JUMPIF                           R8 ; [+2]
      121 LOADK                            R9 K22 [""]
      122 RETURN                           R9 1
      123 JUMPIFNOT                        R2 ; [+32]
      124 GETTABLEKS                       R13 R0 K23 ["mountTime"]
      126 GETTABLEKS                       R14 R0 K24 ["effectFlushTime"]
      128 ADD                              R12 R13 R14
      129 GETTABLEKS                       R13 R0 K25 ["createInstanceTime"]
      131 ADD                              R11 R12 R13
      132 GETTABLEKS                       R12 R0 K26 ["computedEvalTime"]
      134 ADD                              R10 R11 R12
      135 GETTABLEKS                       R11 R0 K27 ["effectRunTime"]
      137 ADD                              R9 R10 R11
      138 LOADN                            R11 0
      139 JUMPIFNOTLT                      R11 R2 ; [+8]
      141 DIV                              R12 R9 R2
      142 MULK                             R11 R12 K28 [100]
      143 FASTCALL1                        MATH_FLOOR R11 ; [+2]
      144 GETIMPORT                        R10 K31 [math.floor]
      146 CALL                             R10 1 1
      147 JUMP                             ; [+1]
      148 LOADN                            R10 0
      149 LOADK                            R11 K32 ["[Blox::Profiler] %* (Blox CPU: %*%%)"]
      150 MOVE                             R13 R1
      151 MOVE                             R14 R10
      152 NAMECALL                         R11 R11 K1 ["format"]
      154 CALL                             R11 3 1
      155 SETTABLEN                        R11 R5 1
      156 JUMPIFNOT                        R6 ; [+141]
      157 GETTABLEKS                       R9 R0 K5 ["mountCount"]
      159 LOADN                            R10 0
      160 JUMPIFNOTLT                      R10 R9 ; [+26]
      162 MOVE                             R10 R5
      163 GETIMPORT                        R11 K34 [string.format]
      165 LOADK                            R12 K35 ["  mount      %+d   %s%s"]
      166 GETTABLEKS                       R13 R0 K5 ["mountCount"]
      168 GETTABLEKS                       R15 R0 K23 ["mountTime"]
      170 GETIMPORT                        R16 K34 [string.format]
      172 LOADK                            R17 K36 ["%.1fms"]
      173 MULK                             R18 R15 K37 [1000]
      174 CALL                             R16 2 1
      175 MOVE                             R14 R16
      176 GETUPVAL                         R15 0
      177 GETTABLEKS                       R16 R0 K23 ["mountTime"]
      179 GETTABLEKS                       R17 R0 K5 ["mountCount"]
      181 CALL                             R15 2 -1
      182 CALL                             R11 -1 -1
      183 FASTCALL                         TABLE_INSERT ; [+2]
      184 GETIMPORT                        R9 K4 [table.insert]
      186 CALL                             R9 -1 0
      187 GETTABLEKS                       R9 R0 K7 ["unmountCount"]
      189 LOADN                            R10 0
      190 JUMPIFNOTLT                      R10 R9 ; [+16]
      192 MOVE                             R10 R5
      193 GETIMPORT                        R11 K34 [string.format]
      195 LOADK                            R12 K38 ["  unmount    %+d   %s"]
      196 GETTABLEKS                       R13 R0 K7 ["unmountCount"]
      198 GETUPVAL                         R14 1
      199 GETTABLEKS                       R15 R0 K39 ["unmountTime"]
      201 CALL                             R14 1 -1
      202 CALL                             R11 -1 -1
      203 FASTCALL                         TABLE_INSERT ; [+2]
      204 GETIMPORT                        R9 K4 [table.insert]
      206 CALL                             R9 -1 0
      207 GETTABLEKS                       R9 R0 K6 ["updateCount"]
      209 LOADN                            R10 0
      210 JUMPIFNOTLT                      R10 R9 ; [+12]
      212 MOVE                             R10 R5
      213 GETIMPORT                        R11 K34 [string.format]
      215 LOADK                            R12 K40 ["  update     %+d"]
      216 GETTABLEKS                       R13 R0 K6 ["updateCount"]
      218 CALL                             R11 2 -1
      219 FASTCALL                         TABLE_INSERT ; [+2]
      220 GETIMPORT                        R9 K4 [table.insert]
      222 CALL                             R9 -1 0
      223 GETTABLEKS                       R9 R0 K8 ["effectFlushCount"]
      225 LOADN                            R10 0
      226 JUMPIFNOTLT                      R10 R9 ; [+16]
      228 MOVE                             R10 R5
      229 GETIMPORT                        R11 K34 [string.format]
      231 LOADK                            R12 K41 ["  effects    %+d   %s"]
      232 GETTABLEKS                       R13 R0 K8 ["effectFlushCount"]
      234 GETUPVAL                         R14 1
      235 GETTABLEKS                       R15 R0 K24 ["effectFlushTime"]
      237 CALL                             R14 1 -1
      238 CALL                             R11 -1 -1
      239 FASTCALL                         TABLE_INSERT ; [+2]
      240 GETIMPORT                        R9 K4 [table.insert]
      242 CALL                             R9 -1 0
      243 GETTABLEKS                       R9 R0 K9 ["createInstanceCount"]
      245 LOADN                            R10 0
      246 JUMPIFNOTLT                      R10 R9 ; [+26]
      248 MOVE                             R10 R5
      249 GETIMPORT                        R11 K34 [string.format]
      251 LOADK                            R12 K42 ["  createInst %+d   %s%s"]
      252 GETTABLEKS                       R13 R0 K9 ["createInstanceCount"]
      254 GETTABLEKS                       R15 R0 K25 ["createInstanceTime"]
      256 GETIMPORT                        R16 K34 [string.format]
      258 LOADK                            R17 K36 ["%.1fms"]
      259 MULK                             R18 R15 K37 [1000]
      260 CALL                             R16 2 1
      261 MOVE                             R14 R16
      262 GETUPVAL                         R15 0
      263 GETTABLEKS                       R16 R0 K25 ["createInstanceTime"]
      265 GETTABLEKS                       R17 R0 K9 ["createInstanceCount"]
      267 CALL                             R15 2 -1
      268 CALL                             R11 -1 -1
      269 FASTCALL                         TABLE_INSERT ; [+2]
      270 GETIMPORT                        R9 K4 [table.insert]
      272 CALL                             R9 -1 0
      273 GETTABLEKS                       R9 R0 K10 ["workQueueDrainCount"]
      275 LOADN                            R10 0
      276 JUMPIFLT                         R10 R9 ; [+6]
      278 GETTABLEKS                       R9 R0 K43 ["workQueueFrameCount"]
      280 LOADN                            R10 0
      281 JUMPIFNOTLT                      R10 R9 ; [+16]
      283 MOVE                             R10 R5
      284 GETIMPORT                        R11 K34 [string.format]
      286 LOADK                            R12 K44 ["  queue: %d drained, %d frames, peak %d"]
      287 GETTABLEKS                       R13 R0 K10 ["workQueueDrainCount"]
      289 GETTABLEKS                       R14 R0 K43 ["workQueueFrameCount"]
      291 GETTABLEKS                       R15 R0 K45 ["peakQueueSize"]
      293 CALL                             R11 4 -1
      294 FASTCALL                         TABLE_INSERT ; [+2]
      295 GETIMPORT                        R9 K4 [table.insert]
      297 CALL                             R9 -1 0
      298 JUMPIFNOT                        R7 ; [+150]
      299 JUMPIFNOT                        R6 ; [+7]
      300 FASTCALL2K                       TABLE_INSERT R5 K46 ; [+5]
      302 MOVE                             R10 R5
      303 LOADK                            R11 K46 ["  ───"]
      304 GETIMPORT                        R9 K4 [table.insert]
      306 CALL                             R9 2 0
      307 GETTABLEKS                       R9 R0 K11 ["signalSetCount"]
      309 LOADN                            R10 0
      310 JUMPIFLT                         R10 R9 ; [+6]
      312 GETTABLEKS                       R9 R0 K47 ["signalNotifyCount"]
      314 LOADN                            R10 0
      315 JUMPIFNOTLT                      R10 R9 ; [+14]
      317 MOVE                             R10 R5
      318 GETIMPORT                        R11 K34 [string.format]
      320 LOADK                            R12 K48 ["  signal sets %+d   notifications %+d"]
      321 GETTABLEKS                       R13 R0 K11 ["signalSetCount"]
      323 GETTABLEKS                       R14 R0 K47 ["signalNotifyCount"]
      325 CALL                             R11 3 -1
      326 FASTCALL                         TABLE_INSERT ; [+2]
      327 GETIMPORT                        R9 K4 [table.insert]
      329 CALL                             R9 -1 0
      330 GETTABLEKS                       R9 R0 K12 ["computedEvalCount"]
      332 LOADN                            R10 0
      333 JUMPIFNOTLT                      R10 R9 ; [+26]
      335 MOVE                             R10 R5
      336 GETIMPORT                        R11 K34 [string.format]
      338 LOADK                            R12 K49 ["  computed    %+d   %s%s"]
      339 GETTABLEKS                       R13 R0 K12 ["computedEvalCount"]
      341 GETTABLEKS                       R15 R0 K26 ["computedEvalTime"]
      343 GETIMPORT                        R16 K34 [string.format]
      345 LOADK                            R17 K36 ["%.1fms"]
      346 MULK                             R18 R15 K37 [1000]
      347 CALL                             R16 2 1
      348 MOVE                             R14 R16
      349 GETUPVAL                         R15 0
      350 GETTABLEKS                       R16 R0 K26 ["computedEvalTime"]
      352 GETTABLEKS                       R17 R0 K12 ["computedEvalCount"]
      354 CALL                             R15 2 -1
      355 CALL                             R11 -1 -1
      356 FASTCALL                         TABLE_INSERT ; [+2]
      357 GETIMPORT                        R9 K4 [table.insert]
      359 CALL                             R9 -1 0
      360 GETTABLEKS                       R9 R0 K13 ["effectRunCount"]
      362 LOADN                            R10 0
      363 JUMPIFNOTLT                      R10 R9 ; [+16]
      365 MOVE                             R10 R5
      366 GETIMPORT                        R11 K34 [string.format]
      368 LOADK                            R12 K50 ["  effect runs %+d   %s"]
      369 GETTABLEKS                       R13 R0 K13 ["effectRunCount"]
      371 GETUPVAL                         R14 1
      372 GETTABLEKS                       R15 R0 K27 ["effectRunTime"]
      374 CALL                             R14 1 -1
      375 CALL                             R11 -1 -1
      376 FASTCALL                         TABLE_INSERT ; [+2]
      377 GETIMPORT                        R9 K4 [table.insert]
      379 CALL                             R9 -1 0
      380 GETTABLEKS                       R9 R0 K15 ["effectCreateCount"]
      382 LOADN                            R10 0
      383 JUMPIFLT                         R10 R9 ; [+6]
      385 GETTABLEKS                       R9 R0 K16 ["staticReadCount"]
      387 LOADN                            R10 0
      388 JUMPIFNOTLT                      R10 R9 ; [+14]
      390 MOVE                             R10 R5
      391 GETIMPORT                        R11 K34 [string.format]
      393 LOADK                            R12 K51 ["  effects created %+d   static reads %+d"]
      394 GETTABLEKS                       R13 R0 K15 ["effectCreateCount"]
      396 GETTABLEKS                       R14 R0 K16 ["staticReadCount"]
      398 CALL                             R11 3 -1
      399 FASTCALL                         TABLE_INSERT ; [+2]
      400 GETIMPORT                        R9 K4 [table.insert]
      402 CALL                             R9 -1 0
      403 GETTABLEKS                       R9 R0 K17 ["constMemoCount"]
      405 LOADN                            R10 0
      406 JUMPIFLT                         R10 R9 ; [+6]
      408 GETTABLEKS                       R9 R0 K18 ["constRunIfCount"]
      410 LOADN                            R10 0
      411 JUMPIFNOTLT                      R10 R9 ; [+14]
      413 MOVE                             R10 R5
      414 GETIMPORT                        R11 K34 [string.format]
      416 LOADK                            R12 K52 ["  constant memos %+d   constant ifs %+d"]
      417 GETTABLEKS                       R13 R0 K17 ["constMemoCount"]
      419 GETTABLEKS                       R14 R0 K18 ["constRunIfCount"]
      421 CALL                             R11 3 -1
      422 FASTCALL                         TABLE_INSERT ; [+2]
      423 GETIMPORT                        R9 K4 [table.insert]
      425 CALL                             R9 -1 0
      426 GETTABLEKS                       R9 R0 K14 ["batchCount"]
      428 LOADN                            R10 0
      429 JUMPIFLT                         R10 R9 ; [+6]
      431 GETTABLEKS                       R9 R0 K53 ["continuationCount"]
      433 LOADN                            R10 0
      434 JUMPIFNOTLT                      R10 R9 ; [+14]
      436 MOVE                             R10 R5
      437 GETIMPORT                        R11 K34 [string.format]
      439 LOADK                            R12 K54 ["  batches %+d   continuations %+d"]
      440 GETTABLEKS                       R13 R0 K14 ["batchCount"]
      442 GETTABLEKS                       R14 R0 K53 ["continuationCount"]
      444 CALL                             R11 3 -1
      445 FASTCALL                         TABLE_INSERT ; [+2]
      446 GETIMPORT                        R9 K4 [table.insert]
      448 CALL                             R9 -1 0
      449 JUMPIFNOT                        R8 ; [+50]
      450 JUMPIF                           R6 ; [+1]
      451 JUMPIFNOT                        R7 ; [+7]
      452 FASTCALL2K                       TABLE_INSERT R5 K46 ; [+5]
      454 MOVE                             R10 R5
      455 LOADK                            R11 K46 ["  ───"]
      456 GETIMPORT                        R9 K4 [table.insert]
      458 CALL                             R9 2 0
      459 GETTABLEKS                       R9 R0 K19 ["cursorCreateCount"]
      461 LOADN                            R10 0
      462 JUMPIFNOTLT                      R10 R9 ; [+14]
      464 MOVE                             R10 R5
      465 GETIMPORT                        R11 K34 [string.format]
      467 LOADK                            R12 K55 ["  cursors %+d   cursor computeds %+d"]
      468 GETTABLEKS                       R13 R0 K19 ["cursorCreateCount"]
      470 GETTABLEKS                       R14 R0 K56 ["cursorComputedCreateCount"]
      472 CALL                             R11 3 -1
      473 FASTCALL                         TABLE_INSERT ; [+2]
      474 GETIMPORT                        R9 K4 [table.insert]
      476 CALL                             R9 -1 0
      477 GETTABLEKS                       R9 R0 K20 ["storeWriteCount"]
      479 LOADN                            R10 0
      480 JUMPIFLT                         R10 R9 ; [+6]
      482 GETTABLEKS                       R9 R0 K21 ["storeDirtyMarkCount"]
      484 LOADN                            R10 0
      485 JUMPIFNOTLT                      R10 R9 ; [+14]
      487 MOVE                             R10 R5
      488 GETIMPORT                        R11 K34 [string.format]
      490 LOADK                            R12 K57 ["  writes %+d   dirty marks %+d"]
      491 GETTABLEKS                       R13 R0 K20 ["storeWriteCount"]
      493 GETTABLEKS                       R14 R0 K21 ["storeDirtyMarkCount"]
      495 CALL                             R11 3 -1
      496 FASTCALL                         TABLE_INSERT ; [+2]
      497 GETIMPORT                        R9 K4 [table.insert]
      499 CALL                             R9 -1 0
      500 JUMPIFNOT                        R4 ; [+4]
      501 GETUPVAL                         R9 2
      502 MOVE                             R10 R4
      503 MOVE                             R11 R5
      504 CALL                             R9 2 0
      505 JUMPIFNOT                        R3 ; [+4]
      506 GETUPVAL                         R9 3
      507 MOVE                             R10 R3
      508 MOVE                             R11 R5
      509 CALL                             R9 2 0
      510 GETIMPORT                        R9 K59 [table.concat]
      512 MOVE                             R10 R5
      513 LOADK                            R11 K60 ["\n"]
      514 CALL                             R9 2 -1
      515 RETURN                           R9 -1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADK                            R2 K0 ["═══ Cumulative ═══"]
        3 LOADNIL                          R3
        4 GETUPVAL                         R4 2
        5 GETUPVAL                         R5 3
        6 CALL                             R0 5 1
        7 JUMPIFEQKS                       R0 K1 [""] ; [+5]
        9 GETIMPORT                        R1 K3 [print]
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+73]
        2 GETIMPORT                        R0 K2 [task.wait]
        4 GETUPVAL                         R1 1
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 0
        7 JUMPIFNOT                        R0 ; [+67]
        8 NEWTABLE                         R0 0 0
       10 GETUPVAL                         R1 2
       11 LOADNIL                          R2
       12 LOADNIL                          R3
       13 FORGPREP                         R1
       14 SETTABLE                         R5 R0 R4
       15 FORGLOOP                         R1 2 ; [-2]
       17 GETUPVAL                         R1 3
       18 CALL                             R1 0 1
       19 GETUPVAL                         R2 4
       20 CALL                             R2 0 1
       21 GETUPVAL                         R4 5
       22 NEWTABLE                         R3 1 0
       24 MOVE                             R5 R0
       25 LOADNIL                          R6
       26 LOADNIL                          R7
       27 FORGPREP                         R5
       28 GETTABLE                         R12 R4 R8
       29 ORK                              R11 R12 K3 [0]
       30 SUB                              R10 R9 R11
       31 SETTABLE                         R10 R3 R8
       32 FORGLOOP                         R5 2 ; [-5]
       34 GETTABLEKS                       R5 R0 K4 ["peakQueueSize"]
       36 SETTABLEKS                       R5 R3 K4 ["peakQueueSize"]
       38 GETUPVAL                         R4 6
       39 MOVE                             R5 R1
       40 GETUPVAL                         R6 7
       41 CALL                             R4 2 1
       42 GETUPVAL                         R5 8
       43 MOVE                             R6 R2
       44 GETUPVAL                         R7 9
       45 CALL                             R5 2 1
       46 GETIMPORT                        R7 K7 [os.clock]
       48 CALL                             R7 0 1
       49 GETUPVAL                         R8 10
       50 SUB                              R6 R7 R8
       51 GETUPVAL                         R7 1
       52 GETIMPORT                        R8 K10 [string.format]
       54 LOADK                            R9 K11 ["t=%.1fs ─── delta %.2fs"]
       55 MOVE                             R10 R6
       56 MOVE                             R11 R7
       57 CALL                             R8 3 1
       58 GETUPVAL                         R9 11
       59 MOVE                             R10 R3
       60 MOVE                             R11 R8
       61 MOVE                             R12 R7
       62 MOVE                             R13 R4
       63 MOVE                             R14 R5
       64 CALL                             R9 5 1
       65 JUMPIFEQKS                       R9 K12 [""] ; [+5]
       67 GETIMPORT                        R10 K14 [print]
       69 MOVE                             R11 R9
       70 CALL                             R10 1 0
       71 SETUPVAL                         R0 5
       72 SETUPVAL                         R1 7
       73 SETUPVAL                         R2 9
       74 JUMPBACK                         ; [-75]
       75 RETURN                           R0 0

PROTO_19:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["PROFILE"]
        3 JUMPIF                           R1 ; [+6]
        4 GETIMPORT                        R1 K2 [print]
        6 LOADK                            R2 K3 ["[Blox::Profiler] DISABLED (Debug.PROFILE is false)"]
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 1
        9 RETURN                           R1 1
       10 LOADB                            R1 1
       11 GETIMPORT                        R2 K6 [os.clock]
       13 CALL                             R2 0 1
       14 GETIMPORT                        R3 K2 [print]
       16 GETIMPORT                        R4 K9 [string.format]
       18 LOADK                            R5 K10 ["[Blox::Profiler] Started periodic report (interval=%.1fs)"]
       19 MOVE                             R6 R0
       20 CALL                             R4 2 -1
       21 CALL                             R3 -1 0
       22 NEWTABLE                         R3 0 0
       24 GETUPVAL                         R4 2
       25 LOADNIL                          R5
       26 LOADNIL                          R6
       27 FORGPREP                         R4
       28 SETTABLE                         R8 R3 R7
       29 FORGLOOP                         R4 2 ; [-2]
       31 GETUPVAL                         R4 3
       32 CALL                             R4 0 1
       33 GETUPVAL                         R5 4
       34 CALL                             R5 0 1
       35 GETIMPORT                        R6 K13 [task.defer]
       37 NEWCLOSURE                       R7 P0
       38 CAPTURE                          REF R1
       39 CAPTURE                          VAL R0
       40 CAPTURE                          UPVAL U2
       41 CAPTURE                          UPVAL U3
       42 CAPTURE                          UPVAL U4
       43 CAPTURE                          REF R3
       44 CAPTURE                          UPVAL U5
       45 CAPTURE                          REF R4
       46 CAPTURE                          UPVAL U6
       47 CAPTURE                          REF R5
       48 CAPTURE                          VAL R2
       49 CAPTURE                          UPVAL U7
       50 CALL                             R6 1 0
       51 NEWCLOSURE                       R6 P1
       52 CAPTURE                          REF R1
       53 CLOSEUPVALS                      R1
       54 RETURN                           R6 1

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["mountCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["mountCount"]
        6 GETIMPORT                        R0 K4 [os.clock]
        8 CALL                             R0 0 -1
        9 RETURN                           R0 -1

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["mountTime"]
        3 GETIMPORT                        R4 K3 [os.clock]
        5 CALL                             R4 0 1
        6 SUB                              R3 R4 R0
        7 ADD                              R2 R2 R3
        8 SETTABLEKS                       R2 R1 K0 ["mountTime"]
       10 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["unmountCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["unmountCount"]
        6 GETIMPORT                        R0 K4 [os.clock]
        8 CALL                             R0 0 -1
        9 RETURN                           R0 -1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["unmountTime"]
        3 GETIMPORT                        R4 K3 [os.clock]
        5 CALL                             R4 0 1
        6 SUB                              R3 R4 R0
        7 ADD                              R2 R2 R3
        8 SETTABLEKS                       R2 R1 K0 ["unmountTime"]
       10 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["updateCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["updateCount"]
        6 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["effectFlushCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["effectFlushCount"]
        6 GETIMPORT                        R0 K4 [os.clock]
        8 CALL                             R0 0 -1
        9 RETURN                           R0 -1

PROTO_27:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["effectFlushTime"]
        3 GETIMPORT                        R4 K3 [os.clock]
        5 CALL                             R4 0 1
        6 SUB                              R3 R4 R0
        7 ADD                              R2 R2 R3
        8 SETTABLEKS                       R2 R1 K0 ["effectFlushTime"]
       10 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["createInstanceCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["createInstanceCount"]
        6 GETIMPORT                        R0 K4 [os.clock]
        8 CALL                             R0 0 -1
        9 RETURN                           R0 -1

PROTO_29:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["createInstanceTime"]
        3 GETIMPORT                        R4 K3 [os.clock]
        5 CALL                             R4 0 1
        6 SUB                              R3 R4 R0
        7 ADD                              R2 R2 R3
        8 SETTABLEKS                       R2 R1 K0 ["createInstanceTime"]
       10 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["signalSetCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["signalSetCount"]
        6 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["signalNotifyCount"]
        3 ADD                              R2 R2 R0
        4 SETTABLEKS                       R2 R1 K0 ["signalNotifyCount"]
        6 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["computedEvalCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["computedEvalCount"]
        6 GETIMPORT                        R0 K4 [os.clock]
        8 CALL                             R0 0 -1
        9 RETURN                           R0 -1

PROTO_33:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["computedEvalTime"]
        3 GETIMPORT                        R4 K3 [os.clock]
        5 CALL                             R4 0 1
        6 SUB                              R3 R4 R0
        7 ADD                              R2 R2 R3
        8 SETTABLEKS                       R2 R1 K0 ["computedEvalTime"]
       10 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["effectRunCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["effectRunCount"]
        6 GETIMPORT                        R0 K4 [os.clock]
        8 CALL                             R0 0 -1
        9 RETURN                           R0 -1

PROTO_35:
        0 GETIMPORT                        R3 K2 [os.clock]
        2 CALL                             R3 0 1
        3 SUB                              R2 R3 R0
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R4 R3 K3 ["effectRunTime"]
        7 ADD                              R4 R4 R2
        8 SETTABLEKS                       R4 R3 K3 ["effectRunTime"]
       10 ORK                              R3 R1 K4 ["(anonymous)"]
       11 GETUPVAL                         R5 1
       12 GETTABLE                         R4 R5 R3
       13 JUMPIFNOT                        R4 ; [+11]
       14 GETTABLEKS                       R5 R4 K5 ["runs"]
       16 ADDK                             R5 R5 K6 [1]
       17 SETTABLEKS                       R5 R4 K5 ["runs"]
       19 GETTABLEKS                       R5 R4 K7 ["time"]
       21 ADD                              R5 R5 R2
       22 SETTABLEKS                       R5 R4 K7 ["time"]
       24 JUMP                             ; [+5]
       25 GETUPVAL                         R5 1
       26 DUPTABLE                         R6 K8 [{["runs"] = 1, ["time"]}]
       27 SETTABLEKS                       R2 R6 K7 ["time"]
       29 SETTABLE                         R6 R5 R3
       30 LOADK                            R5 K9 [0.005]
       31 JUMPIFNOTLE                      R5 R2 ; [+10]
       33 GETIMPORT                        R5 K11 [print]
       35 GETIMPORT                        R6 K14 [string.format]
       37 LOADK                            R7 K15 ["[Blox::Profiler] SLOW effect %q took %.1fms"]
       38 MOVE                             R8 R3
       39 MULK                             R9 R2 K16 [1000]
       40 CALL                             R6 3 -1
       41 CALL                             R5 -1 0
       42 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["batchCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["batchCount"]
        6 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["effectCreateCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["effectCreateCount"]
        6 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["staticReadCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["staticReadCount"]
        6 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["constMemoCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["constMemoCount"]
        6 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["constRunIfCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["constRunIfCount"]
        6 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["continuationCount"]
        3 ADD                              R2 R2 R0
        4 SETTABLEKS                       R2 R1 K0 ["continuationCount"]
        6 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["cursorCreateCount"]
        3 ADDK                             R2 R2 K1 [1]
        4 SETTABLEKS                       R2 R1 K0 ["cursorCreateCount"]
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 GETUPVAL                         R3 2
       10 GETTABLE                         R2 R3 R1
       11 JUMPIFNOT                        R2 ; [+6]
       12 GETTABLEKS                       R3 R2 K2 ["created"]
       14 ADDK                             R3 R3 K1 [1]
       15 SETTABLEKS                       R3 R2 K2 ["created"]
       17 RETURN                           R0 0
       18 GETUPVAL                         R3 2
       19 DUPTABLE                         R4 K5 [{["created"] = 1, ["computeds"] = 0}]
       20 SETTABLE                         R4 R3 R1
       21 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["cursorComputedCreateCount"]
        3 ADDK                             R2 R2 K1 [1]
        4 SETTABLEKS                       R2 R1 K0 ["cursorComputedCreateCount"]
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 GETUPVAL                         R3 2
       10 GETTABLE                         R2 R3 R1
       11 JUMPIFNOT                        R2 ; [+6]
       12 GETTABLEKS                       R3 R2 K2 ["computeds"]
       14 ADDK                             R3 R3 K1 [1]
       15 SETTABLEKS                       R3 R2 K2 ["computeds"]
       17 RETURN                           R0 0
       18 GETUPVAL                         R3 2
       19 DUPTABLE                         R4 K5 [{["created"] = 0, ["computeds"] = 1}]
       20 SETTABLE                         R4 R3 R1
       21 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["storeWriteCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["storeWriteCount"]
        6 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["storeDirtyMarkCount"]
        3 ADD                              R2 R2 R0
        4 SETTABLEKS                       R2 R1 K0 ["storeDirtyMarkCount"]
        6 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["workQueueDrainCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["workQueueDrainCount"]
        6 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["workQueueFrameCount"]
        3 ADDK                             R2 R2 K1 [1]
        4 SETTABLEKS                       R2 R1 K0 ["workQueueFrameCount"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["peakQueueSize"]
        9 JUMPIFNOTLT                      R1 R0 ; [+4]
       11 GETUPVAL                         R1 0
       12 SETTABLEKS                       R0 R1 K2 ["peakQueueSize"]
       14 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K4 ["Parent"]
        9 GETTABLEKS                       R1 R1 K5 ["Debug"]
       11 CALL                             R0 1 1
       12 DUPCLOSURE                       R1 K6 [PROTO_0]
       13 DUPCLOSURE                       R2 K7 [PROTO_1]
       14 MOVE                             R3 R2
       15 CALL                             R3 0 1
       16 NEWTABLE                         R4 0 0
       18 NEWTABLE                         R5 0 0
       20 DUPCLOSURE                       R6 K8 [PROTO_2]
       21 DUPCLOSURE                       R7 K9 [PROTO_3]
       22 CAPTURE                          VAL R3
       23 DUPCLOSURE                       R8 K10 [PROTO_4]
       24 CAPTURE                          VAL R4
       25 DUPCLOSURE                       R9 K11 [PROTO_5]
       26 DUPCLOSURE                       R10 K12 [PROTO_6]
       27 CAPTURE                          VAL R5
       28 DUPCLOSURE                       R11 K13 [PROTO_7]
       29 DUPCLOSURE                       R12 K14 [PROTO_8]
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R4
       32 CAPTURE                          VAL R5
       33 DUPCLOSURE                       R13 K15 [PROTO_9]
       34 DUPCLOSURE                       R14 K16 [PROTO_10]
       35 DUPCLOSURE                       R15 K17 [PROTO_11]
       36 CAPTURE                          VAL R14
       37 DUPCLOSURE                       R16 K18 [PROTO_13]
       38 DUPCLOSURE                       R17 K19 [PROTO_15]
       39 DUPCLOSURE                       R18 K20 [PROTO_16]
       40 CAPTURE                          VAL R15
       41 CAPTURE                          VAL R14
       42 CAPTURE                          VAL R17
       43 CAPTURE                          VAL R16
       44 DUPCLOSURE                       R19 K21 [PROTO_17]
       45 CAPTURE                          VAL R18
       46 CAPTURE                          VAL R3
       47 CAPTURE                          VAL R4
       48 CAPTURE                          VAL R5
       49 DUPCLOSURE                       R20 K22 [PROTO_20]
       50 CAPTURE                          VAL R0
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R8
       54 CAPTURE                          VAL R10
       55 CAPTURE                          VAL R9
       56 CAPTURE                          VAL R11
       57 CAPTURE                          VAL R18
       58 DUPCLOSURE                       R21 K23 [PROTO_21]
       59 CAPTURE                          VAL R3
       60 DUPCLOSURE                       R22 K24 [PROTO_22]
       61 CAPTURE                          VAL R3
       62 DUPCLOSURE                       R23 K25 [PROTO_23]
       63 CAPTURE                          VAL R3
       64 DUPCLOSURE                       R24 K26 [PROTO_24]
       65 CAPTURE                          VAL R3
       66 DUPCLOSURE                       R25 K27 [PROTO_25]
       67 CAPTURE                          VAL R3
       68 DUPCLOSURE                       R26 K28 [PROTO_26]
       69 CAPTURE                          VAL R3
       70 DUPCLOSURE                       R27 K29 [PROTO_27]
       71 CAPTURE                          VAL R3
       72 DUPCLOSURE                       R28 K30 [PROTO_28]
       73 CAPTURE                          VAL R3
       74 DUPCLOSURE                       R29 K31 [PROTO_29]
       75 CAPTURE                          VAL R3
       76 DUPCLOSURE                       R30 K32 [PROTO_30]
       77 CAPTURE                          VAL R3
       78 DUPCLOSURE                       R31 K33 [PROTO_31]
       79 CAPTURE                          VAL R3
       80 DUPCLOSURE                       R32 K34 [PROTO_32]
       81 CAPTURE                          VAL R3
       82 DUPCLOSURE                       R33 K35 [PROTO_33]
       83 CAPTURE                          VAL R3
       84 DUPCLOSURE                       R34 K36 [PROTO_34]
       85 CAPTURE                          VAL R3
       86 DUPCLOSURE                       R35 K37 [PROTO_35]
       87 CAPTURE                          VAL R3
       88 CAPTURE                          VAL R5
       89 DUPCLOSURE                       R36 K38 [PROTO_36]
       90 CAPTURE                          VAL R3
       91 DUPCLOSURE                       R37 K39 [PROTO_37]
       92 CAPTURE                          VAL R3
       93 DUPCLOSURE                       R38 K40 [PROTO_38]
       94 CAPTURE                          VAL R3
       95 DUPCLOSURE                       R39 K41 [PROTO_39]
       96 CAPTURE                          VAL R3
       97 DUPCLOSURE                       R40 K42 [PROTO_40]
       98 CAPTURE                          VAL R3
       99 DUPCLOSURE                       R41 K43 [PROTO_41]
      100 CAPTURE                          VAL R3
      101 DUPCLOSURE                       R42 K44 [PROTO_42]
      102 CAPTURE                          VAL R3
      103 CAPTURE                          VAL R6
      104 CAPTURE                          VAL R4
      105 DUPCLOSURE                       R43 K45 [PROTO_43]
      106 CAPTURE                          VAL R3
      107 CAPTURE                          VAL R6
      108 CAPTURE                          VAL R4
      109 DUPCLOSURE                       R44 K46 [PROTO_44]
      110 CAPTURE                          VAL R3
      111 DUPCLOSURE                       R45 K47 [PROTO_45]
      112 CAPTURE                          VAL R3
      113 DUPCLOSURE                       R46 K48 [PROTO_46]
      114 CAPTURE                          VAL R3
      115 DUPCLOSURE                       R47 K49 [PROTO_47]
      116 CAPTURE                          VAL R3
      117 DUPTABLE                         R48 K82 [{"data", "snapshot", "reset", "report", "startPeriodicReport", "beginMount", "endMount", "beginUnmount", "endUnmount", "onUpdate", "beginEffectFlush", "endEffectFlush", "beginCreateInstance", "endCreateInstance", "onSignalSet", "onSignalNotify", "beginComputedEval", "endComputedEval", "beginEffectRun", "endEffectRun", "onBatch", "onEffectCreate", "onStaticRead", "onConstMemo", "onConstRunIf", "onContinuations", "onCursorCreate", "onCursorComputedCreate", "onStoreWrite", "onStoreDirtyMark", "onWorkQueueDrain", "onWorkQueueFrame"}]
      118 SETTABLEKS                       R3 R48 K50 ["data"]
      120 SETTABLEKS                       R7 R48 K51 ["snapshot"]
      122 SETTABLEKS                       R12 R48 K52 ["reset"]
      124 SETTABLEKS                       R19 R48 K53 ["report"]
      126 SETTABLEKS                       R20 R48 K54 ["startPeriodicReport"]
      128 SETTABLEKS                       R21 R48 K55 ["beginMount"]
      130 SETTABLEKS                       R22 R48 K56 ["endMount"]
      132 SETTABLEKS                       R23 R48 K57 ["beginUnmount"]
      134 SETTABLEKS                       R24 R48 K58 ["endUnmount"]
      136 SETTABLEKS                       R25 R48 K59 ["onUpdate"]
      138 SETTABLEKS                       R26 R48 K60 ["beginEffectFlush"]
      140 SETTABLEKS                       R27 R48 K61 ["endEffectFlush"]
      142 SETTABLEKS                       R28 R48 K62 ["beginCreateInstance"]
      144 SETTABLEKS                       R29 R48 K63 ["endCreateInstance"]
      146 SETTABLEKS                       R30 R48 K64 ["onSignalSet"]
      148 SETTABLEKS                       R31 R48 K65 ["onSignalNotify"]
      150 SETTABLEKS                       R32 R48 K66 ["beginComputedEval"]
      152 SETTABLEKS                       R33 R48 K67 ["endComputedEval"]
      154 SETTABLEKS                       R34 R48 K68 ["beginEffectRun"]
      156 SETTABLEKS                       R35 R48 K69 ["endEffectRun"]
      158 SETTABLEKS                       R36 R48 K70 ["onBatch"]
      160 SETTABLEKS                       R37 R48 K71 ["onEffectCreate"]
      162 SETTABLEKS                       R38 R48 K72 ["onStaticRead"]
      164 SETTABLEKS                       R39 R48 K73 ["onConstMemo"]
      166 SETTABLEKS                       R40 R48 K74 ["onConstRunIf"]
      168 SETTABLEKS                       R41 R48 K75 ["onContinuations"]
      170 SETTABLEKS                       R42 R48 K76 ["onCursorCreate"]
      172 SETTABLEKS                       R43 R48 K77 ["onCursorComputedCreate"]
      174 SETTABLEKS                       R44 R48 K78 ["onStoreWrite"]
      176 SETTABLEKS                       R45 R48 K79 ["onStoreDirtyMark"]
      178 SETTABLEKS                       R46 R48 K80 ["onWorkQueueDrain"]
      180 SETTABLEKS                       R47 R48 K81 ["onWorkQueueFrame"]
      182 RETURN                           R48 1
