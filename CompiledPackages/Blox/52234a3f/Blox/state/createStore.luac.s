PROTO_0:
        0 MOVE                             R2 R0
        1 MOVE                             R3 R1
        2 LOADNIL                          R4
        3 LOADNIL                          R5
        4 FORGPREP                         R3
        5 GETUPVAL                         R8 0
        6 MOVE                             R9 R7
        7 CALL                             R8 1 1
        8 JUMPIFNOT                        R8 ; [+5]
        9 MOVE                             R8 R7
       10 MOVE                             R9 R2
       11 CALL                             R8 1 1
       12 MOVE                             R2 R8
       13 JUMP                             ; [+1]
       14 GETTABLE                         R2 R2 R7
       15 JUMPIFNOTEQKNIL                  R2 ; [+3]
       17 LOADNIL                          R8
       18 RETURN                           R8 1
       19 FORGLOOP                         R3 2 ; [-15]
       21 RETURN                           R2 1

PROTO_1:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+16]
        7 JUMPIFNOTEQ                      R0 R1 ; [+14]
        9 GETUPVAL                         R3 0
       10 GETTABLE                         R2 R3 R0
       11 JUMPIFNOT                        R2 ; [+8]
       12 GETUPVAL                         R4 1
       13 GETTABLEN                        R3 R4 1
       14 JUMPIFNOTLT                      R3 R2 ; [+5]
       16 GETUPVAL                         R3 1
       17 SETTABLEN                        R2 R3 1
       18 LOADB                            R3 0
       19 RETURN                           R3 1
       20 LOADB                            R3 1
       21 RETURN                           R3 1
       22 JUMPIFEQ                         R0 R1 ; [+2]
       24 LOADB                            R2 0 +1
       25 LOADB                            R2 1
       26 RETURN                           R2 1

PROTO_2:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETUPVAL                         R3 1
        4 GETTABLEN                        R2 R3 1
        5 JUMPIFNOTLT                      R2 R1 ; [+5]
        7 GETUPVAL                         R2 1
        8 SETTABLEN                        R1 R2 1
        9 LOADB                            R2 1
       10 RETURN                           R2 1
       11 MOVE                             R2 R0
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 FASTCALL1                        TYPEOF R6 ; [+3]
       16 MOVE                             R8 R6
       17 GETIMPORT                        R7 K1 [typeof]
       19 CALL                             R7 1 1
       20 JUMPIFNOTEQKS                    R7 K2 ["table"] ; [+7]
       22 GETUPVAL                         R7 2
       23 MOVE                             R8 R6
       24 CALL                             R7 1 1
       25 JUMPIFNOT                        R7 ; [+2]
       26 LOADB                            R7 1
       27 RETURN                           R7 1
       28 FORGLOOP                         R2 2 ; [-14]
       30 LOADB                            R2 0
       31 RETURN                           R2 1

PROTO_4:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+12]
        7 JUMPIFNOTEQ                      R0 R1 ; [+10]
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R2
       13 MOVE                             R4 R2
       14 MOVE                             R5 R0
       15 CALL                             R4 1 1
       16 NOT                              R3 R4
       17 RETURN                           R3 1
       18 JUMPIFEQ                         R0 R1 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 RETURN                           R2 1

PROTO_5:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 CALL                             R1 2 1
        7 RETURN                           R1 1

PROTO_7:
        0 NEWTABLE                         R5 0 1
        2 LOADN                            R6 0
        3 SETLIST                          R5 R6 1 [1]
        5 NEWCLOSURE                       R4 P0
        6 CAPTURE                          VAL R3
        7 CAPTURE                          VAL R5
        8 GETUPVAL                         R5 0
        9 NEWCLOSURE                       R6 P1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R1
       13 CAPTURE                          VAL R2
       14 MOVE                             R7 R4
       15 CALL                             R5 2 -1
       16 RETURN                           R5 -1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 CALL                             R1 2 1
        7 RETURN                           R1 1

PROTO_9:
        0 NEWTABLE                         R5 0 1
        2 LOADN                            R6 0
        3 SETLIST                          R5 R6 1 [1]
        5 NEWCLOSURE                       R4 P0
        6 CAPTURE                          VAL R3
        7 CAPTURE                          VAL R5
        8 GETUPVAL                         R5 0
        9 NEWCLOSURE                       R6 P1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R1
       13 CAPTURE                          VAL R2
       14 MOVE                             R7 R4
       15 CALL                             R5 2 -1
       16 RETURN                           R5 -1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQ                      R1 R2 ; [+3]
        3 GETUPVAL                         R2 1
        4 RETURN                           R2 1
        5 GETUPVAL                         R2 2
        6 JUMPIF                           R2 ; [+20]
        7 GETUPVAL                         R2 3
        8 GETUPVAL                         R3 1
        9 CALL                             R2 1 0
       10 GETUPVAL                         R2 4
       11 JUMPIFNOT                        R2 ; [+8]
       12 GETUPVAL                         R2 5
       13 GETUPVAL                         R3 6
       14 GETUPVAL                         R4 7
       15 GETUPVAL                         R5 1
       16 GETUPVAL                         R6 8
       17 CALL                             R2 4 1
       18 SETUPVAL                         R2 2
       19 JUMP                             ; [+7]
       20 GETUPVAL                         R2 9
       21 GETUPVAL                         R3 6
       22 GETUPVAL                         R4 7
       23 GETUPVAL                         R5 1
       24 GETUPVAL                         R6 8
       25 CALL                             R2 4 1
       26 SETUPVAL                         R2 2
       27 GETUPVAL                         R2 2
       28 MOVE                             R3 R1
       29 CALL                             R2 1 -1
       30 RETURN                           R2 -1

PROTO_11:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["new"]
        4 GETUPVAL                         R2 1
        5 GETUPVAL                         R3 2
        6 GETUPVAL                         R4 3
        7 GETUPVAL                         R5 4
        8 GETUPVAL                         R6 5
        9 CALL                             R1 5 1
       10 GETUPVAL                         R3 6
       11 GETTABLE                         R2 R1 R3
       12 MOVE                             R3 R1
       13 GETVARARGS                       R4 -1
       14 CALL                             R2 -1 -1
       15 RETURN                           R2 -1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["batchingSetters"]
        3 GETUPVAL                         R3 1
        4 LOADB                            R4 1
        5 SETTABLE                         R4 R2 R3
        6 MOVE                             R4 R1
        7 GETUPVAL                         R5 2
        8 FASTPCALL                        pcall 2 ; [+2]
        9 GETIMPORT                        R3 K2 [pcall]
       11 CALL                             R3 2 2
       12 GETUPVAL                         R5 1
       13 LOADNIL                          R6
       14 SETTABLE                         R6 R2 R5
       15 GETUPVAL                         R5 1
       16 GETUPVAL                         R7 3
       17 GETUPVAL                         R8 4
       18 CALL                             R7 1 1
       19 ADDK                             R6 R7 K3 [1]
       20 CALL                             R5 1 0
       21 JUMPIF                           R3 ; [+4]
       22 GETIMPORT                        R5 K5 [error]
       24 MOVE                             R6 R4
       25 CALL                             R5 1 0
       26 RETURN                           R0 0

PROTO_13:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETUPVAL                         R3 0
        3 CALL                             R2 1 1
        4 FASTCALL2                        TABLE_INSERT R2 R1 ; [+5]
        6 MOVE                             R4 R2
        7 MOVE                             R5 R1
        8 GETIMPORT                        R3 K4 [table.insert]
       10 CALL                             R3 2 0
       11 GETUPVAL                         R3 1
       12 GETUPVAL                         R4 2
       13 GETUPVAL                         R5 3
       14 MOVE                             R6 R2
       15 GETUPVAL                         R7 4
       16 GETUPVAL                         R8 5
       17 GETUPVAL                         R9 6
       18 GETUPVAL                         R10 7
       19 CALL                             R3 7 -1
       20 RETURN                           R3 -1

PROTO_14:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+16]
        7 LOADN                            R4 1
        8 LOADN                            R5 2
        9 NAMECALL                         R2 R1 K3 ["sub"]
       11 CALL                             R2 3 1
       12 JUMPIFNOTEQKS                    R2 K4 ["$$"] ; [+9]
       14 GETUPVAL                         R3 0
       15 FASTCALL2                        RAWGET R3 R1 ; [+4]
       17 MOVE                             R4 R1
       18 GETIMPORT                        R2 K6 [rawget]
       20 CALL                             R2 2 1
       21 RETURN                           R2 1
       22 GETUPVAL                         R2 1
       23 JUMPIFNOTEQ                      R1 R2 ; [+14]
       25 GETUPVAL                         R2 2
       26 GETUPVAL                         R3 3
       27 GETUPVAL                         R4 4
       28 GETIMPORT                        R5 K9 [table.clone]
       30 GETUPVAL                         R6 5
       31 CALL                             R5 1 1
       32 GETUPVAL                         R6 6
       33 GETUPVAL                         R7 7
       34 LOADB                            R8 1
       35 GETUPVAL                         R9 8
       36 CALL                             R2 7 -1
       37 RETURN                           R2 -1
       38 GETUPVAL                         R2 8
       39 JUMPIF                           R2 ; [+33]
       40 GETUPVAL                         R3 9
       41 GETTABLE                         R2 R3 R1
       42 JUMPIFNOT                        R2 ; [+9]
       43 NEWCLOSURE                       R2 P0
       44 CAPTURE                          UPVAL U10
       45 CAPTURE                          UPVAL U4
       46 CAPTURE                          UPVAL U5
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          UPVAL U6
       49 CAPTURE                          UPVAL U7
       50 CAPTURE                          VAL R1
       51 RETURN                           R2 1
       52 JUMPIFNOTEQKS                    R1 K10 ["batch"] ; [+8]
       54 NEWCLOSURE                       R2 P1
       55 CAPTURE                          UPVAL U10
       56 CAPTURE                          UPVAL U6
       57 CAPTURE                          UPVAL U0
       58 CAPTURE                          UPVAL U11
       59 CAPTURE                          UPVAL U3
       60 RETURN                           R2 1
       61 JUMPIFNOTEQKS                    R1 K11 ["get"] ; [+11]
       63 NEWCLOSURE                       R2 P2
       64 CAPTURE                          UPVAL U5
       65 CAPTURE                          UPVAL U2
       66 CAPTURE                          UPVAL U3
       67 CAPTURE                          UPVAL U4
       68 CAPTURE                          UPVAL U6
       69 CAPTURE                          UPVAL U7
       70 CAPTURE                          UPVAL U12
       71 CAPTURE                          UPVAL U8
       72 RETURN                           R2 1
       73 GETIMPORT                        R2 K9 [table.clone]
       75 GETUPVAL                         R3 5
       76 CALL                             R2 1 1
       77 FASTCALL2                        TABLE_INSERT R2 R1 ; [+5]
       79 MOVE                             R4 R2
       80 MOVE                             R5 R1
       81 GETIMPORT                        R3 K13 [table.insert]
       83 CALL                             R3 2 0
       84 GETUPVAL                         R3 2
       85 GETUPVAL                         R4 3
       86 GETUPVAL                         R5 4
       87 MOVE                             R6 R2
       88 GETUPVAL                         R7 6
       89 GETUPVAL                         R8 7
       90 GETUPVAL                         R9 12
       91 GETUPVAL                         R10 8
       92 CALL                             R3 7 -1
       93 RETURN                           R3 -1

PROTO_15:
        0 GETIMPORT                        R3 K2 [table.clone]
        2 GETUPVAL                         R4 0
        3 CALL                             R3 1 1
        4 FASTCALL2                        TABLE_INSERT R3 R1 ; [+5]
        6 MOVE                             R5 R3
        7 MOVE                             R6 R1
        8 GETIMPORT                        R4 K4 [table.insert]
       10 CALL                             R4 2 0
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K5 ["new"]
       14 GETUPVAL                         R5 2
       15 MOVE                             R6 R3
       16 GETUPVAL                         R7 3
       17 GETUPVAL                         R8 4
       18 GETUPVAL                         R9 5
       19 CALL                             R4 5 1
       20 MOVE                             R7 R2
       21 NAMECALL                         R5 R4 K6 ["set"]
       23 CALL                             R5 2 0
       24 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R7 0
        1 MOVE                             R8 R2
        2 CALL                             R7 1 0
        3 GETUPVAL                         R7 1
        4 GETTABLEKS                       R7 R7 K0 ["SHOW_STORE_INTERNALS"]
        6 NEWTABLE                         R8 4 0
        8 JUMPIFNOT                        R7 ; [+2]
        9 MOVE                             R9 R1
       10 JUMP                             ; [+1]
       11 LOADB                            R9 1
       12 SETTABLEKS                       R9 R8 K1 ["$$store"]
       14 JUMPIFNOT                        R7 ; [+2]
       15 MOVE                             R9 R2
       16 JUMP                             ; [+1]
       17 LOADNIL                          R9
       18 SETTABLEKS                       R9 R8 K2 ["$$path"]
       20 JUMPIFNOT                        R7 ; [+2]
       21 MOVE                             R9 R0
       22 JUMP                             ; [+1]
       23 LOADNIL                          R9
       24 SETTABLEKS                       R9 R8 K3 ["$$version"]
       26 LOADNIL                          R9
       27 DUPTABLE                         R10 K6 [{"__call", "__index"}]
       28 NEWCLOSURE                       R11 P0
       29 CAPTURE                          VAL R3
       30 CAPTURE                          VAL R2
       31 CAPTURE                          REF R9
       32 CAPTURE                          UPVAL U2
       33 CAPTURE                          VAL R5
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          VAL R0
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R4
       38 CAPTURE                          UPVAL U4
       39 SETTABLEKS                       R11 R10 K4 ["__call"]
       41 NEWCLOSURE                       R11 P1
       42 CAPTURE                          VAL R8
       43 CAPTURE                          UPVAL U5
       44 CAPTURE                          UPVAL U6
       45 CAPTURE                          VAL R0
       46 CAPTURE                          VAL R1
       47 CAPTURE                          VAL R2
       48 CAPTURE                          VAL R3
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R6
       51 CAPTURE                          UPVAL U7
       52 CAPTURE                          UPVAL U8
       53 CAPTURE                          UPVAL U9
       54 CAPTURE                          VAL R5
       55 SETTABLEKS                       R11 R10 K5 ["__index"]
       57 JUMPIF                           R6 ; [+9]
       58 NEWCLOSURE                       R11 P2
       59 CAPTURE                          VAL R2
       60 CAPTURE                          UPVAL U8
       61 CAPTURE                          VAL R1
       62 CAPTURE                          VAL R0
       63 CAPTURE                          VAL R3
       64 CAPTURE                          VAL R4
       65 SETTABLEKS                       R11 R10 K7 ["__newindex"]
       67 FASTCALL2                        SETMETATABLE R8 R10 ; [+5]
       69 MOVE                             R12 R8
       70 MOVE                             R13 R10
       71 GETIMPORT                        R11 K9 [setmetatable]
       73 CALL                             R11 2 1
       74 CLOSEUPVALS                      R9
       75 RETURN                           R11 1

PROTO_17:
        0 MOVE                             R1 R0
        1 GETUPVAL                         R2 0
        2 CALL                             R1 1 1
        3 FASTCALL2K                       ASSERT R1 K0 ; [+5]
        5 MOVE                             R3 R1
        6 LOADK                            R4 K0 ["Failed to get path from cursor for store update. Did you pass a cursor to the same store?"]
        7 GETIMPORT                        R2 K2 [assert]
        9 CALL                             R2 2 0
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K3 ["new"]
       13 GETUPVAL                         R3 2
       14 MOVE                             R4 R1
       15 GETUPVAL                         R5 3
       16 GETUPVAL                         R6 0
       17 GETUPVAL                         R7 4
       18 CALL                             R2 5 -1
       19 RETURN                           R2 -1

PROTO_18:
        0 MOVE                             R2 R1
        1 JUMPIFNOT                        R2 ; [+2]
        2 GETTABLEKS                       R2 R1 K0 ["readonly"]
        4 GETUPVAL                         R3 0
        5 LOADN                            R4 0
        6 CALL                             R3 1 2
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R5 R5 K1 ["peek"]
       10 MOVE                             R6 R0
       11 CALL                             R5 1 1
       12 NEWTABLE                         R7 0 0
       14 DUPTABLE                         R8 K4 [{["__mode"] = "k"}]
       15 FASTCALL2                        SETMETATABLE R7 R8 ; [+3]
       17 GETIMPORT                        R6 K6 [setmetatable]
       19 CALL                             R6 2 1
       20 GETUPVAL                         R7 2
       21 MOVE                             R8 R3
       22 MOVE                             R9 R5
       23 NEWTABLE                         R10 0 0
       25 MOVE                             R11 R4
       26 MOVE                             R12 R6
       27 LOADNIL                          R13
       28 MOVE                             R14 R2
       29 CALL                             R7 7 1
       30 JUMPIFNOT                        R2 ; [+7]
       31 NEWCLOSURE                       R8 P0
       32 CAPTURE                          VAL R4
       33 CAPTURE                          UPVAL U3
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R3
       36 CAPTURE                          VAL R6
       37 RETURN                           R7 2
       38 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Debug"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K4 [require]
       14 GETTABLEKS                       R3 R0 K6 ["state"]
       16 GETTABLEKS                       R3 R3 K7 ["Signals"]
       18 CALL                             R2 1 1
       19 GETTABLEKS                       R3 R2 K8 ["isCallable"]
       21 GETIMPORT                        R4 K4 [require]
       23 GETTABLEKS                       R5 R0 K9 ["util"]
       25 GETTABLEKS                       R5 R5 K10 ["pretty"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K4 [require]
       30 GETTABLEKS                       R6 R0 K6 ["state"]
       32 GETTABLEKS                       R6 R6 K11 ["StoreWriter"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K4 [require]
       37 GETTABLEKS                       R7 R0 K6 ["state"]
       39 GETTABLEKS                       R7 R7 K12 ["StoreMatchers"]
       41 CALL                             R6 1 1
       42 GETTABLEKS                       R7 R6 K13 ["deep"]
       44 GETIMPORT                        R8 K4 [require]
       46 GETTABLEKS                       R9 R0 K14 ["monitor"]
       48 GETTABLEKS                       R9 R9 K15 ["Profiler"]
       50 CALL                             R8 1 1
       51 GETTABLEKS                       R9 R8 K16 ["onCursorCreate"]
       53 GETTABLEKS                       R10 R8 K17 ["onCursorComputedCreate"]
       55 GETIMPORT                        R11 K4 [require]
       57 GETTABLEKS                       R12 R0 K18 ["types"]
       59 CALL                             R11 1 1
       60 GETTABLEKS                       R12 R2 K19 ["createComputed"]
       62 GETTABLEKS                       R13 R2 K20 ["createSignal"]
       64 GETTABLEKS                       R14 R2 K21 ["peek"]
       66 DUPCLOSURE                       R15 K22 [PROTO_0]
       67 CAPTURE                          VAL R3
       68 DUPCLOSURE                       R16 K23 [PROTO_2]
       69 DUPCLOSURE                       R17 K24 [PROTO_5]
       70 DUPCLOSURE                       R18 K25 [PROTO_7]
       71 CAPTURE                          VAL R12
       72 CAPTURE                          VAL R15
       73 DUPCLOSURE                       R19 K26 [PROTO_9]
       74 CAPTURE                          VAL R12
       75 CAPTURE                          VAL R15
       76 DUPTABLE                         R20 K37 [{["set"] = True, ["insert"] = True, ["sort"] = True, ["shuffle"] = True, ["remove"] = True, ["delete"] = True, ["add"] = True, ["markDirty"] = True, ["write"] = True}]
       77 DUPCLOSURE                       R21 K38 [PROTO_16]
       78 CAPTURE                          VAL R9
       79 CAPTURE                          VAL R1
       80 CAPTURE                          VAL R10
       81 CAPTURE                          VAL R19
       82 CAPTURE                          VAL R18
       83 CAPTURE                          VAL R7
       84 CAPTURE                          VAL R21
       85 CAPTURE                          VAL R20
       86 CAPTURE                          VAL R5
       87 CAPTURE                          VAL R14
       88 DUPCLOSURE                       R22 K39 [PROTO_18]
       89 CAPTURE                          VAL R13
       90 CAPTURE                          VAL R2
       91 CAPTURE                          VAL R21
       92 CAPTURE                          VAL R5
       93 RETURN                           R22 1
