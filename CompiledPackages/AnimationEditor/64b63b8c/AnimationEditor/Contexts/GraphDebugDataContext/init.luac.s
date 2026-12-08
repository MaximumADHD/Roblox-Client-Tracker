PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeMap"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 LOADNIL                          R2
        6 MOVE                             R3 R1
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETTABLEKS                       R8 R7 K1 ["debugTargetIdentifier"]
       12 GETTABLEKS                       R8 R8 K2 ["type"]
       14 GETUPVAL                         R9 1
       15 JUMPIFNOTEQ                      R8 R9 ; [+3]
       17 GETTABLEKS                       R2 R7 K1 ["debugTargetIdentifier"]
       19 FORGLOOP                         R3 2 ; [-10]
       21 RETURN                           R2 1

PROTO_1:
        0 LOADNIL                          R1
        1 GETIMPORT                        R2 K3 [Enum.StudioDataModelType.PlayServer]
        3 JUMPIFNOTEQ                      R0 R2 ; [+3]
        5 LOADK                            R1 K4 ["server"]
        6 JUMP                             ; [+7]
        7 GETIMPORT                        R2 K6 [Enum.StudioDataModelType.PlayClient]
        9 JUMPIFNOTEQ                      R0 R2 ; [+3]
       11 LOADK                            R1 K7 ["client"]
       12 JUMP                             ; [+1]
       13 LOADK                            R1 K8 ["edit"]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K9 ["createComputed"]
       17 NEWCLOSURE                       R3 P0
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          REF R1
       20 CALL                             R2 1 -1
       21 CLOSEUPVALS                      R1
       22 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getObserveCurrentDataModelType"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["switchMap"]
        8 MOVE                             R2 R0
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CALL                             R1 2 -1
       13 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Plugin"]
        5 NAMECALL                         R1 R1 K2 ["use"]
        7 CALL                             R1 1 1
        8 NAMECALL                         R1 R1 K3 ["get"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K4 ["useMemo"]
       14 NEWCLOSURE                       R3 P0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R1
       17 CAPTURE                          UPVAL U3
       18 CAPTURE                          UPVAL U4
       19 CAPTURE                          VAL R0
       20 NEWTABLE                         R4 0 1
       22 MOVE                             R5 R1
       23 SETLIST                          R4 R5 1 [1]
       25 CALL                             R2 2 1
       26 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["observe"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["toLookupKey"]
        6 MOVE                             R4 R0
        7 MOVE                             R5 R1
        8 CALL                             R3 2 -1
        9 CALL                             R2 -1 -1
       10 RETURN                           R2 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useCallback"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 NEWTABLE                         R3 0 1
        8 GETTABLEKS                       R4 R0 K1 ["observe"]
       10 SETLIST                          R3 R4 1 [1]
       12 CALL                             R1 2 1
       13 RETURN                           R1 1

PROTO_6:
        0 JUMPIFNOT                        R1 ; [+7]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["sanitizeDebugData"]
        4 MOVE                             R3 R1
        5 CALL                             R2 1 1
        6 MOVE                             R1 R2
        7 JUMP                             ; [+1]
        8 LOADNIL                          R1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K1 ["debugTargetIdentifierToId"]
       12 MOVE                             R3 R0
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K2 ["get"]
       17 MOVE                             R4 R2
       18 CALL                             R3 1 1
       19 JUMPIFNOTEQKNIL                  R1 ; [+8]
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K3 ["set"]
       24 MOVE                             R5 R2
       25 LOADNIL                          R6
       26 CALL                             R4 2 0
       27 JUMP                             ; [+10]
       28 GETUPVAL                         R4 1
       29 GETTABLEKS                       R4 R4 K3 ["set"]
       31 MOVE                             R5 R2
       32 DUPTABLE                         R6 K6 [{"debugTargetIdentifier", "debugDataMap"}]
       33 SETTABLEKS                       R0 R6 K4 ["debugTargetIdentifier"]
       35 SETTABLEKS                       R1 R6 K5 ["debugDataMap"]
       37 CALL                             R4 2 0
       38 NEWTABLE                         R4 0 0
       40 JUMPIFNOT                        R3 ; [+12]
       41 GETTABLEKS                       R5 R3 K5 ["debugDataMap"]
       43 JUMPIFNOT                        R5 ; [+9]
       44 GETTABLEKS                       R5 R3 K5 ["debugDataMap"]
       46 LOADNIL                          R6
       47 LOADNIL                          R7
       48 FORGPREP                         R5
       49 LOADB                            R10 1
       50 SETTABLE                         R10 R4 R8
       51 FORGLOOP                         R5 1 ; [-3]
       53 JUMPIFNOT                        R1 ; [+20]
       54 MOVE                             R5 R1
       55 LOADNIL                          R6
       56 LOADNIL                          R7
       57 FORGPREP                         R5
       58 LOADNIL                          R10
       59 SETTABLE                         R10 R4 R8
       60 GETUPVAL                         R10 0
       61 GETTABLEKS                       R10 R10 K7 ["toLookupKey"]
       63 MOVE                             R11 R0
       64 MOVE                             R12 R8
       65 CALL                             R10 2 1
       66 GETUPVAL                         R11 2
       67 GETTABLEKS                       R11 R11 K3 ["set"]
       69 MOVE                             R12 R10
       70 MOVE                             R13 R9
       71 CALL                             R11 2 0
       72 FORGLOOP                         R5 2 ; [-15]
       74 MOVE                             R5 R4
       75 LOADNIL                          R6
       76 LOADNIL                          R7
       77 FORGPREP                         R5
       78 GETUPVAL                         R10 0
       79 GETTABLEKS                       R10 R10 K7 ["toLookupKey"]
       81 MOVE                             R11 R0
       82 MOVE                             R12 R8
       83 CALL                             R10 2 1
       84 GETUPVAL                         R11 2
       85 GETTABLEKS                       R11 R11 K3 ["set"]
       87 MOVE                             R12 R10
       88 LOADNIL                          R13
       89 CALL                             R11 2 0
       90 FORGLOOP                         R5 1 ; [-13]
       92 RETURN                           R0 0

PROTO_7:
        0 JUMPIFNOT                        R1 ; [+7]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["sanitizeDebugData"]
        4 MOVE                             R3 R1
        5 CALL                             R2 1 1
        6 MOVE                             R1 R2
        7 JUMP                             ; [+1]
        8 LOADNIL                          R1
        9 GETUPVAL                         R2 1
       10 MOVE                             R3 R0
       11 MOVE                             R4 R1
       12 CALL                             R2 2 0
       13 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["setMap"]
        7 MOVE                             R3 R1
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createEffect"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["setMap"]
        7 MOVE                             R3 R1
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createEffect"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_12:
        0 DUPTABLE                         R0 K3 [{"setDebugDataAsync", "observeDebugData", "observeActiveDebugTargetIdentifier"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["setDebugDataAsync"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["observeDebugData"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["observeActiveDebugTargetIdentifier"]
       10 RETURN                           R0 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 MOVE                             R4 R2
        6 CALL                             R3 1 1
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K0 ["useCallback"]
       10 NEWCLOSURE                       R5 P0
       11 CAPTURE                          VAL R1
       12 CAPTURE                          UPVAL U3
       13 NEWTABLE                         R6 0 1
       15 GETTABLEKS                       R7 R1 K1 ["observe"]
       17 SETLIST                          R6 R7 1 [1]
       19 CALL                             R4 2 1
       20 GETUPVAL                         R5 2
       21 GETTABLEKS                       R5 R5 K0 ["useCallback"]
       23 NEWCLOSURE                       R6 P1
       24 CAPTURE                          UPVAL U3
       25 CAPTURE                          VAL R2
       26 CAPTURE                          VAL R1
       27 NEWTABLE                         R7 0 3
       29 GETTABLEKS                       R8 R1 K2 ["set"]
       31 GETTABLEKS                       R9 R2 K3 ["get"]
       33 GETTABLEKS                       R10 R2 K2 ["set"]
       35 SETLIST                          R7 R8 3 [1]
       37 CALL                             R5 2 1
       38 GETUPVAL                         R6 4
       39 GETTABLEKS                       R6 R6 K4 ["useConsumer"]
       41 MOVE                             R7 R5
       42 CALL                             R6 1 1
       43 GETUPVAL                         R7 2
       44 GETTABLEKS                       R7 R7 K0 ["useCallback"]
       46 NEWCLOSURE                       R8 P2
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          VAL R6
       49 NEWTABLE                         R9 0 1
       51 MOVE                             R10 R6
       52 SETLIST                          R9 R10 1 [1]
       54 CALL                             R7 2 1
       55 GETUPVAL                         R8 5
       56 GETTABLEKS                       R8 R8 K5 ["useSignalConsumer"]
       58 LOADNIL                          R9
       59 CALL                             R8 1 1
       60 GETUPVAL                         R9 6
       61 GETTABLEKS                       R9 R9 K5 ["useSignalConsumer"]
       63 LOADNIL                          R10
       64 CALL                             R9 1 1
       65 GETUPVAL                         R10 2
       66 GETTABLEKS                       R10 R10 K6 ["useEffect"]
       68 NEWCLOSURE                       R11 P3
       69 CAPTURE                          UPVAL U7
       70 CAPTURE                          VAL R9
       71 CAPTURE                          VAL R2
       72 NEWTABLE                         R12 0 2
       74 MOVE                             R13 R9
       75 GETTABLEKS                       R14 R2 K7 ["setMap"]
       77 SETLIST                          R12 R13 2 [1]
       79 CALL                             R10 2 0
       80 GETUPVAL                         R10 2
       81 GETTABLEKS                       R10 R10 K6 ["useEffect"]
       83 NEWCLOSURE                       R11 P4
       84 CAPTURE                          UPVAL U7
       85 CAPTURE                          VAL R8
       86 CAPTURE                          VAL R1
       87 NEWTABLE                         R12 0 2
       89 MOVE                             R13 R8
       90 GETTABLEKS                       R14 R1 K7 ["setMap"]
       92 SETLIST                          R12 R13 2 [1]
       94 CALL                             R10 2 0
       95 GETUPVAL                         R10 2
       96 GETTABLEKS                       R10 R10 K8 ["useMemo"]
       98 NEWCLOSURE                       R11 P5
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R4
      101 CAPTURE                          VAL R3
      102 NEWTABLE                         R12 0 3
      104 MOVE                             R13 R7
      105 MOVE                             R14 R4
      106 MOVE                             R15 R3
      107 SETLIST                          R12 R13 3 [1]
      109 CALL                             R10 2 1
      110 GETUPVAL                         R11 2
      111 GETTABLEKS                       R11 R11 K9 ["createElement"]
      113 GETUPVAL                         R12 8
      114 GETTABLEKS                       R12 R12 K10 ["Provider"]
      116 DUPTABLE                         R13 K12 [{"value"}]
      117 SETTABLEKS                       R10 R13 K11 ["value"]
      119 GETTABLEKS                       R14 R0 K13 ["children"]
      121 CALL                             R11 3 -1
      122 RETURN                           R11 -1

PROTO_14:
        0 JUMPIFNOT                        R1 ; [+7]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["sanitizeDebugData"]
        4 MOVE                             R3 R1
        5 CALL                             R2 1 1
        6 MOVE                             R1 R2
        7 JUMP                             ; [+1]
        8 LOADNIL                          R1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K1 ["debugTargetIdentifierToId"]
       12 MOVE                             R3 R0
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K2 ["get"]
       17 MOVE                             R4 R2
       18 CALL                             R3 1 1
       19 JUMPIFNOTEQKNIL                  R1 ; [+8]
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K3 ["set"]
       24 MOVE                             R5 R2
       25 LOADNIL                          R6
       26 CALL                             R4 2 0
       27 JUMP                             ; [+10]
       28 GETUPVAL                         R4 1
       29 GETTABLEKS                       R4 R4 K3 ["set"]
       31 MOVE                             R5 R2
       32 DUPTABLE                         R6 K6 [{"debugTargetIdentifier", "debugDataMap"}]
       33 SETTABLEKS                       R0 R6 K4 ["debugTargetIdentifier"]
       35 SETTABLEKS                       R1 R6 K5 ["debugDataMap"]
       37 CALL                             R4 2 0
       38 NEWTABLE                         R4 0 0
       40 JUMPIFNOT                        R3 ; [+12]
       41 GETTABLEKS                       R5 R3 K5 ["debugDataMap"]
       43 JUMPIFNOT                        R5 ; [+9]
       44 GETTABLEKS                       R5 R3 K5 ["debugDataMap"]
       46 LOADNIL                          R6
       47 LOADNIL                          R7
       48 FORGPREP                         R5
       49 LOADB                            R10 1
       50 SETTABLE                         R10 R4 R8
       51 FORGLOOP                         R5 1 ; [-3]
       53 JUMPIFNOT                        R1 ; [+20]
       54 MOVE                             R5 R1
       55 LOADNIL                          R6
       56 LOADNIL                          R7
       57 FORGPREP                         R5
       58 LOADNIL                          R10
       59 SETTABLE                         R10 R4 R8
       60 GETUPVAL                         R10 0
       61 GETTABLEKS                       R10 R10 K7 ["toLookupKey"]
       63 MOVE                             R11 R0
       64 MOVE                             R12 R8
       65 CALL                             R10 2 1
       66 GETUPVAL                         R11 2
       67 GETTABLEKS                       R11 R11 K3 ["set"]
       69 MOVE                             R12 R10
       70 MOVE                             R13 R9
       71 CALL                             R11 2 0
       72 FORGLOOP                         R5 2 ; [-15]
       74 MOVE                             R5 R4
       75 LOADNIL                          R6
       76 LOADNIL                          R7
       77 FORGPREP                         R5
       78 GETUPVAL                         R10 0
       79 GETTABLEKS                       R10 R10 K7 ["toLookupKey"]
       81 MOVE                             R11 R0
       82 MOVE                             R12 R8
       83 CALL                             R10 2 1
       84 GETUPVAL                         R11 2
       85 GETTABLEKS                       R11 R11 K3 ["set"]
       87 MOVE                             R12 R10
       88 LOADNIL                          R13
       89 CALL                             R11 2 0
       90 FORGLOOP                         R5 1 ; [-13]
       92 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setEphemeralGraphByAssetIdAsync"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["retrievalData"]
        6 GETTABLEKS                       R1 R1 K2 ["animationId"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setEphemeralGraphByAssetIdAsync"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+17]
        4 GETTABLEKS                       R2 R1 K0 ["retrievalData"]
        6 GETTABLEKS                       R2 R2 K1 ["animationId"]
        8 JUMPIFNOT                        R2 ; [+12]
        9 GETTABLEKS                       R2 R1 K0 ["retrievalData"]
       11 GETTABLEKS                       R2 R2 K2 ["loadAsEphemeral"]
       13 JUMPIFNOT                        R2 ; [+7]
       14 GETIMPORT                        R2 K5 [task.spawn]
       16 NEWCLOSURE                       R3 P0
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          VAL R1
       19 CALL                             R2 1 0
       20 RETURN                           R0 0
       21 GETIMPORT                        R2 K5 [task.spawn]
       23 NEWCLOSURE                       R3 P1
       24 CAPTURE                          UPVAL U1
       25 CALL                             R2 1 0
       26 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createEffect"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_19:
        0 DUPTABLE                         R0 K3 [{"setDebugDataAsync", "observeDebugData", "observeActiveDebugTargetIdentifier"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["setDebugDataAsync"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["observeDebugData"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["observeActiveDebugTargetIdentifier"]
       10 RETURN                           R0 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useContext"]
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K1 ["Context"]
        8 CALL                             R2 1 1
        9 GETUPVAL                         R3 0
       10 CALL                             R3 0 1
       11 GETUPVAL                         R4 3
       12 MOVE                             R5 R3
       13 CALL                             R4 1 1
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K2 ["useCallback"]
       17 NEWCLOSURE                       R6 P0
       18 CAPTURE                          VAL R1
       19 CAPTURE                          UPVAL U4
       20 NEWTABLE                         R7 0 1
       22 GETTABLEKS                       R8 R1 K3 ["observe"]
       24 SETLIST                          R7 R8 1 [1]
       26 CALL                             R5 2 1
       27 GETUPVAL                         R6 1
       28 GETTABLEKS                       R6 R6 K2 ["useCallback"]
       30 NEWCLOSURE                       R7 P1
       31 CAPTURE                          UPVAL U4
       32 CAPTURE                          VAL R3
       33 CAPTURE                          VAL R1
       34 NEWTABLE                         R8 0 3
       36 GETTABLEKS                       R9 R1 K4 ["set"]
       38 GETTABLEKS                       R10 R3 K5 ["get"]
       40 GETTABLEKS                       R11 R3 K4 ["set"]
       42 SETLIST                          R8 R9 3 [1]
       44 CALL                             R6 2 1
       45 GETUPVAL                         R7 1
       46 GETTABLEKS                       R7 R7 K6 ["useEffect"]
       48 NEWCLOSURE                       R8 P2
       49 CAPTURE                          UPVAL U5
       50 CAPTURE                          VAL R4
       51 CAPTURE                          VAL R2
       52 NEWTABLE                         R9 0 2
       54 GETTABLEKS                       R10 R2 K7 ["setEphemeralGraphByAssetIdAsync"]
       56 MOVE                             R11 R4
       57 SETLIST                          R9 R10 2 [1]
       59 CALL                             R7 2 0
       60 GETUPVAL                         R7 6
       61 GETTABLEKS                       R7 R7 K8 ["useProducer"]
       63 MOVE                             R8 R6
       64 CALL                             R7 1 0
       65 GETUPVAL                         R7 7
       66 GETTABLEKS                       R7 R7 K9 ["useSignalProducer"]
       68 GETTABLEKS                       R8 R3 K10 ["observeMap"]
       70 CALL                             R7 1 0
       71 GETUPVAL                         R7 8
       72 GETTABLEKS                       R7 R7 K9 ["useSignalProducer"]
       74 GETTABLEKS                       R8 R1 K10 ["observeMap"]
       76 CALL                             R7 1 0
       77 GETUPVAL                         R7 1
       78 GETTABLEKS                       R7 R7 K11 ["useMemo"]
       80 NEWCLOSURE                       R8 P3
       81 CAPTURE                          VAL R6
       82 CAPTURE                          VAL R5
       83 CAPTURE                          VAL R4
       84 NEWTABLE                         R9 0 3
       86 MOVE                             R10 R6
       87 MOVE                             R11 R5
       88 MOVE                             R12 R4
       89 SETLIST                          R9 R10 3 [1]
       91 CALL                             R7 2 1
       92 GETUPVAL                         R8 1
       93 GETTABLEKS                       R8 R8 K12 ["createElement"]
       95 GETUPVAL                         R9 9
       96 GETTABLEKS                       R9 R9 K13 ["Provider"]
       98 DUPTABLE                         R10 K15 [{"value"}]
       99 SETTABLEKS                       R7 R10 K14 ["value"]
      101 GETTABLEKS                       R11 R0 K16 ["children"]
      103 CALL                             R8 3 -1
      104 RETURN                           R8 -1

PROTO_21:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 NEWTABLE                         R3 0 0
        6 GETTABLEKS                       R4 R0 K1 ["children"]
        8 CALL                             R1 3 -1
        9 RETURN                           R1 -1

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
       18 GETTABLEKS                       R3 R3 K9 ["GraphDebugDataContext"]
       20 GETTABLEKS                       R3 R3 K10 ["GraphDebugDataUtils"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Util"]
       27 GETTABLEKS                       R4 R4 K12 ["Networking"]
       29 GETTABLEKS                       R4 R4 K13 ["NetworkUtils"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Parent"]
       36 GETTABLEKS                       R5 R5 K14 ["NodeGraphing"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K11 ["Util"]
       43 GETTABLEKS                       R6 R6 K15 ["Signals"]
       45 GETTABLEKS                       R6 R6 K16 ["PluginSignalUtils"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K6 ["Parent"]
       52 GETTABLEKS                       R7 R7 K17 ["React"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K6 ["Parent"]
       59 GETTABLEKS                       R8 R8 K18 ["ReactUtils"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K5 [require]
       64 GETTABLEKS                       R9 R0 K8 ["Contexts"]
       66 GETTABLEKS                       R9 R9 K19 ["SelectedGraphContext"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K11 ["Util"]
       73 GETTABLEKS                       R10 R10 K15 ["Signals"]
       75 GETTABLEKS                       R10 R10 K20 ["Experimental"]
       77 GETTABLEKS                       R10 R10 K21 ["SignalExperimentalUtils"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K5 [require]
       82 GETTABLEKS                       R11 R0 K6 ["Parent"]
       84 GETTABLEKS                       R11 R11 K15 ["Signals"]
       86 CALL                             R10 1 1
       87 GETIMPORT                        R11 K5 [require]
       89 GETTABLEKS                       R12 R0 K11 ["Util"]
       91 GETTABLEKS                       R12 R12 K15 ["Signals"]
       93 GETTABLEKS                       R12 R12 K22 ["SignalsInstanceUtils"]
       95 CALL                             R11 1 1
       96 GETIMPORT                        R12 K5 [require]
       98 GETTABLEKS                       R13 R0 K23 ["Hooks"]
      100 GETTABLEKS                       R13 R13 K24 ["useSignalDispatcher"]
      102 CALL                             R12 1 1
      103 DUPTABLE                         R13 K28 [{"setDebugDataAsync", "observeDebugData", "observeActiveDebugTargetIdentifier"}]
      104 GETTABLEKS                       R14 R7 K29 ["createUnimplemented"]
      106 LOADK                            R15 K25 ["setDebugDataAsync"]
      107 CALL                             R14 1 1
      108 SETTABLEKS                       R14 R13 K25 ["setDebugDataAsync"]
      110 GETTABLEKS                       R14 R7 K29 ["createUnimplemented"]
      112 LOADK                            R15 K26 ["observeDebugData"]
      113 CALL                             R14 1 1
      114 SETTABLEKS                       R14 R13 K26 ["observeDebugData"]
      116 GETTABLEKS                       R14 R11 K30 ["of"]
      118 LOADNIL                          R15
      119 CALL                             R14 1 1
      120 SETTABLEKS                       R14 R13 K27 ["observeActiveDebugTargetIdentifier"]
      122 GETTABLEKS                       R14 R6 K31 ["createContext"]
      124 MOVE                             R15 R13
      125 CALL                             R14 1 1
      126 GETTABLEKS                       R15 R3 K32 ["createBoundAction"]
      128 LOADK                            R16 K33 ["GraphDebugData_SetRuntimeDebugData"]
      129 DUPTABLE                         R17 K36 [{["sendToAll"] = True}]
      130 CALL                             R15 2 1
      131 GETTABLEKS                       R16 R3 K37 ["createReplicatedState"]
      133 LOADK                            R17 K38 ["GraphDebugData_DebugDataState"]
      134 CALL                             R16 1 1
      135 GETTABLEKS                       R17 R3 K37 ["createReplicatedState"]
      137 LOADK                            R18 K39 ["GraphDebugData_ActiveDebugTargetsState"]
      138 CALL                             R17 1 1
      139 DUPCLOSURE                       R18 K40 [PROTO_3]
      140 CAPTURE                          VAL R1
      141 CAPTURE                          VAL R6
      142 CAPTURE                          VAL R5
      143 CAPTURE                          VAL R11
      144 CAPTURE                          VAL R9
      145 DUPCLOSURE                       R19 K41 [PROTO_5]
      146 CAPTURE                          VAL R6
      147 CAPTURE                          VAL R2
      148 DUPCLOSURE                       R20 K42 [PROTO_13]
      149 CAPTURE                          VAL R12
      150 CAPTURE                          VAL R18
      151 CAPTURE                          VAL R6
      152 CAPTURE                          VAL R2
      153 CAPTURE                          VAL R15
      154 CAPTURE                          VAL R16
      155 CAPTURE                          VAL R17
      156 CAPTURE                          VAL R10
      157 CAPTURE                          VAL R14
      158 DUPCLOSURE                       R21 K43 [PROTO_20]
      159 CAPTURE                          VAL R12
      160 CAPTURE                          VAL R6
      161 CAPTURE                          VAL R8
      162 CAPTURE                          VAL R18
      163 CAPTURE                          VAL R2
      164 CAPTURE                          VAL R10
      165 CAPTURE                          VAL R15
      166 CAPTURE                          VAL R17
      167 CAPTURE                          VAL R16
      168 CAPTURE                          VAL R14
      169 DUPCLOSURE                       R22 K44 [PROTO_21]
      170 CAPTURE                          VAL R6
      171 CAPTURE                          VAL R20
      172 DUPTABLE                         R23 K49 [{"Context", "UIDataModelProvider", "EditableDataModelProvider", "PreviewDataModelProvider"}]
      173 SETTABLEKS                       R14 R23 K45 ["Context"]
      175 SETTABLEKS                       R21 R23 K46 ["UIDataModelProvider"]
      177 SETTABLEKS                       R20 R23 K47 ["EditableDataModelProvider"]
      179 SETTABLEKS                       R22 R23 K48 ["PreviewDataModelProvider"]
      181 RETURN                           R23 1
