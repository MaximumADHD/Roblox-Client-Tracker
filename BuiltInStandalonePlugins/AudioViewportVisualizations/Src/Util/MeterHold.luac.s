PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 SETTABLE                         R2 R1 R0
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 SETTABLE                         R2 R1 R0
        6 GETUPVAL                         R1 2
        7 LOADNIL                          R2
        8 SETTABLE                         R2 R1 R0
        9 GETUPVAL                         R1 3
       10 LOADNIL                          R2
       11 SETTABLE                         R2 R1 R0
       12 RETURN                           R0 0

PROTO_2:
        0 JUMPIFNOT                        R1 ; [+10]
        1 GETUPVAL                         R2 0
        2 SETTABLE                         R1 R2 R0
        3 LOADK                            R2 K0 [0.0001]
        4 JUMPIFNOTLT                      R2 R1 ; [+18]
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 2
        8 CALL                             R3 0 1
        9 SETTABLE                         R3 R2 R0
       10 RETURN                           R0 0
       11 GETUPVAL                         R2 0
       12 LOADNIL                          R3
       13 SETTABLE                         R3 R2 R0
       14 GETUPVAL                         R2 3
       15 LOADNIL                          R3
       16 SETTABLE                         R3 R2 R0
       17 GETUPVAL                         R2 4
       18 LOADNIL                          R3
       19 SETTABLE                         R3 R2 R0
       20 GETUPVAL                         R2 1
       21 LOADNIL                          R3
       22 SETTABLE                         R3 R2 R0
       23 RETURN                           R0 0

PROTO_3:
        0 JUMPIFEQKNIL                     R1 ; [+8]
        2 GETUPVAL                         R2 0
        3 SETTABLE                         R1 R2 R0
        4 GETUPVAL                         R2 1
        5 GETUPVAL                         R3 2
        6 CALL                             R3 0 1
        7 SETTABLE                         R3 R2 R0
        8 RETURN                           R1 1
        9 GETUPVAL                         R2 0
       10 LOADNIL                          R3
       11 SETTABLE                         R3 R2 R0
       12 GETUPVAL                         R2 1
       13 LOADNIL                          R3
       14 SETTABLE                         R3 R2 R0
       15 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLE                         R2 R3 R0
        4 JUMPIFEQKNIL                     R2 ; [+4]
        6 ORK                              R3 R1 K0 [0]
        7 JUMPIFNOTLE                      R2 R3 ; [+18]
        9 JUMPIFEQKNIL                     R1 ; [+8]
       11 GETUPVAL                         R4 1
       12 SETTABLE                         R1 R4 R0
       13 GETUPVAL                         R4 2
       14 GETUPVAL                         R5 3
       15 CALL                             R5 0 1
       16 SETTABLE                         R5 R4 R0
       17 JUMP                             ; [+6]
       18 GETUPVAL                         R4 1
       19 LOADNIL                          R5
       20 SETTABLE                         R5 R4 R0
       21 GETUPVAL                         R4 2
       22 LOADNIL                          R5
       23 SETTABLE                         R5 R4 R0
       24 MOVE                             R3 R1
       25 RETURN                           R3 1
       26 GETUPVAL                         R4 2
       27 GETTABLE                         R3 R4 R0
       28 JUMPIFNOT                        R3 ; [+9]
       29 GETUPVAL                         R5 3
       30 CALL                             R5 0 1
       31 SUB                              R4 R5 R3
       32 GETUPVAL                         R5 4
       33 GETTABLEKS                       R5 R5 K1 ["HANG_TIME"]
       35 JUMPIFNOTLT                      R4 R5 ; [+2]
       37 RETURN                           R2 1
       38 JUMPIFEQKNIL                     R1 ; [+8]
       40 GETUPVAL                         R5 1
       41 SETTABLE                         R1 R5 R0
       42 GETUPVAL                         R5 2
       43 GETUPVAL                         R6 3
       44 CALL                             R6 0 1
       45 SETTABLE                         R6 R5 R0
       46 JUMP                             ; [+6]
       47 GETUPVAL                         R5 1
       48 LOADNIL                          R6
       49 SETTABLE                         R6 R5 R0
       50 GETUPVAL                         R5 2
       51 LOADNIL                          R6
       52 SETTABLE                         R6 R5 R0
       53 MOVE                             R4 R1
       54 RETURN                           R4 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 LOADB                            R2 0
        3 JUMPIFEQKNIL                     R1 ; [+11]
        5 GETUPVAL                         R4 1
        6 CALL                             R4 0 1
        7 SUB                              R3 R4 R1
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K0 ["HANG_TIME"]
       11 JUMPIFLT                         R3 R4 ; [+2]
       13 LOADB                            R2 0 +1
       14 LOADB                            R2 1
       15 RETURN                           R2 1

PROTO_6:
        0 GETIMPORT                        R0 K2 [table.clear]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 0
        4 GETIMPORT                        R0 K2 [table.clear]
        6 GETUPVAL                         R1 1
        7 CALL                             R0 1 0
        8 GETIMPORT                        R0 K2 [table.clear]
       10 GETUPVAL                         R1 2
       11 CALL                             R0 1 0
       12 GETIMPORT                        R0 K2 [table.clear]
       14 GETUPVAL                         R1 3
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_7:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+2]
        2 GETIMPORT                        R1 K2 [os.clock]
        4 NEWTABLE                         R2 0 0
        6 NEWTABLE                         R3 0 0
        8 NEWTABLE                         R4 0 0
       10 NEWTABLE                         R5 0 0
       12 NEWCLOSURE                       R6 P0
       13 CAPTURE                          VAL R2
       14 NEWCLOSURE                       R7 P1
       15 CAPTURE                          VAL R2
       16 CAPTURE                          VAL R3
       17 CAPTURE                          VAL R4
       18 CAPTURE                          VAL R5
       19 NEWCLOSURE                       R8 P2
       20 CAPTURE                          VAL R2
       21 CAPTURE                          VAL R5
       22 CAPTURE                          VAL R1
       23 CAPTURE                          VAL R3
       24 CAPTURE                          VAL R4
       25 NEWCLOSURE                       R9 P3
       26 CAPTURE                          VAL R3
       27 CAPTURE                          VAL R4
       28 CAPTURE                          VAL R1
       29 NEWCLOSURE                       R10 P4
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R3
       32 CAPTURE                          VAL R4
       33 CAPTURE                          VAL R1
       34 CAPTURE                          UPVAL U0
       35 NEWCLOSURE                       R11 P5
       36 CAPTURE                          VAL R5
       37 CAPTURE                          VAL R1
       38 CAPTURE                          UPVAL U0
       39 NEWCLOSURE                       R12 P6
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R5
       44 DUPTABLE                         R13 K9 [{"get", "set", "heldVolume", "wasRecentlyAudible", "clear", "reset"}]
       45 SETTABLEKS                       R6 R13 K3 ["get"]
       47 SETTABLEKS                       R8 R13 K4 ["set"]
       49 SETTABLEKS                       R10 R13 K5 ["heldVolume"]
       51 SETTABLEKS                       R11 R13 K6 ["wasRecentlyAudible"]
       53 SETTABLEKS                       R7 R13 K7 ["clear"]
       55 SETTABLEKS                       R12 R13 K8 ["reset"]
       57 RETURN                           R13 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 2 0
        3 LOADK                            R1 K0 [0.5]
        4 SETTABLEKS                       R1 R0 K1 ["HANG_TIME"]
        6 DUPCLOSURE                       R1 K2 [PROTO_7]
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R1 R0 K3 ["create"]
       10 RETURN                           R0 1
