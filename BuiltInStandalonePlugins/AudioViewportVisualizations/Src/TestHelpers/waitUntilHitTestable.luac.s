PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 DIVK                             R3 R4 K1 [2]
        5 ADD                              R1 R2 R3
        6 LOADB                            R2 0
        7 GETTABLEKS                       R3 R0 K2 ["AbsoluteSize"]
        9 GETTABLEKS                       R3 R3 K3 ["X"]
       11 LOADN                            R4 0
       12 JUMPIFNOTLT                      R4 R3 ; [+17]
       14 GETIMPORT                        R3 K6 [table.find]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R6 R1 K3 ["X"]
       19 GETTABLEKS                       R7 R1 K7 ["Y"]
       21 NAMECALL                         R4 R4 K8 ["GetGuiObjectsAtPosition"]
       23 CALL                             R4 3 1
       24 MOVE                             R5 R0
       25 CALL                             R3 2 1
       26 JUMPIFNOTEQKNIL                  R3 ; [+2]
       28 LOADB                            R2 0 +1
       29 LOADB                            R2 1
       30 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R1 K0 ["AbsolutePosition"]
        3 GETTABLEKS                       R5 R1 K2 ["AbsoluteSize"]
        5 DIVK                             R4 R5 K1 [2]
        6 ADD                              R2 R3 R4
        7 LOADB                            R0 0
        8 GETTABLEKS                       R3 R1 K2 ["AbsoluteSize"]
       10 GETTABLEKS                       R3 R3 K3 ["X"]
       12 LOADN                            R4 0
       13 JUMPIFNOTLT                      R4 R3 ; [+17]
       15 GETIMPORT                        R3 K6 [table.find]
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R6 R2 K3 ["X"]
       20 GETTABLEKS                       R7 R2 K7 ["Y"]
       22 NAMECALL                         R4 R4 K8 ["GetGuiObjectsAtPosition"]
       24 CALL                             R4 3 1
       25 MOVE                             R5 R1
       26 CALL                             R3 2 1
       27 JUMPIFNOTEQKNIL                  R3 ; [+2]
       29 LOADB                            R0 0 +1
       30 LOADB                            R0 1
       31 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["waitUntil"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 LOADN                            R3 2
        7 CALL                             R1 2 0
        8 GETTABLEKS                       R3 R0 K1 ["AbsolutePosition"]
       10 GETTABLEKS                       R5 R0 K3 ["AbsoluteSize"]
       12 DIVK                             R4 R5 K2 [2]
       13 ADD                              R2 R3 R4
       14 LOADB                            R1 0
       15 GETTABLEKS                       R3 R0 K3 ["AbsoluteSize"]
       17 GETTABLEKS                       R3 R3 K4 ["X"]
       19 LOADN                            R4 0
       20 JUMPIFNOTLT                      R4 R3 ; [+17]
       22 GETIMPORT                        R3 K7 [table.find]
       24 GETUPVAL                         R4 1
       25 GETTABLEKS                       R6 R2 K4 ["X"]
       27 GETTABLEKS                       R7 R2 K8 ["Y"]
       29 NAMECALL                         R4 R4 K9 ["GetGuiObjectsAtPosition"]
       31 CALL                             R4 3 1
       32 MOVE                             R5 R0
       33 CALL                             R3 2 1
       34 JUMPIFNOTEQKNIL                  R3 ; [+2]
       36 LOADB                            R1 0 +1
       37 LOADB                            R1 1
       38 JUMPIF                           R1 ; [+4]
       39 GETIMPORT                        R1 K11 [error]
       41 LOADK                            R2 K12 ["timed out waiting for the GUI to be hit-testable"]
       42 CALL                             R1 1 0
       43 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AudioViewportVisualizations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["TestLoader"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K9 [game]
       16 LOADK                            R4 K10 ["CoreGui"]
       17 NAMECALL                         R2 R2 K11 ["GetService"]
       19 CALL                             R2 2 1
       20 DUPCLOSURE                       R3 K12 [PROTO_0]
       21 CAPTURE                          VAL R2
       22 DUPCLOSURE                       R4 K13 [PROTO_2]
       23 CAPTURE                          VAL R1
       24 CAPTURE                          VAL R2
       25 RETURN                           R4 1
