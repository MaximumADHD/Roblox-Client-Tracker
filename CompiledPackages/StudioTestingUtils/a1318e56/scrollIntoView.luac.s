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
       20 JUMPIFNOT                        R3 ; [+106]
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
      110 JUMPIFLE                         R11 R12 ; [+10]
      112 GETTABLEKS                       R12 R2 K7 ["CanvasPosition"]
      114 ADD                              R11 R12 R10
      115 SETTABLEKS                       R11 R2 K7 ["CanvasPosition"]
      117 GETIMPORT                        R11 K19 [task.wait]
      119 CALL                             R11 0 0
      120 FORNLOOP                         R5
      121 GETUPVAL                         R5 0
      122 MOVE                             R6 R0
      123 GETTABLEKS                       R7 R2 K2 ["Parent"]
      125 CALL                             R5 2 0
      126 RETURN                           R0 0
      127 GETUPVAL                         R3 0
      128 MOVE                             R4 R0
      129 GETTABLEKS                       R5 R2 K2 ["Parent"]
      131 CALL                             R3 2 0
      132 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 CAPTURE                          VAL R0
        3 RETURN                           R0 1
