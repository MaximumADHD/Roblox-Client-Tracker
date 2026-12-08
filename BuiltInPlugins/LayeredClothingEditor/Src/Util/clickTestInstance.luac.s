PROTO_0:
        0 LOADN                            R4 1
        1 ORK                              R2 R1 K0 [1]
        2 LOADN                            R3 1
        3 FORNPREP                         R2
        4 GETUPVAL                         R5 0
        5 GETTABLEKS                       R5 R5 K1 ["clickElement"]
        7 MOVE                             R6 R0
        8 CALL                             R5 1 0
        9 FORNLOOP                         R2
       10 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Dev"]
       15 GETTABLEKS                       R2 R2 K7 ["StudioTestingUtils"]
       17 CALL                             R1 1 1
       18 DUPCLOSURE                       R2 K8 [PROTO_0]
       19 CAPTURE                          VAL R1
       20 RETURN                           R2 1
