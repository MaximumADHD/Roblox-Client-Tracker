PROTO_0:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+2]
        7 RETURN                           R0 1
        8 NEWTABLE                         R1 0 0
       10 MOVE                             R2 R0
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETUPVAL                         R7 0
       15 MOVE                             R8 R6
       16 CALL                             R7 1 1
       17 SETTABLE                         R7 R1 R5
       18 FORGLOOP                         R2 2 ; [-5]
       20 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 FASTPCALL                        pcall 2 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 2 2
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R3 3
        8 JUMPIFEQ                         R2 R3 ; [+2]
       10 RETURN                           R0 0
       11 LOADB                            R2 0
       12 SETUPVAL                         R2 4
       13 JUMPIFNOT                        R0 ; [+8]
       14 FASTCALL1                        TYPE R1 ; [+3]
       15 MOVE                             R3 R1
       16 GETIMPORT                        R2 K3 [type]
       18 CALL                             R2 1 1
       19 JUMPIFNOTEQKS                    R2 K4 ["table"] ; [+2]
       21 SETUPVAL                         R1 5
       22 RETURN                           R0 0

PROTO_2:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["number"] ; [+4]
        7 LOADN                            R1 0
        8 JUMPIFNOTLE                      R0 R1 ; [+2]
       10 RETURN                           R0 0
       11 GETUPVAL                         R1 0
       12 JUMPIFNOTEQ                      R1 R0 ; [+7]
       14 GETUPVAL                         R1 1
       15 JUMPIF                           R1 ; [+3]
       16 GETUPVAL                         R1 2
       17 JUMPIFEQKNIL                     R1 ; [+2]
       19 RETURN                           R0 0
       20 GETUPVAL                         R1 3
       21 ADDK                             R1 R1 K3 [1]
       22 SETUPVAL                         R1 3
       23 GETUPVAL                         R1 3
       24 SETUPVAL                         R0 0
       25 LOADNIL                          R2
       26 SETUPVAL                         R2 2
       27 LOADB                            R2 1
       28 SETUPVAL                         R2 1
       29 GETUPVAL                         R2 4
       30 NEWCLOSURE                       R3 P0
       31 CAPTURE                          UPVAL U5
       32 CAPTURE                          VAL R0
       33 CAPTURE                          UPVAL U3
       34 CAPTURE                          VAL R1
       35 CAPTURE                          UPVAL U1
       36 CAPTURE                          UPVAL U2
       37 CALL                             R2 1 0
       38 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQ                      R2 R0 ; [+8]
        3 GETUPVAL                         R2 1
        4 JUMPIFEQKNIL                     R2 ; [+5]
        6 GETUPVAL                         R1 2
        7 GETUPVAL                         R2 1
        8 CALL                             R1 1 1
        9 RETURN                           R1 1
       10 LOADNIL                          R1
       11 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQ                      R2 R0 ; [+3]
        3 GETUPVAL                         R1 1
        4 RETURN                           R1 1
        5 LOADNIL                          R1
        6 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQ                         R1 R0 ; [+3]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 GETUPVAL                         R1 1
        6 ADDK                             R1 R1 K0 [1]
        7 SETUPVAL                         R1 1
        8 LOADB                            R1 0
        9 SETUPVAL                         R1 2
       10 GETUPVAL                         R1 1
       11 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOTEQ                      R3 R0 ; [+4]
        3 GETUPVAL                         R3 1
        4 JUMPIFEQ                         R3 R2 ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R3 1
        8 ADDK                             R3 R3 K0 [1]
        9 SETUPVAL                         R3 1
       10 LOADB                            R3 0
       11 SETUPVAL                         R3 2
       12 SETUPVAL                         R1 3
       13 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQ                         R1 R0 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 1
        5 ADDK                             R1 R1 K0 [1]
        6 SETUPVAL                         R1 1
        7 LOADB                            R1 0
        8 SETUPVAL                         R1 2
        9 LOADNIL                          R1
       10 SETUPVAL                         R1 3
       11 RETURN                           R0 0

PROTO_8:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 GETIMPORT                        R2 K2 [task.spawn]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 LOADB                            R5 0
        7 LOADN                            R6 0
        8 NEWCLOSURE                       R7 P0
        9 CAPTURE                          REF R3
       10 CAPTURE                          REF R5
       11 CAPTURE                          REF R4
       12 CAPTURE                          REF R6
       13 CAPTURE                          VAL R2
       14 CAPTURE                          VAL R0
       15 NEWCLOSURE                       R8 P1
       16 CAPTURE                          REF R3
       17 CAPTURE                          REF R4
       18 CAPTURE                          UPVAL U0
       19 NEWCLOSURE                       R9 P2
       20 CAPTURE                          REF R3
       21 CAPTURE                          REF R6
       22 NEWCLOSURE                       R10 P3
       23 CAPTURE                          REF R3
       24 CAPTURE                          REF R6
       25 CAPTURE                          REF R5
       26 NEWCLOSURE                       R11 P4
       27 CAPTURE                          REF R3
       28 CAPTURE                          REF R6
       29 CAPTURE                          REF R5
       30 CAPTURE                          REF R4
       31 NEWCLOSURE                       R12 P5
       32 CAPTURE                          REF R3
       33 CAPTURE                          REF R6
       34 CAPTURE                          REF R5
       35 CAPTURE                          REF R4
       36 DUPTABLE                         R13 K9 [{"start", "get", "version", "beginRefresh", "publish", "invalidate"}]
       37 SETTABLEKS                       R7 R13 K3 ["start"]
       39 SETTABLEKS                       R8 R13 K4 ["get"]
       41 SETTABLEKS                       R9 R13 K5 ["version"]
       43 SETTABLEKS                       R10 R13 K6 ["beginRefresh"]
       45 SETTABLEKS                       R11 R13 K7 ["publish"]
       47 SETTABLEKS                       R12 R13 K8 ["invalidate"]
       49 CLOSEUPVALS                      R3
       50 RETURN                           R13 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 CAPTURE                          VAL R0
        3 DUPCLOSURE                       R1 K1 [PROTO_8]
        4 CAPTURE                          VAL R0
        5 RETURN                           R1 1
