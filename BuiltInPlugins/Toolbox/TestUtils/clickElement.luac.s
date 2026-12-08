PROTO_0:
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
       20 JUMPIFNOT                        R3 ; [+101]
       21 GETUPVAL                         R3 0
       22 MOVE                             R4 R2
       23 GETTABLEKS                       R5 R2 K2 ["Parent"]
       25 CALL                             R3 2 0
       26 LOADB                            R3 0
       27 LOADN                            R4 0
       28 JUMPIF                           R3 ; [+61]
       29 LOADN                            R5 30
       30 JUMPIFNOTLT                      R4 R5 ; [+59]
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
       90 LOADN                            R7 1
       91 LOADN                            R5 2
       92 LOADN                            R6 1
       93 FORNPREP                         R5
       94 GETTABLEKS                       R9 R2 K6 ["AbsolutePosition"]
       96 GETTABLEKS                       R11 R2 K11 ["AbsoluteSize"]
       98 DIVK                             R10 R11 K21 [2]
       99 ADD                              R8 R9 R10
      100 GETTABLEKS                       R10 R0 K6 ["AbsolutePosition"]
      102 GETTABLEKS                       R12 R0 K11 ["AbsoluteSize"]
      104 DIVK                             R11 R12 K21 [2]
      105 ADD                              R9 R10 R11
      106 SUB                              R10 R9 R8
      107 GETTABLEKS                       R11 R10 K20 ["Magnitude"]
      109 LOADN                            R12 2
      110 JUMPIFLE                         R11 R12 ; [+16]
      112 GETTABLEKS                       R12 R2 K7 ["CanvasPosition"]
      114 ADD                              R11 R12 R10
      115 SETTABLEKS                       R11 R2 K7 ["CanvasPosition"]
      117 GETIMPORT                        R11 K19 [task.wait]
      119 CALL                             R11 0 0
      120 FORNLOOP                         R5
      121 RETURN                           R0 0
      122 GETUPVAL                         R3 0
      123 MOVE                             R4 R0
      124 GETTABLEKS                       R5 R2 K2 ["Parent"]
      126 CALL                             R3 2 0
      127 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETTABLEKS                       R4 R0 K0 ["Parent"]
        4 FASTPCALL                        pcall 3 ; [+2]
        5 GETIMPORT                        R1 K2 [pcall]
        7 CALL                             R1 3 0
        8 GETUPVAL                         R1 1
        9 NAMECALL                         R1 R1 K3 ["WaitForInputEventsProcessed"]
       11 CALL                             R1 1 0
       12 GETTABLEKS                       R2 R0 K4 ["AbsolutePosition"]
       14 GETTABLEKS                       R4 R0 K6 ["AbsoluteSize"]
       16 DIVK                             R3 R4 K5 [2]
       17 ADD                              R1 R2 R3
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R4 R1 K7 ["X"]
       21 GETTABLEKS                       R5 R1 K8 ["Y"]
       23 LOADNIL                          R6
       24 NAMECALL                         R2 R2 K9 ["SendMouseMoveEvent"]
       26 CALL                             R2 4 0
       27 GETUPVAL                         R2 1
       28 NAMECALL                         R2 R2 K3 ["WaitForInputEventsProcessed"]
       30 CALL                             R2 1 0
       31 GETUPVAL                         R2 1
       32 GETTABLEKS                       R4 R1 K7 ["X"]
       34 GETTABLEKS                       R5 R1 K8 ["Y"]
       36 LOADN                            R6 0
       37 LOADB                            R7 1
       38 LOADNIL                          R8
       39 LOADN                            R9 1
       40 NAMECALL                         R2 R2 K10 ["SendMouseButtonEvent"]
       42 CALL                             R2 7 0
       43 GETUPVAL                         R2 1
       44 NAMECALL                         R2 R2 K3 ["WaitForInputEventsProcessed"]
       46 CALL                             R2 1 0
       47 GETUPVAL                         R2 1
       48 GETTABLEKS                       R4 R1 K7 ["X"]
       50 GETTABLEKS                       R5 R1 K8 ["Y"]
       52 LOADN                            R6 0
       53 LOADB                            R7 0
       54 LOADNIL                          R8
       55 LOADN                            R9 1
       56 NAMECALL                         R2 R2 K10 ["SendMouseButtonEvent"]
       58 CALL                             R2 7 0
       59 GETUPVAL                         R2 1
       60 NAMECALL                         R2 R2 K3 ["WaitForInputEventsProcessed"]
       62 CALL                             R2 1 0
       63 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["VirtualInputManager"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_0]
        8 CAPTURE                          VAL R1
        9 DUPCLOSURE                       R2 K5 [PROTO_1]
       10 CAPTURE                          VAL R1
       11 CAPTURE                          VAL R0
       12 RETURN                           R2 1
