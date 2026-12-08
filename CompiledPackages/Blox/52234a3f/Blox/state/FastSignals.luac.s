PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFEQKB                       R2 TRUE ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["sources"]
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 GETTABLEKS                       R6 R5 K1 ["listenerSet"]
        7 JUMPIFNOT                        R6 ; [+3]
        8 LOADNIL                          R7
        9 SETTABLE                         R7 R6 R0
       10 JUMP                             ; [+3]
       11 LOADNIL                          R7
       12 SETTABLEKS                       R7 R5 K2 ["singleListener"]
       14 FORGLOOP                         R1 2 ; [-10]
       16 GETIMPORT                        R1 K5 [table.clear]
       18 GETTABLEKS                       R2 R0 K0 ["sources"]
       20 CALL                             R1 1 0
       21 GETTABLEKS                       R1 R0 K6 ["externalSources"]
       23 LOADNIL                          R2
       24 LOADNIL                          R3
       25 FORGPREP                         R1
       26 MOVE                             R6 R5
       27 GETTABLEKS                       R7 R0 K7 ["externalObserver"]
       29 LOADB                            R8 1
       30 CALL                             R6 2 0
       31 FORGLOOP                         R1 2 ; [-6]
       33 GETIMPORT                        R1 K5 [table.clear]
       35 GETTABLEKS                       R2 R0 K6 ["externalSources"]
       37 CALL                             R1 1 0
       38 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R1 K2 [debug.traceback]
        2 FASTCALL1                        TOSTRING R0 ; [+3]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R2 K4 [tostring]
        6 CALL                             R2 1 1
        7 LOADN                            R3 2
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 SETUPVAL                         R0 1
        5 GETTABLEKS                       R3 R0 K0 ["run"]
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R5 R0 K1 ["scope"]
       10 FASTPCALL                        xpcall 3 ; [+2]
       11 GETIMPORT                        R2 K3 [xpcall]
       13 CALL                             R2 3 2
       14 SETUPVAL                         R1 1
       15 RETURN                           R2 2

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADN                            R1 0
        2 JUMPIFLT                         R1 R0 ; [+3]
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+1]
        6 RETURN                           R0 0
        7 LOADB                            R0 1
        8 SETUPVAL                         R0 1
        9 LOADN                            R0 1
       10 GETUPVAL                         R1 2
       11 JUMPIFNOTLE                      R0 R1 ; [+55]
       13 GETUPVAL                         R2 3
       14 GETTABLE                         R1 R2 R0
       15 GETUPVAL                         R2 3
       16 LOADNIL                          R3
       17 SETTABLE                         R3 R2 R0
       18 ADDK                             R0 R0 K0 [1]
       19 LOADB                            R2 0
       20 SETTABLEKS                       R2 R1 K1 ["scheduled"]
       22 GETTABLEKS                       R2 R1 K2 ["alive"]
       24 JUMPIFNOT                        R2 ; [+41]
       25 GETUPVAL                         R4 4
       26 MOVE                             R5 R1
       27 CALL                             R4 1 0
       28 GETUPVAL                         R4 5
       29 SETUPVAL                         R1 5
       30 GETTABLEKS                       R6 R1 K3 ["run"]
       32 GETUPVAL                         R7 6
       33 GETTABLEKS                       R8 R1 K4 ["scope"]
       35 FASTPCALL                        xpcall 3 ; [+2]
       36 GETIMPORT                        R5 K6 [xpcall]
       38 CALL                             R5 3 2
       39 SETUPVAL                         R4 5
       40 MOVE                             R2 R5
       41 MOVE                             R3 R6
       42 JUMPIF                           R2 ; [+23]
       43 MOVE                             R6 R0
       44 GETUPVAL                         R4 2
       45 LOADN                            R5 1
       46 FORNPREP                         R4
       47 GETUPVAL                         R8 3
       48 GETTABLE                         R7 R8 R6
       49 JUMPIFNOT                        R7 ; [+6]
       50 LOADB                            R8 0
       51 SETTABLEKS                       R8 R7 K1 ["scheduled"]
       53 GETUPVAL                         R8 3
       54 LOADNIL                          R9
       55 SETTABLE                         R9 R8 R6
       56 FORNLOOP                         R4
       57 LOADN                            R4 0
       58 SETUPVAL                         R4 2
       59 LOADB                            R4 0
       60 SETUPVAL                         R4 1
       61 GETIMPORT                        R4 K8 [error]
       63 MOVE                             R5 R3
       64 LOADN                            R6 0
       65 CALL                             R4 2 0
       66 JUMPBACK                         ; [-57]
       67 LOADN                            R1 0
       68 SETUPVAL                         R1 2
       69 LOADB                            R1 0
       70 SETUPVAL                         R1 1
       71 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["version"]
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETIMPORT                        R1 K3 [os.clock]
        5 CALL                             R1 0 1
        6 SETTABLEKS                       R1 R0 K0 ["version"]
        8 GETTABLEKS                       R1 R0 K4 ["listenerSet"]
       10 JUMPIFNOT                        R1 ; [+22]
       11 MOVE                             R2 R1
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 GETTABLEKS                       R7 R5 K5 ["alive"]
       17 JUMPIFNOT                        R7 ; [+12]
       18 GETTABLEKS                       R7 R5 K6 ["scheduled"]
       20 JUMPIF                           R7 ; [+9]
       21 LOADB                            R7 1
       22 SETTABLEKS                       R7 R5 K6 ["scheduled"]
       24 GETUPVAL                         R7 0
       25 ADDK                             R7 R7 K7 [1]
       26 SETUPVAL                         R7 0
       27 GETUPVAL                         R7 1
       28 GETUPVAL                         R8 0
       29 SETTABLE                         R5 R7 R8
       30 FORGLOOP                         R2 1 ; [-16]
       32 JUMP                             ; [+18]
       33 GETTABLEKS                       R2 R0 K8 ["singleListener"]
       35 JUMPIFNOT                        R2 ; [+15]
       36 GETTABLEKS                       R3 R2 K5 ["alive"]
       38 JUMPIFNOT                        R3 ; [+12]
       39 GETTABLEKS                       R3 R2 K6 ["scheduled"]
       41 JUMPIF                           R3 ; [+9]
       42 LOADB                            R3 1
       43 SETTABLEKS                       R3 R2 K6 ["scheduled"]
       45 GETUPVAL                         R3 0
       46 ADDK                             R3 R3 K7 [1]
       47 SETUPVAL                         R3 0
       48 GETUPVAL                         R3 1
       49 GETUPVAL                         R4 0
       50 SETTABLE                         R2 R3 R4
       51 LOADB                            R2 0
       52 GETTABLEKS                       R3 R0 K9 ["external"]
       54 LOADNIL                          R4
       55 LOADNIL                          R5
       56 FORGPREP                         R3
       57 MOVE                             R8 R6
       58 CALL                             R8 0 0
       59 LOADB                            R2 1
       60 FORGLOOP                         R3 1 ; [-4]
       62 JUMPIFNOT                        R2 ; [+9]
       63 GETIMPORT                        R3 K12 [table.clear]
       65 GETTABLEKS                       R4 R0 K9 ["external"]
       67 CALL                             R3 1 0
       68 GETUPVAL                         R3 2
       69 GETTABLEKS                       R3 R3 K13 ["flush"]
       71 CALL                             R3 0 0
       72 RETURN                           R0 0

PROTO_6:
        0 LOADN                            R0 1
        1 GETUPVAL                         R1 0
        2 JUMPIFNOTLE                      R0 R1 ; [+14]
        4 GETUPVAL                         R2 1
        5 GETTABLE                         R1 R2 R0
        6 GETUPVAL                         R2 1
        7 LOADNIL                          R3
        8 SETTABLE                         R3 R2 R0
        9 LOADB                            R2 0
       10 SETTABLEKS                       R2 R1 K0 ["queued"]
       12 GETUPVAL                         R2 2
       13 MOVE                             R3 R1
       14 CALL                             R2 1 0
       15 ADDK                             R0 R0 K1 [1]
       16 JUMPBACK                         ; [-16]
       17 LOADN                            R1 0
       18 SETUPVAL                         R1 0
       19 RETURN                           R0 0

PROTO_7:
        0 JUMPIFNOT                        R0 ; [+14]
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["external"]
        5 LOADNIL                          R3
        6 SETTABLE                         R3 R2 R0
        7 JUMP                             ; [+5]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K0 ["external"]
       11 LOADB                            R3 1
       12 SETTABLE                         R3 R2 R0
       13 LOADN                            R2 0
       14 RETURN                           R2 1
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K2 ["version"]
       18 ORK                              R2 R3 K1 [0]
       19 RETURN                           R2 1

PROTO_8:
        0 JUMPIFNOTEQKB                    R0 FALSE ; [+5]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["value"]
        5 RETURN                           R1 1
        6 GETUPVAL                         R1 1
        7 JUMPIFNOT                        R1 ; [+52]
        8 JUMPIFEQKNIL                     R0 ; [+5]
       10 GETTABLEKS                       R2 R1 K1 ["scope"]
       12 JUMPIFNOTEQ                      R0 R2 ; [+47]
       14 GETIMPORT                        R2 K4 [table.find]
       16 GETTABLEKS                       R3 R1 K5 ["sources"]
       18 GETUPVAL                         R4 0
       19 CALL                             R2 2 1
       20 JUMPIF                           R2 ; [+39]
       21 GETTABLEKS                       R3 R1 K5 ["sources"]
       23 GETUPVAL                         R4 0
       24 FASTCALL2                        TABLE_INSERT R3 R4 ; [+3]
       26 GETIMPORT                        R2 K7 [table.insert]
       28 CALL                             R2 2 0
       29 GETUPVAL                         R2 0
       30 GETTABLEKS                       R2 R2 K8 ["listenerSet"]
       32 JUMPIFNOT                        R2 ; [+3]
       33 LOADB                            R3 1
       34 SETTABLE                         R3 R2 R1
       35 JUMP                             ; [+50]
       36 GETUPVAL                         R3 0
       37 GETTABLEKS                       R3 R3 K9 ["singleListener"]
       39 JUMPIFNOTEQKNIL                  R3 ; [+5]
       41 GETUPVAL                         R4 0
       42 SETTABLEKS                       R1 R4 K9 ["singleListener"]
       44 JUMP                             ; [+41]
       45 NEWTABLE                         R4 2 0
       47 LOADB                            R5 1
       48 SETTABLE                         R5 R4 R3
       49 LOADB                            R5 1
       50 SETTABLE                         R5 R4 R1
       51 MOVE                             R2 R4
       52 GETUPVAL                         R4 0
       53 LOADNIL                          R5
       54 SETTABLEKS                       R5 R4 K9 ["singleListener"]
       56 GETUPVAL                         R4 0
       57 SETTABLEKS                       R2 R4 K8 ["listenerSet"]
       59 JUMP                             ; [+26]
       60 JUMPIFNOT                        R0 ; [+25]
       61 JUMPIFEQKNIL                     R1 ; [+5]
       63 GETTABLEKS                       R2 R1 K1 ["scope"]
       65 JUMPIFEQ                         R0 R2 ; [+20]
       67 MOVE                             R2 R0
       68 GETUPVAL                         R3 2
       69 CALL                             R2 1 1
       70 JUMPIFNOT                        R2 ; [+15]
       71 GETUPVAL                         R3 0
       72 GETTABLEKS                       R3 R3 K10 ["external"]
       74 LOADB                            R4 1
       75 SETTABLE                         R4 R3 R2
       76 GETUPVAL                         R3 0
       77 GETUPVAL                         R4 0
       78 GETTABLEKS                       R4 R4 K11 ["version"]
       80 JUMPIF                           R4 ; [+3]
       81 GETIMPORT                        R4 K14 [os.clock]
       83 CALL                             R4 0 1
       84 SETTABLEKS                       R4 R3 K11 ["version"]
       86 GETUPVAL                         R2 0
       87 GETTABLEKS                       R2 R2 K0 ["value"]
       89 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["queued"]
        3 JUMPIFNOT                        R1 ; [+11]
        4 FASTCALL1                        TYPEOF R0 ; [+3]
        5 MOVE                             R2 R0
        6 GETIMPORT                        R1 K2 [typeof]
        8 CALL                             R1 1 1
        9 JUMPIFEQKS                       R1 K3 ["function"] ; [+5]
       11 GETUPVAL                         R1 0
       12 SETTABLEKS                       R0 R1 K4 ["value"]
       14 RETURN                           R0 0
       15 GETUPVAL                         R1 0
       16 GETTABLEKS                       R1 R1 K4 ["value"]
       18 FASTCALL1                        TYPEOF R0 ; [+3]
       19 MOVE                             R4 R0
       20 GETIMPORT                        R3 K2 [typeof]
       22 CALL                             R3 1 1
       23 JUMPIFNOTEQKS                    R3 K3 ["function"] ; [+5]
       25 MOVE                             R2 R0
       26 MOVE                             R3 R1
       27 CALL                             R2 1 1
       28 JUMP                             ; [+1]
       29 MOVE                             R2 R0
       30 JUMPIFNOTEQ                      R1 R2 ; [+2]
       32 RETURN                           R0 0
       33 GETUPVAL                         R3 0
       34 SETTABLEKS                       R2 R3 K4 ["value"]
       36 GETUPVAL                         R3 1
       37 LOADN                            R4 0
       38 JUMPIFNOTLT                      R4 R3 ; [+29]
       40 GETUPVAL                         R3 0
       41 GETTABLEKS                       R3 R3 K0 ["queued"]
       43 JUMPIF                           R3 ; [+23]
       44 GETUPVAL                         R3 0
       45 GETTABLEKS                       R3 R3 K5 ["singleListener"]
       47 JUMPIF                           R3 ; [+8]
       48 GETUPVAL                         R3 0
       49 GETTABLEKS                       R3 R3 K6 ["listenerSet"]
       51 JUMPIF                           R3 ; [+4]
       52 GETUPVAL                         R3 0
       53 GETTABLEKS                       R3 R3 K7 ["version"]
       55 JUMPIFNOT                        R3 ; [+11]
       56 GETUPVAL                         R3 0
       57 LOADB                            R4 1
       58 SETTABLEKS                       R4 R3 K0 ["queued"]
       60 GETUPVAL                         R3 2
       61 ADDK                             R3 R3 K8 [1]
       62 SETUPVAL                         R3 2
       63 GETUPVAL                         R3 3
       64 GETUPVAL                         R4 2
       65 GETUPVAL                         R5 0
       66 SETTABLE                         R5 R3 R4
       67 RETURN                           R0 0
       68 GETUPVAL                         R3 4
       69 GETUPVAL                         R4 0
       70 CALL                             R3 1 0
       71 GETUPVAL                         R3 5
       72 CALL                             R3 0 0
       73 RETURN                           R0 0

PROTO_10:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [typeof]
        4 CALL                             R3 1 1
        5 JUMPIFEQKS                       R3 K2 ["function"] ; [+21]
        7 JUMPIFNOTEQKNIL                  R1 ; [+19]
        9 JUMPIFNOTEQKNIL                  R2 ; [+17]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K3 ["PROFILE"]
       14 JUMPIF                           R3 ; [+12]
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K4 ["SHOW_SIGNAL_INTERNALS"]
       18 JUMPIF                           R3 ; [+8]
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K5 ["WARN_SCOPELESS_READ"]
       22 JUMPIF                           R3 ; [+4]
       23 GETUPVAL                         R3 0
       24 GETTABLEKS                       R3 R3 K6 ["SIGNALS_VALIDATION_ENABLED"]
       26 JUMPIFNOT                        R3 ; [+8]
       27 GETUPVAL                         R3 1
       28 GETTABLEKS                       R3 R3 K7 ["createSignal"]
       30 MOVE                             R4 R0
       31 MOVE                             R5 R1
       32 MOVE                             R6 R2
       33 CALL                             R3 3 -1
       34 RETURN                           R3 -1
       35 DUPTABLE                         R3 K10 [{"value", "external"}]
       36 SETTABLEKS                       R0 R3 K8 ["value"]
       38 NEWTABLE                         R5 0 0
       40 GETUPVAL                         R6 2
       41 FASTCALL2                        SETMETATABLE R5 R6 ; [+3]
       43 GETIMPORT                        R4 K12 [setmetatable]
       45 CALL                             R4 2 1
       46 SETTABLEKS                       R4 R3 K9 ["external"]
       48 NEWCLOSURE                       R4 P0
       49 CAPTURE                          VAL R3
       50 NEWCLOSURE                       R5 P1
       51 CAPTURE                          VAL R3
       52 CAPTURE                          UPVAL U3
       53 CAPTURE                          VAL R4
       54 NEWCLOSURE                       R6 P2
       55 CAPTURE                          VAL R3
       56 CAPTURE                          UPVAL U4
       57 CAPTURE                          UPVAL U5
       58 CAPTURE                          UPVAL U6
       59 CAPTURE                          UPVAL U7
       60 CAPTURE                          UPVAL U8
       61 GETUPVAL                         R7 9
       62 LOADB                            R8 1
       63 SETTABLE                         R8 R7 R5
       64 RETURN                           R5 2

PROTO_11:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["scheduled"]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["alive"]
        7 JUMPIFNOT                        R0 ; [+24]
        8 GETUPVAL                         R2 0
        9 GETUPVAL                         R3 1
       10 MOVE                             R4 R2
       11 CALL                             R3 1 0
       12 GETUPVAL                         R3 2
       13 SETUPVAL                         R2 2
       14 GETTABLEKS                       R5 R2 K2 ["run"]
       16 GETUPVAL                         R6 3
       17 GETTABLEKS                       R7 R2 K3 ["scope"]
       19 FASTPCALL                        xpcall 3 ; [+2]
       20 GETIMPORT                        R4 K5 [xpcall]
       22 CALL                             R4 3 2
       23 SETUPVAL                         R3 2
       24 MOVE                             R0 R4
       25 MOVE                             R1 R5
       26 JUMPIF                           R0 ; [+5]
       27 GETIMPORT                        R2 K7 [error]
       29 MOVE                             R3 R1
       30 LOADN                            R4 0
       31 CALL                             R2 2 0
       32 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["alive"]
        3 JUMPIFNOT                        R0 ; [+17]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["scheduled"]
        7 JUMPIF                           R0 ; [+13]
        8 GETUPVAL                         R0 0
        9 LOADB                            R1 1
       10 SETTABLEKS                       R1 R0 K1 ["scheduled"]
       12 GETUPVAL                         R0 1
       13 GETTABLEKS                       R0 R0 K2 ["schedule"]
       15 NEWCLOSURE                       R1 P0
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          UPVAL U3
       19 CAPTURE                          UPVAL U4
       20 CALL                             R0 1 0
       21 RETURN                           R0 0

PROTO_13:
        0 GETIMPORT                        R1 K2 [table.find]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["externalSources"]
        5 MOVE                             R3 R0
        6 CALL                             R1 2 1
        7 JUMPIF                           R1 ; [+9]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K3 ["externalSources"]
       11 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
       13 MOVE                             R3 R0
       14 GETIMPORT                        R1 K5 [table.insert]
       16 CALL                             R1 2 0
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K6 ["externalObserver"]
       20 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["alive"]
        3 JUMPIFNOT                        R0 ; [+7]
        4 GETUPVAL                         R0 0
        5 LOADB                            R1 0
        6 SETTABLEKS                       R1 R0 K0 ["alive"]
        8 GETUPVAL                         R0 1
        9 GETUPVAL                         R1 0
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_15:
        0 DUPTABLE                         R1 K10 [{[1], ["sources"], ["externalSources"], ["externalObserver"] = , ["scope"] = , ["scheduled"] = False, ["alive"] = True}]
        1 SETTABLEKS                       R0 R1 K0 ["run"]
        3 NEWTABLE                         R2 0 0
        5 SETTABLEKS                       R2 R1 K1 ["sources"]
        7 NEWTABLE                         R2 0 0
        9 SETTABLEKS                       R2 R1 K2 ["externalSources"]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          UPVAL U3
       17 SETTABLEKS                       R2 R1 K3 ["externalObserver"]
       19 NEWCLOSURE                       R2 P1
       20 CAPTURE                          VAL R1
       21 SETTABLEKS                       R2 R1 K5 ["scope"]
       23 GETUPVAL                         R4 1
       24 MOVE                             R5 R1
       25 CALL                             R4 1 0
       26 GETUPVAL                         R4 2
       27 SETUPVAL                         R1 2
       28 GETTABLEKS                       R6 R1 K0 ["run"]
       30 GETUPVAL                         R7 3
       31 GETTABLEKS                       R8 R1 K5 ["scope"]
       33 FASTPCALL                        xpcall 3 ; [+2]
       34 GETIMPORT                        R5 K12 [xpcall]
       36 CALL                             R5 3 2
       37 SETUPVAL                         R4 2
       38 MOVE                             R2 R5
       39 MOVE                             R3 R6
       40 JUMPIF                           R2 ; [+11]
       41 LOADB                            R4 0
       42 SETTABLEKS                       R4 R1 K8 ["alive"]
       44 GETUPVAL                         R4 1
       45 MOVE                             R5 R1
       46 CALL                             R4 1 0
       47 GETIMPORT                        R4 K14 [error]
       49 MOVE                             R5 R3
       50 LOADN                            R6 0
       51 CALL                             R4 2 0
       52 NEWCLOSURE                       R4 P2
       53 CAPTURE                          VAL R1
       54 CAPTURE                          UPVAL U1
       55 RETURN                           R4 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K1 [pcall]
        4 CALL                             R0 1 2
        5 GETUPVAL                         R2 1
        6 JUMPIFNOTEQKN                    R2 K2 [1] ; [+3]
        8 GETUPVAL                         R2 2
        9 CALL                             R2 0 0
       10 JUMPIF                           R0 ; [+5]
       11 GETIMPORT                        R2 K4 [error]
       13 MOVE                             R3 R1
       14 LOADN                            R4 0
       15 CALL                             R2 2 0
       16 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 ADDK                             R1 R1 K0 [1]
        2 SETUPVAL                         R1 0
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["batch"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U2
       10 FASTPCALL                        pcall 2 ; [+2]
       11 GETIMPORT                        R1 K3 [pcall]
       13 CALL                             R1 2 2
       14 GETUPVAL                         R3 0
       15 SUBK                             R3 R3 K0 [1]
       16 SETUPVAL                         R3 0
       17 JUMPIF                           R1 ; [+18]
       18 GETUPVAL                         R3 0
       19 JUMPIFNOTEQKN                    R3 K4 [0] ; [+16]
       21 LOADN                            R5 1
       22 GETUPVAL                         R3 3
       23 LOADN                            R4 1
       24 FORNPREP                         R3
       25 GETUPVAL                         R7 4
       26 GETTABLE                         R6 R7 R5
       27 LOADB                            R7 0
       28 SETTABLEKS                       R7 R6 K5 ["queued"]
       30 GETUPVAL                         R6 4
       31 LOADNIL                          R7
       32 SETTABLE                         R7 R6 R5
       33 FORNLOOP                         R3
       34 LOADN                            R3 0
       35 SETUPVAL                         R3 3
       36 GETUPVAL                         R3 0
       37 JUMPIFNOTEQKN                    R3 K4 [0] ; [+3]
       39 GETUPVAL                         R3 5
       40 CALL                             R3 0 0
       41 JUMPIF                           R1 ; [+5]
       42 GETIMPORT                        R3 K7 [error]
       44 MOVE                             R4 R2
       45 LOADN                            R5 0
       46 CALL                             R3 2 0
       47 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["Signals"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K4 ["Parent"]
       16 GETTABLEKS                       R2 R2 K4 ["Parent"]
       18 GETTABLEKS                       R2 R2 K6 ["Debug"]
       20 CALL                             R1 1 1
       21 GETIMPORT                        R2 K9 [table.freeze]
       23 DUPTABLE                         R3 K12 [{["__mode"] = "k"}]
       24 CALL                             R2 1 1
       25 NEWTABLE                         R4 0 0
       27 FASTCALL2                        SETMETATABLE R4 R2 ; [+4]
       29 MOVE                             R5 R2
       30 GETIMPORT                        R3 K14 [setmetatable]
       32 CALL                             R3 2 1
       33 DUPCLOSURE                       R4 K15 [PROTO_0]
       34 CAPTURE                          VAL R3
       35 LOADNIL                          R5
       36 NEWTABLE                         R6 0 0
       38 LOADN                            R7 0
       39 LOADN                            R8 0
       40 LOADB                            R9 0
       41 NEWTABLE                         R10 0 0
       43 LOADN                            R11 0
       44 DUPCLOSURE                       R12 K16 [PROTO_1]
       45 DUPCLOSURE                       R13 K17 [PROTO_2]
       46 NEWCLOSURE                       R14 P3
       47 CAPTURE                          VAL R12
       48 CAPTURE                          REF R5
       49 CAPTURE                          VAL R13
       50 NEWCLOSURE                       R15 P4
       51 CAPTURE                          REF R8
       52 CAPTURE                          REF R9
       53 CAPTURE                          REF R7
       54 CAPTURE                          VAL R6
       55 CAPTURE                          VAL R12
       56 CAPTURE                          REF R5
       57 CAPTURE                          VAL R13
       58 NEWCLOSURE                       R16 P5
       59 CAPTURE                          REF R7
       60 CAPTURE                          VAL R6
       61 CAPTURE                          VAL R0
       62 NEWCLOSURE                       R17 P6
       63 CAPTURE                          REF R11
       64 CAPTURE                          VAL R10
       65 CAPTURE                          VAL R16
       66 NEWCLOSURE                       R18 P7
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R0
       69 CAPTURE                          VAL R2
       70 CAPTURE                          REF R5
       71 CAPTURE                          REF R8
       72 CAPTURE                          REF R11
       73 CAPTURE                          VAL R10
       74 CAPTURE                          VAL R16
       75 CAPTURE                          VAL R15
       76 CAPTURE                          VAL R3
       77 NEWCLOSURE                       R19 P8
       78 CAPTURE                          VAL R0
       79 CAPTURE                          VAL R12
       80 CAPTURE                          REF R5
       81 CAPTURE                          VAL R13
       82 NEWCLOSURE                       R20 P9
       83 CAPTURE                          REF R8
       84 CAPTURE                          VAL R0
       85 CAPTURE                          VAL R17
       86 CAPTURE                          REF R11
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R15
       89 GETIMPORT                        R21 K9 [table.freeze]
       91 DUPTABLE                         R22 K22 [{"createSignal", "createEffect", "batch", "isSourceGetter"}]
       92 SETTABLEKS                       R18 R22 K18 ["createSignal"]
       94 SETTABLEKS                       R19 R22 K19 ["createEffect"]
       96 SETTABLEKS                       R20 R22 K20 ["batch"]
       98 SETTABLEKS                       R4 R22 K21 ["isSourceGetter"]
      100 CALL                             R21 1 -1
      101 CLOSEUPVALS                      R5
      102 RETURN                           R21 -1
