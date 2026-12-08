PROTO_0:
        0 DUPTABLE                         R5 K12 [{[1] = True, ["mounted"] = False, ["depth"], ["scheduled"] = False, ["dirty"] = False, ["parent"], ["deferUpdates"], ["host"], ["childOrder"], ["publish"]}]
        1 SETTABLEKS                       R0 R5 K4 ["depth"]
        3 SETTABLEKS                       R1 R5 K7 ["parent"]
        5 JUMPIFNOT                        R1 ; [+3]
        6 GETTABLEKS                       R6 R1 K8 ["deferUpdates"]
        8 JUMP                             ; [+1]
        9 LOADNIL                          R6
       10 SETTABLEKS                       R6 R5 K8 ["deferUpdates"]
       12 SETTABLEKS                       R2 R5 K9 ["host"]
       14 SETTABLEKS                       R3 R5 K10 ["childOrder"]
       16 SETTABLEKS                       R4 R5 K11 ["publish"]
       18 RETURN                           R5 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+26]
        4 SETUPVAL                         R0 1
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K2 ["effectCount"]
        8 ORK                              R2 R3 K1 [0]
        9 ADDK                             R1 R2 K0 [1]
       10 GETUPVAL                         R2 2
       11 SETTABLEKS                       R1 R2 K2 ["effectCount"]
       13 GETUPVAL                         R2 3
       14 SETTABLE                         R0 R2 R1
       15 GETUPVAL                         R2 4
       16 JUMPIFNOT                        R2 ; [+18]
       17 GETUPVAL                         R2 2
       18 GETTABLEKS                       R2 R2 K3 ["effectNames"]
       20 JUMPIF                           R2 ; [+5]
       21 NEWTABLE                         R2 0 0
       23 GETUPVAL                         R3 2
       24 SETTABLEKS                       R2 R3 K3 ["effectNames"]
       26 GETUPVAL                         R3 4
       27 SETTABLE                         R3 R2 R0
       28 JUMP                             ; [+6]
       29 FASTCALL1                        MATH_ABS R1 ; [+3]
       30 MOVE                             R3 R1
       31 GETIMPORT                        R2 K6 [math.abs]
       33 CALL                             R2 1 1
       34 MOVE                             R1 R2
       35 GETUPVAL                         R2 0
       36 SETTABLE                         R1 R2 R0
       37 GETUPVAL                         R2 2
       38 GETTABLEKS                       R2 R2 K7 ["firstDirty"]
       40 JUMPIFEQKNIL                     R2 ; [+6]
       42 GETUPVAL                         R2 2
       43 GETTABLEKS                       R2 R2 K7 ["firstDirty"]
       45 JUMPIFNOTLT                      R1 R2 ; [+4]
       47 GETUPVAL                         R2 2
       48 SETTABLEKS                       R1 R2 K7 ["firstDirty"]
       50 GETUPVAL                         R2 2
       51 GETTABLEKS                       R2 R2 K8 ["lastDirty"]
       53 JUMPIFEQKNIL                     R2 ; [+6]
       55 GETUPVAL                         R2 2
       56 GETTABLEKS                       R2 R2 K8 ["lastDirty"]
       58 JUMPIFNOTLT                      R2 R1 ; [+4]
       60 GETUPVAL                         R2 2
       61 SETTABLEKS                       R1 R2 K8 ["lastDirty"]
       63 GETUPVAL                         R2 2
       64 GETTABLEKS                       R2 R2 K9 ["dirty"]
       66 JUMPIF                           R2 ; [+9]
       67 GETUPVAL                         R2 2
       68 LOADB                            R3 1
       69 SETTABLEKS                       R3 R2 K9 ["dirty"]
       71 GETUPVAL                         R2 5
       72 JUMPIFNOT                        R2 ; [+3]
       73 GETUPVAL                         R2 5
       74 GETUPVAL                         R3 2
       75 CALL                             R2 1 0
       76 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R0 2
        5 GETTABLEKS                       R0 R0 K0 ["remove"]
        7 GETUPVAL                         R1 3
        8 GETUPVAL                         R2 1
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R4 R0 K0 ["effects"]
        2 JUMPIF                           R4 ; [+8]
        3 NEWTABLE                         R4 0 0
        5 SETTABLEKS                       R4 R0 K0 ["effects"]
        7 NEWTABLE                         R5 0 0
        9 SETTABLEKS                       R5 R0 K1 ["effectsDirty"]
       11 GETTABLEKS                       R5 R0 K1 ["effectsDirty"]
       13 GETTABLEKS                       R6 R0 K2 ["publish"]
       15 LOADNIL                          R7
       16 MOVE                             R8 R3
       17 JUMPIF                           R8 ; [+7]
       18 GETTABLEKS                       R8 R0 K3 ["disposal"]
       20 JUMPIF                           R8 ; [+4]
       21 NEWTABLE                         R8 0 0
       23 SETTABLEKS                       R8 R0 K3 ["disposal"]
       25 NEWCLOSURE                       R9 P0
       26 CAPTURE                          VAL R5
       27 CAPTURE                          REF R7
       28 CAPTURE                          VAL R0
       29 CAPTURE                          REF R4
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R6
       32 GETUPVAL                         R10 0
       33 GETTABLEKS                       R10 R10 K4 ["PROFILE"]
       35 JUMPIFNOT                        R10 ; [+4]
       36 GETUPVAL                         R10 1
       37 GETTABLEKS                       R10 R10 K5 ["onEffectCreate"]
       39 CALL                             R10 0 0
       40 GETUPVAL                         R10 2
       41 GETTABLEKS                       R10 R10 K6 ["createEffect"]
       43 MOVE                             R11 R1
       44 MOVE                             R12 R9
       45 MOVE                             R13 R2
       46 CALL                             R10 3 1
       47 NEWCLOSURE                       R13 P1
       48 CAPTURE                          VAL R10
       49 CAPTURE                          REF R7
       50 CAPTURE                          UPVAL U3
       51 CAPTURE                          VAL R0
       52 FASTCALL2                        TABLE_INSERT R8 R13 ; [+4]
       54 MOVE                             R12 R8
       55 GETIMPORT                        R11 K9 [table.insert]
       57 CALL                             R11 2 0
       58 CLOSEUPVALS                      R4
       59 RETURN                           R0 0

PROTO_4:
        0 PREPVARARGS                      4
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K0 ["STATIC_READS"]
        4 JUMPIFNOT                        R4 ; [+11]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K1 ["isStaticRead"]
        8 MOVE                             R5 R3
        9 GETVARARGS                       R6 -1
       10 CALL                             R4 -1 1
       11 JUMPIFNOT                        R4 ; [+4]
       12 GETUPVAL                         R4 2
       13 MOVE                             R5 R1
       14 CALL                             R4 1 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R4 3
       17 MOVE                             R5 R0
       18 MOVE                             R6 R1
       19 LOADNIL                          R7
       20 MOVE                             R8 R2
       21 CALL                             R4 4 0
       22 RETURN                           R0 0

PROTO_5:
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

PROTO_6:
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

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["deferredEffects"]
        2 JUMPIFNOT                        R2 ; [+3]
        3 LENGTH                           R3 R2
        4 JUMPIFNOTEQKN                    R3 K1 [0] ; [+2]
        6 RETURN                           R0 0
        7 LOADNIL                          R3
        8 SETTABLEKS                       R3 R0 K0 ["deferredEffects"]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K2 ["setContext"]
       13 MOVE                             R4 R0
       14 MOVE                             R5 R1
       15 CALL                             R3 2 2
       16 MOVE                             R5 R2
       17 LOADNIL                          R6
       18 LOADNIL                          R7
       19 FORGPREP                         R5
       20 GETUPVAL                         R10 0
       21 GETTABLEKS                       R10 R10 K3 ["effect"]
       23 GETTABLEKS                       R11 R9 K4 ["fn"]
       25 GETTABLEKS                       R12 R9 K5 ["debugName"]
       27 CALL                             R10 2 0
       28 FORGLOOP                         R5 2 ; [-9]
       30 GETUPVAL                         R5 0
       31 GETTABLEKS                       R5 R5 K6 ["restoreContext"]
       33 MOVE                             R6 R3
       34 MOVE                             R7 R4
       35 CALL                             R5 2 0
       36 RETURN                           R0 0

PROTO_8:
        0 LOADB                            R2 0
        1 SETTABLEKS                       R2 R0 K0 ["mounted"]
        3 GETTABLEKS                       R2 R0 K1 ["children"]
        5 JUMPIFNOT                        R2 ; [+16]
        6 MOVE                             R3 R2
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 FASTCALL1                        TYPEOF R7 ; [+3]
       11 MOVE                             R9 R7
       12 GETIMPORT                        R8 K3 [typeof]
       14 CALL                             R8 1 1
       15 JUMPIFNOTEQKS                    R8 K4 ["Instance"] ; [+4]
       17 NAMECALL                         R8 R7 K5 ["Destroy"]
       19 CALL                             R8 1 0
       20 FORGLOOP                         R3 2 ; [-11]
       22 GETTABLEKS                       R3 R0 K6 ["elements"]
       24 JUMPIFNOT                        R3 ; [+13]
       25 MOVE                             R4 R3
       26 LOADNIL                          R5
       27 LOADNIL                          R6
       28 FORGPREP                         R4
       29 LOADB                            R9 0
       30 SETTABLEKS                       R9 R8 K7 ["alive"]
       32 JUMPIFNOT                        R1 ; [+3]
       33 MOVE                             R9 R1
       34 MOVE                             R10 R8
       35 CALL                             R9 1 0
       36 FORGLOOP                         R4 2 ; [-8]
       38 GETTABLEKS                       R4 R0 K8 ["disposal"]
       40 JUMPIFNOT                        R4 ; [+8]
       41 MOVE                             R5 R4
       42 LOADNIL                          R6
       43 LOADNIL                          R7
       44 FORGPREP                         R5
       45 MOVE                             R10 R9
       46 CALL                             R10 0 0
       47 FORGLOOP                         R5 2 ; [-3]
       49 GETTABLEKS                       R5 R0 K9 ["disposeFn"]
       51 JUMPIFNOT                        R5 ; [+3]
       52 GETTABLEKS                       R5 R0 K9 ["disposeFn"]
       54 CALL                             R5 0 0
       55 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["mountFn"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["props"]
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["childOrder"]
       10 GETUPVAL                         R4 0
       11 GETUPVAL                         R5 2
       12 GETUPVAL                         R6 3
       13 CALL                             R0 6 0
       14 RETURN                           R0 0

PROTO_10:
        0 GETIMPORT                        R1 K2 [debug.traceback]
        2 FASTCALL1                        TOSTRING R0 ; [+3]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R2 K4 [tostring]
        6 CALL                             R2 1 1
        7 LOADN                            R3 2
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_11:
        0 LOADB                            R2 0
        1 SETTABLEKS                       R2 R0 K0 ["scheduled"]
        3 GETTABLEKS                       R2 R0 K1 ["alive"]
        5 JUMPIF                           R2 ; [+8]
        6 GETTABLEKS                       R2 R0 K2 ["mounted"]
        8 JUMPIFNOT                        R2 ; [+4]
        9 GETUPVAL                         R2 0
       10 MOVE                             R3 R0
       11 MOVE                             R4 R1
       12 CALL                             R2 2 0
       13 RETURN                           R0 0
       14 GETTABLEKS                       R2 R0 K2 ["mounted"]
       16 JUMPIF                           R2 ; [+52]
       17 LOADB                            R2 1
       18 SETTABLEKS                       R2 R0 K2 ["mounted"]
       20 GETTABLEKS                       R2 R0 K3 ["disposal"]
       22 JUMPIF                           R2 ; [+4]
       23 NEWTABLE                         R2 0 0
       25 SETTABLEKS                       R2 R0 K3 ["disposal"]
       27 GETTABLEKS                       R3 R0 K4 ["host"]
       29 GETUPVAL                         R4 1
       30 GETTABLEKS                       R4 R4 K5 ["setContext"]
       32 MOVE                             R5 R0
       33 MOVE                             R6 R1
       34 CALL                             R4 2 2
       35 LOADB                            R6 1
       36 LOADNIL                          R7
       37 GETTABLEKS                       R8 R0 K6 ["mountFn"]
       39 JUMPIFNOT                        R8 ; [+12]
       40 NEWCLOSURE                       R9 P0
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R3
       43 CAPTURE                          REF R2
       44 CAPTURE                          VAL R1
       45 DUPCLOSURE                       R10 K7 [PROTO_10]
       46 FASTPCALL                        xpcall 2 ; [+2]
       47 GETIMPORT                        R8 K9 [xpcall]
       49 CALL                             R8 2 2
       50 MOVE                             R6 R8
       51 MOVE                             R7 R9
       52 GETUPVAL                         R8 1
       53 GETTABLEKS                       R8 R8 K10 ["restoreContext"]
       55 MOVE                             R9 R4
       56 MOVE                             R10 R5
       57 CALL                             R8 2 0
       58 JUMPIF                           R6 ; [+5]
       59 GETIMPORT                        R8 K12 [error]
       61 MOVE                             R9 R7
       62 LOADN                            R10 0
       63 CALL                             R8 2 0
       64 GETUPVAL                         R8 2
       65 MOVE                             R9 R0
       66 MOVE                             R10 R1
       67 CALL                             R8 2 0
       68 CLOSEUPVALS                      R2
       69 GETTABLEKS                       R2 R0 K13 ["dirty"]
       71 JUMPIFNOT                        R2 ; [+3]
       72 GETUPVAL                         R2 3
       73 MOVE                             R3 R0
       74 CALL                             R2 1 0
       75 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["alive"]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 0
        6 GETUPVAL                         R2 2
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_13:
        0 JUMPIF                           R6 ; [+17]
        1 GETIMPORT                        R8 K1 [error]
        3 LOADK                            R9 K2 ["blox.runtime.schedule: publish is nil. owner=%*, disposal=%*"]
        4 FASTCALL1                        TOSTRING R4 ; [+3]
        5 MOVE                             R12 R4
        6 GETIMPORT                        R11 K4 [tostring]
        8 CALL                             R11 1 1
        9 FASTCALL1                        TOSTRING R5 ; [+3]
       10 MOVE                             R13 R5
       11 GETIMPORT                        R12 K4 [tostring]
       13 CALL                             R12 1 1
       14 NAMECALL                         R9 R9 K5 ["format"]
       16 CALL                             R9 3 1
       17 CALL                             R8 1 0
       18 JUMPIFNOT                        R4 ; [+5]
       19 GETTABLEKS                       R10 R4 K8 ["depth"]
       21 ORK                              R9 R10 K7 [0]
       22 ADDK                             R8 R9 K6 [1]
       23 JUMP                             ; [+1]
       24 LOADN                            R8 0
       25 DUPTABLE                         R9 K20 [{["alive"] = True, ["mounted"] = False, ["depth"], ["scheduled"] = False, ["dirty"] = False, ["parent"], ["deferUpdates"], ["host"], ["childOrder"], ["publish"]}]
       26 SETTABLEKS                       R8 R9 K8 ["depth"]
       28 SETTABLEKS                       R4 R9 K15 ["parent"]
       30 JUMPIFNOT                        R4 ; [+3]
       31 GETTABLEKS                       R10 R4 K16 ["deferUpdates"]
       33 JUMP                             ; [+1]
       34 LOADNIL                          R10
       35 SETTABLEKS                       R10 R9 K16 ["deferUpdates"]
       37 SETTABLEKS                       R2 R9 K17 ["host"]
       39 SETTABLEKS                       R3 R9 K18 ["childOrder"]
       41 SETTABLEKS                       R6 R9 K19 ["publish"]
       43 JUMPIFNOT                        R7 ; [+3]
       44 LOADB                            R10 1
       45 SETTABLEKS                       R10 R9 K16 ["deferUpdates"]
       47 GETUPVAL                         R10 0
       48 GETTABLEKS                       R10 R10 K21 ["getComponentMount"]
       50 MOVE                             R11 R0
       51 CALL                             R10 1 1
       52 SETTABLEKS                       R10 R9 K22 ["mountFn"]
       54 SETTABLEKS                       R1 R9 K23 ["props"]
       56 NEWCLOSURE                       R10 P0
       57 CAPTURE                          VAL R9
       58 CAPTURE                          UPVAL U1
       59 CAPTURE                          VAL R6
       60 JUMPIFNOT                        R5 ; [+7]
       61 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       63 MOVE                             R12 R5
       64 MOVE                             R13 R10
       65 GETIMPORT                        R11 K26 [table.insert]
       67 CALL                             R11 2 0
       68 MOVE                             R11 R6
       69 MOVE                             R12 R9
       70 CALL                             R11 1 0
       71 RETURN                           R10 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["alive"]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 0
        6 GETUPVAL                         R2 2
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_15:
        0 JUMPIF                           R6 ; [+17]
        1 GETIMPORT                        R7 K1 [error]
        3 LOADK                            R8 K2 ["blox.runtime.mountImmediate: publish is nil. owner=%*, disposal=%*"]
        4 FASTCALL1                        TOSTRING R4 ; [+3]
        5 MOVE                             R11 R4
        6 GETIMPORT                        R10 K4 [tostring]
        8 CALL                             R10 1 1
        9 FASTCALL1                        TOSTRING R5 ; [+3]
       10 MOVE                             R12 R5
       11 GETIMPORT                        R11 K4 [tostring]
       13 CALL                             R11 1 1
       14 NAMECALL                         R8 R8 K5 ["format"]
       16 CALL                             R8 3 1
       17 CALL                             R7 1 0
       18 JUMPIFNOT                        R4 ; [+5]
       19 GETTABLEKS                       R9 R4 K8 ["depth"]
       21 ORK                              R8 R9 K7 [0]
       22 ADDK                             R7 R8 K6 [1]
       23 JUMP                             ; [+1]
       24 LOADN                            R7 0
       25 DUPTABLE                         R8 K20 [{["alive"] = True, ["mounted"] = False, ["depth"], ["scheduled"] = False, ["dirty"] = False, ["parent"], ["deferUpdates"], ["host"], ["childOrder"], ["publish"]}]
       26 SETTABLEKS                       R7 R8 K8 ["depth"]
       28 SETTABLEKS                       R4 R8 K15 ["parent"]
       30 JUMPIFNOT                        R4 ; [+3]
       31 GETTABLEKS                       R9 R4 K16 ["deferUpdates"]
       33 JUMP                             ; [+1]
       34 LOADNIL                          R9
       35 SETTABLEKS                       R9 R8 K16 ["deferUpdates"]
       37 SETTABLEKS                       R2 R8 K17 ["host"]
       39 SETTABLEKS                       R3 R8 K18 ["childOrder"]
       41 SETTABLEKS                       R6 R8 K19 ["publish"]
       43 SETTABLEKS                       R0 R8 K21 ["mountFn"]
       45 SETTABLEKS                       R1 R8 K22 ["props"]
       47 NEWCLOSURE                       R9 P0
       48 CAPTURE                          VAL R8
       49 CAPTURE                          UPVAL U0
       50 CAPTURE                          VAL R6
       51 JUMPIFNOT                        R5 ; [+7]
       52 FASTCALL2                        TABLE_INSERT R5 R9 ; [+5]
       54 MOVE                             R11 R5
       55 MOVE                             R12 R9
       56 GETIMPORT                        R10 K25 [table.insert]
       58 CALL                             R10 2 0
       59 GETUPVAL                         R10 1
       60 MOVE                             R11 R8
       61 MOVE                             R12 R6
       62 CALL                             R10 2 0
       63 RETURN                           R9 1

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
       16 GETTABLEKS                       R3 R0 K7 ["runtime"]
       18 GETTABLEKS                       R3 R3 K8 ["Api"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K4 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Debug"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K4 [require]
       28 GETTABLEKS                       R5 R0 K10 ["monitor"]
       30 GETTABLEKS                       R5 R5 K11 ["Profiler"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K4 [require]
       35 GETIMPORT                        R6 K1 [script]
       37 GETTABLEKS                       R6 R6 K2 ["Parent"]
       39 GETTABLEKS                       R6 R6 K12 ["EffectRegistry"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K4 [require]
       44 GETIMPORT                        R7 K1 [script]
       46 GETTABLEKS                       R7 R7 K2 ["Parent"]
       48 GETTABLEKS                       R7 R7 K13 ["runStaticRead"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K4 [require]
       53 GETIMPORT                        R8 K1 [script]
       55 GETTABLEKS                       R8 R8 K2 ["Parent"]
       57 GETTABLEKS                       R8 R8 K14 ["Component"]
       59 CALL                             R7 1 1
       60 DUPCLOSURE                       R8 K15 [PROTO_0]
       61 DUPCLOSURE                       R9 K16 [PROTO_3]
       62 CAPTURE                          VAL R3
       63 CAPTURE                          VAL R4
       64 CAPTURE                          VAL R1
       65 CAPTURE                          VAL R5
       66 DUPCLOSURE                       R10 K17 [PROTO_4]
       67 CAPTURE                          VAL R3
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R9
       71 DUPCLOSURE                       R11 K18 [PROTO_5]
       72 CAPTURE                          VAL R3
       73 DUPCLOSURE                       R12 K19 [PROTO_6]
       74 CAPTURE                          VAL R11
       75 CAPTURE                          VAL R2
       76 CAPTURE                          VAL R3
       77 CAPTURE                          VAL R5
       78 DUPCLOSURE                       R13 K20 [PROTO_7]
       79 CAPTURE                          VAL R2
       80 DUPCLOSURE                       R14 K21 [PROTO_8]
       81 DUPCLOSURE                       R15 K22 [PROTO_11]
       82 CAPTURE                          VAL R14
       83 CAPTURE                          VAL R2
       84 CAPTURE                          VAL R13
       85 CAPTURE                          VAL R12
       86 DUPCLOSURE                       R16 K23 [PROTO_13]
       87 CAPTURE                          VAL R7
       88 CAPTURE                          VAL R14
       89 DUPCLOSURE                       R17 K24 [PROTO_15]
       90 CAPTURE                          VAL R14
       91 CAPTURE                          VAL R15
       92 DUPTABLE                         R18 K34 [{"createHandle", "handleEffect", "handleReadEffect", "flushHandle", "flushDeferredEffects", "unmountHandle", "visitHandle", "schedule", "mountImmediate"}]
       93 SETTABLEKS                       R8 R18 K25 ["createHandle"]
       95 SETTABLEKS                       R9 R18 K26 ["handleEffect"]
       97 SETTABLEKS                       R10 R18 K27 ["handleReadEffect"]
       99 SETTABLEKS                       R12 R18 K28 ["flushHandle"]
      101 SETTABLEKS                       R13 R18 K29 ["flushDeferredEffects"]
      103 SETTABLEKS                       R14 R18 K30 ["unmountHandle"]
      105 SETTABLEKS                       R15 R18 K31 ["visitHandle"]
      107 SETTABLEKS                       R16 R18 K32 ["schedule"]
      109 SETTABLEKS                       R17 R18 K33 ["mountImmediate"]
      111 RETURN                           R18 1
