PROTO_0:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R0
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 GETIMPORT                        R9 K2 [string.find]
        8 MOVE                             R10 R7
        9 LOADK                            R11 K3 ["^RBX_"]
       10 CALL                             R9 2 1
       11 JUMPIF                           R9 ; [+11]
       12 JUMPIFEQKNIL                     R2 ; [+4]
       14 GETTABLE                         R9 R2 R7
       15 JUMPIFEQKNIL                     R9 ; [+7]
       17 JUMPIFEQKNIL                     R1 ; [+4]
       19 GETTABLE                         R9 R1 R7
       20 JUMPIFEQ                         R9 R8 ; [+2]
       22 SETTABLE                         R8 R3 R7
       23 FORGLOOP                         R4 2 ; [-18]
       25 RETURN                           R3 1

PROTO_1:
        0 JUMPIFNOTEQ                      R0 R1 ; [+3]
        2 LOADB                            R2 1
        3 RETURN                           R2 1
        4 JUMPIFEQKNIL                     R0 ; [+3]
        6 JUMPIFNOTEQKNIL                  R1 ; [+3]
        8 LOADB                            R2 0
        9 RETURN                           R2 1
       10 MOVE                             R2 R0
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETIMPORT                        R7 K2 [string.find]
       16 MOVE                             R8 R5
       17 LOADK                            R9 K3 ["^RBX_"]
       18 CALL                             R7 2 1
       19 JUMPIF                           R7 ; [+5]
       20 GETTABLE                         R7 R1 R5
       21 JUMPIFEQ                         R7 R6 ; [+3]
       23 LOADB                            R7 0
       24 RETURN                           R7 1
       25 FORGLOOP                         R2 2 ; [-12]
       27 MOVE                             R2 R1
       28 LOADNIL                          R3
       29 LOADNIL                          R4
       30 FORGPREP                         R2
       31 GETIMPORT                        R7 K2 [string.find]
       33 MOVE                             R8 R5
       34 LOADK                            R9 K3 ["^RBX_"]
       35 CALL                             R7 2 1
       36 JUMPIF                           R7 ; [+5]
       37 GETTABLE                         R7 R0 R5
       38 JUMPIFNOTEQKNIL                  R7 ; [+3]
       40 LOADB                            R7 0
       41 RETURN                           R7 1
       42 FORGLOOP                         R2 1 ; [-12]
       44 LOADB                            R2 1
       45 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 2 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 SETTABLEKS                       R1 R0 K1 ["getParametersToApply"]
        6 DUPCLOSURE                       R1 K2 [PROTO_1]
        7 SETTABLEKS                       R1 R0 K3 ["areParametersEqual"]
        9 RETURN                           R0 1
