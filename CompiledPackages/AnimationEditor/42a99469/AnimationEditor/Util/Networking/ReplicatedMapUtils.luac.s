PROTO_0:
        0 LOADB                            R2 0
        1 JUMPIFEQKNIL                     R0 ; [+9]
        3 SUB                              R3 R1 R0
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K0 ["SNAPSHOT_RETRY_SECONDS"]
        7 JUMPIFLT                         R3 R4 ; [+2]
        9 LOADB                            R2 0 +1
       10 LOADB                            R2 1
       11 RETURN                           R2 1

PROTO_1:
        0 JUMPIFNOTEQ                      R0 R1 ; [+3]
        2 LOADB                            R2 1
        3 RETURN                           R2 1
        4 FASTCALL1                        TYPE R0 ; [+3]
        5 MOVE                             R3 R0
        6 GETIMPORT                        R2 K1 [type]
        8 CALL                             R2 1 1
        9 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+8]
       11 FASTCALL1                        TYPE R1 ; [+3]
       12 MOVE                             R3 R1
       13 GETIMPORT                        R2 K1 [type]
       15 CALL                             R2 1 1
       16 JUMPIFEQKS                       R2 K2 ["table"] ; [+3]
       18 LOADB                            R2 0
       19 RETURN                           R2 1
       20 MOVE                             R2 R0
       21 LOADNIL                          R3
       22 LOADNIL                          R4
       23 FORGPREP                         R2
       24 GETUPVAL                         R7 0
       25 GETTABLEKS                       R7 R7 K3 ["isEqual"]
       27 MOVE                             R8 R6
       28 GETTABLE                         R9 R1 R5
       29 CALL                             R7 2 1
       30 JUMPIF                           R7 ; [+2]
       31 LOADB                            R7 0
       32 RETURN                           R7 1
       33 FORGLOOP                         R2 2 ; [-10]
       35 MOVE                             R2 R1
       36 LOADNIL                          R3
       37 LOADNIL                          R4
       38 FORGPREP                         R2
       39 GETTABLE                         R7 R0 R5
       40 JUMPIFNOTEQKNIL                  R7 ; [+3]
       42 LOADB                            R7 0
       43 RETURN                           R7 1
       44 FORGLOOP                         R2 1 ; [-6]
       46 LOADB                            R2 1
       47 RETURN                           R2 1

PROTO_2:
        0 DUPTABLE                         R1 K5 [{[1], ["version"] = 0, ["sent"] = }]
        1 SETTABLEKS                       R0 R1 K0 ["epoch"]
        3 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["sent"]
        2 JUMPIFEQ                         R2 R1 ; [+6]
        4 GETTABLEKS                       R2 R0 K1 ["version"]
        6 ADDK                             R2 R2 K2 [1]
        7 SETTABLEKS                       R2 R0 K1 ["version"]
        9 SETTABLEKS                       R1 R0 K0 ["sent"]
       11 DUPTABLE                         R2 K8 [{["kind"] = "snapshot", ["epoch"], ["version"], ["rootKeys"], ["entries"]}]
       12 GETTABLEKS                       R3 R0 K5 ["epoch"]
       14 SETTABLEKS                       R3 R2 K5 ["epoch"]
       16 GETTABLEKS                       R3 R0 K1 ["version"]
       18 SETTABLEKS                       R3 R2 K1 ["version"]
       20 GETTABLEKS                       R3 R1 K6 ["rootKeys"]
       22 SETTABLEKS                       R3 R2 K6 ["rootKeys"]
       24 GETTABLEKS                       R3 R1 K7 ["entries"]
       26 SETTABLEKS                       R3 R2 K7 ["entries"]
       28 RETURN                           R2 1

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["sent"]
        2 JUMPIFNOT                        R2 ; [+9]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["_areKeysEqual"]
        6 GETTABLEKS                       R4 R2 K2 ["rootKeys"]
        8 GETTABLEKS                       R5 R1 K2 ["rootKeys"]
       10 CALL                             R3 2 1
       11 JUMPIF                           R3 ; [+7]
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K3 ["snapshot"]
       15 MOVE                             R4 R0
       16 MOVE                             R5 R1
       17 CALL                             R3 2 -1
       18 RETURN                           R3 -1
       19 NEWTABLE                         R3 0 0
       21 NEWTABLE                         R4 0 0
       23 LOADB                            R5 0
       24 GETTABLEKS                       R6 R1 K4 ["entries"]
       26 LOADNIL                          R7
       27 LOADNIL                          R8
       28 FORGPREP                         R6
       29 GETTABLEKS                       R12 R2 K4 ["entries"]
       31 GETTABLE                         R11 R12 R9
       32 JUMPIFEQ                         R11 R10 ; [+3]
       34 SETTABLE                         R10 R3 R9
       35 LOADB                            R5 1
       36 FORGLOOP                         R6 2 ; [-8]
       38 GETTABLEKS                       R6 R2 K4 ["entries"]
       40 LOADNIL                          R7
       41 LOADNIL                          R8
       42 FORGPREP                         R6
       43 GETTABLEKS                       R12 R1 K4 ["entries"]
       45 GETTABLE                         R11 R12 R9
       46 JUMPIFNOTEQKNIL                  R11 ; [+9]
       48 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       50 MOVE                             R12 R4
       51 MOVE                             R13 R9
       52 GETIMPORT                        R11 K7 [table.insert]
       54 CALL                             R11 2 0
       55 LOADB                            R5 1
       56 FORGLOOP                         R6 1 ; [-14]
       58 SETTABLEKS                       R1 R0 K0 ["sent"]
       60 JUMPIF                           R5 ; [+2]
       61 LOADNIL                          R6
       62 RETURN                           R6 1
       63 GETTABLEKS                       R6 R0 K8 ["version"]
       65 ADDK                             R6 R6 K9 [1]
       66 SETTABLEKS                       R6 R0 K8 ["version"]
       68 DUPTABLE                         R6 K15 [{["kind"] = "delta", ["epoch"], ["version"], ["upserts"], ["removes"]}]
       69 GETTABLEKS                       R7 R0 K12 ["epoch"]
       71 SETTABLEKS                       R7 R6 K12 ["epoch"]
       73 GETTABLEKS                       R7 R0 K8 ["version"]
       75 SETTABLEKS                       R7 R6 K8 ["version"]
       77 SETTABLEKS                       R3 R6 K13 ["upserts"]
       79 SETTABLEKS                       R4 R6 K14 ["removes"]
       81 RETURN                           R6 1

PROTO_5:
        0 GETTABLEKS                       R2 R1 K0 ["kind"]
        2 JUMPIFNOTEQKS                    R2 K1 ["snapshot"] ; [+13]
        4 DUPTABLE                         R2 K4 [{"epoch", "version"}]
        5 GETTABLEKS                       R3 R1 K2 ["epoch"]
        7 SETTABLEKS                       R3 R2 K2 ["epoch"]
        9 GETTABLEKS                       R3 R1 K3 ["version"]
       11 SETTABLEKS                       R3 R2 K3 ["version"]
       13 LOADB                            R3 1
       14 LOADB                            R4 0
       15 RETURN                           R2 3
       16 GETTABLEKS                       R2 R1 K2 ["epoch"]
       18 GETTABLEKS                       R3 R0 K2 ["epoch"]
       20 JUMPIFNOTEQ                      R2 R3 ; [+8]
       22 GETTABLEKS                       R2 R1 K3 ["version"]
       24 GETTABLEKS                       R4 R0 K3 ["version"]
       26 ADDK                             R3 R4 K5 [1]
       27 JUMPIFNOTLT                      R3 R2 ; [+5]
       29 MOVE                             R2 R0
       30 LOADB                            R3 0
       31 LOADB                            R4 1
       32 RETURN                           R2 3
       33 GETTABLEKS                       R2 R1 K3 ["version"]
       35 GETTABLEKS                       R3 R0 K3 ["version"]
       37 JUMPIFNOTLE                      R2 R3 ; [+5]
       39 MOVE                             R2 R0
       40 LOADB                            R3 0
       41 LOADB                            R4 0
       42 RETURN                           R2 3
       43 DUPTABLE                         R2 K4 [{"epoch", "version"}]
       44 GETTABLEKS                       R3 R0 K2 ["epoch"]
       46 SETTABLEKS                       R3 R2 K2 ["epoch"]
       48 GETTABLEKS                       R3 R1 K3 ["version"]
       50 SETTABLEKS                       R3 R2 K3 ["version"]
       52 LOADB                            R3 1
       53 LOADB                            R4 0
       54 RETURN                           R2 3

PROTO_6:
        0 DUPTABLE                         R1 K2 [{"rootKeys", "entries"}]
        1 GETUPVAL                         R3 0
        2 JUMPIFNOT                        R3 ; [+4]
        3 GETUPVAL                         R2 0
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 JUMP                             ; [+3]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K3 ["NO_ROOT_KEYS"]
       10 SETTABLEKS                       R2 R1 K0 ["rootKeys"]
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R2 R2 K4 ["observeMap"]
       15 MOVE                             R3 R0
       16 CALL                             R2 1 1
       17 SETTABLEKS                       R2 R1 K1 ["entries"]
       19 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CALL                             R0 1 -1
        8 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createProducer"]
        3 GETUPVAL                         R1 1
        4 LOADB                            R3 0
        5 NAMECALL                         R1 R1 K1 ["GenerateGUID"]
        7 CALL                             R1 2 -1
        8 CALL                             R0 -1 -1
        9 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_fireOtherSide"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K1 ["snapshot"]
        9 GETUPVAL                         R6 3
       10 GETUPVAL                         R7 4
       11 LOADB                            R8 0
       12 CALL                             R7 1 -1
       13 CALL                             R5 -1 -1
       14 CALL                             R1 -1 0
       15 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_canSendFromHost"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+15]
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K1 ["_fireOtherSide"]
       10 GETUPVAL                         R1 2
       11 GETUPVAL                         R2 3
       12 LOADNIL                          R3
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K2 ["snapshot"]
       16 GETUPVAL                         R5 4
       17 GETUPVAL                         R6 5
       18 LOADB                            R7 0
       19 CALL                             R6 1 -1
       20 CALL                             R4 -1 -1
       21 CALL                             R0 -1 0
       22 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_12:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 NEWTABLE                         R1 0 0
        8 GETUPVAL                         R2 1
        9 NAMECALL                         R2 R2 K0 ["IsGuest"]
       11 CALL                             R2 1 1
       12 JUMPIFNOT                        R2 ; [+14]
       13 GETUPVAL                         R2 1
       14 GETUPVAL                         R4 2
       15 MOVE                             R5 R0
       16 NAMECALL                         R2 R2 K1 ["OnGuestEvent"]
       18 CALL                             R2 3 2
       19 JUMPIFNOT                        R3 ; [+7]
       20 FASTCALL2                        TABLE_INSERT R1 R3 ; [+5]
       22 MOVE                             R5 R1
       23 MOVE                             R6 R3
       24 GETIMPORT                        R4 K4 [table.insert]
       26 CALL                             R4 2 0
       27 GETUPVAL                         R2 1
       28 NAMECALL                         R2 R2 K5 ["IsHost"]
       30 CALL                             R2 1 1
       31 JUMPIFNOT                        R2 ; [+14]
       32 GETUPVAL                         R2 1
       33 GETUPVAL                         R4 2
       34 MOVE                             R5 R0
       35 NAMECALL                         R2 R2 K6 ["OnHostEvent"]
       37 CALL                             R2 3 2
       38 JUMPIFNOT                        R3 ; [+7]
       39 FASTCALL2                        TABLE_INSERT R1 R3 ; [+5]
       41 MOVE                             R5 R1
       42 MOVE                             R6 R3
       43 GETIMPORT                        R4 K4 [table.insert]
       45 CALL                             R4 2 0
       46 MOVE                             R3 R1
       47 GETUPVAL                         R4 0
       48 GETTABLEKS                       R4 R4 K7 ["_connectDataModelTypeChanged"]
       50 GETUPVAL                         R5 5
       51 NEWCLOSURE                       R6 P1
       52 CAPTURE                          UPVAL U0
       53 CAPTURE                          UPVAL U5
       54 CAPTURE                          UPVAL U1
       55 CAPTURE                          UPVAL U2
       56 CAPTURE                          UPVAL U3
       57 CAPTURE                          UPVAL U4
       58 CALL                             R4 2 -1
       59 FASTCALL                         TABLE_INSERT ; [+2]
       60 GETIMPORT                        R2 K4 [table.insert]
       62 CALL                             R2 -1 0
       63 NEWCLOSURE                       R2 P2
       64 CAPTURE                          VAL R1
       65 RETURN                           R2 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_canSendFromHost"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 1
        6 JUMPIF                           R0 ; [+1]
        7 RETURN                           R0 0
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K1 ["update"]
       11 GETUPVAL                         R1 3
       12 GETUPVAL                         R2 4
       13 LOADB                            R3 0
       14 CALL                             R2 1 -1
       15 CALL                             R0 -1 1
       16 JUMPIFNOT                        R0 ; [+8]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K2 ["_fireOtherSide"]
       20 GETUPVAL                         R2 2
       21 GETUPVAL                         R3 5
       22 LOADNIL                          R4
       23 MOVE                             R5 R0
       24 CALL                             R1 4 0
       25 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["ContextServices"]
        3 GETTABLEKS                       R3 R3 K1 ["Plugin"]
        5 NAMECALL                         R3 R3 K2 ["use"]
        7 CALL                             R3 1 1
        8 NAMECALL                         R3 R3 K3 ["get"]
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K4 ["useContext"]
       14 GETUPVAL                         R5 2
       15 GETTABLEKS                       R5 R5 K5 ["Context"]
       17 CALL                             R4 1 1
       18 GETTABLEKS                       R4 R4 K6 ["getNetworking"]
       20 CALL                             R4 0 1
       21 GETUPVAL                         R5 1
       22 GETTABLEKS                       R5 R5 K7 ["useMemo"]
       24 NEWCLOSURE                       R6 P0
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          VAL R2
       27 CAPTURE                          UPVAL U4
       28 CAPTURE                          VAL R1
       29 NEWTABLE                         R7 0 2
       31 GETTABLEKS                       R8 R1 K8 ["observeMap"]
       33 MOVE                             R9 R2
       34 SETLIST                          R7 R8 2 [1]
       36 CALL                             R5 2 1
       37 GETUPVAL                         R6 5
       38 GETTABLEKS                       R6 R6 K9 ["useSignalState"]
       40 MOVE                             R7 R5
       41 CALL                             R6 1 1
       42 GETUPVAL                         R7 1
       43 GETTABLEKS                       R7 R7 K7 ["useMemo"]
       45 DUPCLOSURE                       R8 K10 [PROTO_8]
       46 CAPTURE                          UPVAL U4
       47 CAPTURE                          UPVAL U6
       48 NEWTABLE                         R9 0 3
       50 MOVE                             R10 R4
       51 MOVE                             R11 R0
       52 MOVE                             R12 R5
       53 SETLIST                          R9 R10 3 [1]
       55 CALL                             R7 2 1
       56 GETUPVAL                         R8 1
       57 GETTABLEKS                       R8 R8 K11 ["useEffect"]
       59 NEWCLOSURE                       R9 P2
       60 CAPTURE                          UPVAL U4
       61 CAPTURE                          VAL R4
       62 CAPTURE                          VAL R0
       63 CAPTURE                          VAL R7
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R3
       66 NEWTABLE                         R10 0 5
       68 MOVE                             R11 R3
       69 MOVE                             R12 R4
       70 MOVE                             R13 R0
       71 MOVE                             R14 R5
       72 MOVE                             R15 R7
       73 SETLIST                          R10 R11 5 [1]
       75 CALL                             R8 2 0
       76 GETUPVAL                         R8 1
       77 GETTABLEKS                       R8 R8 K12 ["useCallback"]
       79 NEWCLOSURE                       R9 P3
       80 CAPTURE                          UPVAL U4
       81 CAPTURE                          VAL R3
       82 CAPTURE                          VAL R4
       83 CAPTURE                          VAL R7
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R0
       86 NEWTABLE                         R10 0 5
       88 MOVE                             R11 R3
       89 MOVE                             R12 R4
       90 MOVE                             R13 R0
       91 MOVE                             R14 R7
       92 MOVE                             R15 R5
       93 SETLIST                          R10 R11 5 [1]
       95 CALL                             R8 2 1
       96 GETUPVAL                         R9 1
       97 GETTABLEKS                       R9 R9 K11 ["useEffect"]
       99 MOVE                             R10 R8
      100 NEWTABLE                         R11 0 2
      102 MOVE                             R12 R8
      103 MOVE                             R13 R6
      104 SETLIST                          R11 R12 2 [1]
      106 CALL                             R9 2 0
      107 RETURN                           R8 1

PROTO_15:
        0 DUPTABLE                         R0 K3 [{[1] = 0, ["pending"]}]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K2 ["pending"]
        5 RETURN                           R0 1

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["kind"]
        2 JUMPIFNOTEQKS                    R1 K1 ["snapshot"] ; [+12]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K2 ["setMap"]
        7 GETTABLEKS                       R2 R0 K3 ["entries"]
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R2 R0 K4 ["rootKeys"]
       13 CALL                             R1 1 0
       14 RETURN                           R0 0
       15 GETUPVAL                         R1 2
       16 CALL                             R1 0 1
       17 JUMPIFNOT                        R1 ; [+9]
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K5 ["setMany"]
       21 GETTABLEKS                       R2 R0 K6 ["upserts"]
       23 GETTABLEKS                       R3 R0 K7 ["removes"]
       25 CALL                             R1 2 0
       26 RETURN                           R0 0
       27 GETTABLEKS                       R1 R0 K7 ["removes"]
       29 LOADNIL                          R2
       30 LOADNIL                          R3
       31 FORGPREP                         R1
       32 GETUPVAL                         R6 0
       33 GETTABLEKS                       R6 R6 K8 ["set"]
       35 MOVE                             R7 R5
       36 LOADNIL                          R8
       37 CALL                             R6 2 0
       38 FORGLOOP                         R1 2 ; [-7]
       40 GETTABLEKS                       R1 R0 K6 ["upserts"]
       42 LOADNIL                          R2
       43 LOADNIL                          R3
       44 FORGPREP                         R1
       45 GETUPVAL                         R6 0
       46 GETTABLEKS                       R6 R6 K8 ["set"]
       48 MOVE                             R7 R4
       49 MOVE                             R8 R5
       50 CALL                             R6 2 0
       51 FORGLOOP                         R1 2 ; [-7]
       53 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R1 R0 K0 ["count"]
        8 SUBK                             R1 R1 K1 [1]
        9 SETTABLEKS                       R1 R0 K0 ["count"]
       11 GETUPVAL                         R0 1
       12 GETTABLEKS                       R0 R0 K0 ["count"]
       14 LOADN                            R1 0
       15 JUMPIFNOTLT                      R1 R0 ; [+2]
       17 RETURN                           R0 0
       18 GETUPVAL                         R0 1
       19 GETTABLEKS                       R0 R0 K2 ["pending"]
       21 GETUPVAL                         R1 1
       22 NEWTABLE                         R2 0 0
       24 SETTABLEKS                       R2 R1 K2 ["pending"]
       26 MOVE                             R1 R0
       27 LOADNIL                          R2
       28 LOADNIL                          R3
       29 FORGPREP                         R1
       30 GETUPVAL                         R6 2
       31 MOVE                             R7 R5
       32 CALL                             R6 1 0
       33 FORGLOOP                         R1 2 ; [-4]
       35 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["count"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["count"]
        6 LOADB                            R0 0
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          REF R0
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U1
       11 CLOSEUPVALS                      R0
       12 RETURN                           R1 1

PROTO_19:
        0 GETIMPORT                        R0 K2 [os.clock]
        2 CALL                             R0 0 1
        3 SETUPVAL                         R0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K3 ["_fireOtherSide"]
        7 GETUPVAL                         R1 2
        8 GETUPVAL                         R2 3
        9 LOADNIL                          R3
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_20:
        0 JUMPIFNOTEQKNIL                  R1 ; [+2]
        2 RETURN                           R0 0
        3 GETTABLEKS                       R2 R1 K0 ["kind"]
        5 JUMPIFNOTEQKS                    R2 K1 ["snapshot"] ; [+3]
        7 LOADNIL                          R2
        8 SETUPVAL                         R2 0
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K2 ["receive"]
       12 GETUPVAL                         R3 2
       13 MOVE                             R4 R1
       14 CALL                             R2 2 3
       15 SETUPVAL                         R2 2
       16 JUMPIFNOT                        R3 ; [+31]
       17 GETUPVAL                         R5 3
       18 GETTABLEKS                       R5 R5 K3 ["count"]
       20 JUMPIFNOTEQKN                    R5 K4 [0] ; [+5]
       22 GETUPVAL                         R5 4
       23 MOVE                             R6 R1
       24 CALL                             R5 1 0
       25 JUMP                             ; [+22]
       26 GETTABLEKS                       R5 R1 K0 ["kind"]
       28 JUMPIFNOTEQKS                    R5 K1 ["snapshot"] ; [+10]
       30 GETUPVAL                         R5 3
       31 NEWTABLE                         R6 0 1
       33 MOVE                             R7 R1
       34 SETLIST                          R6 R7 1 [1]
       36 SETTABLEKS                       R6 R5 K5 ["pending"]
       38 JUMP                             ; [+9]
       39 GETUPVAL                         R6 3
       40 GETTABLEKS                       R6 R6 K5 ["pending"]
       42 FASTCALL2                        TABLE_INSERT R6 R1 ; [+4]
       44 MOVE                             R7 R1
       45 GETIMPORT                        R5 K8 [table.insert]
       47 CALL                             R5 2 0
       48 JUMPIFNOT                        R4 ; [+20]
       49 GETUPVAL                         R5 1
       50 GETTABLEKS                       R5 R5 K9 ["isAwaitingSnapshot"]
       52 GETUPVAL                         R6 0
       53 GETIMPORT                        R7 K12 [os.clock]
       55 CALL                             R7 0 -1
       56 CALL                             R5 -1 1
       57 JUMPIF                           R5 ; [+11]
       58 GETIMPORT                        R5 K12 [os.clock]
       60 CALL                             R5 0 1
       61 SETUPVAL                         R5 0
       62 GETUPVAL                         R5 1
       63 GETTABLEKS                       R5 R5 K13 ["_fireOtherSide"]
       65 GETUPVAL                         R6 5
       66 GETUPVAL                         R7 6
       67 LOADNIL                          R8
       68 CALL                             R5 3 0
       69 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["EMPTY_MIRROR"]
        3 LOADNIL                          R1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          REF R1
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          UPVAL U2
        9 NEWCLOSURE                       R3 P1
       10 CAPTURE                          REF R1
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          REF R0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          UPVAL U2
       17 NEWTABLE                         R4 0 0
       19 GETUPVAL                         R5 1
       20 NAMECALL                         R5 R5 K1 ["IsGuest"]
       22 CALL                             R5 1 1
       23 JUMPIFNOT                        R5 ; [+14]
       24 GETUPVAL                         R5 1
       25 GETUPVAL                         R7 2
       26 MOVE                             R8 R3
       27 NAMECALL                         R5 R5 K2 ["OnGuestEvent"]
       29 CALL                             R5 3 2
       30 JUMPIFNOT                        R6 ; [+7]
       31 FASTCALL2                        TABLE_INSERT R4 R6 ; [+5]
       33 MOVE                             R8 R4
       34 MOVE                             R9 R6
       35 GETIMPORT                        R7 K5 [table.insert]
       37 CALL                             R7 2 0
       38 GETUPVAL                         R5 1
       39 NAMECALL                         R5 R5 K6 ["IsHost"]
       41 CALL                             R5 1 1
       42 JUMPIFNOT                        R5 ; [+14]
       43 GETUPVAL                         R5 1
       44 GETUPVAL                         R7 2
       45 MOVE                             R8 R3
       46 NAMECALL                         R5 R5 K7 ["OnHostEvent"]
       48 CALL                             R5 3 2
       49 JUMPIFNOT                        R6 ; [+7]
       50 FASTCALL2                        TABLE_INSERT R4 R6 ; [+5]
       52 MOVE                             R8 R4
       53 MOVE                             R9 R6
       54 GETIMPORT                        R7 K5 [table.insert]
       56 CALL                             R7 2 0
       57 MOVE                             R6 R4
       58 GETUPVAL                         R7 0
       59 GETTABLEKS                       R7 R7 K8 ["_connectDataModelTypeChanged"]
       61 GETUPVAL                         R8 5
       62 MOVE                             R9 R2
       63 CALL                             R7 2 -1
       64 FASTCALL                         TABLE_INSERT ; [+2]
       65 GETIMPORT                        R5 K5 [table.insert]
       67 CALL                             R5 -1 0
       68 GETIMPORT                        R5 K11 [os.clock]
       70 CALL                             R5 0 1
       71 MOVE                             R1 R5
       72 GETUPVAL                         R5 0
       73 GETTABLEKS                       R5 R5 K12 ["_fireOtherSide"]
       75 GETUPVAL                         R6 1
       76 GETUPVAL                         R7 2
       77 LOADNIL                          R8
       78 CALL                             R5 3 0
       79 NEWCLOSURE                       R5 P2
       80 CAPTURE                          VAL R4
       81 CLOSEUPVALS                      R0
       82 RETURN                           R5 1

PROTO_23:
        0 DUPTABLE                         R0 K4 [{"get", "observe", "getMap", "observeMap"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["get"]
        4 SETTABLEKS                       R1 R0 K0 ["get"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K1 ["observe"]
        9 SETTABLEKS                       R1 R0 K1 ["observe"]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K2 ["getMap"]
       14 SETTABLEKS                       R1 R0 K2 ["getMap"]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K3 ["observeMap"]
       19 SETTABLEKS                       R1 R0 K3 ["observeMap"]
       21 RETURN                           R0 1

PROTO_24:
        0 DUPTABLE                         R0 K3 [{"reader", "observeRootKeys", "hold"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["reader"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["observeRootKeys"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["hold"]
       10 RETURN                           R0 1

PROTO_25:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Plugin"]
        5 NAMECALL                         R1 R1 K2 ["use"]
        7 CALL                             R1 1 1
        8 NAMECALL                         R1 R1 K3 ["get"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K4 ["useContext"]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K5 ["Context"]
       17 CALL                             R2 1 1
       18 GETTABLEKS                       R2 R2 K6 ["getNetworking"]
       20 CALL                             R2 0 1
       21 GETUPVAL                         R3 3
       22 CALL                             R3 0 1
       23 GETUPVAL                         R4 4
       24 GETUPVAL                         R5 5
       25 GETTABLEKS                       R5 R5 K7 ["NO_ROOT_KEYS"]
       27 CALL                             R4 1 2
       28 GETUPVAL                         R6 1
       29 GETTABLEKS                       R6 R6 K8 ["useMemo"]
       31 DUPCLOSURE                       R7 K9 [PROTO_15]
       32 NEWTABLE                         R8 0 0
       34 CALL                             R6 2 1
       35 GETUPVAL                         R7 1
       36 GETTABLEKS                       R7 R7 K10 ["useCallback"]
       38 NEWCLOSURE                       R8 P1
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R5
       41 CAPTURE                          UPVAL U6
       42 NEWTABLE                         R9 0 4
       44 GETTABLEKS                       R10 R3 K11 ["setMap"]
       46 GETTABLEKS                       R11 R3 K12 ["set"]
       48 GETTABLEKS                       R12 R3 K13 ["setMany"]
       50 MOVE                             R13 R5
       51 SETLIST                          R9 R10 4 [1]
       53 CALL                             R7 2 1
       54 GETUPVAL                         R8 1
       55 GETTABLEKS                       R8 R8 K10 ["useCallback"]
       57 NEWCLOSURE                       R9 P2
       58 CAPTURE                          VAL R6
       59 CAPTURE                          VAL R7
       60 NEWTABLE                         R10 0 2
       62 MOVE                             R11 R6
       63 MOVE                             R12 R7
       64 SETLIST                          R10 R11 2 [1]
       66 CALL                             R8 2 1
       67 GETUPVAL                         R9 1
       68 GETTABLEKS                       R9 R9 K14 ["useEffect"]
       70 NEWCLOSURE                       R10 P3
       71 CAPTURE                          UPVAL U5
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R0
       74 CAPTURE                          VAL R6
       75 CAPTURE                          VAL R7
       76 CAPTURE                          VAL R1
       77 NEWTABLE                         R11 0 5
       79 MOVE                             R12 R1
       80 MOVE                             R13 R2
       81 MOVE                             R14 R0
       82 MOVE                             R15 R7
       83 MOVE                             R16 R6
       84 SETLIST                          R11 R12 5 [1]
       86 CALL                             R9 2 0
       87 GETUPVAL                         R9 1
       88 GETTABLEKS                       R9 R9 K8 ["useMemo"]
       90 NEWCLOSURE                       R10 P4
       91 CAPTURE                          VAL R3
       92 NEWTABLE                         R11 0 1
       94 MOVE                             R12 R3
       95 SETLIST                          R11 R12 1 [1]
       97 CALL                             R9 2 1
       98 GETUPVAL                         R10 1
       99 GETTABLEKS                       R10 R10 K8 ["useMemo"]
      101 NEWCLOSURE                       R11 P5
      102 CAPTURE                          VAL R9
      103 CAPTURE                          VAL R4
      104 CAPTURE                          VAL R8
      105 NEWTABLE                         R12 0 3
      107 MOVE                             R13 R9
      108 MOVE                             R14 R4
      109 MOVE                             R15 R8
      110 SETLIST                          R12 R13 3 [1]
      112 CALL                             R10 2 -1
      113 RETURN                           R10 -1

PROTO_26:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useProducer"]
        3 GETUPVAL                         R3 1
        4 MOVE                             R4 R0
        5 MOVE                             R5 R1
        6 CALL                             R2 3 -1
        7 RETURN                           R2 -1

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useConsumer"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_28:
        0 DUPTABLE                         R1 K3 [{"networkId", "useSignalProducer", "useSignalConsumer"}]
        1 SETTABLEKS                       R0 R1 K0 ["networkId"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R0
        6 SETTABLEKS                       R2 R1 K1 ["useSignalProducer"]
        8 NEWCLOSURE                       R2 P1
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R2 R1 K2 ["useSignalConsumer"]
       13 RETURN                           R1 1

PROTO_29:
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
       11 JUMPIFEQ                         R7 R6 ; [+3]
       13 LOADB                            R7 0
       14 RETURN                           R7 1
       15 FORGLOOP                         R2 2 ; [-6]
       17 LOADB                            R2 1
       18 RETURN                           R2 1

PROTO_30:
        0 PREPVARARGS                      3
        1 NAMECALL                         R3 R0 K0 ["IsGuest"]
        3 CALL                             R3 1 1
        4 JUMPIFNOT                        R3 ; [+6]
        5 MOVE                             R5 R1
        6 MOVE                             R6 R2
        7 GETVARARGS                       R7 -1
        8 NAMECALL                         R3 R0 K1 ["FireHost"]
       10 CALL                             R3 -1 0
       11 NAMECALL                         R3 R0 K2 ["IsHost"]
       13 CALL                             R3 1 1
       14 JUMPIFNOT                        R3 ; [+6]
       15 MOVE                             R5 R1
       16 MOVE                             R6 R2
       17 GETVARARGS                       R7 -1
       18 NAMECALL                         R3 R0 K3 ["FireGuest"]
       20 CALL                             R3 -1 0
       21 RETURN                           R0 0

PROTO_31:
        0 NAMECALL                         R3 R1 K0 ["IsHost"]
        2 CALL                             R3 1 1
        3 JUMPIFNOT                        R3 ; [+6]
        4 GETTABLEKS                       R4 R0 K1 ["HostDataModelTypeIsCurrent"]
        6 JUMPIFEQKB                       R4 FALSE ; [+2]
        8 LOADB                            R3 0 +1
        9 LOADB                            R3 1
       10 NOT                              R2 R3
       11 RETURN                           R2 1

PROTO_32:
        0 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K1 ["FocusedDataModelSession"]
       11 JUMPIFNOT                        R0 ; [+7]
       12 GETTABLEKS                       R1 R0 K2 ["CurrentDataModelTypeChanged"]
       14 GETUPVAL                         R3 2
       15 NAMECALL                         R1 R1 K3 ["Connect"]
       17 CALL                             R1 2 1
       18 SETUPVAL                         R1 0
       19 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K1 ["FocusedDataModelSession"]
       11 JUMPIFNOT                        R0 ; [+7]
       12 GETTABLEKS                       R1 R0 K2 ["CurrentDataModelTypeChanged"]
       14 GETUPVAL                         R3 2
       15 NAMECALL                         R1 R1 K3 ["Connect"]
       17 CALL                             R1 2 1
       18 SETUPVAL                         R1 0
       19 GETUPVAL                         R0 2
       20 CALL                             R0 0 0
       21 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K0 ["Disconnect"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_36:
        0 GETTABLEKS                       R2 R0 K0 ["MultipleDocumentInterfaceInstance"]
        2 JUMPIF                           R2 ; [+2]
        3 DUPCLOSURE                       R3 K1 [PROTO_32]
        4 RETURN                           R3 1
        5 LOADNIL                          R3
        6 NEWCLOSURE                       R4 P1
        7 CAPTURE                          REF R3
        8 CAPTURE                          VAL R2
        9 CAPTURE                          VAL R1
       10 JUMPIFNOT                        R3 ; [+4]
       11 NAMECALL                         R5 R3 K2 ["Disconnect"]
       13 CALL                             R5 1 0
       14 LOADNIL                          R3
       15 GETTABLEKS                       R5 R2 K3 ["FocusedDataModelSession"]
       17 JUMPIFNOT                        R5 ; [+7]
       18 GETTABLEKS                       R6 R5 K4 ["CurrentDataModelTypeChanged"]
       20 MOVE                             R8 R1
       21 NAMECALL                         R6 R6 K5 ["Connect"]
       23 CALL                             R6 2 1
       24 MOVE                             R3 R6
       25 LOADK                            R7 K3 ["FocusedDataModelSession"]
       26 NAMECALL                         R5 R2 K6 ["GetPropertyChangedSignal"]
       28 CALL                             R5 2 1
       29 NEWCLOSURE                       R7 P2
       30 CAPTURE                          REF R3
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R1
       33 NAMECALL                         R5 R5 K5 ["Connect"]
       35 CALL                             R5 2 1
       36 NEWCLOSURE                       R6 P3
       37 CAPTURE                          VAL R5
       38 CAPTURE                          REF R3
       39 CLOSEUPVALS                      R3
       40 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Contexts"]
       18 GETTABLEKS                       R3 R3 K9 ["NetworkingContext"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K10 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["Util"]
       32 GETTABLEKS                       R5 R5 K12 ["Signals"]
       34 GETTABLEKS                       R5 R5 K13 ["Experimental"]
       36 GETTABLEKS                       R5 R5 K14 ["SignalExperimentalUtils"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Parent"]
       43 GETTABLEKS                       R6 R6 K12 ["Signals"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K6 ["Parent"]
       50 GETTABLEKS                       R7 R7 K15 ["SignalsReact"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K16 ["Flags"]
       57 GETTABLEKS                       R8 R8 K17 ["getFFlagAnimationEditorPluginUI"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K18 ["Hooks"]
       64 GETTABLEKS                       R9 R9 K19 ["useNewSignalState"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K18 ["Hooks"]
       71 GETTABLEKS                       R10 R10 K20 ["useSignalDispatcher"]
       73 CALL                             R9 1 1
       74 GETIMPORT                        R10 K22 [game]
       76 LOADK                            R12 K23 ["HttpService"]
       77 NAMECALL                         R10 R10 K24 ["GetService"]
       79 CALL                             R10 2 1
       80 NEWTABLE                         R11 16 0
       82 GETIMPORT                        R12 K27 [table.freeze]
       84 DUPTABLE                         R13 K32 [{["epoch"] = , ["version"] = 0}]
       85 CALL                             R12 1 1
       86 SETTABLEKS                       R12 R11 K33 ["EMPTY_MIRROR"]
       88 GETIMPORT                        R12 K27 [table.freeze]
       90 NEWTABLE                         R13 0 0
       92 CALL                             R12 1 1
       93 SETTABLEKS                       R12 R11 K34 ["NO_ROOT_KEYS"]
       95 LOADN                            R12 1
       96 SETTABLEKS                       R12 R11 K35 ["SNAPSHOT_RETRY_SECONDS"]
       98 DUPCLOSURE                       R12 K36 [PROTO_0]
       99 CAPTURE                          VAL R11
      100 SETTABLEKS                       R12 R11 K37 ["isAwaitingSnapshot"]
      102 DUPCLOSURE                       R12 K38 [PROTO_1]
      103 CAPTURE                          VAL R11
      104 SETTABLEKS                       R12 R11 K39 ["isEqual"]
      106 DUPCLOSURE                       R12 K40 [PROTO_2]
      107 SETTABLEKS                       R12 R11 K41 ["createProducer"]
      109 DUPCLOSURE                       R12 K42 [PROTO_3]
      110 SETTABLEKS                       R12 R11 K43 ["snapshot"]
      112 DUPCLOSURE                       R12 K44 [PROTO_4]
      113 CAPTURE                          VAL R11
      114 SETTABLEKS                       R12 R11 K45 ["update"]
      116 DUPCLOSURE                       R12 K46 [PROTO_5]
      117 SETTABLEKS                       R12 R11 K47 ["receive"]
      119 DUPCLOSURE                       R12 K48 [PROTO_14]
      120 CAPTURE                          VAL R1
      121 CAPTURE                          VAL R3
      122 CAPTURE                          VAL R2
      123 CAPTURE                          VAL R4
      124 CAPTURE                          VAL R11
      125 CAPTURE                          VAL R6
      126 CAPTURE                          VAL R10
      127 SETTABLEKS                       R12 R11 K49 ["useProducer"]
      129 DUPCLOSURE                       R12 K50 [PROTO_25]
      130 CAPTURE                          VAL R1
      131 CAPTURE                          VAL R3
      132 CAPTURE                          VAL R2
      133 CAPTURE                          VAL R9
      134 CAPTURE                          VAL R8
      135 CAPTURE                          VAL R11
      136 CAPTURE                          VAL R7
      137 SETTABLEKS                       R12 R11 K51 ["useConsumer"]
      139 DUPCLOSURE                       R12 K52 [PROTO_28]
      140 CAPTURE                          VAL R11
      141 SETTABLEKS                       R12 R11 K53 ["create"]
      143 DUPCLOSURE                       R12 K54 [PROTO_29]
      144 SETTABLEKS                       R12 R11 K55 ["_areKeysEqual"]
      146 DUPCLOSURE                       R12 K56 [PROTO_30]
      147 SETTABLEKS                       R12 R11 K57 ["_fireOtherSide"]
      149 DUPCLOSURE                       R12 K58 [PROTO_31]
      150 SETTABLEKS                       R12 R11 K59 ["_canSendFromHost"]
      152 DUPCLOSURE                       R12 K60 [PROTO_36]
      153 SETTABLEKS                       R12 R11 K61 ["_connectDataModelTypeChanged"]
      155 RETURN                           R11 1
