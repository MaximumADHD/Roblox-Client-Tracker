PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R7 R6 K0 ["observeState"]
        8 MOVE                             R8 R0
        9 CALL                             R7 1 1
       10 JUMPIFNOT                        R7 ; [+3]
       11 GETTABLEKS                       R8 R7 K1 ["Outputs"]
       13 JUMP                             ; [+1]
       14 LOADNIL                          R8
       15 FASTCALL1                        TYPE R8 ; [+3]
       16 MOVE                             R10 R8
       17 GETIMPORT                        R9 K3 [type]
       19 CALL                             R9 1 1
       20 JUMPIFNOTEQKS                    R9 K4 ["table"] ; [+5]
       22 GETTABLEKS                       R10 R6 K5 ["outputName"]
       24 GETTABLE                         R9 R8 R10
       25 SETTABLE                         R9 R1 R5
       26 FORGLOOP                         R2 2 ; [-21]
       28 RETURN                           R1 1

PROTO_1:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 JUMPIF                           R1 ; [+2]
        4 NEWTABLE                         R1 0 0
        6 MOVE                             R2 R1
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 JUMPIFNOT                        R6 ; [+20]
       11 GETTABLEKS                       R7 R6 K0 ["isValueNodeConnection"]
       13 JUMPIFNOT                        R7 ; [+17]
       14 GETTABLEKS                       R7 R6 K1 ["outputNodeId"]
       16 JUMPIFNOT                        R7 ; [+14]
       17 DUPTABLE                         R7 K4 [{"observeState", "outputName"}]
       18 GETUPVAL                         R8 1
       19 GETTABLEKS                       R8 R8 K5 ["observeNodeStateById"]
       21 GETTABLEKS                       R9 R6 K1 ["outputNodeId"]
       23 CALL                             R8 1 1
       24 SETTABLEKS                       R8 R7 K2 ["observeState"]
       26 GETTABLEKS                       R8 R6 K6 ["outputNodePinId"]
       28 SETTABLEKS                       R8 R7 K3 ["outputName"]
       30 SETTABLE                         R7 R0 R5
       31 FORGLOOP                         R2 2 ; [-22]
       33 GETUPVAL                         R2 2
       34 GETTABLEKS                       R2 R2 K7 ["Experimental"]
       36 GETTABLEKS                       R2 R2 K8 ["createComputed"]
       38 NEWCLOSURE                       R3 P0
       39 CAPTURE                          VAL R0
       40 CALL                             R2 1 -1
       41 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useMemo"]
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          VAL R0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U2
       14 NEWTABLE                         R4 0 2
       16 MOVE                             R5 R0
       17 GETTABLEKS                       R6 R1 K3 ["observeNodeStateById"]
       19 SETLIST                          R4 R5 2 [1]
       21 CALL                             R2 2 1
       22 GETUPVAL                         R3 3
       23 GETTABLEKS                       R3 R3 K4 ["useSignalState"]
       25 MOVE                             R4 R2
       26 CALL                             R3 1 -1
       27 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["GraphContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["NodeViewTypes"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Parent"]
       23 GETTABLEKS                       R4 R4 K10 ["React"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K9 ["Parent"]
       30 GETTABLEKS                       R5 R5 K11 ["Signals"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K9 ["Parent"]
       37 GETTABLEKS                       R6 R6 K12 ["SignalsReact"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETTABLEKS                       R7 R0 K9 ["Parent"]
       44 GETTABLEKS                       R7 R7 K13 ["SignalsUtils"]
       46 CALL                             R6 1 1
       47 DUPCLOSURE                       R7 K14 [PROTO_2]
       48 CAPTURE                          VAL R3
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R6
       51 CAPTURE                          VAL R5
       52 RETURN                           R7 1
