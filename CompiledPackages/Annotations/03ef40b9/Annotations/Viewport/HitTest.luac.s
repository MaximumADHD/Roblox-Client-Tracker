PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        2 GETTABLEKS                       R3 R0 K1 ["AbsoluteSize"]
        4 LOADB                            R4 0
        5 GETTABLEKS                       R5 R1 K2 ["X"]
        7 GETTABLEKS                       R6 R2 K2 ["X"]
        9 JUMPIFNOTLE                      R6 R5 ; [+29]
       11 LOADB                            R4 0
       12 GETTABLEKS                       R5 R1 K3 ["Y"]
       14 GETTABLEKS                       R6 R2 K3 ["Y"]
       16 JUMPIFNOTLE                      R6 R5 ; [+22]
       18 LOADB                            R4 0
       19 GETTABLEKS                       R5 R1 K2 ["X"]
       21 GETTABLEKS                       R7 R2 K2 ["X"]
       23 GETTABLEKS                       R8 R3 K2 ["X"]
       25 ADD                              R6 R7 R8
       26 JUMPIFNOTLT                      R5 R6 ; [+12]
       28 GETTABLEKS                       R5 R1 K3 ["Y"]
       30 GETTABLEKS                       R7 R2 K3 ["Y"]
       32 GETTABLEKS                       R8 R3 K3 ["Y"]
       34 ADD                              R6 R7 R8
       35 JUMPIFLT                         R5 R6 ; [+2]
       37 LOADB                            R4 0 +1
       38 LOADB                            R4 1
       39 RETURN                           R4 1

PROTO_1:
        0 MOVE                             R2 R1
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 JUMPIFNOT                        R6 ; [+42]
        5 GETTABLEKS                       R8 R6 K0 ["AbsolutePosition"]
        7 GETTABLEKS                       R9 R6 K1 ["AbsoluteSize"]
        9 LOADB                            R7 0
       10 GETTABLEKS                       R10 R0 K2 ["X"]
       12 GETTABLEKS                       R11 R8 K2 ["X"]
       14 JUMPIFNOTLE                      R11 R10 ; [+29]
       16 LOADB                            R7 0
       17 GETTABLEKS                       R10 R0 K3 ["Y"]
       19 GETTABLEKS                       R11 R8 K3 ["Y"]
       21 JUMPIFNOTLE                      R11 R10 ; [+22]
       23 LOADB                            R7 0
       24 GETTABLEKS                       R10 R0 K2 ["X"]
       26 GETTABLEKS                       R12 R8 K2 ["X"]
       28 GETTABLEKS                       R13 R9 K2 ["X"]
       30 ADD                              R11 R12 R13
       31 JUMPIFNOTLT                      R10 R11 ; [+12]
       33 GETTABLEKS                       R10 R0 K3 ["Y"]
       35 GETTABLEKS                       R12 R8 K3 ["Y"]
       37 GETTABLEKS                       R13 R9 K3 ["Y"]
       39 ADD                              R11 R12 R13
       40 JUMPIFLT                         R10 R11 ; [+2]
       42 LOADB                            R7 0 +1
       43 LOADB                            R7 1
       44 JUMPIFNOT                        R7 ; [+2]
       45 LOADB                            R7 1
       46 RETURN                           R7 1
       47 FORGLOOP                         R2 2 ; [-44]
       49 LOADB                            R2 0
       50 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R4 R0 K0 ["X"]
        3 GETTABLEKS                       R5 R0 K1 ["Y"]
        5 NAMECALL                         R2 R2 K2 ["GetGuiObjectsAtPosition"]
        7 CALL                             R2 3 3
        8 FORGPREP                         R2
        9 LOADB                            R7 0
       10 JUMPIFEQKNIL                     R1 ; [+5]
       12 MOVE                             R9 R1
       13 NAMECALL                         R7 R6 K3 ["IsDescendantOf"]
       15 CALL                             R7 2 1
       16 JUMPIF                           R7 ; [+10]
       17 LOADK                            R10 K4 ["GuiObject"]
       18 NAMECALL                         R8 R6 K5 ["IsA"]
       20 CALL                             R8 2 1
       21 JUMPIFNOT                        R8 ; [+5]
       22 GETTABLEKS                       R8 R6 K6 ["Active"]
       24 JUMPIFNOT                        R8 ; [+2]
       25 LOADB                            R8 1
       26 RETURN                           R8 1
       27 FORGLOOP                         R2 2 ; [-19]
       29 LOADB                            R2 0
       30 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["CoreGui"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_0]
        8 DUPCLOSURE                       R2 K5 [PROTO_1]
        9 DUPCLOSURE                       R3 K6 [PROTO_2]
       10 CAPTURE                          VAL R0
       11 DUPTABLE                         R4 K9 [{"isOverGuiObjects", "isOverActiveCoreGui"}]
       12 SETTABLEKS                       R2 R4 K7 ["isOverGuiObjects"]
       14 SETTABLEKS                       R3 R4 K8 ["isOverActiveCoreGui"]
       16 RETURN                           R4 1
