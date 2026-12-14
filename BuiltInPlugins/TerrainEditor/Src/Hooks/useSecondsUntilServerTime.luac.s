PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["getServerTimeNow"]
        3 CALL                             R3 0 1
        4 SUB                              R2 R0 R3
        5 FASTCALL1                        MATH_CEIL R2 ; [+2]
        6 GETIMPORT                        R1 K3 [math.ceil]
        8 CALL                             R1 1 1
        9 LOADN                            R3 0
       10 JUMPIFNOTLT                      R3 R1 ; [+3]
       12 MOVE                             R2 R1
       13 RETURN                           R2 1
       14 LOADN                            R2 0
       15 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+23]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R2 2
        4 GETUPVAL                         R5 3
        5 GETTABLEKS                       R5 R5 K0 ["getServerTimeNow"]
        7 CALL                             R5 0 1
        8 SUB                              R4 R2 R5
        9 FASTCALL1                        MATH_CEIL R4 ; [+2]
       10 GETIMPORT                        R3 K3 [math.ceil]
       12 CALL                             R3 1 1
       13 LOADN                            R4 0
       14 JUMPIFNOTLT                      R4 R3 ; [+3]
       16 MOVE                             R1 R3
       17 JUMP                             ; [+1]
       18 LOADN                            R1 0
       19 CALL                             R0 1 0
       20 GETIMPORT                        R0 K6 [task.wait]
       22 LOADK                            R1 K7 [0.25]
       23 CALL                             R0 1 0
       24 JUMPBACK                         ; [-25]
       25 RETURN                           R0 0

PROTO_2:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+6]
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 RETURN                           R0 1
        8 LOADB                            R0 1
        9 GETIMPORT                        R1 K2 [task.spawn]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          REF R0
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U2
       16 CALL                             R1 1 0
       17 NEWCLOSURE                       R1 P1
       18 CAPTURE                          REF R0
       19 CLOSEUPVALS                      R0
       20 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 JUMPIFNOT                        R0 ; [+16]
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K1 ["getServerTimeNow"]
        7 CALL                             R5 0 1
        8 SUB                              R4 R0 R5
        9 FASTCALL1                        MATH_CEIL R4 ; [+2]
       10 GETIMPORT                        R3 K4 [math.ceil]
       12 CALL                             R3 1 1
       13 LOADN                            R4 0
       14 JUMPIFNOTLT                      R4 R3 ; [+3]
       16 MOVE                             R2 R3
       17 JUMP                             ; [+3]
       18 LOADN                            R2 0
       19 JUMP                             ; [+1]
       20 LOADNIL                          R2
       21 CALL                             R1 1 2
       22 GETUPVAL                         R3 0
       23 GETTABLEKS                       R3 R3 K5 ["useEffect"]
       25 NEWCLOSURE                       R4 P0
       26 CAPTURE                          VAL R0
       27 CAPTURE                          VAL R2
       28 CAPTURE                          UPVAL U1
       29 NEWTABLE                         R5 0 1
       31 MOVE                             R6 R0
       32 SETLIST                          R5 R6 1 [1]
       34 CALL                             R3 2 0
       35 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["ExpandedTerrainRestart"]
       22 CALL                             R2 1 1
       23 DUPCLOSURE                       R3 K11 [PROTO_0]
       24 CAPTURE                          VAL R2
       25 DUPCLOSURE                       R4 K12 [PROTO_4]
       26 CAPTURE                          VAL R1
       27 CAPTURE                          VAL R2
       28 RETURN                           R4 1
