PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["JSONDecode"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 JUMPIFNOTEQKS                    R0 K0 [""] ; [+3]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          VAL R0
        9 FASTPCALL                        pcall 1 ; [+2]
       10 GETIMPORT                        R1 K2 [pcall]
       12 CALL                             R1 1 2
       13 JUMPIFNOT                        R1 ; [+8]
       14 FASTCALL1                        TYPEOF R2 ; [+3]
       15 MOVE                             R4 R2
       16 GETIMPORT                        R3 K4 [typeof]
       18 CALL                             R3 1 1
       19 JUMPIFNOTEQKS                    R3 K5 ["table"] ; [+2]
       21 RETURN                           R2 1
       22 LOADNIL                          R3
       23 RETURN                           R3 1

PROTO_2:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 JUMPIFNOTEQKS                    R0 K0 [""] ; [+3]
        4 LOADNIL                          R2
        5 JUMP                             ; [+18]
        6 NEWCLOSURE                       R4 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          VAL R0
        9 FASTPCALL                        pcall 1 ; [+2]
       10 GETIMPORT                        R3 K2 [pcall]
       12 CALL                             R3 1 2
       13 JUMPIFNOT                        R3 ; [+9]
       14 FASTCALL1                        TYPEOF R4 ; [+3]
       15 MOVE                             R6 R4
       16 GETIMPORT                        R5 K4 [typeof]
       18 CALL                             R5 1 1
       19 JUMPIFNOTEQKS                    R5 K5 ["table"] ; [+3]
       21 MOVE                             R2 R4
       22 JUMP                             ; [+1]
       23 LOADNIL                          R2
       24 JUMPIFEQKNIL                     R1 ; [+3]
       26 JUMPIFNOTEQKS                    R1 K0 [""] ; [+3]
       28 LOADNIL                          R3
       29 JUMP                             ; [+18]
       30 NEWCLOSURE                       R5 P0
       31 CAPTURE                          UPVAL U0
       32 CAPTURE                          VAL R1
       33 FASTPCALL                        pcall 1 ; [+2]
       34 GETIMPORT                        R4 K2 [pcall]
       36 CALL                             R4 1 2
       37 JUMPIFNOT                        R4 ; [+9]
       38 FASTCALL1                        TYPEOF R5 ; [+3]
       39 MOVE                             R7 R5
       40 GETIMPORT                        R6 K4 [typeof]
       42 CALL                             R6 1 1
       43 JUMPIFNOTEQKS                    R6 K5 ["table"] ; [+3]
       45 MOVE                             R3 R5
       46 JUMP                             ; [+1]
       47 LOADNIL                          R3
       48 JUMPIFEQKNIL                     R2 ; [+3]
       50 JUMPIFNOTEQKNIL                  R3 ; [+3]
       52 OR                               R4 R2 R3
       53 RETURN                           R4 1
       54 MOVE                             R4 R2
       55 LOADNIL                          R5
       56 LOADNIL                          R6
       57 FORGPREP                         R4
       58 SETTABLE                         R8 R3 R7
       59 FORGLOOP                         R4 2 ; [-2]
       61 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_1]
        8 CAPTURE                          VAL R0
        9 DUPCLOSURE                       R2 K5 [PROTO_2]
       10 CAPTURE                          VAL R0
       11 RETURN                           R2 1
