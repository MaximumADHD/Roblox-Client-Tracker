PROTO_0:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["new"]
        4 JUMPIFEQKNIL                     R1 ; [+11]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K0 ["new"]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["new"]
       12 JUMPIFEQ                         R1 R2 ; [+2]
       14 LOADB                            R0 0 +1
       15 LOADB                            R0 1
       16 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+15]
        2 FASTCALL1                        TYPEOF R1 ; [+3]
        3 MOVE                             R5 R1
        4 GETIMPORT                        R4 K1 [typeof]
        6 CALL                             R4 1 1
        7 JUMPIFEQKS                       R4 K2 ["table"] ; [+2]
        9 LOADB                            R3 0 +1
       10 LOADB                            R3 1
       11 FASTCALL2K                       ASSERT R3 K3 ; [+4]
       13 LOADK                            R4 K3 ["Received a non-table as the second argument for instanceof"]
       14 GETIMPORT                        R2 K5 [assert]
       16 CALL                             R2 2 0
       17 FASTCALL1                        TYPEOF R0 ; [+3]
       18 MOVE                             R3 R0
       19 GETIMPORT                        R2 K1 [typeof]
       21 CALL                             R2 1 1
       22 JUMPIFEQKS                       R2 K2 ["table"] ; [+4]
       24 LOADB                            R2 0
       25 CLOSEUPVALS                      R0
       26 RETURN                           R2 1
       27 NEWCLOSURE                       R3 P0
       28 CAPTURE                          VAL R1
       29 CAPTURE                          REF R0
       30 FASTPCALL                        pcall 1 ; [+2]
       31 GETIMPORT                        R2 K7 [pcall]
       33 CALL                             R2 1 2
       34 JUMPIFNOT                        R2 ; [+4]
       35 JUMPIFNOT                        R3 ; [+3]
       36 LOADB                            R4 1
       37 CLOSEUPVALS                      R0
       38 RETURN                           R4 1
       39 NEWTABLE                         R4 1 0
       41 LOADB                            R5 1
       42 SETTABLE                         R5 R4 R0
       43 JUMPIFNOT                        R0 ; [+42]
       44 FASTCALL1                        TYPEOF R0 ; [+3]
       45 MOVE                             R6 R0
       46 GETIMPORT                        R5 K1 [typeof]
       48 CALL                             R5 1 1
       49 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+36]
       51 FASTCALL1                        GETMETATABLE R0 ; [+3]
       52 MOVE                             R6 R0
       53 GETIMPORT                        R5 K9 [getmetatable]
       55 CALL                             R5 1 1
       56 MOVE                             R0 R5
       57 FASTCALL1                        TYPEOF R0 ; [+3]
       58 MOVE                             R6 R0
       59 GETIMPORT                        R5 K1 [typeof]
       61 CALL                             R5 1 1
       62 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+8]
       64 GETTABLEKS                       R0 R0 K10 ["__index"]
       66 JUMPIFNOTEQ                      R0 R1 ; [+4]
       68 LOADB                            R5 1
       69 CLOSEUPVALS                      R0
       70 RETURN                           R5 1
       71 FASTCALL1                        TYPEOF R0 ; [+3]
       72 MOVE                             R6 R0
       73 GETIMPORT                        R5 K1 [typeof]
       75 CALL                             R5 1 1
       76 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+8]
       78 GETTABLE                         R5 R4 R0
       79 JUMPIFNOT                        R5 ; [+3]
       80 LOADB                            R5 0
       81 CLOSEUPVALS                      R0
       82 RETURN                           R5 1
       83 LOADB                            R5 1
       84 SETTABLE                         R5 R4 R0
       85 JUMPBACK                         ; [-43]
       86 LOADB                            R5 0
       87 CLOSEUPVALS                      R0
       88 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [_G]
        3 GETTABLEKS                       R0 R0 K2 ["__DEV__"]
        5 DUPCLOSURE                       R1 K3 [PROTO_1]
        6 CAPTURE                          VAL R0
        7 RETURN                           R1 1
