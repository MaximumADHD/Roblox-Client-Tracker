PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R0 K2 [task.spawn]
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["Checked"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["BindToChangedAsync"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R1 2
        6 JUMPIFNOT                        R1 ; [+1]
        7 RETURN                           R0 0
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          UPVAL U4
       10 NAMECALL                         R1 R0 K1 ["Connect"]
       12 CALL                             R1 2 1
       13 SETUPVAL                         R1 3
       14 GETUPVAL                         R2 0
       15 NEWTABLE                         R4 0 1
       17 GETUPVAL                         R5 1
       18 SETLIST                          R4 R5 1 [1]
       20 NAMECALL                         R2 R2 K2 ["GetAsync"]
       22 CALL                             R2 2 1
       23 GETTABLEN                        R1 R2 1
       24 GETUPVAL                         R2 2
       25 JUMPIFNOT                        R2 ; [+1]
       26 RETURN                           R0 0
       27 LOADB                            R2 0
       28 JUMPIFEQKNIL                     R1 ; [+3]
       30 GETTABLEKS                       R2 R1 K3 ["Checked"]
       32 GETUPVAL                         R3 4
       33 MOVE                             R4 R2
       34 CALL                             R3 1 0
       35 GETUPVAL                         R3 5
       36 GETTABLEKS                       R3 R3 K4 ["Enabled"]
       38 JUMPIFNOT                        R3 ; [+3]
       39 JUMPIF                           R2 ; [+2]
       40 GETUPVAL                         R3 6
       41 CALL                             R3 0 0
       42 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Disconnect"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_5:
        0 LOADB                            R0 0
        1 LOADNIL                          R1
        2 GETIMPORT                        R2 K2 [task.spawn]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          REF R0
        8 CAPTURE                          REF R1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CALL                             R2 1 0
       13 NEWCLOSURE                       R2 P1
       14 CAPTURE                          REF R0
       15 CAPTURE                          REF R1
       16 CLOSEUPVALS                      R0
       17 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["BindToClose"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Enabled"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["current"]
        6 JUMPIFEQ                         R0 R1 ; [+3]
        8 GETUPVAL                         R0 2
        9 CALL                             R0 0 0
       10 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Enabled"]
        2 NAMECALL                         R0 R0 K1 ["GetPropertyChangedSignal"]
        4 CALL                             R0 2 1
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          UPVAL U2
        9 NAMECALL                         R0 R0 K2 ["Connect"]
       11 CALL                             R0 2 1
       12 NEWCLOSURE                       R1 P1
       13 CAPTURE                          VAL R0
       14 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 SETTABLEKS                       R1 R0 K1 ["Enabled"]
        8 GETUPVAL                         R0 0
        9 LOADB                            R1 1
       10 SETTABLEKS                       R1 R0 K0 ["current"]
       12 RETURN                           R0 0

PROTO_11:
        0 LOADK                            R5 K0 ["Actions"]
        1 NAMECALL                         R3 R0 K1 ["GetPluginComponent"]
        3 CALL                             R3 2 1
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K2 ["useState"]
        7 LOADB                            R5 0
        8 CALL                             R4 1 2
        9 GETUPVAL                         R6 0
       10 GETTABLEKS                       R6 R6 K3 ["useRef"]
       12 MOVE                             R7 R4
       13 CALL                             R6 1 1
       14 SETTABLEKS                       R4 R6 K4 ["current"]
       16 GETUPVAL                         R7 0
       17 GETTABLEKS                       R7 R7 K5 ["useCallback"]
       19 NEWCLOSURE                       R8 P0
       20 CAPTURE                          VAL R3
       21 CAPTURE                          VAL R2
       22 NEWTABLE                         R9 0 1
       24 MOVE                             R10 R2
       25 SETLIST                          R9 R10 1 [1]
       27 CALL                             R7 2 1
       28 GETUPVAL                         R8 0
       29 GETTABLEKS                       R8 R8 K6 ["useEffect"]
       31 NEWCLOSURE                       R9 P1
       32 CAPTURE                          VAL R3
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R1
       36 CAPTURE                          VAL R7
       37 NEWTABLE                         R10 0 3
       39 MOVE                             R11 R2
       40 MOVE                             R12 R1
       41 MOVE                             R13 R7
       42 SETLIST                          R10 R11 3 [1]
       44 CALL                             R8 2 0
       45 GETUPVAL                         R8 0
       46 GETTABLEKS                       R8 R8 K6 ["useEffect"]
       48 NEWCLOSURE                       R9 P2
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R7
       51 NEWTABLE                         R10 0 2
       53 MOVE                             R11 R1
       54 MOVE                             R12 R7
       55 SETLIST                          R10 R11 2 [1]
       57 CALL                             R8 2 0
       58 GETUPVAL                         R8 0
       59 GETTABLEKS                       R8 R8 K6 ["useEffect"]
       61 NEWCLOSURE                       R9 P3
       62 CAPTURE                          VAL R1
       63 CAPTURE                          VAL R6
       64 CAPTURE                          VAL R7
       65 NEWTABLE                         R10 0 2
       67 MOVE                             R11 R1
       68 MOVE                             R12 R7
       69 SETLIST                          R10 R11 2 [1]
       71 CALL                             R8 2 0
       72 GETUPVAL                         R8 0
       73 GETTABLEKS                       R8 R8 K3 ["useRef"]
       75 LOADB                            R9 0
       76 CALL                             R8 1 1
       77 GETUPVAL                         R9 0
       78 GETTABLEKS                       R9 R9 K6 ["useEffect"]
       80 NEWCLOSURE                       R10 P4
       81 CAPTURE                          VAL R8
       82 CAPTURE                          VAL R1
       83 CAPTURE                          VAL R4
       84 NEWTABLE                         R11 0 2
       86 MOVE                             R12 R1
       87 MOVE                             R13 R4
       88 SETLIST                          R11 R12 2 [1]
       90 CALL                             R9 2 0
       91 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K8 [PROTO_11]
       15 CAPTURE                          VAL R1
       16 RETURN                           R2 1
