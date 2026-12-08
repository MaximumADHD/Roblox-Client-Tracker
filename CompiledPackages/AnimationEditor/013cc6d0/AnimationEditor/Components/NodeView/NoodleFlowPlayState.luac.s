PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setFlowMode"]
        3 GETUPVAL                         R2 1
        4 JUMPIFNOT                        R2 ; [+2]
        5 LOADK                            R1 K1 ["Playing"]
        6 JUMP                             ; [+9]
        7 GETUPVAL                         R2 2
        8 JUMPIF                           R2 ; [+2]
        9 LOADK                            R1 K2 ["Hidden"]
       10 JUMP                             ; [+5]
       11 GETUPVAL                         R2 3
       12 JUMPIFNOT                        R2 ; [+2]
       13 LOADK                            R1 K1 ["Playing"]
       14 JUMP                             ; [+1]
       15 LOADK                            R1 K3 ["Paused"]
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useContext"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Context"]
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["useContext"]
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K1 ["Context"]
       13 CALL                             R1 1 1
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K0 ["useContext"]
       17 GETUPVAL                         R3 3
       18 GETTABLEKS                       R3 R3 K2 ["ViewportRectContext"]
       20 GETTABLEKS                       R3 R3 K1 ["Context"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R1 K3 ["isPreviewRunning"]
       25 GETTABLEKS                       R4 R0 K4 ["isPreviewEnabled"]
       27 GETTABLEKS                       R5 R0 K5 ["isPlaying"]
       29 JUMPIFNOT                        R5 ; [+10]
       30 GETTABLEKS                       R6 R0 K6 ["isScrubbing"]
       32 NOT                              R5 R6
       33 JUMPIFNOT                        R5 ; [+6]
       34 GETTABLEKS                       R6 R0 K7 ["playbackSpeed"]
       36 JUMPIFNOTEQKN                    R6 K8 [0] ; [+2]
       38 LOADB                            R5 0 +1
       39 LOADB                            R5 1
       40 GETUPVAL                         R6 0
       41 GETTABLEKS                       R6 R6 K9 ["useEffect"]
       43 NEWCLOSURE                       R7 P0
       44 CAPTURE                          VAL R2
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R5
       48 NEWTABLE                         R8 0 4
       50 GETTABLEKS                       R9 R2 K10 ["setFlowMode"]
       52 MOVE                             R10 R3
       53 MOVE                             R11 R4
       54 MOVE                             R12 R5
       55 SETLIST                          R8 R9 4 [1]
       57 CALL                             R6 2 0
       58 LOADNIL                          R6
       59 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Contexts"]
       11 GETTABLEKS                       R2 R2 K7 ["GraphPlayedContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["NodeGraphing"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Contexts"]
       25 GETTABLEKS                       R4 R4 K10 ["PlayStateContext"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K8 ["Parent"]
       32 GETTABLEKS                       R5 R5 K11 ["React"]
       34 CALL                             R4 1 1
       35 DUPCLOSURE                       R5 K12 [PROTO_1]
       36 CAPTURE                          VAL R4
       37 CAPTURE                          VAL R3
       38 CAPTURE                          VAL R1
       39 CAPTURE                          VAL R2
       40 RETURN                           R5 1
