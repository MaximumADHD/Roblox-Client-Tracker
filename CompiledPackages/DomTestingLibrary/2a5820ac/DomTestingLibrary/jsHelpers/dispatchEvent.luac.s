PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Parent"]
        2 JUMPIFNOTEQKNIL                  R1 ; [+2]
        4 RETURN                           R0 1
        5 GETTABLEKS                       R2 R1 K0 ["Parent"]
        7 JUMPIFEQKNIL                     R2 ; [+12]
        9 GETTABLEKS                       R2 R1 K0 ["Parent"]
       11 GETTABLEKS                       R2 R2 K0 ["Parent"]
       13 GETIMPORT                        R3 K2 [game]
       15 JUMPIFEQ                         R2 R3 ; [+4]
       17 GETTABLEKS                       R1 R1 K0 ["Parent"]
       19 JUMPBACK                         ; [-15]
       20 RETURN                           R1 1

PROTO_1:
        0 LOADK                            R4 K0 ["CoreGui"]
        1 NAMECALL                         R2 R0 K1 ["FindFirstAncestorOfClass"]
        3 CALL                             R2 2 1
        4 LOADK                            R5 K2 ["ScreenGui"]
        5 NAMECALL                         R3 R0 K1 ["FindFirstAncestorOfClass"]
        7 CALL                             R3 2 1
        8 JUMPIFNOT                        R2 ; [+2]
        9 MOVE                             R4 R2
       10 JUMP                             ; [+6]
       11 GETIMPORT                        R4 K4 [game]
       13 LOADK                            R6 K0 ["CoreGui"]
       14 NAMECALL                         R4 R4 K5 ["GetService"]
       16 CALL                             R4 2 1
       17 JUMPIFNOT                        R3 ; [+2]
       18 MOVE                             R5 R3
       19 JUMP                             ; [+4]
       20 GETIMPORT                        R5 K8 [Instance.new]
       22 LOADK                            R6 K2 ["ScreenGui"]
       23 CALL                             R5 1 1
       24 LOADNIL                          R6
       25 LOADB                            R7 0
       26 LOADK                            R10 K0 ["CoreGui"]
       27 NAMECALL                         R8 R5 K1 ["FindFirstAncestorOfClass"]
       29 CALL                             R8 2 1
       30 JUMPIF                           R8 ; [+7]
       31 GETTABLEKS                       R8 R5 K9 ["Parent"]
       33 JUMPIFNOTEQKNIL                  R8 ; [+4]
       35 SETTABLEKS                       R4 R5 K9 ["Parent"]
       37 LOADB                            R7 1
       38 LOADK                            R10 K2 ["ScreenGui"]
       39 NAMECALL                         R8 R0 K1 ["FindFirstAncestorOfClass"]
       41 CALL                             R8 2 1
       42 JUMPIF                           R8 ; [+24]
       43 GETTABLEKS                       R8 R0 K9 ["Parent"]
       45 JUMPIFNOTEQKNIL                  R8 ; [+3]
       47 MOVE                             R6 R0
       48 JUMP                             ; [+16]
       49 GETTABLEKS                       R9 R8 K9 ["Parent"]
       51 JUMPIFEQKNIL                     R9 ; [+12]
       53 GETTABLEKS                       R9 R8 K9 ["Parent"]
       55 GETTABLEKS                       R9 R9 K9 ["Parent"]
       57 GETIMPORT                        R10 K4 [game]
       59 JUMPIFEQ                         R9 R10 ; [+4]
       61 GETTABLEKS                       R8 R8 K9 ["Parent"]
       63 JUMPBACK                         ; [-15]
       64 MOVE                             R6 R8
       65 SETTABLEKS                       R5 R6 K9 ["Parent"]
       67 GETUPVAL                         R8 0
       68 MOVE                             R9 R0
       69 MOVE                             R10 R1
       70 CALL                             R8 2 0
       71 JUMPIFEQ                         R3 R5 ; [+7]
       73 LOADNIL                          R8
       74 SETTABLEKS                       R8 R6 K9 ["Parent"]
       76 NAMECALL                         R8 R5 K10 ["Destroy"]
       78 CALL                             R8 1 0
       79 JUMPIFNOT                        R5 ; [+4]
       80 JUMPIFNOT                        R7 ; [+3]
       81 LOADNIL                          R8
       82 SETTABLEKS                       R8 R5 K9 ["Parent"]
       84 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 CALL                             R3 1 1
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          VAL R0
        7 CAPTURE                          VAL R1
        8 CALL                             R2 2 0
        9 RETURN                           R0 0

PROTO_5:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 RETURN                           R1 1

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["AbsolutePosition"]
        2 GETTABLEKS                       R2 R0 K1 ["AbsoluteSize"]
        4 GETTABLEKS                       R4 R1 K2 ["X"]
        6 GETTABLEKS                       R6 R2 K2 ["X"]
        8 DIVK                             R5 R6 K3 [2]
        9 ADD                              R3 R4 R5
       10 GETTABLEKS                       R5 R1 K4 ["Y"]
       12 GETTABLEKS                       R7 R2 K4 ["Y"]
       14 DIVK                             R6 R7 K3 [2]
       15 ADD                              R4 R5 R6
       16 RETURN                           R3 2

PROTO_7:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["VirtualInputManager"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 GETTABLEKS                       R4 R0 K4 ["AbsolutePosition"]
        8 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       10 GETTABLEKS                       R6 R4 K6 ["X"]
       12 GETTABLEKS                       R8 R5 K6 ["X"]
       14 DIVK                             R7 R8 K7 [2]
       15 ADD                              R2 R6 R7
       16 GETTABLEKS                       R6 R4 K8 ["Y"]
       18 GETTABLEKS                       R8 R5 K8 ["Y"]
       20 DIVK                             R7 R8 K7 [2]
       21 ADD                              R3 R6 R7
       22 MOVE                             R6 R2
       23 MOVE                             R7 R3
       24 LOADN                            R8 0
       25 LOADB                            R9 1
       26 LOADNIL                          R10
       27 LOADN                            R11 1
       28 NAMECALL                         R4 R1 K9 ["SendMouseButtonEvent"]
       30 CALL                             R4 7 0
       31 MOVE                             R6 R2
       32 MOVE                             R7 R3
       33 LOADN                            R8 0
       34 LOADB                            R9 0
       35 LOADNIL                          R10
       36 LOADN                            R11 1
       37 NAMECALL                         R4 R1 K9 ["SendMouseButtonEvent"]
       39 CALL                             R4 7 0
       40 NAMECALL                         R4 R1 K10 ["WaitForInputEventsProcessed"]
       42 CALL                             R4 1 0
       43 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["VirtualInputManager"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 GETTABLEKS                       R4 R0 K4 ["AbsolutePosition"]
        8 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       10 GETTABLEKS                       R6 R4 K6 ["X"]
       12 GETTABLEKS                       R8 R5 K6 ["X"]
       14 DIVK                             R7 R8 K7 [2]
       15 ADD                              R2 R6 R7
       16 GETTABLEKS                       R6 R4 K8 ["Y"]
       18 GETTABLEKS                       R8 R5 K8 ["Y"]
       20 DIVK                             R7 R8 K7 [2]
       21 ADD                              R3 R6 R7
       22 LOADK                            R6 K9 [123456]
       23 LOADN                            R7 0
       24 MOVE                             R8 R2
       25 MOVE                             R9 R3
       26 NAMECALL                         R4 R1 K10 ["SendTouchEvent"]
       28 CALL                             R4 5 0
       29 LOADK                            R6 K9 [123456]
       30 LOADN                            R7 2
       31 MOVE                             R8 R2
       32 MOVE                             R9 R3
       33 NAMECALL                         R4 R1 K10 ["SendTouchEvent"]
       35 CALL                             R4 5 0
       36 NAMECALL                         R4 R1 K11 ["WaitForInputEventsProcessed"]
       38 CALL                             R4 1 0
       39 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R2 K1 [game]
        2 LOADK                            R4 K2 ["VirtualInputManager"]
        3 NAMECALL                         R2 R2 K3 ["GetService"]
        5 CALL                             R2 2 1
        6 GETTABLEKS                       R5 R0 K4 ["AbsolutePosition"]
        8 GETTABLEKS                       R6 R0 K5 ["AbsoluteSize"]
       10 GETTABLEKS                       R7 R5 K6 ["X"]
       12 GETTABLEKS                       R9 R6 K6 ["X"]
       14 DIVK                             R8 R9 K7 [2]
       15 ADD                              R3 R7 R8
       16 GETTABLEKS                       R7 R5 K8 ["Y"]
       18 GETTABLEKS                       R9 R6 K8 ["Y"]
       20 DIVK                             R8 R9 K7 [2]
       21 ADD                              R4 R7 R8
       22 MOVE                             R7 R3
       23 MOVE                             R8 R4
       24 LOADNIL                          R9
       25 NAMECALL                         R5 R2 K9 ["SendMouseMoveEvent"]
       27 CALL                             R5 4 0
       28 NAMECALL                         R5 R2 K10 ["WaitForInputEventsProcessed"]
       30 CALL                             R5 1 0
       31 MOVE                             R7 R3
       32 MOVE                             R8 R4
       33 LOADN                            R9 0
       34 LOADB                            R10 1
       35 LOADNIL                          R11
       36 LOADN                            R12 1
       37 NAMECALL                         R5 R2 K11 ["SendMouseButtonEvent"]
       39 CALL                             R5 7 0
       40 GETTABLEKS                       R7 R1 K12 ["delta"]
       42 GETTABLEKS                       R7 R7 K6 ["X"]
       44 GETTABLEKS                       R8 R1 K12 ["delta"]
       46 GETTABLEKS                       R8 R8 K8 ["Y"]
       48 LOADNIL                          R9
       49 NAMECALL                         R5 R2 K13 ["SendMouseMoveDeltaEvent"]
       51 CALL                             R5 4 0
       52 GETTABLEKS                       R8 R1 K12 ["delta"]
       54 GETTABLEKS                       R8 R8 K6 ["X"]
       56 ADD                              R7 R3 R8
       57 GETTABLEKS                       R9 R1 K12 ["delta"]
       59 GETTABLEKS                       R9 R9 K8 ["Y"]
       61 ADD                              R8 R4 R9
       62 LOADN                            R9 0
       63 LOADB                            R10 0
       64 LOADNIL                          R11
       65 LOADN                            R12 1
       66 NAMECALL                         R5 R2 K11 ["SendMouseButtonEvent"]
       68 CALL                             R5 7 0
       69 NAMECALL                         R5 R2 K10 ["WaitForInputEventsProcessed"]
       71 CALL                             R5 1 0
       72 RETURN                           R0 0

PROTO_10:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["VirtualInputManager"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 GETTABLEKS                       R4 R0 K4 ["AbsolutePosition"]
        8 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       10 GETTABLEKS                       R6 R4 K6 ["X"]
       12 GETTABLEKS                       R8 R5 K6 ["X"]
       14 DIVK                             R7 R8 K7 [2]
       15 ADD                              R2 R6 R7
       16 GETTABLEKS                       R6 R4 K8 ["Y"]
       18 GETTABLEKS                       R8 R5 K8 ["Y"]
       20 DIVK                             R7 R8 K7 [2]
       21 ADD                              R3 R6 R7
       22 MOVE                             R6 R2
       23 MOVE                             R7 R3
       24 LOADNIL                          R8
       25 NAMECALL                         R4 R1 K9 ["SendMouseMoveEvent"]
       27 CALL                             R4 4 0
       28 NAMECALL                         R4 R1 K10 ["WaitForInputEventsProcessed"]
       30 CALL                             R4 1 0
       31 RETURN                           R0 0

PROTO_11:
        0 GETIMPORT                        R2 K1 [game]
        2 LOADK                            R4 K2 ["VirtualInputManager"]
        3 NAMECALL                         R2 R2 K3 ["GetService"]
        5 CALL                             R2 2 1
        6 GETTABLEKS                       R5 R1 K4 ["delta"]
        8 GETTABLEKS                       R5 R5 K5 ["X"]
       10 GETTABLEKS                       R6 R1 K4 ["delta"]
       12 GETTABLEKS                       R6 R6 K6 ["Y"]
       14 LOADNIL                          R7
       15 NAMECALL                         R3 R2 K7 ["SendMouseMoveDeltaEvent"]
       17 CALL                             R3 4 0
       18 NAMECALL                         R3 R2 K8 ["WaitForInputEventsProcessed"]
       20 CALL                             R3 1 0
       21 RETURN                           R0 0

PROTO_12:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["VirtualInputManager"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 GETTABLEKS                       R4 R0 K4 ["AbsolutePosition"]
        8 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       10 GETTABLEKS                       R6 R4 K6 ["X"]
       12 GETTABLEKS                       R8 R5 K6 ["X"]
       14 DIVK                             R7 R8 K7 [2]
       15 ADD                              R2 R6 R7
       16 GETTABLEKS                       R6 R4 K8 ["Y"]
       18 GETTABLEKS                       R8 R5 K8 ["Y"]
       20 DIVK                             R7 R8 K7 [2]
       21 ADD                              R3 R6 R7
       22 GETTABLEKS                       R4 R0 K4 ["AbsolutePosition"]
       24 MOVE                             R7 R2
       25 MOVE                             R8 R3
       26 LOADNIL                          R9
       27 NAMECALL                         R5 R1 K9 ["SendMouseMoveEvent"]
       29 CALL                             R5 4 0
       30 NAMECALL                         R5 R1 K10 ["WaitForInputEventsProcessed"]
       32 CALL                             R5 1 0
       33 GETTABLEKS                       R8 R4 K6 ["X"]
       35 SUBK                             R7 R8 K11 [1]
       36 GETTABLEKS                       R9 R4 K8 ["Y"]
       38 SUBK                             R8 R9 K11 [1]
       39 LOADNIL                          R9
       40 NAMECALL                         R5 R1 K9 ["SendMouseMoveEvent"]
       42 CALL                             R5 4 0
       43 NAMECALL                         R5 R1 K10 ["WaitForInputEventsProcessed"]
       45 CALL                             R5 1 0
       46 RETURN                           R0 0

PROTO_13:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["VirtualInputManager"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 GETTABLEKS                       R4 R0 K4 ["AbsolutePosition"]
        8 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       10 GETTABLEKS                       R6 R4 K6 ["X"]
       12 GETTABLEKS                       R8 R5 K6 ["X"]
       14 DIVK                             R7 R8 K7 [2]
       15 ADD                              R2 R6 R7
       16 GETTABLEKS                       R6 R4 K8 ["Y"]
       18 GETTABLEKS                       R8 R5 K8 ["Y"]
       20 DIVK                             R7 R8 K7 [2]
       21 ADD                              R3 R6 R7
       22 MOVE                             R6 R2
       23 MOVE                             R7 R3
       24 LOADN                            R8 0
       25 LOADB                            R9 1
       26 LOADNIL                          R10
       27 LOADN                            R11 1
       28 NAMECALL                         R4 R1 K9 ["SendMouseButtonEvent"]
       30 CALL                             R4 7 0
       31 NAMECALL                         R4 R1 K10 ["WaitForInputEventsProcessed"]
       33 CALL                             R4 1 0
       34 RETURN                           R0 0

PROTO_14:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["VirtualInputManager"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 GETTABLEKS                       R4 R0 K4 ["AbsolutePosition"]
        8 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       10 GETTABLEKS                       R6 R4 K6 ["X"]
       12 GETTABLEKS                       R8 R5 K6 ["X"]
       14 DIVK                             R7 R8 K7 [2]
       15 ADD                              R2 R6 R7
       16 GETTABLEKS                       R6 R4 K8 ["Y"]
       18 GETTABLEKS                       R8 R5 K8 ["Y"]
       20 DIVK                             R7 R8 K7 [2]
       21 ADD                              R3 R6 R7
       22 MOVE                             R6 R2
       23 MOVE                             R7 R3
       24 LOADN                            R8 0
       25 LOADB                            R9 0
       26 LOADNIL                          R10
       27 LOADN                            R11 1
       28 NAMECALL                         R4 R1 K9 ["SendMouseButtonEvent"]
       30 CALL                             R4 7 0
       31 NAMECALL                         R4 R1 K10 ["WaitForInputEventsProcessed"]
       33 CALL                             R4 1 0
       34 RETURN                           R0 0

PROTO_15:
        0 JUMPIFNOT                        R1 ; [+3]
        1 GETTABLEKS                       R2 R1 K0 ["key"]
        3 JUMPIF                           R2 ; [+4]
        4 GETIMPORT                        R2 K2 [error]
        6 LOADK                            R3 K3 ["No key set for event"]
        7 CALL                             R2 1 0
        8 GETIMPORT                        R2 K5 [game]
       10 LOADK                            R4 K6 ["VirtualInputManager"]
       11 NAMECALL                         R2 R2 K7 ["GetService"]
       13 CALL                             R2 2 1
       14 LOADB                            R5 1
       15 GETTABLEKS                       R6 R1 K0 ["key"]
       17 LOADB                            R7 0
       18 LOADNIL                          R8
       19 NAMECALL                         R3 R2 K8 ["SendKeyEvent"]
       21 CALL                             R3 5 0
       22 NAMECALL                         R3 R2 K9 ["WaitForInputEventsProcessed"]
       24 CALL                             R3 1 0
       25 RETURN                           R0 0

PROTO_16:
        0 JUMPIFNOT                        R1 ; [+3]
        1 GETTABLEKS                       R2 R1 K0 ["key"]
        3 JUMPIF                           R2 ; [+4]
        4 GETIMPORT                        R2 K2 [error]
        6 LOADK                            R3 K3 ["No key set for event"]
        7 CALL                             R2 1 0
        8 GETIMPORT                        R2 K5 [game]
       10 LOADK                            R4 K6 ["VirtualInputManager"]
       11 NAMECALL                         R2 R2 K7 ["GetService"]
       13 CALL                             R2 2 1
       14 LOADB                            R5 0
       15 GETTABLEKS                       R6 R1 K0 ["key"]
       17 LOADB                            R7 0
       18 LOADNIL                          R8
       19 NAMECALL                         R3 R2 K8 ["SendKeyEvent"]
       21 CALL                             R3 5 0
       22 NAMECALL                         R3 R2 K9 ["WaitForInputEventsProcessed"]
       24 CALL                             R3 1 0
       25 RETURN                           R0 0

PROTO_17:
        0 LOADK                            R4 K0 ["TextBox"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+14]
        5 JUMPIFNOT                        R1 ; [+21]
        6 GETTABLEKS                       R2 R1 K2 ["target"]
        8 JUMPIFNOT                        R2 ; [+18]
        9 GETIMPORT                        R2 K4 [pairs]
       11 GETTABLEKS                       R3 R1 K2 ["target"]
       13 CALL                             R2 1 3
       14 FORGPREP_NEXT                    R2
       15 SETTABLE                         R6 R0 R5
       16 FORGLOOP                         R2 2 ; [-2]
       18 RETURN                           R0 0
       19 GETIMPORT                        R2 K6 [error]
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K7 ["new"]
       24 LOADK                            R4 K8 ["The change event must be fired in a TextBox Instance"]
       25 CALL                             R3 1 -1
       26 CALL                             R2 -1 0
       27 RETURN                           R0 0

PROTO_18:
        0 JUMPIFNOT                        R1 ; [+6]
        1 GETTABLEKS                       R3 R1 K0 ["value"]
        3 JUMPIFNOT                        R3 ; [+3]
        4 GETTABLEKS                       R2 R1 K0 ["value"]
        6 JUMP                             ; [+2]
        7 GETTABLEKS                       R2 R0 K1 ["Size"]
        9 SETTABLEKS                       R2 R0 K1 ["Size"]
       11 RETURN                           R0 0

PROTO_19:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["VirtualInputManager"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 GETTABLEKS                       R4 R0 K4 ["AbsolutePosition"]
        8 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       10 GETTABLEKS                       R6 R4 K6 ["X"]
       12 GETTABLEKS                       R8 R5 K6 ["X"]
       14 DIVK                             R7 R8 K7 [2]
       15 ADD                              R2 R6 R7
       16 GETTABLEKS                       R6 R4 K8 ["Y"]
       18 GETTABLEKS                       R8 R5 K8 ["Y"]
       20 DIVK                             R7 R8 K7 [2]
       21 ADD                              R3 R6 R7
       22 MOVE                             R6 R2
       23 MOVE                             R7 R3
       24 LOADN                            R8 1
       25 LOADB                            R9 1
       26 LOADNIL                          R10
       27 LOADN                            R11 1
       28 NAMECALL                         R4 R1 K9 ["SendMouseButtonEvent"]
       30 CALL                             R4 7 0
       31 MOVE                             R6 R2
       32 MOVE                             R7 R3
       33 LOADN                            R8 1
       34 LOADB                            R9 0
       35 LOADNIL                          R10
       36 LOADN                            R11 1
       37 NAMECALL                         R4 R1 K9 ["SendMouseButtonEvent"]
       39 CALL                             R4 7 0
       40 NAMECALL                         R4 R1 K10 ["WaitForInputEventsProcessed"]
       42 CALL                             R4 1 0
       43 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R1
        2 JUMPIF                           R3 ; [+8]
        3 GETIMPORT                        R4 K1 [error]
        5 GETIMPORT                        R5 K4 [string.format]
        7 LOADK                            R6 K5 ["Event '%s' not supported"]
        8 MOVE                             R7 R1
        9 CALL                             R5 2 -1
       10 CALL                             R4 -1 0
       11 MOVE                             R4 R3
       12 MOVE                             R5 R0
       13 MOVE                             R6 R2
       14 CALL                             R4 2 0
       15 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["LuauPolyfill"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K6 ["Error"]
       16 GETIMPORT                        R3 K4 [require]
       18 GETIMPORT                        R5 K1 [script]
       20 GETTABLEKS                       R5 R5 K2 ["Parent"]
       22 GETTABLEKS                       R4 R5 K7 ["InputValidation.roblox"]
       24 CALL                             R3 1 1
       25 GETTABLEKS                       R4 R3 K8 ["getGuiObject"]
       27 GETTABLEKS                       R5 R3 K9 ["validateInput"]
       29 DUPCLOSURE                       R6 K10 [PROTO_0]
       30 DUPCLOSURE                       R7 K11 [PROTO_2]
       31 DUPCLOSURE                       R8 K12 [PROTO_5]
       32 CAPTURE                          VAL R5
       33 CAPTURE                          VAL R4
       34 DUPCLOSURE                       R9 K13 [PROTO_6]
       35 DUPCLOSURE                       R10 K14 [PROTO_7]
       36 DUPCLOSURE                       R11 K15 [PROTO_8]
       37 DUPCLOSURE                       R12 K16 [PROTO_9]
       38 DUPCLOSURE                       R13 K17 [PROTO_10]
       39 DUPCLOSURE                       R14 K18 [PROTO_11]
       40 DUPCLOSURE                       R15 K19 [PROTO_12]
       41 DUPCLOSURE                       R16 K20 [PROTO_13]
       42 DUPCLOSURE                       R17 K21 [PROTO_14]
       43 DUPCLOSURE                       R18 K22 [PROTO_15]
       44 DUPCLOSURE                       R19 K23 [PROTO_16]
       45 DUPCLOSURE                       R20 K24 [PROTO_17]
       46 CAPTURE                          VAL R2
       47 DUPCLOSURE                       R21 K25 [PROTO_18]
       48 DUPCLOSURE                       R22 K26 [PROTO_19]
       49 DUPTABLE                         R23 K42 [{"clickWithoutValidation", "tapWithoutValidation", "click", "tap", "drag", "mouseDown", "mouseUp", "mouseEnter", "mouseMove", "mouseLeave", "keyDown", "keyUp", "change", "resize", "contextMenu"}]
       50 DUPCLOSURE                       R24 K43 [PROTO_1]
       51 CAPTURE                          VAL R10
       52 SETTABLEKS                       R24 R23 K27 ["clickWithoutValidation"]
       54 DUPCLOSURE                       R24 K43 [PROTO_1]
       55 CAPTURE                          VAL R11
       56 SETTABLEKS                       R24 R23 K28 ["tapWithoutValidation"]
       58 DUPCLOSURE                       R25 K44 [PROTO_4]
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R4
       61 CAPTURE                          VAL R10
       62 NEWCLOSURE                       R24 P17
       63 CAPTURE                          VAL R25
       64 SETTABLEKS                       R24 R23 K29 ["click"]
       66 DUPCLOSURE                       R25 K44 [PROTO_4]
       67 CAPTURE                          VAL R5
       68 CAPTURE                          VAL R4
       69 CAPTURE                          VAL R11
       70 NEWCLOSURE                       R24 P17
       71 CAPTURE                          VAL R25
       72 SETTABLEKS                       R24 R23 K30 ["tap"]
       74 DUPCLOSURE                       R24 K43 [PROTO_1]
       75 CAPTURE                          VAL R12
       76 SETTABLEKS                       R24 R23 K31 ["drag"]
       78 DUPCLOSURE                       R24 K43 [PROTO_1]
       79 CAPTURE                          VAL R16
       80 SETTABLEKS                       R24 R23 K32 ["mouseDown"]
       82 DUPCLOSURE                       R24 K43 [PROTO_1]
       83 CAPTURE                          VAL R17
       84 SETTABLEKS                       R24 R23 K33 ["mouseUp"]
       86 DUPCLOSURE                       R24 K43 [PROTO_1]
       87 CAPTURE                          VAL R13
       88 SETTABLEKS                       R24 R23 K34 ["mouseEnter"]
       90 DUPCLOSURE                       R24 K43 [PROTO_1]
       91 CAPTURE                          VAL R14
       92 SETTABLEKS                       R24 R23 K35 ["mouseMove"]
       94 DUPCLOSURE                       R24 K43 [PROTO_1]
       95 CAPTURE                          VAL R15
       96 SETTABLEKS                       R24 R23 K36 ["mouseLeave"]
       98 DUPCLOSURE                       R24 K43 [PROTO_1]
       99 CAPTURE                          VAL R18
      100 SETTABLEKS                       R24 R23 K37 ["keyDown"]
      102 DUPCLOSURE                       R24 K43 [PROTO_1]
      103 CAPTURE                          VAL R19
      104 SETTABLEKS                       R24 R23 K38 ["keyUp"]
      106 DUPCLOSURE                       R24 K43 [PROTO_1]
      107 CAPTURE                          VAL R20
      108 SETTABLEKS                       R24 R23 K39 ["change"]
      110 DUPCLOSURE                       R24 K43 [PROTO_1]
      111 CAPTURE                          VAL R21
      112 SETTABLEKS                       R24 R23 K40 ["resize"]
      114 DUPCLOSURE                       R25 K44 [PROTO_4]
      115 CAPTURE                          VAL R5
      116 CAPTURE                          VAL R4
      117 CAPTURE                          VAL R22
      118 NEWCLOSURE                       R24 P17
      119 CAPTURE                          VAL R25
      120 SETTABLEKS                       R24 R23 K41 ["contextMenu"]
      122 DUPCLOSURE                       R24 K45 [PROTO_20]
      123 CAPTURE                          VAL R23
      124 RETURN                           R24 1
