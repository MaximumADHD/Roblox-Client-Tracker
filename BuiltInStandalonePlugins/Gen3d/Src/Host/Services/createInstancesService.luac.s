PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 SETTABLE                         R2 R1 R0
        3 GETUPVAL                         R2 1
        4 GETTABLE                         R1 R2 R0
        5 JUMPIFNOT                        R1 ; [+6]
        6 NAMECALL                         R2 R1 K0 ["Disconnect"]
        8 CALL                             R2 1 0
        9 GETUPVAL                         R2 1
       10 LOADNIL                          R3
       11 SETTABLE                         R3 R2 R0
       12 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 SETTABLE                         R2 R1 R0
        4 GETUPVAL                         R2 2
        5 GETTABLE                         R1 R2 R0
        6 JUMPIFNOT                        R1 ; [+6]
        7 NAMECALL                         R2 R1 K0 ["Disconnect"]
        9 CALL                             R2 1 0
       10 GETUPVAL                         R2 2
       11 LOADNIL                          R3
       12 SETTABLE                         R3 R2 R0
       13 RETURN                           R0 0

PROTO_2:
        0 LOADK                            R3 K0 ["RBX_Gen3dTextureTargetId"]
        1 NAMECALL                         R1 R0 K1 ["GetAttribute"]
        3 CALL                             R1 2 1
        4 FASTCALL1                        TYPEOF R1 ; [+3]
        5 MOVE                             R4 R1
        6 GETIMPORT                        R3 K3 [typeof]
        8 CALL                             R3 1 1
        9 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+5]
       11 JUMPIFEQKS                       R1 K5 [""] ; [+3]
       13 MOVE                             R2 R1
       14 JUMP                             ; [+3]
       15 NAMECALL                         R2 R0 K6 ["GetDebugId"]
       17 CALL                             R2 1 1
       18 GETUPVAL                         R4 0
       19 GETTABLE                         R3 R4 R2
       20 JUMPIFNOTEQ                      R3 R0 ; [+2]
       22 RETURN                           R2 1
       23 JUMPIFNOT                        R3 ; [+12]
       24 GETUPVAL                         R4 0
       25 LOADNIL                          R5
       26 SETTABLE                         R5 R4 R2
       27 GETUPVAL                         R5 1
       28 GETTABLE                         R4 R5 R2
       29 JUMPIFNOT                        R4 ; [+6]
       30 NAMECALL                         R5 R4 K7 ["Disconnect"]
       32 CALL                             R5 1 0
       33 GETUPVAL                         R5 1
       34 LOADNIL                          R6
       35 SETTABLE                         R6 R5 R2
       36 GETUPVAL                         R4 0
       37 SETTABLE                         R0 R4 R2
       38 GETUPVAL                         R4 1
       39 GETTABLEKS                       R5 R0 K8 ["Destroying"]
       41 NEWCLOSURE                       R7 P0
       42 CAPTURE                          VAL R2
       43 CAPTURE                          UPVAL U0
       44 CAPTURE                          UPVAL U1
       45 NAMECALL                         R5 R5 K9 ["Connect"]
       47 CALL                             R5 2 1
       48 SETTABLE                         R5 R4 R2
       49 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+24]
        3 GETTABLEKS                       R2 R1 K0 ["Parent"]
        5 JUMPIFNOTEQKNIL                  R2 ; [+21]
        7 LOADK                            R4 K1 ["Instance"]
        8 NAMECALL                         R2 R1 K2 ["IsA"]
       10 CALL                             R2 2 1
       11 JUMPIFNOTEQKB                    R2 FALSE ; [+15]
       13 GETUPVAL                         R2 0
       14 LOADNIL                          R3
       15 SETTABLE                         R3 R2 R0
       16 GETUPVAL                         R3 1
       17 GETTABLE                         R2 R3 R0
       18 JUMPIFNOT                        R2 ; [+6]
       19 NAMECALL                         R3 R2 K3 ["Disconnect"]
       21 CALL                             R3 1 0
       22 GETUPVAL                         R3 1
       23 LOADNIL                          R4
       24 SETTABLE                         R4 R3 R0
       25 LOADNIL                          R2
       26 RETURN                           R2 1
       27 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R5 1
        5 LOADNIL                          R6
        6 SETTABLE                         R6 R5 R3
        7 GETUPVAL                         R6 0
        8 GETTABLE                         R5 R6 R3
        9 JUMPIFNOT                        R5 ; [+6]
       10 NAMECALL                         R6 R5 K0 ["Disconnect"]
       12 CALL                             R6 1 0
       13 GETUPVAL                         R6 0
       14 LOADNIL                          R7
       15 SETTABLE                         R7 R6 R3
       16 FORGLOOP                         R0 1 ; [-13]
       18 RETURN                           R0 0

PROTO_6:
        0 NEWTABLE                         R0 0 0
        2 NEWTABLE                         R1 0 0
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R1
        7 NEWCLOSURE                       R3 P1
        8 CAPTURE                          VAL R0
        9 CAPTURE                          VAL R1
       10 DUPTABLE                         R4 K2 [{"getUniqueId", "getInstanceFromUniqueId"}]
       11 NEWCLOSURE                       R5 P2
       12 CAPTURE                          VAL R3
       13 SETTABLEKS                       R5 R4 K0 ["getUniqueId"]
       15 NEWCLOSURE                       R5 P3
       16 CAPTURE                          VAL R0
       17 CAPTURE                          VAL R1
       18 SETTABLEKS                       R5 R4 K1 ["getInstanceFromUniqueId"]
       20 NEWCLOSURE                       R5 P4
       21 CAPTURE                          VAL R1
       22 CAPTURE                          VAL R0
       23 MOVE                             R6 R4
       24 DUPTABLE                         R7 K5 [{"register", "destroy"}]
       25 SETTABLEKS                       R3 R7 K3 ["register"]
       27 SETTABLEKS                       R5 R7 K4 ["destroy"]
       29 RETURN                           R6 2

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_6]
        2 RETURN                           R0 1
