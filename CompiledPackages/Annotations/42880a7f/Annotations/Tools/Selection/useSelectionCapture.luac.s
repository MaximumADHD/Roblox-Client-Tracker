PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["select"]
        2 CALL                             R1 1 1
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 2
       11 LOADK                            R2 K1 ["selection"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKS                       R0 K0 ["select"] ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["activate"]
        8 GETUPVAL                         R1 2
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R0 R0 K2 ["subscribe"]
       13 NEWCLOSURE                       R1 P0
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 GETUPVAL                         R2 6
       18 CALL                             R0 2 -1
       19 RETURN                           R0 -1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["plugin"]
        2 GETTABLEKS                       R2 R0 K1 ["activeTool"]
        4 GETTABLEKS                       R3 R0 K2 ["isToolActive"]
        6 GETTABLEKS                       R4 R0 K3 ["onCaptureChanged"]
        8 GETTABLEKS                       R5 R0 K4 ["onCaptureRemoved"]
       10 GETTABLEKS                       R6 R0 K5 ["getNoteSelection"]
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R7 R7 K6 ["useEffect"]
       15 NEWCLOSURE                       R8 P0
       16 CAPTURE                          VAL R2
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R3
       20 CAPTURE                          VAL R4
       21 CAPTURE                          VAL R5
       22 CAPTURE                          VAL R6
       23 NEWTABLE                         R9 0 6
       25 MOVE                             R10 R1
       26 MOVE                             R11 R2
       27 MOVE                             R12 R3
       28 MOVE                             R13 R6
       29 MOVE                             R14 R4
       30 MOVE                             R15 R5
       31 SETLIST                          R9 R10 6 [1]
       33 CALL                             R7 2 0
       34 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Tools"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Adapters"]
       25 GETTABLEKS                       R4 R4 K11 ["Studio"]
       27 GETTABLEKS                       R4 R4 K12 ["Selection"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K13 [PROTO_2]
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R3
       33 RETURN                           R4 1
