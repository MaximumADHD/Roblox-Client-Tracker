PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 1
        3 JUMPIFNOT                        R1 ; [+24]
        4 GETUPVAL                         R1 2
        5 GETTABLEKS                       R1 R1 K0 ["Size"]
        7 JUMPIFNOT                        R1 ; [+20]
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K0 ["Size"]
       11 GETTABLEKS                       R1 R1 K1 ["X"]
       13 LOADN                            R2 0
       14 JUMPIFNOTLT                      R2 R1 ; [+13]
       16 GETUPVAL                         R2 0
       17 GETUPVAL                         R3 2
       18 GETTABLEKS                       R3 R3 K0 ["Size"]
       20 GETTABLEKS                       R3 R3 K1 ["X"]
       22 FASTCALL2                        MATH_MAX R2 R3 ; [+3]
       24 GETIMPORT                        R1 K4 [math.max]
       26 CALL                             R1 2 1
       27 MOVE                             R0 R1
       28 GETUPVAL                         R1 3
       29 GETTABLEKS                       R1 R1 K5 ["createSignal"]
       31 MOVE                             R2 R0
       32 CALL                             R1 1 -1
       33 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["NODE_VIEW_CHILD_HEIGHT"]
        3 GETUPVAL                         R1 1
        4 CALL                             R1 0 1
        5 JUMPIFNOT                        R1 ; [+26]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["Size"]
        9 JUMPIFNOT                        R1 ; [+22]
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K1 ["Size"]
       13 GETTABLEKS                       R1 R1 K2 ["Y"]
       15 LOADN                            R2 0
       16 JUMPIFNOTLT                      R2 R1 ; [+15]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K0 ["NODE_VIEW_CHILD_HEIGHT"]
       21 GETUPVAL                         R3 2
       22 GETTABLEKS                       R3 R3 K1 ["Size"]
       24 GETTABLEKS                       R3 R3 K2 ["Y"]
       26 FASTCALL2                        MATH_MAX R2 R3 ; [+3]
       28 GETIMPORT                        R1 K5 [math.max]
       30 CALL                             R1 2 1
       31 MOVE                             R0 R1
       32 GETUPVAL                         R1 3
       33 GETTABLEKS                       R1 R1 K6 ["createSignal"]
       35 MOVE                             R2 R0
       36 CALL                             R1 1 -1
       37 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+4]
        2 GETUPVAL                         R1 1
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 RETURN                           R1 1
        6 LOADNIL                          R1
        7 RETURN                           R1 1

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["Size"]
        7 JUMPIFNOT                        R0 ; [+10]
        8 GETTABLEKS                       R1 R0 K1 ["X"]
       10 LOADN                            R2 0
       11 JUMPIFLT                         R2 R1 ; [+7]
       13 GETTABLEKS                       R1 R0 K2 ["Y"]
       15 LOADN                            R2 0
       16 JUMPIFLT                         R2 R1 ; [+2]
       18 RETURN                           R0 0
       19 GETUPVAL                         R1 2
       20 GETTABLEKS                       R1 R1 K3 ["current"]
       22 JUMPIFNOT                        R1 ; [+1]
       23 RETURN                           R0 0
       24 GETTABLEKS                       R1 R0 K1 ["X"]
       26 LOADN                            R2 0
       27 JUMPIFNOTLT                      R2 R1 ; [+23]
       29 GETUPVAL                         R2 3
       30 GETTABLEKS                       R3 R0 K1 ["X"]
       32 FASTCALL2                        MATH_MAX R2 R3 ; [+3]
       34 GETIMPORT                        R1 K6 [math.max]
       36 CALL                             R1 2 1
       37 GETUPVAL                         R2 4
       38 LOADB                            R3 0
       39 CALL                             R2 1 1
       40 SUB                              R4 R1 R2
       41 FASTCALL1                        MATH_ABS R4 ; [+2]
       42 GETIMPORT                        R3 K8 [math.abs]
       44 CALL                             R3 1 1
       45 LOADK                            R4 K9 [0.5]
       46 JUMPIFNOTLT                      R4 R3 ; [+4]
       48 GETUPVAL                         R3 5
       49 MOVE                             R4 R1
       50 CALL                             R3 1 0
       51 GETTABLEKS                       R1 R0 K2 ["Y"]
       53 LOADN                            R2 0
       54 JUMPIFNOTLT                      R2 R1 ; [+25]
       56 GETUPVAL                         R2 6
       57 GETTABLEKS                       R2 R2 K10 ["NODE_VIEW_CHILD_HEIGHT"]
       59 GETTABLEKS                       R3 R0 K2 ["Y"]
       61 FASTCALL2                        MATH_MAX R2 R3 ; [+3]
       63 GETIMPORT                        R1 K6 [math.max]
       65 CALL                             R1 2 1
       66 GETUPVAL                         R4 7
       67 LOADB                            R5 0
       68 CALL                             R4 1 1
       69 SUB                              R3 R1 R4
       70 FASTCALL1                        MATH_ABS R3 ; [+2]
       71 GETIMPORT                        R2 K8 [math.abs]
       73 CALL                             R2 1 1
       74 LOADK                            R3 K9 [0.5]
       75 JUMPIFNOTLT                      R3 R2 ; [+4]
       77 GETUPVAL                         R2 8
       78 MOVE                             R3 R1
       79 CALL                             R2 1 0
       80 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["ObservePosition"]
        5 JUMPIF                           R2 ; [+7]
        6 GETUPVAL                         R2 3
        7 GETTABLEKS                       R2 R2 K1 ["of"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K2 ["Position"]
       12 CALL                             R2 1 1
       13 CALL                             R0 2 -1
       14 RETURN                           R0 -1

PROTO_7:
        0 GETIMPORT                        R1 K2 [UDim2.fromScale]
        2 GETTABLEKS                       R2 R0 K3 ["X"]
        4 GETTABLEKS                       R3 R0 K4 ["Y"]
        6 CALL                             R1 2 -1
        7 RETURN                           R1 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_7]
        2 NAMECALL                         R0 R0 K1 ["map"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["plotToView"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["Position"]
        5 CALL                             R1 1 1
        6 GETIMPORT                        R2 K4 [UDim2.fromScale]
        8 GETTABLEKS                       R3 R1 K5 ["X"]
       10 GETTABLEKS                       R4 R1 K6 ["Y"]
       12 CALL                             R2 2 -1
       13 RETURN                           R2 -1

PROTO_10:
        0 DIVRK                            R1 K0 [1] R0
        1 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_10]
        2 NAMECALL                         R0 R0 K1 ["map"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_12:
        0 GETTABLEN                        R2 R0 1
        1 GETTABLEN                        R3 R0 2
        2 MUL                              R1 R2 R3
        3 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["editName"]
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K1 ["enable"]
        8 CALL                             R0 0 0
        9 GETUPVAL                         R0 3
       10 GETTABLEKS                       R0 R0 K2 ["current"]
       12 JUMPIFNOT                        R0 ; [+6]
       13 GETUPVAL                         R0 3
       14 GETTABLEKS                       R0 R0 K2 ["current"]
       16 GETTABLEKS                       R0 R0 K3 ["focus"]
       18 CALL                             R0 0 0
       19 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 JUMPIF                           R2 ; [+4]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["enabled"]
        7 JUMPIFNOT                        R2 ; [+1]
        8 RETURN                           R0 0
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K0 ["current"]
       12 JUMPIFEQKNIL                     R2 ; [+84]
       14 GETTABLEKS                       R2 R1 K2 ["X"]
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K0 ["current"]
       19 GETTABLEKS                       R3 R3 K3 ["AbsolutePosition"]
       21 GETTABLEKS                       R3 R3 K2 ["X"]
       23 JUMPIFNOTLE                      R3 R2 ; [+73]
       25 GETTABLEKS                       R2 R1 K2 ["X"]
       27 GETUPVAL                         R4 2
       28 GETTABLEKS                       R4 R4 K0 ["current"]
       30 GETTABLEKS                       R4 R4 K3 ["AbsolutePosition"]
       32 GETTABLEKS                       R4 R4 K2 ["X"]
       34 GETUPVAL                         R5 2
       35 GETTABLEKS                       R5 R5 K0 ["current"]
       37 GETTABLEKS                       R5 R5 K4 ["AbsoluteSize"]
       39 GETTABLEKS                       R5 R5 K2 ["X"]
       41 ADD                              R3 R4 R5
       42 JUMPIFNOTLE                      R2 R3 ; [+54]
       44 GETTABLEKS                       R2 R1 K5 ["Y"]
       46 GETUPVAL                         R3 2
       47 GETTABLEKS                       R3 R3 K0 ["current"]
       49 GETTABLEKS                       R3 R3 K3 ["AbsolutePosition"]
       51 GETTABLEKS                       R3 R3 K5 ["Y"]
       53 JUMPIFNOTLE                      R3 R2 ; [+43]
       55 GETTABLEKS                       R2 R1 K5 ["Y"]
       57 GETUPVAL                         R4 2
       58 GETTABLEKS                       R4 R4 K0 ["current"]
       60 GETTABLEKS                       R4 R4 K3 ["AbsolutePosition"]
       62 GETTABLEKS                       R4 R4 K5 ["Y"]
       64 GETUPVAL                         R5 2
       65 GETTABLEKS                       R5 R5 K0 ["current"]
       67 GETTABLEKS                       R5 R5 K4 ["AbsoluteSize"]
       69 GETTABLEKS                       R5 R5 K5 ["Y"]
       71 ADD                              R3 R4 R5
       72 JUMPIFNOTLE                      R2 R3 ; [+24]
       74 GETUPVAL                         R2 3
       75 GETTABLEKS                       R2 R2 K0 ["current"]
       77 GETUPVAL                         R3 3
       78 GETIMPORT                        R4 K8 [os.clock]
       80 CALL                             R4 0 1
       81 SETTABLEKS                       R4 R3 K0 ["current"]
       83 GETIMPORT                        R4 K8 [os.clock]
       85 CALL                             R4 0 1
       86 SUB                              R3 R4 R2
       87 LOADK                            R4 K9 [0.5]
       88 JUMPIFNOTLE                      R3 R4 ; [+8]
       90 GETUPVAL                         R3 0
       91 LOADNIL                          R4
       92 SETTABLEKS                       R4 R3 K0 ["current"]
       94 GETUPVAL                         R3 4
       95 CALL                             R3 0 0
       96 RETURN                           R0 0
       97 GETUPVAL                         R2 0
       98 DUPTABLE                         R3 K13 [{"startTime", "dragOffset", "initialPosition"}]
       99 GETIMPORT                        R4 K8 [os.clock]
      101 CALL                             R4 0 1
      102 SETTABLEKS                       R4 R3 K10 ["startTime"]
      104 GETIMPORT                        R4 K16 [Vector2.zero]
      106 SETTABLEKS                       R4 R3 K11 ["dragOffset"]
      108 SETTABLEKS                       R1 R3 K12 ["initialPosition"]
      110 SETTABLEKS                       R3 R2 K0 ["current"]
      112 GETUPVAL                         R2 5
      113 GETTABLEKS                       R2 R2 K17 ["OnDragStart"]
      115 JUMPIFNOT                        R2 ; [+13]
      116 GETUPVAL                         R2 5
      117 GETTABLEKS                       R2 R2 K17 ["OnDragStart"]
      119 GETUPVAL                         R3 6
      120 GETTABLEKS                       R3 R3 K18 ["viewToPlot"]
      122 GETUPVAL                         R4 6
      123 GETTABLEKS                       R4 R4 K19 ["absToView"]
      125 MOVE                             R5 R1
      126 CALL                             R4 1 -1
      127 CALL                             R3 -1 -1
      128 CALL                             R2 -1 0
      129 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 JUMPIFNOT                        R2 ; [+21]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["OnDragMoved"]
        7 JUMPIFNOT                        R3 ; [+13]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K1 ["OnDragMoved"]
       11 GETUPVAL                         R4 2
       12 GETTABLEKS                       R4 R4 K2 ["viewToPlot"]
       14 GETUPVAL                         R5 2
       15 GETTABLEKS                       R5 R5 K3 ["absToView"]
       17 MOVE                             R6 R1
       18 CALL                             R5 1 -1
       19 CALL                             R4 -1 -1
       20 CALL                             R3 -1 0
       21 GETUPVAL                         R3 3
       22 GETTABLEKS                       R3 R3 K4 ["disable"]
       24 CALL                             R3 0 0
       25 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 JUMPIFNOT                        R2 ; [+33]
        4 GETTABLEKS                       R4 R2 K1 ["initialPosition"]
        6 SUB                              R3 R4 R1
        7 GETTABLEKS                       R3 R3 K2 ["Magnitude"]
        9 GETUPVAL                         R4 0
       10 LOADNIL                          R5
       11 SETTABLEKS                       R5 R4 K0 ["current"]
       13 LOADN                            R4 5
       14 JUMPIFNOTLT                      R4 R3 ; [+5]
       16 GETUPVAL                         R4 1
       17 LOADN                            R5 0
       18 SETTABLEKS                       R5 R4 K0 ["current"]
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K3 ["OnDragEnded"]
       23 JUMPIFNOT                        R4 ; [+13]
       24 GETUPVAL                         R4 2
       25 GETTABLEKS                       R4 R4 K3 ["OnDragEnded"]
       27 GETUPVAL                         R5 3
       28 GETTABLEKS                       R5 R5 K4 ["viewToPlot"]
       30 GETUPVAL                         R6 3
       31 GETTABLEKS                       R6 R6 K5 ["absToView"]
       33 MOVE                             R7 R1
       34 CALL                             R6 1 -1
       35 CALL                             R5 -1 -1
       36 CALL                             R4 -1 0
       37 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeAbsoluteSize"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+10]
        6 GETTABLEKS                       R2 R1 K1 ["X"]
        8 LOADN                            R3 0
        9 JUMPIFNOTLT                      R3 R2 ; [+6]
       11 GETTABLEKS                       R2 R1 K2 ["Y"]
       13 LOADN                            R3 0
       14 JUMPIFLT                         R3 R2 ; [+2]
       16 RETURN                           R0 0
       17 GETTABLEKS                       R3 R1 K1 ["X"]
       19 GETTABLEKS                       R4 R1 K2 ["Y"]
       21 DIV                              R2 R3 R4
       22 JUMPIFNOTEQ                      R2 R2 ; [+3]
       24 JUMPIFNOTEQKN                    R2 K3 [0] ; [+2]
       26 RETURN                           R0 0
       27 GETUPVAL                         R3 1
       28 CALL                             R3 0 1
       29 JUMPIFNOT                        R3 ; [+14]
       30 GETUPVAL                         R3 2
       31 GETTABLEKS                       R3 R3 K4 ["current"]
       33 JUMPIFNOT                        R3 ; [+10]
       34 GETUPVAL                         R4 3
       35 GETTABLEKS                       R4 R4 K4 ["current"]
       37 GETTABLEKS                       R4 R4 K2 ["Y"]
       39 LOADN                            R5 0
       40 JUMPIFLT                         R5 R4 ; [+2]
       42 LOADB                            R3 0 +1
       43 LOADB                            R3 1
       44 GETUPVAL                         R4 4
       45 MOVE                             R5 R0
       46 CALL                             R4 1 1
       47 JUMPIFNOT                        R3 ; [+6]
       48 GETUPVAL                         R5 3
       49 GETTABLEKS                       R5 R5 K4 ["current"]
       51 GETTABLEKS                       R5 R5 K2 ["Y"]
       53 JUMP                             ; [+5]
       54 DIV                              R6 R4 R2
       55 FASTCALL1                        MATH_ROUND R6 ; [+2]
       56 GETIMPORT                        R5 K7 [math.round]
       58 CALL                             R5 1 1
       59 GETIMPORT                        R6 K10 [Vector2.new]
       61 MOVE                             R7 R4
       62 MOVE                             R8 R5
       63 CALL                             R6 2 1
       64 GETUPVAL                         R7 5
       65 JUMPIFEQKNIL                     R7 ; [+8]
       67 GETUPVAL                         R8 5
       68 SUB                              R7 R8 R6
       69 GETTABLEKS                       R7 R7 K11 ["Magnitude"]
       71 LOADN                            R8 2
       72 JUMPIFNOTLT                      R8 R7 ; [+8]
       74 GETUPVAL                         R7 6
       75 GETTABLEKS                       R7 R7 K12 ["setNodeSize"]
       77 GETUPVAL                         R8 7
       78 MOVE                             R9 R6
       79 CALL                             R7 2 0
       80 SETUPVAL                         R6 5
       81 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 LOADNIL                          R0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K0 ["createEffect"]
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U5
       14 CAPTURE                          UPVAL U6
       15 CAPTURE                          REF R0
       16 CAPTURE                          UPVAL U7
       17 CAPTURE                          UPVAL U0
       18 CALL                             R1 1 -1
       19 CLOSEUPVALS                      R0
       20 RETURN                           R1 -1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQKNIL                     R1 ; [+19]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 1
        6 JUMPIFEQKNIL                     R1 ; [+14]
        8 GETUPVAL                         R3 0
        9 GETTABLE                         R2 R1 R3
       10 JUMPIFNOTEQKNIL                  R2 ; [+10]
       12 GETIMPORT                        R2 K2 [math.map]
       14 LOADK                            R3 K3 [0.5]
       15 LOADN                            R4 0
       16 LOADN                            R5 1
       17 LOADK                            R6 K3 [0.5]
       18 LOADN                            R7 1
       19 CALL                             R2 5 -1
       20 RETURN                           R2 -1
       21 GETUPVAL                         R1 2
       22 JUMPIFEQKNIL                     R1 ; [+12]
       24 GETIMPORT                        R1 K2 [math.map]
       26 GETUPVAL                         R2 2
       27 MOVE                             R3 R0
       28 CALL                             R2 1 1
       29 LOADN                            R3 0
       30 LOADN                            R4 1
       31 LOADK                            R5 K3 [0.5]
       32 LOADN                            R6 1
       33 CALL                             R1 5 -1
       34 RETURN                           R1 -1
       35 LOADN                            R1 1
       36 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeSpotlightedSubtree"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["observeFadeByNodeId"]
        6 JUMPIFNOT                        R2 ; [+8]
        7 GETUPVAL                         R2 2
        8 JUMPIFNOT                        R2 ; [+6]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K1 ["observeFadeByNodeId"]
       12 GETUPVAL                         R2 2
       13 CALL                             R1 1 1
       14 JUMP                             ; [+1]
       15 LOADNIL                          R1
       16 GETUPVAL                         R2 3
       17 GETTABLEKS                       R2 R2 K2 ["createComputed"]
       19 NEWCLOSURE                       R3 P0
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          VAL R0
       22 CAPTURE                          VAL R1
       23 CALL                             R2 1 -1
       24 RETURN                           R2 -1

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Collapsed"]
        3 JUMPIFNOT                        R0 ; [+2]
        4 LOADK                            R0 K1 ["chevron-large-right"]
        5 RETURN                           R0 1
        6 LOADK                            R0 K2 ["chevron-large-down"]
        7 RETURN                           R0 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["setCollapsed"]
        7 GETUPVAL                         R1 0
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K1 ["Collapsed"]
       11 NOT                              R2 R3
       12 CALL                             R0 2 0
       13 GETUPVAL                         R0 2
       14 GETTABLEKS                       R0 R0 K1 ["Collapsed"]
       16 JUMPIFNOT                        R0 ; [+4]
       17 GETUPVAL                         R0 3
       18 GETUPVAL                         R1 1
       19 GETUPVAL                         R2 0
       20 CALL                             R0 2 0
       21 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["getValue"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["disable"]
        7 CALL                             R1 0 0
        8 GETUPVAL                         R1 2
        9 JUMPIFNOT                        R1 ; [+2]
       10 JUMPIFNOTEQKNIL                  R0 ; [+2]
       12 RETURN                           R0 0
       13 GETUPVAL                         R1 3
       14 GETTABLEKS                       R1 R1 K2 ["onRename"]
       16 JUMPIFNOT                        R1 ; [+6]
       17 GETUPVAL                         R1 3
       18 GETTABLEKS                       R1 R1 K2 ["onRename"]
       20 MOVE                             R2 R0
       21 CALL                             R1 1 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R1 3
       24 GETTABLEKS                       R1 R1 K3 ["NodeType"]
       26 GETUPVAL                         R2 4
       27 GETTABLEKS                       R2 R2 K3 ["NodeType"]
       29 GETTABLEKS                       R2 R2 K4 ["Parameter"]
       31 JUMPIFNOTEQ                      R1 R2 ; [+19]
       33 GETUPVAL                         R1 3
       34 GETTABLEKS                       R1 R1 K5 ["GraphPayload"]
       36 GETTABLEKS                       R1 R1 K6 ["name"]
       38 JUMPIFNOT                        R1 ; [+12]
       39 GETUPVAL                         R1 5
       40 GETTABLEKS                       R1 R1 K7 ["renameParameter"]
       42 GETUPVAL                         R2 3
       43 GETTABLEKS                       R2 R2 K5 ["GraphPayload"]
       45 GETTABLEKS                       R2 R2 K6 ["name"]
       47 MOVE                             R3 R0
       48 GETUPVAL                         R4 2
       49 CALL                             R1 3 0
       50 RETURN                           R0 0
       51 GETUPVAL                         R1 5
       52 GETTABLEKS                       R1 R1 K8 ["renameNode"]
       54 GETUPVAL                         R2 2
       55 MOVE                             R3 R0
       56 CALL                             R1 2 0
       57 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_25:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+16]
        4 LOADK                            R4 K0 ["DisplayName"]
        5 GETUPVAL                         R5 1
        6 NAMECALL                         R2 R1 K1 ["SetAttribute"]
        8 CALL                             R2 3 0
        9 LOADK                            R4 K2 ["Selected"]
       10 GETUPVAL                         R6 2
       11 GETTABLEKS                       R6 R6 K2 ["Selected"]
       13 JUMPIFEQKB                       R6 TRUE ; [+2]
       15 LOADB                            R5 0 +1
       16 LOADB                            R5 1
       17 NAMECALL                         R2 R1 K1 ["SetAttribute"]
       19 CALL                             R2 3 0
       20 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createEffect"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CALL                             R0 1 -1
        8 RETURN                           R0 -1

PROTO_27:
        0 NEWTABLE                         R0 8 0
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 NOT                              R1 R2
        5 SETTABLEKS                       R1 R0 K0 ["col auto-y bg-surface-200"]
        7 GETUPVAL                         R1 0
        8 CALL                             R1 0 1
        9 SETTABLEKS                       R1 R0 K1 ["col bg-surface-200"]
       11 GETUPVAL                         R1 0
       12 CALL                             R1 0 1
       13 JUMPIFNOT                        R1 ; [+2]
       14 GETUPVAL                         R2 1
       15 NOT                              R1 R2
       16 SETTABLEKS                       R1 R0 K2 ["auto-y"]
       18 LOADB                            R1 1
       19 SETTABLEKS                       R1 R0 K3 ["gap-none"]
       21 LOADB                            R1 1
       22 SETTABLEKS                       R1 R0 K4 ["stroke-standard"]
       24 GETUPVAL                         R2 2
       25 JUMPIFNOT                        R2 ; [+2]
       26 LOADB                            R1 1
       27 JUMP                             ; [+8]
       28 GETUPVAL                         R2 0
       29 CALL                             R2 0 1
       30 JUMPIFNOT                        R2 ; [+3]
       31 GETUPVAL                         R2 3
       32 NOT                              R1 R2
       33 JUMP                             ; [+2]
       34 GETUPVAL                         R2 4
       35 NOT                              R1 R2
       36 SETTABLEKS                       R1 R0 K5 ["radius-small"]
       38 GETUPVAL                         R2 2
       39 JUMPIFNOT                        R2 ; [+2]
       40 LOADB                            R1 0
       41 JUMP                             ; [+6]
       42 GETUPVAL                         R2 0
       43 CALL                             R2 0 1
       44 JUMPIFNOT                        R2 ; [+2]
       45 GETUPVAL                         R1 3
       46 JUMP                             ; [+1]
       47 GETUPVAL                         R1 4
       48 SETTABLEKS                       R1 R0 K6 ["radius-large"]
       50 LOADB                            R1 1
       51 SETTABLEKS                       R1 R0 K7 ["stroke-default"]
       53 RETURN                           R0 1

PROTO_28:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 LOADB                            R1 1
        5 SETTABLEKS                       R1 R0 K3 ["CompositorNode"]
        7 RETURN                           R0 1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 LOADK                            R1 K1 ["UIStroke"]
        4 DUPTABLE                         R2 K4 [{"Thickness", "Color"}]
        5 GETUPVAL                         R3 1
        6 SETTABLEKS                       R3 R2 K2 ["Thickness"]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K3 ["Color"]
       11 GETTABLEKS                       R3 R3 K5 ["System"]
       13 GETTABLEKS                       R3 R3 K6 ["Emphasis"]
       15 GETTABLEKS                       R3 R3 K7 ["Color3"]
       17 SETTABLEKS                       R3 R2 K3 ["Color"]
       19 CALL                             R0 2 -1
       20 RETURN                           R0 -1

PROTO_30:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton2]
        4 JUMPIFNOTEQ                      R2 R3 ; [+48]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["selectNodes"]
        9 NEWTABLE                         R3 1 0
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K5 ["GraphPayload"]
       14 GETTABLEKS                       R4 R4 K6 ["id"]
       16 LOADB                            R5 1
       17 SETTABLE                         R5 R3 R4
       18 LOADB                            R4 0
       19 CALL                             R2 2 0
       20 GETUPVAL                         R2 2
       21 GETUPVAL                         R3 0
       22 GETUPVAL                         R4 1
       23 GETTABLEKS                       R4 R4 K5 ["GraphPayload"]
       25 GETTABLEKS                       R4 R4 K6 ["id"]
       27 CALL                             R2 2 0
       28 GETIMPORT                        R2 K9 [Vector2.new]
       30 GETTABLEKS                       R3 R1 K10 ["Position"]
       32 GETTABLEKS                       R3 R3 K11 ["X"]
       34 GETTABLEKS                       R4 R1 K10 ["Position"]
       36 GETTABLEKS                       R4 R4 K12 ["Y"]
       38 CALL                             R2 2 1
       39 GETUPVAL                         R3 3
       40 GETTABLEKS                       R3 R3 K13 ["showMenu"]
       42 GETUPVAL                         R4 1
       43 GETTABLEKS                       R4 R4 K5 ["GraphPayload"]
       45 GETTABLEKS                       R4 R4 K6 ["id"]
       47 GETUPVAL                         R5 4
       48 GETTABLEKS                       R5 R5 K14 ["absToPlot"]
       50 MOVE                             R6 R2
       51 CALL                             R5 1 -1
       52 CALL                             R3 -1 0
       53 RETURN                           R0 0

PROTO_31:
        0 GETIMPORT                        R1 K2 [UDim2.fromOffset]
        2 GETTABLEN                        R2 R0 1
        3 GETTABLEN                        R3 R0 2
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_32:
        0 GETIMPORT                        R1 K2 [UDim2.fromOffset]
        2 MOVE                             R2 R0
        3 LOADN                            R3 0
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_33:
        0 GETIMPORT                        R1 K2 [UDim2.fromOffset]
        2 MOVE                             R2 R0
        3 LOADN                            R3 0
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_34:
        0 GETIMPORT                        R1 K2 [UDim2.fromOffset]
        2 MOVE                             R2 R0
        3 LOADN                            R3 0
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_35:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["createNextOrder"]
       10 CALL                             R2 0 1
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K0 ["useContext"]
       14 GETUPVAL                         R4 3
       15 GETTABLEKS                       R4 R4 K3 ["CanvasContext"]
       17 CALL                             R3 1 1
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K0 ["useContext"]
       21 GETUPVAL                         R5 4
       22 GETTABLEKS                       R5 R5 K1 ["Context"]
       24 CALL                             R4 1 1
       25 GETUPVAL                         R5 0
       26 GETTABLEKS                       R5 R5 K0 ["useContext"]
       28 GETUPVAL                         R6 5
       29 GETTABLEKS                       R6 R6 K1 ["Context"]
       31 CALL                             R5 1 1
       32 GETUPVAL                         R6 0
       33 GETTABLEKS                       R6 R6 K0 ["useContext"]
       35 GETUPVAL                         R7 6
       36 GETTABLEKS                       R7 R7 K1 ["Context"]
       38 CALL                             R6 1 1
       39 GETTABLEKS                       R8 R0 K4 ["GraphPayload"]
       41 JUMPIFNOT                        R8 ; [+5]
       42 GETTABLEKS                       R7 R0 K4 ["GraphPayload"]
       44 GETTABLEKS                       R7 R7 K5 ["id"]
       46 JUMP                             ; [+1]
       47 LOADNIL                          R7
       48 LOADB                            R8 1
       49 GETTABLEKS                       R9 R0 K6 ["NodeType"]
       51 GETUPVAL                         R10 7
       52 GETTABLEKS                       R10 R10 K6 ["NodeType"]
       54 GETTABLEKS                       R10 R10 K7 ["Parameter"]
       56 JUMPIFEQ                         R9 R10 ; [+15]
       58 GETTABLEKS                       R8 R0 K4 ["GraphPayload"]
       60 JUMPIFNOT                        R8 ; [+11]
       61 GETTABLEKS                       R9 R0 K4 ["GraphPayload"]
       63 GETTABLEKS                       R9 R9 K8 ["className"]
       65 GETUPVAL                         R10 7
       66 GETTABLEKS                       R10 R10 K9 ["PARAMETER_NODE_CLASSNAME"]
       68 JUMPIFEQ                         R9 R10 ; [+2]
       70 LOADB                            R8 0 +1
       71 LOADB                            R8 1
       72 MOVE                             R9 R8
       73 JUMPIF                           R9 ; [+11]
       74 GETTABLEKS                       R10 R0 K6 ["NodeType"]
       76 GETUPVAL                         R11 7
       77 GETTABLEKS                       R11 R11 K6 ["NodeType"]
       79 GETTABLEKS                       R11 R11 K10 ["StateMachine"]
       81 JUMPIFEQ                         R10 R11 ; [+2]
       83 LOADB                            R9 0 +1
       84 LOADB                            R9 1
       85 NOT                              R10 R8
       86 JUMPIF                           R10 ; [+9]
       87 GETUPVAL                         R11 8
       88 CALL                             R11 0 1
       89 JUMPIFNOT                        R11 ; [+2]
       90 GETTABLEKS                       R11 R0 K11 ["ResizableHorizontal"]
       92 JUMPIFEQKB                       R11 TRUE ; [+2]
       94 LOADB                            R10 0 +1
       95 LOADB                            R10 1
       96 GETUPVAL                         R11 8
       97 CALL                             R11 0 1
       98 JUMPIFNOT                        R11 ; [+6]
       99 GETTABLEKS                       R12 R0 K12 ["ResizableVertical"]
      101 JUMPIFEQKB                       R12 TRUE ; [+2]
      103 LOADB                            R11 0 +1
      104 LOADB                            R11 1
      105 MOVE                             R12 R11
      106 JUMPIFNOT                        R12 ; [+3]
      107 GETTABLEKS                       R13 R0 K13 ["Collapsed"]
      109 NOT                              R12 R13
      110 MOVE                             R13 R11
      111 JUMPIFNOT                        R13 ; [+2]
      112 GETUPVAL                         R13 9
      113 CALL                             R13 0 1
      114 MOVE                             R14 R8
      115 JUMPIFNOT                        R14 ; [+7]
      116 GETTABLEKS                       R15 R0 K14 ["IsExpressionNode"]
      118 JUMPIFNOT                        R15 ; [+3]
      119 GETTABLEKS                       R16 R0 K13 ["Collapsed"]
      121 NOT                              R15 R16
      122 NOT                              R14 R15
      123 GETTABLEKS                       R15 R0 K4 ["GraphPayload"]
      125 JUMPIFNOT                        R15 ; [+11]
      126 GETTABLEKS                       R16 R0 K4 ["GraphPayload"]
      128 GETTABLEKS                       R16 R16 K8 ["className"]
      130 GETUPVAL                         R17 7
      131 GETTABLEKS                       R17 R17 K15 ["OUTPUT_NODE_CLASSNAME"]
      133 JUMPIFEQ                         R16 R17 ; [+2]
      135 LOADB                            R15 0 +1
      136 LOADB                            R15 1
      137 LOADB                            R16 1
      138 GETTABLEKS                       R17 R6 K16 ["spotlightedNodeId"]
      140 JUMPIFEQ                         R17 R7 ; [+9]
      142 MOVE                             R16 R15
      143 JUMPIFNOT                        R16 ; [+6]
      144 GETTABLEKS                       R17 R6 K16 ["spotlightedNodeId"]
      146 JUMPIFEQKNIL                     R17 ; [+2]
      148 LOADB                            R16 0 +1
      149 LOADB                            R16 1
      150 GETUPVAL                         R17 10
      151 CALL                             R17 0 1
      152 GETUPVAL                         R18 11
      153 GETTABLEKS                       R18 R18 K17 ["Hooks"]
      155 GETTABLEKS                       R18 R18 K18 ["useTokens"]
      157 CALL                             R18 0 1
      158 GETUPVAL                         R20 11
      159 GETTABLEKS                       R20 R20 K19 ["Enums"]
      161 GETTABLEKS                       R20 R20 K20 ["Theme"]
      163 GETTABLEKS                       R20 R20 K21 ["Dark"]
      165 JUMPIFNOTEQ                      R17 R20 ; [+10]
      167 GETTABLEKS                       R19 R18 K22 ["Color"]
      169 GETTABLEKS                       R19 R19 K23 ["Extended"]
      171 GETTABLEKS                       R19 R19 K24 ["Green"]
      173 GETTABLEKS                       R19 R19 K25 ["Green_1300"]
      175 JUMP                             ; [+8]
      176 GETTABLEKS                       R19 R18 K22 ["Color"]
      178 GETTABLEKS                       R19 R19 K23 ["Extended"]
      180 GETTABLEKS                       R19 R19 K24 ["Green"]
      182 GETTABLEKS                       R19 R19 K26 ["Green_100"]
      184 GETUPVAL                         R20 11
      185 GETTABLEKS                       R20 R20 K17 ["Hooks"]
      187 GETTABLEKS                       R20 R20 K27 ["useCumulativeBackground"]
      189 MOVE                             R21 R19
      190 GETTABLEKS                       R22 R18 K22 ["Color"]
      192 GETTABLEKS                       R22 R22 K28 ["Shift"]
      194 GETTABLEKS                       R22 R22 K29 ["Shift_100"]
      196 CALL                             R20 2 1
      197 GETTABLEKS                       R21 R0 K30 ["MinimumWidth"]
      199 JUMPIF                           R21 ; [+3]
      200 GETUPVAL                         R21 7
      201 GETTABLEKS                       R21 R21 K31 ["NODE_VIEW_CHILD_WIDTH"]
      203 GETUPVAL                         R22 0
      204 GETTABLEKS                       R22 R22 K32 ["useMemo"]
      206 NEWCLOSURE                       R23 P0
      207 CAPTURE                          VAL R21
      208 CAPTURE                          UPVAL U12
      209 CAPTURE                          VAL R0
      210 CAPTURE                          UPVAL U13
      211 NEWTABLE                         R24 0 0
      213 CALL                             R22 2 2
      214 GETUPVAL                         R24 14
      215 GETTABLEKS                       R24 R24 K33 ["useSignalBinding"]
      217 MOVE                             R25 R22
      218 CALL                             R24 1 1
      219 GETUPVAL                         R25 0
      220 GETTABLEKS                       R25 R25 K32 ["useMemo"]
      222 NEWCLOSURE                       R26 P1
      223 CAPTURE                          UPVAL U7
      224 CAPTURE                          UPVAL U12
      225 CAPTURE                          VAL R0
      226 CAPTURE                          UPVAL U13
      227 NEWTABLE                         R27 0 0
      229 CALL                             R25 2 2
      230 GETUPVAL                         R27 14
      231 GETTABLEKS                       R27 R27 K33 ["useSignalBinding"]
      233 MOVE                             R28 R25
      234 CALL                             R27 1 1
      235 GETUPVAL                         R28 0
      236 GETTABLEKS                       R28 R28 K32 ["useMemo"]
      238 NEWCLOSURE                       R29 P2
      239 CAPTURE                          VAL R12
      240 CAPTURE                          VAL R25
      241 NEWTABLE                         R30 0 2
      243 MOVE                             R31 R12
      244 MOVE                             R32 R25
      245 SETLIST                          R30 R31 2 [1]
      247 CALL                             R28 2 1
      248 GETUPVAL                         R29 0
      249 GETTABLEKS                       R29 R29 K34 ["useRef"]
      251 LOADB                            R30 0
      252 CALL                             R29 1 1
      253 GETUPVAL                         R30 0
      254 GETTABLEKS                       R30 R30 K34 ["useRef"]
      256 GETTABLEKS                       R31 R0 K35 ["Size"]
      258 CALL                             R30 1 1
      259 GETTABLEKS                       R31 R0 K35 ["Size"]
      261 SETTABLEKS                       R31 R30 K36 ["current"]
      263 GETUPVAL                         R31 0
      264 GETTABLEKS                       R31 R31 K34 ["useRef"]
      266 GETTABLEKS                       R32 R0 K13 ["Collapsed"]
      268 CALL                             R31 1 1
      269 GETTABLEKS                       R32 R0 K13 ["Collapsed"]
      271 SETTABLEKS                       R32 R31 K36 ["current"]
      273 GETUPVAL                         R32 0
      274 GETTABLEKS                       R32 R32 K37 ["useCallback"]
      276 NEWCLOSURE                       R33 P3
      277 CAPTURE                          VAL R29
      278 NEWTABLE                         R34 0 0
      280 CALL                             R32 2 1
      281 GETUPVAL                         R33 0
      282 GETTABLEKS                       R33 R33 K38 ["useEffect"]
      284 NEWCLOSURE                       R34 P4
      285 CAPTURE                          UPVAL U12
      286 CAPTURE                          VAL R0
      287 CAPTURE                          VAL R29
      288 CAPTURE                          VAL R21
      289 CAPTURE                          VAL R22
      290 CAPTURE                          VAL R23
      291 CAPTURE                          UPVAL U7
      292 CAPTURE                          VAL R25
      293 CAPTURE                          VAL R26
      294 NEWTABLE                         R35 0 5
      296 GETTABLEKS                       R36 R0 K35 ["Size"]
      298 MOVE                             R37 R22
      299 MOVE                             R38 R23
      300 MOVE                             R39 R25
      301 MOVE                             R40 R26
      302 SETLIST                          R35 R36 5 [1]
      304 CALL                             R33 2 0
      305 GETUPVAL                         R33 15
      306 CALL                             R33 0 1
      307 GETUPVAL                         R34 14
      308 GETTABLEKS                       R34 R34 K33 ["useSignalBinding"]
      310 GETUPVAL                         R35 0
      311 GETTABLEKS                       R35 R35 K32 ["useMemo"]
      313 NEWCLOSURE                       R36 P5
      314 CAPTURE                          UPVAL U16
      315 CAPTURE                          VAL R3
      316 CAPTURE                          VAL R0
      317 CAPTURE                          UPVAL U17
      318 NEWTABLE                         R37 0 3
      320 MOVE                             R38 R3
      321 GETTABLEKS                       R39 R0 K39 ["ObservePosition"]
      323 GETTABLEKS                       R40 R0 K40 ["Position"]
      325 SETLIST                          R37 R38 3 [1]
      327 CALL                             R35 2 -1
      328 CALL                             R34 -1 1
      329 GETUPVAL                         R35 0
      330 GETTABLEKS                       R35 R35 K32 ["useMemo"]
      332 NEWCLOSURE                       R36 P6
      333 CAPTURE                          VAL R34
      334 NEWTABLE                         R37 0 1
      336 MOVE                             R38 R34
      337 SETLIST                          R37 R38 1 [1]
      339 CALL                             R35 2 1
      340 GETUPVAL                         R36 3
      341 GETTABLEKS                       R36 R36 K41 ["useViewportBinding"]
      343 NEWCLOSURE                       R37 P7
      344 CAPTURE                          VAL R0
      345 NEWTABLE                         R38 0 1
      347 GETTABLEKS                       R39 R0 K40 ["Position"]
      349 SETLIST                          R38 R39 1 [1]
      351 CALL                             R36 2 1
      352 GETUPVAL                         R38 18
      353 CALL                             R38 0 1
      354 JUMPIFNOT                        R38 ; [+2]
      355 MOVE                             R37 R35
      356 JUMP                             ; [+1]
      357 MOVE                             R37 R36
      358 GETUPVAL                         R38 14
      359 GETTABLEKS                       R38 R38 K33 ["useSignalBinding"]
      361 GETTABLEKS                       R39 R1 K42 ["observeZoomRatio"]
      363 CALL                             R38 1 1
      364 GETUPVAL                         R39 0
      365 GETTABLEKS                       R39 R39 K32 ["useMemo"]
      367 NEWCLOSURE                       R40 P8
      368 CAPTURE                          VAL R38
      369 NEWTABLE                         R41 0 1
      371 MOVE                             R42 R38
      372 SETLIST                          R41 R42 1 [1]
      374 CALL                             R39 2 1
      375 GETUPVAL                         R40 0
      376 GETTABLEKS                       R40 R40 K43 ["joinBindings"]
      378 NEWTABLE                         R41 0 2
      380 MOVE                             R42 R24
      381 MOVE                             R43 R38
      382 SETLIST                          R41 R42 2 [1]
      384 CALL                             R40 1 1
      385 DUPCLOSURE                       R42 K44 [PROTO_12]
      386 NAMECALL                         R40 R40 K45 ["map"]
      388 CALL                             R40 2 1
      389 GETUPVAL                         R41 0
      390 GETTABLEKS                       R41 R41 K46 ["useBinding"]
      392 GETTABLEKS                       R42 R0 K47 ["editName"]
      394 CALL                             R41 1 2
      395 GETUPVAL                         R43 2
      396 GETTABLEKS                       R43 R43 K48 ["useToggleState"]
      398 LOADB                            R44 0
      399 CALL                             R43 1 1
      400 GETUPVAL                         R44 0
      401 GETTABLEKS                       R44 R44 K34 ["useRef"]
      403 LOADNIL                          R45
      404 CALL                             R44 1 1
      405 GETUPVAL                         R45 2
      406 GETTABLEKS                       R45 R45 K49 ["useEventCallback"]
      408 NEWCLOSURE                       R46 P10
      409 CAPTURE                          VAL R42
      410 CAPTURE                          VAL R0
      411 CAPTURE                          VAL R43
      412 CAPTURE                          VAL R44
      413 CALL                             R45 1 1
      414 GETUPVAL                         R46 0
      415 GETTABLEKS                       R46 R46 K34 ["useRef"]
      417 LOADNIL                          R47
      418 CALL                             R46 1 1
      419 GETUPVAL                         R47 0
      420 GETTABLEKS                       R47 R47 K34 ["useRef"]
      422 LOADN                            R48 0
      423 CALL                             R47 1 1
      424 GETUPVAL                         R48 0
      425 GETTABLEKS                       R48 R48 K34 ["useRef"]
      427 LOADNIL                          R49
      428 CALL                             R48 1 1
      429 GETUPVAL                         R49 0
      430 GETTABLEKS                       R49 R49 K37 ["useCallback"]
      432 NEWCLOSURE                       R50 P11
      433 CAPTURE                          VAL R46
      434 CAPTURE                          VAL R43
      435 CAPTURE                          VAL R48
      436 CAPTURE                          VAL R47
      437 CAPTURE                          VAL R45
      438 CAPTURE                          VAL R0
      439 CAPTURE                          VAL R3
      440 NEWTABLE                         R51 0 4
      442 MOVE                             R52 R3
      443 GETTABLEKS                       R53 R43 K50 ["enabled"]
      445 GETTABLEKS                       R54 R0 K51 ["OnDragStart"]
      447 MOVE                             R55 R45
      448 SETLIST                          R51 R52 4 [1]
      450 CALL                             R49 2 1
      451 GETUPVAL                         R50 0
      452 GETTABLEKS                       R50 R50 K37 ["useCallback"]
      454 NEWCLOSURE                       R51 P12
      455 CAPTURE                          VAL R46
      456 CAPTURE                          VAL R0
      457 CAPTURE                          VAL R3
      458 CAPTURE                          VAL R43
      459 NEWTABLE                         R52 0 5
      461 MOVE                             R53 R3
      462 MOVE                             R54 R46
      463 GETTABLEKS                       R55 R0 K52 ["OnDragMoved"]
      465 MOVE                             R56 R7
      466 GETTABLEKS                       R57 R43 K53 ["disable"]
      468 SETLIST                          R52 R53 5 [1]
      470 CALL                             R50 2 1
      471 GETUPVAL                         R51 0
      472 GETTABLEKS                       R51 R51 K37 ["useCallback"]
      474 NEWCLOSURE                       R52 P13
      475 CAPTURE                          VAL R46
      476 CAPTURE                          VAL R47
      477 CAPTURE                          VAL R0
      478 CAPTURE                          VAL R3
      479 NEWTABLE                         R53 0 4
      481 MOVE                             R54 R3
      482 MOVE                             R55 R46
      483 GETTABLEKS                       R56 R0 K54 ["OnDragEnded"]
      485 MOVE                             R57 R7
      486 SETLIST                          R53 R54 4 [1]
      488 CALL                             R51 2 1
      489 GETUPVAL                         R52 0
      490 GETTABLEKS                       R52 R52 K38 ["useEffect"]
      492 NEWCLOSURE                       R53 P14
      493 CAPTURE                          VAL R7
      494 CAPTURE                          UPVAL U13
      495 CAPTURE                          VAL R33
      496 CAPTURE                          UPVAL U12
      497 CAPTURE                          VAL R31
      498 CAPTURE                          VAL R30
      499 CAPTURE                          VAL R22
      500 CAPTURE                          VAL R4
      501 NEWTABLE                         R54 0 4
      503 GETTABLEKS                       R55 R4 K55 ["setNodeSize"]
      505 GETTABLEKS                       R56 R33 K56 ["observeAbsoluteSize"]
      507 MOVE                             R57 R7
      508 MOVE                             R58 R22
      509 SETLIST                          R54 R55 4 [1]
      511 CALL                             R52 2 0
      512 GETUPVAL                         R52 0
      513 GETTABLEKS                       R52 R52 K32 ["useMemo"]
      515 NEWCLOSURE                       R53 P15
      516 CAPTURE                          VAL R6
      517 CAPTURE                          VAL R4
      518 CAPTURE                          VAL R7
      519 CAPTURE                          UPVAL U13
      520 NEWTABLE                         R54 0 3
      522 GETTABLEKS                       R55 R6 K57 ["observeSpotlightedSubtree"]
      524 GETTABLEKS                       R56 R4 K58 ["observeFadeByNodeId"]
      526 MOVE                             R57 R7
      527 SETLIST                          R54 R55 3 [1]
      529 CALL                             R52 2 1
      530 GETUPVAL                         R53 0
      531 GETTABLEKS                       R53 R53 K32 ["useMemo"]
      533 NEWCLOSURE                       R54 P16
      534 CAPTURE                          VAL R0
      535 NEWTABLE                         R55 0 1
      537 GETTABLEKS                       R56 R0 K13 ["Collapsed"]
      539 SETLIST                          R55 R56 1 [1]
      541 CALL                             R53 2 1
      542 GETUPVAL                         R54 2
      543 GETTABLEKS                       R54 R54 K49 ["useEventCallback"]
      545 NEWCLOSURE                       R55 P17
      546 CAPTURE                          VAL R7
      547 CAPTURE                          VAL R4
      548 CAPTURE                          VAL R0
      549 CAPTURE                          UPVAL U19
      550 CALL                             R54 1 1
      551 GETTABLEKS                       R55 R0 K59 ["text"]
      553 JUMPIF                           R55 ; [+6]
      554 GETTABLEKS                       R55 R0 K4 ["GraphPayload"]
      556 GETTABLEKS                       R55 R55 K60 ["name"]
      558 JUMPIF                           R55 ; [+1]
      559 LOADK                            R55 K61 [""]
      560 GETUPVAL                         R56 0
      561 GETTABLEKS                       R56 R56 K37 ["useCallback"]
      563 NEWCLOSURE                       R57 P18
      564 CAPTURE                          VAL R41
      565 CAPTURE                          VAL R43
      566 CAPTURE                          VAL R7
      567 CAPTURE                          VAL R0
      568 CAPTURE                          UPVAL U7
      569 CAPTURE                          VAL R4
      570 NEWTABLE                         R58 0 7
      572 MOVE                             R59 R7
      573 GETTABLEKS                       R60 R43 K53 ["disable"]
      575 GETTABLEKS                       R61 R0 K6 ["NodeType"]
      577 GETTABLEKS                       R62 R0 K62 ["onRename"]
      579 GETTABLEKS                       R63 R0 K4 ["GraphPayload"]
      581 GETTABLEKS                       R63 R63 K60 ["name"]
      583 GETTABLEKS                       R64 R4 K63 ["renameParameter"]
      585 GETTABLEKS                       R65 R4 K64 ["renameNode"]
      587 SETLIST                          R58 R59 7 [1]
      589 CALL                             R56 2 1
      590 MOVE                             R57 R2
      591 CALL                             R57 0 1
      592 GETUPVAL                         R58 0
      593 GETTABLEKS                       R58 R58 K32 ["useMemo"]
      595 DUPCLOSURE                       R59 K65 [PROTO_24]
      596 CAPTURE                          UPVAL U13
      597 NEWTABLE                         R60 0 0
      599 CALL                             R58 2 2
      600 GETUPVAL                         R60 20
      601 JUMPIFNOT                        R60 ; [+17]
      602 GETUPVAL                         R60 0
      603 GETTABLEKS                       R60 R60 K38 ["useEffect"]
      605 NEWCLOSURE                       R61 P20
      606 CAPTURE                          UPVAL U13
      607 CAPTURE                          VAL R58
      608 CAPTURE                          VAL R55
      609 CAPTURE                          VAL R0
      610 NEWTABLE                         R62 0 3
      612 MOVE                             R63 R58
      613 MOVE                             R64 R55
      614 GETTABLEKS                       R65 R0 K66 ["Selected"]
      616 SETLIST                          R62 R63 3 [1]
      618 CALL                             R60 2 0
      619 GETUPVAL                         R60 14
      620 GETTABLEKS                       R60 R60 K33 ["useSignalBinding"]
      622 MOVE                             R61 R52
      623 CALL                             R60 1 1
      624 GETUPVAL                         R61 0
      625 GETTABLEKS                       R61 R61 K32 ["useMemo"]
      627 NEWCLOSURE                       R62 P21
      628 CAPTURE                          UPVAL U8
      629 CAPTURE                          VAL R12
      630 CAPTURE                          UPVAL U21
      631 CAPTURE                          VAL R14
      632 CAPTURE                          VAL R8
      633 NEWTABLE                         R63 0 5
      635 GETTABLEKS                       R64 R0 K13 ["Collapsed"]
      637 MOVE                             R65 R8
      638 MOVE                             R66 R11
      639 MOVE                             R67 R14
      640 MOVE                             R68 R12
      641 SETLIST                          R63 R64 5 [1]
      643 CALL                             R61 2 1
      644 GETUPVAL                         R62 0
      645 GETTABLEKS                       R62 R62 K32 ["useMemo"]
      647 NEWCLOSURE                       R63 P22
      648 CAPTURE                          VAL R61
      649 NEWTABLE                         R64 0 1
      651 MOVE                             R65 R61
      652 SETLIST                          R64 R65 1 [1]
      654 CALL                             R62 2 1
      655 GETUPVAL                         R63 0
      656 GETTABLEKS                       R63 R63 K32 ["useMemo"]
      658 NEWCLOSURE                       R64 P23
      659 CAPTURE                          UPVAL U0
      660 CAPTURE                          VAL R39
      661 CAPTURE                          VAL R18
      662 NEWTABLE                         R65 0 2
      664 MOVE                             R66 R39
      665 GETTABLEKS                       R67 R18 K22 ["Color"]
      667 GETTABLEKS                       R67 R67 K67 ["System"]
      669 GETTABLEKS                       R67 R67 K68 ["Neutral"]
      671 GETTABLEKS                       R67 R67 K69 ["Color3"]
      673 SETLIST                          R65 R66 2 [1]
      675 CALL                             R63 2 1
      676 GETUPVAL                         R64 2
      677 GETTABLEKS                       R64 R64 K49 ["useEventCallback"]
      679 NEWCLOSURE                       R65 P24
      680 CAPTURE                          VAL R4
      681 CAPTURE                          VAL R0
      682 CAPTURE                          UPVAL U19
      683 CAPTURE                          VAL R5
      684 CAPTURE                          VAL R3
      685 CALL                             R64 1 1
      686 JUMPIFNOT                        R12 ; [+15]
      687 GETUPVAL                         R65 0
      688 GETTABLEKS                       R65 R65 K43 ["joinBindings"]
      690 NEWTABLE                         R66 0 2
      692 MOVE                             R67 R24
      693 MOVE                             R68 R27
      694 SETLIST                          R66 R67 2 [1]
      696 CALL                             R65 1 1
      697 DUPCLOSURE                       R67 K70 [PROTO_31]
      698 NAMECALL                         R65 R65 K45 ["map"]
      700 CALL                             R65 2 1
      701 JUMP                             ; [+4]
      702 DUPCLOSURE                       R67 K71 [PROTO_32]
      703 NAMECALL                         R65 R24 K45 ["map"]
      705 CALL                             R65 2 1
      706 GETUPVAL                         R66 0
      707 GETTABLEKS                       R66 R66 K72 ["createElement"]
      709 GETUPVAL                         R67 11
      710 GETTABLEKS                       R67 R67 K73 ["View"]
      712 DUPTABLE                         R68 K82 [{["tag"] = "auto-y", ["Size"], ["LayoutOrder"], ["ZIndex"], ["Position"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      713 DUPCLOSURE                       R71 K83 [PROTO_33]
      714 NAMECALL                         R69 R24 K45 ["map"]
      716 CALL                             R69 2 1
      717 SETTABLEKS                       R69 R68 K35 ["Size"]
      719 GETTABLEKS                       R69 R0 K76 ["LayoutOrder"]
      721 SETTABLEKS                       R69 R68 K76 ["LayoutOrder"]
      723 GETTABLEKS                       R69 R0 K77 ["ZIndex"]
      725 SETTABLEKS                       R69 R68 K77 ["ZIndex"]
      727 SETTABLEKS                       R37 R68 K40 ["Position"]
      729 DUPTABLE                         R69 K86 [{"UIScale", "ComponentContext"}]
      730 GETUPVAL                         R70 0
      731 GETTABLEKS                       R70 R70 K72 ["createElement"]
      733 LOADK                            R71 K84 ["UIScale"]
      734 DUPTABLE                         R72 K88 [{"Scale"}]
      735 SETTABLEKS                       R38 R72 K87 ["Scale"]
      737 CALL                             R70 2 1
      738 SETTABLEKS                       R70 R69 K84 ["UIScale"]
      740 GETUPVAL                         R70 0
      741 GETTABLEKS                       R70 R70 K72 ["createElement"]
      743 GETUPVAL                         R71 22
      744 GETTABLEKS                       R71 R71 K89 ["Provider"]
      746 DUPTABLE                         R72 K93 [{"absoluteSizeHook", "observeControlledHeight", "observeWidth"}]
      747 SETTABLEKS                       R33 R72 K90 ["absoluteSizeHook"]
      749 SETTABLEKS                       R28 R72 K91 ["observeControlledHeight"]
      751 SETTABLEKS                       R22 R72 K92 ["observeWidth"]
      753 DUPTABLE                         R73 K98 [{"Node", "DebugMarker", "DragDetector", "RightClickCapture"}]
      754 GETUPVAL                         R74 0
      755 GETTABLEKS                       R74 R74 K72 ["createElement"]
      757 GETUPVAL                         R75 11
      758 GETTABLEKS                       R75 R75 K73 ["View"]
      760 DUPTABLE                         R76 K100 [{["tag"], ["Size"], ["ref"], ["ZIndex"] = 1}]
      761 SETTABLEKS                       R62 R76 K74 ["tag"]
      763 GETUPVAL                         R78 8
      764 CALL                             R78 0 1
      765 JUMPIFNOT                        R78 ; [+2]
      766 MOVE                             R77 R65
      767 JUMP                             ; [+4]
      768 DUPCLOSURE                       R79 K101 [PROTO_34]
      769 NAMECALL                         R77 R24 K45 ["map"]
      771 CALL                             R77 2 1
      772 SETTABLEKS                       R77 R76 K35 ["Size"]
      774 GETTABLEKS                       R77 R33 K102 ["setFrame"]
      776 SETTABLEKS                       R77 R76 K99 ["ref"]
      778 DUPTABLE                         R77 K109 [{"CoverContainer", "CompositorNodeHeader", "TitleDivider", "CompositorNodeContent", "ContextToolbar", "SelectionHighlightContainer"}]
      779 GETUPVAL                         R78 0
      780 GETTABLEKS                       R78 R78 K72 ["createElement"]
      782 LOADK                            R79 K110 ["Folder"]
      783 NEWTABLE                         R80 0 0
      785 DUPTABLE                         R81 K112 [{"Cover"}]
      786 GETUPVAL                         R82 0
      787 GETTABLEKS                       R82 R82 K72 ["createElement"]
      789 GETUPVAL                         R83 11
      790 GETTABLEKS                       R83 R83 K73 ["View"]
      792 DUPTABLE                         R84 K117 [{["tag"], ["Size"], ["GroupTransparency"], ["ZIndex"] = 2, ["testId"] = "CompositorNodeCover"}]
      793 SETTABLEKS                       R61 R84 K74 ["tag"]
      795 GETIMPORT                        R85 K120 [UDim2.fromScale]
      797 LOADN                            R86 1
      798 LOADN                            R87 1
      799 CALL                             R85 2 1
      800 SETTABLEKS                       R85 R84 K35 ["Size"]
      802 SETTABLEKS                       R60 R84 K113 ["GroupTransparency"]
      804 CALL                             R82 2 1
      805 SETTABLEKS                       R82 R81 K111 ["Cover"]
      807 CALL                             R78 3 1
      808 SETTABLEKS                       R78 R77 K103 ["CoverContainer"]
      810 GETUPVAL                         R78 0
      811 GETTABLEKS                       R78 R78 K72 ["createElement"]
      813 GETUPVAL                         R79 11
      814 GETTABLEKS                       R79 R79 K73 ["View"]
      816 DUPTABLE                         R80 K122 [{"tag", "backgroundStyle", "LayoutOrder", "ref"}]
      817 NEWTABLE                         R81 4 0
      819 LOADB                            R82 1
      820 SETTABLEKS                       R82 R81 K123 ["size-full-700 align-y-center padding-x-xxsmall row flex-x-fill"]
      822 GETUPVAL                         R83 23
      823 NOT                              R82 R83
      824 JUMPIFNOT                        R82 ; [+1]
      825 NOT                              R82 R9
      826 SETTABLEKS                       R82 R81 K124 ["radius-small bg-shift-200"]
      828 GETUPVAL                         R82 21
      829 JUMPIF                           R82 ; [+8]
      830 JUMPIFNOT                        R8 ; [+4]
      831 GETTABLEKS                       R83 R0 K13 ["Collapsed"]
      833 NOT                              R82 R83
      834 JUMPIF                           R82 ; [+3]
      835 MOVE                             R82 R9
      836 JUMPIFNOT                        R82 ; [+1]
      837 NOT                              R82 R8
      838 SETTABLEKS                       R82 R81 K125 ["radius-small"]
      840 GETUPVAL                         R83 21
      841 NOT                              R82 R83
      842 JUMPIFNOT                        R82 ; [+4]
      843 MOVE                             R82 R8
      844 JUMPIFNOT                        R82 ; [+2]
      845 GETTABLEKS                       R82 R0 K13 ["Collapsed"]
      847 SETTABLEKS                       R82 R81 K126 ["radius-large"]
      849 SETTABLEKS                       R81 R80 K74 ["tag"]
      851 JUMPIFNOT                        R9 ; [+2]
      852 MOVE                             R81 R20
      853 JUMP                             ; [+1]
      854 LOADNIL                          R81
      855 SETTABLEKS                       R81 R80 K121 ["backgroundStyle"]
      857 SETTABLEKS                       R57 R80 K76 ["LayoutOrder"]
      859 SETTABLEKS                       R48 R80 K99 ["ref"]
      861 DUPTABLE                         R81 K133 [{"DEPRECATED_ToggleButton", "Title", "TitleInput", "ToggleButton", "HelpButton", "Children"}]
      862 GETTABLEKS                       R83 R0 K134 ["Collapsible"]
      864 JUMPIFEQKB                       R83 FALSE ; [+47]
      866 GETUPVAL                         R83 23
      867 JUMPIF                           R83 ; [+44]
      868 GETUPVAL                         R82 0
      869 GETTABLEKS                       R82 R82 K72 ["createElement"]
      871 GETUPVAL                         R83 11
      872 GETTABLEKS                       R83 R83 K135 ["Button"]
      874 DUPTABLE                         R84 K142 [{["icon"], ["variant"], ["onActivated"], ["size"], ["LayoutOrder"], ["fillBehavior"], ["testId"] = "CompositorNode-CollapseButton"}]
      875 SETTABLEKS                       R53 R84 K136 ["icon"]
      877 GETUPVAL                         R85 11
      878 GETTABLEKS                       R85 R85 K19 ["Enums"]
      880 GETTABLEKS                       R85 R85 K143 ["ButtonVariant"]
      882 GETTABLEKS                       R85 R85 K144 ["Text"]
      884 SETTABLEKS                       R85 R84 K137 ["variant"]
      886 SETTABLEKS                       R54 R84 K138 ["onActivated"]
      888 GETUPVAL                         R85 11
      889 GETTABLEKS                       R85 R85 K19 ["Enums"]
      891 GETTABLEKS                       R85 R85 K145 ["InputSize"]
      893 GETTABLEKS                       R85 R85 K146 ["XSmall"]
      895 SETTABLEKS                       R85 R84 K139 ["size"]
      897 MOVE                             R85 R2
      898 CALL                             R85 0 1
      899 SETTABLEKS                       R85 R84 K76 ["LayoutOrder"]
      901 GETUPVAL                         R85 11
      902 GETTABLEKS                       R85 R85 K19 ["Enums"]
      904 GETTABLEKS                       R85 R85 K147 ["FillBehavior"]
      906 GETTABLEKS                       R85 R85 K148 ["Fit"]
      908 SETTABLEKS                       R85 R84 K140 ["fillBehavior"]
      910 CALL                             R82 2 1
      911 JUMP                             ; [+1]
      912 LOADNIL                          R82
      913 SETTABLEKS                       R82 R81 K127 ["DEPRECATED_ToggleButton"]
      915 GETUPVAL                         R82 0
      916 GETTABLEKS                       R82 R82 K72 ["createElement"]
      918 GETUPVAL                         R83 11
      919 GETTABLEKS                       R83 R83 K144 ["Text"]
      921 DUPTABLE                         R84 K153 [{["tag"], ["Text"], ["RichText"] = True, ["LayoutOrder"], ["Visible"], ["testId"] = "CompositorNode-Title"}]
      922 NEWTABLE                         R85 2 0
      924 LOADB                            R86 1
      925 SETTABLEKS                       R86 R85 K154 ["size-0-700 text-title-small auto-x text-align-x-left text-truncate-split"]
      927 GETUPVAL                         R86 23
      928 JUMPIF                           R86 ; [+6]
      929 GETTABLEKS                       R87 R0 K134 ["Collapsible"]
      931 JUMPIFEQKB                       R87 FALSE ; [+2]
      933 LOADB                            R86 0 +1
      934 LOADB                            R86 1
      935 SETTABLEKS                       R86 R85 K155 ["padding-left-small"]
      937 SETTABLEKS                       R85 R84 K74 ["tag"]
      939 SETTABLEKS                       R55 R84 K144 ["Text"]
      941 MOVE                             R85 R2
      942 CALL                             R85 0 1
      943 SETTABLEKS                       R85 R84 K76 ["LayoutOrder"]
      945 GETTABLEKS                       R86 R43 K50 ["enabled"]
      947 NOT                              R85 R86
      948 SETTABLEKS                       R85 R84 K151 ["Visible"]
      950 CALL                             R82 2 1
      951 SETTABLEKS                       R82 R81 K128 ["Title"]
      953 GETUPVAL                         R82 0
      954 GETTABLEKS                       R82 R82 K72 ["createElement"]
      956 GETUPVAL                         R83 11
      957 GETTABLEKS                       R83 R83 K156 ["TextInput"]
      959 DUPTABLE                         R84 K163 [{["tag"], ["text"], ["LayoutOrder"], ["onChanged"], ["label"] = "", ["size"], ["focusBehavior"], ["textBoxRef"], ["onFocusLost"], ["ref"], ["width"], ["Visible"]}]
      960 NEWTABLE                         R85 1 0
      962 LOADB                            R86 1
      963 SETTABLEKS                       R86 R85 K154 ["size-0-700 text-title-small auto-x text-align-x-left text-truncate-split"]
      965 SETTABLEKS                       R85 R84 K74 ["tag"]
      967 SETTABLEKS                       R41 R84 K59 ["text"]
      969 MOVE                             R85 R2
      970 CALL                             R85 0 1
      971 SETTABLEKS                       R85 R84 K76 ["LayoutOrder"]
      973 SETTABLEKS                       R42 R84 K157 ["onChanged"]
      975 GETUPVAL                         R85 11
      976 GETTABLEKS                       R85 R85 K19 ["Enums"]
      978 GETTABLEKS                       R85 R85 K145 ["InputSize"]
      980 GETTABLEKS                       R85 R85 K146 ["XSmall"]
      982 SETTABLEKS                       R85 R84 K139 ["size"]
      984 GETUPVAL                         R85 11
      985 GETTABLEKS                       R85 R85 K19 ["Enums"]
      987 GETTABLEKS                       R85 R85 K164 ["InputFocusBehavior"]
      989 GETTABLEKS                       R85 R85 K165 ["Highlight"]
      991 SETTABLEKS                       R85 R84 K159 ["focusBehavior"]
      993 SETTABLEKS                       R44 R84 K160 ["textBoxRef"]
      995 SETTABLEKS                       R56 R84 K161 ["onFocusLost"]
      997 SETTABLEKS                       R44 R84 K99 ["ref"]
      999 GETIMPORT                        R85 K168 [UDim.new]
     1001 LOADN                            R86 0
     1002 LOADN                            R87 100
     1003 CALL                             R85 2 1
     1004 SETTABLEKS                       R85 R84 K162 ["width"]
     1006 GETTABLEKS                       R85 R43 K50 ["enabled"]
     1008 SETTABLEKS                       R85 R84 K151 ["Visible"]
     1010 CALL                             R82 2 1
     1011 SETTABLEKS                       R82 R81 K129 ["TitleInput"]
     1013 GETTABLEKS                       R83 R0 K134 ["Collapsible"]
     1015 JUMPIFEQKB                       R83 FALSE ; [+47]
     1017 GETUPVAL                         R83 23
     1018 JUMPIFNOT                        R83 ; [+44]
     1019 GETUPVAL                         R82 0
     1020 GETTABLEKS                       R82 R82 K72 ["createElement"]
     1022 GETUPVAL                         R83 11
     1023 GETTABLEKS                       R83 R83 K135 ["Button"]
     1025 DUPTABLE                         R84 K142 [{["icon"], ["variant"], ["onActivated"], ["size"], ["LayoutOrder"], ["fillBehavior"], ["testId"] = "CompositorNode-CollapseButton"}]
     1026 SETTABLEKS                       R53 R84 K136 ["icon"]
     1028 GETUPVAL                         R85 11
     1029 GETTABLEKS                       R85 R85 K19 ["Enums"]
     1031 GETTABLEKS                       R85 R85 K143 ["ButtonVariant"]
     1033 GETTABLEKS                       R85 R85 K144 ["Text"]
     1035 SETTABLEKS                       R85 R84 K137 ["variant"]
     1037 SETTABLEKS                       R54 R84 K138 ["onActivated"]
     1039 GETUPVAL                         R85 11
     1040 GETTABLEKS                       R85 R85 K19 ["Enums"]
     1042 GETTABLEKS                       R85 R85 K145 ["InputSize"]
     1044 GETTABLEKS                       R85 R85 K146 ["XSmall"]
     1046 SETTABLEKS                       R85 R84 K139 ["size"]
     1048 MOVE                             R85 R2
     1049 CALL                             R85 0 1
     1050 SETTABLEKS                       R85 R84 K76 ["LayoutOrder"]
     1052 GETUPVAL                         R85 11
     1053 GETTABLEKS                       R85 R85 K19 ["Enums"]
     1055 GETTABLEKS                       R85 R85 K147 ["FillBehavior"]
     1057 GETTABLEKS                       R85 R85 K148 ["Fit"]
     1059 SETTABLEKS                       R85 R84 K140 ["fillBehavior"]
     1061 CALL                             R82 2 1
     1062 JUMP                             ; [+1]
     1063 LOADNIL                          R82
     1064 SETTABLEKS                       R82 R81 K130 ["ToggleButton"]
     1066 GETTABLEKS                       R83 R0 K169 ["OnHelpActivated"]
     1068 JUMPIFNOT                        R83 ; [+44]
     1069 GETUPVAL                         R82 0
     1070 GETTABLEKS                       R82 R82 K72 ["createElement"]
     1072 GETUPVAL                         R83 11
     1073 GETTABLEKS                       R83 R83 K135 ["Button"]
     1075 DUPTABLE                         R84 K172 [{["icon"] = "circle-question", ["variant"], ["onActivated"], ["size"], ["LayoutOrder"], ["fillBehavior"], ["testId"] = "CompositorNode-HelpButton"}]
     1076 GETUPVAL                         R85 11
     1077 GETTABLEKS                       R85 R85 K19 ["Enums"]
     1079 GETTABLEKS                       R85 R85 K143 ["ButtonVariant"]
     1081 GETTABLEKS                       R85 R85 K144 ["Text"]
     1083 SETTABLEKS                       R85 R84 K137 ["variant"]
     1085 GETTABLEKS                       R85 R0 K169 ["OnHelpActivated"]
     1087 SETTABLEKS                       R85 R84 K138 ["onActivated"]
     1089 GETUPVAL                         R85 11
     1090 GETTABLEKS                       R85 R85 K19 ["Enums"]
     1092 GETTABLEKS                       R85 R85 K145 ["InputSize"]
     1094 GETTABLEKS                       R85 R85 K146 ["XSmall"]
     1096 SETTABLEKS                       R85 R84 K139 ["size"]
     1098 MOVE                             R85 R2
     1099 CALL                             R85 0 1
     1100 SETTABLEKS                       R85 R84 K76 ["LayoutOrder"]
     1102 GETUPVAL                         R85 11
     1103 GETTABLEKS                       R85 R85 K19 ["Enums"]
     1105 GETTABLEKS                       R85 R85 K147 ["FillBehavior"]
     1107 GETTABLEKS                       R85 R85 K148 ["Fit"]
     1109 SETTABLEKS                       R85 R84 K140 ["fillBehavior"]
     1111 CALL                             R82 2 1
     1112 JUMP                             ; [+1]
     1113 LOADNIL                          R82
     1114 SETTABLEKS                       R82 R81 K131 ["HelpButton"]
     1116 GETUPVAL                         R82 0
     1117 GETTABLEKS                       R82 R82 K72 ["createElement"]
     1119 LOADK                            R83 K110 ["Folder"]
     1120 NEWTABLE                         R84 0 0
     1122 GETTABLEKS                       R85 R0 K173 ["HeaderChildren"]
     1124 CALL                             R82 3 1
     1125 SETTABLEKS                       R82 R81 K132 ["Children"]
     1127 CALL                             R78 3 1
     1128 SETTABLEKS                       R78 R77 K104 ["CompositorNodeHeader"]
     1130 GETUPVAL                         R78 23
     1131 JUMPIFNOT                        R78 ; [+16]
     1132 GETTABLEKS                       R79 R0 K13 ["Collapsed"]
     1134 NOT                              R78 R79
     1135 JUMPIFNOT                        R78 ; [+12]
     1136 GETUPVAL                         R78 0
     1137 GETTABLEKS                       R78 R78 K72 ["createElement"]
     1139 GETUPVAL                         R79 11
     1140 GETTABLEKS                       R79 R79 K174 ["Divider"]
     1142 DUPTABLE                         R80 K175 [{"LayoutOrder"}]
     1143 MOVE                             R81 R2
     1144 CALL                             R81 0 1
     1145 SETTABLEKS                       R81 R80 K76 ["LayoutOrder"]
     1147 CALL                             R78 2 1
     1148 SETTABLEKS                       R78 R77 K105 ["TitleDivider"]
     1150 GETUPVAL                         R79 0
     1151 GETTABLEKS                       R79 R79 K132 ["Children"]
     1153 GETTABLEKS                       R79 R79 K176 ["count"]
     1155 GETTABLEKS                       R80 R0 K177 ["children"]
     1157 CALL                             R79 1 1
     1158 LOADN                            R80 0
     1159 JUMPIFNOTLT                      R80 R79 ; [+149]
     1161 GETUPVAL                         R78 0
     1162 GETTABLEKS                       R78 R78 K72 ["createElement"]
     1164 GETUPVAL                         R79 11
     1165 GETTABLEKS                       R79 R79 K73 ["View"]
     1167 DUPTABLE                         R80 K178 [{"tag", "LayoutOrder"}]
     1168 JUMPIFNOT                        R11 ; [+2]
     1169 LOADK                            R81 K179 ["size-full-0 grow"]
     1170 JUMP                             ; [+1]
     1171 LOADK                            R81 K180 ["size-full-700 auto-y"]
     1172 SETTABLEKS                       R81 R80 K74 ["tag"]
     1174 MOVE                             R81 R2
     1175 CALL                             R81 0 1
     1176 SETTABLEKS                       R81 R80 K76 ["LayoutOrder"]
     1178 DUPTABLE                         R81 K183 [{"Contents", "ResizeBars"}]
     1179 GETUPVAL                         R82 0
     1180 GETTABLEKS                       R82 R82 K72 ["createElement"]
     1182 GETUPVAL                         R83 11
     1183 GETTABLEKS                       R83 R83 K73 ["View"]
     1185 DUPTABLE                         R84 K185 [{["tag"], ["ZIndex"] = 1, ["testId"] = "CompositorNodeContents"}]
     1186 NEWTABLE                         R85 4 0
     1188 LOADB                            R86 1
     1189 SETTABLEKS                       R86 R85 K186 ["col padding-y-xsmall radius-small"]
     1191 SETTABLEKS                       R13 R85 K187 ["size-full"]
     1193 NOT                              R86 R13
     1194 SETTABLEKS                       R86 R85 K188 ["size-full-0 auto-y"]
     1196 SETTABLEKS                       R85 R84 K74 ["tag"]
     1198 DUPTABLE                         R85 K190 [{"NodeProperties"}]
     1199 GETUPVAL                         R86 0
     1200 GETTABLEKS                       R86 R86 K72 ["createElement"]
     1202 GETUPVAL                         R87 0
     1203 GETTABLEKS                       R87 R87 K191 ["Fragment"]
     1205 NEWTABLE                         R88 0 0
     1207 GETTABLEKS                       R89 R0 K177 ["children"]
     1209 CALL                             R86 3 1
     1210 SETTABLEKS                       R86 R85 K189 ["NodeProperties"]
     1212 CALL                             R82 3 1
     1213 SETTABLEKS                       R82 R81 K181 ["Contents"]
     1215 GETUPVAL                         R83 8
     1216 CALL                             R83 0 1
     1217 JUMPIFNOT                        R83 ; [+45]
     1218 JUMPIF                           R10 ; [+1]
     1219 JUMPIFNOT                        R11 ; [+41]
     1220 GETUPVAL                         R82 0
     1221 GETTABLEKS                       R82 R82 K72 ["createElement"]
     1223 GETUPVAL                         R83 24
     1224 DUPTABLE                         R84 K202 [{["tag"] = "radius-small", ["showHorizontal"], ["showVertical"], ["nodeWidthBinding"], ["minimumWidth"], ["OnResized"], ["nodeHeightBinding"], ["OnResizedVertical"], ["onResizingChanged"], ["Style"], ["ZIndex"] = 4}]
     1225 SETTABLEKS                       R10 R84 K192 ["showHorizontal"]
     1227 SETTABLEKS                       R11 R84 K193 ["showVertical"]
     1229 SETTABLEKS                       R24 R84 K194 ["nodeWidthBinding"]
     1231 SETTABLEKS                       R21 R84 K195 ["minimumWidth"]
     1233 SETTABLEKS                       R23 R84 K196 ["OnResized"]
     1235 SETTABLEKS                       R27 R84 K197 ["nodeHeightBinding"]
     1237 SETTABLEKS                       R26 R84 K198 ["OnResizedVertical"]
     1239 SETTABLEKS                       R32 R84 K199 ["onResizingChanged"]
     1241 GETTABLEKS                       R86 R0 K66 ["Selected"]
     1243 JUMPIFNOT                        R86 ; [+7]
     1244 GETTABLEKS                       R85 R18 K22 ["Color"]
     1246 GETTABLEKS                       R85 R85 K67 ["System"]
     1248 GETTABLEKS                       R85 R85 K68 ["Neutral"]
     1250 JUMP                             ; [+6]
     1251 GETTABLEKS                       R85 R18 K22 ["Color"]
     1253 GETTABLEKS                       R85 R85 K203 ["Stroke"]
     1255 GETTABLEKS                       R85 R85 K204 ["Default"]
     1257 SETTABLEKS                       R85 R84 K200 ["Style"]
     1259 CALL                             R82 2 1
     1260 JUMP                             ; [+44]
     1261 LOADNIL                          R82
     1262 JUMP                             ; [+42]
     1263 JUMPIFNOT                        R8 ; [+7]
     1264 GETUPVAL                         R83 25
     1265 CALL                             R83 0 1
     1266 JUMPIFNOT                        R83 ; [+37]
     1267 GETTABLEKS                       R83 R0 K11 ["ResizableHorizontal"]
     1269 JUMPIFNOTEQKB                    R83 TRUE ; [+34]
     1271 GETUPVAL                         R82 0
     1272 GETTABLEKS                       R82 R82 K72 ["createElement"]
     1274 GETUPVAL                         R83 24
     1275 DUPTABLE                         R84 K205 [{["tag"] = "radius-small", ["nodeWidthBinding"], ["minimumWidth"], ["OnResized"], ["onResizingChanged"], ["Style"], ["ZIndex"] = 4}]
     1276 SETTABLEKS                       R24 R84 K194 ["nodeWidthBinding"]
     1278 SETTABLEKS                       R21 R84 K195 ["minimumWidth"]
     1280 SETTABLEKS                       R23 R84 K196 ["OnResized"]
     1282 SETTABLEKS                       R32 R84 K199 ["onResizingChanged"]
     1284 GETTABLEKS                       R86 R0 K66 ["Selected"]
     1286 JUMPIFNOT                        R86 ; [+7]
     1287 GETTABLEKS                       R85 R18 K22 ["Color"]
     1289 GETTABLEKS                       R85 R85 K67 ["System"]
     1291 GETTABLEKS                       R85 R85 K68 ["Neutral"]
     1293 JUMP                             ; [+6]
     1294 GETTABLEKS                       R85 R18 K22 ["Color"]
     1296 GETTABLEKS                       R85 R85 K203 ["Stroke"]
     1298 GETTABLEKS                       R85 R85 K204 ["Default"]
     1300 SETTABLEKS                       R85 R84 K200 ["Style"]
     1302 CALL                             R82 2 1
     1303 JUMP                             ; [+1]
     1304 LOADNIL                          R82
     1305 SETTABLEKS                       R82 R81 K182 ["ResizeBars"]
     1307 CALL                             R78 3 1
     1308 JUMP                             ; [+1]
     1309 LOADNIL                          R78
     1310 SETTABLEKS                       R78 R77 K106 ["CompositorNodeContent"]
     1312 GETTABLEKS                       R78 R0 K107 ["ContextToolbar"]
     1314 JUMPIFNOT                        R78 ; [+21]
     1315 GETTABLEKS                       R79 R0 K66 ["Selected"]
     1317 JUMPIF                           R79 ; [+2]
     1318 MOVE                             R78 R16
     1319 JUMPIFNOT                        R78 ; [+16]
     1320 GETUPVAL                         R78 0
     1321 GETTABLEKS                       R78 R78 K72 ["createElement"]
     1323 GETUPVAL                         R79 26
     1324 DUPTABLE                         R80 K209 [{"Buttons", "positionBinding", "widthBinding"}]
     1325 GETTABLEKS                       R81 R0 K107 ["ContextToolbar"]
     1327 GETTABLEKS                       R81 R81 K206 ["Buttons"]
     1329 SETTABLEKS                       R81 R80 K206 ["Buttons"]
     1331 SETTABLEKS                       R37 R80 K207 ["positionBinding"]
     1333 SETTABLEKS                       R40 R80 K208 ["widthBinding"]
     1335 CALL                             R78 2 1
     1336 SETTABLEKS                       R78 R77 K107 ["ContextToolbar"]
     1338 GETUPVAL                         R78 0
     1339 GETTABLEKS                       R78 R78 K72 ["createElement"]
     1341 LOADK                            R79 K110 ["Folder"]
     1342 NEWTABLE                         R80 0 0
     1344 DUPTABLE                         R81 K211 [{"SelectionHighlight"}]
     1345 GETTABLEKS                       R83 R0 K66 ["Selected"]
     1347 JUMPIFNOT                        R83 ; [+126]
     1348 GETUPVAL                         R83 23
     1349 JUMPIFNOT                        R83 ; [+66]
     1350 GETUPVAL                         R82 0
     1351 GETTABLEKS                       R82 R82 K72 ["createElement"]
     1353 GETUPVAL                         R83 11
     1354 GETTABLEKS                       R83 R83 K73 ["View"]
     1356 DUPTABLE                         R84 K213 [{["tag"] = "size-full-full position-center-center anchor-center-center"}]
     1357 GETUPVAL                         R85 0
     1358 GETTABLEKS                       R85 R85 K72 ["createElement"]
     1360 GETUPVAL                         R86 11
     1361 GETTABLEKS                       R86 R86 K73 ["View"]
     1363 DUPTABLE                         R87 K215 [{["tag"], ["Size"], ["BackgroundTransparency"] = 1, ["ZIndex"] = 3, ["testId"] = "SelectionHighlight"}]
     1364 NEWTABLE                         R88 4 0
     1366 LOADB                            R89 1
     1367 SETTABLEKS                       R89 R88 K216 ["position-center-center anchor-center-center"]
     1369 GETUPVAL                         R90 21
     1370 JUMPIFNOT                        R90 ; [+2]
     1371 LOADB                            R89 1
     1372 JUMP                             ; [+6]
     1373 GETUPVAL                         R90 8
     1374 CALL                             R90 0 1
     1375 JUMPIFNOT                        R90 ; [+2]
     1376 NOT                              R89 R14
     1377 JUMP                             ; [+1]
     1378 NOT                              R89 R8
     1379 SETTABLEKS                       R89 R88 K125 ["radius-small"]
     1381 GETUPVAL                         R90 21
     1382 JUMPIFNOT                        R90 ; [+2]
     1383 LOADB                            R89 0
     1384 JUMP                             ; [+6]
     1385 GETUPVAL                         R90 8
     1386 CALL                             R90 0 1
     1387 JUMPIFNOT                        R90 ; [+2]
     1388 MOVE                             R89 R14
     1389 JUMP                             ; [+1]
     1390 MOVE                             R89 R8
     1391 SETTABLEKS                       R89 R88 K126 ["radius-large"]
     1393 SETTABLEKS                       R88 R87 K74 ["tag"]
     1395 GETIMPORT                        R88 K217 [UDim2.new]
     1397 LOADN                            R89 1
     1398 GETTABLEKS                       R90 R18 K218 ["Padding"]
     1400 GETTABLEKS                       R90 R90 K219 ["Small"]
     1402 LOADN                            R91 1
     1403 GETTABLEKS                       R92 R18 K218 ["Padding"]
     1405 GETTABLEKS                       R92 R92 K219 ["Small"]
     1407 CALL                             R88 4 1
     1408 SETTABLEKS                       R88 R87 K35 ["Size"]
     1410 DUPTABLE                         R88 K221 [{"UIStroke"}]
     1411 SETTABLEKS                       R63 R88 K220 ["UIStroke"]
     1413 CALL                             R85 3 -1
     1414 CALL                             R82 -1 1
     1415 JUMP                             ; [+59]
     1416 GETUPVAL                         R82 0
     1417 GETTABLEKS                       R82 R82 K72 ["createElement"]
     1419 GETUPVAL                         R83 11
     1420 GETTABLEKS                       R83 R83 K73 ["View"]
     1422 DUPTABLE                         R84 K215 [{["tag"], ["Size"], ["BackgroundTransparency"] = 1, ["ZIndex"] = 3, ["testId"] = "SelectionHighlight"}]
     1423 NEWTABLE                         R85 4 0
     1425 LOADB                            R86 1
     1426 SETTABLEKS                       R86 R85 K216 ["position-center-center anchor-center-center"]
     1428 GETUPVAL                         R87 21
     1429 JUMPIFNOT                        R87 ; [+2]
     1430 LOADB                            R86 1
     1431 JUMP                             ; [+6]
     1432 GETUPVAL                         R87 8
     1433 CALL                             R87 0 1
     1434 JUMPIFNOT                        R87 ; [+2]
     1435 NOT                              R86 R14
     1436 JUMP                             ; [+1]
     1437 NOT                              R86 R8
     1438 SETTABLEKS                       R86 R85 K125 ["radius-small"]
     1440 GETUPVAL                         R87 21
     1441 JUMPIFNOT                        R87 ; [+2]
     1442 LOADB                            R86 0
     1443 JUMP                             ; [+6]
     1444 GETUPVAL                         R87 8
     1445 CALL                             R87 0 1
     1446 JUMPIFNOT                        R87 ; [+2]
     1447 MOVE                             R86 R14
     1448 JUMP                             ; [+1]
     1449 MOVE                             R86 R8
     1450 SETTABLEKS                       R86 R85 K126 ["radius-large"]
     1452 SETTABLEKS                       R85 R84 K74 ["tag"]
     1454 GETIMPORT                        R85 K217 [UDim2.new]
     1456 LOADN                            R86 1
     1457 GETTABLEKS                       R87 R18 K218 ["Padding"]
     1459 GETTABLEKS                       R87 R87 K219 ["Small"]
     1461 LOADN                            R88 1
     1462 GETTABLEKS                       R89 R18 K218 ["Padding"]
     1464 GETTABLEKS                       R89 R89 K219 ["Small"]
     1466 CALL                             R85 4 1
     1467 SETTABLEKS                       R85 R84 K35 ["Size"]
     1469 DUPTABLE                         R85 K221 [{"UIStroke"}]
     1470 SETTABLEKS                       R63 R85 K220 ["UIStroke"]
     1472 CALL                             R82 3 1
     1473 JUMP                             ; [+1]
     1474 LOADNIL                          R82
     1475 SETTABLEKS                       R82 R81 K210 ["SelectionHighlight"]
     1477 CALL                             R78 3 1
     1478 SETTABLEKS                       R78 R77 K108 ["SelectionHighlightContainer"]
     1480 CALL                             R74 3 1
     1481 SETTABLEKS                       R74 R73 K94 ["Node"]
     1483 GETUPVAL                         R75 20
     1484 JUMPIFNOT                        R75 ; [+15]
     1485 GETUPVAL                         R74 0
     1486 GETTABLEKS                       R74 R74 K72 ["createElement"]
     1488 GETUPVAL                         R75 11
     1489 GETTABLEKS                       R75 R75 K73 ["View"]
     1491 DUPTABLE                         R76 K223 [{["tag"] = "size-full", ["testId"] = "CompositorNode-DebugMarker", ["LayoutOrder"], ["ref"]}]
     1492 MOVE                             R77 R2
     1493 CALL                             R77 0 1
     1494 SETTABLEKS                       R77 R76 K76 ["LayoutOrder"]
     1496 SETTABLEKS                       R59 R76 K99 ["ref"]
     1498 CALL                             R74 2 1
     1499 JUMP                             ; [+1]
     1500 LOADNIL                          R74
     1501 SETTABLEKS                       R74 R73 K95 ["DebugMarker"]
     1503 LOADB                            R74 0
     1504 GETTABLEKS                       R75 R0 K224 ["CanDrag"]
     1506 JUMPIFEQKB                       R75 FALSE ; [+39]
     1508 GETUPVAL                         R74 0
     1509 GETTABLEKS                       R74 R74 K72 ["createElement"]
     1511 LOADK                            R75 K225 ["UIDragDetector"]
     1512 NEWTABLE                         R76 8 0
     1514 GETIMPORT                        R77 K229 [Enum.UIDragDetectorDragStyle.TranslatePlane]
     1516 SETTABLEKS                       R77 R76 K230 ["DragStyle"]
     1518 GETIMPORT                        R77 K233 [Enum.UIDragDetectorResponseStyle.CustomOffset]
     1520 SETTABLEKS                       R77 R76 K234 ["ResponseStyle"]
     1522 GETTABLEKS                       R77 R3 K235 ["getViewport"]
     1524 CALL                             R77 0 1
     1525 SETTABLEKS                       R77 R76 K236 ["ReferenceUIInstance"]
     1527 GETUPVAL                         R77 0
     1528 GETTABLEKS                       R77 R77 K237 ["Event"]
     1530 GETTABLEKS                       R77 R77 K238 ["DragStart"]
     1532 SETTABLE                         R49 R76 R77
     1533 GETUPVAL                         R77 0
     1534 GETTABLEKS                       R77 R77 K237 ["Event"]
     1536 GETTABLEKS                       R77 R77 K239 ["DragContinue"]
     1538 SETTABLE                         R50 R76 R77
     1539 GETUPVAL                         R77 0
     1540 GETTABLEKS                       R77 R77 K237 ["Event"]
     1542 GETTABLEKS                       R77 R77 K240 ["DragEnd"]
     1544 SETTABLE                         R51 R76 R77
     1545 CALL                             R74 2 1
     1546 SETTABLEKS                       R74 R73 K96 ["DragDetector"]
     1548 GETUPVAL                         R74 0
     1549 GETTABLEKS                       R74 R74 K72 ["createElement"]
     1551 LOADK                            R75 K241 ["Frame"]
     1552 NEWTABLE                         R76 4 0
     1554 LOADN                            R77 1
     1555 SETTABLEKS                       R77 R76 K78 ["BackgroundTransparency"]
     1557 GETIMPORT                        R77 K120 [UDim2.fromScale]
     1559 LOADN                            R78 1
     1560 LOADN                            R79 1
     1561 CALL                             R77 2 1
     1562 SETTABLEKS                       R77 R76 K35 ["Size"]
     1564 LOADN                            R77 -10
     1565 SETTABLEKS                       R77 R76 K77 ["ZIndex"]
     1567 GETUPVAL                         R77 0
     1568 GETTABLEKS                       R77 R77 K237 ["Event"]
     1570 GETTABLEKS                       R77 R77 K242 ["InputBegan"]
     1572 SETTABLE                         R64 R76 R77
     1573 CALL                             R74 2 1
     1574 SETTABLEKS                       R74 R73 K97 ["RightClickCapture"]
     1576 CALL                             R70 3 1
     1577 SETTABLEKS                       R70 R69 K85 ["ComponentContext"]
     1579 CALL                             R66 3 -1
     1580 RETURN                           R66 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K1 [script]
       11 GETTABLEKS                       R2 R2 K6 ["CompositorNodeComponentContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K7 ["CompositorNodeTypes"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Constants"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETIMPORT                        R5 K1 [script]
       30 GETTABLEKS                       R5 R5 K9 ["ContextToolbar"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K10 ["Flags"]
       37 GETTABLEKS                       R6 R6 K11 ["FFlagAnimGraphUI_StyleTouches"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETTABLEKS                       R7 R0 K10 ["Flags"]
       44 GETTABLEKS                       R7 R7 K12 ["FFlagAnimGraphUI_UnifyNodeCorners"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K5 [require]
       49 GETTABLEKS                       R8 R0 K13 ["Parent"]
       51 GETTABLEKS                       R8 R8 K14 ["Foundation"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K15 ["Components"]
       58 GETTABLEKS                       R9 R9 K16 ["GraphContext"]
       60 CALL                             R8 1 1
       61 GETIMPORT                        R9 K5 [require]
       63 GETTABLEKS                       R10 R0 K13 ["Parent"]
       65 GETTABLEKS                       R10 R10 K17 ["Graphing"]
       67 CALL                             R9 1 1
       68 GETIMPORT                        R10 K5 [require]
       70 GETTABLEKS                       R11 R0 K15 ["Components"]
       72 GETTABLEKS                       R11 R11 K18 ["NodeRightClickMenuContext"]
       74 CALL                             R10 1 1
       75 GETIMPORT                        R11 K5 [require]
       77 GETTABLEKS                       R12 R0 K13 ["Parent"]
       79 GETTABLEKS                       R12 R12 K19 ["React"]
       81 CALL                             R11 1 1
       82 GETIMPORT                        R12 K5 [require]
       84 GETTABLEKS                       R13 R0 K13 ["Parent"]
       86 GETTABLEKS                       R13 R13 K20 ["ReactUtils"]
       88 CALL                             R12 1 1
       89 GETIMPORT                        R13 K5 [require]
       91 GETIMPORT                        R14 K1 [script]
       93 GETTABLEKS                       R14 R14 K21 ["ResizeBars"]
       95 CALL                             R13 1 1
       96 GETIMPORT                        R14 K5 [require]
       98 GETTABLEKS                       R15 R0 K13 ["Parent"]
      100 GETTABLEKS                       R15 R15 K22 ["Signals"]
      102 CALL                             R14 1 1
      103 GETIMPORT                        R15 K5 [require]
      105 GETTABLEKS                       R16 R0 K13 ["Parent"]
      107 GETTABLEKS                       R16 R16 K23 ["SignalsReact"]
      109 CALL                             R15 1 1
      110 GETIMPORT                        R16 K5 [require]
      112 GETTABLEKS                       R17 R0 K13 ["Parent"]
      114 GETTABLEKS                       R17 R17 K24 ["SignalsUtils"]
      116 CALL                             R16 1 1
      117 GETIMPORT                        R17 K5 [require]
      119 GETTABLEKS                       R18 R0 K15 ["Components"]
      121 GETTABLEKS                       R18 R18 K25 ["SpotlightedNodeContext"]
      123 CALL                             R17 1 1
      124 GETIMPORT                        R18 K5 [require]
      126 GETTABLEKS                       R19 R0 K13 ["Parent"]
      128 GETTABLEKS                       R19 R19 K26 ["TestLoader"]
      130 CALL                             R18 1 1
      131 GETIMPORT                        R19 K5 [require]
      133 GETTABLEKS                       R20 R0 K15 ["Components"]
      135 GETTABLEKS                       R20 R20 K27 ["ViewportRectContext"]
      137 CALL                             R19 1 1
      138 GETIMPORT                        R20 K5 [require]
      140 GETTABLEKS                       R21 R0 K28 ["Util"]
      142 GETTABLEKS                       R21 R21 K29 ["bumpNodeZIndex"]
      144 CALL                             R20 1 1
      145 GETIMPORT                        R21 K5 [require]
      147 GETTABLEKS                       R22 R0 K10 ["Flags"]
      149 GETTABLEKS                       R22 R22 K30 ["getFFlagAnimGraphUIEnableExpressionNodes"]
      151 CALL                             R21 1 1
      152 GETIMPORT                        R22 K5 [require]
      154 GETTABLEKS                       R23 R0 K10 ["Flags"]
      156 GETTABLEKS                       R23 R23 K31 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
      158 CALL                             R22 1 1
      159 GETIMPORT                        R23 K5 [require]
      161 GETTABLEKS                       R24 R0 K10 ["Flags"]
      163 GETTABLEKS                       R24 R24 K32 ["getFFlagAnimGraphUI_LoadNodeSizes"]
      165 CALL                             R23 1 1
      166 GETIMPORT                        R24 K5 [require]
      168 GETTABLEKS                       R25 R0 K10 ["Flags"]
      170 GETTABLEKS                       R25 R25 K33 ["getFFlagAnimGraphUI_SyncNodeDragPosition"]
      172 CALL                             R24 1 1
      173 GETIMPORT                        R25 K5 [require]
      175 GETTABLEKS                       R26 R0 K10 ["Flags"]
      177 GETTABLEKS                       R26 R26 K34 ["getFFlagEnableExpressionSyntaxHighlighting"]
      179 CALL                             R25 1 1
      180 GETIMPORT                        R26 K5 [require]
      182 GETTABLEKS                       R27 R0 K28 ["Util"]
      184 GETTABLEKS                       R27 R27 K35 ["observePlotToView"]
      186 CALL                             R26 1 1
      187 GETIMPORT                        R27 K5 [require]
      189 GETTABLEKS                       R28 R0 K36 ["Hooks"]
      191 GETTABLEKS                       R28 R28 K37 ["useAbsoluteSize"]
      193 CALL                             R27 1 1
      194 GETIMPORT                        R28 K5 [require]
      196 GETTABLEKS                       R29 R0 K36 ["Hooks"]
      198 GETTABLEKS                       R29 R29 K38 ["useFoundationStudioTheme"]
      200 CALL                             R28 1 1
      201 GETTABLEKS                       R29 R18 K39 ["isCli"]
      203 CALL                             R29 0 1
      204 JUMPIF                           R29 ; [+3]
      205 GETTABLEKS                       R29 R18 K40 ["isFTF"]
      207 CALL                             R29 0 1
      208 DUPCLOSURE                       R30 K41 [PROTO_35]
      209 CAPTURE                          VAL R11
      210 CAPTURE                          VAL R19
      211 CAPTURE                          VAL R12
      212 CAPTURE                          VAL R9
      213 CAPTURE                          VAL R8
      214 CAPTURE                          VAL R10
      215 CAPTURE                          VAL R17
      216 CAPTURE                          VAL R3
      217 CAPTURE                          VAL R21
      218 CAPTURE                          VAL R25
      219 CAPTURE                          VAL R28
      220 CAPTURE                          VAL R7
      221 CAPTURE                          VAL R23
      222 CAPTURE                          VAL R14
      223 CAPTURE                          VAL R15
      224 CAPTURE                          VAL R27
      225 CAPTURE                          VAL R26
      226 CAPTURE                          VAL R16
      227 CAPTURE                          VAL R24
      228 CAPTURE                          VAL R20
      229 CAPTURE                          VAL R29
      230 CAPTURE                          VAL R6
      231 CAPTURE                          VAL R1
      232 CAPTURE                          VAL R5
      233 CAPTURE                          VAL R13
      234 CAPTURE                          VAL R22
      235 CAPTURE                          VAL R4
      236 RETURN                           R30 1
