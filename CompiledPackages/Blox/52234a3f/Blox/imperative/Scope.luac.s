PROTO_0:
        0 DUPTABLE                         R3 K7 [{[1], ["parent"], ["deferUpdates"], ["scheduled"] = False, ["dirty"] = False, ["publish"]}]
        1 SETTABLEKS                       R0 R3 K0 ["depth"]
        3 SETTABLEKS                       R2 R3 K1 ["parent"]
        5 JUMPIFNOT                        R2 ; [+3]
        6 GETTABLEKS                       R4 R2 K2 ["deferUpdates"]
        8 JUMP                             ; [+1]
        9 LOADNIL                          R4
       10 SETTABLEKS                       R4 R3 K2 ["deferUpdates"]
       12 SETTABLEKS                       R1 R3 K6 ["publish"]
       14 RETURN                           R3 1

PROTO_1:
        0 DUPTABLE                         R3 K7 [{[1], ["parent"], ["deferUpdates"], ["scheduled"] = False, ["dirty"] = False, ["publish"]}]
        1 SETTABLEKS                       R0 R3 K0 ["depth"]
        3 SETTABLEKS                       R2 R3 K1 ["parent"]
        5 JUMPIFNOT                        R2 ; [+3]
        6 GETTABLEKS                       R4 R2 K2 ["deferUpdates"]
        8 JUMP                             ; [+1]
        9 LOADNIL                          R4
       10 SETTABLEKS                       R4 R3 K2 ["deferUpdates"]
       12 SETTABLEKS                       R1 R3 K6 ["publish"]
       14 LOADB                            R4 1
       15 SETTABLEKS                       R4 R3 K8 ["lazy"]
       17 RETURN                           R3 1

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["effects"]
        2 JUMPIF                           R3 ; [+8]
        3 NEWTABLE                         R3 0 0
        5 SETTABLEKS                       R3 R0 K0 ["effects"]
        7 NEWTABLE                         R4 0 0
        9 SETTABLEKS                       R4 R0 K1 ["effectsDirty"]
       11 GETTABLEKS                       R4 R0 K1 ["effectsDirty"]
       13 GETTABLE                         R5 R4 R1
       14 JUMPIFNOTEQKNIL                  R5 ; [+18]
       16 GETTABLEKS                       R7 R0 K4 ["effectCount"]
       18 ORK                              R6 R7 K3 [0]
       19 ADDK                             R5 R6 K2 [1]
       20 SETTABLEKS                       R5 R0 K4 ["effectCount"]
       22 SETTABLE                         R1 R3 R5
       23 JUMPIFNOT                        R2 ; [+15]
       24 GETTABLEKS                       R6 R0 K5 ["effectNames"]
       26 JUMPIF                           R6 ; [+4]
       27 NEWTABLE                         R6 0 0
       29 SETTABLEKS                       R6 R0 K5 ["effectNames"]
       31 SETTABLE                         R2 R6 R1
       32 JUMP                             ; [+6]
       33 FASTCALL1                        MATH_ABS R5 ; [+3]
       34 MOVE                             R7 R5
       35 GETIMPORT                        R6 K8 [math.abs]
       37 CALL                             R6 1 1
       38 MOVE                             R5 R6
       39 SETTABLE                         R5 R4 R1
       40 GETTABLEKS                       R6 R0 K9 ["firstDirty"]
       42 JUMPIFEQKNIL                     R6 ; [+5]
       44 GETTABLEKS                       R6 R0 K9 ["firstDirty"]
       46 JUMPIFNOTLT                      R5 R6 ; [+3]
       48 SETTABLEKS                       R5 R0 K9 ["firstDirty"]
       50 GETTABLEKS                       R6 R0 K10 ["lastDirty"]
       52 JUMPIFEQKNIL                     R6 ; [+5]
       54 GETTABLEKS                       R6 R0 K10 ["lastDirty"]
       56 JUMPIFNOTLT                      R6 R5 ; [+3]
       58 SETTABLEKS                       R5 R0 K10 ["lastDirty"]
       60 GETTABLEKS                       R6 R0 K11 ["dirty"]
       62 JUMPIF                           R6 ; [+9]
       63 LOADB                            R6 1
       64 SETTABLEKS                       R6 R0 K11 ["dirty"]
       66 GETTABLEKS                       R6 R0 K12 ["publish"]
       68 JUMPIFNOT                        R6 ; [+3]
       69 MOVE                             R7 R6
       70 MOVE                             R8 R0
       71 CALL                             R7 1 0
       72 RETURN                           R0 0

PROTO_3:
        0 SETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 3
        5 CALL                             R1 3 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+7]
        2 GETUPVAL                         R0 1
        3 SETUPVAL                         R0 2
        4 GETUPVAL                         R1 3
        5 GETUPVAL                         R2 4
        6 MOVE                             R3 R0
        7 GETUPVAL                         R4 5
        8 CALL                             R1 3 0
        9 RETURN                           R0 0

PROTO_5:
        0 SETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_7:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 LOADB                            R2 1
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R1 2
        5 GETTABLEKS                       R1 R1 K0 ["remove"]
        7 GETUPVAL                         R2 3
        8 MOVE                             R3 R0
        9 CALL                             R1 2 0
       10 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R5 R0 K0 ["lazy"]
        2 JUMPIFNOT                        R5 ; [+30]
        3 MOVE                             R5 R2
        4 LOADB                            R6 0
        5 CALL                             R5 1 0
        6 GETTABLEKS                       R5 R0 K1 ["deferredFns"]
        8 JUMPIF                           R5 ; [+8]
        9 NEWTABLE                         R5 0 0
       11 SETTABLEKS                       R5 R0 K1 ["deferredFns"]
       13 NEWTABLE                         R6 0 0
       15 SETTABLEKS                       R6 R0 K2 ["deferredNames"]
       17 FASTCALL2                        TABLE_INSERT R5 R2 ; [+5]
       19 MOVE                             R7 R5
       20 MOVE                             R8 R2
       21 GETIMPORT                        R6 K5 [table.insert]
       23 CALL                             R6 2 0
       24 GETTABLEKS                       R7 R0 K2 ["deferredNames"]
       26 FASTCALL2                        TABLE_INSERT R7 R3 ; [+4]
       28 MOVE                             R8 R3
       29 GETIMPORT                        R6 K5 [table.insert]
       31 CALL                             R6 2 0
       32 RETURN                           R0 0
       33 JUMPIFEQKNIL                     R4 ; [+29]
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K6 ["isSourceGetter"]
       38 MOVE                             R6 R4
       39 CALL                             R5 1 1
       40 JUMPIFNOT                        R5 ; [+22]
       41 GETTABLEKS                       R5 R0 K7 ["deferUpdates"]
       43 JUMPIF                           R5 ; [+19]
       44 GETUPVAL                         R5 1
       45 GETTABLEKS                       R5 R5 K8 ["PROFILE"]
       47 JUMPIFNOT                        R5 ; [+4]
       48 GETUPVAL                         R5 2
       49 GETTABLEKS                       R5 R5 K9 ["onEffectCreate"]
       51 CALL                             R5 0 0
       52 MOVE                             R6 R1
       53 GETUPVAL                         R7 0
       54 GETTABLEKS                       R7 R7 K10 ["createEffect"]
       56 MOVE                             R8 R2
       57 CALL                             R7 1 -1
       58 FASTCALL                         TABLE_INSERT ; [+2]
       59 GETIMPORT                        R5 K5 [table.insert]
       61 CALL                             R5 -1 0
       62 RETURN                           R0 0
       63 GETUPVAL                         R5 1
       64 GETTABLEKS                       R5 R5 K8 ["PROFILE"]
       66 JUMPIFNOT                        R5 ; [+4]
       67 GETUPVAL                         R5 2
       68 GETTABLEKS                       R5 R5 K9 ["onEffectCreate"]
       70 CALL                             R5 0 0
       71 LOADNIL                          R5
       72 NEWCLOSURE                       R6 P0
       73 CAPTURE                          REF R5
       74 CAPTURE                          UPVAL U3
       75 CAPTURE                          VAL R0
       76 CAPTURE                          VAL R3
       77 LOADNIL                          R7
       78 JUMPIFEQKNIL                     R4 ; [+42]
       80 GETUPVAL                         R8 4
       81 GETTABLEKS                       R8 R8 K6 ["isSourceGetter"]
       83 MOVE                             R9 R4
       84 CALL                             R8 1 1
       85 JUMPIF                           R8 ; [+6]
       86 GETUPVAL                         R8 0
       87 GETTABLEKS                       R8 R8 K6 ["isSourceGetter"]
       89 MOVE                             R9 R4
       90 CALL                             R8 1 1
       91 JUMPIFNOT                        R8 ; [+29]
       92 LOADB                            R8 1
       93 LOADNIL                          R9
       94 LOADNIL                          R10
       95 NEWCLOSURE                       R11 P1
       96 CAPTURE                          REF R8
       97 CAPTURE                          REF R10
       98 CAPTURE                          REF R5
       99 CAPTURE                          UPVAL U3
      100 CAPTURE                          VAL R0
      101 CAPTURE                          VAL R3
      102 NEWCLOSURE                       R12 P2
      103 CAPTURE                          REF R9
      104 CAPTURE                          VAL R11
      105 NEWCLOSURE                       R10 P3
      106 CAPTURE                          VAL R2
      107 CAPTURE                          VAL R12
      108 MOVE                             R13 R10
      109 MOVE                             R5 R13
      110 GETUPVAL                         R14 3
      111 MOVE                             R15 R0
      112 MOVE                             R16 R13
      113 MOVE                             R17 R3
      114 CALL                             R14 3 0
      115 NEWCLOSURE                       R7 P4
      116 CAPTURE                          REF R8
      117 CAPTURE                          REF R9
      118 CAPTURE                          VAL R11
      119 CLOSEUPVALS                      R8
      120 JUMP                             ; [+8]
      121 GETUPVAL                         R8 4
      122 GETTABLEKS                       R8 R8 K10 ["createEffect"]
      124 MOVE                             R9 R2
      125 MOVE                             R10 R6
      126 MOVE                             R11 R3
      127 CALL                             R8 3 1
      128 MOVE                             R7 R8
      129 NEWCLOSURE                       R10 P5
      130 CAPTURE                          REF R7
      131 CAPTURE                          REF R5
      132 CAPTURE                          UPVAL U5
      133 CAPTURE                          VAL R0
      134 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
      136 MOVE                             R9 R1
      137 GETIMPORT                        R8 K5 [table.insert]
      139 CALL                             R8 2 0
      140 CLOSEUPVALS                      R5
      141 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 LOADB                            R0 0
        3 SETUPVAL                         R0 0
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_11:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["remove"]
        5 GETUPVAL                         R1 2
        6 GETUPVAL                         R2 3
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_12:
        0 LOADB                            R4 1
        1 NEWCLOSURE                       R5 P0
        2 CAPTURE                          REF R4
        3 CAPTURE                          VAL R2
        4 GETUPVAL                         R6 0
        5 MOVE                             R7 R0
        6 MOVE                             R8 R5
        7 MOVE                             R9 R3
        8 CALL                             R6 3 0
        9 NEWCLOSURE                       R8 P1
       10 CAPTURE                          REF R4
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R0
       13 CAPTURE                          VAL R5
       14 FASTCALL2                        TABLE_INSERT R1 R8 ; [+4]
       16 MOVE                             R7 R1
       17 GETIMPORT                        R6 K2 [table.insert]
       19 CALL                             R6 2 0
       20 CLOSEUPVALS                      R4
       21 RETURN                           R0 0

PROTO_13:
        0 PREPVARARGS                      4
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K0 ["STATIC_READS"]
        4 JUMPIFNOT                        R4 ; [+14]
        5 GETTABLEKS                       R4 R0 K1 ["deferUpdates"]
        7 JUMPIF                           R4 ; [+11]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K2 ["isStaticRead"]
       11 MOVE                             R5 R3
       12 GETVARARGS                       R6 -1
       13 CALL                             R4 -1 1
       14 JUMPIFNOT                        R4 ; [+4]
       15 GETUPVAL                         R4 2
       16 MOVE                             R5 R2
       17 CALL                             R4 1 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R4 3
       20 MOVE                             R5 R0
       21 MOVE                             R6 R1
       22 MOVE                             R7 R2
       23 LOADNIL                          R8
       24 LOADK                            R11 K3 ["#"]
       25 FASTCALL1                        SELECT_VARARG R11 ; [+3]
       26 GETIMPORT                        R10 K5 [select]
       28 GETVARARGS                       R12 -1
       29 CALL                             R10 -1 1
       30 JUMPIFNOTEQKN                    R10 K6 [0] ; [+3]
       32 MOVE                             R9 R3
       33 JUMP                             ; [+1]
       34 LOADNIL                          R9
       35 CALL                             R4 5 0
       36 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R2 R0 K0 ["lazy"]
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R0 0
        4 LOADB                            R2 0
        5 SETTABLEKS                       R2 R0 K0 ["lazy"]
        7 GETTABLEKS                       R2 R0 K1 ["deferredFns"]
        9 GETTABLEKS                       R3 R0 K2 ["deferredNames"]
       11 LOADNIL                          R4
       12 SETTABLEKS                       R4 R0 K1 ["deferredFns"]
       14 LOADNIL                          R4
       15 SETTABLEKS                       R4 R0 K2 ["deferredNames"]
       17 JUMPIFNOT                        R2 ; [+12]
       18 MOVE                             R4 R2
       19 LOADNIL                          R5
       20 LOADNIL                          R6
       21 FORGPREP                         R4
       22 GETUPVAL                         R9 0
       23 MOVE                             R10 R0
       24 MOVE                             R11 R1
       25 MOVE                             R12 R8
       26 GETTABLE                         R13 R3 R7
       27 CALL                             R9 4 0
       28 FORGLOOP                         R4 2 ; [-7]
       30 RETURN                           R0 0

PROTO_15:
        0 LOADNIL                          R5
        1 MOVE                             R8 R3
        2 MOVE                             R6 R4
        3 LOADN                            R7 1
        4 FORNPREP                         R6
        5 GETTABLE                         R9 R1 R8
        6 JUMPIFNOT                        R9 ; [+15]
        7 GETTABLE                         R10 R2 R9
        8 LOADN                            R11 0
        9 JUMPIFNOTLT                      R11 R10 ; [+12]
       11 MINUS                            R10 R8
       12 SETTABLE                         R10 R2 R9
       13 JUMPIFNOTEQKNIL                  R5 ; [+8]
       15 GETTABLEKS                       R10 R0 K0 ["effectNames"]
       17 JUMPIFNOT                        R10 ; [+2]
       18 GETTABLE                         R11 R10 R9
       19 JUMP                             ; [+1]
       20 LOADNIL                          R11
       21 ORK                              R5 R11 K1 ["?"]
       22 FORNLOOP                         R6
       23 GETUPVAL                         R6 0
       24 GETTABLEKS                       R6 R6 K2 ["warn"]
       26 LOADK                            R8 K3 ["Blox: effects kept marking each other dirty for %* passes of one flush; "]
       27 LOADN                            R10 100
       28 NAMECALL                         R8 R8 K4 ["format"]
       30 CALL                             R8 2 1
       31 LOADK                            R9 K5 ["stopped with '%*' still pending"]
       32 ORK                              R11 R5 K1 ["?"]
       33 NAMECALL                         R9 R9 K4 ["format"]
       35 CALL                             R9 2 1
       36 CONCAT                           R7 R8 R9
       37 CALL                             R6 1 0
       38 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["effects"]
        2 JUMPIF                           R1 ; [+4]
        3 LOADB                            R2 0
        4 SETTABLEKS                       R2 R0 K1 ["dirty"]
        6 RETURN                           R0 0
        7 GETTABLEKS                       R2 R0 K2 ["effectsDirty"]
        9 GETTABLEKS                       R3 R0 K3 ["firstDirty"]
       11 LOADN                            R4 0
       12 JUMPIFEQKNIL                     R3 ; [+69]
       14 GETTABLEKS                       R5 R0 K4 ["lastDirty"]
       16 LOADNIL                          R6
       17 SETTABLEKS                       R6 R0 K3 ["firstDirty"]
       19 LOADNIL                          R6
       20 SETTABLEKS                       R6 R0 K4 ["lastDirty"]
       22 ADDK                             R4 R4 K5 [1]
       23 LOADN                            R6 100
       24 JUMPIFNOTLT                      R6 R4 ; [+9]
       26 GETUPVAL                         R6 0
       27 MOVE                             R7 R0
       28 MOVE                             R8 R1
       29 MOVE                             R9 R2
       30 MOVE                             R10 R3
       31 MOVE                             R11 R5
       32 CALL                             R6 5 0
       33 JUMP                             ; [+48]
       34 MOVE                             R8 R3
       35 MOVE                             R6 R5
       36 LOADN                            R7 1
       37 FORNPREP                         R6
       38 GETTABLE                         R9 R1 R8
       39 JUMPIFNOT                        R9 ; [+38]
       40 GETTABLE                         R10 R2 R9
       41 LOADN                            R11 0
       42 JUMPIFNOTLT                      R11 R10 ; [+35]
       44 MINUS                            R10 R8
       45 SETTABLE                         R10 R2 R9
       46 GETUPVAL                         R10 1
       47 GETTABLEKS                       R10 R10 K6 ["setImperativeContext"]
       49 MOVE                             R11 R0
       50 CALL                             R10 1 1
       51 MOVE                             R12 R9
       52 FASTPCALL                        pcall 1 ; [+2]
       53 GETIMPORT                        R11 K8 [pcall]
       55 CALL                             R11 1 2
       56 GETUPVAL                         R13 1
       57 GETTABLEKS                       R13 R13 K9 ["restoreImperativeContext"]
       59 MOVE                             R14 R10
       60 CALL                             R13 1 0
       61 JUMPIF                           R11 ; [+16]
       62 GETTABLEKS                       R13 R0 K10 ["effectNames"]
       64 JUMPIFNOT                        R13 ; [+2]
       65 GETTABLE                         R14 R13 R9
       66 JUMP                             ; [+1]
       67 LOADNIL                          R14
       68 GETUPVAL                         R15 2
       69 GETTABLEKS                       R15 R15 K11 ["warn"]
       71 LOADK                            R16 K12 ["Blox: Error occurred while flushing effect '%*'"]
       72 ORK                              R18 R14 K13 ["?"]
       73 NAMECALL                         R16 R16 K14 ["format"]
       75 CALL                             R16 2 1
       76 MOVE                             R17 R12
       77 CALL                             R15 2 0
       78 FORNLOOP                         R6
       79 GETTABLEKS                       R3 R0 K3 ["firstDirty"]
       81 JUMPBACK                         ; [-70]
       82 LOADB                            R5 0
       83 SETTABLEKS                       R5 R0 K1 ["dirty"]
       85 GETTABLEKS                       R5 R0 K15 ["needsCompaction"]
       87 JUMPIFNOT                        R5 ; [+5]
       88 GETUPVAL                         R5 3
       89 GETTABLEKS                       R5 R5 K16 ["compact"]
       91 MOVE                             R6 R0
       92 CALL                             R5 1 0
       93 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["state"]
       11 GETTABLEKS                       R2 R2 K6 ["Signals"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K5 ["state"]
       18 GETTABLEKS                       R3 R3 K7 ["FastSignals"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K4 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Debug"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K4 [require]
       28 GETTABLEKS                       R5 R0 K9 ["runtime"]
       30 GETTABLEKS                       R5 R5 K10 ["Api"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K4 [require]
       35 GETTABLEKS                       R6 R0 K11 ["monitor"]
       37 GETTABLEKS                       R6 R6 K12 ["Profiler"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K4 [require]
       42 GETIMPORT                        R7 K1 [script]
       44 GETTABLEKS                       R7 R7 K2 ["Parent"]
       46 GETTABLEKS                       R7 R7 K13 ["EffectRegistry"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K4 [require]
       51 GETIMPORT                        R8 K1 [script]
       53 GETTABLEKS                       R8 R8 K2 ["Parent"]
       55 GETTABLEKS                       R8 R8 K14 ["runStaticRead"]
       57 CALL                             R7 1 1
       58 DUPCLOSURE                       R8 K15 [PROTO_0]
       59 DUPCLOSURE                       R9 K16 [PROTO_1]
       60 DUPCLOSURE                       R10 K17 [PROTO_2]
       61 DUPCLOSURE                       R11 K18 [PROTO_9]
       62 CAPTURE                          VAL R2
       63 CAPTURE                          VAL R3
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R10
       66 CAPTURE                          VAL R1
       67 CAPTURE                          VAL R6
       68 DUPCLOSURE                       R12 K19 [PROTO_12]
       69 CAPTURE                          VAL R10
       70 CAPTURE                          VAL R6
       71 DUPCLOSURE                       R13 K20 [PROTO_13]
       72 CAPTURE                          VAL R3
       73 CAPTURE                          VAL R4
       74 CAPTURE                          VAL R7
       75 CAPTURE                          VAL R11
       76 DUPCLOSURE                       R14 K21 [PROTO_14]
       77 CAPTURE                          VAL R11
       78 DUPCLOSURE                       R15 K22 [PROTO_15]
       79 CAPTURE                          VAL R3
       80 DUPCLOSURE                       R16 K23 [PROTO_16]
       81 CAPTURE                          VAL R15
       82 CAPTURE                          VAL R4
       83 CAPTURE                          VAL R3
       84 CAPTURE                          VAL R6
       85 DUPTABLE                         R17 K31 [{"createScope", "createLazyScope", "scopedEffect", "scopedReadEffect", "scopedOnce", "hydrateScope", "flushScope"}]
       86 SETTABLEKS                       R8 R17 K24 ["createScope"]
       88 SETTABLEKS                       R9 R17 K25 ["createLazyScope"]
       90 SETTABLEKS                       R11 R17 K26 ["scopedEffect"]
       92 SETTABLEKS                       R13 R17 K27 ["scopedReadEffect"]
       94 SETTABLEKS                       R12 R17 K28 ["scopedOnce"]
       96 SETTABLEKS                       R14 R17 K29 ["hydrateScope"]
       98 SETTABLEKS                       R16 R17 K30 ["flushScope"]
      100 RETURN                           R17 1
