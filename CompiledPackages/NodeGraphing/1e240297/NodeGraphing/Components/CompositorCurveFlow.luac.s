PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["viewportRectGetter"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["ObserveOffset"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K2 ["ObserveStart"]
       13 MOVE                             R3 R0
       14 CALL                             R2 1 1
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K3 ["ObserveFinish"]
       18 MOVE                             R4 R0
       19 CALL                             R3 1 1
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K4 ["observeFlowMode"]
       23 MOVE                             R5 R0
       24 CALL                             R4 1 1
       25 JUMPIFEQKS                       R4 K5 ["Hidden"] ; [+5]
       27 JUMPIFEQKNIL                     R1 ; [+3]
       29 JUMPIFNOT                        R2 ; [+1]
       30 JUMPIF                           R3 ; [+2]
       31 LOADNIL                          R4
       32 RETURN                           R4 1
       33 GETUPVAL                         R4 3
       34 GETTABLEKS                       R4 R4 K6 ["getCandidateControlPointsWithVector2"]
       36 MOVE                             R5 R2
       37 MOVE                             R6 R3
       38 CALL                             R4 2 1
       39 GETUPVAL                         R5 0
       40 GETTABLEKS                       R5 R5 K7 ["plotToView"]
       42 GETUPVAL                         R6 3
       43 GETTABLEKS                       R6 R6 K8 ["evaluateBezier"]
       45 GETTABLEKS                       R7 R4 K9 ["p0"]
       47 GETTABLEKS                       R8 R4 K10 ["p1"]
       49 GETTABLEKS                       R9 R4 K11 ["p2"]
       51 GETTABLEKS                       R10 R4 K12 ["p3"]
       53 GETUPVAL                         R13 1
       54 GETTABLEKS                       R13 R13 K14 ["PhaseShift"]
       56 ADD                              R12 R1 R13
       57 MODK                             R11 R12 K13 [1]
       58 CALL                             R6 5 -1
       59 CALL                             R5 -1 1
       60 GETIMPORT                        R6 K17 [UDim2.fromScale]
       62 GETTABLEKS                       R7 R5 K18 ["X"]
       64 GETTABLEKS                       R8 R5 K19 ["Y"]
       66 CALL                             R6 2 -1
       67 RETURN                           R6 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_2:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+3]
        2 GETIMPORT                        R1 K2 [UDim2.new]
        4 CALL                             R1 0 1
        5 RETURN                           R1 1

PROTO_3:
        0 JUMPIFNOTEQKNIL                  R0 ; [+2]
        2 LOADB                            R1 0 +1
        3 LOADB                            R1 1
        4 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["CanvasContext"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K2 ["Context"]
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K3 ["useMemo"]
       17 NEWCLOSURE                       R4 P0
       18 CAPTURE                          UPVAL U3
       19 CAPTURE                          VAL R1
       20 CAPTURE                          VAL R0
       21 CAPTURE                          VAL R2
       22 CAPTURE                          UPVAL U4
       23 NEWTABLE                         R5 0 6
       25 MOVE                             R6 R1
       26 GETTABLEKS                       R7 R2 K4 ["observeFlowMode"]
       28 GETTABLEKS                       R8 R0 K5 ["ObserveStart"]
       30 GETTABLEKS                       R9 R0 K6 ["ObserveFinish"]
       32 GETTABLEKS                       R10 R0 K7 ["ObserveOffset"]
       34 GETTABLEKS                       R11 R0 K8 ["PhaseShift"]
       36 SETLIST                          R5 R6 6 [1]
       38 CALL                             R3 2 1
       39 GETUPVAL                         R4 5
       40 GETTABLEKS                       R4 R4 K9 ["useSignalBinding"]
       42 MOVE                             R5 R3
       43 CALL                             R4 1 1
       44 GETUPVAL                         R5 0
       45 GETTABLEKS                       R5 R5 K10 ["createElement"]
       47 GETUPVAL                         R6 6
       48 GETTABLEKS                       R6 R6 K11 ["Image"]
       50 DUPTABLE                         R7 K21 [{["tag"] = "anchor-center-center", ["Position"], ["Visible"], ["Size"], ["Image"], ["imageStyle"], ["ZIndex"], ["testId"] = "NoodleFlowDot"}]
       51 DUPCLOSURE                       R10 K22 [PROTO_2]
       52 NAMECALL                         R8 R4 K23 ["map"]
       54 CALL                             R8 2 1
       55 SETTABLEKS                       R8 R7 K14 ["Position"]
       57 DUPCLOSURE                       R10 K24 [PROTO_3]
       58 NAMECALL                         R8 R4 K23 ["map"]
       60 CALL                             R8 2 1
       61 SETTABLEKS                       R8 R7 K15 ["Visible"]
       63 GETTABLEKS                       R8 R0 K16 ["Size"]
       65 SETTABLEKS                       R8 R7 K16 ["Size"]
       67 GETUPVAL                         R8 1
       68 GETTABLEKS                       R8 R8 K25 ["StyleUtil"]
       70 GETTABLEKS                       R8 R8 K26 ["POINT_HANDLE_IMAGE"]
       72 SETTABLEKS                       R8 R7 K11 ["Image"]
       74 GETTABLEKS                       R8 R0 K27 ["ImageStyle"]
       76 SETTABLEKS                       R8 R7 K17 ["imageStyle"]
       78 GETTABLEKS                       R8 R0 K18 ["ZIndex"]
       80 SETTABLEKS                       R8 R7 K18 ["ZIndex"]
       82 CALL                             R5 2 -1
       83 RETURN                           R5 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeElapsedTime"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R3 1
        6 JUMPIFNOT                        R3 ; [+3]
        7 GETUPVAL                         R3 1
        8 SUB                              R2 R1 R3
        9 JUMP                             ; [+1]
       10 LOADN                            R2 0
       11 GETUPVAL                         R3 3
       12 GETTABLEKS                       R3 R3 K1 ["advance"]
       14 GETUPVAL                         R4 2
       15 MOVE                             R5 R2
       16 GETUPVAL                         R6 4
       17 GETTABLEKS                       R6 R6 K2 ["ObserveWeight"]
       19 LOADB                            R7 0
       20 CALL                             R6 1 -1
       21 CALL                             R3 -1 1
       22 SETUPVAL                         R3 2
       23 SETUPVAL                         R1 1
       24 GETUPVAL                         R3 5
       25 GETUPVAL                         R4 2
       26 CALL                             R3 1 0
       27 RETURN                           R0 0

PROTO_7:
        0 LOADNIL                          R0
        1 LOADNIL                          R1
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["createEffect"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          REF R1
        8 CAPTURE                          REF R0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CALL                             R2 1 -1
       13 CLOSEUPVALS                      R0
       14 RETURN                           R2 -1

PROTO_8:
        0 LOADN                            R2 8
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K0 ["observeZoomRatio"]
        4 MOVE                             R4 R0
        5 CALL                             R3 1 1
        6 MUL                              R1 R2 R3
        7 GETIMPORT                        R2 K3 [UDim2.fromOffset]
        9 MOVE                             R3 R1
       10 MOVE                             R4 R1
       11 CALL                             R2 2 -1
       12 RETURN                           R2 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_10:
        0 DUPTABLE                         R1 K1 [{"Color3"}]
        1 SETTABLEKS                       R0 R1 K0 ["Color3"]
        3 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Color3"]
        3 DUPCLOSURE                       R2 K1 [PROTO_10]
        4 NAMECALL                         R0 R0 K2 ["map"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useMemo"]
       10 DUPCLOSURE                       R3 K3 [PROTO_5]
       11 CAPTURE                          UPVAL U2
       12 NEWTABLE                         R4 0 0
       14 CALL                             R2 2 2
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K4 ["useEffect"]
       18 NEWCLOSURE                       R5 P1
       19 CAPTURE                          UPVAL U2
       20 CAPTURE                          VAL R1
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R3
       24 NEWTABLE                         R6 0 3
       26 GETTABLEKS                       R7 R1 K5 ["observeElapsedTime"]
       28 GETTABLEKS                       R8 R0 K6 ["ObserveWeight"]
       30 MOVE                             R9 R3
       31 SETLIST                          R6 R7 3 [1]
       33 CALL                             R4 2 0
       34 GETUPVAL                         R4 0
       35 GETTABLEKS                       R4 R4 K2 ["useMemo"]
       37 NEWCLOSURE                       R5 P2
       38 CAPTURE                          UPVAL U2
       39 CAPTURE                          VAL R1
       40 NEWTABLE                         R6 0 1
       42 GETTABLEKS                       R7 R1 K7 ["observeZoomRatio"]
       44 SETLIST                          R6 R7 1 [1]
       46 CALL                             R4 2 1
       47 GETUPVAL                         R5 4
       48 GETTABLEKS                       R5 R5 K8 ["useSignalBinding"]
       50 MOVE                             R6 R4
       51 CALL                             R5 1 1
       52 GETUPVAL                         R6 0
       53 GETTABLEKS                       R6 R6 K2 ["useMemo"]
       55 NEWCLOSURE                       R7 P3
       56 CAPTURE                          VAL R0
       57 NEWTABLE                         R8 0 1
       59 GETTABLEKS                       R9 R0 K9 ["Color3"]
       61 SETLIST                          R8 R9 1 [1]
       63 CALL                             R6 2 1
       64 NEWTABLE                         R7 0 0
       66 LOADN                            R10 1
       67 LOADN                            R8 2
       68 LOADN                            R9 1
       69 FORNPREP                         R8
       70 LOADK                            R11 K10 ["Dot%*"]
       71 MOVE                             R13 R10
       72 NAMECALL                         R11 R11 K11 ["format"]
       74 CALL                             R11 2 1
       75 GETUPVAL                         R12 0
       76 GETTABLEKS                       R12 R12 K12 ["createElement"]
       78 GETUPVAL                         R13 5
       79 DUPTABLE                         R14 K20 [{"ObserveStart", "ObserveFinish", "ObserveOffset", "PhaseShift", "Size", "ZIndex", "ImageStyle"}]
       80 GETTABLEKS                       R15 R0 K13 ["ObserveStart"]
       82 SETTABLEKS                       R15 R14 K13 ["ObserveStart"]
       84 GETTABLEKS                       R15 R0 K14 ["ObserveFinish"]
       86 SETTABLEKS                       R15 R14 K14 ["ObserveFinish"]
       88 SETTABLEKS                       R2 R14 K15 ["ObserveOffset"]
       90 SUBK                             R16 R10 K22 [1]
       91 DIVK                             R15 R16 K21 [2]
       92 SETTABLEKS                       R15 R14 K16 ["PhaseShift"]
       94 SETTABLEKS                       R5 R14 K17 ["Size"]
       96 GETTABLEKS                       R15 R0 K18 ["ZIndex"]
       98 SETTABLEKS                       R15 R14 K18 ["ZIndex"]
      100 SETTABLEKS                       R6 R14 K19 ["ImageStyle"]
      102 CALL                             R12 2 1
      103 SETTABLE                         R12 R7 R11
      104 FORNLOOP                         R8
      105 GETUPVAL                         R8 0
      106 GETTABLEKS                       R8 R8 K12 ["createElement"]
      108 GETUPVAL                         R9 0
      109 GETTABLEKS                       R9 R9 K23 ["Fragment"]
      111 LOADNIL                          R10
      112 MOVE                             R11 R7
      113 CALL                             R8 3 -1
      114 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["BezierCurveUtils"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Parent"]
       25 GETTABLEKS                       R4 R4 K10 ["Graphing"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Util"]
       32 GETTABLEKS                       R5 R5 K11 ["NoodleFlowUtils"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K8 ["Parent"]
       39 GETTABLEKS                       R6 R6 K12 ["React"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K8 ["Parent"]
       46 GETTABLEKS                       R7 R7 K13 ["Signals"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K8 ["Parent"]
       53 GETTABLEKS                       R8 R8 K14 ["SignalsReact"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K15 ["Components"]
       60 GETTABLEKS                       R9 R9 K16 ["ViewportRectContext"]
       62 CALL                             R8 1 1
       63 DUPCLOSURE                       R9 K17 [PROTO_4]
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R3
       66 CAPTURE                          VAL R8
       67 CAPTURE                          VAL R6
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R7
       70 CAPTURE                          VAL R2
       71 DUPCLOSURE                       R10 K18 [PROTO_12]
       72 CAPTURE                          VAL R5
       73 CAPTURE                          VAL R8
       74 CAPTURE                          VAL R6
       75 CAPTURE                          VAL R4
       76 CAPTURE                          VAL R7
       77 CAPTURE                          VAL R9
       78 RETURN                           R10 1
