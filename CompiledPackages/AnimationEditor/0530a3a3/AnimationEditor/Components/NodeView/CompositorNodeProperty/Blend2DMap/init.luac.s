PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeAbsoluteSize"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["observeZoomRatio"]
        8 MOVE                             R3 R0
        9 CALL                             R2 1 1
       10 JUMPIFEQKNIL                     R1 ; [+4]
       12 LOADN                            R3 0
       13 JUMPIFNOTLE                      R2 R3 ; [+3]
       15 LOADN                            R3 0
       16 RETURN                           R3 1
       17 GETTABLEKS                       R4 R1 K2 ["X"]
       19 DIV                              R3 R4 R2
       20 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeAbsoluteSize"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 LOADB                            R2 0
        6 JUMPIFEQKNIL                     R1 ; [+14]
        8 LOADB                            R2 0
        9 GETTABLEKS                       R3 R1 K1 ["X"]
       11 LOADN                            R4 0
       12 JUMPIFNOTLT                      R4 R3 ; [+8]
       14 GETTABLEKS                       R3 R1 K2 ["Y"]
       16 LOADN                            R4 0
       17 JUMPIFLT                         R4 R3 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeZoomRatio"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 LOADN                            R2 0
        6 JUMPIFNOTLE                      R1 R2 ; [+3]
        8 LOADN                            R2 1
        9 RETURN                           R2 1
       10 DIVRK                            R2 K1 [1] R1
       11 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeZoomRatio"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 SUBRK                            R3 K2 [0.6] R1
        6 DIVK                             R2 R3 K1 [0.39999999999999997]
        7 LOADN                            R5 0
        8 LOADN                            R6 1
        9 FASTCALL3                        MATH_CLAMP R2 R5 R6
       11 MOVE                             R4 R2
       12 GETIMPORT                        R3 K5 [math.clamp]
       14 CALL                             R3 3 1
       15 RETURN                           R3 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["InputMode"]
        3 GETIMPORT                        R1 K4 [Enum.AnimationNodeBlend2DInputMode.Cartesian]
        5 JUMPIFNOTEQ                      R0 R1 ; [+8]
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K5 ["Position"]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K6 ["Pins"]
       13 RETURN                           R0 2
       14 GETUPVAL                         R0 1
       15 GETTABLEKS                       R0 R0 K7 ["toCartesian"]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K5 ["Position"]
       20 JUMPIF                           R1 ; [+5]
       21 GETIMPORT                        R1 K10 [Vector2.new]
       23 LOADN                            R2 0
       24 LOADN                            R3 0
       25 CALL                             R1 2 1
       26 CALL                             R0 1 1
       27 NEWTABLE                         R1 0 0
       29 GETUPVAL                         R2 0
       30 GETTABLEKS                       R2 R2 K6 ["Pins"]
       32 LOADNIL                          R3
       33 LOADNIL                          R4
       34 FORGPREP                         R2
       35 GETUPVAL                         R7 1
       36 GETTABLEKS                       R7 R7 K7 ["toCartesian"]
       38 MOVE                             R8 R6
       39 CALL                             R7 1 1
       40 SETTABLE                         R7 R1 R5
       41 FORGLOOP                         R2 2 ; [-7]
       43 RETURN                           R0 2

PROTO_9:
        0 GETTABLEKS                       R5 R1 K0 ["Y"]
        2 FASTCALL1                        MATH_ABS R5 ; [+2]
        3 GETIMPORT                        R4 K3 [math.abs]
        5 CALL                             R4 1 1
        6 FASTCALL2                        MATH_MAX R0 R4 ; [+4]
        8 MOVE                             R3 R0
        9 GETIMPORT                        R2 K5 [math.max]
       11 CALL                             R2 2 1
       12 RETURN                           R2 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["MaxRadius"]
        5 RETURN                           R0 1
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K1 ["InputMode"]
        9 GETIMPORT                        R1 K5 [Enum.AnimationNodeBlend2DInputMode.Cartesian]
       11 JUMPIFNOTEQ                      R0 R1 ; [+3]
       13 LOADN                            R0 0
       14 RETURN                           R0 1
       15 GETUPVAL                         R0 2
       16 GETTABLEKS                       R0 R0 K6 ["reduce"]
       18 GETUPVAL                         R1 1
       19 GETTABLEKS                       R1 R1 K7 ["Pins"]
       21 DUPCLOSURE                       R2 K8 [PROTO_9]
       22 LOADN                            R3 0
       23 CALL                             R0 3 1
       24 JUMPIFNOTEQKN                    R0 K9 [0] ; [+2]
       26 LOADN                            R0 1
       27 RETURN                           R0 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+7]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["Extents"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["GraphRect"]
        8 RETURN                           R0 2
        9 GETUPVAL                         R0 1
       10 GETTABLEKS                       R0 R0 K2 ["current"]
       12 JUMPIFNOT                        R0 ; [+14]
       13 GETUPVAL                         R0 1
       14 GETTABLEKS                       R0 R0 K2 ["current"]
       16 GETTABLEKS                       R0 R0 K3 ["X"]
       18 JUMPIFEQKN                       R0 K4 [0] ; [+8]
       20 GETUPVAL                         R0 1
       21 GETTABLEKS                       R0 R0 K2 ["current"]
       23 GETTABLEKS                       R0 R0 K5 ["Y"]
       25 JUMPIFNOTEQKN                    R0 K4 [0] ; [+4]
       27 GETUPVAL                         R0 2
       28 GETUPVAL                         R1 2
       29 RETURN                           R0 2
       30 LOADNIL                          R0
       31 LOADNIL                          R1
       32 GETIMPORT                        R2 K8 [Vector2.new]
       34 LOADN                            R3 -1
       35 LOADN                            R4 -1
       36 CALL                             R2 2 1
       37 MOVE                             R0 R2
       38 GETIMPORT                        R2 K8 [Vector2.new]
       40 LOADN                            R3 1
       41 LOADN                            R4 1
       42 CALL                             R2 2 1
       43 MOVE                             R1 R2
       44 GETUPVAL                         R2 3
       45 GETTABLEKS                       R2 R2 K9 ["InputMode"]
       47 GETIMPORT                        R3 K13 [Enum.AnimationNodeBlend2DInputMode.Polar]
       49 JUMPIFNOTEQ                      R2 R3 ; [+16]
       51 GETIMPORT                        R2 K8 [Vector2.new]
       53 GETUPVAL                         R4 4
       54 MINUS                            R3 R4
       55 GETUPVAL                         R5 4
       56 MINUS                            R4 R5
       57 CALL                             R2 2 1
       58 MOVE                             R0 R2
       59 GETIMPORT                        R2 K8 [Vector2.new]
       61 GETUPVAL                         R3 4
       62 GETUPVAL                         R4 4
       63 CALL                             R2 2 1
       64 MOVE                             R1 R2
       65 JUMP                             ; [+131]
       66 GETUPVAL                         R3 5
       67 LENGTH                           R2 R3
       68 LOADN                            R3 0
       69 JUMPIFNOTLT                      R3 R2 ; [+127]
       71 GETIMPORT                        R2 K8 [Vector2.new]
       73 LOADK                            R3 K14 [Infinity]
       74 LOADK                            R4 K14 [Infinity]
       75 CALL                             R2 2 1
       76 MOVE                             R0 R2
       77 GETIMPORT                        R2 K8 [Vector2.new]
       79 LOADK                            R3 K15 [-Infinity]
       80 LOADK                            R4 K15 [-Infinity]
       81 CALL                             R2 2 1
       82 MOVE                             R1 R2
       83 GETUPVAL                         R2 5
       84 LOADNIL                          R3
       85 LOADNIL                          R4
       86 FORGPREP                         R2
       87 GETIMPORT                        R7 K8 [Vector2.new]
       89 GETTABLEKS                       R9 R0 K3 ["X"]
       91 GETTABLEKS                       R10 R6 K3 ["X"]
       93 FASTCALL2                        MATH_MIN R9 R10 ; [+3]
       95 GETIMPORT                        R8 K18 [math.min]
       97 CALL                             R8 2 1
       98 GETTABLEKS                       R10 R0 K5 ["Y"]
      100 GETTABLEKS                       R11 R6 K5 ["Y"]
      102 FASTCALL2                        MATH_MIN R10 R11 ; [+3]
      104 GETIMPORT                        R9 K18 [math.min]
      106 CALL                             R9 2 1
      107 CALL                             R7 2 1
      108 MOVE                             R0 R7
      109 GETIMPORT                        R7 K8 [Vector2.new]
      111 GETTABLEKS                       R9 R1 K3 ["X"]
      113 GETTABLEKS                       R10 R6 K3 ["X"]
      115 FASTCALL2                        MATH_MAX R9 R10 ; [+3]
      117 GETIMPORT                        R8 K20 [math.max]
      119 CALL                             R8 2 1
      120 GETTABLEKS                       R10 R1 K5 ["Y"]
      122 GETTABLEKS                       R11 R6 K5 ["Y"]
      124 FASTCALL2                        MATH_MAX R10 R11 ; [+3]
      126 GETIMPORT                        R9 K20 [math.max]
      128 CALL                             R9 2 1
      129 CALL                             R7 2 1
      130 MOVE                             R1 R7
      131 FORGLOOP                         R2 2 ; [-45]
      133 GETTABLEKS                       R2 R0 K3 ["X"]
      135 GETTABLEKS                       R3 R1 K3 ["X"]
      137 JUMPIFNOTEQ                      R2 R3 ; [+27]
      139 GETIMPORT                        R2 K8 [Vector2.new]
      141 GETTABLEKS                       R4 R0 K3 ["X"]
      143 GETUPVAL                         R6 2
      144 GETTABLEKS                       R6 R6 K22 ["Width"]
      146 DIVK                             R5 R6 K21 [2]
      147 SUB                              R3 R4 R5
      148 GETTABLEKS                       R4 R0 K5 ["Y"]
      150 CALL                             R2 2 1
      151 MOVE                             R0 R2
      152 GETIMPORT                        R2 K8 [Vector2.new]
      154 GETTABLEKS                       R4 R1 K3 ["X"]
      156 GETUPVAL                         R6 2
      157 GETTABLEKS                       R6 R6 K22 ["Width"]
      159 DIVK                             R5 R6 K21 [2]
      160 ADD                              R3 R4 R5
      161 GETTABLEKS                       R4 R1 K5 ["Y"]
      163 CALL                             R2 2 1
      164 MOVE                             R1 R2
      165 GETTABLEKS                       R2 R0 K5 ["Y"]
      167 GETTABLEKS                       R3 R1 K5 ["Y"]
      169 JUMPIFNOTEQ                      R2 R3 ; [+27]
      171 GETIMPORT                        R2 K8 [Vector2.new]
      173 GETTABLEKS                       R3 R0 K3 ["X"]
      175 GETTABLEKS                       R5 R0 K5 ["Y"]
      177 GETUPVAL                         R7 2
      178 GETTABLEKS                       R7 R7 K23 ["Height"]
      180 DIVK                             R6 R7 K21 [2]
      181 SUB                              R4 R5 R6
      182 CALL                             R2 2 1
      183 MOVE                             R0 R2
      184 GETIMPORT                        R2 K8 [Vector2.new]
      186 GETTABLEKS                       R3 R1 K3 ["X"]
      188 GETTABLEKS                       R5 R1 K5 ["Y"]
      190 GETUPVAL                         R7 2
      191 GETTABLEKS                       R7 R7 K23 ["Height"]
      193 DIVK                             R6 R7 K21 [2]
      194 ADD                              R4 R5 R6
      195 CALL                             R2 2 1
      196 MOVE                             R1 R2
      197 ADD                              R3 R0 R1
      198 DIVK                             R2 R3 K21 [2]
      199 SUB                              R5 R1 R0
      200 GETUPVAL                         R7 1
      201 GETTABLEKS                       R7 R7 K2 ["current"]
      203 GETTABLEKS                       R7 R7 K3 ["X"]
      205 LOADN                            R9 2
      206 GETUPVAL                         R10 6
      207 MUL                              R8 R9 R10
      208 ADD                              R6 R7 R8
      209 MUL                              R4 R5 R6
      210 GETUPVAL                         R5 1
      211 GETTABLEKS                       R5 R5 K2 ["current"]
      213 GETTABLEKS                       R5 R5 K3 ["X"]
      215 DIV                              R3 R4 R5
      216 GETIMPORT                        R4 K25 [Rect.new]
      218 MOVE                             R5 R0
      219 MOVE                             R6 R1
      220 CALL                             R4 2 1
      221 GETIMPORT                        R5 K25 [Rect.new]
      223 DIVK                             R7 R3 K21 [2]
      224 SUB                              R6 R2 R7
      225 DIVK                             R8 R3 K21 [2]
      226 ADD                              R7 R2 R8
      227 CALL                             R5 2 -1
      228 RETURN                           R4 -1

PROTO_12:
        0 JUMPIFNOT                        R0 ; [+13]
        1 GETUPVAL                         R1 0
        2 DUPTABLE                         R2 K3 [{"Extents", "GraphRect", "MaxRadius"}]
        3 GETUPVAL                         R3 1
        4 SETTABLEKS                       R3 R2 K0 ["Extents"]
        6 GETUPVAL                         R3 2
        7 SETTABLEKS                       R3 R2 K1 ["GraphRect"]
        9 GETUPVAL                         R3 3
       10 SETTABLEKS                       R3 R2 K2 ["MaxRadius"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 0
       15 LOADNIL                          R2
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 JUMPIFNOT                        R2 ; [+4]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["current"]
        7 JUMPIF                           R2 ; [+3]
        8 GETIMPORT                        R2 K3 [Vector2.zero]
       10 RETURN                           R2 1
       11 GETTABLEKS                       R4 R0 K4 ["X"]
       13 GETUPVAL                         R5 1
       14 GETTABLEKS                       R5 R5 K0 ["current"]
       16 GETTABLEKS                       R5 R5 K4 ["X"]
       18 SUB                              R3 R4 R5
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K0 ["current"]
       22 GETTABLEKS                       R4 R4 K4 ["X"]
       24 DIV                              R2 R3 R4
       25 GETTABLEKS                       R5 R0 K5 ["Y"]
       27 GETUPVAL                         R6 1
       28 GETTABLEKS                       R6 R6 K0 ["current"]
       30 GETTABLEKS                       R6 R6 K5 ["Y"]
       32 SUB                              R4 R5 R6
       33 GETUPVAL                         R5 0
       34 GETTABLEKS                       R5 R5 K0 ["current"]
       36 GETTABLEKS                       R5 R5 K5 ["Y"]
       38 DIV                              R3 R4 R5
       39 GETUPVAL                         R5 2
       40 GETTABLEKS                       R5 R5 K6 ["Min"]
       42 GETTABLEKS                       R5 R5 K4 ["X"]
       44 GETUPVAL                         R7 2
       45 GETTABLEKS                       R7 R7 K7 ["Width"]
       47 MUL                              R6 R2 R7
       48 ADD                              R4 R5 R6
       49 GETUPVAL                         R6 2
       50 GETTABLEKS                       R6 R6 K8 ["Max"]
       52 GETTABLEKS                       R6 R6 K5 ["Y"]
       54 GETUPVAL                         R8 2
       55 GETTABLEKS                       R8 R8 K9 ["Height"]
       57 MUL                              R7 R3 R8
       58 SUB                              R5 R6 R7
       59 GETUPVAL                         R6 3
       60 GETTABLEKS                       R6 R6 K10 ["InputMode"]
       62 GETIMPORT                        R7 K14 [Enum.AnimationNodeBlend2DInputMode.Cartesian]
       64 JUMPIFNOTEQ                      R6 R7 ; [+79]
       66 GETUPVAL                         R6 4
       67 GETTABLEKS                       R6 R6 K15 ["isShiftPressed"]
       69 CALL                             R6 0 1
       70 JUMPIFNOT                        R6 ; [+32]
       71 GETUPVAL                         R6 5
       72 GETTABLEKS                       R6 R6 K16 ["roundStep"]
       74 MOVE                             R7 R4
       75 GETUPVAL                         R8 6
       76 GETTABLEKS                       R8 R8 K6 ["Min"]
       78 GETTABLEKS                       R8 R8 K4 ["X"]
       80 GETUPVAL                         R9 6
       81 GETTABLEKS                       R9 R9 K8 ["Max"]
       83 GETTABLEKS                       R9 R9 K4 ["X"]
       85 CALL                             R6 3 1
       86 MOVE                             R4 R6
       87 GETUPVAL                         R6 5
       88 GETTABLEKS                       R6 R6 K16 ["roundStep"]
       90 MOVE                             R7 R5
       91 GETUPVAL                         R8 6
       92 GETTABLEKS                       R8 R8 K6 ["Min"]
       94 GETTABLEKS                       R8 R8 K5 ["Y"]
       96 GETUPVAL                         R9 6
       97 GETTABLEKS                       R9 R9 K8 ["Max"]
       99 GETTABLEKS                       R9 R9 K5 ["Y"]
      101 CALL                             R6 3 1
      102 MOVE                             R5 R6
      103 JUMPIFNOT                        R1 ; [+34]
      104 GETUPVAL                         R8 6
      105 GETTABLEKS                       R8 R8 K6 ["Min"]
      107 GETTABLEKS                       R8 R8 K4 ["X"]
      109 GETUPVAL                         R9 6
      110 GETTABLEKS                       R9 R9 K8 ["Max"]
      112 GETTABLEKS                       R9 R9 K4 ["X"]
      114 FASTCALL3                        MATH_CLAMP R4 R8 R9
      116 MOVE                             R7 R4
      117 GETIMPORT                        R6 K19 [math.clamp]
      119 CALL                             R6 3 1
      120 MOVE                             R4 R6
      121 GETUPVAL                         R8 6
      122 GETTABLEKS                       R8 R8 K6 ["Min"]
      124 GETTABLEKS                       R8 R8 K5 ["Y"]
      126 GETUPVAL                         R9 6
      127 GETTABLEKS                       R9 R9 K8 ["Max"]
      129 GETTABLEKS                       R9 R9 K5 ["Y"]
      131 FASTCALL3                        MATH_CLAMP R5 R8 R9
      133 MOVE                             R7 R5
      134 GETIMPORT                        R6 K19 [math.clamp]
      136 CALL                             R6 3 1
      137 MOVE                             R5 R6
      138 GETIMPORT                        R6 K21 [Vector2.new]
      140 MOVE                             R7 R4
      141 MOVE                             R8 R5
      142 CALL                             R6 2 -1
      143 RETURN                           R6 -1
      144 GETUPVAL                         R6 3
      145 GETTABLEKS                       R6 R6 K10 ["InputMode"]
      147 GETIMPORT                        R7 K23 [Enum.AnimationNodeBlend2DInputMode.Polar]
      149 JUMPIFNOTEQ                      R6 R7 ; [+51]
      151 GETIMPORT                        R6 K21 [Vector2.new]
      153 MOVE                             R7 R4
      154 MOVE                             R8 R5
      155 CALL                             R6 2 1
      156 GETTABLEKS                       R6 R6 K24 ["Magnitude"]
      158 FASTCALL2                        MATH_ATAN2 R4 R5 ; [+5]
      160 MOVE                             R9 R4
      161 MOVE                             R10 R5
      162 GETIMPORT                        R8 K26 [math.atan2]
      164 CALL                             R8 2 1
      165 MINUS                            R7 R8
      166 GETUPVAL                         R8 4
      167 GETTABLEKS                       R8 R8 K15 ["isShiftPressed"]
      169 CALL                             R8 0 1
      170 JUMPIFNOT                        R8 ; [+14]
      171 GETUPVAL                         R8 5
      172 GETTABLEKS                       R8 R8 K16 ["roundStep"]
      174 MOVE                             R9 R6
      175 LOADN                            R10 0
      176 GETUPVAL                         R11 7
      177 CALL                             R8 3 1
      178 MOVE                             R6 R8
      179 DIVK                             R9 R7 K27 [0.7853981633974483]
      180 FASTCALL1                        MATH_ROUND R9 ; [+2]
      181 GETIMPORT                        R8 K29 [math.round]
      183 CALL                             R8 1 1
      184 MULK                             R7 R8 K27 [0.7853981633974483]
      185 JUMPIFNOT                        R1 ; [+9]
      186 LOADN                            R10 0
      187 GETUPVAL                         R11 7
      188 FASTCALL3                        MATH_CLAMP R6 R10 R11
      190 MOVE                             R9 R6
      191 GETIMPORT                        R8 K19 [math.clamp]
      193 CALL                             R8 3 1
      194 MOVE                             R6 R8
      195 GETIMPORT                        R8 K21 [Vector2.new]
      197 MOVE                             R9 R7
      198 MOVE                             R10 R6
      199 CALL                             R8 2 -1
      200 RETURN                           R8 -1
      201 GETIMPORT                        R6 K31 [error]
      203 LOADK                            R8 K32 ["Unknown input mode: "]
      204 GETUPVAL                         R10 3
      205 GETTABLEKS                       R10 R10 K10 ["InputMode"]
      207 FASTCALL1                        TOSTRING R10 ; [+2]
      208 GETIMPORT                        R9 K34 [tostring]
      210 CALL                             R9 1 1
      211 CONCAT                           R7 R8 R9
      212 CALL                             R6 1 0
      213 RETURN                           R0 0

PROTO_14:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 JUMPIFEQKNIL                     R1 ; [+52]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K0 ["createElement"]
        8 GETUPVAL                         R2 2
        9 DUPTABLE                         R3 K20 [{["AbsToMap"], ["Clamp"] = True, ["Color3"], ["Extents"], ["Image"] = "rbxasset://textures/AnimLibrary/BlendMapCursor.png", ["Index"] = 0, ["InputMode"], ["LockExtents"], ["MaxRadius"], ["Mode"], ["OnPinDragged"], ["Position"], ["ZIndex"] = 4, ["Size"] = 12}]
       10 GETUPVAL                         R4 3
       11 SETTABLEKS                       R4 R3 K1 ["AbsToMap"]
       13 GETUPVAL                         R4 4
       14 GETTABLEKS                       R4 R4 K21 ["Color"]
       16 GETTABLEKS                       R4 R4 K22 ["System"]
       18 GETTABLEKS                       R4 R4 K23 ["Warning"]
       20 GETTABLEKS                       R4 R4 K4 ["Color3"]
       22 SETTABLEKS                       R4 R3 K4 ["Color3"]
       24 GETUPVAL                         R4 5
       25 SETTABLEKS                       R4 R3 K5 ["Extents"]
       27 GETUPVAL                         R4 6
       28 GETTABLEKS                       R4 R4 K10 ["InputMode"]
       30 SETTABLEKS                       R4 R3 K10 ["InputMode"]
       32 GETUPVAL                         R4 7
       33 SETTABLEKS                       R4 R3 K11 ["LockExtents"]
       35 GETUPVAL                         R4 8
       36 SETTABLEKS                       R4 R3 K12 ["MaxRadius"]
       38 GETUPVAL                         R4 9
       39 GETTABLEKS                       R4 R4 K24 ["DRAGGABLE_PIN_MODES"]
       41 GETTABLEKS                       R4 R4 K25 ["Blend2D"]
       43 SETTABLEKS                       R4 R3 K13 ["Mode"]
       45 GETUPVAL                         R4 6
       46 GETTABLEKS                       R4 R4 K14 ["OnPinDragged"]
       48 SETTABLEKS                       R4 R3 K14 ["OnPinDragged"]
       50 GETUPVAL                         R4 0
       51 SETTABLEKS                       R4 R3 K15 ["Position"]
       53 CALL                             R1 2 1
       54 SETTABLEKS                       R1 R0 K26 ["current"]
       56 GETUPVAL                         R1 10
       57 LOADNIL                          R2
       58 LOADNIL                          R3
       59 FORGPREP                         R1
       60 LOADK                            R7 K27 ["point-"]
       61 FASTCALL1                        TOSTRING R4 ; [+3]
       62 MOVE                             R9 R4
       63 GETIMPORT                        R8 K29 [tostring]
       65 CALL                             R8 1 1
       66 CONCAT                           R6 R7 R8
       67 GETUPVAL                         R7 1
       68 GETTABLEKS                       R7 R7 K0 ["createElement"]
       70 GETUPVAL                         R8 2
       71 DUPTABLE                         R9 K34 [{["AbsToMap"], ["Clamp"] = False, ["Color3"], ["Extents"], ["Index"], ["InputMode"], ["Label"], ["LockExtents"], ["MaxRadius"], ["Mode"], ["OnPinDragged"], ["Position"], ["ZIndex"] = 3, ["Size"] = 8}]
       72 GETUPVAL                         R10 3
       73 SETTABLEKS                       R10 R9 K1 ["AbsToMap"]
       75 GETUPVAL                         R10 11
       76 SETTABLEKS                       R10 R9 K4 ["Color3"]
       78 GETUPVAL                         R10 5
       79 SETTABLEKS                       R10 R9 K5 ["Extents"]
       81 SETTABLEKS                       R4 R9 K8 ["Index"]
       83 GETUPVAL                         R10 6
       84 GETTABLEKS                       R10 R10 K10 ["InputMode"]
       86 SETTABLEKS                       R10 R9 K10 ["InputMode"]
       88 GETUPVAL                         R11 6
       89 GETTABLEKS                       R11 R11 K35 ["PinLabels"]
       91 JUMPIFNOT                        R11 ; [+5]
       92 GETUPVAL                         R11 6
       93 GETTABLEKS                       R11 R11 K35 ["PinLabels"]
       95 GETTABLE                         R10 R11 R4
       96 JUMP                             ; [+1]
       97 LOADNIL                          R10
       98 SETTABLEKS                       R10 R9 K31 ["Label"]
      100 GETUPVAL                         R10 7
      101 SETTABLEKS                       R10 R9 K11 ["LockExtents"]
      103 GETUPVAL                         R10 8
      104 SETTABLEKS                       R10 R9 K12 ["MaxRadius"]
      106 GETUPVAL                         R10 9
      107 GETTABLEKS                       R10 R10 K24 ["DRAGGABLE_PIN_MODES"]
      109 GETTABLEKS                       R10 R10 K25 ["Blend2D"]
      111 SETTABLEKS                       R10 R9 K13 ["Mode"]
      113 GETUPVAL                         R10 6
      114 GETTABLEKS                       R10 R10 K14 ["OnPinDragged"]
      116 SETTABLEKS                       R10 R9 K14 ["OnPinDragged"]
      118 SETTABLEKS                       R5 R9 K15 ["Position"]
      120 CALL                             R7 2 1
      121 SETTABLE                         R7 R0 R6
      122 FORGLOOP                         R1 2 ; [-63]
      124 RETURN                           R0 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["beginUndoTransaction"]
        3 LOADK                            R3 K1 ["Blend2DMap Drag"]
        4 CALL                             R2 1 0
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R1
        7 LOADB                            R4 1
        8 CALL                             R2 2 1
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K2 ["OnPinDragged"]
       12 JUMPIFNOT                        R3 ; [+6]
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K2 ["OnPinDragged"]
       16 LOADN                            R4 0
       17 MOVE                             R5 R2
       18 CALL                             R3 2 0
       19 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 LOADB                            R4 1
        3 CALL                             R2 2 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["OnPinDragged"]
        7 JUMPIFNOT                        R3 ; [+6]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K0 ["OnPinDragged"]
       11 LOADN                            R4 0
       12 MOVE                             R5 R2
       13 CALL                             R3 2 0
       14 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["finishUndoTransaction"]
        3 CALL                             R2 0 0
        4 RETURN                           R0 0

PROTO_18:
        0 GETIMPORT                        R1 K2 [UDim2.new]
        2 LOADN                            R2 1
        3 LOADN                            R3 0
        4 LOADN                            R4 0
        5 MOVE                             R5 R0
        6 CALL                             R1 4 -1
        7 RETURN                           R1 -1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R4 R2 K2 ["observeAbsoluteSize"]
       11 CALL                             R3 1 1
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R5 R2 K3 ["observeAbsolutePosition"]
       15 CALL                             R4 1 1
       16 GETUPVAL                         R5 3
       17 GETTABLEKS                       R5 R5 K4 ["useContext"]
       19 GETUPVAL                         R6 4
       20 GETTABLEKS                       R6 R6 K5 ["Context"]
       22 CALL                             R5 1 1
       23 GETUPVAL                         R6 3
       24 GETTABLEKS                       R6 R6 K4 ["useContext"]
       26 GETUPVAL                         R7 5
       27 GETTABLEKS                       R7 R7 K6 ["ModifierKeysContext"]
       29 GETTABLEKS                       R7 R7 K5 ["Context"]
       31 CALL                             R6 1 1
       32 GETUPVAL                         R7 3
       33 GETTABLEKS                       R7 R7 K4 ["useContext"]
       35 GETUPVAL                         R8 5
       36 GETTABLEKS                       R8 R8 K7 ["ViewportRectContext"]
       38 GETTABLEKS                       R8 R8 K5 ["Context"]
       40 CALL                             R7 1 1
       41 GETUPVAL                         R8 3
       42 GETTABLEKS                       R8 R8 K8 ["useMemo"]
       44 NEWCLOSURE                       R9 P0
       45 CAPTURE                          UPVAL U6
       46 CAPTURE                          VAL R2
       47 CAPTURE                          VAL R7
       48 NEWTABLE                         R10 0 2
       50 GETTABLEKS                       R11 R2 K2 ["observeAbsoluteSize"]
       52 GETTABLEKS                       R12 R7 K9 ["observeZoomRatio"]
       54 SETLIST                          R10 R11 2 [1]
       56 CALL                             R8 2 1
       57 GETUPVAL                         R9 7
       58 GETTABLEKS                       R9 R9 K10 ["useSignalBinding"]
       60 MOVE                             R10 R8
       61 CALL                             R9 1 1
       62 GETUPVAL                         R10 3
       63 GETTABLEKS                       R10 R10 K8 ["useMemo"]
       65 NEWCLOSURE                       R11 P1
       66 CAPTURE                          UPVAL U6
       67 CAPTURE                          VAL R2
       68 NEWTABLE                         R12 0 1
       70 GETTABLEKS                       R13 R2 K2 ["observeAbsoluteSize"]
       72 SETLIST                          R12 R13 1 [1]
       74 CALL                             R10 2 1
       75 GETUPVAL                         R11 7
       76 GETTABLEKS                       R11 R11 K11 ["useSignalState"]
       78 MOVE                             R12 R10
       79 CALL                             R11 1 1
       80 GETUPVAL                         R12 3
       81 GETTABLEKS                       R12 R12 K8 ["useMemo"]
       83 NEWCLOSURE                       R13 P2
       84 CAPTURE                          UPVAL U6
       85 CAPTURE                          VAL R7
       86 NEWTABLE                         R14 0 1
       88 GETTABLEKS                       R15 R7 K9 ["observeZoomRatio"]
       90 SETLIST                          R14 R15 1 [1]
       92 CALL                             R12 2 1
       93 GETUPVAL                         R13 3
       94 GETTABLEKS                       R13 R13 K8 ["useMemo"]
       96 NEWCLOSURE                       R14 P3
       97 CAPTURE                          UPVAL U6
       98 CAPTURE                          VAL R7
       99 NEWTABLE                         R15 0 1
      101 GETTABLEKS                       R16 R7 K9 ["observeZoomRatio"]
      103 SETLIST                          R15 R16 1 [1]
      105 CALL                             R13 2 1
      106 GETUPVAL                         R14 7
      107 GETTABLEKS                       R14 R14 K10 ["useSignalBinding"]
      109 MOVE                             R15 R13
      110 CALL                             R14 1 1
      111 GETTABLEKS                       R15 R1 K12 ["Color"]
      113 GETTABLEKS                       R15 R15 K13 ["Stroke"]
      115 GETTABLEKS                       R15 R15 K14 ["Default"]
      117 GETTABLEKS                       R15 R15 K15 ["Color3"]
      119 GETTABLEKS                       R17 R1 K12 ["Color"]
      121 GETTABLEKS                       R17 R17 K16 ["Surface"]
      123 GETTABLEKS                       R17 R17 K17 ["Surface_0"]
      125 GETTABLEKS                       R17 R17 K15 ["Color3"]
      127 LOADK                            R18 K18 [0.75]
      128 NAMECALL                         R15 R15 K19 ["Lerp"]
      130 CALL                             R15 3 1
      131 GETTABLEKS                       R16 R1 K12 ["Color"]
      133 GETTABLEKS                       R16 R16 K13 ["Stroke"]
      135 GETTABLEKS                       R16 R16 K14 ["Default"]
      137 GETTABLEKS                       R16 R16 K15 ["Color3"]
      139 GETTABLEKS                       R18 R1 K12 ["Color"]
      141 GETTABLEKS                       R18 R18 K16 ["Surface"]
      143 GETTABLEKS                       R18 R18 K17 ["Surface_0"]
      145 GETTABLEKS                       R18 R18 K15 ["Color3"]
      147 LOADK                            R19 K20 [0.25]
      148 NAMECALL                         R16 R16 K19 ["Lerp"]
      150 CALL                             R16 3 1
      151 GETTABLEKS                       R17 R1 K12 ["Color"]
      153 GETTABLEKS                       R17 R17 K13 ["Stroke"]
      155 GETTABLEKS                       R17 R17 K14 ["Default"]
      157 GETTABLEKS                       R17 R17 K15 ["Color3"]
      159 GETTABLEKS                       R19 R1 K12 ["Color"]
      161 GETTABLEKS                       R19 R19 K16 ["Surface"]
      163 GETTABLEKS                       R19 R19 K17 ["Surface_0"]
      165 GETTABLEKS                       R19 R19 K15 ["Color3"]
      167 LOADK                            R20 K21 [0.6]
      168 NAMECALL                         R17 R17 K19 ["Lerp"]
      170 CALL                             R17 3 1
      171 GETUPVAL                         R18 3
      172 GETTABLEKS                       R18 R18 K22 ["useState"]
      174 LOADNIL                          R19
      175 CALL                             R18 1 2
      176 GETTABLEKS                       R21 R0 K24 ["Padding"]
      178 ORK                              R20 R21 K23 [15]
      179 GETUPVAL                         R21 3
      180 GETTABLEKS                       R21 R21 K8 ["useMemo"]
      182 NEWCLOSURE                       R22 P4
      183 CAPTURE                          VAL R0
      184 CAPTURE                          UPVAL U8
      185 NEWTABLE                         R23 0 3
      187 GETTABLEKS                       R24 R0 K25 ["Position"]
      189 GETTABLEKS                       R25 R0 K26 ["Pins"]
      191 GETTABLEKS                       R26 R0 K27 ["InputMode"]
      193 SETLIST                          R23 R24 3 [1]
      195 CALL                             R21 2 2
      196 GETUPVAL                         R23 3
      197 GETTABLEKS                       R23 R23 K8 ["useMemo"]
      199 NEWCLOSURE                       R24 P5
      200 CAPTURE                          VAL R18
      201 CAPTURE                          VAL R0
      202 CAPTURE                          UPVAL U9
      203 NEWTABLE                         R25 0 3
      205 MOVE                             R26 R18
      206 JUMPIFNOT                        R26 ; [+2]
      207 GETTABLEKS                       R26 R18 K28 ["MaxRadius"]
      209 GETTABLEKS                       R27 R0 K27 ["InputMode"]
      211 GETTABLEKS                       R28 R0 K26 ["Pins"]
      213 SETLIST                          R25 R26 3 [1]
      215 CALL                             R23 2 1
      216 GETUPVAL                         R24 3
      217 GETTABLEKS                       R24 R24 K8 ["useMemo"]
      219 NEWCLOSURE                       R25 P6
      220 CAPTURE                          VAL R18
      221 CAPTURE                          VAL R3
      222 CAPTURE                          UPVAL U10
      223 CAPTURE                          VAL R0
      224 CAPTURE                          VAL R23
      225 CAPTURE                          VAL R22
      226 CAPTURE                          VAL R20
      227 NEWTABLE                         R26 0 8
      229 MOVE                             R27 R18
      230 JUMPIFNOT                        R27 ; [+2]
      231 GETTABLEKS                       R27 R18 K29 ["Extents"]
      233 MOVE                             R28 R18
      234 JUMPIFNOT                        R28 ; [+2]
      235 GETTABLEKS                       R28 R18 K30 ["GraphRect"]
      237 MOVE                             R29 R22
      238 GETTABLEKS                       R30 R0 K27 ["InputMode"]
      240 MOVE                             R31 R23
      241 MOVE                             R32 R20
      242 GETTABLEKS                       R33 R3 K31 ["current"]
      244 MOVE                             R34 R11
      245 SETLIST                          R26 R27 8 [1]
      247 CALL                             R24 2 2
      248 GETUPVAL                         R26 3
      249 GETTABLEKS                       R26 R26 K32 ["useCallback"]
      251 NEWCLOSURE                       R27 P7
      252 CAPTURE                          VAL R19
      253 CAPTURE                          VAL R24
      254 CAPTURE                          VAL R25
      255 CAPTURE                          VAL R23
      256 NEWTABLE                         R28 0 3
      258 MOVE                             R29 R24
      259 MOVE                             R30 R25
      260 MOVE                             R31 R23
      261 SETLIST                          R28 R29 3 [1]
      263 CALL                             R26 2 1
      264 GETUPVAL                         R27 3
      265 GETTABLEKS                       R27 R27 K32 ["useCallback"]
      267 NEWCLOSURE                       R28 P8
      268 CAPTURE                          VAL R3
      269 CAPTURE                          VAL R4
      270 CAPTURE                          VAL R25
      271 CAPTURE                          VAL R0
      272 CAPTURE                          VAL R6
      273 CAPTURE                          UPVAL U8
      274 CAPTURE                          VAL R24
      275 CAPTURE                          VAL R23
      276 NEWTABLE                         R29 0 6
      278 MOVE                             R30 R24
      279 GETTABLEKS                       R31 R3 K31 ["current"]
      281 GETTABLEKS                       R32 R4 K31 ["current"]
      283 MOVE                             R33 R25
      284 GETTABLEKS                       R34 R0 K27 ["InputMode"]
      286 GETTABLEKS                       R35 R6 K33 ["isShiftPressed"]
      288 CALL                             R35 0 -1
      289 SETLIST                          R29 R30 -1 [1]
      291 CALL                             R27 2 1
      292 GETUPVAL                         R28 3
      293 GETTABLEKS                       R28 R28 K8 ["useMemo"]
      295 NEWCLOSURE                       R29 P9
      296 CAPTURE                          VAL R21
      297 CAPTURE                          UPVAL U3
      298 CAPTURE                          UPVAL U11
      299 CAPTURE                          VAL R27
      300 CAPTURE                          VAL R1
      301 CAPTURE                          VAL R24
      302 CAPTURE                          VAL R0
      303 CAPTURE                          VAL R26
      304 CAPTURE                          VAL R23
      305 CAPTURE                          UPVAL U12
      306 CAPTURE                          VAL R22
      307 CAPTURE                          VAL R17
      308 NEWTABLE                         R30 0 8
      310 MOVE                             R31 R24
      311 MOVE                             R32 R26
      312 MOVE                             R33 R23
      313 MOVE                             R34 R21
      314 MOVE                             R35 R22
      315 GETTABLEKS                       R36 R0 K27 ["InputMode"]
      317 GETTABLEKS                       R37 R0 K34 ["OnPinDragged"]
      319 MOVE                             R38 R27
      320 SETLIST                          R30 R31 8 [1]
      322 CALL                             R28 2 1
      323 GETUPVAL                         R29 3
      324 GETTABLEKS                       R29 R29 K32 ["useCallback"]
      326 NEWCLOSURE                       R30 P10
      327 CAPTURE                          VAL R5
      328 CAPTURE                          VAL R27
      329 CAPTURE                          VAL R0
      330 NEWTABLE                         R31 0 3
      332 GETTABLEKS                       R32 R0 K34 ["OnPinDragged"]
      334 MOVE                             R33 R27
      335 MOVE                             R34 R5
      336 SETLIST                          R31 R32 3 [1]
      338 CALL                             R29 2 1
      339 GETUPVAL                         R30 3
      340 GETTABLEKS                       R30 R30 K32 ["useCallback"]
      342 NEWCLOSURE                       R31 P11
      343 CAPTURE                          VAL R27
      344 CAPTURE                          VAL R0
      345 NEWTABLE                         R32 0 2
      347 GETTABLEKS                       R33 R0 K34 ["OnPinDragged"]
      349 MOVE                             R34 R27
      350 SETLIST                          R32 R33 2 [1]
      352 CALL                             R30 2 1
      353 GETUPVAL                         R31 3
      354 GETTABLEKS                       R31 R31 K32 ["useCallback"]
      356 NEWCLOSURE                       R32 P12
      357 CAPTURE                          VAL R5
      358 NEWTABLE                         R33 0 3
      360 GETTABLEKS                       R34 R0 K34 ["OnPinDragged"]
      362 MOVE                             R35 R27
      363 MOVE                             R36 R5
      364 SETLIST                          R33 R34 3 [1]
      366 CALL                             R31 2 1
      367 GETTABLEKS                       R33 R0 K27 ["InputMode"]
      369 GETIMPORT                        R34 K38 [Enum.AnimationNodeBlend2DInputMode.Polar]
      371 JUMPIFNOTEQ                      R33 R34 ; [+16]
      373 GETUPVAL                         R32 3
      374 GETTABLEKS                       R32 R32 K39 ["createElement"]
      376 GETUPVAL                         R33 13
      377 DUPTABLE                         R34 K43 [{"MaxRadius", "GridColor", "AxisColor", "ObserveThickness"}]
      378 SETTABLEKS                       R23 R34 K28 ["MaxRadius"]
      380 SETTABLEKS                       R15 R34 K40 ["GridColor"]
      382 SETTABLEKS                       R15 R34 K41 ["AxisColor"]
      384 SETTABLEKS                       R12 R34 K42 ["ObserveThickness"]
      386 CALL                             R32 2 1
      387 JUMP                             ; [+14]
      388 GETUPVAL                         R32 3
      389 GETTABLEKS                       R32 R32 K39 ["createElement"]
      391 GETUPVAL                         R33 14
      392 DUPTABLE                         R34 K44 [{"Extents", "GridColor", "AxisColor", "ObserveThickness"}]
      393 SETTABLEKS                       R24 R34 K29 ["Extents"]
      395 SETTABLEKS                       R15 R34 K40 ["GridColor"]
      397 SETTABLEKS                       R16 R34 K41 ["AxisColor"]
      399 SETTABLEKS                       R12 R34 K42 ["ObserveThickness"]
      401 CALL                             R32 2 1
      402 GETUPVAL                         R33 3
      403 GETTABLEKS                       R33 R33 K39 ["createElement"]
      405 GETUPVAL                         R34 0
      406 GETTABLEKS                       R34 R34 K45 ["View"]
      408 DUPTABLE                         R35 K50 [{"Size", "LayoutOrder", "backgroundStyle", "ref"}]
      409 DUPCLOSURE                       R38 K51 [PROTO_18]
      410 NAMECALL                         R36 R9 K52 ["map"]
      412 CALL                             R36 2 1
      413 SETTABLEKS                       R36 R35 K46 ["Size"]
      415 GETTABLEKS                       R36 R0 K47 ["LayoutOrder"]
      417 SETTABLEKS                       R36 R35 K47 ["LayoutOrder"]
      419 GETTABLEKS                       R36 R1 K12 ["Color"]
      421 GETTABLEKS                       R36 R36 K16 ["Surface"]
      423 GETTABLEKS                       R36 R36 K17 ["Surface_0"]
      425 SETTABLEKS                       R36 R35 K48 ["backgroundStyle"]
      427 GETTABLEKS                       R36 R2 K53 ["setFrame"]
      429 SETTABLEKS                       R36 R35 K49 ["ref"]
      431 DUPTABLE                         R36 K55 [{"Canvas"}]
      432 GETUPVAL                         R37 3
      433 GETTABLEKS                       R37 R37 K39 ["createElement"]
      435 GETUPVAL                         R38 15
      436 GETTABLEKS                       R38 R38 K54 ["Canvas"]
      438 DUPTABLE                         R39 K63 [{["Size"], ["GraphRect"], ["ViewportPaddingLeft"], ["ViewportPaddingRight"], ["ViewportPaddingBottom"], ["ViewportPaddingTop"], ["CanvasBackgroundTransparency"] = 1, ["ViewportBackgroundTransparency"] = 1}]
      439 GETIMPORT                        R40 K66 [UDim2.fromScale]
      441 LOADN                            R41 1
      442 LOADN                            R42 1
      443 CALL                             R40 2 1
      444 SETTABLEKS                       R40 R39 K46 ["Size"]
      446 SETTABLEKS                       R25 R39 K30 ["GraphRect"]
      448 GETIMPORT                        R40 K69 [UDim.new]
      450 LOADN                            R41 0
      451 LOADN                            R42 0
      452 CALL                             R40 2 1
      453 SETTABLEKS                       R40 R39 K56 ["ViewportPaddingLeft"]
      455 GETIMPORT                        R40 K69 [UDim.new]
      457 LOADN                            R41 0
      458 LOADN                            R42 0
      459 CALL                             R40 2 1
      460 SETTABLEKS                       R40 R39 K57 ["ViewportPaddingRight"]
      462 GETIMPORT                        R40 K69 [UDim.new]
      464 LOADN                            R41 0
      465 LOADN                            R42 0
      466 CALL                             R40 2 1
      467 SETTABLEKS                       R40 R39 K58 ["ViewportPaddingBottom"]
      469 GETIMPORT                        R40 K69 [UDim.new]
      471 LOADN                            R41 0
      472 LOADN                            R42 0
      473 CALL                             R40 2 1
      474 SETTABLEKS                       R40 R39 K59 ["ViewportPaddingTop"]
      476 DUPTABLE                         R40 K73 [{"Guides", "Points", "DragDetector"}]
      477 GETUPVAL                         R41 3
      478 GETTABLEKS                       R41 R41 K39 ["createElement"]
      480 LOADK                            R42 K74 ["CanvasGroup"]
      481 DUPTABLE                         R43 K80 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["GroupTransparency"], ["ZIndex"] = 1}]
      482 GETIMPORT                        R44 K66 [UDim2.fromScale]
      484 LOADN                            R45 1
      485 LOADN                            R46 1
      486 CALL                             R44 2 1
      487 SETTABLEKS                       R44 R43 K46 ["Size"]
      489 SETTABLEKS                       R14 R43 K78 ["GroupTransparency"]
      491 DUPTABLE                         R44 K81 [{"Guides"}]
      492 SETTABLEKS                       R32 R44 K70 ["Guides"]
      494 CALL                             R41 3 1
      495 SETTABLEKS                       R41 R40 K70 ["Guides"]
      497 GETUPVAL                         R41 3
      498 GETTABLEKS                       R41 R41 K39 ["createElement"]
      500 GETUPVAL                         R42 3
      501 GETTABLEKS                       R42 R42 K82 ["Fragment"]
      503 NEWTABLE                         R43 0 0
      505 MOVE                             R44 R28
      506 CALL                             R41 3 1
      507 SETTABLEKS                       R41 R40 K71 ["Points"]
      509 GETUPVAL                         R41 3
      510 GETTABLEKS                       R41 R41 K39 ["createElement"]
      512 LOADK                            R42 K83 ["UIDragDetector"]
      513 NEWTABLE                         R43 4 0
      515 GETIMPORT                        R44 K86 [Enum.UIDragDetectorDragStyle.Scriptable]
      517 SETTABLEKS                       R44 R43 K87 ["DragStyle"]
      519 GETUPVAL                         R44 3
      520 GETTABLEKS                       R44 R44 K88 ["Event"]
      522 GETTABLEKS                       R44 R44 K89 ["DragStart"]
      524 SETTABLE                         R29 R43 R44
      525 GETUPVAL                         R44 3
      526 GETTABLEKS                       R44 R44 K88 ["Event"]
      528 GETTABLEKS                       R44 R44 K90 ["DragContinue"]
      530 SETTABLE                         R30 R43 R44
      531 GETUPVAL                         R44 3
      532 GETTABLEKS                       R44 R44 K88 ["Event"]
      534 GETTABLEKS                       R44 R44 K91 ["DragEnd"]
      536 SETTABLE                         R31 R43 R44
      537 CALL                             R41 2 1
      538 SETTABLEKS                       R41 R40 K72 ["DragDetector"]
      540 CALL                             R37 3 1
      541 SETTABLEKS                       R37 R36 K54 ["Canvas"]
      543 CALL                             R33 3 -1
      544 RETURN                           R33 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeView"]
       13 GETTABLEKS                       R2 R2 K8 ["CompositorNodeProperty"]
       15 GETTABLEKS                       R2 R2 K9 ["Blend2DMap"]
       17 GETTABLEKS                       R2 R2 K10 ["Blend2DCartesianGuides"]
       19 CALL                             R1 1 1
       20 GETIMPORT                        R2 K5 [require]
       22 GETTABLEKS                       R3 R0 K6 ["Components"]
       24 GETTABLEKS                       R3 R3 K7 ["NodeView"]
       26 GETTABLEKS                       R3 R3 K8 ["CompositorNodeProperty"]
       28 GETTABLEKS                       R3 R3 K9 ["Blend2DMap"]
       30 GETTABLEKS                       R3 R3 K11 ["Blend2DPolarGuides"]
       32 CALL                             R2 1 1
       33 GETIMPORT                        R3 K5 [require]
       35 GETTABLEKS                       R4 R0 K12 ["Util"]
       37 GETTABLEKS                       R4 R4 K13 ["Constants"]
       39 CALL                             R3 1 1
       40 GETIMPORT                        R4 K5 [require]
       42 GETTABLEKS                       R5 R0 K14 ["Parent"]
       44 GETTABLEKS                       R5 R5 K15 ["Dash"]
       46 CALL                             R4 1 1
       47 GETIMPORT                        R5 K5 [require]
       49 GETTABLEKS                       R6 R0 K6 ["Components"]
       51 GETTABLEKS                       R6 R6 K7 ["NodeView"]
       53 GETTABLEKS                       R6 R6 K8 ["CompositorNodeProperty"]
       55 GETTABLEKS                       R6 R6 K16 ["BlendMapShared"]
       57 GETTABLEKS                       R6 R6 K17 ["DraggablePin"]
       59 CALL                             R5 1 1
       60 GETIMPORT                        R6 K5 [require]
       62 GETTABLEKS                       R7 R0 K14 ["Parent"]
       64 GETTABLEKS                       R7 R7 K18 ["Foundation"]
       66 CALL                             R6 1 1
       67 GETIMPORT                        R7 K5 [require]
       69 GETTABLEKS                       R8 R0 K14 ["Parent"]
       71 GETTABLEKS                       R8 R8 K19 ["Graphing"]
       73 CALL                             R7 1 1
       74 GETIMPORT                        R8 K5 [require]
       76 GETTABLEKS                       R9 R0 K20 ["Contexts"]
       78 GETTABLEKS                       R9 R9 K21 ["NativeGraphContext"]
       80 CALL                             R8 1 1
       81 GETIMPORT                        R9 K5 [require]
       83 GETTABLEKS                       R10 R0 K14 ["Parent"]
       85 GETTABLEKS                       R10 R10 K22 ["NodeGraphing"]
       87 CALL                             R9 1 1
       88 GETIMPORT                        R10 K5 [require]
       90 GETTABLEKS                       R11 R0 K6 ["Components"]
       92 GETTABLEKS                       R11 R11 K7 ["NodeView"]
       94 GETTABLEKS                       R11 R11 K8 ["CompositorNodeProperty"]
       96 GETTABLEKS                       R11 R11 K23 ["PropertyUtils"]
       98 CALL                             R10 1 1
       99 GETIMPORT                        R11 K5 [require]
      101 GETTABLEKS                       R12 R0 K14 ["Parent"]
      103 GETTABLEKS                       R12 R12 K24 ["React"]
      105 CALL                             R11 1 1
      106 GETIMPORT                        R12 K5 [require]
      108 GETTABLEKS                       R13 R0 K14 ["Parent"]
      110 GETTABLEKS                       R13 R13 K25 ["Signals"]
      112 CALL                             R12 1 1
      113 GETIMPORT                        R13 K5 [require]
      115 GETTABLEKS                       R14 R0 K14 ["Parent"]
      117 GETTABLEKS                       R14 R14 K26 ["SignalsReact"]
      119 CALL                             R13 1 1
      120 GETIMPORT                        R14 K5 [require]
      122 GETTABLEKS                       R15 R0 K27 ["Hooks"]
      124 GETTABLEKS                       R15 R15 K28 ["useAbsoluteSize"]
      126 CALL                             R14 1 1
      127 GETIMPORT                        R15 K5 [require]
      129 GETTABLEKS                       R16 R0 K27 ["Hooks"]
      131 GETTABLEKS                       R16 R16 K29 ["useSignalRef"]
      133 CALL                             R15 1 1
      134 GETIMPORT                        R16 K32 [Rect.new]
      136 LOADN                            R17 -1
      137 LOADN                            R18 -1
      138 LOADN                            R19 1
      139 LOADN                            R20 1
      140 CALL                             R16 4 1
      141 DUPCLOSURE                       R17 K33 [PROTO_19]
      142 CAPTURE                          VAL R6
      143 CAPTURE                          VAL R14
      144 CAPTURE                          VAL R15
      145 CAPTURE                          VAL R11
      146 CAPTURE                          VAL R8
      147 CAPTURE                          VAL R9
      148 CAPTURE                          VAL R12
      149 CAPTURE                          VAL R13
      150 CAPTURE                          VAL R10
      151 CAPTURE                          VAL R4
      152 CAPTURE                          VAL R16
      153 CAPTURE                          VAL R5
      154 CAPTURE                          VAL R3
      155 CAPTURE                          VAL R2
      156 CAPTURE                          VAL R1
      157 CAPTURE                          VAL R7
      158 RETURN                           R17 1
