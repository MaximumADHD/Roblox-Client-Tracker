PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["effects"]
        2 GETTABLEKS                       R3 R0 K1 ["effectsDirty"]
        4 JUMPIFNOT                        R2 ; [+1]
        5 JUMPIF                           R3 ; [+1]
        6 RETURN                           R0 0
        7 GETTABLE                         R4 R3 R1
        8 JUMPIF                           R4 ; [+1]
        9 RETURN                           R0 0
       10 FASTCALL1                        MATH_ABS R4 ; [+3]
       11 MOVE                             R6 R4
       12 GETIMPORT                        R5 K4 [math.abs]
       14 CALL                             R5 1 1
       15 LOADNIL                          R6
       16 SETTABLE                         R6 R2 R5
       17 LOADNIL                          R5
       18 SETTABLE                         R5 R3 R1
       19 GETTABLEKS                       R5 R0 K5 ["effectNames"]
       21 JUMPIFNOT                        R5 ; [+2]
       22 LOADNIL                          R6
       23 SETTABLE                         R6 R5 R1
       24 LOADB                            R6 1
       25 SETTABLEKS                       R6 R0 K6 ["needsCompaction"]
       27 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["needsCompaction"]
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 GETTABLEKS                       R1 R0 K1 ["effects"]
        6 GETTABLEKS                       R2 R0 K2 ["effectsDirty"]
        8 LOADN                            R3 1
        9 GETTABLEKS                       R5 R0 K4 ["effectCount"]
       11 ORK                              R4 R5 K3 [0]
       12 LOADN                            R7 1
       13 MOVE                             R5 R4
       14 LOADN                            R6 1
       15 FORNPREP                         R5
       16 GETTABLE                         R8 R1 R7
       17 JUMPIFNOT                        R8 ; [+10]
       18 SETTABLE                         R8 R1 R3
       19 GETTABLE                         R9 R2 R8
       20 LOADN                            R11 0
       21 JUMPIFNOTLT                      R11 R9 ; [+3]
       23 MOVE                             R10 R3
       24 JUMP                             ; [+1]
       25 MINUS                            R10 R3
       26 SETTABLE                         R10 R2 R8
       27 ADDK                             R3 R3 K5 [1]
       28 FORNLOOP                         R5
       29 MOVE                             R7 R3
       30 MOVE                             R5 R4
       31 LOADN                            R6 1
       32 FORNPREP                         R5
       33 LOADNIL                          R8
       34 SETTABLE                         R8 R1 R7
       35 FORNLOOP                         R5
       36 SUBK                             R5 R3 K5 [1]
       37 SETTABLEKS                       R5 R0 K4 ["effectCount"]
       39 LOADB                            R5 0
       40 SETTABLEKS                       R5 R0 K0 ["needsCompaction"]
       42 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 DUPCLOSURE                       R1 K1 [PROTO_1]
        3 DUPTABLE                         R2 K4 [{"remove", "compact"}]
        4 SETTABLEKS                       R0 R2 K2 ["remove"]
        6 SETTABLEKS                       R1 R2 K3 ["compact"]
        8 RETURN                           R2 1
