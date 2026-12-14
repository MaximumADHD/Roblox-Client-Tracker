PROTO_0:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+4]
        3 GETTABLEKS                       R3 R1 K0 ["Min"]
        5 SUB                              R2 R0 R3
        6 JUMP                             ; [+1]
        7 MOVE                             R2 R0
        8 GETTABLEKS                       R4 R1 K0 ["Min"]
       10 GETTABLEKS                       R7 R1 K1 ["Max"]
       12 GETTABLEKS                       R8 R1 K0 ["Min"]
       14 SUB                              R6 R7 R8
       15 MOD                              R5 R2 R6
       16 ADD                              R3 R4 R5
       17 RETURN                           R3 1

PROTO_1:
        0 JUMPIF                           R1 ; [+3]
        1 GETTABLEKS                       R3 R0 K0 ["startPosition"]
        3 RETURN                           R3 1
        4 GETUPVAL                         R3 0
        5 CALL                             R3 0 1
        6 JUMPIFNOT                        R3 ; [+17]
        7 JUMPIFNOTEQKB                    R2 FALSE ; [+16]
        9 GETTABLEKS                       R4 R0 K0 ["startPosition"]
       11 GETTABLEKS                       R5 R0 K1 ["timeRange"]
       13 GETTABLEKS                       R5 R5 K2 ["Min"]
       15 GETTABLEKS                       R6 R0 K1 ["timeRange"]
       17 GETTABLEKS                       R6 R6 K3 ["Max"]
       19 FASTCALL                         MATH_CLAMP ; [+2]
       20 GETIMPORT                        R3 K6 [math.clamp]
       22 CALL                             R3 3 1
       23 RETURN                           R3 1
       24 GETTABLEKS                       R4 R0 K0 ["startPosition"]
       26 GETTABLEKS                       R5 R0 K1 ["timeRange"]
       28 GETUPVAL                         R7 0
       29 CALL                             R7 0 1
       30 JUMPIFNOT                        R7 ; [+4]
       31 GETTABLEKS                       R7 R5 K2 ["Min"]
       33 SUB                              R6 R4 R7
       34 JUMP                             ; [+1]
       35 MOVE                             R6 R4
       36 GETTABLEKS                       R7 R5 K2 ["Min"]
       38 GETTABLEKS                       R10 R5 K3 ["Max"]
       40 GETTABLEKS                       R11 R5 K2 ["Min"]
       42 SUB                              R9 R10 R11
       43 MOD                              R8 R6 R9
       44 ADD                              R3 R7 R8
       45 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+29]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["defaultTime"]
        6 JUMPIFEQKNIL                     R0 ; [+25]
        8 GETUPVAL                         R1 2
        9 JUMPIFNOT                        R1 ; [+18]
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K0 ["defaultTime"]
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K1 ["timeRange"]
       16 GETTABLEKS                       R2 R2 K2 ["Min"]
       18 GETUPVAL                         R3 1
       19 GETTABLEKS                       R3 R3 K1 ["timeRange"]
       21 GETTABLEKS                       R3 R3 K3 ["Max"]
       23 FASTCALL                         MATH_CLAMP ; [+2]
       24 GETIMPORT                        R0 K6 [math.clamp]
       26 CALL                             R0 3 1
       27 RETURN                           R0 1
       28 GETUPVAL                         R0 1
       29 GETTABLEKS                       R0 R0 K0 ["defaultTime"]
       31 RETURN                           R0 1
       32 GETUPVAL                         R0 1
       33 GETTABLEKS                       R0 R0 K1 ["timeRange"]
       35 GETTABLEKS                       R0 R0 K2 ["Min"]
       37 RETURN                           R0 1

PROTO_3:
        0 DUPTABLE                         R0 K5 [{"startPosition", "startTime", "isPlaying", "playbackSpeed", "timeRange"}]
        1 GETUPVAL                         R1 0
        2 CALL                             R1 0 1
        3 SETTABLEKS                       R1 R0 K0 ["startPosition"]
        5 GETIMPORT                        R1 K8 [os.clock]
        7 CALL                             R1 0 1
        8 SETTABLEKS                       R1 R0 K1 ["startTime"]
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K9 ["isAutomaticallyPlayingRef"]
       13 GETTABLEKS                       R1 R1 K10 ["current"]
       15 SETTABLEKS                       R1 R0 K2 ["isPlaying"]
       17 GETUPVAL                         R1 2
       18 GETTABLEKS                       R1 R1 K10 ["current"]
       20 SETTABLEKS                       R1 R0 K3 ["playbackSpeed"]
       22 GETUPVAL                         R1 3
       23 GETTABLEKS                       R1 R1 K10 ["current"]
       25 SETTABLEKS                       R1 R0 K4 ["timeRange"]
       27 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 CALL                             R1 0 1
        5 JUMPIFNOT                        R1 ; [+55]
        6 GETTABLEKS                       R1 R0 K0 ["isPlaying"]
        8 JUMPIF                           R1 ; [+52]
        9 GETUPVAL                         R1 2
       10 GETUPVAL                         R3 3
       11 GETUPVAL                         R4 4
       12 GETTABLEKS                       R4 R4 K1 ["wrapPausedTime"]
       14 JUMPIF                           R3 ; [+3]
       15 GETTABLEKS                       R2 R0 K2 ["startPosition"]
       17 JUMP                             ; [+42]
       18 GETUPVAL                         R5 1
       19 CALL                             R5 0 1
       20 JUMPIFNOT                        R5 ; [+18]
       21 JUMPIFNOTEQKB                    R4 FALSE ; [+17]
       23 GETTABLEKS                       R6 R0 K2 ["startPosition"]
       25 GETTABLEKS                       R7 R0 K3 ["timeRange"]
       27 GETTABLEKS                       R7 R7 K4 ["Min"]
       29 GETTABLEKS                       R8 R0 K3 ["timeRange"]
       31 GETTABLEKS                       R8 R8 K5 ["Max"]
       33 FASTCALL                         MATH_CLAMP ; [+2]
       34 GETIMPORT                        R5 K8 [math.clamp]
       36 CALL                             R5 3 1
       37 MOVE                             R2 R5
       38 JUMP                             ; [+21]
       39 GETTABLEKS                       R5 R0 K2 ["startPosition"]
       41 GETTABLEKS                       R6 R0 K3 ["timeRange"]
       43 GETUPVAL                         R8 1
       44 CALL                             R8 0 1
       45 JUMPIFNOT                        R8 ; [+4]
       46 GETTABLEKS                       R8 R6 K4 ["Min"]
       48 SUB                              R7 R5 R8
       49 JUMP                             ; [+1]
       50 MOVE                             R7 R5
       51 GETTABLEKS                       R8 R6 K4 ["Min"]
       53 GETTABLEKS                       R11 R6 K5 ["Max"]
       55 GETTABLEKS                       R12 R6 K4 ["Min"]
       57 SUB                              R10 R11 R12
       58 MOD                              R9 R7 R10
       59 ADD                              R2 R8 R9
       60 CALL                             R1 1 0
       61 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R1 K5 [{"startPosition", "startTime", "isPlaying", "playbackSpeed", "timeRange"}]
        1 GETUPVAL                         R3 0
        2 JUMPIFNOT                        R3 ; [+17]
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K6 ["current"]
        6 GETTABLEKS                       R4 R4 K7 ["Min"]
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K6 ["current"]
       11 GETTABLEKS                       R5 R5 K8 ["Max"]
       13 FASTCALL3                        MATH_CLAMP R0 R4 R5
       15 MOVE                             R3 R0
       16 GETIMPORT                        R2 K11 [math.clamp]
       18 CALL                             R2 3 1
       19 JUMP                             ; [+1]
       20 MOVE                             R2 R0
       21 SETTABLEKS                       R2 R1 K0 ["startPosition"]
       23 GETIMPORT                        R2 K14 [os.clock]
       25 CALL                             R2 0 1
       26 SETTABLEKS                       R2 R1 K1 ["startTime"]
       28 GETUPVAL                         R2 2
       29 GETTABLEKS                       R2 R2 K15 ["isAutomaticallyPlayingRef"]
       31 GETTABLEKS                       R2 R2 K6 ["current"]
       33 SETTABLEKS                       R2 R1 K2 ["isPlaying"]
       35 GETUPVAL                         R2 3
       36 GETTABLEKS                       R2 R2 K6 ["current"]
       38 SETTABLEKS                       R2 R1 K3 ["playbackSpeed"]
       40 GETUPVAL                         R2 1
       41 GETTABLEKS                       R2 R2 K6 ["current"]
       43 SETTABLEKS                       R2 R1 K4 ["timeRange"]
       45 GETUPVAL                         R2 4
       46 MOVE                             R3 R1
       47 CALL                             R2 1 0
       48 RETURN                           R1 1

PROTO_6:
        0 DUPTABLE                         R1 K5 [{"startPosition", "startTime", "isPlaying", "playbackSpeed", "timeRange"}]
        1 GETTABLEKS                       R3 R0 K2 ["isPlaying"]
        3 JUMPIFNOT                        R3 ; [+2]
        4 GETUPVAL                         R2 0
        5 JUMP                             ; [+49]
        6 GETUPVAL                         R3 1
        7 JUMPIF                           R3 ; [+3]
        8 GETTABLEKS                       R2 R0 K0 ["startPosition"]
       10 JUMP                             ; [+44]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K6 ["wrapPausedTime"]
       14 JUMPIFNOTEQKB                    R3 FALSE ; [+18]
       16 GETTABLEKS                       R3 R0 K0 ["startPosition"]
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K7 ["current"]
       21 GETTABLEKS                       R4 R4 K8 ["Min"]
       23 GETUPVAL                         R5 3
       24 GETTABLEKS                       R5 R5 K7 ["current"]
       26 GETTABLEKS                       R5 R5 K9 ["Max"]
       28 FASTCALL                         MATH_CLAMP ; [+2]
       29 GETIMPORT                        R2 K12 [math.clamp]
       31 CALL                             R2 3 1
       32 JUMP                             ; [+22]
       33 GETTABLEKS                       R3 R0 K0 ["startPosition"]
       35 GETUPVAL                         R4 3
       36 GETTABLEKS                       R4 R4 K7 ["current"]
       38 GETUPVAL                         R6 4
       39 CALL                             R6 0 1
       40 JUMPIFNOT                        R6 ; [+4]
       41 GETTABLEKS                       R6 R4 K8 ["Min"]
       43 SUB                              R5 R3 R6
       44 JUMP                             ; [+1]
       45 MOVE                             R5 R3
       46 GETTABLEKS                       R6 R4 K8 ["Min"]
       48 GETTABLEKS                       R9 R4 K9 ["Max"]
       50 GETTABLEKS                       R10 R4 K8 ["Min"]
       52 SUB                              R8 R9 R10
       53 MOD                              R7 R5 R8
       54 ADD                              R2 R6 R7
       55 SETTABLEKS                       R2 R1 K0 ["startPosition"]
       57 GETIMPORT                        R2 K15 [os.clock]
       59 CALL                             R2 0 1
       60 SETTABLEKS                       R2 R1 K1 ["startTime"]
       62 GETUPVAL                         R2 2
       63 GETTABLEKS                       R2 R2 K16 ["isAutomaticallyPlayingRef"]
       65 GETTABLEKS                       R2 R2 K7 ["current"]
       67 SETTABLEKS                       R2 R1 K2 ["isPlaying"]
       69 GETUPVAL                         R2 5
       70 GETTABLEKS                       R2 R2 K7 ["current"]
       72 SETTABLEKS                       R2 R1 K3 ["playbackSpeed"]
       74 GETUPVAL                         R2 3
       75 GETTABLEKS                       R2 R2 K7 ["current"]
       77 SETTABLEKS                       R2 R1 K4 ["timeRange"]
       79 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+22]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["current"]
        6 JUMPIF                           R0 ; [+5]
        7 GETUPVAL                         R0 1
        8 LOADB                            R1 1
        9 SETTABLEKS                       R1 R0 K0 ["current"]
       11 RETURN                           R0 0
       12 GETUPVAL                         R0 2
       13 GETTABLEKS                       R0 R0 K0 ["current"]
       15 GETUPVAL                         R1 3
       16 NEWCLOSURE                       R2 P0
       17 CAPTURE                          VAL R0
       18 CAPTURE                          UPVAL U4
       19 CAPTURE                          UPVAL U5
       20 CAPTURE                          UPVAL U6
       21 CAPTURE                          UPVAL U0
       22 CAPTURE                          UPVAL U7
       23 CALL                             R1 1 0
       24 RETURN                           R0 0
       25 GETUPVAL                         R0 3
       26 DUPTABLE                         R1 K6 [{"startPosition", "startTime", "isPlaying", "playbackSpeed", "timeRange"}]
       27 GETUPVAL                         R2 2
       28 GETTABLEKS                       R2 R2 K0 ["current"]
       30 SETTABLEKS                       R2 R1 K1 ["startPosition"]
       32 GETIMPORT                        R2 K9 [os.clock]
       34 CALL                             R2 0 1
       35 SETTABLEKS                       R2 R1 K2 ["startTime"]
       37 GETUPVAL                         R2 5
       38 GETTABLEKS                       R2 R2 K10 ["isAutomaticallyPlayingRef"]
       40 GETTABLEKS                       R2 R2 K0 ["current"]
       42 SETTABLEKS                       R2 R1 K3 ["isPlaying"]
       44 GETUPVAL                         R2 7
       45 GETTABLEKS                       R2 R2 K0 ["current"]
       47 SETTABLEKS                       R2 R1 K4 ["playbackSpeed"]
       49 GETUPVAL                         R2 6
       50 GETTABLEKS                       R2 R2 K0 ["current"]
       52 SETTABLEKS                       R2 R1 K5 ["timeRange"]
       54 CALL                             R0 1 0
       55 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETIMPORT                        R5 K2 [os.clock]
        3 CALL                             R5 0 1
        4 GETUPVAL                         R6 1
        5 GETTABLEKS                       R6 R6 K3 ["startTime"]
        7 SUB                              R4 R5 R6
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K4 ["playbackSpeed"]
       11 MUL                              R3 R4 R5
       12 ADD                              R1 R2 R3
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K5 ["timeRange"]
       16 GETUPVAL                         R4 2
       17 CALL                             R4 0 1
       18 JUMPIFNOT                        R4 ; [+4]
       19 GETTABLEKS                       R4 R2 K6 ["Min"]
       21 SUB                              R3 R1 R4
       22 JUMP                             ; [+1]
       23 MOVE                             R3 R1
       24 GETTABLEKS                       R4 R2 K6 ["Min"]
       26 GETTABLEKS                       R7 R2 K7 ["Max"]
       28 GETTABLEKS                       R8 R2 K6 ["Min"]
       30 SUB                              R6 R7 R8
       31 MOD                              R5 R3 R6
       32 ADD                              R0 R4 R5
       33 RETURN                           R0 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isPlaying"]
        3 JUMPIF                           R0 ; [+64]
        4 GETUPVAL                         R1 0
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["wrapPausedTime"]
        9 JUMPIF                           R2 ; [+3]
       10 GETTABLEKS                       R0 R1 K2 ["startPosition"]
       12 JUMP                             ; [+42]
       13 GETUPVAL                         R4 3
       14 CALL                             R4 0 1
       15 JUMPIFNOT                        R4 ; [+18]
       16 JUMPIFNOTEQKB                    R3 FALSE ; [+17]
       18 GETTABLEKS                       R5 R1 K2 ["startPosition"]
       20 GETTABLEKS                       R6 R1 K3 ["timeRange"]
       22 GETTABLEKS                       R6 R6 K4 ["Min"]
       24 GETTABLEKS                       R7 R1 K3 ["timeRange"]
       26 GETTABLEKS                       R7 R7 K5 ["Max"]
       28 FASTCALL                         MATH_CLAMP ; [+2]
       29 GETIMPORT                        R4 K8 [math.clamp]
       31 CALL                             R4 3 1
       32 MOVE                             R0 R4
       33 JUMP                             ; [+21]
       34 GETTABLEKS                       R4 R1 K2 ["startPosition"]
       36 GETTABLEKS                       R5 R1 K3 ["timeRange"]
       38 GETUPVAL                         R7 3
       39 CALL                             R7 0 1
       40 JUMPIFNOT                        R7 ; [+4]
       41 GETTABLEKS                       R7 R5 K4 ["Min"]
       43 SUB                              R6 R4 R7
       44 JUMP                             ; [+1]
       45 MOVE                             R6 R4
       46 GETTABLEKS                       R7 R5 K4 ["Min"]
       48 GETTABLEKS                       R10 R5 K5 ["Max"]
       50 GETTABLEKS                       R11 R5 K4 ["Min"]
       52 SUB                              R9 R10 R11
       53 MOD                              R8 R6 R9
       54 ADD                              R0 R7 R8
       55 GETUPVAL                         R1 3
       56 CALL                             R1 0 1
       57 JUMPIFNOT                        R1 ; [+5]
       58 GETUPVAL                         R1 4
       59 GETTABLEKS                       R1 R1 K9 ["current"]
       61 JUMPIFEQ                         R0 R1 ; [+4]
       63 GETUPVAL                         R1 5
       64 MOVE                             R2 R0
       65 CALL                             R1 1 0
       66 LOADNIL                          R1
       67 RETURN                           R1 1
       68 GETUPVAL                         R0 0
       69 GETTABLEKS                       R0 R0 K2 ["startPosition"]
       71 GETUPVAL                         R1 1
       72 JUMPIF                           R1 ; [+19]
       73 GETUPVAL                         R1 0
       74 GETTABLEKS                       R1 R1 K3 ["timeRange"]
       76 GETTABLEKS                       R1 R1 K4 ["Min"]
       78 JUMPIFLT                         R0 R1 ; [+8]
       80 GETUPVAL                         R1 0
       81 GETTABLEKS                       R1 R1 K3 ["timeRange"]
       83 GETTABLEKS                       R1 R1 K5 ["Max"]
       85 JUMPIFNOTLT                      R1 R0 ; [+6]
       87 GETUPVAL                         R1 0
       88 GETTABLEKS                       R1 R1 K3 ["timeRange"]
       90 GETTABLEKS                       R0 R1 K4 ["Min"]
       92 NEWCLOSURE                       R1 P0
       93 CAPTURE                          UPVAL U5
       94 CAPTURE                          REF R0
       95 CAPTURE                          UPVAL U0
       96 CAPTURE                          UPVAL U3
       97 GETUPVAL                         R2 6
       98 GETTABLEKS                       R2 R2 K10 ["RenderStepped"]
      100 MOVE                             R4 R1
      101 NAMECALL                         R2 R2 K11 ["Connect"]
      103 CALL                             R2 2 1
      104 GETUPVAL                         R3 5
      105 NEWCLOSURE                       R4 P1
      106 CAPTURE                          REF R0
      107 CAPTURE                          UPVAL U0
      108 CAPTURE                          UPVAL U3
      109 CALL                             R3 1 0
      110 NEWCLOSURE                       R3 P2
      111 CAPTURE                          VAL R2
      112 CLOSEUPVALS                      R0
      113 RETURN                           R3 1

PROTO_12:
        0 DUPTABLE                         R0 K5 [{"currentTime", "currentTimeRef", "setCurrentTime", "initialState", "setInitialState"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["currentTime"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["currentTimeRef"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["setCurrentTime"]
       10 GETUPVAL                         R1 3
       11 SETTABLEKS                       R1 R0 K3 ["initialState"]
       13 GETUPVAL                         R2 4
       14 CALL                             R2 0 1
       15 JUMPIFNOT                        R2 ; [+2]
       16 GETUPVAL                         R1 5
       17 JUMP                             ; [+1]
       18 GETUPVAL                         R1 6
       19 SETTABLEKS                       R1 R0 K4 ["setInitialState"]
       21 RETURN                           R0 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 NOT                              R1 R2
        3 JUMPIF                           R1 ; [+6]
        4 GETTABLEKS                       R2 R0 K0 ["clampTimeToRange"]
        6 JUMPIFNOTEQKB                    R2 FALSE ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K1 ["useRefToState"]
       13 GETTABLEKS                       R3 R0 K2 ["timeRange"]
       15 CALL                             R2 1 1
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K1 ["useRefToState"]
       19 GETTABLEKS                       R4 R0 K3 ["playbackSpeed"]
       21 CALL                             R3 1 1
       22 GETUPVAL                         R4 2
       23 GETTABLEKS                       R4 R4 K4 ["useCallback"]
       25 NEWCLOSURE                       R5 P0
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R0
       28 CAPTURE                          VAL R1
       29 NEWTABLE                         R6 0 3
       31 GETTABLEKS                       R7 R0 K2 ["timeRange"]
       33 GETTABLEKS                       R8 R0 K5 ["defaultTime"]
       35 MOVE                             R9 R1
       36 SETLIST                          R6 R7 3 [1]
       38 CALL                             R4 2 1
       39 GETUPVAL                         R5 2
       40 GETTABLEKS                       R5 R5 K6 ["useState"]
       42 GETUPVAL                         R6 2
       43 GETTABLEKS                       R6 R6 K4 ["useCallback"]
       45 NEWCLOSURE                       R7 P1
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R0
       48 CAPTURE                          VAL R3
       49 CAPTURE                          VAL R2
       50 NEWTABLE                         R8 0 3
       52 MOVE                             R9 R4
       53 GETTABLEKS                       R10 R0 K7 ["isAutomaticallyPlayingRef"]
       55 MOVE                             R11 R3
       56 SETLIST                          R8 R9 3 [1]
       58 CALL                             R6 2 -1
       59 CALL                             R5 -1 2
       60 GETUPVAL                         R7 2
       61 GETTABLEKS                       R7 R7 K6 ["useState"]
       63 MOVE                             R8 R4
       64 CALL                             R7 1 2
       65 GETUPVAL                         R9 1
       66 GETTABLEKS                       R9 R9 K1 ["useRefToState"]
       68 MOVE                             R10 R7
       69 CALL                             R9 1 1
       70 GETUPVAL                         R10 2
       71 GETTABLEKS                       R10 R10 K4 ["useCallback"]
       73 NEWCLOSURE                       R11 P2
       74 CAPTURE                          VAL R6
       75 CAPTURE                          UPVAL U0
       76 CAPTURE                          VAL R8
       77 CAPTURE                          VAL R1
       78 CAPTURE                          VAL R0
       79 NEWTABLE                         R12 0 3
       81 MOVE                             R13 R6
       82 MOVE                             R14 R1
       83 GETTABLEKS                       R15 R0 K8 ["wrapPausedTime"]
       85 SETLIST                          R12 R13 3 [1]
       87 CALL                             R10 2 1
       88 GETUPVAL                         R11 2
       89 GETTABLEKS                       R11 R11 K4 ["useCallback"]
       91 NEWCLOSURE                       R12 P3
       92 CAPTURE                          VAL R1
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R0
       95 CAPTURE                          VAL R3
       96 CAPTURE                          VAL R10
       97 NEWTABLE                         R13 0 4
       99 MOVE                             R14 R10
      100 MOVE                             R15 R2
      101 MOVE                             R16 R3
      102 MOVE                             R17 R1
      103 SETLIST                          R13 R14 4 [1]
      105 CALL                             R11 2 1
      106 GETUPVAL                         R12 2
      107 GETTABLEKS                       R12 R12 K9 ["useRef"]
      109 LOADB                            R13 0
      110 CALL                             R12 1 1
      111 GETUPVAL                         R13 2
      112 GETTABLEKS                       R13 R13 K10 ["useEffect"]
      114 NEWCLOSURE                       R14 P4
      115 CAPTURE                          UPVAL U0
      116 CAPTURE                          VAL R12
      117 CAPTURE                          VAL R9
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R1
      120 CAPTURE                          VAL R0
      121 CAPTURE                          VAL R2
      122 CAPTURE                          VAL R3
      123 NEWTABLE                         R15 0 4
      125 GETTABLEKS                       R16 R0 K7 ["isAutomaticallyPlayingRef"]
      127 GETTABLEKS                       R16 R16 K11 ["current"]
      129 GETTABLEKS                       R17 R3 K11 ["current"]
      131 GETTABLEKS                       R18 R2 K11 ["current"]
      133 MOVE                             R19 R9
      134 SETLIST                          R15 R16 4 [1]
      136 CALL                             R13 2 0
      137 GETUPVAL                         R13 2
      138 GETTABLEKS                       R13 R13 K10 ["useEffect"]
      140 NEWCLOSURE                       R14 P5
      141 CAPTURE                          VAL R5
      142 CAPTURE                          VAL R1
      143 CAPTURE                          VAL R0
      144 CAPTURE                          UPVAL U0
      145 CAPTURE                          VAL R9
      146 CAPTURE                          VAL R8
      147 CAPTURE                          UPVAL U3
      148 NEWTABLE                         R15 0 3
      150 MOVE                             R16 R5
      151 GETTABLEKS                       R17 R0 K8 ["wrapPausedTime"]
      153 MOVE                             R18 R1
      154 SETLIST                          R15 R16 3 [1]
      156 CALL                             R13 2 0
      157 GETUPVAL                         R13 2
      158 GETTABLEKS                       R13 R13 K12 ["useMemo"]
      160 NEWCLOSURE                       R14 P6
      161 CAPTURE                          VAL R7
      162 CAPTURE                          VAL R9
      163 CAPTURE                          VAL R11
      164 CAPTURE                          VAL R5
      165 CAPTURE                          UPVAL U0
      166 CAPTURE                          VAL R10
      167 CAPTURE                          VAL R6
      168 NEWTABLE                         R15 0 6
      170 MOVE                             R16 R7
      171 MOVE                             R17 R9
      172 MOVE                             R18 R11
      173 MOVE                             R19 R5
      174 MOVE                             R20 R6
      175 MOVE                             R21 R10
      176 SETLIST                          R15 R16 6 [1]
      178 CALL                             R13 2 -1
      179 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["RunService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Parent"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K10 ["Parent"]
       24 GETTABLEKS                       R4 R4 K12 ["ReactUtils"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K13 ["Flags"]
       31 GETTABLEKS                       R5 R5 K14 ["getFFlagAnimationEditorPluginUI"]
       33 CALL                             R4 1 1
       34 DUPCLOSURE                       R5 K15 [PROTO_0]
       35 CAPTURE                          VAL R4
       36 DUPCLOSURE                       R6 K16 [PROTO_1]
       37 CAPTURE                          VAL R4
       38 DUPCLOSURE                       R7 K17 [PROTO_13]
       39 CAPTURE                          VAL R4
       40 CAPTURE                          VAL R3
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R1
       43 RETURN                           R7 1
