PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Parent"]
        2 JUMPIFEQKNIL                     R1 ; [+9]
        4 LOADK                            R4 K1 ["ScrollingFrame"]
        5 NAMECALL                         R2 R1 K2 ["IsA"]
        7 CALL                             R2 2 1
        8 JUMPIF                           R2 ; [+3]
        9 GETTABLEKS                       R1 R1 K0 ["Parent"]
       11 JUMPBACK                         ; [-10]
       12 JUMPIFNOTEQKNIL                  R1 ; [+2]
       14 RETURN                           R0 0
       15 MOVE                             R2 R1
       16 LOADN                            R5 1
       17 LOADN                            R3 30
       18 LOADN                            R4 1
       19 FORNPREP                         R3
       20 GETTABLEKS                       R7 R0 K3 ["AbsolutePosition"]
       22 GETTABLEKS                       R7 R7 K4 ["Y"]
       24 GETTABLEKS                       R9 R0 K6 ["AbsoluteSize"]
       26 GETTABLEKS                       R9 R9 K4 ["Y"]
       28 DIVK                             R8 R9 K5 [2]
       29 ADD                              R6 R7 R8
       30 GETTABLEKS                       R8 R2 K3 ["AbsolutePosition"]
       32 GETTABLEKS                       R8 R8 K4 ["Y"]
       34 GETTABLEKS                       R10 R2 K6 ["AbsoluteSize"]
       36 GETTABLEKS                       R10 R10 K4 ["Y"]
       38 DIVK                             R9 R10 K5 [2]
       39 ADD                              R7 R8 R9
       40 SUB                              R8 R6 R7
       41 FASTCALL1                        MATH_ABS R8 ; [+3]
       42 MOVE                             R10 R8
       43 GETIMPORT                        R9 K9 [math.abs]
       45 CALL                             R9 1 1
       46 LOADN                            R10 2
       47 JUMPIFNOTLE                      R9 R10 ; [+2]
       49 RETURN                           R0 0
       50 GETTABLEKS                       R9 R2 K10 ["CanvasPosition"]
       52 GETIMPORT                        R10 K13 [Vector2.new]
       54 GETTABLEKS                       R11 R9 K14 ["X"]
       56 GETTABLEKS                       R13 R9 K4 ["Y"]
       58 ADD                              R12 R13 R8
       59 CALL                             R10 2 1
       60 SETTABLEKS                       R10 R2 K10 ["CanvasPosition"]
       62 GETUPVAL                         R10 0
       63 NAMECALL                         R10 R10 K15 ["WaitForInputEventsProcessed"]
       65 CALL                             R10 1 0
       66 GETTABLEKS                       R10 R2 K10 ["CanvasPosition"]
       68 JUMPIFNOTEQ                      R10 R9 ; [+2]
       70 RETURN                           R0 0
       71 FORNLOOP                         R3
       72 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 FASTPCALL                        pcall 2 ; [+2]
        3 GETIMPORT                        R2 K1 [pcall]
        5 CALL                             R2 2 0
        6 GETUPVAL                         R2 1
        7 NAMECALL                         R2 R2 K2 ["WaitForInputEventsProcessed"]
        9 CALL                             R2 1 0
       10 GETTABLEKS                       R3 R0 K3 ["AbsolutePosition"]
       12 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       14 DIVK                             R4 R5 K4 [2]
       15 ADD                              R2 R3 R4
       16 GETTABLEKS                       R3 R2 K6 ["X"]
       18 GETTABLEKS                       R4 R2 K7 ["Y"]
       20 GETUPVAL                         R5 1
       21 MOVE                             R7 R3
       22 MOVE                             R8 R4
       23 LOADNIL                          R9
       24 NAMECALL                         R5 R5 K8 ["SendMouseMoveEvent"]
       26 CALL                             R5 4 0
       27 GETUPVAL                         R5 1
       28 NAMECALL                         R5 R5 K2 ["WaitForInputEventsProcessed"]
       30 CALL                             R5 1 0
       31 LOADN                            R7 1
       32 ORK                              R5 R1 K9 [1]
       33 LOADN                            R6 1
       34 FORNPREP                         R5
       35 GETUPVAL                         R8 1
       36 MOVE                             R10 R3
       37 MOVE                             R11 R4
       38 LOADN                            R12 0
       39 LOADB                            R13 1
       40 LOADNIL                          R14
       41 LOADN                            R15 0
       42 NAMECALL                         R8 R8 K10 ["SendMouseButtonEvent"]
       44 CALL                             R8 7 0
       45 GETUPVAL                         R8 1
       46 NAMECALL                         R8 R8 K2 ["WaitForInputEventsProcessed"]
       48 CALL                             R8 1 0
       49 GETUPVAL                         R8 1
       50 MOVE                             R10 R3
       51 MOVE                             R11 R4
       52 LOADN                            R12 0
       53 LOADB                            R13 0
       54 LOADNIL                          R14
       55 LOADN                            R15 0
       56 NAMECALL                         R8 R8 K10 ["SendMouseButtonEvent"]
       58 CALL                             R8 7 0
       59 GETUPVAL                         R8 1
       60 NAMECALL                         R8 R8 K2 ["WaitForInputEventsProcessed"]
       62 CALL                             R8 1 0
       63 FORNLOOP                         R5
       64 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["VirtualInputManager"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_0]
        8 CAPTURE                          VAL R0
        9 DUPCLOSURE                       R2 K5 [PROTO_1]
       10 CAPTURE                          VAL R1
       11 CAPTURE                          VAL R0
       12 RETURN                           R2 1
