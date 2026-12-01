PROTO_0:
        0 NAMECALL                         R2 R1 K0 ["GetModelCFrame"]
        2 CALL                             R2 1 1
        3 MOVE                             R5 R2
        4 NAMECALL                         R3 R0 K1 ["SetImageServerView"]
        6 CALL                             R3 2 0
        7 NAMECALL                         R4 R1 K3 ["GetExtentsSize"]
        9 CALL                             R4 1 1
       10 GETTABLEKS                       R4 R4 K4 ["magnitude"]
       12 DIVK                             R3 R4 K2 [2]
       13 GETTABLEKS                       R6 R0 K5 ["FieldOfView"]
       15 FASTCALL1                        MATH_RAD R6 ; [+2]
       16 GETIMPORT                        R5 K8 [math.rad]
       18 CALL                             R5 1 1
       19 DIVK                             R4 R5 K2 [2]
       20 FASTCALL1                        MATH_TAN R4 ; [+3]
       21 MOVE                             R7 R4
       22 GETIMPORT                        R6 K10 [math.tan]
       24 CALL                             R6 1 1
       25 DIV                              R5 R3 R6
       26 GETTABLEKS                       R9 R0 K11 ["CFrame"]
       28 GETTABLEKS                       R10 R0 K11 ["CFrame"]
       30 GETTABLEKS                       R10 R10 K12 ["p"]
       32 SUB                              R8 R9 R10
       33 GETTABLEKS                       R9 R2 K12 ["p"]
       35 ADD                              R7 R8 R9
       36 GETTABLEKS                       R10 R0 K11 ["CFrame"]
       38 GETTABLEKS                       R10 R10 K12 ["p"]
       40 GETTABLEKS                       R11 R2 K12 ["p"]
       42 SUB                              R9 R10 R11
       43 GETTABLEKS                       R9 R9 K13 ["unit"]
       45 MUL                              R8 R9 R5
       46 ADD                              R6 R7 R8
       47 SETTABLEKS                       R6 R0 K11 ["CFrame"]
       49 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Camera"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K4 ["THUMBNAIL_FIELD_OF_VIEW"]
        7 SETTABLEKS                       R2 R1 K5 ["FieldOfView"]
        9 SETTABLEKS                       R0 R1 K6 ["Parent"]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K7 ["applyDefaultCameraView"]
       14 MOVE                             R3 R1
       15 MOVE                             R4 R0
       16 CALL                             R2 2 0
       17 GETTABLEKS                       R2 R1 K8 ["CFrame"]
       19 NAMECALL                         R3 R1 K9 ["Destroy"]
       21 CALL                             R3 1 0
       22 RETURN                           R2 1

PROTO_2:
        0 LOADNIL                          R1
        1 LOADNIL                          R2
        2 NAMECALL                         R3 R0 K0 ["GetDescendants"]
        4 CALL                             R3 1 3
        5 FORGPREP                         R3
        6 LOADK                            R10 K1 ["BasePart"]
        7 NAMECALL                         R8 R7 K2 ["IsA"]
        9 CALL                             R8 2 1
       10 JUMPIFNOT                        R8 ; [+141]
       11 GETTABLEKS                       R8 R7 K3 ["Transparency"]
       13 LOADN                            R9 1
       14 JUMPIFNOTLT                      R8 R9 ; [+137]
       16 GETTABLEKS                       R8 R7 K4 ["CFrame"]
       18 GETTABLEKS                       R9 R7 K5 ["Size"]
       20 GETTABLEKS                       R16 R8 K7 ["XVector"]
       22 GETTABLEKS                       R16 R16 K8 ["X"]
       24 FASTCALL1                        MATH_ABS R16 ; [+2]
       25 GETIMPORT                        R15 K11 [math.abs]
       27 CALL                             R15 1 1
       28 GETTABLEKS                       R16 R9 K8 ["X"]
       30 MUL                              R14 R15 R16
       31 GETTABLEKS                       R17 R8 K12 ["YVector"]
       33 GETTABLEKS                       R17 R17 K8 ["X"]
       35 FASTCALL1                        MATH_ABS R17 ; [+2]
       36 GETIMPORT                        R16 K11 [math.abs]
       38 CALL                             R16 1 1
       39 GETTABLEKS                       R17 R9 K13 ["Y"]
       41 MUL                              R15 R16 R17
       42 ADD                              R13 R14 R15
       43 GETTABLEKS                       R16 R8 K14 ["ZVector"]
       45 GETTABLEKS                       R16 R16 K8 ["X"]
       47 FASTCALL1                        MATH_ABS R16 ; [+2]
       48 GETIMPORT                        R15 K11 [math.abs]
       50 CALL                             R15 1 1
       51 GETTABLEKS                       R16 R9 K15 ["Z"]
       53 MUL                              R14 R15 R16
       54 ADD                              R12 R13 R14
       55 GETTABLEKS                       R17 R8 K7 ["XVector"]
       57 GETTABLEKS                       R17 R17 K13 ["Y"]
       59 FASTCALL1                        MATH_ABS R17 ; [+2]
       60 GETIMPORT                        R16 K11 [math.abs]
       62 CALL                             R16 1 1
       63 GETTABLEKS                       R17 R9 K8 ["X"]
       65 MUL                              R15 R16 R17
       66 GETTABLEKS                       R18 R8 K12 ["YVector"]
       68 GETTABLEKS                       R18 R18 K13 ["Y"]
       70 FASTCALL1                        MATH_ABS R18 ; [+2]
       71 GETIMPORT                        R17 K11 [math.abs]
       73 CALL                             R17 1 1
       74 GETTABLEKS                       R18 R9 K13 ["Y"]
       76 MUL                              R16 R17 R18
       77 ADD                              R14 R15 R16
       78 GETTABLEKS                       R17 R8 K14 ["ZVector"]
       80 GETTABLEKS                       R17 R17 K13 ["Y"]
       82 FASTCALL1                        MATH_ABS R17 ; [+2]
       83 GETIMPORT                        R16 K11 [math.abs]
       85 CALL                             R16 1 1
       86 GETTABLEKS                       R17 R9 K15 ["Z"]
       88 MUL                              R15 R16 R17
       89 ADD                              R13 R14 R15
       90 GETTABLEKS                       R18 R8 K7 ["XVector"]
       92 GETTABLEKS                       R18 R18 K15 ["Z"]
       94 FASTCALL1                        MATH_ABS R18 ; [+2]
       95 GETIMPORT                        R17 K11 [math.abs]
       97 CALL                             R17 1 1
       98 GETTABLEKS                       R18 R9 K8 ["X"]
      100 MUL                              R16 R17 R18
      101 GETTABLEKS                       R19 R8 K12 ["YVector"]
      103 GETTABLEKS                       R19 R19 K15 ["Z"]
      105 FASTCALL1                        MATH_ABS R19 ; [+2]
      106 GETIMPORT                        R18 K11 [math.abs]
      108 CALL                             R18 1 1
      109 GETTABLEKS                       R19 R9 K13 ["Y"]
      111 MUL                              R17 R18 R19
      112 ADD                              R15 R16 R17
      113 GETTABLEKS                       R18 R8 K14 ["ZVector"]
      115 GETTABLEKS                       R18 R18 K15 ["Z"]
      117 FASTCALL1                        MATH_ABS R18 ; [+2]
      118 GETIMPORT                        R17 K11 [math.abs]
      120 CALL                             R17 1 1
      121 GETTABLEKS                       R18 R9 K15 ["Z"]
      123 MUL                              R16 R17 R18
      124 ADD                              R14 R15 R16
      125 FASTCALL                         VECTOR ; [+2]
      126 GETIMPORT                        R11 K18 [Vector3.new]
      128 CALL                             R11 3 1
      129 DIVK                             R10 R11 K6 [2]
      130 GETTABLEKS                       R12 R8 K19 ["Position"]
      132 SUB                              R11 R12 R10
      133 GETTABLEKS                       R13 R8 K19 ["Position"]
      135 ADD                              R12 R13 R10
      136 JUMPIFNOT                        R1 ; [+6]
      137 MOVE                             R15 R11
      138 NAMECALL                         R13 R1 K20 ["Min"]
      140 CALL                             R13 2 1
      141 MOVE                             R1 R13
      142 JUMP                             ; [+1]
      143 MOVE                             R1 R11
      144 JUMPIFNOT                        R2 ; [+6]
      145 MOVE                             R15 R12
      146 NAMECALL                         R13 R2 K21 ["Max"]
      148 CALL                             R13 2 1
      149 MOVE                             R2 R13
      150 JUMP                             ; [+1]
      151 MOVE                             R2 R12
      152 FORGLOOP                         R3 2 ; [-147]
      154 JUMPIFNOT                        R1 ; [+1]
      155 JUMPIF                           R2 ; [+2]
      156 LOADNIL                          R3
      157 RETURN                           R3 1
      158 NEWTABLE                         R3 0 0
      160 NEWTABLE                         R4 0 2
      162 GETTABLEKS                       R7 R1 K8 ["X"]
      164 GETTABLEKS                       R8 R2 K8 ["X"]
      166 SETLIST                          R4 R7 2 [1]
      168 LOADNIL                          R5
      169 LOADNIL                          R6
      170 FORGPREP                         R4
      171 NEWTABLE                         R9 0 2
      173 GETTABLEKS                       R12 R1 K13 ["Y"]
      175 GETTABLEKS                       R13 R2 K13 ["Y"]
      177 SETLIST                          R9 R12 2 [1]
      179 LOADNIL                          R10
      180 LOADNIL                          R11
      181 FORGPREP                         R9
      182 NEWTABLE                         R14 0 2
      184 GETTABLEKS                       R17 R1 K15 ["Z"]
      186 GETTABLEKS                       R18 R2 K15 ["Z"]
      188 SETLIST                          R14 R17 2 [1]
      190 LOADNIL                          R15
      191 LOADNIL                          R16
      192 FORGPREP                         R14
      193 FASTCALL3                        VECTOR R8 R13 R18
      195 MOVE                             R22 R8
      196 MOVE                             R23 R13
      197 MOVE                             R24 R18
      198 GETIMPORT                        R21 K18 [Vector3.new]
      200 CALL                             R21 3 1
      201 FASTCALL2                        TABLE_INSERT R3 R21 ; [+4]
      203 MOVE                             R20 R3
      204 GETIMPORT                        R19 K24 [table.insert]
      206 CALL                             R19 2 0
      207 FORGLOOP                         R14 2 ; [-15]
      209 FORGLOOP                         R9 2 ; [-28]
      211 FORGLOOP                         R4 2 ; [-41]
      213 RETURN                           R3 1

PROTO_3:
        0 FASTCALL1                        MATH_RAD R2 ; [+3]
        1 MOVE                             R7 R2
        2 GETIMPORT                        R6 K3 [math.rad]
        4 CALL                             R6 1 1
        5 DIVK                             R5 R6 K0 [2]
        6 FASTCALL1                        MATH_TAN R5 ; [+2]
        7 GETIMPORT                        R4 K5 [math.tan]
        9 CALL                             R4 1 1
       10 MUL                              R5 R4 R3
       11 LOADK                            R6 K6 [Infinity]
       12 LOADK                            R7 K7 [-Infinity]
       13 LOADK                            R8 K6 [Infinity]
       14 LOADK                            R9 K7 [-Infinity]
       15 MOVE                             R10 R0
       16 LOADNIL                          R11
       17 LOADNIL                          R12
       18 FORGPREP                         R10
       19 MOVE                             R17 R14
       20 NAMECALL                         R15 R1 K8 ["PointToObjectSpace"]
       22 CALL                             R15 2 1
       23 GETTABLEKS                       R17 R15 K9 ["Z"]
       25 MINUS                            R16 R17
       26 LOADK                            R17 K10 [0.5]
       27 JUMPIFNOTLE                      R16 R17 ; [+3]
       29 LOADNIL                          R17
       30 RETURN                           R17 1
       31 GETTABLEKS                       R18 R15 K11 ["X"]
       33 MUL                              R19 R16 R5
       34 DIV                              R17 R18 R19
       35 GETTABLEKS                       R19 R15 K12 ["Y"]
       37 MUL                              R20 R16 R4
       38 DIV                              R18 R19 R20
       39 FASTCALL1                        MATH_ABS R17 ; [+3]
       40 MOVE                             R20 R17
       41 GETIMPORT                        R19 K14 [math.abs]
       43 CALL                             R19 1 1
       44 LOADN                            R20 1
       45 JUMPIFLT                         R20 R19 ; [+9]
       47 FASTCALL1                        MATH_ABS R18 ; [+3]
       48 MOVE                             R20 R18
       49 GETIMPORT                        R19 K14 [math.abs]
       51 CALL                             R19 1 1
       52 LOADN                            R20 1
       53 JUMPIFNOTLT                      R20 R19 ; [+3]
       55 LOADNIL                          R19
       56 RETURN                           R19 1
       57 FASTCALL2                        MATH_MIN R6 R17 ; [+5]
       59 MOVE                             R20 R6
       60 MOVE                             R21 R17
       61 GETIMPORT                        R19 K16 [math.min]
       63 CALL                             R19 2 1
       64 MOVE                             R6 R19
       65 FASTCALL2                        MATH_MAX R7 R17 ; [+5]
       67 MOVE                             R20 R7
       68 MOVE                             R21 R17
       69 GETIMPORT                        R19 K18 [math.max]
       71 CALL                             R19 2 1
       72 MOVE                             R7 R19
       73 FASTCALL2                        MATH_MIN R8 R18 ; [+5]
       75 MOVE                             R20 R8
       76 MOVE                             R21 R18
       77 GETIMPORT                        R19 K16 [math.min]
       79 CALL                             R19 2 1
       80 MOVE                             R8 R19
       81 FASTCALL2                        MATH_MAX R9 R18 ; [+5]
       83 MOVE                             R20 R9
       84 MOVE                             R21 R18
       85 GETIMPORT                        R19 K18 [math.max]
       87 CALL                             R19 2 1
       88 MOVE                             R9 R19
       89 FORGLOOP                         R10 2 ; [-71]
       91 RETURN                           R6 4

PROTO_4:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R0
        2 CALL                             R5 1 1
        3 JUMPIF                           R5 ; [+2]
        4 LOADNIL                          R6
        5 RETURN                           R6 1
        6 MOVE                             R6 R1
        7 LOADN                            R9 0
        8 LOADN                            R7 99
        9 LOADN                            R8 1
       10 FORNPREP                         R7
       11 GETUPVAL                         R10 1
       12 MOVE                             R11 R5
       13 MOVE                             R12 R6
       14 MOVE                             R13 R2
       15 MOVE                             R14 R3
       16 CALL                             R10 4 4
       17 JUMPIFNOT                        R10 ; [+35]
       18 SUB                              R17 R11 R10
       19 FASTCALL2K                       MATH_MAX R17 K1 ; [+4]
       21 LOADK                            R18 K1 [0.0001]
       22 GETIMPORT                        R16 K4 [math.max]
       24 CALL                             R16 2 1
       25 DIVRK                            R15 K0 [2] R16
       26 SUB                              R18 R13 R12
       27 FASTCALL2K                       MATH_MAX R18 K1 ; [+4]
       29 LOADK                            R19 K1 [0.0001]
       30 GETIMPORT                        R17 K4 [math.max]
       32 CALL                             R17 2 1
       33 DIVRK                            R16 K0 [2] R17
       34 FASTCALL2                        MATH_MIN R15 R16 ; [+3]
       36 GETIMPORT                        R14 K6 [math.min]
       38 CALL                             R14 2 1
       39 DUPTABLE                         R15 K11 [{"cameraCFrame", "zoom", "centerX", "centerY"}]
       40 SETTABLEKS                       R6 R15 K7 ["cameraCFrame"]
       42 SETTABLEKS                       R14 R15 K8 ["zoom"]
       44 ADD                              R17 R10 R11
       45 DIVK                             R16 R17 K0 [2]
       46 SETTABLEKS                       R16 R15 K9 ["centerX"]
       48 ADD                              R17 R12 R13
       49 DIVK                             R16 R17 K0 [2]
       50 SETTABLEKS                       R16 R15 K10 ["centerY"]
       52 RETURN                           R15 1
       53 JUMPIF                           R4 ; [+2]
       54 LOADNIL                          R14
       55 RETURN                           R14 1
       56 GETIMPORT                        R14 K14 [CFrame.new]
       58 LOADN                            R15 0
       59 LOADN                            R16 0
       60 MUL                              R18 R9 R9
       61 ADDK                             R17 R18 K15 [1]
       62 CALL                             R14 3 1
       63 MUL                              R6 R1 R14
       64 FORNLOOP                         R7
       65 LOADNIL                          R7
       66 RETURN                           R7 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R1 1
        5 GETTABLEN                        R3 R2 1
        6 LENGTH                           R5 R2
        7 GETTABLE                         R4 R2 R5
        8 ADD                              R6 R3 R4
        9 DIVK                             R5 R6 K0 [2]
       10 SUB                              R7 R4 R3
       11 GETTABLEKS                       R7 R7 K1 ["Magnitude"]
       13 DIVK                             R6 R7 K0 [2]
       14 GETUPVAL                         R10 1
       15 GETTABLEKS                       R10 R10 K2 ["THUMBNAIL_FIELD_OF_VIEW"]
       17 FASTCALL1                        MATH_RAD R10 ; [+2]
       18 GETIMPORT                        R9 K5 [math.rad]
       20 CALL                             R9 1 1
       21 DIVK                             R8 R9 K0 [2]
       22 FASTCALL1                        MATH_TAN R8 ; [+2]
       23 GETIMPORT                        R7 K7 [math.tan]
       25 CALL                             R7 1 1
       26 LOADN                            R11 1
       27 GETUPVAL                         R12 1
       28 GETTABLEKS                       R12 R12 K8 ["THUMBNAIL_ASPECT"]
       30 FASTCALL2                        MATH_MIN R11 R12 ; [+3]
       32 GETIMPORT                        R10 K10 [math.min]
       34 CALL                             R10 2 1
       35 MUL                              R9 R7 R10
       36 FASTCALL1                        MATH_ATAN R9 ; [+2]
       37 GETIMPORT                        R8 K12 [math.atan]
       39 CALL                             R8 1 1
       40 FASTCALL2K                       MATH_MAX R6 K14 ; [+5]
       42 MOVE                             R13 R6
       43 LOADK                            R14 K14 [0.0001]
       44 GETIMPORT                        R12 K16 [math.max]
       46 CALL                             R12 2 1
       47 MULK                             R11 R12 K13 [3]
       48 FASTCALL1                        MATH_SIN R8 ; [+3]
       49 MOVE                             R13 R8
       50 GETIMPORT                        R12 K18 [math.sin]
       52 CALL                             R12 1 1
       53 DIV                              R10 R11 R12
       54 ADDK                             R11 R6 K19 [1]
       55 FASTCALL2                        MATH_MAX R10 R11 ; [+3]
       57 GETIMPORT                        R9 K16 [math.max]
       59 CALL                             R9 2 1
       60 GETIMPORT                        R10 K22 [CFrame.lookAt]
       62 GETTABLEKS                       R13 R1 K23 ["LookVector"]
       64 MUL                              R12 R13 R9
       65 SUB                              R11 R5 R12
       66 MOVE                             R12 R5
       67 CALL                             R10 2 -1
       68 RETURN                           R10 -1

PROTO_6:
        0 JUMPIFNOT                        R1 ; [+31]
        1 GETIMPORT                        R2 K2 [UDim2.fromScale]
        3 GETTABLEKS                       R3 R1 K3 ["zoom"]
        5 GETTABLEKS                       R4 R1 K3 ["zoom"]
        7 CALL                             R2 2 1
        8 SETTABLEKS                       R2 R0 K4 ["Size"]
       10 GETIMPORT                        R2 K2 [UDim2.fromScale]
       12 GETTABLEKS                       R7 R1 K8 ["centerX"]
       14 ADDK                             R6 R7 K7 [1]
       15 DIVK                             R5 R6 K6 [2]
       16 GETTABLEKS                       R6 R1 K3 ["zoom"]
       18 MUL                              R4 R5 R6
       19 SUBRK                            R3 K5 [0.5] R4
       20 GETTABLEKS                       R8 R1 K9 ["centerY"]
       22 SUBRK                            R7 K7 [1] R8
       23 DIVK                             R6 R7 K6 [2]
       24 GETTABLEKS                       R7 R1 K3 ["zoom"]
       26 MUL                              R5 R6 R7
       27 SUBRK                            R4 K5 [0.5] R5
       28 CALL                             R2 2 1
       29 SETTABLEKS                       R2 R0 K10 ["Position"]
       31 RETURN                           R0 0
       32 GETIMPORT                        R2 K2 [UDim2.fromScale]
       34 LOADN                            R3 1
       35 LOADN                            R4 1
       36 CALL                             R2 2 1
       37 SETTABLEKS                       R2 R0 K4 ["Size"]
       39 GETIMPORT                        R2 K2 [UDim2.fromScale]
       41 LOADN                            R3 0
       42 LOADN                            R4 0
       43 CALL                             R2 2 1
       44 SETTABLEKS                       R2 R0 K10 ["Position"]
       46 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["AbsoluteSize"]
        2 GETTABLEKS                       R2 R1 K1 ["X"]
        4 LOADN                            R3 0
        5 JUMPIFLE                         R2 R3 ; [+6]
        7 GETTABLEKS                       R2 R1 K2 ["Y"]
        9 LOADN                            R3 0
       10 JUMPIFNOTLE                      R2 R3 ; [+5]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K3 ["THUMBNAIL_ASPECT"]
       15 RETURN                           R2 1
       16 GETTABLEKS                       R3 R1 K1 ["X"]
       18 GETTABLEKS                       R4 R1 K2 ["Y"]
       20 DIV                              R2 R3 R4
       21 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 8 0
        3 LOADN                            R1 70
        4 SETTABLEKS                       R1 R0 K0 ["THUMBNAIL_FIELD_OF_VIEW"]
        6 LOADN                            R1 1
        7 SETTABLEKS                       R1 R0 K1 ["THUMBNAIL_ASPECT"]
        9 DUPCLOSURE                       R1 K2 [PROTO_0]
       10 SETTABLEKS                       R1 R0 K3 ["applyDefaultCameraView"]
       12 DUPCLOSURE                       R1 K4 [PROTO_1]
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R1 R0 K5 ["resolveDefaultCameraCFrame"]
       16 DUPCLOSURE                       R1 K6 [PROTO_2]
       17 DUPCLOSURE                       R2 K7 [PROTO_3]
       18 DUPCLOSURE                       R3 K8 [PROTO_4]
       19 CAPTURE                          VAL R1
       20 CAPTURE                          VAL R2
       21 SETTABLEKS                       R3 R0 K9 ["computeCrop"]
       23 DUPCLOSURE                       R3 K10 [PROTO_5]
       24 CAPTURE                          VAL R1
       25 CAPTURE                          VAL R0
       26 SETTABLEKS                       R3 R0 K11 ["placeCameraAtDistance"]
       28 DUPCLOSURE                       R3 K12 [PROTO_6]
       29 SETTABLEKS                       R3 R0 K13 ["applyToViewport"]
       31 DUPCLOSURE                       R3 K14 [PROTO_7]
       32 CAPTURE                          VAL R0
       33 SETTABLEKS                       R3 R0 K15 ["getAspect"]
       35 RETURN                           R0 1
