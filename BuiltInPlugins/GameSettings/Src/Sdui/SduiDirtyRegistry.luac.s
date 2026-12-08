PROTO_0:
        0 JUMPIFNOT                        R1 ; [+4]
        1 GETUPVAL                         R2 0
        2 LOADB                            R3 1
        3 SETTABLE                         R3 R2 R0
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 0
        6 LOADNIL                          R3
        7 SETTABLE                         R3 R2 R0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 JUMPIFEQ                         R4 R0 ; [+3]
        6 LOADB                            R6 1
        7 RETURN                           R6 1
        8 FORGLOOP                         R1 1 ; [-5]
       10 LOADB                            R1 0
       11 RETURN                           R1 1

PROTO_2:
        0 GETIMPORT                        R0 K2 [table.clear]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 0 0
        3 NEWTABLE                         R1 4 0
        5 DUPCLOSURE                       R2 K0 [PROTO_0]
        6 CAPTURE                          VAL R0
        7 SETTABLEKS                       R2 R1 K1 ["set"]
        9 DUPCLOSURE                       R2 K2 [PROTO_1]
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R2 R1 K3 ["hasDirty"]
       13 DUPCLOSURE                       R2 K4 [PROTO_2]
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R2 R1 K5 ["clear"]
       17 RETURN                           R1 1
