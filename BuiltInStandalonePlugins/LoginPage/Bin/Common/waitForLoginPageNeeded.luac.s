PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 NAMECALL                         R0 R0 K0 ["Disconnect"]
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 2
       10 NAMECALL                         R0 R0 K0 ["Disconnect"]
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 3
       14 GETTABLEKS                       R0 R0 K1 ["onLoginPageNeeded"]
       16 CALL                             R0 0 0
       17 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["IsLoggedIn"]
        3 JUMPIF                           R0 ; [+17]
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+1]
        6 RETURN                           R0 0
        7 LOADB                            R0 1
        8 SETUPVAL                         R0 1
        9 GETUPVAL                         R0 2
       10 NAMECALL                         R0 R0 K1 ["Disconnect"]
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 3
       14 NAMECALL                         R0 R0 K1 ["Disconnect"]
       16 CALL                             R0 1 0
       17 GETUPVAL                         R0 4
       18 GETTABLEKS                       R0 R0 K2 ["onLoginPageNeeded"]
       20 CALL                             R0 0 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["HasLoginPageBeenRequestedAsync"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+17]
        5 GETUPVAL                         R1 1
        6 JUMPIFNOT                        R1 ; [+1]
        7 RETURN                           R0 0
        8 LOADB                            R1 1
        9 SETUPVAL                         R1 1
       10 GETUPVAL                         R1 2
       11 NAMECALL                         R1 R1 K1 ["Disconnect"]
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 3
       15 NAMECALL                         R1 R1 K1 ["Disconnect"]
       17 CALL                             R1 1 0
       18 GETUPVAL                         R1 4
       19 GETTABLEKS                       R1 R1 K2 ["onLoginPageNeeded"]
       21 CALL                             R1 0 0
       22 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["loginPluginBridge"]
        2 GETTABLEKS                       R2 R0 K1 ["studioUserService"]
        4 LOADB                            R3 0
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 NEWCLOSURE                       R6 P0
        8 CAPTURE                          REF R3
        9 CAPTURE                          REF R4
       10 CAPTURE                          REF R5
       11 CAPTURE                          VAL R0
       12 NEWCLOSURE                       R7 P1
       13 CAPTURE                          VAL R2
       14 CAPTURE                          REF R3
       15 CAPTURE                          REF R4
       16 CAPTURE                          REF R5
       17 CAPTURE                          VAL R0
       18 GETTABLEKS                       R8 R1 K2 ["LoginPageRequested"]
       20 MOVE                             R11 R6
       21 NAMECALL                         R9 R8 K3 ["Connect"]
       23 CALL                             R9 2 1
       24 MOVE                             R4 R9
       25 LOADK                            R11 K4 ["IsLoggedIn"]
       26 NAMECALL                         R9 R2 K5 ["GetPropertyChangedSignal"]
       28 CALL                             R9 2 1
       29 MOVE                             R12 R7
       30 NAMECALL                         R10 R9 K3 ["Connect"]
       32 CALL                             R10 2 1
       33 MOVE                             R5 R10
       34 GETTABLEKS                       R10 R0 K6 ["requestTimeoutSeconds"]
       36 LOADN                            R11 0
       37 JUMPIFNOTLT                      R11 R10 ; [+7]
       39 GETIMPORT                        R10 K9 [task.delay]
       41 GETTABLEKS                       R11 R0 K6 ["requestTimeoutSeconds"]
       43 MOVE                             R12 R7
       44 CALL                             R10 2 0
       45 GETIMPORT                        R10 K11 [task.spawn]
       47 NEWCLOSURE                       R11 P2
       48 CAPTURE                          VAL R1
       49 CAPTURE                          REF R3
       50 CAPTURE                          REF R4
       51 CAPTURE                          REF R5
       52 CAPTURE                          VAL R0
       53 CALL                             R10 1 0
       54 CLOSEUPVALS                      R3
       55 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_3]
        2 RETURN                           R0 1
