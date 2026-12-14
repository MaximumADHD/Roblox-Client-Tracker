PROTO_0:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 LOADNIL                          R2
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["observeDebugData"]
       10 MOVE                             R2 R0
       11 GETUPVAL                         R3 2
       12 CALL                             R1 2 -1
       13 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["switchMap"]
        3 GETTABLEKS                       R3 R0 K1 ["observeActiveDebugTargetIdentifier"]
        5 NEWCLOSURE                       R4 P0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          VAL R0
        8 CAPTURE                          VAL R1
        9 CALL                             R2 2 -1
       10 RETURN                           R2 -1

PROTO_2:
        0 JUMPIFNOT                        R0 ; [+9]
        1 GETTABLEKS                       R1 R0 K0 ["parent"]
        3 JUMPIFNOT                        R1 ; [+6]
        4 GETUPVAL                         R1 0
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R3 R0 K0 ["parent"]
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K1 ["of"]
       13 LOADNIL                          R2
       14 CALL                             R1 1 -1
       15 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIF                           R1 ; [+2]
        4 LOADNIL                          R2
        5 RETURN                           R2 1
        6 GETTABLEKS                       R2 R1 K0 ["children"]
        8 JUMPIF                           R2 ; [+2]
        9 LOADNIL                          R2
       10 RETURN                           R2 1
       11 GETTABLEKS                       R2 R1 K0 ["children"]
       13 LOADNIL                          R3
       14 LOADNIL                          R4
       15 FORGPREP                         R2
       16 GETTABLEKS                       R7 R6 K1 ["id"]
       18 GETUPVAL                         R8 1
       19 JUMPIFNOTEQ                      R7 R8 ; [+4]
       21 GETTABLEKS                       R7 R6 K2 ["weight"]
       23 RETURN                           R7 1
       24 FORGLOOP                         R2 2 ; [-9]
       26 LOADNIL                          R2
       27 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+7]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["of"]
        6 LOADNIL                          R1
        7 CALL                             R0 1 -1
        8 RETURN                           R0 -1
        9 GETUPVAL                         R1 2
       10 GETUPVAL                         R2 0
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K1 ["switchMap"]
       14 GETTABLEKS                       R4 R1 K2 ["observeActiveDebugTargetIdentifier"]
       16 NEWCLOSURE                       R5 P0
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R2
       20 CALL                             R3 2 1
       21 MOVE                             R0 R3
       22 GETUPVAL                         R1 1
       23 GETTABLEKS                       R1 R1 K1 ["switchMap"]
       25 MOVE                             R2 R0
       26 NEWCLOSURE                       R3 P1
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          UPVAL U2
       29 CAPTURE                          UPVAL U1
       30 CALL                             R1 2 1
       31 GETUPVAL                         R2 4
       32 GETTABLEKS                       R2 R2 K3 ["createComputed"]
       34 NEWCLOSURE                       R3 P2
       35 CAPTURE                          VAL R1
       36 CAPTURE                          UPVAL U0
       37 CALL                             R2 1 -1
       38 RETURN                           R2 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useMemo"]
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          VAL R0
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 NEWTABLE                         R4 0 3
       18 GETTABLEKS                       R5 R1 K3 ["observeDebugData"]
       20 GETTABLEKS                       R6 R1 K4 ["observeActiveDebugTargetIdentifier"]
       22 MOVE                             R7 R0
       23 SETLIST                          R4 R5 3 [1]
       25 CALL                             R2 2 -1
       26 RETURN                           R2 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETTABLEKS                       R2 R1 K0 ["children"]
        6 JUMPIF                           R2 ; [+2]
        7 LOADNIL                          R2
        8 RETURN                           R2 1
        9 GETTABLEKS                       R2 R1 K0 ["children"]
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETTABLEKS                       R7 R6 K1 ["pin"]
       16 GETUPVAL                         R8 1
       17 JUMPIFNOTEQ                      R7 R8 ; [+4]
       19 GETTABLEKS                       R7 R6 K2 ["weight"]
       21 RETURN                           R7 1
       22 FORGLOOP                         R2 2 ; [-9]
       24 LOADNIL                          R2
       25 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+7]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["of"]
        6 LOADNIL                          R1
        7 CALL                             R0 1 -1
        8 RETURN                           R0 -1
        9 GETUPVAL                         R1 2
       10 GETUPVAL                         R2 0
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K1 ["switchMap"]
       14 GETTABLEKS                       R4 R1 K2 ["observeActiveDebugTargetIdentifier"]
       16 NEWCLOSURE                       R5 P0
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R2
       20 CALL                             R3 2 1
       21 MOVE                             R0 R3
       22 GETUPVAL                         R1 3
       23 GETTABLEKS                       R1 R1 K3 ["createComputed"]
       25 NEWCLOSURE                       R2 P1
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U4
       28 CALL                             R1 1 -1
       29 RETURN                           R1 -1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useContext"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["Context"]
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["useMemo"]
       10 NEWCLOSURE                       R4 P0
       11 CAPTURE                          VAL R0
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          VAL R2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          VAL R1
       16 NEWTABLE                         R5 0 4
       18 GETTABLEKS                       R6 R2 K3 ["observeDebugData"]
       20 GETTABLEKS                       R7 R2 K4 ["observeActiveDebugTargetIdentifier"]
       22 MOVE                             R8 R0
       23 MOVE                             R9 R1
       24 SETLIST                          R5 R6 4 [1]
       26 CALL                             R3 2 -1
       27 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Contexts"]
       11 GETTABLEKS                       R2 R2 K7 ["GraphDebugDataContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Contexts"]
       18 GETTABLEKS                       R3 R3 K7 ["GraphDebugDataContext"]
       20 GETTABLEKS                       R3 R3 K8 ["GraphDebugDataUtils"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K9 ["Parent"]
       27 GETTABLEKS                       R4 R4 K10 ["NodeGraphing"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Parent"]
       34 GETTABLEKS                       R5 R5 K11 ["React"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K12 ["Util"]
       41 GETTABLEKS                       R6 R6 K13 ["Signals"]
       43 GETTABLEKS                       R6 R6 K14 ["Experimental"]
       45 GETTABLEKS                       R6 R6 K15 ["SignalExperimentalUtils"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K9 ["Parent"]
       52 GETTABLEKS                       R7 R7 K13 ["Signals"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K12 ["Util"]
       59 GETTABLEKS                       R8 R8 K13 ["Signals"]
       61 GETTABLEKS                       R8 R8 K16 ["SignalsInstanceUtils"]
       63 CALL                             R7 1 1
       64 NEWTABLE                         R8 2 0
       66 DUPCLOSURE                       R9 K17 [PROTO_1]
       67 CAPTURE                          VAL R7
       68 DUPCLOSURE                       R10 K18 [PROTO_5]
       69 CAPTURE                          VAL R4
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R7
       72 CAPTURE                          VAL R9
       73 CAPTURE                          VAL R5
       74 SETTABLEKS                       R10 R8 K19 ["useObserveNodeWeight"]
       76 DUPCLOSURE                       R10 K20 [PROTO_8]
       77 CAPTURE                          VAL R4
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R7
       80 CAPTURE                          VAL R5
       81 SETTABLEKS                       R10 R8 K21 ["useObserveInputWeight"]
       83 RETURN                           R8 1
