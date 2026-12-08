PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["PROFILE"]
        3 JUMPIFNOT                        R1 ; [+4]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["onStaticRead"]
        7 CALL                             R1 0 0
        8 MOVE                             R2 R0
        9 LOADB                            R3 0
       10 FASTPCALL                        pcall 2 ; [+2]
       11 GETIMPORT                        R1 K3 [pcall]
       13 CALL                             R1 2 2
       14 JUMPIF                           R1 ; [+6]
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K4 ["warn"]
       18 LOADK                            R4 K5 ["Blox: Error occurred while applying a static prop"]
       19 MOVE                             R5 R2
       20 CALL                             R3 2 0
       21 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Debug"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K4 [require]
       14 GETTABLEKS                       R3 R0 K6 ["monitor"]
       16 GETTABLEKS                       R3 R3 K7 ["Profiler"]
       18 CALL                             R2 1 1
       19 DUPCLOSURE                       R3 K8 [PROTO_0]
       20 CAPTURE                          VAL R1
       21 CAPTURE                          VAL R2
       22 RETURN                           R3 1
