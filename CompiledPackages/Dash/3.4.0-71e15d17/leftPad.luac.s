PROTO_0:
        0 ORK                              R3 R2 K0 [" "]
        1 NAMECALL                         R5 R0 K1 ["len"]
        3 CALL                             R5 1 1
        4 SUB                              R4 R1 R5
        5 NAMECALL                         R6 R3 K1 ["len"]
        7 CALL                             R6 1 1
        8 MOD                              R5 R4 R6
        9 SUB                              R7 R4 R5
       10 NAMECALL                         R8 R3 K1 ["len"]
       12 CALL                             R8 1 1
       13 DIV                              R6 R7 R8
       14 GETIMPORT                        R8 K4 [string.rep]
       16 ORK                              R9 R3 K0 [" "]
       17 MOVE                             R10 R6
       18 CALL                             R8 2 1
       19 LOADN                            R11 1
       20 MOVE                             R12 R5
       21 NAMECALL                         R9 R3 K5 ["sub"]
       23 CALL                             R9 3 1
       24 MOVE                             R10 R0
       25 CONCAT                           R7 R8 R10
       26 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 RETURN                           R0 1
