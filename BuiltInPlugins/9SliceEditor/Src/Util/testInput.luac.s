PROTO_0:
        0 LOADK                            R3 K0 ["DockWidgetPluginGui"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstAncestorOfClass"]
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 DIVK                             R3 R4 K1 [2]
        5 ADD                              R1 R2 R3
        6 RETURN                           R1 1

PROTO_2:
        0 GETIMPORT                        R2 K1 [game]
        2 JUMPIFNOTEQ                      R0 R2 ; [+2]
        4 RETURN                           R0 0
        5 MOVE                             R2 R1
        6 JUMPIF                           R2 ; [+2]
        7 GETTABLEKS                       R2 R0 K2 ["Parent"]
        9 JUMPIFEQKNIL                     R2 ; [+5]
       11 GETIMPORT                        R3 K1 [game]
       13 JUMPIFNOTEQ                      R2 R3 ; [+2]
       15 RETURN                           R0 0
       16 LOADK                            R5 K3 ["ScrollingFrame"]
       17 NAMECALL                         R3 R2 K4 ["IsA"]
       19 CALL                             R3 2 1
       20 JUMPIFNOT                        R3 ; [+70]
       21 GETUPVAL                         R3 0
       22 MOVE                             R4 R2
       23 GETTABLEKS                       R5 R2 K2 ["Parent"]
       25 CALL                             R3 2 0
       26 LOADB                            R3 0
       27 LOADN                            R4 0
       28 JUMPIF                           R3 ; [+67]
       29 LOADN                            R5 30
       30 JUMPIFNOTLT                      R4 R5 ; [+65]
       32 ADDK                             R4 R4 K5 [1]
       33 GETTABLEKS                       R5 R0 K6 ["AbsolutePosition"]
       35 GETTABLEKS                       R6 R2 K7 ["CanvasPosition"]
       37 GETIMPORT                        R7 K10 [Vector2.new]
       39 LOADN                            R9 300
       40 GETTABLEKS                       R10 R2 K11 ["AbsoluteSize"]
       42 GETTABLEKS                       R10 R10 K12 ["X"]
       44 FASTCALL2                        MATH_MIN R9 R10 ; [+3]
       46 GETIMPORT                        R8 K15 [math.min]
       48 CALL                             R8 2 1
       49 LOADN                            R10 300
       50 GETTABLEKS                       R11 R2 K11 ["AbsoluteSize"]
       52 GETTABLEKS                       R11 R11 K16 ["Y"]
       54 FASTCALL2                        MATH_MIN R10 R11 ; [+3]
       56 GETIMPORT                        R9 K15 [math.min]
       58 CALL                             R9 2 1
       59 CALL                             R7 2 1
       60 GETTABLEKS                       R9 R2 K7 ["CanvasPosition"]
       62 ADD                              R8 R9 R7
       63 SETTABLEKS                       R8 R2 K7 ["CanvasPosition"]
       65 GETIMPORT                        R8 K19 [task.wait]
       67 CALL                             R8 0 0
       68 GETTABLEKS                       R10 R2 K7 ["CanvasPosition"]
       70 SUB                              R9 R10 R6
       71 GETTABLEKS                       R9 R9 K20 ["Magnitude"]
       73 LOADN                            R10 2
       74 JUMPIFLE                         R9 R10 ; [+2]
       76 LOADB                            R8 0 +1
       77 LOADB                            R8 1
       78 GETTABLEKS                       R11 R0 K6 ["AbsolutePosition"]
       80 SUB                              R10 R11 R5
       81 GETTABLEKS                       R10 R10 K20 ["Magnitude"]
       83 LOADN                            R11 2
       84 JUMPIFLT                         R11 R10 ; [+2]
       86 LOADB                            R9 0 +1
       87 LOADB                            R9 1
       88 OR                               R3 R8 R9
       89 JUMPBACK                         ; [-62]
       90 RETURN                           R0 0
       91 GETUPVAL                         R3 0
       92 MOVE                             R4 R0
       93 GETTABLEKS                       R5 R2 K2 ["Parent"]
       95 CALL                             R3 2 0
       96 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R5 R0 K0 ["X"]
        3 GETTABLEKS                       R6 R0 K1 ["Y"]
        5 MOVE                             R7 R2
        6 NAMECALL                         R3 R3 K2 ["SendMouseMoveEvent"]
        8 CALL                             R3 4 0
        9 GETUPVAL                         R3 0
       10 NAMECALL                         R3 R3 K3 ["WaitForInputEventsProcessed"]
       12 CALL                             R3 1 0
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R5 R0 K0 ["X"]
       16 GETTABLEKS                       R6 R0 K1 ["Y"]
       18 LOADN                            R7 0
       19 LOADB                            R8 1
       20 MOVE                             R9 R2
       21 LOADN                            R10 0
       22 NAMECALL                         R3 R3 K4 ["SendMouseButtonEvent"]
       24 CALL                             R3 7 0
       25 GETUPVAL                         R3 0
       26 NAMECALL                         R3 R3 K3 ["WaitForInputEventsProcessed"]
       28 CALL                             R3 1 0
       29 LOADN                            R5 1
       30 LOADN                            R3 12
       31 LOADN                            R4 1
       32 FORNPREP                         R3
       33 MOVE                             R8 R1
       34 DIVK                             R9 R5 K5 [12]
       35 NAMECALL                         R6 R0 K6 ["Lerp"]
       37 CALL                             R6 3 1
       38 GETUPVAL                         R7 0
       39 GETTABLEKS                       R9 R6 K0 ["X"]
       41 GETTABLEKS                       R10 R6 K1 ["Y"]
       43 MOVE                             R11 R2
       44 NAMECALL                         R7 R7 K2 ["SendMouseMoveEvent"]
       46 CALL                             R7 4 0
       47 GETUPVAL                         R7 0
       48 NAMECALL                         R7 R7 K3 ["WaitForInputEventsProcessed"]
       50 CALL                             R7 1 0
       51 FORNLOOP                         R3
       52 GETUPVAL                         R3 0
       53 GETTABLEKS                       R5 R1 K0 ["X"]
       55 GETTABLEKS                       R6 R1 K1 ["Y"]
       57 LOADN                            R7 0
       58 LOADB                            R8 0
       59 MOVE                             R9 R2
       60 LOADN                            R10 0
       61 NAMECALL                         R3 R3 K4 ["SendMouseButtonEvent"]
       63 CALL                             R3 7 0
       64 GETUPVAL                         R3 0
       65 NAMECALL                         R3 R3 K3 ["WaitForInputEventsProcessed"]
       67 CALL                             R3 1 0
       68 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R0 K0 ["X"]
        3 GETTABLEKS                       R4 R0 K1 ["Y"]
        5 LOADNIL                          R5
        6 NAMECALL                         R1 R1 K2 ["SendMouseMoveEvent"]
        8 CALL                             R1 4 0
        9 GETUPVAL                         R1 0
       10 NAMECALL                         R1 R1 K3 ["WaitForInputEventsProcessed"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 LOADNIL                          R6
        4 CALL                             R3 3 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 GETTABLEKS                       R5 R0 K0 ["Parent"]
        4 FASTPCALL                        pcall 3 ; [+2]
        5 GETIMPORT                        R2 K2 [pcall]
        7 CALL                             R2 3 0
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["getCenter"]
       11 MOVE                             R3 R0
       12 CALL                             R2 1 1
       13 LOADK                            R5 K4 ["DockWidgetPluginGui"]
       14 NAMECALL                         R3 R0 K5 ["FindFirstAncestorOfClass"]
       16 CALL                             R3 2 1
       17 LOADN                            R6 1
       18 ORK                              R4 R1 K6 [1]
       19 LOADN                            R5 1
       20 FORNPREP                         R4
       21 GETUPVAL                         R7 2
       22 GETTABLEKS                       R9 R2 K7 ["X"]
       24 GETTABLEKS                       R10 R2 K8 ["Y"]
       26 LOADN                            R11 0
       27 LOADB                            R12 1
       28 MOVE                             R13 R3
       29 LOADN                            R14 0
       30 NAMECALL                         R7 R7 K9 ["SendMouseButtonEvent"]
       32 CALL                             R7 7 0
       33 GETUPVAL                         R7 2
       34 GETTABLEKS                       R9 R2 K7 ["X"]
       36 GETTABLEKS                       R10 R2 K8 ["Y"]
       38 LOADN                            R11 0
       39 LOADB                            R12 0
       40 MOVE                             R13 R3
       41 LOADN                            R14 0
       42 NAMECALL                         R7 R7 K9 ["SendMouseButtonEvent"]
       44 CALL                             R7 7 0
       45 GETUPVAL                         R7 2
       46 NAMECALL                         R7 R7 K10 ["WaitForInputEventsProcessed"]
       48 CALL                             R7 1 0
       49 FORNLOOP                         R4
       50 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R0
        2 GETTABLEKS                       R7 R0 K0 ["Parent"]
        4 FASTPCALL                        pcall 3 ; [+2]
        5 GETIMPORT                        R4 K2 [pcall]
        7 CALL                             R4 3 0
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K3 ["getCenter"]
       11 MOVE                             R5 R0
       12 CALL                             R4 1 1
       13 GETIMPORT                        R6 K6 [Vector2.new]
       15 MOVE                             R7 R1
       16 MOVE                             R8 R2
       17 CALL                             R6 2 1
       18 ADD                              R5 R4 R6
       19 GETUPVAL                         R6 2
       20 MOVE                             R7 R4
       21 MOVE                             R8 R5
       22 GETUPVAL                         R9 3
       23 MOVE                             R10 R0
       24 CALL                             R9 1 -1
       25 CALL                             R6 -1 0
       26 RETURN                           R0 0

PROTO_8:
        0 LOADK                            R4 K0 ["DockWidgetPluginGui"]
        1 NAMECALL                         R2 R0 K1 ["FindFirstAncestorOfClass"]
        3 CALL                             R2 2 1
        4 GETUPVAL                         R3 0
        5 LOADB                            R5 1
        6 MOVE                             R6 R1
        7 LOADB                            R7 0
        8 MOVE                             R8 R2
        9 NAMECALL                         R3 R3 K2 ["SendKeyEvent"]
       11 CALL                             R3 5 0
       12 GETUPVAL                         R3 0
       13 NAMECALL                         R3 R3 K3 ["WaitForInputEventsProcessed"]
       15 CALL                             R3 1 0
       16 GETUPVAL                         R3 0
       17 LOADB                            R5 0
       18 MOVE                             R6 R1
       19 LOADB                            R7 0
       20 MOVE                             R8 R2
       21 NAMECALL                         R3 R3 K2 ["SendKeyEvent"]
       23 CALL                             R3 5 0
       24 GETUPVAL                         R3 0
       25 NAMECALL                         R3 R3 K3 ["WaitForInputEventsProcessed"]
       27 CALL                             R3 1 0
       28 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["VirtualInputManager"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 NEWTABLE                         R1 8 0
        9 DUPCLOSURE                       R2 K4 [PROTO_0]
       10 DUPCLOSURE                       R3 K5 [PROTO_1]
       11 SETTABLEKS                       R3 R1 K6 ["getCenter"]
       13 DUPCLOSURE                       R3 K7 [PROTO_2]
       14 CAPTURE                          VAL R3
       15 DUPCLOSURE                       R4 K8 [PROTO_3]
       16 CAPTURE                          VAL R0
       17 DUPCLOSURE                       R5 K9 [PROTO_4]
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R5 R1 K10 ["mouseMove"]
       21 DUPCLOSURE                       R5 K11 [PROTO_5]
       22 CAPTURE                          VAL R4
       23 SETTABLEKS                       R5 R1 K12 ["mouseDrag"]
       25 DUPCLOSURE                       R5 K13 [PROTO_6]
       26 CAPTURE                          VAL R3
       27 CAPTURE                          VAL R1
       28 CAPTURE                          VAL R0
       29 SETTABLEKS                       R5 R1 K14 ["click"]
       31 DUPCLOSURE                       R5 K15 [PROTO_7]
       32 CAPTURE                          VAL R3
       33 CAPTURE                          VAL R1
       34 CAPTURE                          VAL R4
       35 CAPTURE                          VAL R2
       36 SETTABLEKS                       R5 R1 K16 ["dragBy"]
       38 DUPCLOSURE                       R5 K17 [PROTO_8]
       39 CAPTURE                          VAL R0
       40 SETTABLEKS                       R5 R1 K18 ["sendKey"]
       42 RETURN                           R1 1
